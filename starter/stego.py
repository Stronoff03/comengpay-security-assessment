"""LSB image steganography for Part C of the term project (training code, not hardened).
Needs:  pip install pillow numpy
  python3 stego.py embed cover.png "Meet at noon" stego.png
  python3 stego.py extract stego.png
  python3 stego.py plane stego.png plane.png      (picture of the least-significant bits)
Use a lossless PNG as the cover. Converting to JPEG destroys the hidden data."""
import sys
import numpy as np
from PIL import Image

def embed(cover_png, message, out_png):
    img = np.array(Image.open(cover_png).convert("RGB"))
    flat = img.reshape(-1).copy()
    data = len(message.encode()).to_bytes(4, "big") + message.encode()
    bits = np.unpackbits(np.frombuffer(data, dtype=np.uint8))
    if len(bits) > len(flat):
        sys.exit("message too long for this image")
    flat[:len(bits)] = (flat[:len(bits)] & 0xFE) | bits
    Image.fromarray(flat.reshape(img.shape)).save(out_png)      # PNG is lossless

def extract(stego_png):
    flat = np.array(Image.open(stego_png).convert("RGB")).reshape(-1)
    n = int.from_bytes(np.packbits(flat[:32] & 1).tobytes(), "big")
    return np.packbits(flat[32:32 + 8 * n] & 1).tobytes().decode()

def lsb_plane(png, out_png):
    arr = np.array(Image.open(png).convert("RGB"))
    Image.fromarray((arr & 1) * 255).save(out_png)               # 0 or 255

if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    cmd = sys.argv[1]
    if cmd == "embed":     embed(sys.argv[2], sys.argv[3], sys.argv[4])
    elif cmd == "extract": print(extract(sys.argv[2]))
    elif cmd == "plane":   lsb_plane(sys.argv[2], sys.argv[3])
