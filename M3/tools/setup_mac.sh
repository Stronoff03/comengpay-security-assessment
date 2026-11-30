#!/usr/bin/env bash
# M3 araç kurulumu (macOS, Homebrew gerektirmez).
#   bash M3/tools/setup_mac.sh                 -> Python ortamı + zsteg + kontrol
#   bash M3/tools/setup_mac.sh --ghidra DIR    -> ayrıca Ghidra klasörünün macOS karantina işaretini kaldırır
# Kurulanlar:
#   .venv/            proje kökünde Python sanal ortamı (Pillow, numpy)  -> git dışı
#   zsteg             Ruby gem, sadece bu kullanıcıya (~/.gem); .venv/bin/zsteg kısayolu
# Kullanım sonrası:   source .venv/bin/activate   (python3 ve zsteg bu ortamdan gelir)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VENV="$ROOT/.venv"
ok()   { printf '  [OK]  %s\n' "$*"; }
miss() { printf '  [--]  %s\n' "$*"; }

GHIDRA_DIR=""
if [ "${1:-}" = "--ghidra" ]; then GHIDRA_DIR="${2:?Ghidra klasörünü ver}"; fi

echo "== 1. Python sanal ortamı ($VENV)"
[ -d "$VENV" ] || python3 -m venv "$VENV"
"$VENV/bin/python" -m pip install -q --upgrade pip
"$VENV/bin/python" -m pip install -q pillow numpy
"$VENV/bin/python" -c "import PIL, numpy; print('  Pillow', PIL.__version__, '| numpy', numpy.__version__)"

echo "== 2. zsteg (Ruby gem, kullanıcıya özel)"
if ! gem list -i zsteg >/dev/null 2>&1; then
  gem install --user-install --no-document zsteg
fi
GEMBIN="$(ruby -e 'print Gem.user_dir')/bin"
ln -sf "$GEMBIN/zsteg" "$VENV/bin/zsteg"
"$VENV/bin/zsteg" --help >/dev/null 2>&1 && ok "zsteg -> $GEMBIN/zsteg (.venv/bin/zsteg kısayolu)"

echo "== 3. .venv'i git dışında tut (.git/info/exclude)"
EXC="$ROOT/.git/info/exclude"
grep -qx '.venv/' "$EXC" 2>/dev/null || echo '.venv/' >> "$EXC"
ok ".venv/ git tarafından görülmüyor"

if [ -n "$GHIDRA_DIR" ]; then
  echo "== 4. Ghidra karantina işareti kaldırılıyor ($GHIDRA_DIR)"
  xattr -dr com.apple.quarantine "$GHIDRA_DIR" && ok "karantina kaldırıldı"
fi

echo "== Duman testi: stego.py gizle -> çıkar (geçici klasörde)"
TMP="$(mktemp -d)"
"$VENV/bin/python" "$ROOT/starter/stego.py" embed "$ROOT/starter/cover.png" "kurulum testi" "$TMP/t.png"
OUT="$("$VENV/bin/python" "$ROOT/starter/stego.py" extract "$TMP/t.png")"
[ "$OUT" = "kurulum testi" ] && ok "stego.py çalışıyor" || miss "stego.py beklenen çıktıyı vermedi: $OUT"
"$VENV/bin/zsteg" "$TMP/t.png" 2>/dev/null | grep -q "kurulum testi" && ok "zsteg test mesajını buldu" || miss "zsteg test mesajını bulamadı"
rm -rf "$TMP"

echo "== Araç kontrolü"
for t in strings file shasum whois dig curl jq git; do
  command -v "$t" >/dev/null && ok "$t" || miss "$t"
done
if /usr/libexec/java_home -v 25+ >/dev/null 2>&1; then
  ok "JDK: $(/usr/libexec/java_home -v 25+)"
else
  miss "JDK 25 yok (Ghidra 12.x için gerekli, elle kurulacak)"
fi
ls -d "$HOME"/Tools/ghidra* /Applications/ghidra* "$HOME"/ghidra* "$HOME"/Applications/ghidra* 2>/dev/null | head -1 | grep -q . \
  && ok "Ghidra klasörü bulundu" || miss "Ghidra bulunamadı (elle kurulacak)"
echo
echo "Bitti. Yeni terminalde:  source .venv/bin/activate"
