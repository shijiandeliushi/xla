#!/usr/bin/env python3
"""Generate an HLO module and input literal for an rsqrt-only benchmark.

The generated module contains only a parameter and a chain of rsqrt
instructions. The input literal is all ones, so no special values (0, inf,
NaN, denormals, negatives) interfere with the timing comparison.
"""

import argparse
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--rows", type=int, default=64)
    parser.add_argument("--cols", type=int, default=16384)
    parser.add_argument("--chain", type=int, default=64)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path(__file__).resolve().parent,
    )
    args = parser.parse_args()

    if args.rows <= 0 or args.cols <= 0 or args.chain <= 0:
        raise SystemExit("rows, cols and chain must be positive")

    args.output_dir.mkdir(parents=True, exist_ok=True)
    shape = f"f32[{args.rows},{args.cols}]{{1,0}}"
    hlo_path = args.output_dir / "rsqrt_bench.hlo"
    input_path = args.output_dir / "rsqrt_bench_inputs.pbtxt"

    hlo_lines = [
        "HloModule rsqrt_bench",
        "",
        "ENTRY main {",
        f"  x = {shape} parameter(0)",
    ]
    for i in range(args.chain):
        operand = "x" if i == 0 else f"rsqrt.{i - 1}"
        prefix = "ROOT " if i == args.chain - 1 else ""
        hlo_lines.append(f"  {prefix}rsqrt.{i} = {shape} rsqrt({operand})")
    hlo_lines.append("}")
    hlo_path.write_text("\n".join(hlo_lines) + "\n")

    num_values = args.rows * args.cols
    with input_path.open("w") as f:
        f.write("# proto-file: xla/tools/run_hlo_module.proto\n")
        f.write("# proto-message: RunHloModuleLiterals\n")
        f.write("iterations {\n")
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
        for _ in range(num_values):
            f.write("    f32s: 1.0\n")
        f.write("  }\n")
        f.write("}\n")

    print(f"HLO:   {hlo_path}")
    print(f"Input: {input_path}")
    print(
        f"Shape: {shape}, chain: {args.chain}, "
        f"elements: {num_values}, rsqrt evaluations: {num_values * args.chain}"
    )


if __name__ == "__main__":
    main()
