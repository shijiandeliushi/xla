Bundled aarch64 runtime for run_hlo_module built with Ubuntu 22.04 cross toolchain.
Contents: glibc 2.35 (libc/libm/loader), libstdc++ 6.0.30 (GCC 11), libgcc_s, libdl, libpthread.
Usage:
  tar xzf aarch64_runtime_glibc235.tar.gz
  ./run_hlo_module_wrapper.sh --platform=CPU --input_format=hlo --xla_dump_to="$HOME/xhh/dump" qwen3_moe_layer_small.before_optimizations.txt
