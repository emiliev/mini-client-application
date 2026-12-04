"""T-0089-AC1, the review fix round (TL `/code-review` of origin/main...7dc43703).

The SIGTERM tests start a real child process and send it a real SIGTERM; the child fakes Bazel and
simctl (no simulator, no Bazel server). Other tests use temporary directories and throwaway git
repositories; nothing touches the checkout or starts a generator.
"""
import fcntl
import json
import os
import shutil
import signal
import subprocess
import sys
import tempfile
import time
import unittest

import helpers  # noqa: F401
import appmem
import edits
import lock as lockmod
import run_matrix as rm
from test_t0089_ac1 import TempPrefix, tiny_repo


def read(path, mode="r"):
    with open(path, mode) as f:
        return f.read()


def write(path, data):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(data)


class RevertAllTest(unittest.TestCase):
    """Review 1: the emergency revert survives plain files and reaches every state."""

    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0089-rv-")
        self.out = os.path.join(self.d, "out")
        self.tree = os.path.join(self.d, "tree")

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def edited(self, rel, state):
        write(os.path.join(self.tree, rel), b"original\n")
        os.makedirs(os.path.dirname(state), exist_ok=True)
        ed = edits.Editor(self.tree, state, regen=False)
        e = edits.Edit("EX", "x", rel, [edits.Append("edit {k}\n")], [], {})
        ed.apply(e, 1)
        return os.path.join(self.tree, rel)

    def test_T_0089_AC1_revert_all_skips_plain_files_and_reverts_the_top_level_state(self):
        os.makedirs(self.out)
        write(os.path.join(self.out, "notes.txt"), b"a plain file at the top level\n")
        top = self.edited("a.txt", os.path.join(self.out, edits.STATE_NAME))  # edits.py apply's
        os.makedirs(os.path.join(self.out, "zz-run"))  # sorted after the plain file
        later = self.edited("b.txt", os.path.join(self.out, "zz-run", edits.STATE_NAME))
        abst = self.edited("c.txt", os.path.join(self.out, "zz-run", "abA" + edits.STATE_NAME))
        n, errors = rm.revert_all_states(self.out, default_root=self.tree)
        self.assertEqual((n, errors), (3, []))
        for p in (top, later, abst):
            with open(p, "rb") as f:
                self.assertEqual(f.read(), b"original\n")
        self.assertEqual(rm.edit_states(self.out), [])

    def test_T_0089_AC1_revert_all_reports_a_broken_state_and_still_reverts_the_rest(self):
        os.makedirs(os.path.join(self.out, "a-run"))
        write(os.path.join(self.out, "a-run", edits.STATE_NAME), b"{not json")
        later = self.edited("b.txt", os.path.join(self.out, "b-run", edits.STATE_NAME))
        n, errors = rm.revert_all_states(self.out, default_root=self.tree)
        self.assertEqual(n, 1)
        self.assertEqual(len(errors), 1)
        with open(later, "rb") as f:
            self.assertEqual(f.read(), b"original\n")

    def test_T_0089_AC1_revert_all_cli_does_not_crash_on_a_plain_file(self):
        saved = rm.OUT_ROOT
        rm.OUT_ROOT = self.out
        try:
            os.makedirs(self.out)
            write(os.path.join(self.out, "stray"), b"x")
            self.assertEqual(rm.main(["revert-all"]), 0)
        finally:
            rm.OUT_ROOT = saved


