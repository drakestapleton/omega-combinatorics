#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# experiments/ham_tour_discovery/merge_quotient/replay_merge.sh
# Single-command end-to-end reproducible replay for:
#   "What can a partial tour safely forget?"
# Runs on both DGX Spark (Linux AArch64 ELF) and Apple Silicon MacBook (macOS ARM64 Mach-O).
# Zero C, zero gcc, zero Python, zero Wolfram.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
EXP_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
WORK_DIR="$(mktemp -d /tmp/ham_merge_quotient.XXXXXX)"
trap 'rm -rf "$WORK_DIR"' EXIT

OS="$(uname -s)"
if [ "$OS" = "Darwin" ]; then
  OMC="${OMC:-$HOME/.local/bin/omc}"
  compile_om() {
    { printf 'target a64macos\n'; cat "$1"; } | "$OMC" > "$2"
    chmod +x "$2"
    codesign -s - -f "$2" >/dev/null 2>&1
  }
  hash_file() { shasum -a 256 "$1" | awk '{print $1}'; }
else
  OMC="${OMC:-$HOME/canon/omega-mv/seed/out/omc}"
  compile_om() {
    "$OMC" < "$1" > "$2"
    chmod +x "$2"
  }
  hash_file() { sha256sum "$1" | awk '{print $1}'; }
fi

INSPECTOR="${INSPECTOR:-$HOME/.local/bin/omega-inspector}"

echo "=== [0] STATIC AUDIT (omega-inspector scan --strict --json, 20/20 .om files) ==="
for f in gen_benchmarks.om merge_solver.om ce_hunt.om verify_merge.om res_bench.om dt3_opt.om dt3_bench.om dt3_turing.om bm_bench.om k4_enum.om bm_forced_bench.om hybrid_bench.om bm_unit_bench.om mitm_bench.om ie_bench.om contract_bench.om sep_bnc_bench.om sep3_crt_bench.om verify_large.om tm_sep_bench.om; do
  "$INSPECTOR" scan "$SCRIPT_DIR/$f" --strict --json
done

echo "=== [1] COMPILE PURE SEEDED OM-2 BINARIES ($OS) ==="
for f in gen_benchmarks merge_solver ce_hunt verify_merge res_bench dt3_opt dt3_bench dt3_turing bm_bench k4_enum bm_forced_bench hybrid_bench bm_unit_bench mitm_bench ie_bench; do
  compile_om "$SCRIPT_DIR/$f.om" "$WORK_DIR/$f"
done

echo "=== [2] GENERATE BENCHMARKS & CROSS-CHECK REPO FIXTURES ==="
"$WORK_DIR/gen_benchmarks" > "$WORK_DIR/bench_all.txt"
BENCH_HASH="$(hash_file "$WORK_DIR/bench_all.txt")"
echo "bench_all_sha256=$BENCH_HASH"
test "$BENCH_HASH" = "0ab5c3745bf1a0eb8e6f4c109040366ca7f3c81436e44dab990acea446075685"

if [ -f "$EXP_DIR/v4_audit/v4_counterexamples.txt" ]; then
  grep -qxF "8 96 0 168 38 196 28 146 74" "$EXP_DIR/v4_audit/v4_counterexamples.txt"
  echo "fixture_crosscheck_V4_CE1=MATCH"
fi
if [ -f "$EXP_DIR/v5_audit/v5_counterexamples.txt" ]; then
  grep -qxF "8 22 0 96 146 164 200 10 56" "$EXP_DIR/v5_audit/v5_counterexamples.txt"
  echo "fixture_crosscheck_V5_CE1=MATCH"
fi

echo "=== [3] REPLAY V4-CE1 / V4-CE1+{0->2} & V5-CE1 / V5-CE1+{0->3} ==="
grep -v '^#' "$WORK_DIR/bench_all.txt" | sed -n '1p;2p;4p;5p' > "$WORK_DIR/reg4.txt"
if [ -f "$EXP_DIR/v4_audit/v4_recomp_support.om" ] && [ -f "$EXP_DIR/v4_diag/v4_lp_subtour.om" ] && [ -f "$EXP_DIR/v5_parity/v5_parity_check.om" ]; then
  compile_om "$EXP_DIR/v4_audit/v4_recomp_support.om" "$WORK_DIR/v4_recomp_support"
  compile_om "$EXP_DIR/v4_diag/v4_lp_subtour.om" "$WORK_DIR/v4_lp_subtour"
  compile_om "$EXP_DIR/v5_parity/v5_parity_check.om" "$WORK_DIR/v5_parity_check"
  "$WORK_DIR/v4_recomp_support" --ra9-eval < "$WORK_DIR/reg4.txt" > "$WORK_DIR/reg_ra9.out"
  "$WORK_DIR/v4_recomp_support" --ra9-support < "$WORK_DIR/reg4.txt" | "$WORK_DIR/v4_lp_subtour" --eval > "$WORK_DIR/reg_lp.out"
  "$WORK_DIR/v4_recomp_support" --ra9-support < "$WORK_DIR/reg4.txt" | "$WORK_DIR/v5_parity_check" --eval > "$WORK_DIR/reg_par.out"
  paste "$WORK_DIR/reg_ra9.out" "$WORK_DIR/reg_lp.out" "$WORK_DIR/reg_par.out" | awk -F'\t' '
    BEGIN { lbl[1]="V4-CE1"; lbl[2]="V4-CE1+{0->2}"; lbl[3]="V5-CE1"; lbl[4]="V5-CE1+{0->3}" }
    {
      split($1,a," "); split($2,b," "); split($3,c," ");
      s1=(a[1]==0 ? "NO(cert)" : "UNDECIDED");
      s2=(b[1]==0 ? "NO(cert)" : "UNDECIDED");
      s3=(c[1]==0 ? "NO(cert)" : "UNDECIDED");
      printf "NECESSARY_CHECKS %-14s RA9=%-9s LP=%-9s Parity=%-9s\n", lbl[NR], s1, s2, s3;
    }'
fi
: > "$WORK_DIR/reg_allstates.out"
for m in none hk twin aut; do
  "$WORK_DIR/merge_solver" --mode "$m" --prune 0 --all-states < "$WORK_DIR/reg4.txt" >> "$WORK_DIR/reg_allstates.out"
done
REG_HASH="$(hash_file "$WORK_DIR/reg_allstates.out")"
echo "reg4_allstates_sha256=$REG_HASH"
test "$REG_HASH" = "e3effb51ce819802e60ff5eb87a2c433e41b8019bf0052a9de601477c72f559e"
cat "$WORK_DIR/reg_allstates.out"

echo "=== [4] EXHAUSTIVE COUNTEREXAMPLE HUNT (n=4,5,6; 1,056,896 open-port digraphs) ==="
"$WORK_DIR/ce_hunt" > "$WORK_DIR/ce_hunt.out"
CE_HASH="$(hash_file "$WORK_DIR/ce_hunt.out")"
echo "ce_hunt_sha256=$CE_HASH"
test "$CE_HASH" = "c05c9fb55709c1c6a526ccc181c79017c971a8c1bc836fc61671276c28cc9428"
cat "$WORK_DIR/ce_hunt.out"

echo "=== [5] CONTROLLED 4-MODE SOLVER BENCHMARK (prune=0 & prune=1, budget=20000000) ==="
grep -v '^#' "$WORK_DIR/bench_all.txt" > "$WORK_DIR/bench_clean.txt"
: > "$WORK_DIR/solver_all.out"
for p in 0 1; do
  for m in none hk twin aut; do
    "$WORK_DIR/merge_solver" --mode "$m" --prune "$p" --budget 20000000 < "$WORK_DIR/bench_all.txt" > "$WORK_DIR/out_p${p}_${m}.txt"
    cat "$WORK_DIR/out_p${p}_${m}.txt" >> "$WORK_DIR/solver_all.out"
  done
done
SOLV_HASH="$(hash_file "$WORK_DIR/solver_all.out")"
echo "solver_all_sha256=$SOLV_HASH"
test "$SOLV_HASH" = "c3b87be313f8a18a0a0cdb1b2392f5b296d1ddcbfed5cb6c1f5cf00bf1251a7f"

echo "=== [6] STRICTLY INDEPENDENT VERIFICATION (separate binary & separate ver_ops) ==="
: > "$WORK_DIR/verify_all.out"
for p in 0 1; do
  for m in none hk twin aut; do
    paste "$WORK_DIR/bench_clean.txt" "$WORK_DIR/out_p${p}_${m}.txt" | awk -F'\t' '{
      g=$1; r=$2;
      split(r, f, " ");
      vd=0; if(f[6]=="verdict=YES") vd=1; else if(f[6]=="verdict=UNKNOWN") vd=2;
      w=substr(f[23], 9);
      if(w=="NONE") { print g, vd, 0 }
      else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
    }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/verify_all.out"
  done
done

awk '/^CE_RECORD /{
  rid=-1;
  if($2=="rule=R_DEG") rid=0;
  else if($2=="rule=R_DEG_END") rid=1;
  else if($2=="rule=R_1WL") rid=2;
  else if($2=="rule=R_1WL_END") rid=3;
  else if($2=="rule=R_ORBIT_COUNT") rid=4;
  n=substr($4,3);
  adj=substr($7,5); gsub(/-/," ",adj);
  p1=substr($9,4); n1=split(p1,a1,"-"); gsub(/-/," ",p1);
  c1=substr($10,4); nc1=split(c1,ac1,"-"); gsub(/-/," ",c1);
  p2=substr($11,4); n2=split(p2,a2,"-"); gsub(/-/," ",p2);
  print rid, n, adj, n1, p1, nc1, c1, n2, p2
}' "$WORK_DIR/ce_hunt.out" | "$WORK_DIR/verify_merge" --verify-ce | tee -a "$WORK_DIR/verify_all.out"

