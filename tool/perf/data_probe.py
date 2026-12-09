"""Which tests need a data dependency, by evidence (T-0094 OPT 2). Counts only, no timing.

  python3 -I tool/perf/data_probe.py run --run-id ID --tree REF [--strip assets|fonts|none]
  python3 -I tool/perf/data_probe.py report RUN_DIR…

`run` makes a private clone of REF (never the checkout), optionally strips one data dependency from
every BUILD file and from `tool/bazel/defs.bzl` (`assets` = //utility/mc_fixtures_media:asset_files,
`fonts` = //utility/mc_ds_theme:fonts; the owning package's own targets keep theirs), runs
`bazel test --keep_going //...` with its own output base, and records in the run dir:
 - `cases.tsv`: every JUnit case (tool/perf/junit_cases.py), from every testlogs directory;
 - `runfiles.json`: per test target, the files and bytes its runfiles manifest stages, and its class
   (unit = dart_test, golden, bdd, app, widget = any other flutter_test);
 - `stripped.json`: which BUILD files lost the label.
Then it shuts the server down and removes the clone and the output base. A test that fails (or
changes a golden, which fails it) without the data needs the data.
"""
import argparse
import collections
import glob
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import junit_cases  # noqa: E402

LABELS = {"assets": "//utility/mc_fixtures_media:asset_files", "fonts": "//utility/mc_ds_theme:fonts"}
OWNERS = {"assets": "utility/mc_fixtures_media", "fonts": "utility/mc_ds_theme"}
GOLDEN = re.compile(r"matchesGoldenFile|mcGoldenApp|expectGolden")


def strip_label(text, label):
    """`text` without every quoted occurrence of `label` in a list, and its comma."""
    q = re.escape('"%s"' % label)
    text = re.sub(r"\n[ \t]*%s,[ \t]*(#[^\n]*)?(?=\n)" % q, "", text)  # an item on its own line
    text = re.sub(r"%s,\s*" % q, "", text)  # first of several on one line
    text = re.sub(r",\s*%s" % q, "", text)  # last of several on one line
    return re.sub(q, "", text)  # the only item: `data = []`


def strip_in_targets(text, names, label):
    """`text` (a BUILD file) with `label` stripped from the rule blocks named in `names` only.
    A rule block runs from its `name = "<n>"` line back to its opening `(` and on to the `)` at
    the start of a line that closes it."""
    out, pos = [], 0
    for m in re.finditer(r'^[A-Za-z_][A-Za-z0-9_]*\(\n(?:.*\n)*?\)\n', text, re.M):
        block = m.group(0)
        nm = re.search(r'^\s*name = "([^"]+)"', block, re.M)
        if nm and nm.group(1) in names:
            out.append(text[pos:m.start()])
            out.append(strip_label(block, label))
            pos = m.end()
    out.append(text[pos:])
    return "".join(out)


def strip_tree(root, what):
    label, owner = LABELS[what], OWNERS[what]
    touched = []
    files = [os.path.join(dp, f) for dp, _dns, fns in os.walk(root) for f in fns
             if f in ("BUILD.bazel", "BUILD")] + [os.path.join(root, "tool", "bazel", "defs.bzl")]
    for p in files:
        rel = os.path.relpath(p, root)
        if os.path.dirname(rel) == owner or rel.startswith(("third_party/", "spike/")) or \
                "/." in rel or rel.startswith("bazel-"):
            continue
        with open(p) as f:
            text = f.read()
        if label not in text:
            continue
        new = strip_label(text, label)
        if new != text:
            with open(p, "w") as f:
                f.write(new)
            touched.append(rel)
    return sorted(touched)


def test_class(label, kind, main_text):
    if label.startswith("//app/"):
        return "app"
    if label.endswith(":bdd_test"):
        return "bdd"
    if kind == "dart_test":
        return "unit"
    if main_text and GOLDEN.search(main_text):
        return "golden"
    return "widget"


def runfiles_stats(output_base):
    """test path (under bin) -> (files, bytes) from every `*.runfiles_manifest` under bazel-out/*/bin."""
    out = {}
    for man in glob.glob(os.path.join(output_base, "execroot", "_main", "bazel-out", "*", "bin", "**",
                                      "*.runfiles_manifest"), recursive=True):
        n = b = 0
        with open(man, errors="replace") as f:
            for ln in f:
                parts = ln.rstrip("\n").split(" ", 1)
                if len(parts) == 2 and parts[1]:
                    n += 1
                    try:
                        b += os.path.getsize(parts[1])
                    except OSError:
                        pass
        # T-0094 OPT 3 (review nit): relative to bazel-out, so a `/bin/` in the output base's own
        # path cannot cut the label.
        rel = os.path.relpath(man, os.path.join(output_base, "execroot", "_main", "bazel-out"))
        rel = rel.split(os.sep, 2)[2][:-len(".runfiles_manifest")]
        out["//%s:%s" % (os.path.dirname(rel), os.path.basename(rel))] = (n, b)
    return out