class ScratchPathTest(TempPrefix):
    """Review 2: appmem's clone and output base are perf scratch paths; a failed clone is reported."""

    def test_T_0089_AC1_rm_tree_accepts_the_appmem_prefix_and_refuses_others(self):
        p = appmem.OB_PREFIX + "t0089-test-%d" % os.getpid()
        os.makedirs(os.path.join(p, "x"))
        rm.rm_tree(p)
        self.assertFalse(os.path.exists(p))
        other = tempfile.mkdtemp(prefix="mc-t0089-keep-")
        try:
            with self.assertRaises(ValueError):
                rm.rm_tree(other)
        finally:
            shutil.rmtree(other)

    def test_T_0089_AC1_appmem_rerun_replaces_a_leftover_clone_and_reports_a_failed_one(self):
        repo, _sha = tiny_repo(self.root)
        tag = "t0089-rerun-%d" % os.getpid()
        run_dir = os.path.join(self.root, tag)
        os.makedirs(run_dir)
        leftover = appmem.OB_PREFIX + tag + "-src/src"
        os.makedirs(os.path.join(leftover, "junk"))  # a killed run's clone
        os.makedirs(appmem.OB_PREFIX + tag + "-ob")
        try:
            with self.assertRaises(appmem.AppMemError) as cm:
                appmem.build_app("no-such-ref", run_dir, repo=repo)
            self.assertIn("clone", str(cm.exception))
            # The tiny repo has no tool/bazelw: past the clone, the build fails, cleanly.
            with self.assertRaises(appmem.AppMemError):
                appmem.build_app("main", run_dir, repo=repo)
            self.assertFalse(os.path.exists(os.path.dirname(leftover)))
            self.assertFalse(os.path.exists(appmem.OB_PREFIX + tag + "-ob"))
        finally:
            for p in (os.path.dirname(leftover), appmem.OB_PREFIX + tag + "-ob"):
                shutil.rmtree(p, ignore_errors=True)


class StaleStateTest(TempPrefix):
    """Review 3: a re-run with the same id never uses the previous clone's pre-images."""

    def test_T_0089_AC1_rerun_with_the_same_id_discards_the_old_clones_state(self):
        repo, sha = tiny_repo(self.root)
        run = rm.Run("same", repo=repo)
        rm.setup_tree(run, "other")  # the first run: clone of `other`, then an edit, then a crash
        e = edits.Edit("EX", "x", "a.txt", [edits.Append("edit {k}\n")], [], {})
        run.editor.apply(e, 1)
        with open(os.path.join(run.dir, edits.STATE_NAME)) as f:
            self.assertIn("a.txt", json.load(f)["pre"])
        run2 = rm.Run("same", repo=repo)
        rm.setup_tree(run2, "main")  # the re-run: a fresh clone of `main` at the same path
        self.assertEqual(run2.editor.pre, {})
        run2.editor.apply(e, 1)
        with open(os.path.join(run2.repo, "a.txt"), "rb") as f:
            self.assertEqual(f.read(), b"one\nedit 1\n")  # rendered from main's bytes, not other's
        self.assertEqual(rm.teardown_tree(run2), [])
        with open(run2.results_path) as f:
            self.assertTrue(any(json.loads(ln)["cell"] == "stale-state-discarded" for ln in f))

    def test_T_0089_AC1_state_of_another_tree_is_kept_and_one_naming_no_tree_is_refused(self):
        st = os.path.join(self.root, "s.json")
        with open(st, "w") as f:
            json.dump({"root": os.path.join(self.root, "elsewhere"), "pre": {}}, f)
        self.assertFalse(rm.discard_stale_state(st, os.path.join(self.root, "clone")))
        self.assertTrue(os.path.exists(st))
        with open(st, "w") as f:
            json.dump({"pre": {"x": "00"}}, f)
        with self.assertRaises(rm.SeriesFailure):
            rm.discard_stale_state(st, os.path.join(self.root, "clone"))