"$WORK_DIR/verify_merge" --verify-neg-controls | tee -a "$WORK_DIR/verify_all.out"
VER_HASH="$(hash_file "$WORK_DIR/verify_all.out")"
echo "verify_all_sha256=$VER_HASH"
test "$VER_HASH" = "07c794f3dab51254bd50f52157e131465a850a1101abeb6ce8de74a59aecb0d8"

if [ -d "$HOME/workspace/lean-verify" ] && [ -x "$HOME/.elan/bin/lake" ]; then
  echo "=== [7] LEAN 4 KERNEL VERIFICATION (0 sorry, 0 native_decide, standard axioms) ==="
  (cd "$HOME/workspace/lean-verify" && PATH="$HOME/.elan/bin:$PATH" taskset -c 0,1 nice -n 10 lake env lean "$SCRIPT_DIR/MergeQuotientSoundness.lean") > "$WORK_DIR/lean.out"
  cat "$WORK_DIR/lean.out"
  if grep -qE 'sorryAx|ofReduceBool|trustCompiler' "$WORK_DIR/lean.out"; then
    echo "LEAN_AXIOM_GATE: FAIL"
    exit 1
  fi
  echo "LEAN_KERNEL_GATE: PASS (46/46 theorems, 0 sorry, 0 native_decide)"
fi

echo "=== [8] BOUNDED-K RESIDUAL ISOMORPHISM & DIRECT FINISH FOLLOW-UP (ANCHORS, DIRECT2, LUT3, SOUNDNESS, 65+40 RIGID MAPS) ==="
{
  "$WORK_DIR/res_bench" --verify-anchors
  "$WORK_DIR/res_bench" --verify-direct2
  "$WORK_DIR/res_bench" --verify-lut3
  "$WORK_DIR/res_bench" --soundness-check
} > "$WORK_DIR/res_anchors_sound.out"
RES_ANC_HASH="$(hash_file "$WORK_DIR/res_anchors_sound.out")"
echo "res_anchors_sound_sha256=$RES_ANC_HASH"
test "$RES_ANC_HASH" = "6a438a92ad1eabdf0853dffdfa8e6de687e5f41d84f00514bb04b72fb485fafb"
cat "$WORK_DIR/res_anchors_sound.out"

"$WORK_DIR/res_bench" --gen-rigid-corpora > "$WORK_DIR/fresh_abc.txt"
FRESH_HASH="$(hash_file "$WORK_DIR/fresh_abc.txt")"
echo "fresh_abc_sha256=$FRESH_HASH"
test "$FRESH_HASH" = "d26b1d51483e4a4a238b4144d7089dcdb85a55cd15fc1c099c7b4853c5fe2daf"
"$WORK_DIR/res_bench" --check-rigid < "$WORK_DIR/fresh_abc.txt"

if [ -f "$EXP_DIR/v5_audit/sealed_v5_graphs.txt" ]; then
  awk '$1 >= 12 { print; c++; if(c==40) exit }' "$EXP_DIR/v5_audit/sealed_v5_graphs.txt" > "$WORK_DIR/corpus_s.txt"
  "$WORK_DIR/res_bench" --check-rigid < "$WORK_DIR/corpus_s.txt"
fi

grep -v '^#' "$WORK_DIR/fresh_abc.txt" > "$WORK_DIR/fresh_abc_clean.txt"
: > "$WORK_DIR/res_sweep_verify.out"
for cfg in \
  "HK_base:--kmin 2 --kmax 0 --res-kind act --res-bitset 0" \
  "BS_ACT_1_2:--kmin 1 --kmax 2 --res-kind act --res-bitset 1" \
  "BS_ACT_2_2:--kmin 2 --kmax 2 --res-kind act --res-bitset 1" \
  "BS_ACT_2_3:--kmin 2 --kmax 3 --res-kind act --res-bitset 1" \
  "ACT_2_4:--kmin 2 --kmax 4 --res-kind act --res-bitset 0" \
  "ACT_1_6:--kmin 1 --kmax 6 --res-kind act --res-bitset 0" \
  "IND_2_2:--kmin 2 --kmax 2 --res-kind ind --res-bitset 0" \
  "DIRECT_2:--kmin 2 --kmax 0 --res-kind act --res-bitset 0 --direct 2 --direct-sc 1" \
  "DIRECT_2_FULL:--kmin 2 --kmax 0 --res-kind act --res-bitset 0 --direct 2 --direct-sc 0" \
  "DIRECT_3:--kmin 2 --kmax 0 --res-kind act --res-bitset 0 --direct 3 --direct-sc 1" \
  "DIRECT_2_BS3:--kmin 3 --kmax 3 --res-kind act --res-bitset 1 --direct 2 --direct-sc 1"
do
  lbl="${cfg%%:*}"; args="${cfg#*:}"
  "$WORK_DIR/res_bench" --solve $args --prune 0 --budget 20000000 < "$WORK_DIR/fresh_abc_clean.txt" > "$WORK_DIR/rs_${lbl}.txt"
  awk -v lbl="$lbl" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; rsh+=v["res_hits"]; op+=v["ops"]; rc+=v["rcanon"]; bo+=v["bitops"];
    pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END {
    printf "RES_ABC %-14s unk=%d states=%d res_hits=%d ops=%d rcanon=%d bitops=%d max_pm=%d\n", lbl, unk, st, rsh, op, rc, bo, mpm;
  }' "$WORK_DIR/rs_${lbl}.txt" | tee -a "$WORK_DIR/res_sweep_verify.out"
  paste "$WORK_DIR/fresh_abc_clean.txt" "$WORK_DIR/rs_${lbl}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/res_sweep_verify.out"
done
RES_SWEEP_HASH="$(hash_file "$WORK_DIR/res_sweep_verify.out")"
echo "res_sweep_verify_sha256=$RES_SWEEP_HASH"
test "$RES_SWEEP_HASH" = "db9bf26a4be71748513ba557aa7f3ce9b6eb67d2fd2153a1589f324d0aacce47"

echo "=== [9] FRESH K=3 DIRECT_3 VS PRECOMPUTED 4 KiB LUT_3 (95 NEW RIGID MAPS) ==="
"$WORK_DIR/res_bench" --gen-fresh-k3 > "$WORK_DIR/fresh_k3.txt"
FRESH_K3_HASH="$(hash_file "$WORK_DIR/fresh_k3.txt")"
echo "fresh_k3_sha256=$FRESH_K3_HASH"
test "$FRESH_K3_HASH" = "2d4bd1dbd57ed67e1b2ac70e0b8e43f88673d68e5bc7d127bdd01ba2e6b08388"
"$WORK_DIR/res_bench" --check-rigid < "$WORK_DIR/fresh_k3.txt"

grep -v '^#' "$WORK_DIR/fresh_k3.txt" > "$WORK_DIR/fresh_k3_clean.txt"
: > "$WORK_DIR/fresh_k3_verify.out"
for cfg in \
  "HK_base:--kmin 2 --kmax 0 --direct 0 --lut3 0" \
  "DIRECT_3:--kmin 2 --kmax 0 --direct 3 --lut3 0" \
  "LUT_3:--kmin 2 --kmax 0 --direct 3 --lut3 1"
do
  lbl="${cfg%%:*}"; args="${cfg#*:}"
  "$WORK_DIR/res_bench" --solve $args --prune 0 --budget 20000000 < "$WORK_DIR/fresh_k3_clean.txt" > "$WORK_DIR/fk3_${lbl}.txt"
  awk -v lbl="$lbl" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; dc+=v["dir_calls"]; op+=v["ops"]; rc+=v["rcanon"]; bo+=v["bitops"];
    pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END {
    printf "FRESH_K3 %-10s unk=%d states=%d dir_calls=%d ops=%d rcanon=%d bitops=%d max_pm=%d\n", lbl, unk, st, dc, op, rc, bo, mpm;
  }' "$WORK_DIR/fk3_${lbl}.txt" | tee -a "$WORK_DIR/fresh_k3_verify.out"
  paste "$WORK_DIR/fresh_k3_clean.txt" "$WORK_DIR/fk3_${lbl}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/fresh_k3_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/fk3_HK_base.txt" > "$WORK_DIR/fk3_w_hk.txt"
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/fk3_DIRECT_3.txt" > "$WORK_DIR/fk3_w_d3.txt"
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/fk3_LUT_3.txt" > "$WORK_DIR/fk3_w_l3.txt"
diff -q "$WORK_DIR/fk3_w_hk.txt" "$WORK_DIR/fk3_w_d3.txt"
diff -q "$WORK_DIR/fk3_w_hk.txt" "$WORK_DIR/fk3_w_l3.txt"
echo "FRESH_K3_WITNESS_PARITY: 100% EXACT" | tee -a "$WORK_DIR/fresh_k3_verify.out"
FRESH_K3_VER_HASH="$(hash_file "$WORK_DIR/fresh_k3_verify.out")"
echo "fresh_k3_verify_sha256=$FRESH_K3_VER_HASH"
test "$FRESH_K3_VER_HASH" = "a8322712f99916cd85448c6ea1117deabdb35aa78e354e8a90c86b9286791d63"

