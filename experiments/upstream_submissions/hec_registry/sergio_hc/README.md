# `SergioHC95/Holographic-Entropy-Cone` Export Format

Each JSON file (`hec_n6_orbits.json`, `hec_n7_orbits.json`, `hec_n8_orbits.json`, `hec_n9_orbits.json`, `hec_n10_orbits.json`, and combined `hec_all_orbits.json`) provides every brand-new orbit in a self-contained record:

- **`canonical_vector`**: integer array of length $2^N - 1$, indexed by nonempty subsets of $\{A, B, \dots\}$ (parties $0 \dots N-1$, with purifier $O = \text{party } N$ absent) ordered lexicographically by `(cardinality, party_tuple)` — matching `itertools.combinations(range(N), k)` for $k = 1 \dots N$ and `SergioHC95/Holographic-Entropy-Cone`.
  - Positive entries (`> 0`) are LHS coefficients; negative entries (`< 0`) are RHS coefficients.
  - Every vector is normalized to $\gcd = 1$ and verified superbalanced (`0` Bell-pair errors across all $\binom{N+1}{2}$ party pairs).
- **`inequality_str`**: human-readable `S_...` inequality string (`LHS >= RHS`).
- **`sparse_terms`**: list of `{"subset": "ABC", "mask": 7, "coeff": 1}` entries.
- **`stab_size` / `orbit_size`**: exact stabilizer order $|\mathrm{Stab}_{S_{N+1}}|$ and orbit size $(N+1)!/|\mathrm{Stab}_{S_{N+1}}|$.
- **`verification_tier`**: `lean4_full_rank_facet` (standalone Lean 4.36.0 full-rank facet proof; `39/43` orbits) or `om2_contraction_partial_rank` (pure-OM-2 contraction-proved valid inequality with partial realized rank — strictly separated for Paper #110's `4` partial-rank orbits).
- **`lean_cert_path` / `zenodo_doi` / `map_bin_path`**: exact traceability to the archived Lean 4 proof, live Zenodo DOI, and binary contraction map.
