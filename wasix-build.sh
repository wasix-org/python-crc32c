#! /bin/bash

set -exuo pipefail

rm -rf build dist *.egg-info

source .cross-venv/bin/activate

export WASIXCC_WASM_EXCEPTIONS=yes
export WASIXCC_PIC=yes
export CRC32C_PURE_PYTHON=yes
python -m build --wheel .