# Reproducibility & Verification Guide — `hec_n8_five_new_facet_orbits`

**Title:** Five Brand-New Genuine 9-Party (`N = 8`) Holographic Entropy Cone Facet Orbits (`1,814,400` New Facet Inequalities): Pure-Omega Discovery and Zero-Gap Standalone Lean 4.36.0 Formalization  
**Author:** M. Drake Stapleton (ORCID: `0009-0002-6890-7111`)  
**Source Repository:** https://github.com/drakestapleton/omega-principia (canonical mirror: https://interplane.io/drakestapleton/omega-principia, branch `main`)  
**Self-Contained Archive:** Every file required to verify all 5 facet orbits, all `132,096` contraction hypercube edges, all `7` standalone Lean 4.36.0 proofs (`5,213,796 B`), all `5` binary contraction maps, all `5` pure-`OM-2` sources, and the 672-byte `OMSC01` capsule is attached directly in this deposit; all commands below execute locally in the unpacked directory with zero external fetches.  
**Dual License:** Manuscript text and figures are licensed under `CC-BY-4.0` (Zenodo metadata); attached `.om` and `.lean` source code files carry `SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception`.

---

## 1. Epistemic Scope Separation

1. **Standalone Lean 4.36.0 Kernel Proofs (Zero Mathlib):** All **`7` standalone `.lean` files** (`HECArbitraryGraph.lean`, `HEC8WitnessGraphs.lean`, `NewHEC8Facet_1.lean`..`NewHEC8Facet_5.lean`; **`5,213,796` exact bytes**) total **`6,557` public `theorem` declarations** (`0` `private`, `0` `lemma`, `20` headline theorems `5 x 4`, `15` broken-model negative controls `5 x 3`, `0 sorry`, `0 admit`, `0 native_decide`, `#print axioms` strictly subset of `[propext, Classical.choice, Quot.sound]`, `0` warnings). Each `master_new_hec8_facet` proves universal finite-graph validity (via `OrderedAddCommMonoid W` / `QNonneg` / `Nat`), `254` certified `RealizedHEC8Vector` tight graphs linearly independent over `Z`/`Q`/`R`, and an interior `RealizedHEC8Vector` with `dot > 0`.
2. **Checked-Sources Novelty Scope (2026-12-01):** Novelty is audited strictly against checked published tables, preprints, and repositories as of December 1, 2026: all `N <= 7` facets (Bao et al. `arXiv:1505.07839`, Hernández-Cuenca `arXiv:1903.09148`, `88,058` `N=6` `S_7`-orbit reps in `SergioHC95/Holographic-Entropy-Cone@f0a56ab`, the `7` `N=6` orbits of `10.5281/zenodo.24732554`, and the `9` `N=7` orbits of `10.5281/zenodo.24734549`), odd-`N` Czech–Shuai–Wang–Zhang toric/projective-plane families (`arXiv:2309.15145`, `2401.13029`), all `5` `N=8` entries (`Q8A`, `R8`, `Q8`, `Q8'`, `Q8''`) in Hippeläinen's `ahippelainen/unscaled-contraction-public/certificates/inequalities.txt` (`hexagon:2611.00252v1`, `2611.00946v1`), and `0` matching `N=8` HEC facet records in the recent 200-entry feed `palomar-registry.org/recent.json`.
3. **CPU-Reproducible Pure Seeded Omega (`OM-2`) Units & `.omp` Capsule:** All **`5` attached `.om` sources** (`omsci_hec_n8_five_new_facet_orbits.om` `121,858 B` source / `122,856 B` Linux AArch64 ELF, `omsci_hec8_ridge_hunter.om` `17,202 B`, `omsci_hec_contraction_prover.om` `14,773 B`, `omsci_hec_n8_five_new_facet_orbits_publish.om`, and `omsci_core.om` `14,746 B`) compile deterministically with pinned seeded `omc` (zero C, zero `gcc`, zero CUDA). No GPU computation is claimed; Wolfram Engine was not invoked.

---

## 2. Verify All 7 Standalone Lean 4.36.0 Files (From Scratch, Flat Directory)

Requires official **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib):

```sh
lean --version
lean -o HECArbitraryGraph.olean HECArbitraryGraph.lean
LEAN_PATH=. lean -o HEC8WitnessGraphs.olean HEC8WitnessGraphs.lean
for k in 1 2 3 4 5; do
  LEAN_PATH=. lean "NewHEC8Facet_${k}.lean"
done
```

Audit exact public vs. private theorem counts and zero-sorry / zero-`native_decide` hygiene across all 7 `.lean` files:

```sh
grep -hE '^(theorem|lemma) '         HECArbitraryGraph.lean HEC8WitnessGraphs.lean NewHEC8Facet_*.lean | wc -l   # Expect: 6557
grep -hE '^private (theorem|lemma) ' HECArbitraryGraph.lean HEC8WitnessGraphs.lean NewHEC8Facet_*.lean | wc -l   # Expect:    0
```

---

## 3. Verify Pure Seeded `OM-2` Verifier & 672-Byte `OMSC01` Capsule (`.omp`)

```sh
# 1. Live pure-OM-2 verification (362,880 S_9 perms, 132,096 hypercube edges, 5/5 neg_ctrl, 6/6 capsule guards):
/tmp/omsci_hec_n8_five_new_facet_orbits < /dev/null

# 2. Reproduce hec_n8_five_new_facet_orbits.omp (672 B) bit-for-bit:
printf 'CAPS' | /tmp/omsci_hec_n8_five_new_facet_orbits > /tmp/rebuilt_hec8.omp
cmp hec_n8_five_new_facet_orbits.omp /tmp/rebuilt_hec8.omp && echo "CAPSULE_BIT_EXACT: PASS"

# 3. 1-bit tamper negative control at byte 192 (must fail closed with rc=61):
cp hec_n8_five_new_facet_orbits.omp /tmp/tampered_hec8.omp
printf '\000' | dd of=/tmp/tampered_hec8.omp bs=1 seek=192 count=1 conv=notrunc 2>/dev/null
{ printf 'VERI'; cat /tmp/tampered_hec8.omp; } | /tmp/omsci_core ; echo "core_tamper_rc=$?"
{ printf 'TEX1'; cat /tmp/tampered_hec8.omp; } | /tmp/omsci_hec_n8_five_new_facet_orbits_publish > /tmp/tampered_hec8.tex ; echo "pub_tamper_rc=$?"
```
