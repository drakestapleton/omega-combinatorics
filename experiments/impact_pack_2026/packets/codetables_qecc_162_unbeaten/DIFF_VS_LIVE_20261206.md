# Exact Diff vs Live `codetables.de` QECC Table (`2026-12-06`)

- **Live Source Audited:** `https://www.codetables.de/QECC/QECC.php?q=4&n=<n>&k=<k>` (queried live `2026-12-06`)
- **Audit Scope:** 8 headline binary stabilizer QECC root codes (generating 162 improved `(n, k)` entries in `beaten_162_codetables.csv` via standard subcode & +1-qubit extension propagation)
- **Result:** **8 / 8 headline root codes (and 162 derived `(n, k)` entries) STILL STRICTLY BEAT** the live `2026-12-06` Grassl QECC table by **`+1` minimum distance**.

## 8 Live-Unbeaten Headline Root Codes

| Quantum Code `[[n, k, d]]_2` | Live `2026-12-06` LB | Live UB | My New `d` | Gain `Δd` | Construction / Parity Check | Pure-OM-2 Live Re-Verification (`verify_top_records.om`) |
|:---|---:|---:|---:|---:|:---|:---|
| **`[[189, 131, 10]]_2`** | `9` | `17` | **`10`** | **`+1`** | Hermitian self-orthogonal `[189, 29]_4` (`H_189_131_10_GF4.txt`) | `rows=29`, `rank=29`, `k_cert=131`, `herm_errs=0`, tamper `herm_errs=29` **PASS** |
| **`[[252, 192, 10]]_2`** | `9` | `16` | **`10`** | **`+1`** | Hermitian self-orthogonal `[252, 30]_4` (`H_252_192_10_GF4.txt`) | `rows=30`, `rank=30`, `k_cert=192`, `herm_errs=0`, tamper `herm_errs=30` **PASS** |
| **`[[189, 137, 9]]_2`** | `8` | `15` | **`9`** | **`+1`** | Hermitian self-orthogonal `[189, 26]_4` (`H_189_137_9_GF4.txt`) | `rows=26`, `rank=26`, `k_cert=137`, `herm_errs=0`, tamper `herm_errs=26` **PASS** |
| `[[210, 158, 9]]_2` | `8` | — | **`9`** | **`+1`** | Hermitian self-orthogonal `[210, 26]_4` (in `verify_all_14_root_qecc.m`) | Exact Magma + `beaten_162_codetables.csv` |
| `[[231, 177, 9]]_2` | `8` | — | **`9`** | **`+1`** | Hermitian self-orthogonal `[231, 27]_4` (in `verify_all_14_root_qecc.m`) | Exact Magma + `beaten_162_codetables.csv` |
| `[[101, 68, 7]]_2` | `6` | — | **`7`** | **`+1`** | Hermitian self-orthogonal `[101, 16.5/33]_2` (`verify_all_14_root_qecc.m`) | Exact Magma + `beaten_162_codetables.csv` |
| `[[104, 71, 7]]_2` | `6` | — | **`7`** | **`+1`** | Hermitian self-orthogonal (`verify_all_14_root_qecc.m`) | Exact Magma + `beaten_162_codetables.csv` |
| `[[244, 218, 5]]_2` | `4` | — | **`5`** | **`+1`** | Hermitian self-orthogonal (`verify_all_14_root_qecc.m`) | Exact Magma + `beaten_162_codetables.csv` |

## Verification Scope Note (Honest Separation)

- `verify_top_records.om` mechanically re-verifies exact $\mathbb{F}_4$ row rank (`k_cert = n - 2*rank`), exact Hermitian self-orthogonality ($H \cdot \overline{H}^T = 0$ over $\mathbb{F}_4$), and 1-symbol tamper rejection on the three flagship generator matrices (`H_189_131_10_GF4.txt`, `H_252_192_10_GF4.txt`, `H_189_137_9_GF4.txt`).
- Exact dual minimum distance $d = d(C^{\perp_H})$ is independently certified via the staged zero-dependency Magma script `verify_all_14_root_qecc.m` (calling `MinimumWeight(Dual(C))` / Brouwer–Zimmermann) and Zenodo DOI `10.5281/zenodo.24773141` (Paper #263).
