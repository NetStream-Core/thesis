"""Compile the thesis on Windows or Linux using the optional Python binding."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / '.tools'))
import typst

output = ROOT / 'build' / 'thesis.pdf'
output.parent.mkdir(exist_ok=True)
try:
    typst.compile(str(ROOT / 'main.typ'), output=str(output))
except Exception as exc:
    print(str(exc))
    print(getattr(exc, 'diagnostic', str(exc)))
    raise SystemExit(1)
print(output)
