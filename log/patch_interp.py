#!/usr/bin/env python3
"""Patch the PT_INTERP string of a 64-bit little-endian ELF in place.
The new interpreter path must fit in the existing PT_INTERP slot.
Usage: python3 patch_interp.py <elf> <new-interpreter>
"""
import struct
import sys


def main() -> int:
    if len(sys.argv) != 3:
        print("Usage: python3 patch_interp.py <elf> <new-interpreter>", file=sys.stderr)
        return 2
    elf_path, interp = sys.argv[1], sys.argv[2]
    data = bytearray(open(elf_path, "rb").read())
    if data[:4] != b"\x7fELF" or data[4] != 2 or data[5] != 1:
        print("not a 64-bit little-endian ELF", file=sys.stderr)
        return 2
    phoff = struct.unpack_from("<Q", data, 32)[0]
    phentsize = struct.unpack_from("<H", data, 54)[0]
    phnum = struct.unpack_from("<H", data, 56)[0]
    new = interp.encode() + b"\0"
    for i in range(phnum):
        off = phoff + i * phentsize
        if struct.unpack_from("<I", data, off)[0] != 3:  # PT_INTERP
            continue
        poff = struct.unpack_from("<Q", data, off + 8)[0]
        filesz = struct.unpack_from("<Q", data, off + 32)[0]
        if len(new) > filesz:
            print(f"new interpreter too long: {len(new)} > {filesz}; use a shorter path", file=sys.stderr)
            return 2
        old = bytes(data[poff:poff + filesz]).split(b"\0", 1)[0]
        data[poff:poff + filesz] = new + b"\0" * (filesz - len(new))
        open(elf_path, "wb").write(data)
        print(f"patched {elf_path}: {old.decode(errors='replace')} -> {interp}")
        return 0
    print("PT_INTERP not found", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