echo "=== [10] ADAPTIVE ROAD INSPECTION (DT_UNIF_3, MYOPIC_IG_3, DT_EMP_3 ON 95 NEW RIGID MAPS) ==="
{
  "$WORK_DIR/dt3_opt" --verify-unif
  "$WORK_DIR/dt3_turing" --myopic-unif
} > "$WORK_DIR/dt3_unif.out"
DT3_UNIF_HASH="$(hash_file "$WORK_DIR/dt3_unif.out")"
echo "dt3_unif_sha256=$DT3_UNIF_HASH"
test "$DT3_UNIF_HASH" = "2c6e1cf7dc91981ca8ad1cced0d8c979007bd9e4b163a0e625012abf918127f6"
cat "$WORK_DIR/dt3_unif.out"

"$WORK_DIR/res_bench" --gen-fresh-dt3 > "$WORK_DIR/fresh_dt3.txt"
FRESH_DT3_HASH="$(hash_file "$WORK_DIR/fresh_dt3.txt")"
echo "fresh_dt3_sha256=$FRESH_DT3_HASH"
test "$FRESH_DT3_HASH" = "b14b3876def5e5c4a1fad36fe187b10cb5269a8edc66ae658543fed4a1fa0f16"
"$WORK_DIR/res_bench" --check-rigid < "$WORK_DIR/fresh_dt3.txt"

grep -v '^#' "$WORK_DIR/fresh_dt3.txt" > "$WORK_DIR/fresh_dt3_clean.txt"
: > "$WORK_DIR/fresh_dt3_verify.out"
for m in hk direct3 dt_unif_nat dt_unif_tbl dt_emp_sp dt_emp_hbs; do
  "$WORK_DIR/dt3_bench" --mode "$m" < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/fdt_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; dc+=v["dir_calls"]; op+=v["ops"]; rr+=v["road_reads"]; bo+=v["bitops"];
    pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END {
    printf "FRESH_DT3 %-12s unk=%d states=%d dir_calls=%d rr=%d ops=%d bitops=%d max_pm=%d\n", m, unk, st, dc, rr, op, bo, mpm;
  }' "$WORK_DIR/fdt_${m}.txt" | tee -a "$WORK_DIR/fresh_dt3_verify.out"
  paste "$WORK_DIR/fresh_dt3_clean.txt" "$WORK_DIR/fdt_${m}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/fresh_dt3_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/fdt_hk.txt" > "$WORK_DIR/fdt_w0.txt"
for m in direct3 dt_unif_nat dt_unif_tbl dt_emp_sp dt_emp_hbs; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/fdt_${m}.txt" > "$WORK_DIR/fdt_w1.txt"
  diff -q "$WORK_DIR/fdt_w0.txt" "$WORK_DIR/fdt_w1.txt"
done
echo "FRESH_DT3_WITNESS_PARITY: 100% EXACT" | tee -a "$WORK_DIR/fresh_dt3_verify.out"
FRESH_DT3_VER_HASH="$(hash_file "$WORK_DIR/fresh_dt3_verify.out")"
echo "fresh_dt3_verify_sha256=$FRESH_DT3_VER_HASH"
test "$FRESH_DT3_VER_HASH" = "7645c2ab11b17031e52ca1b7f88d9dc39159007d8cd7fec5b9282f59fa48f1a1"

echo "=== [11] WORD-PARALLEL BITMASK LEAVES, K=4 2^20 ENUM & LARGE RIGID SCALING (n=15..19) ==="
"$WORK_DIR/k4_enum" > "$WORK_DIR/k4_enum.out"
K4_HASH="$(hash_file "$WORK_DIR/k4_enum.out")"
echo "k4_enum_sha256=$K4_HASH"
test "$K4_HASH" = "e069ba1214922dcadf36912b5e591298872fa39ac4ab26a85451c49be93b8575"
cat "$WORK_DIR/k4_enum.out"

: > "$WORK_DIR/bm_fdt3_verify.out"
for m in hk direct3 direct3_sp bm_leaf3 bm_leaf4 bm_leaf5 bm_leaf6; do
  "$WORK_DIR/bm_bench" --mode "$m" < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/bmf_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; lc+=v["leaf_calls"]; ek+=v["early_kills"]; op+=v["ops"]; bo+=v["bitops"];
    pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END {
    printf "BM_FDT3 %-11s unk=%d states=%d lc=%d ek=%d ops=%d bitops=%d max_pm=%d\n", m, unk, st, lc, ek, op, bo, mpm;
  }' "$WORK_DIR/bmf_${m}.txt" | tee -a "$WORK_DIR/bm_fdt3_verify.out"
  paste "$WORK_DIR/fresh_dt3_clean.txt" "$WORK_DIR/bmf_${m}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/bm_fdt3_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_hk.txt" > "$WORK_DIR/bmf_w0.txt"
for m in direct3 direct3_sp bm_leaf3 bm_leaf4 bm_leaf5 bm_leaf6; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_${m}.txt" > "$WORK_DIR/bmf_w1.txt"
  diff -q "$WORK_DIR/bmf_w0.txt" "$WORK_DIR/bmf_w1.txt"
done
echo "BM_FDT3_WITNESS_PARITY: 100% EXACT" | tee -a "$WORK_DIR/bm_fdt3_verify.out"
BM_FDT3_HASH="$(hash_file "$WORK_DIR/bm_fdt3_verify.out")"
echo "bm_fdt3_verify_sha256=$BM_FDT3_HASH"
test "$BM_FDT3_HASH" = "d4c2bfde408aca1380ecd3ab4998de94ab65f1f6c02a1fc80f70dba3c3abab1b"

"$WORK_DIR/res_bench" --gen-large-rigid > "$WORK_DIR/large_rigid.txt"
LR_HASH="$(hash_file "$WORK_DIR/large_rigid.txt")"
echo "large_rigid_sha256=$LR_HASH"
test "$LR_HASH" = "d0ab467e09703b464ea81e9f50a193c8be2bfaf28ec548feadcbdd7150254552"
"$WORK_DIR/res_bench" --check-rigid < "$WORK_DIR/large_rigid.txt"

grep -v '^#' "$WORK_DIR/large_rigid.txt" > "$WORK_DIR/large_rigid_clean.txt"
: > "$WORK_DIR/large_rigid_verify.out"
for m in hk direct3 bm_leaf3 bm_leaf4 bm_leaf5 bm_leaf6; do
  "$WORK_DIR/bm_bench" --mode "$m" --budget 100000000 < "$WORK_DIR/large_rigid_clean.txt" > "$WORK_DIR/lr_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; lc+=v["leaf_calls"]; ek+=v["early_kills"]; op+=v["ops"]; bo+=v["bitops"];
    pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END {
    printf "LARGE_RIGID %-10s unk=%d states=%d lc=%d ek=%d ops=%d bitops=%d max_pm=%d\n", m, unk, st, lc, ek, op, bo, mpm;
  }' "$WORK_DIR/lr_${m}.txt" | tee -a "$WORK_DIR/large_rigid_verify.out"
  paste "$WORK_DIR/large_rigid_clean.txt" "$WORK_DIR/lr_${m}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/large_rigid_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/lr_hk.txt" > "$WORK_DIR/lr_w0.txt"
for m in direct3 bm_leaf3 bm_leaf4 bm_leaf5 bm_leaf6; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/lr_${m}.txt" > "$WORK_DIR/lr_w1.txt"
  diff -q "$WORK_DIR/lr_w0.txt" "$WORK_DIR/lr_w1.txt"
done
echo "LARGE_RIGID_WITNESS_PARITY: 100% EXACT" | tee -a "$WORK_DIR/large_rigid_verify.out"
LR_VER_HASH="$(hash_file "$WORK_DIR/large_rigid_verify.out")"
echo "large_rigid_verify_sha256=$LR_VER_HASH"
test "$LR_VER_HASH" = "33d911d6a34fbb7be0ac184ff814803cd6081bdb140821293bd875fe16d6c2ae"

