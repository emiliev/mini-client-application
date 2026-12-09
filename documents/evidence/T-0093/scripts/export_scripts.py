"""Copy the T-0093 collection scripts into documents/evidence/T-0093/scripts/ so they can be re-run.

usage: MC_WORKTREE=<worktree> MC_SCRATCH=<scratch root> python3 -I export_scripts.py

The scripts are not passed through the evidence sanitiser (it rewrote their own paths and regexes so
that they no longer parsed: T-0093 fix round, item 7). Instead the two machine-specific prefixes are
replaced by variables the reader sets:
  - the worktree's absolute path   -> ${MC_WORKTREE:?} (shell) / os.environ["MC_WORKTREE"] (Python)
  - the scratch directory's root   -> ${MC_SCRATCH:?}  (it holds T-0093-engineer/ and the upstream/ clone)
Each copy is then checked: `bash -n` for shell, compile() for Python, and no user name or home path left.
"""
import getpass
import glob
import os
import re
import shutil
import subprocess
import sys

W = os.environ["MC_WORKTREE"].rstrip("/")
S = os.environ["MC_SCRATCH"].rstrip("/")
SRC = os.path.join(S, "T-0093-engineer")
DST = os.path.join(W, "documents/evidence/T-0093/scripts")
USER = getpass.getuser()


def convert(text, py):
    if py:
        text = text.replace('"%s/' % W, 'os.environ["MC_WORKTREE"] + "/')
        text = text.replace('"%s/' % S, 'os.environ["MC_SCRATCH"] + "/')
    text = text.replace(W, "${MC_WORKTREE:?}").replace(S, "${MC_SCRATCH:?}")
    return text


def main():
    bad = 0
    for sub in ("", "fix1"):
        d = os.path.join(DST, sub)
        if sub:
            shutil.rmtree(d, ignore_errors=True)
        os.makedirs(d, exist_ok=True)
        for f in sorted(glob.glob(os.path.join(SRC, sub, "*.sh")) + glob.glob(os.path.join(SRC, sub, "*.py"))):
            py = f.endswith(".py")
            text = convert(open(f).read(), py)
            if py and 'os.environ["MC_' in text and not re.search(r"^import os\b|^import .*\bos\b", text, re.M):
                text = text.replace("import sys\n", "import os\nimport sys\n", 1)
            out = os.path.join(d, os.path.basename(f))
            open(out, "w").write(text)
            os.chmod(out, 0o755 if not py else 0o644)
            if py:
                try:
                    compile(text, out, "exec")
                except SyntaxError as e:
                    print("SYNTAX %s: %s" % (out, e)); bad += 1
            elif subprocess.run(["bash", "-n", out]).returncode != 0:
                print("SYNTAX %s" % out); bad += 1
            if USER in text or "/Users/%s" % USER in text:
                print("PERSONAL %s" % out); bad += 1
    print("exported to %s: %d problem(s)" % (os.path.relpath(DST, W), bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
