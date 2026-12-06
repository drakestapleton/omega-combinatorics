#!/bin/bash
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# experiments/covering_ljcr_collider/replay_collider.sh
# Deterministic dual-platform pure-OM-2 verifier for all 7 verified schedules + 1 negative control.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

if [ "$(uname -s)" = "Darwin" ]; then
  { printf 'target a64macos\n'; cat "$DIR/check_cov_t3.om"; } | "${OMC:-$HOME/.local/bin/omc}" > "$WORK/check_cov_t3"
  chmod +x "$WORK/check_cov_t3"
  codesign -s - -f "$WORK/check_cov_t3" >/dev/null 2>&1 || true
else
  "${OMC:-$HOME/canon/omega-mv/seed/out/omc}" < "$DIR/check_cov_t3.om" > "$WORK/check_cov_t3"
  chmod +x "$WORK/check_cov_t3"
fi

echo "=== [1] Verified Full Covering: C(20,7,3) <= 45 (0 missing / 1140) ==="
"$WORK/check_cov_t3" --v 20 --k 7 < "$DIR/sched_c20_7_3_45_full.txt" | tee "$WORK/r1.out"
grep -q "meetings=45 valid=45 invalid=0 dup_blocks=0 total_trios=1140 covered=1140 missing=0 unique=815 PASS" "$WORK/r1.out"

echo "=== [2] Negative Control: C(20,7,3) 45 minus block 0 (22 missing, rc=1) ==="
set +e
"$WORK/check_cov_t3" --v 20 --k 7 < "$DIR/sched_c20_7_3_45_minus1_ctrl.txt" > "$WORK/r2.out"
RC=$?
set -e
cat "$WORK/r2.out"
test "$RC" -eq 1
grep -q "meetings=44 valid=44 invalid=0 dup_blocks=0 total_trios=1140 covered=1118 missing=22 unique=800 FAIL" "$WORK/r2.out"

check_partial() {
  local v="$1" k="$2" f="$3" expect="$4"
  set +e
  "$WORK/check_cov_t3" --v "$v" --k "$k" < "$DIR/$f" > "$WORK/rp.out"
  local rc=$?
  set -e
  cat "$WORK/rp.out"
  test "$rc" -eq 1
  grep -q "$expect" "$WORK/rp.out"
}

echo "=== [3] Partial Covering Wall (6 open 21-to-30-year-old LJCR targets) ==="
check_partial 22 7 sched_c22_7_3_58_m1.txt "meetings=58 valid=58 invalid=0 dup_blocks=0 total_trios=1540 covered=1539 missing=1 unique=1239 FAIL"
check_partial 20 7 sched_c20_7_3_44_m1.txt "meetings=44 valid=44 invalid=0 dup_blocks=0 total_trios=1140 covered=1139 missing=1 unique=846 FAIL"
check_partial 18 7 sched_c18_7_3_32_m2.txt "meetings=32 valid=32 invalid=0 dup_blocks=0 total_trios=816 covered=814 missing=2 unique=590 FAIL"
check_partial 16 6 sched_c16_6_3_37_m2.txt "meetings=37 valid=37 invalid=0 dup_blocks=0 total_trios=560 covered=558 missing=2 unique=408 FAIL"
check_partial 16 5 sched_c16_5_3_64_m3.txt "meetings=64 valid=64 invalid=0 dup_blocks=0 total_trios=560 covered=557 missing=3 unique=499 FAIL"
check_partial 14 5 sched_c14_5_3_42_m3.txt "meetings=42 valid=42 invalid=0 dup_blocks=0 total_trios=364 covered=361 missing=3 unique=328 FAIL"

echo "REPLAY_COVERING_LJCR_COLLIDER: PASS"