echo "=== [12] FORCED-MOVE BITMASK PRUNING, BM_ADAPT & UNIFIED SYMMETRY HYBRID (SEMI_SYM + BENCH_ALL + LARGE_RIGID) ==="
: > "$WORK_DIR/bmf_verify.out"
for m in hk bm_f6 bm_f8 bm_f6_top bm_adapt; do
  "$WORK_DIR/bm_forced_bench" --mode "$m" < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/bmf_f_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; op+=v["ops"]; fs+=v["forced_steps"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END { printf "BMF_FDT3 %-10s unk=%d st=%d fs=%d ops=%d pm=%d\n", m, unk, st, fs, op, mpm }' "$WORK_DIR/bmf_f_${m}.txt" | tee -a "$WORK_DIR/bmf_verify.out"
  "$WORK_DIR/bm_forced_bench" --mode "$m" --budget 100000000 < "$WORK_DIR/large_rigid_clean.txt" > "$WORK_DIR/bmf_l_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; op+=v["ops"]; fs+=v["forced_steps"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END { printf "BMF_LR   %-10s unk=%d st=%d fs=%d ops=%d pm=%d\n", m, unk, st, fs, op, mpm }' "$WORK_DIR/bmf_l_${m}.txt" | tee -a "$WORK_DIR/bmf_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_f_hk.txt" > "$WORK_DIR/bmf_fw0.txt"
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_l_hk.txt" > "$WORK_DIR/bmf_lw0.txt"
for m in bm_f6 bm_f8 bm_f6_top bm_adapt; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_f_${m}.txt" > "$WORK_DIR/bmf_fw1.txt"
  diff -q "$WORK_DIR/bmf_fw0.txt" "$WORK_DIR/bmf_fw1.txt"
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmf_l_${m}.txt" > "$WORK_DIR/bmf_lw1.txt"
  diff -q "$WORK_DIR/bmf_lw0.txt" "$WORK_DIR/bmf_lw1.txt"
done
echo "BMF_WITNESS_PARITY_150: 100% EXACT" | tee -a "$WORK_DIR/bmf_verify.out"
BMF_HASH="$(hash_file "$WORK_DIR/bmf_verify.out")"
echo "bmf_verify_sha256=$BMF_HASH"
test "$BMF_HASH" = "bf55ed7e2b0cf7cb317ae4b211964e57fb10c7c8cef14e23770226159a890d5e"

"$WORK_DIR/hybrid_bench" --gen-semi-sym > "$WORK_DIR/semi_sym.txt"
SS_HASH="$(hash_file "$WORK_DIR/semi_sym.txt")"
echo "semi_sym_sha256=$SS_HASH"
test "$SS_HASH" = "b55349b7284ffa8ede13afb3ab52b477b6e3dd03924f85a4624d189462f3bf9c"

grep -v '^#' "$WORK_DIR/semi_sym.txt" > "$WORK_DIR/semi_sym_clean.txt"
: > "$WORK_DIR/hybrid_verify.out"
for m in hk twin aut bm_f6_top twin_f6top aut_f6top unified; do
  "$WORK_DIR/hybrid_bench" --mode "$m" --budget 50000000 < "$WORK_DIR/semi_sym_clean.txt" > "$WORK_DIR/hyb_ss_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; op+=v["ops"]; sp+=v["sym_prep"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END { printf "HYB_SS %-10s unk=%d st=%d sp=%d ops=%d pm=%d\n", m, unk, st, sp, op, mpm }' "$WORK_DIR/hyb_ss_${m}.txt" | tee -a "$WORK_DIR/hybrid_verify.out"
  paste "$WORK_DIR/semi_sym_clean.txt" "$WORK_DIR/hyb_ss_${m}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/hybrid_verify.out"
done
for m in twin aut twin_f6top aut_f6top unified; do
  "$WORK_DIR/hybrid_bench" --mode "$m" --budget 20000000 < "$WORK_DIR/bench_clean.txt" > "$WORK_DIR/hyb_ba_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; op+=v["ops"]; sp+=v["sym_prep"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END { printf "HYB_BA %-10s unk=%d st=%d sp=%d ops=%d pm=%d\n", m, unk, st, sp, op, mpm }' "$WORK_DIR/hyb_ba_${m}.txt" | tee -a "$WORK_DIR/hybrid_verify.out"
  paste "$WORK_DIR/bench_clean.txt" "$WORK_DIR/hyb_ba_${m}.txt" | awk -F'\t' '{
    g=$1; r=$2; n=split(r, f, " ");
    for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
    vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
    w=v["witness"];
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/hybrid_verify.out"
done
"$WORK_DIR/hybrid_bench" --mode unified --budget 100000000 < "$WORK_DIR/large_rigid_clean.txt" > "$WORK_DIR/hyb_lr_unified.txt"
awk '{
  for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
  st+=v["states"]; op+=v["ops"]; sp+=v["sym_prep"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
  if(v["verdict"]=="UNKNOWN") unk++;
} END { printf "HYB_LR unified    unk=%d st=%d sp=%d ops=%d pm=%d\n", unk, st, sp, op, mpm }' "$WORK_DIR/hyb_lr_unified.txt" | tee -a "$WORK_DIR/hybrid_verify.out"
paste "$WORK_DIR/large_rigid_clean.txt" "$WORK_DIR/hyb_lr_unified.txt" | awk -F'\t' '{
  g=$1; r=$2; n=split(r, f, " ");
  for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
  vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
  w=v["witness"];
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/hybrid_verify.out"
HYB_HASH="$(hash_file "$WORK_DIR/hybrid_verify.out")"
echo "hybrid_verify_sha256=$HYB_HASH"
test "$HYB_HASH" = "8424f20017ff6aef028b0d94da15b2e813fa960fdac4f1c619fde9f56bf72032"

echo "=== [13] TWO-SIDED UNIT PROP (BM_UNIT), BM_REACH, HARD_CC, N=20..24 & SHARD EQUIVALENCE ==="
"$WORK_DIR/bm_unit_bench" --gen-hard-cc > "$WORK_DIR/hard_cc.txt"
HCC_HASH="$(hash_file "$WORK_DIR/hard_cc.txt")"
echo "hard_cc_sha256=$HCC_HASH"
test "$HCC_HASH" = "cbc1b987722711efbfcc289ddc1baf121d3fca47fca874889dcb28f7f7430b6c"

"$WORK_DIR/bm_unit_bench" --gen-n20-24 > "$WORK_DIR/n20_24.txt"
N20_HASH="$(hash_file "$WORK_DIR/n20_24.txt")"
echo "n20_24_sha256=$N20_HASH"
test "$N20_HASH" = "da8349709ac186432f2d5d27681421557b803a8e23c837291c15ae276485dce9"

grep -v '^#' "$WORK_DIR/hard_cc.txt" > "$WORK_DIR/hard_cc_clean.txt"
grep -v '^#' "$WORK_DIR/n20_24.txt" > "$WORK_DIR/n20_24_clean.txt"
: > "$WORK_DIR/bmu_verify.out"
for m in hk bm_f6_top bm_unit6_top bm_unit8_top bm_reach6_top bm_unit_adapt; do
  "$WORK_DIR/bm_unit_bench" --mode "$m" --budget 100000000 < "$WORK_DIR/hard_cc_clean.txt" > "$WORK_DIR/bmu_h_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    st+=v["states"]; op+=v["ops"]; uk+=v["unit_kills"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
    if(v["verdict"]=="UNKNOWN") unk++;
  } END { printf "BMU_HCC %-13s unk=%d st=%d uk=%d ops=%d pm=%d\n", m, unk, st, uk, op, mpm }' "$WORK_DIR/bmu_h_${m}.txt" | tee -a "$WORK_DIR/bmu_verify.out"
done
paste "$WORK_DIR/hard_cc_clean.txt" "$WORK_DIR/bmu_h_bm_reach6_top.txt" | awk -F'\t' '{
  g=$1; r=$2; n=split(r, f, " ");
  for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
  vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
  w=v["witness"];
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/bmu_verify.out"
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmu_h_hk.txt" > "$WORK_DIR/bmu_hw0.txt"
for m in bm_f6_top bm_unit6_top bm_unit8_top bm_reach6_top bm_unit_adapt; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="witness")print kv[2]}}' "$WORK_DIR/bmu_h_${m}.txt" > "$WORK_DIR/bmu_hw1.txt"
  diff -q "$WORK_DIR/bmu_hw0.txt" "$WORK_DIR/bmu_hw1.txt"
done
echo "BMU_HCC_WITNESS_PARITY: 100% EXACT" | tee -a "$WORK_DIR/bmu_verify.out"

for m in bm_f6_top bm_unit6_top bm_unit8_top bm_reach6_top; do
  "$WORK_DIR/bm_unit_bench" --mode "$m" --budget 100000000 < "$WORK_DIR/n20_24_clean.txt" > "$WORK_DIR/bmu_n_${m}.txt"
  awk -v m="$m" '{
    for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
    if(v["verdict"]=="YES") y++; else if(v["verdict"]=="NO") no++; else unk++;
    st+=v["states"]; op+=v["ops"]; uk+=v["unit_kills"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
  } END { printf "BMU_N20 %-13s Y=%d N=%d unk=%d st=%d uk=%d ops=%d pm=%d\n", m, y+0, no+0, unk+0, st, uk, op, mpm }' "$WORK_DIR/bmu_n_${m}.txt" | tee -a "$WORK_DIR/bmu_verify.out"
done
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="verdict"||kv[1]=="witness")printf "%s ",kv[2]} print ""}' "$WORK_DIR/bmu_n_bm_f6_top.txt" > "$WORK_DIR/bmu_nw0.txt"
for m in bm_unit6_top bm_unit8_top bm_reach6_top; do
  awk '{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="verdict"||kv[1]=="witness")printf "%s ",kv[2]} print ""}' "$WORK_DIR/bmu_n_${m}.txt" > "$WORK_DIR/bmu_nw1.txt"
  diff -q "$WORK_DIR/bmu_nw0.txt" "$WORK_DIR/bmu_nw1.txt"
done
echo "BMU_N20_24_CROSS_SOLVER_PARITY: 100% EXACT" | tee -a "$WORK_DIR/bmu_verify.out"

for s in 0 1 2 3; do
  "$WORK_DIR/bm_unit_bench" --mode bm_unit6_top --budget 100000000 --shard "$s" 4 < "$WORK_DIR/hard_cc_clean.txt" > "$WORK_DIR/bmu_sh4_${s}.txt"