CHILD_DEVSESSION = r"""
import os, sys, time
sys.path.insert(0, %(perf)r)
import run_matrix as rm, edits
marker = %(marker)r
rm.OUT_ROOT, rm.OB_PREFIX = %(out)r, %(ob)r
rm.find_ipa = lambda ob: "/x.ipa"
import appmem
appmem.launchd_sim_pid = lambda udid, procs=None: None
appmem.simulator_memory = lambda udid, pid, procs=None: {}
appmem.footprint = lambda pid: None

class B:
    def __init__(s, ob, repo, batch=False, startup=(), env=None): s.output_base, s.repo = ob, repo
    def shutdown(s): open(marker, "a").write("bazel-shutdown\n")
    def server_pid(s): return None

def build(bz, b, arm, d, *a, **k):
    if "/dev/dev/" in d:
        open(marker, "a").write("building\n")
        time.sleep(60)  # SIGTERM arrives here, with the simulator up
    null = d.endswith("/null") or d.endswith("restore-null")
    return {"exit": 0, "executed_spawns": 0 if null else 1, "pairs_executed": [], "dir": d,
            "contaminated": False, "contamination": [], "exec_log_present": True}

class Sim:
    udid = None
    def create(s):
        s.udid = "U"; open(marker, "a").write("created\n"); return "U"
    def delete(s):
        if s.udid: open(marker, "a").write("deleted\n")
        s.udid = None; return True

rm.run_build, rm.Bazel = build, B
rm.install_term_handler()  # what main() does first
run = rm.Run("sig", repo=%(repo)r)
rm.run_devsession(run, rm.SmokeLock(), repeats=1, sim_factory=Sim,
                  install_and_launch=lambda u, i: 1, settle_s=0)
"""

CHILD_APPMEM = r"""
import os, sys, time
sys.path.insert(0, %(perf)r)
import appmem, run_matrix as rm
marker = %(marker)r
appmem.OUT_ROOT = %(out)r
rm.LOCK_PATH = %(lock)r

class Sim:
    udid = None
    def __init__(s, *a, **k): pass
    def create(s):
        s.udid = "U"; open(marker, "a").write("created\n"); return "U"
    def delete(s):
        if s.udid: open(marker, "a").write("deleted\n")
        s.udid = None; return True

appmem.Simulator = Sim
appmem.listing_text = lambda: "(fake listing)\n"
appmem.simctl = lambda *a, **k: ""
appmem.quiet_machine = lambda udid: []
appmem.unpack = lambda path, run_dir: "/x.app"
def launch(*a, **k):
    open(marker, "a").write("launched\n")
    time.sleep(60)
appmem.one_launch = launch
orig = time.sleep
appmem.time.sleep = lambda s: orig(min(s, 0.1))
sys.exit(appmem.main(["run", "--run-id", "sig", "--app", "/x.app", "--proof", "--launches", "1"]))
"""


class SigtermTest(unittest.TestCase):
    """Review 4: a real SIGTERM to a child deletes the simulator (and shuts Bazel down)."""

    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0089-sig-")
        self.marker = os.path.join(self.d, "marker")
        self.repo = os.path.join(self.d, "repo")
        for rel in edits.all_paths():
            write(os.path.join(self.repo, rel), read(os.path.join(edits.REPO, rel), "rb"))

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def run_child(self, code, wait_for):
        p = subprocess.Popen([sys.executable, "-I", "-c", code], stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, text=True)
        t0 = time.time()
        while time.time() - t0 < 30:
            if os.path.exists(self.marker) and wait_for in read(self.marker):
                break
            time.sleep(0.1)
        else:
            p.kill()
            self.fail("the child never reached %r: %s" % (wait_for, p.communicate()[1][-1500:]))
        p.send_signal(signal.SIGTERM)
        _out, err = p.communicate(timeout=30)
        return p.returncode, read(self.marker).split(), err

    def test_T_0089_AC1_sigterm_during_a_dev_session_build_deletes_the_simulator(self):
        code = CHILD_DEVSESSION % {"perf": rm.HERE, "marker": self.marker, "repo": self.repo,
                                   "out": os.path.join(self.d, "out"), "ob": os.path.join(self.d, "ob-")}
        rc, events, err = self.run_child(code, "building")
        self.assertEqual(rc, 143, err[-1500:])
        self.assertEqual(events[0], "created")
        self.assertIn("deleted", events)
        self.assertEqual(events[-1], "bazel-shutdown")  # after the simulator, in the same finally
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()),
                         edits.tree_hash(edits.REPO, edits.all_paths()))  # the edits were reverted

    def test_T_0089_AC1_sigterm_during_an_appmem_launch_deletes_the_simulator(self):
        code = CHILD_APPMEM % {"perf": rm.HERE, "marker": self.marker,
                               "out": os.path.join(self.d, "out"), "lock": os.path.join(self.d, "lk")}
        rc, events, err = self.run_child(code, "launched")
        self.assertEqual(rc, 143, err[-1500:])
        self.assertEqual(events, ["created", "launched", "deleted"])


