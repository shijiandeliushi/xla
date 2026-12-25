#!/usr/bin/env bash
# Launch an aarch64 run_hlo_module built against glibc 2.35 (Ubuntu 22.04)
# on a host with an older glibc, using the bundled glibc235 loader and libs.
#
# IMPORTANT: Do NOT invoke ld-linux-aarch64.so.1 as the main program.
# On this glibc, direct loader invocation makes getauxval(AT_PAGESZ) return 0,
# which trips XLA's JIT memory manager CHECK(code_align <= page_size).
# This wrapper installs the bundled loader as the ELF interpreter (PT_INTERP)
# and then runs the binary normally.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ELF="$DIR/run_hlo_module"
LIBS="$DIR/glibc235"
NATIVE="$DIR/run_hlo_module_native"

if [ ! -x "$ELF" ]; then
    echo "run_hlo_module not found: $ELF" >&2
    exit 1
fi
if [ ! -x "$LIBS/ld-linux-aarch64.so.1" ]; then
    echo "bundled runtime not found: $LIBS" >&2
    exit 1
fi

# PT_INTERP is 27 bytes in this binary (26 chars + NUL), so the interpreter
# path must be at most 26 bytes. Pick a short path and point it at the loader.
LINK="$HOME/ld.so"
if [ "${#LINK}" -gt 26 ]; then LINK="$HOME/l"; fi
if [ "${#LINK}" -gt 26 ]; then LINK="/tmp/xla_ld.so"; fi
if [ "${#LINK}" -gt 26 ]; then
    echo "cannot create a short interpreter path under HOME=$HOME" >&2
    exit 1
fi
ln -sf "$LIBS/ld-linux-aarch64.so.1" "$LINK"

if [ ! -x "$NATIVE" ] || [ "$ELF" -nt "$NATIVE" ]; then
    cp "$ELF" "$NATIVE"
fi
# Bazel outputs are read-only; make sure the native copy can be patched.
chmod u+w "$NATIVE"

python3 - "$NATIVE" "$LINK" <<'PY'
import struct
import sys

elf, interp = sys.argv[1], sys.argv[2]
new = interp.encode() + b"\0"

with open(elf, "rb") as f:
    ident = f.read(16)
    if ident[:4] != b"\x7fELF" or ident[4] != 2 or ident[5] != 1:
        raise SystemExit("not a 64-bit little-endian ELF")

    f.seek(32)
    phoff = struct.unpack("<Q", f.read(8))[0]
    f.seek(54)
    phentsize = struct.unpack("<H", f.read(2))[0]
    phnum = struct.unpack("<H", f.read(2))[0]

    interp_off = None
    interp_size = None
    for i in range(phnum):
        f.seek(phoff + i * phentsize)
        header = f.read(phentsize)
        if struct.unpack_from("<I", header, 0)[0] == 3:  # PT_INTERP
            interp_off = struct.unpack_from("<Q", header, 8)[0]
            interp_size = struct.unpack_from("<Q", header, 32)[0]
            break
    if interp_off is None:
        raise SystemExit("PT_INTERP not found")

    f.seek(interp_off)
    old = f.read(interp_size).split(b"\0", 1)[0]
    if old == interp.encode():
        print(f"interpreter already set: {interp}")
        raise SystemExit(0)
    if len(new) > interp_size:
        raise SystemExit(
            f"new interpreter too long: {len(new)} > {interp_size}; "
            "choose a shorter path"
        )

    f.seek(0)
    data = bytearray(f.read())

data[interp_off:interp_off + interp_size] = new + b"\0" * (interp_size - len(new))
with open(elf, "wb") as f:
    f.write(data)
print(f"patched interpreter: {old.decode(errors='replace')} -> {interp}")
PY

exec env LD_LIBRARY_PATH="$LIBS${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" "$NATIVE" "$@"
