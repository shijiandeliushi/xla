# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build System

OpenXLA uses **Bazel 7.7.0** (via Bazelisk for auto-versioning). Docker is recommended but optional thanks to hermetic CUDA rules.

### Docker setup (recommended)

```sh
docker run -itd --rm --name xla -w /xla -v $PWD:/xla \
  us-docker.pkg.dev/ml-oss-artifacts-published/ml-public-container/ml-build:latest bash
# For GPU support, add: --gpus all
```

All subsequent commands can be run inside the container with `docker exec xla <command>`.

### Configure backend

```sh
./configure.py --backend=CPU                     # CPU-only
./configure.py --backend=CUDA                    # GPU with auto-detect compute capabilities
./configure.py --backend=CUDA --cuda_compute_capabilities="9.0"  # GPU, manual compute cap
```

This generates `xla_configure.bazelrc` with compiler paths, Python path, and tag filters. The default tag filters exclude targets tagged `no_oss` and `gpu` (i.e., `--build_tag_filters=-no_oss,-gpu`).

### Build

```sh
bazel build //xla/...                           # Build all XLA
bazel build //xla/hlo/ir:hlo                    # Build specific target
bazel build -c opt //xla/...                    # Optimized build (default)
bazel build --config=dbg //xla/...              # Debug build
bazel build --config=warnings //xla/...         # Build with -Werror (as CI does)
bazel build --config=cuda //xla/...             # Build with CUDA backend
```

### Run tests

```sh
bazel test //xla/hlo/ir:hlo_opcode_test         # Single test target
bazel test //xla/hlo/ir:all                     # All tests in a package
bazel test --test_output=all //xla/hlo/ir:hlo_opcode_test  # Show test output
bazel test --test_filter=SpecificTest //xla/hlo/ir:hlo_opcode_test  # Run one test case
```

By default, `test_size_filters small,medium` is set in `xla_configure.bazelrc`, which skips large tests. To include large tests:

```sh
bazel test --test_size_filters=small,medium,large //xla/...:target
```

Python tests use `py_strict_test` (via `//xla:py_strict.bzl`). They're declared in BUILD files and run the same way:

```sh
bazel test //build_tools/lint:check_contents_test
```

### Generate compile_commands.json (for IDE support)

```sh
bazel run :xla_compile_commands
```

### Linting

Linting is enforced via CI. Run locally before submitting:

- **buildifier** for Bazel BUILD/.bzl files: `bazel run //:buildifier`
- **clang-format** for C++: config in `.clang-format` at the repo root
- **Line content checks** on diffs: `bazel run //build_tools/lint:check_contents -- <diff_file>`

Lint tooling lives in `build_tools/lint/`.

### Sanitizers

```sh
bazel test --config=asan //xla/...:target       # Address sanitizer
```

## Architecture

### Core IR: `xla/hlo/ir/`

The HLO (High-Level Operations) IR is the heart of the compiler. The key classes form a hierarchy:

- **`HloModule`** — top-level container holding computations, config, and metadata
- **`HloComputation`** — a function body; a DAG of `HloInstruction` nodes
- **`HloInstruction`** — a single operation in the computation graph. Opcodes are defined in `hlo_opcode.h` via the `HLO_OPCODE_LIST` macro (~100+ opcodes covering element-wise ops, collectives, control flow, fusions). To add a new opcode, add an entry to this macro.

### Shape and Layout: `xla/shape.h`, `xla/layout.h`

`Shape` describes the type and dimensions of every HLO value. `Layout` controls the physical memory order of array dimensions. These are fundamental utility types used throughout the compiler.

### Pass Infrastructure: `xla/hlo/pass/`

All compiler passes derive from `HloPassInterface` (in practice, `HloModulePass`). Passes are composed in `HloPassPipeline`. The `Run()` method returns whether the module was modified.

Key concepts:
- **`HloPassFix<Pass>`** — wraps a pass so it runs repeatedly until a fixed point (no further changes). Useful for passes that cascade.
- **`HloPassPipeline`** — runs a sequence of passes. Supports adding invariant checkers (`AddInvariantChecker`) that assert properties after each pass.
- **`RunOnChangedComputations`** — inherited method that only re-runs on computations modified by the previous pass, avoiding redundant work.

Passes are organized by purpose:
- **`xla/hlo/transforms/`** — HLO-level optimization and transform passes (algebraic simplification, fusion, scheduling, layout assignment, defuser, despecializer, etc.)
- **`xla/service/`** — ~445 files covering the broader compiler service: buffer assignment, memory planning, collective decomposition, backend-agnostic transforms. This is the largest directory in the compiler.

