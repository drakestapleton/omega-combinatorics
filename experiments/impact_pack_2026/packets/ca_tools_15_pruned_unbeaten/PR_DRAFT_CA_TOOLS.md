# Ready-to-Open GitHub PR Draft — `chrispbsmolen/ca-tools`

> **STATUS: DRAFT ONLY — DO NOT AUTO-OPEN EXTERNAL PR.** Copy `claims.csv` and the 15 `CA_*.txt` files into `submissions/stapleton-omega-2026-12/` on a clean fork of `chrispbsmolen/ca-tools`, run `ca-tools` local CI check, and open manually.

- **Target Repo:** `https://github.com/chrispbsmolen/ca-tools` (`main`)
- **PR Title:** `Add 15 new covering array upper bounds (t=2,3; -162 rows vs live ca_table.csv, Dec 6, 2026)`

---

## Summary

This PR submits **15 verified covering arrays** (`t = 2, 3`) that strictly improve the current `table/ca_table.csv` as checked against `main` on `2026-12-06`, saving **`162` rows** in total:

- **`CA(1672; 3, 13, 10)`** — `1727 -> 1672` (**`-55` rows**, DOI `10.5281/zenodo.24770917`)
- **`CA(5236; 3, 19, 14)`** — `5255 -> 5236` (**`-19` rows**, DOI `10.5281/zenodo.24773241`)
- **`CA(2898; 3, 15, 12)`** — `2912 -> 2898` (**`-14` rows**, DOI `10.5281/zenodo.24771241`)
- `CA(2545; 3, 25, 10)` — `2557 -> 2545` (`-12` rows)
- `CA(1859; 3, 13, 11)` — `1870 -> 1859` (`-11` rows)
- `CA(2568; 3, 28, 10)` — `2579 -> 2568` (`-11` rows)
- `CA(225; 2, 172, 10)` — `234 -> 225` (`-9` rows)
- `CA(2555; 3, 27, 10)` — `2564 -> 2555` (`-9` rows)
- `CA(2550; 3, 26, 10)` — `2558 -> 2550` (`-8` rows)
- `CA(239; 3, 86, 4)` — `245 -> 239` (`-6` rows)
- `CA(321; 3, 33, 5)` — `323 -> 321` (`-2` rows)
- `CA(3370; 3, 12, 14)` — `3372 -> 3370` (`-2` rows)
- `CA(6374; 3, 19, 16)` — `6376 -> 6374` (`-2` rows)
- `CA(109; 2, 91, 7)` — `110 -> 109` (`-1` row)
- `CA(811; 3, 11, 8)` — `812 -> 811` (`-1` row)

## Verification & Hygiene

- Every array is provided in plain whitespace-separated ASCII (`0..v-1`, `N` rows by `k` columns) matching `claims.csv`.
- All 15 arrays were audited against live `table/ca_table.csv` (`2026-12-06`); any earlier Dec 3 candidates that were tied or superseded by Dec 4–6 upstream commits were pruned before submission.
- Headline `CA(1672; 3, 13, 10)` was additionally re-verified across all `C(13,3) = 286` column triples (`286,000 / 286,000` tuples covered, `0` missing, 1-row drop tamper yields `133` missing tuples).

## Provenance

I (`M. Drake Stapleton`, ORCID `0009-0002-6890-7111`) am the sole human author. Search orchestration and PR packaging used AI coding assistants alongside my deterministic pure-Omega (`OM-2`) tabu/row-reduction solvers, and every array is verified mechanically by exact exhaustive `t`-tuple coverage checking.
