#!/usr/bin/env bash
set -euo pipefail

# Resolve the script directory so result.wlf is found regardless of the caller's cwd
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Path configuration
L="$HOME/prjs/cpu7b/rtl/c7blsu/rtl"
DOCS="$HOME/prjs/cpu7b/docs"
VCD="$SCRIPT_DIR/result.vcd"
OUT_HTML="$DOCS/c7blsu_stb__test110_stb_ld_fwd.html"

# Optional flag: pass --no-vcd to skip VCD regeneration and only rebuild the HTML
GEN_VCD=1
if [ "${1:-}" = "--no-vcd" ]; then
  GEN_VCD=0
fi

# 1. WLF -> VCD
if [ "$GEN_VCD" -eq 1 ]; then
  if [ ! -f result.wlf ]; then
    echo "Error: result.wlf not found; run the simulation first to generate waveforms" >&2
    exit 1
  fi
  echo "==> Generating VCD: $VCD"
  wlf2vcd result.wlf -o result.vcd
else
  echo "==> Skipping VCD generation (--no-vcd)"
  if [ ! -s result.vcd ]; then
    echo "Error: result.vcd is missing or empty; cannot skip generation" >&2
    exit 1
  fi
fi

if [ ! -s result.vcd ]; then
  echo "Error: result.vcd generation failed or produced an empty file" >&2
  exit 1
fi

# 2. Ensure the docs directory exists
mkdir -p "$DOCS"

# 3. Generate the HTML report into docs
echo "==> Generating HTML: $OUT_HTML"
python3 "$HOME/prjs/rtlflow/rtlflow.py" \
  "$L/lib/swrvr_clib.v" \
  "$L/c7blsu_stb.v" \
  --top c7blsu_stb \
  --vcd "$VCD" \
  -o "$OUT_HTML"

echo "==> Done"
echo "    Local file: $OUT_HTML"
echo "    Online URL: https://<your-username>.github.io/<repo-name>/c7blsu_stb__test110_stb_ld_fwd.html"