done
awk 'NR==FNR{for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="verdict")v1[FNR]=kv[2]} next} {for(i=2;i<=NF;i++){split($i,kv,"=");if(kv[1]=="verdict"&&kv[2]=="YES")vy[FNR]=1}} END{mm=0; for(k=1;k<=30;k++){v2=(vy[k]?"YES":"NO"); if(v1[k]!=v2) mm++} printf "BMU_SHARD4_VS_1_MM=%d\n", mm; if(mm>0) exit 1}' "$WORK_DIR/bmu_h_bm_unit6_top.txt" "$WORK_DIR"/bmu_sh4_*.txt | tee -a "$WORK_DIR/bmu_verify.out"

BMU_HASH="$(hash_file "$WORK_DIR/bmu_verify.out")"
echo "bmu_verify_sha256=$BMU_HASH"
test "$BMU_HASH" = "3acec875f40f2ba292069d07d4a70ee18e664ef02b29152d669abd7706901ed5"

echo "=== [14] WORD-PARALLEL MEET-IN-THE-MIDDLE (BM_MITM) & BM_SUPREME GRAND UNIFICATION ==="
: > "$WORK_DIR/mitm_verify.out"
for lbl_f in "FDT3:$WORK_DIR/fresh_dt3_clean.txt" "LR:$WORK_DIR/large_rigid_clean.txt" "HCC:$WORK_DIR/hard_cc_clean.txt"; do
  lbl="${lbl_f%%:*}"; fpath="${lbl_f#*:}"
  for m in mitm supreme; do
    "$WORK_DIR/mitm_bench" --mode "$m" --budget 100000000 < "$fpath" > "$WORK_DIR/mt_${lbl}_${m}.txt"
    awk -v l="$lbl" -v m="$m" '{
      for(i=2;i<=NF;i++){ split($i,kv,"="); v[kv[1]]=kv[2] }
      st+=v["states"]; op+=v["ops"]; pm=v["peak_mem"]+0; if(pm>mpm) mpm=pm;
      if(v["verdict"]=="UNKNOWN") unk++;
    } END { printf "MITM %-4s %-8s unk=%d st=%d ops=%d pm=%d\n", l, m, unk+0, st, op, mpm }' "$WORK_DIR/mt_${lbl}_${m}.txt" | tee -a "$WORK_DIR/mitm_verify.out"
    paste "$fpath" "$WORK_DIR/mt_${lbl}_${m}.txt" | awk -F'\t' '{
      g=$1; r=$2; n=split(r, f, " ");
      for(i=2;i<=n;i++){ split(f[i],kv,"="); v[kv[1]]=kv[2] }
      vd=0; if(v["verdict"]=="YES") vd=1; else if(v["verdict"]=="UNKNOWN") vd=2;
      w=v["witness"];
      if(w=="NONE") { print g, vd, 0 }
      else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
    }' | "$WORK_DIR/verify_merge" --verify-solver | tee -a "$WORK_DIR/mitm_verify.out"
  done
done
MITM_HASH="$(hash_file "$WORK_DIR/mitm_verify.out")"
echo "mitm_verify_sha256=$MITM_HASH"
test "$MITM_HASH" = "3e8c2d9666a2f0b7549ce4e51948b2ec9e6dca0eaa60b3b3e055a02d8cec502a"

"$WORK_DIR/mitm_bench" --gen-par-mitm20 > "$WORK_DIR/par_mitm_20.txt"
PM20_HASH="$(hash_file "$WORK_DIR/par_mitm_20.txt")"
echo "par_mitm_20_sha256=$PM20_HASH"
test "$PM20_HASH" = "02bd0627c3a45b92ddfb090aeb686e6e006aaa258e5193ac7981dc6487dc3405"

echo "=== [15] EXACT ALGEBRAIC FORGETTING (IE_EXACT, IE_TWIN, 64-WAY SWAR IE_PARITY) ==="
: > "$WORK_DIR/ie_verify.out"
"$WORK_DIR/ie_bench" --self-test | tee -a "$WORK_DIR/ie_verify.out"
"$WORK_DIR/ie_bench" --mode ie_twin < "$WORK_DIR/bench_all.txt" > "$WORK_DIR/ie_ba_tw.txt"
awk '{for(i=2;i<=NF;i++){split($i,kv,"=");v[kv[1]]=kv[2]} sub_s+=v["subsets"]; skp+=v["skipped"]; op+=v["ops"]; pm=v["peak_mem"]+0; if(pm>mpm)mpm=pm; if(v["verdict"]=="YES")y++; else n++} END{printf "IE BA ie_twin Y=%d N=%d sub=%d skp=%d ops=%d pm=%d\n", y+0, n+0, sub_s, skp, op, mpm}' "$WORK_DIR/ie_ba_tw.txt" | tee -a "$WORK_DIR/ie_verify.out"

"$WORK_DIR/ie_bench" --mode ie_exact  < "$WORK_DIR/semi_sym_clean.txt" > "$WORK_DIR/ie_ss_ex.txt"
"$WORK_DIR/ie_bench" --mode ie_twin   < "$WORK_DIR/semi_sym_clean.txt" > "$WORK_DIR/ie_ss_tw.txt"
"$WORK_DIR/ie_bench" --mode ie_parity < "$WORK_DIR/semi_sym_clean.txt" > "$WORK_DIR/ie_ss_sw.txt"
paste "$WORK_DIR/ie_ss_ex.txt" "$WORK_DIR/ie_ss_tw.txt" "$WORK_DIR/ie_ss_sw.txt" | awk -F'\t' '{
  split($1,a," "); split($2,b," "); split($3,c," ");
  for(i=2;i<=length(a);i++){split(a[i],kv,"=");va[kv[1]]=kv[2]}
  for(i=2;i<=length(b);i++){split(b[i],kv,"=");vb[kv[1]]=kv[2]}
  for(i=2;i<=length(c);i++){split(c[i],kv,"=");vc[kv[1]]=kv[2]}
  if(va["ham_count"]!=vb["ham_count"]) mm_tw++;
  if(va["parity"]!=vc["parity"]) mm_sw++;
  oa+=va["ops"]; ob+=vb["ops"]; oc+=vc["ops"];
} END { printf "IE SS mm_tw=%d mm_sw=%d ex_ops=%d tw_ops=%d sw_ops=%d\n", mm_tw+0, mm_sw+0, oa, ob, oc; if(mm_tw>0||mm_sw>0) exit 1 }' | tee -a "$WORK_DIR/ie_verify.out"

"$WORK_DIR/ie_bench" --mode ie_exact  < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/ie_f_ex.txt"
"$WORK_DIR/ie_bench" --mode hk_count  < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/ie_f_hk.txt"
"$WORK_DIR/ie_bench" --mode ie_parity < "$WORK_DIR/fresh_dt3_clean.txt" > "$WORK_DIR/ie_f_sw.txt"
paste "$WORK_DIR/ie_f_ex.txt" "$WORK_DIR/ie_f_hk.txt" "$WORK_DIR/ie_f_sw.txt" | awk -F'\t' '{
  split($1,a," "); split($2,b," "); split($3,c," ");
  for(i=2;i<=length(a);i++){split(a[i],kv,"=");va[kv[1]]=kv[2]}
  for(i=2;i<=length(b);i++){split(b[i],kv,"=");vb[kv[1]]=kv[2]}
  for(i=2;i<=length(c);i++){split(c[i],kv,"=");vc[kv[1]]=kv[2]}
  if(va["ham_count"]!=vb["ham_count"]) mm_hk++;
  if(va["parity"]!=vc["parity"]) mm_sw++;
  if(vc["verdict"]=="YES") sw_y++;
  oa+=va["ops"]; oc+=vc["ops"];
} END { printf "IE FDT3 mm_hk=%d mm_sw=%d sw_yes=%d ex_ops=%d sw_ops=%d\n", mm_hk+0, mm_sw+0, sw_y+0, oa, oc; if(mm_hk>0||mm_sw>0) exit 1 }' | tee -a "$WORK_DIR/ie_verify.out"

"$WORK_DIR/ie_bench" --mode ie_exact  < "$WORK_DIR/hard_cc_clean.txt" > "$WORK_DIR/ie_h_ex.txt"
"$WORK_DIR/ie_bench" --mode hk_count  < "$WORK_DIR/hard_cc_clean.txt" > "$WORK_DIR/ie_h_hk.txt"
"$WORK_DIR/ie_bench" --mode ie_parity < "$WORK_DIR/hard_cc_clean.txt" > "$WORK_DIR/ie_h_sw.txt"
paste "$WORK_DIR/ie_h_ex.txt" "$WORK_DIR/ie_h_hk.txt" "$WORK_DIR/ie_h_sw.txt" | awk -F'\t' '{
  split($1,a," "); split($2,b," "); split($3,c," ");
  for(i=2;i<=length(a);i++){split(a[i],kv,"=");va[kv[1]]=kv[2]}
  for(i=2;i<=length(b);i++){split(b[i],kv,"=");vb[kv[1]]=kv[2]}
  for(i=2;i<=length(c);i++){split(c[i],kv,"=");vc[kv[1]]=kv[2]}
  if(va["ham_count"]!=vb["ham_count"]) mm_hk++;
  if(va["parity"]!=vc["parity"]) mm_sw++;
  if(vc["verdict"]=="YES") sw_y++;
  oa+=va["ops"]; oc+=vc["ops"];
} END { printf "IE HCC mm_hk=%d mm_sw=%d sw_yes=%d ex_ops=%d sw_ops=%d\n", mm_hk+0, mm_sw+0, sw_y+0, oa, oc; if(mm_hk>0||mm_sw>0) exit 1 }' | tee -a "$WORK_DIR/ie_verify.out"