#### Adding a new pass

1. Create `<pass_name>.h` and `<pass_name>.cc` in the appropriate directory (typically `xla/hlo/transforms/` or `xla/service/`)
2. Subclass `HloModulePass` and implement `Run()` and `name()`
3. Add a `*_test.cc` file using the `xla_cc_test` macro
4. Register in the appropriate pipeline's `AddPass<>()` call
5. Add to BUILD with `xla_cc_test` for tests

### HLO Builder: `xla/hlo/builder/`

Frontend-facing API for programmatically constructing HLO computations:
- **`XlaBuilder`** — builder interface for creating HLO instructions
- **`XlaComputation`** — a built computation ready for compilation

### Backends: `xla/backends/`

Each backend has two parts — a **compiler** transforming HLO into executable code, and a **runtime** executing it:
- **`xla/backends/cpu/`** — CPU backend (uses LLVM via codegen)
- **`xla/backends/gpu/`** — GPU/CUDA backend (codegen + runtime + autotuning)
- **`xla/backends/interpreter/`** — reference interpreter for debugging

### Code Generation: `xla/codegen/`

Device code generation infrastructure. Contains emitters that translate HLO to LLVM IR or device-specific kernels. Shared between backends where appropriate.

### Runtime: `xla/pjrt/`

PJRT (Pretty Much Just Another Runtime) is the unified runtime interface. `PjRtClient` provides device-agnostic APIs for compiling and executing computations. This is what JAX, PyTorch/XLA, and TensorFlow use to talk to XLA. The PJRT plugin system enables third-party hardware backends.

### Stream Executor: `xla/stream_executor/`

Hardware abstraction layer for GPUs and other accelerators. Provides a unified interface for CUDA, ROCm, and other device APIs. Handles streams, kernels, memory allocation, and BLAS libraries.

### MLIR: `xla/mlir/`

MLIR-based HLO representation that mirrors the native HLO IR. Used by some frontends (JAX, StableHLO) to produce XLA computations via MLIR dialects (mhlo, lmhlo).

### TSL (TensorFlow Support Library): `xla/tsl/`

Platform abstraction and utilities shared with TensorFlow. Provides:
- **`tsl/platform/`** — OS-level abstractions (file system, env, threading, logging)
- **`tsl/framework/`** — allocator, resource management
- **`tsl/profiler/`** — performance profiling infrastructure
- Status macros (`TF_ASSIGN_OR_RETURN`, `TF_RETURN_IF_ERROR`) used throughout XLA

TSL has its own build macros (`tsl_cc_test` instead of `xla_cc_test` for tests under `xla/tsl/`).

### FFI (Foreign Function Interface): `xla/ffi/`

Allows HLO computations to call external functions (custom calls). Defines the API for registering and invoking user-defined operations from compiled XLA code.

### Client: `xla/client/`

High-level client library for compiling and executing XLA computations (`Client`, `LocalClient`, `CompileOnlyClient`).

### Common Utilities: `xla/`

Files at the top level provide ubiquitous utilities: `Shape`/`Layout` representation, `Literal` (concrete data values), `XlaBuilder`, status macros, and protocol buffer definitions (`xla_data.proto`, `xla.proto`).

## Key Conventions

- **C++ standard**: C++17. Google C++ Style Guide.
- **Tests**: Each module has a corresponding `*_test.cc` file using Google Test. Tests are declared with the `xla_cc_test` macro (or `tsl_cc_test` under `xla/tsl/`). Both macros are defined in `xla/xla.default.bzl` and `xla/tsl/tsl.default.bzl` respectively, adding shared dependencies and platform-appropriate execution properties.
- **Build visibility**: Controlled via `package_groups.bzl`; most internal targets are restricted to `:friends` groups.
- **Status handling**: Use `absl::Status` / `absl::StatusOr` throughout. The `TF_ASSIGN_OR_RETURN` and `TF_RETURN_IF_ERROR` macros (from `xla/tsl/platform/statusor.h` and `xla/status_macros.h`) propagate errors.
- **Tags**: Build/test tags like `no_oss` and `gpu` gate what runs on which platform. The default tag filters exclude both.
- **Protobufs**: Proto definitions in `xla/xla_data.proto` and `xla/xla.proto` define the serialized HLO format. Changes to protos require rebuilding generated code.
- **Pass contract**: A pass's `Run()` returns `true` if the module was modified, enabling pipelines to detect convergence.
