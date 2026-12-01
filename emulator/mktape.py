# From gxemul doc/machine_sgi_ip6.html: SIMH .tap, 512-byte records, byte pairs swapped (SGI QIC-150)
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