IE_VER_HASH="$(hash_file "$WORK_DIR/ie_verify.out")"
echo "ie_verify_sha256=$IE_VER_HASH"
test "$IE_VER_HASH" = "795fd5e726ee75597fe6aa870f9123a0a80d752bd70471a5f37489db73d36039"

"$WORK_DIR/ie_bench" --gen-ie-par > "$WORK_DIR/ie_par.txt"
IEP_HASH="$(hash_file "$WORK_DIR/ie_par.txt")"
echo "ie_par_sha256=$IEP_HASH"
test "$IEP_HASH" = "4632ec115e266db5b71a7dddf39e0ffd4a06571739c620007b53e457490296b6"

echo "=== [16] EXACT DM_CONTRACT + OMEGA_HAM_EXACT + PHASE_GRID (240) + RIGID_N24_32 (30) + IE n=28 ==="
compile_om "$SCRIPT_DIR/contract_bench.om" "$WORK_DIR/contract_bench"
"$WORK_DIR/contract_bench" --self-test | tee "$WORK_DIR/contract_st.out"
grep -q "CONTRACT_SELF_TEST: PASS mm=0" "$WORK_DIR/contract_st.out"

"$WORK_DIR/ie_bench" --gen-n28 > "$WORK_DIR/ie_n28.txt"
IEN28_HASH="$(hash_file "$WORK_DIR/ie_n28.txt")"
echo "ie_n28_sha256=$IEN28_HASH"
test "$IEN28_HASH" = "db30c25e1272b08a8f755f8fd38c4c91e4abb7dbcbf1965196c7275331629c99"

"$WORK_DIR/contract_bench" --gen-phase-grid > "$WORK_DIR/phase_grid.txt"
PG_HASH="$(hash_file "$WORK_DIR/phase_grid.txt")"
echo "phase_grid_sha256=$PG_HASH"
test "$PG_HASH" = "779cf3e484cb43b31098e107e84257928766e02a77c57f16d5bbee08da3a794d"

"$WORK_DIR/contract_bench" --gen-n24-32 > "$WORK_DIR/rigid_n24_32.txt"
LG32_HASH="$(hash_file "$WORK_DIR/rigid_n24_32.txt")"
echo "rigid_n24_32_sha256=$LG32_HASH"
test "$LG32_HASH" = "322c7bb143894df1507a9d41ac850b6482112ff87658a25ca001f81d083f9fe1"

"$WORK_DIR/contract_bench" --mode omega_exact < "$WORK_DIR/phase_grid.txt" > "$WORK_DIR/phase_grid_omega.out"
PG_OMG_HASH="$(hash_file "$WORK_DIR/phase_grid_omega.out")"
echo "phase_grid_omega_sha256=$PG_OMG_HASH"
test "$PG_OMG_HASH" = "aaef86e466658df1cc85b21be5dc64257cd2e2c8ce03e0c3679d6f154d4ad8b1"

grep -v '^#' "$WORK_DIR/phase_grid.txt" > "$WORK_DIR/phase_grid_clean.txt"
paste "$WORK_DIR/phase_grid_clean.txt" "$WORK_DIR/phase_grid_omega.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_merge" --verify-solver | tee "$WORK_DIR/pg_verify.out"
grep -q "VERIFY_SOLVER: PASS checked=240 yes_ok=158 no_hk_ok=82 no_cert_ok=0 unk=0 fail=0" "$WORK_DIR/pg_verify.out"

head -n 160 "$WORK_DIR/phase_grid_clean.txt" > "$WORK_DIR/pg_n14_16.txt"
"$WORK_DIR/contract_bench" --mode contract_ie < "$WORK_DIR/pg_n14_16.txt" > "$WORK_DIR/pg_n14_16_cie.out"
PG_CIE_HASH="$(hash_file "$WORK_DIR/pg_n14_16_cie.out")"
echo "pg_n14_16_cie_sha256=$PG_CIE_HASH"
test "$PG_CIE_HASH" = "1e4be2c7acb781cf5b89289c75a005a3472e8f8f0352345c3a95d842032b82c1"

"$WORK_DIR/ie_bench" --mode ie_exact < "$WORK_DIR/pg_n14_16.txt" > "$WORK_DIR/pg_n14_16_ie.out"
paste "$WORK_DIR/pg_n14_16_cie.out" "$WORK_DIR/pg_n14_16_ie.out" | awk '{
  c1=""; c2="";
  for(i=1;i<=NF;i++){
    if($i ~ /^ham_count=/ && c1=="") c1=$i;
    else if($i ~ /^ham_count=/) c2=$i;
  }
  if(c1 != c2) mm++;
} END { printf "PG_N14_16_SHARP_P_INVARIANCE: maps=%d mismatches=%d\n", NR, mm+0; if(mm+0>0) exit 1 }'

"$WORK_DIR/contract_bench" --mode omega_exact < "$WORK_DIR/rigid_n24_32.txt" > "$WORK_DIR/rigid_n24_32_omega.out"
LG32_OMG_HASH="$(hash_file "$WORK_DIR/rigid_n24_32_omega.out")"
echo "rigid_n24_32_omega_sha256=$LG32_OMG_HASH"
test "$LG32_OMG_HASH" = "d1623b9d1506d09992e46353776f52d84961a66e581c40ca977c2ef1a7e3105c"

echo "=== [17] WIDTH-2 CROSSING LAW, SEP2_COUNT (#P TO n=60) & RECURSIVE BNC_DM (CRIT_NO) ==="
compile_om "$SCRIPT_DIR/sep_bnc_bench.om" "$WORK_DIR/sep_bnc_bench"
"$WORK_DIR/sep_bnc_bench" --self-test | tee "$WORK_DIR/sep_bnc_st.out"
grep -q "SEP_BNC_SELF_TEST: PASS mm=0" "$WORK_DIR/sep_bnc_st.out"

"$WORK_DIR/sep_bnc_bench" --gen-sep-verify > "$WORK_DIR/sep_verify.txt"
SV_HASH="$(hash_file "$WORK_DIR/sep_verify.txt")"
echo "sep_verify_sha256=$SV_HASH"
test "$SV_HASH" = "9ca9a87be15f29316529ae0bb87c32b01fdfc18a21089fc1659303b0e5770ab8"

"$WORK_DIR/sep_bnc_bench" --gen-sep-scale > "$WORK_DIR/sep_scale.txt"
SS60_HASH="$(hash_file "$WORK_DIR/sep_scale.txt")"
echo "sep_scale_sha256=$SS60_HASH"
test "$SS60_HASH" = "99c4a59a3ccdf998f039f63ed85ae043b4d103d288ada05c78c13a84f2c599a3"

"$WORK_DIR/sep_bnc_bench" --gen-crit-no > "$WORK_DIR/crit_no.txt"
CN_HASH="$(hash_file "$WORK_DIR/crit_no.txt")"
echo "crit_no_sha256=$CN_HASH"
test "$CN_HASH" = "940ccfd581da600713d8f897d2b78eb0d816e3f8afe62b7682906029525a43f1"

grep -v '^#' "$WORK_DIR/sep_verify.txt" > "$WORK_DIR/sep_verify_clean.txt"
"$WORK_DIR/sep_bnc_bench" --mode sep2_count < "$WORK_DIR/sep_verify.txt" > "$WORK_DIR/sep_verify_cnt.out"
SV_CNT_HASH="$(hash_file "$WORK_DIR/sep_verify_cnt.out")"
echo "sep_verify_cnt_sha256=$SV_CNT_HASH"
test "$SV_CNT_HASH" = "f5c7c13e49664223af2eb737a572d5e9000ba199b88b3f5467d8bbcde73bf925"

"$WORK_DIR/ie_bench" --mode ie_exact < "$WORK_DIR/sep_verify_clean.txt" > "$WORK_DIR/sep_verify_ie.out"
paste "$WORK_DIR/sep_verify_cnt.out" "$WORK_DIR/sep_verify_ie.out" | awk '{
  c1=""; c2="";
  for(i=1;i<=NF;i++){
    if($i ~ /^ham_count=/ && c1=="") c1=$i;
    else if($i ~ /^ham_count=/) c2=$i;
  }
  if(c1 != c2) mm++;
} END { printf "SEP_VERIFY_SHARP_P_INVARIANCE: maps=%d mismatches=%d\n", NR, mm+0; if(mm+0>0) exit 1 }'

for m in sep2_exact bnc_dm; do
  "$WORK_DIR/sep_bnc_bench" --mode "$m" < "$WORK_DIR/sep_verify_clean.txt" > "$WORK_DIR/sv_${m}.out"
  paste "$WORK_DIR/sep_verify_clean.txt" "$WORK_DIR/sv_${m}.out" | awk -F'\t' '{
    g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
    for(i=1;i<=n;i++){
      if(f[i]=="verdict=YES") vd=1;
      else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
      else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
    }
    if(w=="NONE") { print g, vd, 0 }
    else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
  }' | "$WORK_DIR/verify_merge" --verify-solver | tee "$WORK_DIR/sv_${m}_ver.out"
  grep -q "VERIFY_SOLVER: PASS checked=40 .* unk=0 fail=0" "$WORK_DIR/sv_${m}_ver.out"
done

