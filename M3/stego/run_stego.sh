#!/usr/bin/env bash
# M3 stego workflow: hide a message with starter/stego.py, verify it, detect it with zsteg.
#
#   bash M3/stego/run_stego.sh <cover.png> "<message>" [out_dir]
#   e.g. bash M3/stego/run_stego.sh M3/stego/cover_sensor01.png "Abandon all hope, ye who enter here"
#
# Writes into out_dir (default: M3/stego/out/):
#   stego.png                 cover + hidden message
#   plane_cover.png           LSB plane of the cover   (stego.py plane)
#   plane_stego.png           LSB plane of the stego image
#   plane_zoom.png            top-left corner of both planes, enlarged, side by side
#   zsteg_stego.txt           zsteg default scan of the stego image (progress noise removed)
#   zsteg_cover.txt           same scan of the cover (control)
#   zsteg_b1rgb_head.txt      first 64 raw bytes of channel b1,rgb,lsb,xy (hex dump)
#   hashes.sha256             SHA-256 of every input and output file
#   run_log.txt               every command with a timestamp and its output
set -euo pipefail

COVER="${1:?usage: run_stego.sh <cover.png> \"<message>\" [out_dir]}"
MSG="${2:?message missing}"
OUT="${3:-M3/stego/out}"
[ -f "$COVER" ] || { echo "Cover not found: $COVER"; exit 1; }
# work from the repo root so the log shows short, repo-relative paths
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
abs() { (cd "$(dirname "$1")" && echo "$(pwd)/$(basename "$1")"); }
rel() { local a; a="$(abs "$1")"; echo "${a#"$ROOT"/}"; }
COVER="$(rel "$COVER")"; mkdir -p "$OUT"; OUT="$(rel "$OUT/.")"; OUT="${OUT%/.}"
cd "$ROOT"
PY=".venv/bin/python"; ZSTEG=".venv/bin/zsteg"; STEGO_PY="starter/stego.py"
[ -x "$PY" ] && [ -x "$ZSTEG" ] || { echo "Run M3/tools/setup_mac.sh first."; exit 1; }
case "$MSG" in *[![:print:]]*) echo "Use plain ASCII characters only."; exit 1;; esac

LOG="$OUT/run_log.txt"; : > "$LOG"
step() { printf '\n[%s] $ %s\n' "$(date '+%F %T %Z')" "$*" | tee -a "$LOG"; }
run()  { step "$*"; "$@" 2>&1 | tee -a "$LOG"; }

step "environment"
{ uname -sm; "$PY" --version
  "$PY" -I -c 'import PIL, numpy; print("Pillow", PIL.__version__, "| numpy", numpy.__version__)'
  z="$(readlink "$ZSTEG")"; z="$(ls -d "${z%/bin/zsteg}"/gems/zsteg-* 2>/dev/null | tail -1)"
  echo "zsteg ${z##*/zsteg-}"; } 2>&1 | tee -a "$LOG"

run shasum -a 256 "$COVER" "$STEGO_PY"
run file "$COVER"

# 1. hide
run "$PY" -I "$STEGO_PY" embed "$COVER" "$MSG" "$OUT/stego.png"
run file "$OUT/stego.png"

# 2. extract and compare
step "$PY -I $STEGO_PY extract $OUT/stego.png"
GOT="$("$PY" -I "$STEGO_PY" extract "$OUT/stego.png")"
echo "$GOT" | tee -a "$LOG"
if [ "$GOT" = "$MSG" ]; then echo "RESULT: extracted message matches" | tee -a "$LOG"
else echo "RESULT: MISMATCH" | tee -a "$LOG"; exit 1; fi

# 3. LSB planes
run "$PY" -I "$STEGO_PY" plane "$COVER" "$OUT/plane_cover.png"
run "$PY" -I "$STEGO_PY" plane "$OUT/stego.png" "$OUT/plane_stego.png"

# 4. zoomed view of the top-left corner (where stego.py starts writing)
NBITS=$(( 32 + 8 * ${#MSG} ))
step "zoom: top-left corner of both LSB planes ($NBITS message bits = $(( (NBITS + 2) / 3 )) pixels)"
"$PY" -I - "$OUT/plane_cover.png" "$OUT/plane_stego.png" "$OUT/plane_zoom.png" "$NBITS" <<'PYEOF' 2>&1 | tee -a "$LOG"
import sys
from PIL import Image, ImageDraw
cover, stego, out, nbits = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
pixels = (nbits + 2) // 3                    # 3 bits (R, G, B) per pixel
w = min(Image.open(cover).width, max(40, pixels + 40))
h, scale, gap, label = 12, 8, 16, 18
crops = [Image.open(p).convert("RGB").crop((0, 0, w, h)).resize((w * scale, h * scale), Image.NEAREST)
         for p in (cover, stego)]
canvas = Image.new("RGB", (w * scale, 2 * (h * scale + label) + gap), "white")
d = ImageDraw.Draw(canvas)
for i, (img, name) in enumerate(zip(crops, ("cover", "stego"))):
    y = i * (h * scale + label + gap)
    d.text((4, y + 2), f"{name}: LSB plane, top-left {w}x{h} px, x{scale}", fill="black")
    canvas.paste(img, (0, y + label))
    if name == "stego":                      # mark where the message ends
        x = (pixels % w) * scale if pixels < w else w * scale - 1
        d.line([(x, y + label), (x, y + label + h * scale)], fill="red", width=2)
canvas.save(out)
print(f"saved {out}: first {pixels} pixels of row 0 carry the length prefix + message")
PYEOF

# 5. detection with a second tool
step "$ZSTEG $OUT/stego.png > zsteg_stego.txt"
zclean() { tr '\r' '\n' | grep -v -E '^[a-z0-9,]+ +\.\. *$' | grep -v '^ *$' || true; }
"$ZSTEG" "$OUT/stego.png" 2>&1 | zclean > "$OUT/zsteg_stego.txt"
grep "b1,rgb,lsb,xy" "$OUT/zsteg_stego.txt" | tee -a "$LOG" || echo "(b1,rgb,lsb,xy line not found)" | tee -a "$LOG"
step "$ZSTEG $COVER > zsteg_cover.txt   (control)"
"$ZSTEG" "$COVER" 2>&1 | zclean > "$OUT/zsteg_cover.txt"
grep "b1,rgb,lsb,xy" "$OUT/zsteg_cover.txt" | tee -a "$LOG" || echo "(b1,rgb,lsb,xy line not found)" | tee -a "$LOG"
step "$ZSTEG -E b1,rgb,lsb,xy $OUT/stego.png | head -c 64 | xxd"
"$ZSTEG" -E b1,rgb,lsb,xy "$OUT/stego.png" 2>/dev/null | head -c 64 | xxd | tee "$OUT/zsteg_b1rgb_head.txt" | tee -a "$LOG"

# 6. hashes
step "hashes"
shasum -a 256 "$COVER" "$OUT"/stego.png "$OUT"/plane_cover.png "$OUT"/plane_stego.png "$OUT"/plane_zoom.png \
    "$OUT"/zsteg_stego.txt "$OUT"/zsteg_cover.txt "$OUT"/zsteg_b1rgb_head.txt | tee "$OUT/hashes.sha256" | tee -a "$LOG"

echo; echo "Done. Outputs in: $OUT"
