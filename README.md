# Lost & Found Matcher

Integrated project for **DBMS (SC2110)**, **EDADV** and **FSD I** — B.Tech Semester 3.

- **Team:** Yogita Yedur (SCFU125108), Priyanka Sahajrao (SCFU124088), Rajani Chavan (SCFU125115), Om Soma (SCFU125125)
- **Live site:** [https://<username>.github.io/<repo>/]
- **Screenshots:** add `assets/screenshots/home.png`, `database.png`, `analysis.png` and show them here.

## What is inside
| Path | Content |
|---|---|
| `index.html`, `database.html`, `analysis.html`, `team.html` | Website (HTML, CSS, JavaScript) |
| `sql/schema.sql`, `sql/data.sql`, `sql/queries.sql` | MySQL schema, full data insert (1000 reports), demo queries |
| `docs/normalisation.md` | FDs, candidate keys, 1NF → BCNF steps |
| `assets/` | ER diagram (SVG) and analysis charts |
| `data/` | Raw CSV and cleaned CSV (NULLs kept) |

## Run the database (MySQL 8.0.16+)
```
mysql -u root -p < sql/schema.sql
mysql -u root -p < sql/data.sql
mysql -u root -p < sql/queries.sql
```

## Deploy
Repository → Settings → Pages → Deploy from branch `main` / root.