class LockTest(TempPrefix):
    """Review 5: appmem, regen-check and resolve never start inside a timed window."""

    def hold_exclusive(self):
        fd = os.open(rm.LOCK_PATH, os.O_RDWR | os.O_CREAT, 0o644)
        fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
        self.addCleanup(os.close, fd)

    def test_T_0089_AC1_regen_check_and_resolve_refuse_inside_a_timed_window(self):
        self.hold_exclusive()
        with self.assertRaises(lockmod.LockBusy):
            rm.regen_check("x", "main", clone_fn=lambda *a: self.fail("cloned inside the window"))
        with self.assertRaises(lockmod.LockBusy):
            rm.resolve("y", tree="main", clone_fn=lambda *a: self.fail("cloned inside the window"))

    def test_T_0089_AC1_appmem_proof_takes_the_lock_shared_and_a_result_run_exclusively(self):
        self.assertIsInstance(appmem.lock_fn(True), lockmod.SharedProbe)
        self.assertIsInstance(appmem.lock_fn(False), lockmod.PerfLock)
        self.hold_exclusive()
        saved = appmem.OUT_ROOT
        appmem.OUT_ROOT = os.path.join(self.root, "am")
        try:
            with self.assertRaises(lockmod.LockBusy):
                appmem.run("z", app="/x.app", proof=True)
        finally:
            appmem.OUT_ROOT = saved


class RegenCheckResultTest(TempPrefix):
    """Review 6: a failed pub get or a dirty clone is never "RESULT: OK"."""

    def setUp(self):
        super().setUp()
        self.repo, _sha = tiny_repo(self.root)

    def test_T_0089_AC1_failed_pub_get_fails_regen_check(self):
        rc = rm.regen_check("pg", "main", pub_get_fn=lambda root: 69,
                            verify_fn=lambda root, log: self.fail("verified after a failed pub get"),
                            clone_fn=lambda repo, ref, dest: rm.clone_at(self.repo, ref, dest))
        self.assertEqual(rc, 1)
        with open(os.path.join(rm.OUT_ROOT, "pg", "regen-check.log")) as f:
            log = f.read()
        self.assertIn("RESULT: 1 problem(s)", log)

    def test_T_0089_AC1_dirty_clone_at_teardown_fails_regen_check(self):
        def verify(root, log):
            with open(os.path.join(root, "left-behind.txt"), "w") as f:
                f.write("x")
            return []
        rc = rm.regen_check("dt", "main", pub_get_fn=lambda root: 0, verify_fn=verify,
                            clone_fn=lambda repo, ref, dest: rm.clone_at(self.repo, ref, dest))
        self.assertEqual(rc, 1)
        with open(os.path.join(rm.OUT_ROOT, "dt", "regen-check.log")) as f:
            log = f.read()
        self.assertIn("clone not clean at teardown", log)
        self.assertNotIn("RESULT: OK", log)


class GitStatusTest(unittest.TestCase):
    """Review 7: a failing `git status` is never a clean tree."""

    def test_T_0089_AC1_failing_git_status_is_not_a_clean_tree(self):
        d = tempfile.mkdtemp(prefix="mc-t0089-nogit-")  # not a repository: git status fails
        try:
            with self.assertRaises(RuntimeError):
                rm.git_dirty(d)
            with self.assertRaises(RuntimeError):
                edits.git_status(d)

            class R:
                tree = {"root": os.path.join(d, "src")}
                editor = edits.Editor(d, regen=False)
            os.makedirs(R.tree["root"])
            saved = rm.rm_tree
            rm.rm_tree = lambda p: None
            try:
                dirty = rm.teardown_tree(R())
            finally:
                rm.rm_tree = saved
            self.assertTrue(dirty and dirty[0].startswith("not verified"), dirty)
        finally:
            shutil.rmtree(d, ignore_errors=True)


if __name__ == "__main__":
    unittest.main()
