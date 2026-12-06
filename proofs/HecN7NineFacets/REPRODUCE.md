# Reproducibility & Verification Guide — Paper #72 (`hec_n7_nine_new_facet_orbits`)

**Title:** Nine Brand-New Genuine 8-Party (`N = 7`) Holographic Entropy Cone Facet Orbits (`292,320` New Facet Inequalities): Pure-Omega Discovery and Zero-Gap Standalone Lean 4.36.0 Formalization  
**Author:** M. Drake Stapleton (ORCID: `0009-0002-6890-7111`)  
**Source Repository:** https://github.com/drakestapleton/omega-principia (canonical mirror: https://interplane.io/drakestapleton/omega-principia, branch `main`)  
**Self-Contained Archive:** Every file required to verify all 9 facet orbits, all `87,744` contraction hypercube edges, all `11` standalone Lean 4.36.0 proofs (`2,978,660 B`), all `9` binary contraction maps, all `5` pure-`OM-2` sources, and the 672-byte `OMSC01` capsule is attached directly in this Zenodo deposit; all commands below execute locally in the unpacked Zenodo download directory with zero external fetches.  
**Dual License:** Manuscript text and figures are licensed under `CC-BY-4.0` (Zenodo metadata); attached `.om` and `.lean` source code files carry `SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception`.

---

## 1. Epistemic Scope Separation

1. **Standalone Lean 4.36.0 Kernel Proofs (Zero Mathlib):** All **`11` standalone `.lean` files** (`HECArbitraryGraph.lean`, `HEC7WitnessGraphs.lean`, `NewHEC7Facet_1.lean`..`NewHEC7Facet_9.lean`; **`2,978,660` exact bytes**) total **`4,767` public `theorem` declarations** (`0` `private`, `0` `lemma`, `36` headline theorems `9 x 4`, `27` broken-model negative controls `9 x 3`, `0 sorry`, `0 admit`, `0 native_decide`, `#print axioms` strictly subset of `[propext, Classical.choice, Quot.sound]`, `0` warnings). Each `master_new_hec7_facet` proves universal finite-graph validity (via `OrderedAddCommMonoid W` / `QNonneg` / `Nat`), `126` certified `RealizedHEC7Vector` tight graphs linearly independent over `Z`/`Q`/`R`, and an interior `RealizedHEC7Vector` with `dot > 0`.
2. **Checked-Sources Novelty Scope (2026-12-01):** Novelty is audited strictly against checked published tables, preprints, and repositories as of December 1, 2026: `SergioHC95/Holographic-Entropy-Cone@f0a56ab` (`88,058` distinct `S_7`-orbit reps in `data/n=6/facets.json`, `0` `N=7` files), cyclic `C_7` (`arXiv:1505.07839`), toric `I_{3,5}` and projective-plane `I_{RP^2}` (`arXiv:2209.10547`, `2309.15145`, `2401.13029`), Hippeläinen (`hexagon:2611.00252v1`, `hexagon:2611.00946v1`, and all `23` `N=7` entries in `ahippelainen/unscaled-contraction-public/certificates/inequalities.txt` including `F_7`), `arXiv:2601.09987`, `arXiv:2601.19979`, and `0` matching `N=7` HEC facet records in the recent 200-entry feed `palomar-registry.org/recent.json` (not an exhaustive registry).
3. **CPU-Reproducible Pure Seeded Omega (`OM-2`) Units & `.omp` Capsule:** All **`5` attached `.om` sources** (`omsci_hec_n7_nine_new_facet_orbits.om` `97,467 B` source / `98,660 B` Linux AArch64 ELF, `omsci_hec7_ridge_hunter.om` `19,781 B`, `omsci_hec_contraction_prover.om` `14,773 B`, `omsci_hec_n7_nine_new_facet_orbits_publish.om`, and `omsci_core.om` `14,746 B`) compile deterministically with pinned seeded `omc` (zero C, zero `gcc`, zero CUDA). Note that `omsci_hec_n7_nine_new_facet_orbits.om` live-verifies all `252` Bell checks, `252` pair separations, `40,320` `S_8` permutations (`292,320` facets), `87,744` contraction edges, `9` `v_sep` witnesses, `5/5` runtime negative controls, and `6/6` capsule guards, while reporting the Lean 4.36.0 summary honestly as `lean4_pinned_receipt_metadata` (re-check Lean independently via Section 3 below). No GPU computation is claimed; Wolfram Engine was not invoked.

---

## 2. Verify Archive Integrity (`SHA256SUMS.txt`)

```sh
shasum -a 256 -c SHA256SUMS.txt
# On Linux: sha256sum -c SHA256SUMS.txt
```

