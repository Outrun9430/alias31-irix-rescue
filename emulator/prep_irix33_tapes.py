"""Fix IRIX 3.3 product descriptors and build gxemul .tap images.

Usage: python3 -I prep_irix33_tapes.py <tape_dir> <out.tap> [--order img1,img2,...]
  tape_dir holds one tape's files as extracted by distcp: sa, mr, <prod>, <prod>.idb,
  <prod>.<image>...

Descriptor fix (unix-haters wiki, "Installing IRIX 3.3"): distcp on IRIX 4.0/5.3 put a
13-byte header such as b"pd001V530P00\\0" in front of the product descriptor. IRIX 3.3
inst fails on it with "Can't read product descriptor". The header is stripped only when
that exact pattern is present. Source files are never modified.

Tape order: sa, mr, descriptor, .idb, then the images sorted by the order number stored
in each image's descriptor record (verified against inst's tape positioning). If sa or mr is missing, a 16 KB zero
placeholder keeps the file positions intact. --order overrides the image order.
"""
import os, re, struct, sys

HDR = re.compile(rb"^pd\d{3}V\d{3}P\d{2}\x00")
PLACEHOLDER = b"\0" * 16384

def records(data):
    for i in range(0, len(data), 512):
        b = bytearray(data[i:i + 512].ljust(512, b"\0"))
        b[0::2], b[1::2] = b[1::2], b[0::2]          # SGI QIC-150 byte order
        yield struct.pack("<I", 512) + b + struct.pack("<I", 512)

def image_order(desc, name):
    """Each image record in a 3.3 descriptor is: len, name, NUL, len, description, NUL,
    0x02, then a big-endian 16-bit order number. The tape holds the images in ascending
    order of that number (e.g. eoe1: sw=10, man=15). inst spaces to them by it."""
    i = desc.find(bytes([len(name)]) + name.encode() + b"\0")
    if i < 0:
        raise SystemExit(f"image {name} not found in descriptor")
    j = i + 1 + len(name) + 1
    j = j + 1 + desc[j] + 1                     # skip description
    if desc[j] != 2:
        raise SystemExit(f"unexpected image record layout for {name}")
    return struct.unpack(">H", desc[j + 1:j + 3])[0]

def main():
    src, out = sys.argv[1], sys.argv[2]
    order = None
    if "--order" in sys.argv:
        order = sys.argv[sys.argv.index("--order") + 1].split(",")
    names = os.listdir(src)
    prods = [n for n in names if "." not in n and n not in ("sa", "mr")]
    assert len(prods) == 1, f"expected one product descriptor, found {prods}"
    p = prods[0]
    desc = open(os.path.join(src, p), "rb").read()
    if HDR.match(desc):
        print(f"{p}: stripped 13-byte header {desc[:12].decode()}")
        desc = desc[13:]
    else:
        print(f"{p}: no 4.x/5.x header, descriptor left as is")
    imgs = [n.split(".", 1)[1] for n in names if n.startswith(p + ".") and n != p + ".idb"]
    if order is None:
        order = sorted(imgs, key=lambda s: image_order(desc, s))
        print("  image order (from descriptor):",
              ", ".join(f"{s}={image_order(desc, s)}" for s in order))
    files = []
    for n in ("sa", "mr"):
        path = os.path.join(src, n)
        if os.path.exists(path):
            files.append((n, open(path, "rb").read()))
        else:
            files.append((n + " (placeholder)", PLACEHOLDER))
    files.append((p + " (fixed)", desc))
    files.append((p + ".idb", open(os.path.join(src, p + ".idb"), "rb").read()))
    files += [(f"{p}.{s}", open(os.path.join(src, f"{p}.{s}"), "rb").read()) for s in order]
    with open(out, "wb") as f:
        for _, data in files:
            for r in records(data):
                f.write(r)
            f.write(struct.pack("<I", 0))             # tape mark
        f.write(struct.pack("<II", 0, 0xffffffff))    # end of medium
    print(f"  {os.path.basename(out)}: " + ", ".join(n for n, _ in files))

if __name__ == "__main__":
    main()
