; ModuleID = '__compute_module_part_00'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @reduce_multiply_fusion(ptr readonly captures(none) %0) local_unnamed_addr #0 {
reduce.2.inner.loop_header.reduction_dim.1.preheader:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %1 = load float, ptr %arg0, align 64, !invariant.load !1, !noalias !4
  %add.11.i = fadd reassoc float %1, 0.000000e+00
  %2 = getelementptr inbounds nuw i8, ptr %arg0, i64 4
  %3 = load float, ptr %2, align 4, !invariant.load !1, !noalias !4
  %add.11.i.1 = fadd reassoc float %add.11.i, %3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !7, !align !3
  %multiply.1 = fmul float %add.11.i.1, 0x3EE0000000000000
  store float %multiply.1, ptr %arg1, align 64, !alias.scope !4
  ret ptr null
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 8}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:1, offset:0, size:4}", !6}
!6 = !{!"XLA host kernel reduce_multiply_fusion AA domain"}
!7 = !{i64 4}
