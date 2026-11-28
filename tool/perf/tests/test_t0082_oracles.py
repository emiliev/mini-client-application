"""T-0082 oracles and parsing on synthetic logs (O1 root causes, O4 output diff, BEP and trace)."""
import gzip
import json
import os
import shutil
import tempfile
import unittest
import zipfile

import helpers  # noqa: F401
import buildstats
import oracles


def spawn(m, label, outs, ins, hit=False, argv=("tool",), env=None, cacheable=True, out_digest="o"):
    return {"mnemonic": m, "targetLabel": label, "listedOutputs": outs,
            "inputs": [{"path": p, "digest": {"hash": h}} for p, h in ins.items()],
            "actualOutputs": [{"path": o, "digest": {"hash": out_digest}} for o in outs],
            "commandArgs": list(argv), "environmentVariables": [{"name": k, "value": v}
                                                                for k, v in (env or {}).items()],
            "cacheHit": hit, "cacheable": cacheable, "remotable": True}


def write_log(path, spawns):
    with gzip.open(path, "wt") as f:
        for sp in spawns:
            f.write(json.dumps(sp, indent=2))  # concatenated pretty-printed objects (F-0008)


class O1Test(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0082-o1-")

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def test_T_0082_AC4_o1_traces_a_miss_to_a_non_deterministic_producer(self):
        gen_out = "bazel-out/cfg-a/bin/p/gen.dart"
        a = [spawn("Gen", "//p:gen", [gen_out], {"p/in.txt": "1"}, out_digest="g1"),
             spawn("K", "//p:lib", ["bazel-out/cfg-a/bin/p/lib.dill"],
                   {"bazel-out/cfg-a/bin/p/gen.dart": "g1"}),
             spawn("K", "//p:ok", ["bazel-out/cfg-a/bin/p/ok.dill"], {"p/ok.dart": "5"})]
        b = [spawn("Gen", "//p:gen", ["bazel-out/cfg-b/bin/p/gen.dart"], {"p/in.txt": "1"},
                   cacheable=False, out_digest="g2"),
             spawn("K", "//p:lib", ["bazel-out/cfg-b/bin/p/lib.dill"],
                   {"bazel-out/cfg-b/bin/p/gen.dart": "g2"}),
             spawn("K", "//p:ok", ["bazel-out/cfg-b/bin/p/ok.dill"], {"p/ok.dart": "5"}, hit=True)]
        pa, pb = os.path.join(self.d, "a.json.gz"), os.path.join(self.d, "b.json.gz")
        write_log(pa, a)
        write_log(pb, b)
        r = oracles.o1(pa, pb)
        self.assertEqual((r["cacheable_b"], r["hits_b"], r["misses_b"]), (2, 1, 1))
        self.assertEqual(r["hit_rate"], 0.5)
        self.assertEqual(r["root_causes"], {"non-deterministic producer": 1})
        self.assertEqual(r["uncacheable_by_mnemonic"], {"Gen": 1})

    def test_T_0082_AC4_o1_names_argv_and_source_leaks(self):
        a = [spawn("K", "//p:x", ["bazel-out/c/bin/p/x"], {"p/x.dart": "1"}, argv=("t", "/a/root")),
             spawn("K", "//p:y", ["bazel-out/c/bin/p/y"], {"external/r/f": "1"})]
        b = [spawn("K", "//p:x", ["bazel-out/c/bin/p/x"], {"p/x.dart": "1"}, argv=("t", "/b/root")),
             spawn("K", "//p:y", ["bazel-out/c/bin/p/y"], {"external/r/f": "2"})]
        pa, pb = os.path.join(self.d, "a.json.gz"), os.path.join(self.d, "b.json.gz")
        write_log(pa, a)
        write_log(pb, b)
        r = oracles.o1(pa, pb, roots=[("<a>", "/a/root"), ("<b>", "/b/root")])
        self.assertEqual(r["root_causes"], {"argv differs": 1, "source or external input differs": 1})
        self.assertIn("<b>", json.dumps(r["examples"]))
        self.assertNotIn("/b/root", json.dumps(r["examples"]))


class O4Test(unittest.TestCase):
    def test_T_0082_AC4_o4_lists_differing_files_and_ignores_signatures(self):
        d = tempfile.mkdtemp(prefix="mc-t0082-o4-")
        try:
            for n, sig in (("1", b"sigA"), ("2", b"sigB")):
                os.makedirs(os.path.join(d, n))
                with zipfile.ZipFile(os.path.join(d, n, "cfg__app.ipa"), "w") as z:
                    z.writestr("Payload/x.app/data.bin", b"same")
                    z.writestr("Payload/x.app/_CodeSignature/CodeResources", sig)
            m1 = {"cfg/bin/app/a.dill": "1", "cfg/bin/app/b.dill": "2", "cfg/bin/app/app.ipa": "s1"}
            m2 = {"cfg/bin/app/a.dill": "1", "cfg/bin/app/b.dill": "3", "cfg/bin/app/app.ipa": "s2"}
            r = oracles.o4(m1, m2, [os.path.join(d, "1", "cfg__app.ipa")],
                           [os.path.join(d, "2", "cfg__app.ipa")])
            self.assertEqual(r["differing"], 2)
            self.assertEqual(r["differing_unexplained"], ["cfg/bin/app/b.dill"])
            self.assertEqual(r["bundles"]["cfg__app.ipa"]["differing_after_strip"], [])
            self.assertFalse(r["identical"])
        finally:
            shutil.rmtree(d, ignore_errors=True)


class ParseTest(unittest.TestCase):
    def test_T_0082_AC1_bep_and_trace_parsing(self):
        d = tempfile.mkdtemp(prefix="mc-t0082-parse-")
        try:
            bep = os.path.join(d, "bep.json")
            with open(bep, "w") as f:
                f.write(json.dumps({"started": {"startTimeMillis": "1000", "command": "build"}}) + "\n")
                f.write(json.dumps({"buildMetrics": {"actionSummary": {
                    "actionsExecuted": "7", "actionsCreated": "9",
                    "actionData": [{"mnemonic": "DartKernel", "actionsExecuted": "5"},
                                   {"mnemonic": "Symlink", "actionsExecuted": "0"}],
                    "runnerCount": [{"name": "worker", "count": 5}],
                    "actionCacheStatistics": {"hits": 3, "misses": 7, "missDetails": [
                        {"reason": "NOT_CACHED", "count": 7}, {"reason": "X"}]}},
                    "timingMetrics": {"wallTimeInMs": "1500", "criticalPathTime": "0.5s"},
                    "workerMetrics": [{"mnemonic": "DartKernel", "processId": 4, "isMultiplex": True,
                                       "workerStats": [{"workerMemoryInKb": 100},
                                                       {"workerMemoryInKb": 300}],
                                       "actionsExecuted": "5"}]}}) + "\n")
            b = buildstats.parse_bep(bep)
            self.assertEqual((b["actions_executed"], b["action_cache"]["hits"]), (7, 3))
            self.assertEqual(b["by_mnemonic"], {"DartKernel": 5})
            self.assertEqual(b["action_cache"]["miss_reasons"], {"NOT_CACHED": 7})
            self.assertEqual(b["timing_ms"]["criticalPathTime"], 500.0)
            self.assertEqual(b["workers"][0]["mem_kb"], 300)
            trace = {"otherData": {"profile_start_ts": 1000000}, "traceEvents": [
                {"cat": "build phase marker", "name": "Init", "ph": "i", "ts": 0},
                {"cat": "build phase marker", "name": "Build artifacts", "ph": "i", "ts": 2000000},
                {"cat": "critical path component", "name": "action 'DartKernel //a'", "ph": "X",
                 "ts": 2000000, "dur": 3000000},
                {"cat": "action processing", "name": "x", "ph": "X", "ts": 2500000, "dur": 1000000,
                 "args": {"mnemonic": "DartKernel"}}]}
            totals, windows = buildstats.phases(trace)
            self.assertEqual(totals, {"Init": 2000.0, "Build artifacts": 3000.0})
            self.assertEqual(windows[1], ("Build artifacts", 1002.0, 1005.0))
            cp = buildstats.critical_path(trace)
            self.assertEqual((cp["total_ms"], cp["components"][0][1]), (3000.0, 3000.0))
            iv = buildstats.action_intervals(trace)
            self.assertEqual(iv, [("kernel", 1002.5, 1003.5)])
            tree = [(1.0, 10, 0, 1), (2.6, 50, 0, 1), (4.0, 30, 0, 1)]  # t0 = 1000.5 epoch s
            ph, fam = buildstats.phase_peaks(tree, 1000.5, windows, iv)
            self.assertEqual(ph, {"Init": 10, "Build artifacts": 50})
            self.assertEqual(fam, {"kernel": 50})
        finally:
            shutil.rmtree(d, ignore_errors=True)


if __name__ == "__main__":
    unittest.main()