---

## 3. Verify All 11 Standalone Lean 4.36.0 Files (From Scratch, Flat Directory)

Requires official **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib):

```sh
lean --version
# Build base modules first, then all 9 independent N=7 facet certificates:
lean -o HECArbitraryGraph.olean HECArbitraryGraph.lean
LEAN_PATH=. lean -o HEC7WitnessGraphs.olean HEC7WitnessGraphs.lean
for k in 1 2 3 4 5 6 7 8 9; do
  LEAN_PATH=. lean "NewHEC7Facet_${k}.lean"
done
```

Audit exact public vs. private theorem counts and zero-sorry / zero-`native_decide` hygiene across all 11 `.lean` files:

```sh
grep -hE '^(theorem|lemma) '         HECArbitraryGraph.lean HEC7WitnessGraphs.lean NewHEC7Facet_*.lean | wc -l   # Expect: 4767
grep -hE '^private (theorem|lemma) ' HECArbitraryGraph.lean HEC7WitnessGraphs.lean NewHEC7Facet_*.lean | wc -l   # Expect:    0
python3 -c 'import glob,re; bad=[f for f in sorted(glob.glob("*.lean")) if re.search(r"\b(sorry|admit|native_decide)\b", re.sub(r"--.*", "", re.sub(r"/-.*?-/", "", open(f).read(), flags=re.S)))]; assert not bad, bad; print("HYGIENE_CLEAN: 0 hits outside comments")'
```

---

## 4. Verify All 5 Pure Seeded `OM-2` Units & 672-Byte `OMSC01` Capsule (`.omp`)

Using pinned seeded `omc` (`https://interplane.io/omega/downloads/`):

On **macOS Apple Silicon (`Darwin/arm64`)**:
```sh
for unit in omsci_hec_n7_nine_new_facet_orbits omsci_hec_n7_nine_new_facet_orbits_publish omsci_hec7_ridge_hunter omsci_hec_contraction_prover omsci_core; do
  { printf 'target a64macos\n'; cat "${unit}.om"; } | omc > "/tmp/${unit}"
  chmod +x "/tmp/${unit}" && codesign -s - -f "/tmp/${unit}"
done
```
*(On **Linux AArch64**, omit `target a64macos` and `codesign`: `omc < "${unit}.om" > "/tmp/${unit}" && chmod +x "/tmp/${unit}"`. On **Linux x86_64 / WSL 2**, use `target x86linux` and omit `codesign`.)*

Run the pure-`OM-2` live verifier (all `87,744` hypercube edges, `40,320` `S_8` permutations, `292,320` facets, `5/5` runtime controls, `6/6` capsule guards), reproduce the 672-byte capsule bit-for-bit, and test 1-bit tamper rejection:

```sh
# 1. Live pure-OM-2 verification:
/tmp/omsci_hec_n7_nine_new_facet_orbits < /dev/null

# 2. Reproduce hec_n7_nine_new_facet_orbits.omp (672 B) bit-for-bit:
printf 'CAPS' | /tmp/omsci_hec_n7_nine_new_facet_orbits > /tmp/rebuilt_hec7.omp
cmp hec_n7_nine_new_facet_orbits.omp /tmp/rebuilt_hec7.omp && echo "CAPSULE_BIT_EXACT: PASS"

# 3. Verify intact capsule via omsci_core (must exit 0):
{ printf 'VERI'; cat hec_n7_nine_new_facet_orbits.omp; } | /tmp/omsci_core

# 4. 1-bit tamper negative control at byte 192 (must fail closed with rc=61):
cp hec_n7_nine_new_facet_orbits.omp /tmp/tampered_hec7.omp
printf '\000' | dd of=/tmp/tampered_hec7.omp bs=1 seek=192 count=1 conv=notrunc 2>/dev/null
{ printf 'VERI'; cat /tmp/tampered_hec7.omp; } | /tmp/omsci_core ; echo "core_tamper_rc=$?"
{ printf 'TEX1'; cat /tmp/tampered_hec7.omp; } | /tmp/omsci_hec_n7_nine_new_facet_orbits_publish > /tmp/tampered_hec7.tex ; echo "pub_tamper_rc=$?"

# 5. Reproduce LaTeX manuscript bit-for-bit from the verified capsule:
{ printf 'TEX1'; cat hec_n7_nine_new_facet_orbits.omp; } | /tmp/omsci_hec_n7_nine_new_facet_orbits_publish > /tmp/rebuilt_hec7.tex
cmp hec_n7_nine_new_facet_orbits.tex /tmp/rebuilt_hec7.tex && echo "TEX_BIT_EXACT: PASS"
```
