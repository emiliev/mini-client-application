"""T-0089-AC1: the `ab` fixes (P-135), runs from a private clone (`--tree`), and edits that regenerate
committed code (ADR-0019).

Bazel, the measured build and the code generators are faked: nothing here starts a Bazel server or
runs a generator, and nothing touches the checkout. Clones are made of a throwaway git repository in
a temporary directory (`git` runs; it is the thing under test).
"""
import fcntl
import json
import os
import shutil
import subprocess
import tempfile
import unittest

import helpers  # noqa: F401
import edits
import lock as lockmod
import run_matrix as rm


def git(cwd, *args):
    return subprocess.run(["git"] + list(args), cwd=cwd, capture_output=True, text=True, check=True,
                          env=dict(os.environ, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@example.invalid",
                                   GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@example.invalid")
                          ).stdout.strip()


def tiny_repo(root, files=None):
    """A git repository with one commit (and a second on branch `other`). Returns (path, sha)."""
    repo = os.path.join(root, "repo")
    os.makedirs(repo)
    git(repo, "init", "-q", "-b", "main")
    for rel, data in (files or {"a.txt": b"one\n"}).items():
        os.makedirs(os.path.dirname(os.path.join(repo, rel)) or repo, exist_ok=True)
        with open(os.path.join(repo, rel), "wb") as f:
            f.write(data)
    git(repo, "add", "-A")
    git(repo, "commit", "-q", "-m", "one")
    sha = git(repo, "rev-parse", "HEAD")
    git(repo, "checkout", "-q", "-b", "other")
    with open(os.path.join(repo, "a.txt"), "ab") as f:
        f.write(b"two\n")
    git(repo, "commit", "-q", "-am", "two")
    git(repo, "checkout", "-q", "main")
    return repo, sha


def rec(cell, pair, side, wall, inv="i1", valid=True, spawns=3):
    r = {"ab": {"cell": cell, "pair": pair, "side": side}, "invocation": inv,
         "stats": {"exit": 0, "contaminated": False, "wall_precise_s": wall, "cpu_s": 10.0,
                   "tree_peak_footprint": 100, "executed_spawns": spawns}}
    if not valid:
        r["timing_valid"] = False
    return r


class TempPrefix(unittest.TestCase):
    """OUT_ROOT and OB_PREFIX under a temporary directory (rm_tree accepts the patched prefix)."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0089-")
        self.saved_paths = (rm.OUT_ROOT, rm.OB_PREFIX, rm.LOCK_PATH)
        rm.OUT_ROOT = os.path.join(self.root, "out")
        rm.OB_PREFIX = os.path.join(self.root, "ob-")
        rm.LOCK_PATH = os.path.join(self.root, "perf.lock")

    def tearDown(self):
        rm.OUT_ROOT, rm.OB_PREFIX, rm.LOCK_PATH = self.saved_paths
        shutil.rmtree(self.root, ignore_errors=True)


# --- P-135 a: shared-machine and smoke runs probe the perf lock ------------------------------------
class LockProbeTest(TempPrefix):
    def test_T_0089_AC1_shared_machine_run_refuses_inside_a_timed_window(self):
        fd = os.open(rm.LOCK_PATH, os.O_RDWR | os.O_CREAT, 0o644)
        try:
            fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)  # a timed run holds the window
            with self.assertRaises(lockmod.LockBusy) as cm:
                with lockmod.SharedProbe(rm.LOCK_PATH):
                    pass
            self.assertIn("timed run", str(cm.exception))
            with self.assertRaises(lockmod.LockBusy):
                rm.non_exclusive_lock([])
        finally:
            os.close(fd)

    def test_T_0089_AC1_untimed_run_makes_a_later_timed_run_refuse(self):
        stack, lk = rm.non_exclusive_lock([])
        with stack:
            self.assertIsInstance(lk, rm.SmokeLock)
            with self.assertRaises(lockmod.LockBusy):
                with lockmod.PerfLock(path=rm.LOCK_PATH, procs_fn=lambda: [], load_fn=lambda: 0.0):
                    pass
            with lockmod.SharedProbe(rm.LOCK_PATH):  # two untimed runs coexist
                pass
        with lockmod.PerfLock(path=rm.LOCK_PATH, procs_fn=lambda: [], load_fn=lambda: 0.0):
            pass  # released afterwards: the timed run starts

    def test_T_0089_AC1_run_cells_shared_machine_goes_through_the_probe(self):
        saved = (rm.envmod.capture, rm.calibrate, rm.leftover_edits)
        rm.envmod.capture, rm.calibrate = (lambda *a, **k: {}), (lambda: {})
        rm.leftover_edits = lambda run: []
        fd = os.open(rm.LOCK_PATH, os.O_RDWR | os.O_CREAT, 0o644)
        try:
            fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
            with self.assertRaises(lockmod.LockBusy):
                rm.run_cells("p", ["series:B1"], counts_only=True, shared_machine=True)
        finally:
            os.close(fd)
            rm.envmod.capture, rm.calibrate, rm.leftover_edits = saved


# --- P-135 b, c: pairing ---------------------------------------------------------------------------
class AbSummaryTest(unittest.TestCase):
    def test_T_0089_AC1_summary_pairs_only_records_of_this_invocation(self):
        rs = [rec("B1-E03", 0, "A", 20.0, inv="old"), rec("B1-E03", 0, "B", 2.0, inv="old"),
              rec("B1-E03", 0, "A", 10.0, inv="new"), rec("B1-E03", 0, "B", 9.0, inv="new")]
        s = rm.ab_summary(rs, invocation="new")
        self.assertEqual(s["cells"]["B1-E03"]["wall_precise_s"]["geomean"], 0.9)
        self.assertEqual(s["cells"]["B1-E03"]["wall_precise_s"]["n"], 1)

    def test_T_0089_AC1_cell_with_fewer_pairs_than_requested_is_inconclusive(self):
        rs = [rec("B1-E11", 0, "A", 4.0), rec("B1-E11", 0, "B", 4.0),
              rec("B1-E03", 0, "A", 10.0), rec("B1-E03", 0, "B", 9.0)]
        s = rm.ab_summary(rs, requested={"B1-E11": 1, "B1-E03": 4})
        self.assertTrue(s["verdict"].startswith("inconclusive (fewer pairs"), s["verdict"])
        self.assertEqual(s["short"], {"B1-E03": {"pairs": 1, "requested": 4}})
        self.assertTrue(rm.ab_summary(rs, requested={"B1-E11": 1, "B1-E03": 1})["verdict"]
                        .startswith("conclusive"))

    def test_T_0089_AC1_contaminated_repeats_keep_their_counts_never_their_timings(self):
        a, b = rec("B1-C", 0, "A", 60.0, spawns=672), rec("B1-C", 0, "B", 35.0, spawns=516)
        b["stats"]["contaminated"] = True
        s = rm.ab_summary([a, b], control=None)
        self.assertEqual(s["cells"], {})
        self.assertEqual(s["counts"]["B1-C"]["executed_spawns"], {"A": [672], "B": [516]})

    def test_T_0089_AC1_old_against_new_rules_runs_without_a_control_cell(self):
        rs = [rec("B1-C", 0, "A", 60.0), rec("B1-C", 0, "B", 35.0)]
        s = rm.ab_summary(rs, control=None, requested={"B1-C": 1})
        self.assertTrue(s["verdict"].startswith("complete (no control"), s["verdict"])
        s = rm.ab_summary(rs, control=None, requested={"B1-C": 2})
        self.assertTrue(s["verdict"].startswith("inconclusive (fewer pairs"), s["verdict"])

    def test_T_0089_AC1_timing_invalid_records_give_counts_never_ratios(self):
        rs = [rec("B1-E11", 0, "A", 4.0, valid=False, spawns=5),
              rec("B1-E11", 0, "B", 2.0, valid=False, spawns=4)]
        s = rm.ab_summary(rs)
        self.assertEqual(s["cells"], {})
        self.assertEqual(s["counts"]["B1-E11"]["executed_spawns"], {"A": [5], "B": [4]})
        self.assertTrue(s["verdict"].startswith("inconclusive"))


class AbRunTest(TempPrefix):
    """run_ab with clones, Bazel and builds faked; contamination injected per call."""

    def setUp(self):
        super().setUp()
        self.saved = (rm.run_build, rm.Bazel, rm.cooldown)
        rm.cooldown = lambda *a, **k: 0
        self.calls = []
        self.contaminate = set()

        class B:
            def __init__(s, ob, repo, batch=False, startup=(), env=None):
                s.output_base, s.repo = ob, repo

            def shutdown(s):
                pass

            def server_pid(s):
                return None

        def fake_build(bz, build, arm, d, perf_lock=None, explain=False, disk_cache=None,
                       classes=None, keep_outputs=False, poll=1.0, bare=False):
            side = "A" if "-abA" in bz.repo else "B"
            d = rm.fresh_dir(d)
            with open(os.path.join(d, "stats.json"), "w") as f:
                f.write("{}")
            with open(os.path.join(bz.repo, edits.EDITS["E03"].path), "rb") as f:
                body = f.read()
            self.calls.append((side, os.path.relpath(d, rm.OUT_ROOT), edits.sha(body)))
            n = len(self.calls)
            null = "warm-null" in d or "/N/" in d or "/NR/" in d
            cont = n in self.contaminate
            return {"exit": 0, "dir": d, "exec_log_present": True, "contaminated": cont,
                    "contamination": [{"x": 1}] if cont else [], "executed_spawns": 0 if null else 3,
                    "wall_precise_s": 5.0, "cpu_s": 1.0, "tree_peak_footprint": 1}

        rm.run_build = fake_build
        rm.Bazel = B

    def tearDown(self):
        rm.run_build, rm.Bazel, rm.cooldown = self.saved
        super().tearDown()

    def fake_clone(self, repo, ref, dest):
        for rel in edits.all_paths():
            os.makedirs(os.path.join(dest, os.path.dirname(rel)), exist_ok=True)
            data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO,
                                  capture_output=True, check=True).stdout
            with open(os.path.join(dest, rel), "wb") as f:
                f.write(data)
        return ref

    def run_ab(self, **kw):
        run = rm.Run("ab", repo=edits.REPO)
        s = rm.run_ab(run, object(), "base", builds=["B1"], edit_ids=["E03"], pairs=2, clean_pairs=1,
                      branch_ref="head", clone_fn=self.fake_clone, **kw)
        with open(run.results_path) as f:
            return run, s, [json.loads(ln) for ln in f]

    def test_T_0089_AC1_contaminated_ab_repeat_is_remeasured_with_a_fresh_variant(self):
        # Calls: A warm-clean 1, A null 2, B warm-clean 3, B null 4, A E03 warm-up 5, B warm-up 6,
        # pair 0: A 7 (contaminated), A again 8, B 9.
        self.contaminate = {7}
        run, s, recs = self.run_ab()
        e03 = [c for c in self.calls if "/E03/v" in c[1]]
        self.assertEqual([c[0] for c in e03], ["A", "A", "B", "B", "A"])
        self.assertNotEqual(e03[0][2], e03[1][2], "the re-measurement reused the variant")
        disc = [r for r in recs if r.get("discarded")]
        self.assertEqual(len(disc), 1)
        self.assertEqual(disc[0]["ab"], {"cell": "B1-E03", "pair": 0, "side": "A"})
        self.assertEqual(s["cells"]["B1-E03"]["wall_precise_s"]["n"], 2)
        kept = [r for r in recs if r.get("cell") == "AB-B1-E03" and "stats" in r]
        self.assertEqual(sorted(r["variant"] for r in kept if r["ab"]["side"] == "A"), [3, 4])
        self.assertTrue(all(r["invocation"] == run.invocation for r in recs))

    def test_T_0089_AC1_repeat_contaminated_every_time_leaves_the_cell_inconclusive(self):
        self.contaminate = {7, 8, 9}  # three attempts for pair 0, side A
        _run, s, recs = self.run_ab(max_attempts=3)
        self.assertEqual(len([r for r in recs if r.get("discarded")]), 3)
        self.assertEqual(s["short"]["B1-E03"], {"pairs": 1, "requested": 2})
        self.assertTrue(s["verdict"].startswith("inconclusive"))

    def test_T_0089_AC1_null_and_restart_pairs_and_clean_arms(self):
        _run, s, recs = self.run_ab(null_pairs=2, nr_pairs=1, clean_cells=[("B1", "D"), ("B1", "T")])
        cells = sorted({r["ab"]["cell"] for r in recs if r.get("ab") and "stats" in r})
        self.assertEqual(cells, ["B1-C", "B1-CT", "B1-E03", "B1-E11", "B1-N", "B1-NR"])
        n = [r["ab"]["side"] for r in recs if r.get("ab", {}).get("cell") == "B1-N" and "stats" in r]
        self.assertEqual(n, ["A", "B", "B", "A"])
        self.assertEqual(set(s["short"]), set())

    def test_T_0089_AC1_no_control_adds_no_control_cell(self):
        _run, s, recs = self.run_ab(control=None)
        self.assertNotIn("B1-E11", {r["ab"]["cell"] for r in recs if r.get("ab")})
        self.assertTrue(s["verdict"].startswith("complete"), s["verdict"])

    def test_T_0089_AC1_failed_clone_is_cleaned_up_and_fails_the_cell(self):
        made = []

        def bad_clone(repo, ref, dest):
            if ref == "head":
                os.makedirs(dest)  # a half-made clone
                made.append(dest)
                raise subprocess.CalledProcessError(128, ["git", "clone"])
            os.makedirs(dest)
            made.append(dest)
            return "sha-a"

        run = rm.Run("abfail", repo=edits.REPO)
        with self.assertRaises(rm.SeriesFailure):
            rm.run_ab(run, object(), "base", builds=["B1"], branch_ref="head", clone_fn=bad_clone)
        self.assertEqual(len(made), 2)
        for d in made:
            self.assertFalse(os.path.exists(os.path.dirname(d)), d)
        self.assertEqual(self.calls, [])  # nothing was built


class AbCliTest(TempPrefix):
    def test_T_0089_AC1_run_cells_ab_without_a_base_is_refused(self):
        self.assertEqual(rm.run_cells("x", ["ab"]), 2)
        self.assertFalse(os.path.exists(os.path.join(rm.OUT_ROOT, "x")))  # refused before any run

    def test_T_0089_AC1_cli_refuses_a_timed_run_without_tree(self):
        self.assertEqual(rm.main(["run", "--run-id", "x", "--cells", "series:B1"]), 2)


# --- clone_at, --tree ------------------------------------------------------------------------------
class TreeTest(TempPrefix):
    def setUp(self):
        super().setUp()
        self.repo, self.sha = tiny_repo(self.root)

    def test_T_0089_AC1_clone_at_reads_the_commit_back_from_the_clone(self):
        dest = rm.OB_PREFIX + "c/src"
        self.assertEqual(rm.clone_at(self.repo, "main", dest), self.sha)
        self.assertEqual(rm.git_head(dest), self.sha)
        other = rm.clone_at(self.repo, "other", rm.OB_PREFIX + "d/src")
        self.assertNotEqual(other, self.sha)

    def test_T_0089_AC1_clone_of_a_missing_ref_fails_and_leaves_nothing(self):
        dest = rm.OB_PREFIX + "c/src"
        with self.assertRaises(rm.CloneFailed):
            rm.clone_at(self.repo, "no-such-ref", dest)
        self.assertFalse(os.path.exists(os.path.dirname(dest)))

    def test_T_0089_AC1_tree_run_builds_a_private_clone_and_every_record_carries_its_commit(self):
        run = rm.Run("t", repo=self.repo)
        rm.setup_tree(run, "main")
        self.assertNotEqual(run.repo, self.repo)
        self.assertTrue(run.repo.startswith(rm.OB_PREFIX))
        self.assertEqual(rm.git_head(run.repo), self.sha)
        self.assertEqual(run.editor.root, run.repo)
        run.record({"cell": "x", "stats": {"tree_commit": self.sha}})
        with self.assertRaises(rm.SeriesFailure):  # a build of another commit fails its cell
            run.record({"cell": "y", "stats": {"tree_commit": "f" * 40}})
        with open(run.results_path) as f:
            recs = [json.loads(ln) for ln in f]
        self.assertEqual([r["tree"]["commit"] for r in recs], [self.sha, self.sha])
        self.assertEqual(recs[1]["tree_mismatch"], "f" * 40)
        root = run.repo
        self.assertEqual(rm.teardown_tree(run), [])
        self.assertFalse(os.path.exists(root))

    def test_T_0089_AC1_teardown_reports_a_clone_that_is_not_byte_identical(self):
        run = rm.Run("t2", repo=self.repo)
        rm.setup_tree(run, "main")
        with open(os.path.join(run.repo, "stray.txt"), "w") as f:
            f.write("x")
        self.assertEqual(rm.teardown_tree(run), ["?? stray.txt"])

    def test_T_0089_AC1_run_build_records_the_commit_and_fails_when_the_tree_moves(self):
        clone = rm.OB_PREFIX + "rb/src"
        rm.clone_at(self.repo, "main", clone)
        other = git(self.repo, "rev-parse", "other")
        git(clone, "fetch", "-q", self.repo, "other")

        class Fake:
            output_base, repo, env = rm.OB_PREFIX + "none", clone, None

            def __init__(s, cmd):
                s.cmd = cmd

            def argv(s, command, args):
                return ["/bin/sh", "-c", s.cmd]

            def server_pid(s):
                return None

        saved = rm.power_state
        rm.power_state = lambda: {"source": "ac", "low_power": False, "ok": True}
        try:
            d = os.path.join(self.root, "cells")
            st = rm.run_build(Fake("true"), "B1", "D", os.path.join(d, "a"), None, poll=0.2, bare=True)
            self.assertEqual(st["tree_commit"], self.sha)
            self.assertIsNone(st["tree_moved"])
            st = rm.run_build(Fake("git checkout -q --detach %s" % other), "B1", "D",
                              os.path.join(d, "b"), None, poll=0.2, bare=True)
            self.assertEqual(st["tree_moved"], [self.sha, other])
            self.assertTrue(st["contaminated"])
            with self.assertRaises(rm.SeriesFailure):
                rm.require_ok(st, "moved")
        finally:
            rm.power_state = saved


# --- regeneration ----------------------------------------------------------------------------------
class FakeGen:
    """Stands in for tool/gen.sh: writes a 'generated' file derived from the package's inputs, and
    creates one new file, as a generator would."""

    def __init__(self, fail=False):
        self.calls = []
        self.fail = fail

    def __call__(self, root, pkgs):
        self.calls.append(list(pkgs))
        for pkg in pkgs:
            ins = []
            for dp, _dns, fns in os.walk(os.path.join(root, pkg)):
                for fn in sorted(fns):
                    if fn.endswith((".dart", ".arb", ".feature")) and ".g." not in fn:
                        with open(os.path.join(dp, fn), "rb") as f:
                            ins.append(edits.sha(f.read()))
            with open(os.path.join(root, pkg, "lib", "inputs.g.dart"), "w") as f:
                f.write("// GENERATED %s\n" % edits.sha("".join(sorted(ins)).encode()))
            with open(os.path.join(root, pkg, "lib", "new.g.dart"), "w") as f:
                f.write("// GENERATED new\n")
        return {"exit": 1 if self.fail else 0, "s": 0.01, "tail": "boom" if self.fail else ""}


class RegenTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0089-regen-")
        for rel in edits.all_paths():
            os.makedirs(os.path.join(self.root, os.path.dirname(rel)), exist_ok=True)
            data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO,
                                  capture_output=True, check=True).stdout
            with open(os.path.join(self.root, rel), "wb") as f:
                f.write(data)
        self.gen_file = os.path.join(edits.F_DIR, "lib", "inputs.g.dart")
        with open(os.path.join(self.root, self.gen_file), "w") as f:
            f.write("// GENERATED committed\n")
        self.watch = edits.all_paths() + [self.gen_file]
        self.before = edits.tree_hash(self.root, self.watch)

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def test_T_0089_AC1_generator_inputs_are_the_regenerating_edits(self):
        regen = sorted(e.id for e in edits.EDITS.values() if e.regen)
        self.assertEqual(regen, ["E07", "E09", "E13"])
        for eid in regen:
            self.assertEqual(edits.EDITS[eid].regen, (edits.F_DIR,))

    def test_T_0089_AC1_apply_regenerates_and_times_it_separately(self):
        gen = FakeGen()
        ed = edits.Editor(self.root, regen=True, gen_fn=gen)
        ed.apply(edits.EDITS["E07"], 2)
        self.assertEqual(gen.calls, [[edits.F_DIR]])
        rg = ed.last_regen_rec()["regen"]
        self.assertEqual(rg["exit"], 0)
        self.assertEqual(rg["s"], 0.01)
        self.assertEqual(rg["changed"], sorted([self.gen_file,
                                                os.path.join(edits.F_DIR, "lib", "new.g.dart")]))
        ed.apply(edits.EDITS["E01"], 2)  # not a generator input: no regeneration
        self.assertEqual(len(gen.calls), 1)
        self.assertEqual(ed.last_regen_rec(), {})

    def test_T_0089_AC1_apply_then_revert_restores_generated_files_byte_for_byte(self):
        ed = edits.Editor(self.root, regen=True, gen_fn=FakeGen())
        for eid in ("E07", "E09", "E13"):
            for k in (1, 2, 5):
                ed.apply(edits.EDITS[eid], k)
                self.assertNotEqual(edits.tree_hash(self.root, self.watch), self.before)
            ed.revert(edits.EDITS[eid])
            self.assertEqual(edits.tree_hash(self.root, self.watch), self.before, eid)
            self.assertFalse(os.path.exists(os.path.join(self.root, edits.F_DIR, "lib", "new.g.dart")))
        self.assertEqual(ed.pre, {})

    def test_T_0089_AC1_cumulative_regen_edits_revert_all_and_partial_revert_regenerates(self):
        gen = FakeGen()
        ed = edits.Editor(self.root, regen=True, gen_fn=gen)
        ed.apply(edits.EDITS["E07"], 3)
        ed.apply(edits.EDITS["E09"], 3)
        with open(os.path.join(self.root, self.gen_file)) as f:
            both = f.read()
        ed.revert(edits.EDITS["E09"])  # E07 still applied: its generated code is redone, not stale
        self.assertEqual(len(gen.calls), 3)
        with open(os.path.join(self.root, self.gen_file)) as f:
            only_e07 = f.read()
        self.assertNotEqual(only_e07, both)
        self.assertEqual(only_e07, FakeGenOutput.of(self.root, self.gen_file, gen))
        ed.revert_all()
        self.assertEqual(edits.tree_hash(self.root, self.watch), self.before)

    def test_T_0089_AC1_crash_state_holds_generated_pre_images_and_its_tree(self):
        state = os.path.join(self.root, "state.json")
        ed = edits.Editor(self.root, state, regen=True, gen_fn=FakeGen())
        ed.apply(edits.EDITS["E13"], 4)
        with open(state) as f:
            st = json.load(f)
        self.assertEqual(st["root"], self.root)
        self.assertIsNone(st["pre"][os.path.join(edits.F_DIR, "lib", "new.g.dart")])  # created
        again = edits.Editor.from_state(state, default_root="/nonexistent")
        self.assertEqual(again.root, self.root)
        again.revert_all()
        self.assertEqual(edits.tree_hash(self.root, self.watch), self.before)
        self.assertFalse(os.path.exists(state))

    def test_T_0089_AC1_failed_regeneration_fails_the_cell_and_still_reverts(self):
        ed = edits.Editor(self.root, regen=True, gen_fn=FakeGen(fail=True))
        with self.assertRaises(rm.SeriesFailure):
            rm.apply_edit(ed, edits.EDITS["E07"], 1)
        ed.revert_all()
        self.assertEqual(edits.tree_hash(self.root, self.watch), self.before)

    def test_T_0089_AC1_a_workspace_that_cannot_regenerate_is_refused(self):
        open(os.path.join(self.root, "MODULE.bazel"), "w").close()
        ed = edits.Editor(self.root, regen=False)
        with self.assertRaises(rm.SeriesFailure):
            rm.apply_edit(ed, edits.EDITS["E09"], 1)
        rm.apply_edit(ed, edits.EDITS["E01"], 1)  # not a generator input: fine
        ed.revert_all()

    def test_T_0089_AC1_regenerating_editor_is_the_default_in_a_real_tree(self):
        self.assertTrue(edits.Editor(edits.REPO).regen)
        self.assertFalse(edits.Editor(self.root).regen)

    def test_T_0089_AC1_verify_regen_refuses_the_checkout(self):
        with self.assertRaises(ValueError):
            edits.verify_regen(edits.REPO)

    def test_T_0089_AC1_series_records_the_regeneration_beside_the_build(self):
        out = tempfile.mkdtemp(prefix="mc-t0089-series-")
        saved = (rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX)
        rm.OUT_ROOT, rm.OB_PREFIX = os.path.join(out, "out"), os.path.join(out, "ob-")

        class B:
            def __init__(s, ob, repo, batch=False, startup=(), env=None):
                s.output_base, s.repo = ob, repo

            def shutdown(s):
                pass

            def info(s, keys):
                return {}

            def server_pid(s):
                return None

        def fake_build(bz, build, arm, d, *a, **k):
            null = any(x in d for x in ("/N/", "/NR/", "restore-null"))
            return {"exit": 0, "executed_spawns": 0 if null else 2, "pairs_executed": [],
                    "contaminated": False, "contamination": [], "dir": d, "exec_log_present": True,
                    "wall_s": 1.0}
        rm.run_build, rm.Bazel = fake_build, B
        try:
            run = rm.Run("s", repo=self.root)
            run.editor = edits.Editor(self.root, os.path.join(run.dir, edits.STATE_NAME), regen=True,
                                      gen_fn=FakeGen())
            rm.run_series(run, "B3", "D", rm.SmokeLock(), edit_ids=["E13"], repeats=2, n_null=1,
                          n_nr=0)
            with open(run.results_path) as f:
                recs = [json.loads(ln) for ln in f]
            measured = [r for r in recs if r.get("cell") == "B3-D-E13"]
            self.assertEqual(len(measured), 2)
            for r in measured:
                self.assertEqual(r["regen"]["exit"], 0)
                self.assertIn("s", r["regen"])
                self.assertNotIn("regen", r["stats"])  # never folded into the build's numbers
            self.assertTrue(any(r.get("cell") == "B3-D-E13-warmup" for r in recs))
            self.assertEqual(edits.tree_hash(self.root, self.watch), self.before)
        finally:
            rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX = saved
            shutil.rmtree(out, ignore_errors=True)


class FakeGenOutput:
    @staticmethod
    def of(root, gen_file, gen):
        """What FakeGen writes for the current inputs (recomputed in a scratch copy)."""
        scratch = tempfile.mkdtemp(prefix="mc-t0089-fg-")
        try:
            pkg = edits.F_DIR
            shutil.copytree(os.path.join(root, pkg), os.path.join(scratch, pkg))
            FakeGen()(scratch, [pkg])
            with open(os.path.join(scratch, gen_file)) as f:
                return f.read()
        finally:
            shutil.rmtree(scratch, ignore_errors=True)


# --- bounds ----------------------------------------------------------------------------------------
class BoundsTest(unittest.TestCase):
    def all_terms(self):
        for e in edits.EDITS.values():
            for b in e.builds:
                t = edits.expected_terms(e, b)
                yield e, b, t

    def test_T_0089_AC1_bounds_name_no_codegen_mnemonic(self):
        dead = {"DartCodegen", "DartSqlCodegen", "DartAggregateCodegen", "FlutterGenL10n"}
        for g, ms in edits.GROUPS.items():
            self.assertFalse(dead & set(ms), g)
        self.assertEqual(edits.RULES, "old-pins-committed-codegen")

    def test_T_0089_AC1_p132b_corrections(self):
        reach = {edits.F_BDD, edits.F_CONTRACT, edits.U_TESTS}
        for e, b, t in self.all_terms():
            for g, q in t["lo"] + t["hi"]:
                if g in ("IC", "Fmt"):  # own sources only: never a dependent
                    own = q == edits.owners(q.split(" except ")[-1])
                    self.assertTrue(own or q == edits.F_BDD, (e.id, b, q))
            self.assertNotIn("LT", [g for g, _q in t["lo"]], (e.id, b))  # constant output: hi only
            if e.id != "E11":
                for g, _q in t["lo"] + t["hi"]:
                    self.assertNotEqual(g, "CA", (e.id, b))  # debug assets have no kernel input
            if b in ("B3", "B4") and e.id != "E11":
                # t(X) links and runs are hi; lo names tests that reach X, or that list the edited
                # file directly (or the ARB's own gate test).
                for g, q in t["lo"]:
                    if g in ("L", "TR"):
                        direct = q.startswith("tests(rdeps(//..., ") and q.endswith(", 1))")
                        self.assertTrue(q in reach or direct or ".arb" in q, (e.id, b, q))

    def test_T_0089_AC1_b2_has_body_edits_that_reach_gen_snapshot(self):
        self.assertIn("E01A", rm.SERIES_EDITS["B2"])
        self.assertIn("E03A", rm.SERIES_EDITS["B2"])
        for eid in ("E01A", "E03A"):
            lo = edits.EDITS[eid].expected["device"]["lo"]
            self.assertIn(("AOT", edits.APP_LABELS), lo)
        for eid in ("E01", "E03"):  # an assert: product mode strips it, so no gen_snapshot in lo
            self.assertNotIn("AOT", [g for g, _q in edits.EDITS[eid].expected["device"]["lo"]])

    def test_T_0089_AC1_aot_edits_apply_and_revert(self):
        root = tempfile.mkdtemp(prefix="mc-t0089-aot-")
        try:
            for rel in edits.all_paths():
                os.makedirs(os.path.join(root, os.path.dirname(rel)), exist_ok=True)
                data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO,
                                      capture_output=True, check=True).stdout
                with open(os.path.join(root, rel), "wb") as f:
                    f.write(data)
            ed = edits.Editor(root, regen=False)
            for eid, needle in (("E01A", "throw StateError('mc-perf E01A v7');"),
                                ("E03A", "throw StateError('mc-perf E03A v7');")):
                pre = edits.tree_hash(root, edits.all_paths())
                ed.apply(edits.EDITS[eid], 7)
                with open(os.path.join(root, edits.EDITS[eid].path)) as f:
                    text = f.read()
                self.assertIn(needle, text)
                self.assertIn("identityHashCode(", text)
                ed.revert(edits.EDITS[eid])
                self.assertEqual(edits.tree_hash(root, edits.all_paths()), pre)
        finally:
            shutil.rmtree(root, ignore_errors=True)


if __name__ == "__main__":
    unittest.main()
