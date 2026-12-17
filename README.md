# QueryWise website

Paste a slow PostgreSQL query and watch competing fixes race. This site runs a real
PostgreSQL 17 database **inside the visitor's browser** (via PGlite / WebAssembly), so it
needs no server: it is static files (`index.html` plus the `pglite/` folder).

What visitors can do:

- Type their own `SELECT` query, or pick one of 8 examples, against a sample shop database
  (20,000 customers, 100,000 orders, 300,000 order items, generated on page load).
- Load their own tables with `CREATE TABLE` / `INSERT` and race fixes on those.
- Add their own rewrite or index to the race.
- See every candidate fix benchmarked, checked for identical results, and ranked, with
  trade-offs (index size, build time, write overhead) and a copyable Markdown report.
- Try the workload impact calculator and a live regression-guard demo.

## Deploy on GitHub Pages

1. Create a new repository on GitHub (for example `querywise-website`). Leave it empty.
2. Push this folder:

   ```bash
   git remote add origin https://github.com/<your-username>/querywise-website.git
   git push -u origin main
   ```

3. On GitHub: **Settings → Pages → Build and deployment → Source: Deploy from a branch →
   Branch: `main`, folder `/ (root)` → Save**.
4. After about a minute the site is live at
   `https://<your-username>.github.io/querywise-website/`.

Everything is self-contained: PostgreSQL (PGlite) lives in the `pglite/` folder, about
19 MB, and nothing is loaded from other websites except the optional Google Fonts.
Visitors need a recent Chrome, Edge, Firefox or Safari.

## Test locally

Open a terminal in this folder and run:

```bash
python serve.py
```

It opens http://localhost:8000 in your browser. Use `serve.py` rather than
`python -m http.server`: on Windows the plain server often sends `.js` files with the wrong
type and the database can't start. Opening `index.html` by double-clicking doesn't work either.

## Edit

The page is generated from `src/`. Edit `src/template.html` (or the sample data in
`src/seed.sql`), then run `python src/build.py` to rebuild `index.html`.
