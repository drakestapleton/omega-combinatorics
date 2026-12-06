#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-command zero-dependency verifier for the Holographic Entropy Cone (HEC)
# upstream registry submission kit.
#
# Verifies every orbit in hippelainen/maps_spec_bin/*.omspec using the 100% pure
# seeded OM-2 verifier src/omsci_hec_kit_verify.om (zero C/GCC, zero Python,
# zero Wolfram, zero floats), checks built-in 2/2 negative controls per orbit,
# and verifies SHA256SUMS.txt if present.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${KIT_DIR}/../../.." && pwd)"
OM_SRC="${REPO_ROOT}/src/omsci_hec_kit_verify.om"
BIN="${REPO_ROOT}/build/omsci_hec_kit_verify"

REBUILD=0
if [[ "${1:-}" == "--rebuild" ]]; then
  REBUILD=1
fi

if [[ ! -x "${BIN}" || "${OM_SRC}" -nt "${BIN}" || "${REBUILD}" -eq 1 ]]; then
  if ! command -v omc >/dev/null 2>&1; then
    echo "ERROR: omc not found on PATH and ${BIN} is missing/stale." >&2
    exit 1
  fi
  mkdir -p "$(dirname "${BIN}")"
  OS_NAME="$(uname -s)"
  ARCH_NAME="$(uname -m)"
  if [[ "${OS_NAME}" == "Darwin" && "${ARCH_NAME}" == "arm64" ]]; then
    { printf 'target a64macos\n'; cat "${OM_SRC}"; } | omc > "${BIN}"
    chmod +x "${BIN}"
    codesign -s - -f "${BIN}" >/dev/null 2>&1
  elif [[ "${OS_NAME}" == "Linux" && "${ARCH_NAME}" == "aarch64" ]]; then
    omc < "${OM_SRC}" > "${BIN}"
    chmod +x "${BIN}"
  elif [[ "${OS_NAME}" == "Linux" && "${ARCH_NAME}" == "x86_64" ]]; then
    { printf 'target x86linux\n'; cat "${OM_SRC}"; } | omc > "${BIN}"
    chmod +x "${BIN}"
  else
    echo "ERROR: Unsupported host ${OS_NAME}/${ARCH_NAME}" >&2
    exit 1
  fi
fi

if command -v omega-inspector >/dev/null 2>&1; then
  SCAN_JSON="$(omega-inspector scan --strict --json "${OM_SRC}")"
  echo "STATIC_SCAN: ${SCAN_JSON}"
fi

SPEC_DIR="${KIT_DIR}/hippelainen/maps_spec_bin"
if [[ ! -d "${SPEC_DIR}" ]]; then
  echo "ERROR: Missing ${SPEC_DIR}" >&2
  exit 1
fi

TOTAL_ORBITS=0
TOTAL_EDGES=0
PASS_ORBITS=0

shopt -s nullglob
SPECS=("${SPEC_DIR}"/*.omspec)
if [[ ${#SPECS[@]} -eq 0 ]]; then
  echo "ERROR: No .omspec files found in ${SPEC_DIR}" >&2
  exit 1
fi

for sp in "${SPECS[@]}"; do
  base="$(basename "${sp}" .omspec)"
  out="$("${BIN}" < "${sp}")"
  rc=$?
  if [[ ${rc} -ne 0 ]]; then
    echo "FAIL ${base}: rc=${rc} ${out}" >&2
    exit 1
  fi
  edges="$(echo "${out}" | sed -n 's/.*edges=\([0-9][0-9]*\).*/\1/p')"
  TOTAL_ORBITS=$((TOTAL_ORBITS + 1))
  PASS_ORBITS=$((PASS_ORBITS + 1))
  TOTAL_EDGES=$((TOTAL_EDGES + edges))
  echo "  PASS ${base}: ${out}"
done

if [[ -f "${KIT_DIR}/SHA256SUMS.txt" ]]; then
  echo "Checking SHA256SUMS.txt..."
  if command -v shasum >/dev/null 2>&1; then
    (cd "${KIT_DIR}" && shasum -a 256 -c SHA256SUMS.txt >/dev/null)
  else
    (cd "${KIT_DIR}" && sha256sum -c SHA256SUMS.txt >/dev/null)
  fi
  echo "SHA256SUMS: PASS"
fi

echo "HEC_KIT_ALL: PASS orbits=${PASS_ORBITS}/${TOTAL_ORBITS} total_contraction_edges=${TOTAL_EDGES}"
