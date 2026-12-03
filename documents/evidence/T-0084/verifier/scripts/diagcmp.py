"""Verifier diagnostics comparison: minimal normalisation, package names and paths kept.
diagcmp.py <base.log> <after.log> <base_ws> <after_ws> <base_ob> <after_ob>
Drops only Bazel progress/summary lines; replaces the workspace and output-base roots by tags;
replaces the aspect list (the patch adds one required aspect) by a tag. Everything else,
including staged paths and package names, is compared verbatim (sorted, as action order varies)."""
import re, sys, difflib

DROP = re.compile(r"^(INFO:|Loading:|Analyzing:|Computing main repo mapping|\[\d[\d,]* / \d[\d,]*\]|"
                  r"Starting local Bazel server|Extracting Bazel|WARNING: Build options|Target //|  bazel-bin/|"
                  r"DEBUG: Rule 'zzv_ext')")
TIMING = re.compile(r"^(Formatted \d+ files? \(\d+ changed\) in )\d+(\.\d+)?( seconds\.)$")
ASPECTS = re.compile(r"\(from aspects \[[^\]]*\]")


def norm(path, ws, ob):
    out = []
    for raw in open(path, encoding="utf-8", errors="replace"):
        line = raw.rstrip("\n")
        if not line.strip() or DROP.match(line):
            continue
        for root, tag in ((ob, "<OB>"), (ws, "<WS>")):
            line = line.replace("/private" + root, tag).replace(root, tag)
        line = ASPECTS.sub("(from aspects [<aspects>]", line)
        line = TIMING.sub(r"\1<t>\3", line)
        out.append(line)
    return sorted(out)


def main():
    b, a, bws, aws, bob, aob = sys.argv[1:7]
    nb, na = norm(b, bws, bob), norm(a, aws, aob)
    d = list(difflib.unified_diff(nb, na, "base", "after", lineterm="", n=0))
    print("base lines=%d after lines=%d identical=%s" % (len(nb), len(na), nb == na))
    for line in d:
        print(line)
    return 0 if nb == na else 1


if __name__ == "__main__":
    sys.exit(main())
