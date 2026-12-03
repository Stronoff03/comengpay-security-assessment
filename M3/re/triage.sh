#!/usr/bin/env bash
# M3 reverse engineering, first look at the received binary (no execution, no analysis of the secret).
#
#   bash M3/re/triage.sh <path/to/hp_check> [expected_sha256]
#
# 1. hashes the received file and, if given, compares it with the hash the sender reported
# 2. copies it to M3/re/evidence/ (read-only) and works only on that copy
# 3. saves raw tool output to M3/re/out/:
#      file.txt       file type, architecture, linking, stripped or not
#      headers.txt    file / program headers and section list   (objdump -f -p -h)
#      symbols.txt    static and dynamic symbol tables           (nm, nm -D)
#      strings.txt    printable strings (min. 4 chars) with hex file offsets
#      hashes.sha256  hash of the original, the copy and every output file
#      triage_log.txt every command with a timestamp and its output
# Finding the secret in these outputs is the analyst's job (roadmap 2.3 / 2.4).
set -euo pipefail

SRC="${1:?usage: triage.sh <binary> [expected_sha256]}"
EXPECTED="${2:-}"
[ -f "$SRC" ] || { echo "Not found: $SRC"; exit 1; }
SRC="$(cd "$(dirname "$SRC")" && pwd)/$(basename "$SRC")"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"
EVD="M3/re/evidence"; OUT="M3/re/out"
NAME="$(basename "$SRC")"; COPY="$EVD/$NAME"
mkdir -p "$EVD" "$OUT"
LOG="$OUT/triage_log.txt"; : > "$LOG"
step() { printf '\n[%s] $ %s\n' "$(date '+%F %T %Z')" "$*" | tee -a "$LOG"; }
run()  { step "$*"; "$@" 2>&1 | tee -a "$LOG"; }

# 1. receipt
step "receipt: hash of the received file ($(basename "$SRC"))"
H_SRC="$(shasum -a 256 "$SRC" | cut -d' ' -f1)"
echo "$H_SRC  $NAME (as received)" | tee -a "$LOG"
if [ -n "$EXPECTED" ]; then
  if [ "$(echo "$EXPECTED" | tr 'A-F' 'a-f')" = "$H_SRC" ]; then echo "MATCH: hash equals the one reported by the sender" | tee -a "$LOG"
  else echo "MISMATCH: sender reported $EXPECTED" | tee -a "$LOG"; exit 1; fi
else
  echo "(no expected hash given; ask the sender for it and note it in notes.md)" | tee -a "$LOG"
fi

# 2. working copy
step "copy to $COPY (read-only)"
[ -f "$COPY" ] && chmod u+w "$COPY"
cp -p "$SRC" "$COPY"; chmod a-w,a-x "$COPY"
H_COPY="$(shasum -a 256 "$COPY" | cut -d' ' -f1)"
[ "$H_COPY" = "$H_SRC" ] && echo "copy verified: $H_COPY" | tee -a "$LOG" || { echo "COPY HASH DIFFERS"; exit 1; }
run ls -l "$COPY"

# 3. raw outputs
step "file $COPY > $OUT/file.txt"
file "$COPY" | tee "$OUT/file.txt" | tee -a "$LOG"

step "objdump -f -p -h $COPY > $OUT/headers.txt"
objdump -f -p -h "$COPY" > "$OUT/headers.txt" 2>&1 || true
if grep -q "Mach-O" "$OUT/file.txt"; then   # macOS binary: add otool's view of the load commands
  { echo; echo "== otool -hv -l"; otool -hv -l "$COPY" 2>&1 || true; } >> "$OUT/headers.txt"
fi
grep -E "file format|architecture|start address" "$OUT/headers.txt" | tee -a "$LOG" || true

step "nm / nm -D $COPY > $OUT/symbols.txt"
{ echo "== static symbols (nm -n)"; nm -n "$COPY" 2>&1 || true
  echo; echo "== dynamic symbols (nm -D)"; nm -D "$COPY" 2>&1 || true; } > "$OUT/symbols.txt"
echo "$(grep -c -E '^[0-9a-f ]+ [A-Za-z] ' "$OUT/symbols.txt" || true) symbol lines" | tee -a "$LOG"

step "strings -a -t x -n 4 $COPY > $OUT/strings.txt"
strings -a -t x -n 4 "$COPY" > "$OUT/strings.txt"
echo "$(wc -l < "$OUT/strings.txt" | tr -d ' ') strings" | tee -a "$LOG"

step "hashes"
{ echo "$H_SRC  $SRC (original, as received)"
  shasum -a 256 "$COPY" "$OUT"/file.txt "$OUT"/headers.txt "$OUT"/symbols.txt "$OUT"/strings.txt; } \
  | tee "$OUT/hashes.sha256" | tee -a "$LOG"

echo
echo "Done. Working copy: $COPY   Raw outputs: $OUT/"
echo "Next (roadmap 2.3): read $OUT/strings.txt yourself and find the candidate key."