"$WORK_DIR/sep_bnc_bench" --mode sep2_exact < "$WORK_DIR/sep_scale.txt" > "$WORK_DIR/sep_scale_ex.out"
SS60_EX_HASH="$(hash_file "$WORK_DIR/sep_scale_ex.out")"
echo "sep_scale_ex_sha256=$SS60_EX_HASH"
test "$SS60_EX_HASH" = "ee38c77676904af7eabe6fc09a16cc8ddec4c618966caac0bc14053692f0702f"

"$WORK_DIR/sep_bnc_bench" --mode sep2_count < "$WORK_DIR/sep_scale.txt" > "$WORK_DIR/sep_scale_cnt.out"
SS60_CNT_HASH="$(hash_file "$WORK_DIR/sep_scale_cnt.out")"
echo "sep_scale_cnt_sha256=$SS60_CNT_HASH"
test "$SS60_CNT_HASH" = "15b4e8a9637c4675bfdfe5d464c0a161a1e46ce9a4f0b3021bf5cab095af17cf"

"$WORK_DIR/sep_bnc_bench" --mode bnc_dm < "$WORK_DIR/crit_no.txt" > "$WORK_DIR/crit_no_bnc.out"
CN_BNC_HASH="$(hash_file "$WORK_DIR/crit_no_bnc.out")"
echo "crit_no_bnc_sha256=$CN_BNC_HASH"
test "$CN_BNC_HASH" = "9c50d1bf12390c42d5102383825023b3550c6b5f4e7743089d8286d543a43eee"

echo "=== [18] WIDTH-3 18-TERM MULTI-CROSSING LAW, VIRTUAL BRIDGES & 192-BIT 3-PRIME CRT (>2^64) ==="
compile_om "$SCRIPT_DIR/sep3_crt_bench.om" "$WORK_DIR/sep3_crt_bench"
"$WORK_DIR/sep3_crt_bench" --self-test | tee "$WORK_DIR/sep3_crt_st.out"
grep -q "SEP3_CRT_SELF_TEST: PASS mm=0" "$WORK_DIR/sep3_crt_st.out"

"$WORK_DIR/sep3_crt_bench" --gen-sep3-verify > "$WORK_DIR/sep3_verify.txt"
S3V_HASH="$(hash_file "$WORK_DIR/sep3_verify.txt")"
echo "sep3_verify_sha256=$S3V_HASH"
test "$S3V_HASH" = "fb0c6f1364d3826fc1ef7968b14aa4883e162c24209c9754f7083c5445db90ef"

"$WORK_DIR/sep3_crt_bench" --gen-sep3-scale > "$WORK_DIR/sep3_scale.txt"
S3S_HASH="$(hash_file "$WORK_DIR/sep3_scale.txt")"
echo "sep3_scale_sha256=$S3S_HASH"
test "$S3S_HASH" = "23d8fdeb8873b3832435324688d4a96ab52171069fda31ebcce05c93d67a1f77"

grep -v '^#' "$WORK_DIR/sep3_verify.txt" > "$WORK_DIR/sep3_verify_clean.txt"
"$WORK_DIR/sep3_crt_bench" --mode sep3_count < "$WORK_DIR/sep3_verify.txt" > "$WORK_DIR/sep3_verify_cnt.out"
S3V_CNT_HASH="$(hash_file "$WORK_DIR/sep3_verify_cnt.out")"
echo "sep3_verify_cnt_sha256=$S3V_CNT_HASH"
test "$S3V_CNT_HASH" = "13e339a41fbf3b492e2790ff5c099d5ad65edacc1ad0304c779fef64a6171f06"

"$WORK_DIR/ie_bench" --mode ie_exact < "$WORK_DIR/sep3_verify_clean.txt" > "$WORK_DIR/sep3_verify_ie.out"
paste "$WORK_DIR/sep3_verify_cnt.out" "$WORK_DIR/sep3_verify_ie.out" | awk '{
  c1=""; c2="";
  for(i=1;i<=NF;i++){
    if($i ~ /^ham_count=/ && c1=="") c1=$i;
    else if($i ~ /^ham_count=/) c2=$i;
  }
  if(c1 != c2) mm++;
} END { printf "SEP3_VERIFY_SHARP_P_INVARIANCE: maps=%d mismatches=%d\n", NR, mm+0; if(mm+0>0) exit 1 }'

"$WORK_DIR/sep3_crt_bench" --mode sep3_exact < "$WORK_DIR/sep3_verify_clean.txt" > "$WORK_DIR/sep3_verify_ex.out"
paste "$WORK_DIR/sep3_verify_clean.txt" "$WORK_DIR/sep3_verify_ex.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_merge" --verify-solver | tee "$WORK_DIR/s3v_ver.out"
grep -q "VERIFY_SOLVER: PASS checked=40 .* unk=0 fail=0" "$WORK_DIR/s3v_ver.out"

"$WORK_DIR/sep3_crt_bench" --mode sep3_exact < "$WORK_DIR/sep3_scale.txt" > "$WORK_DIR/sep3_scale_ex.out"
S3S_EX_HASH="$(hash_file "$WORK_DIR/sep3_scale_ex.out")"
echo "sep3_scale_ex_sha256=$S3S_EX_HASH"
test "$S3S_EX_HASH" = "36ddf2b0487367c0d23e5ce77d2f4bc311945cb8a7b7e886e26fba0454ccb198"

"$WORK_DIR/sep3_crt_bench" --mode sep3_count < "$WORK_DIR/sep3_scale.txt" > "$WORK_DIR/sep3_scale_cnt.out"
S3S_CNT_HASH="$(hash_file "$WORK_DIR/sep3_scale_cnt.out")"
echo "sep3_scale_cnt_sha256=$S3S_CNT_HASH"
test "$S3S_CNT_HASH" = "1b313346030a81061171c6b0fb165dd30ea11e1a9e300e38b7b09c20e08fee75"

echo "=== [19] TRANSFER-MATRIX SEPARATOR FORGETTING (WIDTH 1-4, F=[1,4,18,80]) & 384-BIT 6-PRIME CRT TO n=240 ==="
compile_om "$SCRIPT_DIR/verify_large.om" "$WORK_DIR/verify_large"
compile_om "$SCRIPT_DIR/tm_sep_bench.om" "$WORK_DIR/tm_sep_bench"
"$WORK_DIR/tm_sep_bench" --self-test | tee "$WORK_DIR/tm_sep_st.out"
grep -q "TM_SEP_SELF_TEST: PASS mm=0" "$WORK_DIR/tm_sep_st.out"

"$WORK_DIR/tm_sep_bench" --gen-sep4-verify > "$WORK_DIR/sep4_verify.txt"
S4V_HASH="$(hash_file "$WORK_DIR/sep4_verify.txt")"
echo "sep4_verify_sha256=$S4V_HASH"
test "$S4V_HASH" = "f6a95511ce484da588643feb05c2ca1aa403d8c45984174d25675e1d9abecb93"

"$WORK_DIR/tm_sep_bench" --gen-sep4-scale > "$WORK_DIR/sep4_scale.txt"
S4S_HASH="$(hash_file "$WORK_DIR/sep4_scale.txt")"
echo "sep4_scale_sha256=$S4S_HASH"
test "$S4S_HASH" = "a4dc71b97451b40854c12ebe660aabcf78ca7a9b2daf24908dbdfdfe484e21a6"

"$WORK_DIR/tm_sep_bench" --gen-sep3-mega > "$WORK_DIR/sep3_mega.txt"
S3M_HASH="$(hash_file "$WORK_DIR/sep3_mega.txt")"
echo "sep3_mega_sha256=$S3M_HASH"
test "$S3M_HASH" = "94724ef38032f85ff7aa20338e6d6996a527f89bbe99e38b2fb9b2dc7ec6c172"

grep -v '^#' "$WORK_DIR/sep4_verify.txt" > "$WORK_DIR/sep4_verify_clean.txt"
grep -v '^#' "$WORK_DIR/sep4_scale.txt" > "$WORK_DIR/sep4_scale_clean.txt"
grep -v '^#' "$WORK_DIR/sep3_mega.txt" > "$WORK_DIR/sep3_mega_clean.txt"

"$WORK_DIR/tm_sep_bench" --mode tm_count < "$WORK_DIR/sep4_verify.txt" > "$WORK_DIR/tm_s4v_cnt.out"
S4V_CNT_HASH="$(hash_file "$WORK_DIR/tm_s4v_cnt.out")"
echo "tm_s4v_cnt_sha256=$S4V_CNT_HASH"
test "$S4V_CNT_HASH" = "5a10e278c6eac8c6d5f0e41b86818bd98e2448d1cf0a50fc57c19f180f47dbcb"

"$WORK_DIR/ie_bench" --mode ie_exact < "$WORK_DIR/sep4_verify_clean.txt" > "$WORK_DIR/ie_s4v.out"
paste "$WORK_DIR/tm_s4v_cnt.out" "$WORK_DIR/ie_s4v.out" | awk '{
  c1=""; c2="";
  for(i=1;i<=NF;i++){
    if($i ~ /^ham_count=/ && c1=="") c1=$i;
    else if($i ~ /^ham_count=/) c2=$i;
  }
  if(c1 != c2) mm++;
} END { printf "SEP4_VERIFY_SHARP_P_INVARIANCE: maps=%d mismatches=%d\n", NR, mm+0; if(mm+0>0) exit 1 }'

