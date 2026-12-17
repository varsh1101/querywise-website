"""Rebuild ../index.html from template.html, seed.sql and workload.json.

    python src/build.py
"""
import json
import pathlib

here = pathlib.Path(__file__).parent
html = (here / "template.html").read_text(encoding="utf-8")
seed = (here / "seed.sql").read_text(encoding="utf-8")
wl = json.loads((here / "workload.json").read_text(encoding="utf-8"))
for q in wl["queries"]:
    q["query"] = q["query"].replace("shop.", "")
html = html.replace('/*__SEED__*/""', json.dumps(seed).replace("</", "<\\/"))
html = html.replace("/*__WORKLOAD__*/null", json.dumps(wl, separators=(",", ":")).replace("</", "<\\/"))
(here.parent / "index.html").write_text(html, encoding="utf-8")
print("Wrote index.html")
