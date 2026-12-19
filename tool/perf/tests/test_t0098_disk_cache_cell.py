"""T-0098: the A/B full-cache-hit cell (`--clean BUILD:ARM:dc`): each side fills its own disk cache with
one unmeasured build, then every measured repeat runs on a fresh output base against that cache."""
import json
import os
import unittest

import helpers  # noqa: F401
import run_matrix as rm
from test_t0089_ac1 import AbRunTest


class DiskCacheCellTest(AbRunTest):
    def setUp(self):
        super().setUp()
        inner = rm.run_build
        self.caches = []

        def spy(bz, build, arm, d, perf_lock=None, explain=False, disk_cache=None, **kw):
            st = inner(bz, build, arm, d, perf_lock, explain=explain, disk_cache=disk_cache, **kw)
            self.caches.append((os.path.relpath(st["dir"], rm.OUT_ROOT), disk_cache, bz.output_base))
            return st

        rm.run_build = spy

    def test_T_0098_full_cache_hit_cell_fills_one_cache_per_side_then_measures_against_it(self):
        _run, s, recs = self.run_ab(control=None, clean_cells=[("B1", "D", "dc")])
        dc = [c for c in self.caches if "/Cdc/" in c[0]]
        fills = [c for c in dc if c[0].endswith("/fill")]
        timed = [c for c in dc if "/p0" in c[0]]
        self.assertEqual(len(fills), 2)
        self.assertEqual(len(timed), 2)
        side = lambda c: c[0].split("/")[2]  # <run>/AB/<side>/...
        cache = {side(c): c[1] for c in fills}
        self.assertTrue(cache["A"] and cache["B"] and cache["A"] != cache["B"])
        for c in timed:
            self.assertEqual(c[1], cache[side(c)], "a measured repeat used another side's cache")
        self.assertEqual(len({c[2] for c in dc}), 4, "a measured repeat reused an output base")
        kept = [r for r in recs if r.get("ab", {}).get("cell") == "B1-Cdc" and "stats" in r]
        self.assertEqual(sorted(r["ab"]["side"] for r in kept), ["A", "B"], "the fill build was recorded")
        self.assertNotIn("B1-Cdc", s["short"])

    def test_T_0098_plain_clean_cells_still_run_without_a_disk_cache(self):
        self.run_ab(control=None, clean_cells=[("B1", "D")])
        clean = [c for c in self.caches if "/C/p" in c[0]]
        self.assertTrue(clean and all(c[1] is None for c in clean))


if __name__ == "__main__":
    unittest.main()
