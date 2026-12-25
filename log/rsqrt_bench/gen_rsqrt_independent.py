#!/usr/bin/env python3
"""Generate an HLO module with multiple independent rsqrt operations.

Each rsqrt consumes its own parameter and the module returns a tuple so that
none of the rsqrt instructions are eliminated as dead code. There is no chain
between the rsqrt instructions.
"""

import argparse
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--num-rsqrts", type=int, default=8)
    parser.add_argument("--rows", type=int, default=64)
    parser.add_argument("--cols", type=int, default=4096)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path(__file__).resolve().parent,
    )
    args = parser.parse_args()

    if args.num_rsqrts < 1 or args.rows <= 0 or args.cols <= 0:
        raise SystemExit("num-rsqrts, rows and cols must be positive")

    args.output_dir.mkdir(parents=True, exist_ok=True)
    shape = f"f32[{args.rows},{args.cols}]{{1,0}}"
    name = f"rsqrt_independent{args.num_rsqrts}"
    hlo_path = args.output_dir / f"{name}.hlo"
    input_path = args.output_dir / f"{name}_inputs.pbtxt"
    result_shape = ", ".join([shape] * args.num_rsqrts)
    operands = ", ".join(f"r{i}" for i in range(args.num_rsqrts))

    hlo_lines = [
        f"HloModule {name}",
        "",
        "ENTRY main {",
    ]
    for i in range(args.num_rsqrts):
        hlo_lines.append(f"  x{i} = {shape} parameter({i})")
    for i in range(args.num_rsqrts):
        hlo_lines.append(f"  r{i} = {shape} rsqrt(x{i})")
    hlo_lines.append(f"  ROOT root = ({result_shape}) tuple({operands})")
    hlo_lines.append("}")
    hlo_path.write_text("\n".join(hlo_lines) + "\n")

    values_per_argument = args.rows * args.cols
    with input_path.open("w") as f:
        f.write("# proto-file: xla/tools/run_hlo_module.proto\n")
        f.write("# proto-message: RunHloModuleLiterals\n")
        f.write("iterations {\n")
        for _ in range(args.num_rsqrts):
            f.write("  arguments {\n")
            f.write("    shape {\n")
            f.write("      element_type: F32\n")
            f.write(f"      dimensions: {args.rows}\n")
            f.write(f"      dimensions: {args.cols}\n")
            f.write("      layout {\n")
            f.write("        minor_to_major: 1\n")
            f.write("        minor_to_major: 0\n")
            f.write("        tail_padding_alignment_in_elements: 1\n")
            f.write("      }\n")
            f.write("      is_dynamic_dimension: false\n")
            f.write("      is_dynamic_dimension: false\n")
            f.write("    }\n")
            for _ in range(values_per_argument):
                f.write("    f32s: 1.0\n")
            f.write("  }\n")
        f.write("}\n")

    print(f"HLO:   {hlo_path}")
    print(f"Input: {input_path}")
    print(
        f"rsqrt instructions: {args.num_rsqrts}, each {shape}, "
        f"elements per rsqrt: {values_per_argument}, "
        f"total rsqrt evaluations: "
        f"{args.num_rsqrts * values_per_argument}"
    )


if __name__ == "__main__":
    main()