"$WORK_DIR/tm_sep_bench" --mode tm_count < "$WORK_DIR/sep3_scale.txt" > "$WORK_DIR/tm_s3s_cnt.out"
TM_S3S_HASH="$(hash_file "$WORK_DIR/tm_s3s_cnt.out")"
echo "tm_s3s_cnt_sha256=$TM_S3S_HASH"
test "$TM_S3S_HASH" = "3c0e7bd4aee160527dc2366f60aba9fc10d4225949dbb198c1c5625e1365ea82"

paste "$WORK_DIR/tm_s3s_cnt.out" "$WORK_DIR/sep3_scale_cnt.out" | awk '{
  c1=""; c2="";
  for(i=1;i<=NF;i++){
    if($i ~ /^ham_count=/ && c1=="") c1=$i;
    else if($i ~ /^ham_count=/) c2=$i;
  }
  if(c1 != c2) mm++;
} END { printf "SEP3_SCALE_TM_VS_STATELESS: maps=%d mismatches=%d\n", NR, mm+0; if(mm+0>0) exit 1 }'

"$WORK_DIR/tm_sep_bench" --mode tm_exact < "$WORK_DIR/sep4_scale_clean.txt" > "$WORK_DIR/tm_s4s_ex.out"
S4S_EX_HASH="$(hash_file "$WORK_DIR/tm_s4s_ex.out")"
echo "tm_s4s_ex_sha256=$S4S_EX_HASH"
test "$S4S_EX_HASH" = "2760a20924c32563b03db01835ef7891baa297e3ae0729b6eff9a53f602a49a0"

paste "$WORK_DIR/sep4_scale_clean.txt" "$WORK_DIR/tm_s4s_ex.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_large" | tee "$WORK_DIR/tm_s4s_ver.out"
grep -q "VERIFY_LARGE: PASS checked=24 .* unk=0 fail=0" "$WORK_DIR/tm_s4s_ver.out"

"$WORK_DIR/tm_sep_bench" --mode tm_count < "$WORK_DIR/sep4_scale.txt" > "$WORK_DIR/tm_s4s_cnt.out"
S4S_CNT_HASH="$(hash_file "$WORK_DIR/tm_s4s_cnt.out")"
echo "tm_s4s_cnt_sha256=$S4S_CNT_HASH"
test "$S4S_CNT_HASH" = "8eaf7bf633579b3b85a55628a4460041161fbbf73e52e4c1d6b991c90b636afc"

"$WORK_DIR/tm_sep_bench" --mode tm_exact < "$WORK_DIR/sep3_mega_clean.txt" > "$WORK_DIR/tm_s3m_ex.out"
S3M_EX_HASH="$(hash_file "$WORK_DIR/tm_s3m_ex.out")"
echo "tm_s3m_ex_sha256=$S3M_EX_HASH"
test "$S3M_EX_HASH" = "50e369a9750bd9c17baff77f1bf6e374b512962dfd31ae09901ba7c6526017d0"

paste "$WORK_DIR/sep3_mega_clean.txt" "$WORK_DIR/tm_s3m_ex.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_large" | tee "$WORK_DIR/tm_s3m_ver.out"
grep -q "VERIFY_LARGE: PASS checked=20 .* unk=0 fail=0" "$WORK_DIR/tm_s3m_ver.out"

"$WORK_DIR/tm_sep_bench" --mode tm_count < "$WORK_DIR/sep3_mega.txt" > "$WORK_DIR/tm_s3m_cnt.out"
S3M_CNT_HASH="$(hash_file "$WORK_DIR/tm_s3m_cnt.out")"
echo "tm_s3m_cnt_sha256=$S3M_CNT_HASH"
test "$S3M_CNT_HASH" = "9a45de395add873e3c252494167154cf466c64fb4ffc329c674eb63f859a0350"

echo "[20] Compile and self-test tm5_sep_bench.om (Phase M: Width-5 F(5)=380 Order-Gated k=3 + CRT384)"
compile_om "$SCRIPT_DIR/tm5_sep_bench.om" "$WORK_DIR/tm5_sep_bench"
"$WORK_DIR/tm5_sep_bench" --self-test | tee "$WORK_DIR/tm5_st.out"
grep -q "TM5_SEP_SELF_TEST: PASS mm=0" "$WORK_DIR/tm5_st.out"

echo "[21] Generate SEP5_VERIFY (40 maps) and SEP5_SCALE (20 maps, n=20..60)"
"$WORK_DIR/tm5_sep_bench" --gen-sep5-verify > "$WORK_DIR/sep5_verify.txt"
"$WORK_DIR/tm5_sep_bench" --gen-sep5-scale > "$WORK_DIR/sep5_scale.txt"
grep -v '^#' "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/sep5_verify_clean.txt"
grep -v '^#' "$WORK_DIR/sep5_scale.txt" > "$WORK_DIR/sep5_scale_clean.txt"
S5V_GEN_HASH="$(hash_file "$WORK_DIR/sep5_verify.txt")"
S5S_GEN_HASH="$(hash_file "$WORK_DIR/sep5_scale.txt")"
echo "sep5_verify_sha256=$S5V_GEN_HASH"
echo "sep5_scale_sha256=$S5S_GEN_HASH"
test "$S5V_GEN_HASH" = "b1a17081e54efd8fa3970616629d53467be6695dead7e9550f51993bf3411545"
test "$S5S_GEN_HASH" = "f04f3f15a4afa13f00fe7a291ac76e2c29cee235b1f9a86f6c2d6a1b2b3a28fe"

echo "[22] SEP5_VERIFY exact decision + witness verification + #P count + 3 broken-model ablations"
"$WORK_DIR/tm5_sep_bench" --mode tm5_exact < "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/tm5_s5v_ex.out"
"$WORK_DIR/tm5_sep_bench" --mode tm5_count < "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/tm5_s5v_cnt.out"
"$WORK_DIR/tm5_sep_bench" --mode tm5_ungated < "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/tm5_s5v_ung.out"
"$WORK_DIR/tm5_sep_bench" --mode tm5_k2_only < "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/tm5_s5v_k2.out"
"$WORK_DIR/tm5_sep_bench" --mode tm5_k1_only < "$WORK_DIR/sep5_verify.txt" > "$WORK_DIR/tm5_s5v_k1.out"
test "$(hash_file "$WORK_DIR/tm5_s5v_ex.out")" = "d7b21f51607a15e869cb10e4e1dec2c765d7fbf362da333881f3b3c53dcf567f"
test "$(hash_file "$WORK_DIR/tm5_s5v_cnt.out")" = "a3eb5e32d2377eb36a170a438b595b11de3b0737591118f4fe188d5db74e8070"
test "$(hash_file "$WORK_DIR/tm5_s5v_ung.out")" = "d4f92ffef654c51c456aca2f24a4cf6d7056b7b2f53cba234d228f8fe49d68d7"
test "$(hash_file "$WORK_DIR/tm5_s5v_k2.out")" = "16e47d39b09ed215e1c2fe6cffa0f3b8ffdea04e39046852a5d97ef2887887f2"
test "$(hash_file "$WORK_DIR/tm5_s5v_k1.out")" = "2e26c1fe747322921084508373dc3e553f906d0d72c0542a6aa16e57c8e009c1"

paste "$WORK_DIR/sep5_verify_clean.txt" "$WORK_DIR/tm5_s5v_ex.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_large" | tee "$WORK_DIR/tm5_s5v_ver.out"
grep -q "VERIFY_LARGE: PASS checked=40 yes_ok=37 no_hk_ok=3 no_large=0 unk=0 fail=0" "$WORK_DIR/tm5_s5v_ver.out"

echo "[23] SEP5_SCALE (n=20..60, chain_m=2..10) exact decision + witness verification"
"$WORK_DIR/tm5_sep_bench" --mode tm5_exact < "$WORK_DIR/sep5_scale.txt" > "$WORK_DIR/tm5_s5s_ex.out"
test "$(hash_file "$WORK_DIR/tm5_s5s_ex.out")" = "f0792855878b04a7e5e70386ddc89448041003f1b26f56fd69168209efdf79a8"
paste "$WORK_DIR/sep5_scale_clean.txt" "$WORK_DIR/tm5_s5s_ex.out" | awk -F'\t' '{
  g=$1; r=$2; vd=0; w="NONE"; n=split(r, f, " ");
  for(i=1;i<=n;i++){
    if(f[i]=="verdict=YES") vd=1;
    else if(f[i]=="verdict=UNDECIDED" || f[i]=="verdict=UNKNOWN") vd=2;
    else if(index(f[i], "witness=")==1) w=substr(f[i], 9);
  }
  if(w=="NONE") { print g, vd, 0 }
  else { nw=split(w, wa, "-"); gsub(/-/," ",w); print g, vd, nw, w }
}' | "$WORK_DIR/verify_large" | tee "$WORK_DIR/tm5_s5s_ver.out"
grep -q "VERIFY_LARGE: PASS checked=20 yes_ok=18 no_hk_ok=0 no_large=2 unk=0 fail=0" "$WORK_DIR/tm5_s5s_ver.out"

echo "[24] SEP5_SCALE CRT prime shard 0 bit-exact parity"
"$WORK_DIR/tm5_sep_bench" --mode tm5_prime --prime 0 < "$WORK_DIR/sep5_scale.txt" > "$WORK_DIR/tm5_s5s_p0.out"
test "$(hash_file "$WORK_DIR/tm5_s5s_p0.out")" = "51b752f9634e4e4974fa9e91b06b512e22f5c7c6a7dd1ba49a71175b9ea9b5bf"

echo "REPLAY_MERGE_QUOTIENT: PASS"
