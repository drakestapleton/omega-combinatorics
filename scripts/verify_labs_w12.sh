#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-command pure-OM-2 verifier for Wave-12 LABS world records (N=368, 381, 382)
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

OMC="${OMC:-$(command -v omc || echo "$HOME/.local/bin/omc")}"
INSPECTOR="${OMEGA_INSPECTOR:-$(command -v omega-inspector || echo "$HOME/.local/bin/omega-inspector")}"
OS="$(uname -s)"
mkdir -p build

for f in \
  src/verify_labs_w12_n368_n381_n382.om \
  src/omsci_labs_3_world_records_n368_n381_n382.om \
  src/omsci_labs_3_world_records_n368_n381_n382_publish.om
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

compile_om src/verify_labs_w12_n368_n381_n382.om build/verify_labs_w12
./build/verify_labs_w12

compile_om src/omsci_labs_3_world_records_n368_n381_n382.om build/omsci_labs_w12
./build/omsci_labs_w12 </dev/null
printf 'CAPS\n' | ./build/omsci_labs_w12 | cmp - paper/labs_3_world_records_n368_n381_n382.omp
"$INSPECTOR" verify-capsule paper/labs_3_world_records_n368_n381_n382.omp --json
shasum -a 256 -c docs/evidence/SHA256SUMS_labs_w12.txt
echo "LABS_W12_VERIFY_ALL_PASS"
