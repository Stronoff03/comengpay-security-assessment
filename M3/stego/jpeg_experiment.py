"""M3 stego experiment: does the hidden message survive JPEG re-encoding?

    .venv/bin/python -I M3/stego/jpeg_experiment.py M3/stego/cover_sensor01.png M3/stego/out/stego.png \
        "Abandon all hope, ye who enter here" [out_dir]

For each JPEG quality level the stego image is saved as JPEG, decoded again and checked:
  * how many of the message bits (length prefix + text) still have the right LSB
  * what stego.py's length field now says, and what extract() returns
  * whether the message text can still be found in channel b1,rgb,lsb,xy
It also records how many pixel values the original embedding changed (cover vs. stego).
Results go to out_dir/jpeg/ (default M3/stego/out/jpeg/): result.txt and one JPEG per quality level.
"""
import hashlib
import sys
from pathlib import Path

import numpy as np
from PIL import Image

QUALITIES = (100, 95, 90, 75, 50)


def flat_rgb(path):
    return np.array(Image.open(path).convert("RGB")).reshape(-1)


def lsb_bytes(flat, nbits):
    return np.packbits(flat[:nbits] & 1).tobytes()


def sha256(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
    cover, stego, message = sys.argv[1], sys.argv[2], sys.argv[3]
    out = Path(sys.argv[4] if len(sys.argv) > 4 else "M3/stego/out") / "jpeg"
    out.mkdir(parents=True, exist_ok=True)

    payload = len(message.encode()).to_bytes(4, "big") + message.encode()
    nbits = 8 * len(payload)
    want = np.unpackbits(np.frombuffer(payload, dtype=np.uint8))

    c, s = flat_rgb(cover), flat_rgb(stego)
    diff = np.abs(c.astype(int) - s.astype(int))
    lines = [
        f"cover  {sha256(cover)}  {cover}",
        f"stego  {sha256(stego)}  {stego}",
        f"message: {message!r} ({len(message)} chars, payload {len(payload)} bytes = {nbits} bits)",
        "",
        "Embedding (cover vs. stego PNG):",
        f"  changed values : {int((diff > 0).sum())} of {c.size} "
        f"(all inside the first {nbits}: {bool((diff[nbits:] == 0).all())})",
        f"  changed pixels : {int((diff.reshape(-1, 3) > 0).any(1).sum())} of {c.size // 3}",
        f"  largest change : {int(diff.max())}",
        "",
        "JPEG re-encoding of the stego image:",
        f"  {'quality':>7} | {'bits ok':>11} | {'length field':>12} | {'pixels changed':>14} | message found | extract() result",
    ]
    for q in QUALITIES:
        jpg = out / f"stego_q{q}.jpg"
        Image.open(stego).convert("RGB").save(jpg, "JPEG", quality=q)
        j = flat_rgb(jpg)
        ok = int((((j[:nbits] & 1) == want)).sum())
        length = int.from_bytes(lsb_bytes(j, 32), "big")
        changed_px = int((np.abs(j.astype(int) - s.astype(int)).reshape(-1, 3) > 0).any(1).sum())
        found = message.encode() in lsb_bytes(j, min(j.size, nbits + 8 * 64))
        # same logic as stego.py extract(), but guarded so a broken length cannot crash the run
        if 0 < length <= (j.size - 32) // 8:
            raw = np.packbits(j[32:32 + 8 * length] & 1).tobytes()
            try:
                result = repr(raw.decode())[:40]
            except UnicodeDecodeError:
                result = f"UnicodeDecodeError ({length} bytes of noise)"
        else:
            result = "length field out of range"
        lines.append(f"  {q:>7} | {ok:>4}/{nbits:<6} | {length:>12} | {changed_px:>14} | {str(found):>13} | {result}")
        lines.append(f"{'':>11}{sha256(jpg)}  {jpg}")

    text = "\n".join(lines)
    (out / "result.txt").write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
