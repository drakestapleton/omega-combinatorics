#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-command portable verifier for the LABS N=324 world record (E=6794 < 6830 Dimitrov 2022).
# Runs native pure-OM-2 verifier + OMSC01 capsule when omc is present, and always verifies
# exact autocorrelation energy + 1-bit flip sensitivity + SHA-256 on any POSIX laptop.
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

WIT="experiments/labs_n324/wr_N324_E6794.wit"
SHARD="experiments/labs_n324/shard_324.txt"
CAP="paper/labs_n324_world_record.omp"

# 1. Portable exact autocorrelation energy + 1-bit flip negative control (zero C, zero Python)
EXACT="$(awk '
  NR==1 {
    gsub(/[^+-]/, "")
    n = length($0)
    for (i = 1; i <= n; i++) a[i] = (substr($0, i, 1) == "+" ? 1 : -1)
    e = 0
    for (k = 1; k < n; k++) {
      c = 0
      for (i = 1; i <= n - k; i++) c += a[i] * a[i + k]
      e += c * c
    }
    a[1] = -a[1]
    ef = 0
    for (k = 1; k < n; k++) {
      c = 0
      for (i = 1; i <= n - k; i++) c += a[i] * a[i + k]
      ef += c * c
    }
    printf "%d %d %d\n", n, e, ef
  }' "$WIT")"
echo "LABS_N324_PORTABLE_EXACT: N E E_bit0_flip = $EXACT"
set -- $EXACT
test "$1" -eq 324
test "$2" -eq 6794
test "$2" -lt 6830
test "$3" -ne 6794

# 2. Pure seeded OM-2 verifier + OMSC01 672B capsule if omc is available
OMC="${OMC:-$(command -v omc 2>/dev/null || echo "$HOME/omega-mv/seed/out/omc")}"
INSPECTOR="${OMEGA_INSPECTOR:-$(command -v omega-inspector 2>/dev/null || echo "$HOME/.local/bin/omega-inspector")}"
OS="$(uname -s)"
ARCH="$(uname -m)"

if [ -x "$OMC" ] && [ "$OS" = "Linux" ] && [ "$ARCH" = "aarch64" ]; then
  mkdir -p build
  if [ -x "$INSPECTOR" ]; then
    "$INSPECTOR" scan src/ver_2001_labs.om --strict --json
    "$INSPECTOR" scan src/omsci_labs_n324_world_record.om --strict --json
  fi
  "$OMC" < src/ver_2001_labs.om > build/ver_2001_labs
  chmod +x build/ver_2001_labs
  OUT_VER="$(./build/ver_2001_labs "$SHARD" "$WIT")"
  echo "LABS_N324_PURE_OM2: $OUT_VER"
  test "$OUT_VER" = "SCORE_Q32=77256"

  "$OMC" < src/omsci_labs_n324_world_record.om > build/omsci_labs_n324
  chmod +x build/omsci_labs_n324
  ./build/omsci_labs_n324 </dev/null
  printf 'CAPS\n' | ./build/omsci_labs_n324 | cmp - "$CAP"
  if [ -x "$INSPECTOR" ]; then
    "$INSPECTOR" verify-capsule "$CAP" --json
  fi
fi

# 3. Axiom-free Lean 4.36.0 proof if a working lean toolchain is installed
if command -v lean >/dev/null 2>&1 && lean --version >/dev/null 2>&1; then
  LEAN_OUT="$(lean -DwarningAsError=true proofs/LabsRecordN324.lean 2>&1)"
  echo "$LEAN_OUT"
  echo "$LEAN_OUT" | grep -q "wr_N324_exact' does not depend on any axioms"
fi

# 4. SHA-256 sums check
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c docs/evidence/SHA256SUMS_labs_n324.txt
else
  shasum -a 256 -c docs/evidence/SHA256SUMS_labs_n324.txt
fi
echo "LABS_N324_VERIFY_ALL_PASS"
