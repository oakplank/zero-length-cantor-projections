"""Check the paper's Lean sources with this repository's pinned mathlib."""

import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory


SOURCE = Path(__file__).resolve().parent
MODULES = {
    "MissingInterval": "CantorSums.denseGdelta_null_three_four",
    "HochmanAudit": "HochmanAudit.denseGdelta_null_projection",
    "ProductDimension": "HochmanAudit.counterexample",
}
STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def check_sources():
    print(subprocess.check_output(["lean", "--version"], text=True).strip(), flush=True)
    with TemporaryDirectory(prefix="hochman-lean-") as scratch:
        build = Path(scratch)
        env = os.environ.copy()
        inherited = env.get("LEAN_PATH", "").split(os.pathsep)
        env["LEAN_PATH"] = os.pathsep.join([str(build), *(p for p in inherited if p)])
        for module, required in MODULES.items():
            source = build / f"{module}.lean"
            shutil.copyfile(SOURCE / source.name, source)
            result = subprocess.run(
                ["lean", f"--root={build}", "-o", str(source.with_suffix(".olean")), str(source)],
                env=env, capture_output=True, encoding="utf-8",
            )
            log = result.stdout + result.stderr
            print(log, end="", flush=True)
            if result.returncode:
                return result.returncode
            reports = dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", log))
            if required not in reports or "warning:" in log or "error:" in log:
                raise RuntimeError(f"Incomplete or non-clean check for {module}")
            for name, axioms in reports.items():
                if set(axioms.split(", ")) - STANDARD:
                    raise RuntimeError(f"Nonstandard axiom in {name}: {axioms}")
        print("Checked the counterexample from source in a fresh directory.")
    return 0


def main():
    if sys.argv[1:] == ["--check-sources"]:
        return check_sources()
    if sys.argv[1:]:
        raise SystemExit("Usage: python check.py")

    imports = set()
    for module in MODULES:
        source = (SOURCE / f"{module}.lean").read_text(encoding="utf-8")
        imports.update(re.findall(r"^import (Mathlib\.[\w.]+)$", source, re.MULTILINE))
    subprocess.run(["lake", "exe", "cache", "get", *sorted(imports)], cwd=SOURCE, check=True)
    return subprocess.call(
        ["lake", "env", sys.executable, "-X", "utf8", str(SOURCE / "check.py"), "--check-sources"],
        cwd=SOURCE,
    )


if __name__ == "__main__":
    sys.exit(main())
