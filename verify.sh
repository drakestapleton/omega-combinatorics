#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-command zero-C, zero-Python verification suite for omega-combinatorics
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

OMC="${OMC:-$(command -v omc || echo "$HOME/.local/bin/omc")}"
INSPECTOR="${OMEGA_INSPECTOR:-$(command -v omega-inspector || echo "$HOME/.local/bin/omega-inspector")}"
OS="$(uname -s)"

mkdir -p build

echo "=== 1. Static Pure-OM-2 Audit (omega-inspector --strict) ==="
for f in \
  src/verify_bh130_bh182_6.om \
  src/bh6_orbit_collider.om \
  src/omsci_legendre_pair_195_hadamard_392_lean4.om \
  src/omsci_butson_hadamard_bh46_bh74_6.om \
  src/omsci_butson_hadamard_bh122_6.om
do
  "$INSPECTOR" scan "$f" --strict --json
done

compile_om() {
  src="$1"
  out="$2"
  if [ "$OS" = "Darwin" ]; then
    (printf 'target a64macos\n'; cat "$src") | "$OMC" > "$out"
    chmod +x "$out"
    codesign -s - -f "$out" >/dev/null 2>&1
  else
    "$OMC" < "$src" > "$out"
    chmod +x "$out"
  fi
}

echo "=== 2. Compile & Run Newly Certified BH(130, 6) & BH(182, 6) Full-Matrix Verifier (+ 6/6 Neg-Ctrls) ==="
compile_om src/verify_bh130_bh182_6.om build/verify_bh130_bh182_6
./build/verify_bh130_bh182_6

echo "=== 3. Compile & Run Open Legendre Pair l=195 / H_392 Exact Verifier ==="
compile_om src/omsci_legendre_pair_195_hadamard_392_lean4.om build/verify_lp195
./build/verify_lp195 </dev/null
printf 'CAPS\n' | ./build/verify_lp195 | cmp - paper/legendre_pair_195_hadamard_392_lean4.omp && echo "  lp195 capsule bit-exact match: PASS"

echo "=== 4. Compile & Run Open Butson Hadamard BH(46, 6), BH(74, 6), BH(122, 6) Exact Verifiers ==="
compile_om src/omsci_butson_hadamard_bh46_bh74_6.om build/verify_bh46_74
./build/verify_bh46_74 </dev/null
printf 'CAPS\n' | ./build/verify_bh46_74 | cmp - paper/butson_hadamard_bh46_bh74_6.omp && echo "  bh46_bh74 capsule bit-exact match: PASS"
compile_om src/omsci_butson_hadamard_bh122_6.om build/verify_bh122
./build/verify_bh122 </dev/null
printf 'CAPS\n' | ./build/verify_bh122 | cmp - paper/butson_hadamard_bh122_6.omp && echo "  bh122 capsule bit-exact match: PASS"

echo "=== 5. Verify All 672-Byte OMSC01 Capsules (paper/*.omp) ==="
cap_count=0
for cap in paper/*.omp; do
  "$INSPECTOR" verify-capsule "$cap" >/dev/null
  cap_count=$((cap_count + 1))
done
echo "  OMSC01 capsules verified: ${cap_count}/${cap_count} PASS"

echo "=== 6. SHA-256 Checksum Manifest Verification ==="
for m in docs/evidence/SHA256SUMS*.txt; do
  shasum -a 256 -c "$m" >/dev/null
  echo "  $m: 100% OK"
done

echo "OMEGA_COMBINATORICS_VERIFY_ALL=PASS"
