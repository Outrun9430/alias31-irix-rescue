# Makes a SIMH .tap image of an SGI QIC-150 tape (512-byte blocks, byte-swapped pairs).
# usage: python mktape.py out.tap file1 file2 ...   (one tape file each)
import struct, sys
out = open(sys.argv[1], "wb")
for name in sys.argv[2:]:
    f = open(name, "rb")
    while True:
        b = bytearray(f.read(512))
        if not b:
            break
        b = b.ljust(512, b"\0")
        b[0::2], b[1::2] = b[1::2], b[0::2]
        out.write(struct.pack("<I", 512) + b + struct.pack("<I", 512))
    out.write(struct.pack("<I", 0))
out.write(struct.pack("<II", 0, 0xffffffff))