class QueryFailed(RuntimeError):
    pass


def _query(bazelw, ob, root, output):
    """`query tests(//...)` in `output` form; raises QueryFailed instead of returning nothing.

    T-0094 OPT 3 (review nit): a failed query used to give an empty runfiles.json and an empty
    table without an error."""
    p = subprocess.run([bazelw, "--output_base=" + ob, "query", "--lockfile_mode=error",
                        "tests(//...)", "--output=" + output], cwd=root, capture_output=True, text=True)
    if p.returncode or not p.stdout.strip():
        raise QueryFailed("query tests(//...) --output=%s failed (exit %d): %s"
                          % (output, p.returncode, (p.stderr or "")[-600:]))
    return p.stdout


def run(run_id, tree, strip, out_root=None):
    import run_matrix as rm
    out_root = out_root or rm.OUT_ROOT
    rdir = os.path.join(out_root, run_id)
    os.makedirs(rdir, exist_ok=True)
    root = rm.OB_PREFIX + "%s-probe/src" % run_id
    ob = rm.OB_PREFIX + "%s-probe-ob" % run_id
    sha = rm.clone_at(rm.REPO, tree, root)
    bazelw = os.path.join(root, "tool", "bazelw")
    try:
        touched = strip_tree(root, strip) if strip != "none" else []
        with open(os.path.join(rdir, "stripped.json"), "w") as f:
            json.dump({"tree": tree, "commit": sha, "strip": strip, "files": touched}, f, indent=1)
        with open(os.path.join(rdir, "bazel.log"), "w") as log:
            p = subprocess.run([bazelw, "--output_base=" + ob, "test", "--lockfile_mode=error",
                                "--keep_going", "--test_output=errors", "//..."], cwd=root,
                               stdout=log, stderr=subprocess.STDOUT)
        cases = junit_cases.collect(ob)
        with open(os.path.join(rdir, "cases.tsv"), "w") as f:
            f.write("".join("\t".join(r) + "\n" for r in cases))
        kinds = {}
        q = _query(bazelw, ob, root, "label_kind")
        for ln in q.splitlines():
            parts = ln.split()
            if len(parts) >= 3:
                kinds[parts[2]] = parts[0]
        import edit_baselines as eb
        mains = {}
        qb = _query(bazelw, ob, root, "build")
        for t, m in eb.test_mains(qb).items():
            try:
                with open(os.path.join(root, m)) as f:
                    mains[t] = f.read()
            except OSError:
                mains[t] = ""
        rf = runfiles_stats(ob)
        rows = {t: {"class": test_class(t, kinds.get(t, ""), mains.get(t, "")),
                    "files": rf.get(t, (None, None))[0], "bytes": rf.get(t, (None, None))[1]}
                for t in kinds}
        with open(os.path.join(rdir, "runfiles.json"), "w") as f:
            json.dump(rows, f, indent=1, sort_keys=True)
        return {"exit": p.returncode, "cases": len(cases), "touched": len(touched), "commit": sha}
    finally:
        subprocess.run([bazelw, "--output_base=" + ob, "shutdown"], cwd=root, capture_output=True)
        rm.rm_tree(ob)
        rm.rm_tree(os.path.dirname(root))


def failing_targets(cases_path):
    return sorted({ln.split("\t")[0] for ln in open(cases_path) if ln.rstrip("\n").split("\t")[2] != "pass"})


def class_table(runfiles):
    by = collections.defaultdict(list)
    for t, r in runfiles.items():
        if r["files"] is not None:
            by[r["class"]].append(r)
    out = {}
    for c, rs in sorted(by.items()):
        f = sorted(r["files"] for r in rs)
        b = sorted(r["bytes"] for r in rs)
        out[c] = {"tests": len(rs), "files_median": f[len(f) // 2], "bytes_median": b[len(b) // 2],
                  "files_total": sum(f), "bytes_total": sum(b)}
    return out


def main(argv=None):
    ap = argparse.ArgumentParser(prog="data_probe.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run")
    r.add_argument("--run-id", required=True)
    r.add_argument("--tree", required=True)
    r.add_argument("--strip", choices=["assets", "fonts", "none"], default="none")
    rp = sub.add_parser("report")
    rp.add_argument("dirs", nargs="+")
    a = ap.parse_args(argv)
    if a.cmd == "run":
        print(json.dumps(run(a.run_id, a.tree, a.strip)))
        return 0
    for d in a.dirs:
        with open(os.path.join(d, "runfiles.json")) as f:
            rf = json.load(f)
        print(d, json.dumps(class_table(rf)), "failing:", len(failing_targets(os.path.join(d, "cases.tsv"))))
    return 0


if __name__ == "__main__":
    sys.exit(main())
