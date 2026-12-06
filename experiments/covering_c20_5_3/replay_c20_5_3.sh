#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Single-command end-to-end pure-OM-2 verifier for C(20,5,3) covering design schedules.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
OS="$(uname -s)"
BIN="$DIR/check_c20_5_3_bin"

echo "=== [1] Compile independent pure-OM-2 checker check_c20_5_3.om ($OS) ==="
if [ "$OS" = "Darwin" ]; then
  OMC="${OMC:-$HOME/.local/bin/omc}"
  { printf 'target a64macos\n'; cat "$DIR/check_c20_5_3.om"; } | "$OMC" > "$BIN"
  chmod +x "$BIN"
  codesign -s - -f "$BIN" 2>/dev/null || true
else
  OMC="${OMC:-$HOME/canon/omega-mv/seed/out/omc}"
  "$OMC" < "$DIR/check_c20_5_3.om" > "$BIN"
  chmod +x "$BIN"
fi
echo "BUILT: $BIN"

echo "=== [2] Verify published LJCR 133-meeting schedule (expect missing=0 PASS) ==="
"$BIN" < "$DIR/published_ljcr_133.txt"

echo "=== [3] Negative control: published schedule minus 1 unique-trio meeting (expect FAIL, missing=5) ==="
set +e
"$BIN" < "$DIR/published_minus1_ctrl.txt"
NC_RC=$?
set -e
echo "NEG_CTRL_EXIT_CODE=$NC_RC"
if [ "$NC_RC" -ne 1 ]; then
  echo "ERROR: Expected negative control exit code 1, got $NC_RC"
  exit 1
fi

if [ -f "$DIR/best_omega_132.txt" ]; then
  echo "=== [4] Verify best Omega 132-meeting schedule ==="
  set +e
  "$BIN" < "$DIR/best_omega_132.txt"
  BEST_RC=$?
  set -e
  echo "BEST_OMEGA_132_EXIT_CODE=$BEST_RC"
else
  echo "=== [4] best_omega_132.txt not yet present ==="
fi
