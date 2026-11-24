; ModuleID = '__compute_module_part_04'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_add_fusion.2(ptr readonly captures(none) %0) local_unnamed_addr #0 {
broadcast_add_fusion.2.loop_body.dim.0:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %1 = getelementptr inbounds nuw i8, ptr %arg0, i64 4
  %2 = load i32, ptr %1, align 4, !invariant.load !1, !noalias !5
  store i32 %2, ptr %arg1, align 64, !alias.scope !5
  %3 = add i32 %2, 1
  %4 = getelementptr inbounds nuw i8, ptr %arg1, i64 4
  store i32 %3, ptr %4, align 4, !alias.scope !5
  %5 = add i32 %2, 2
  %6 = getelementptr inbounds nuw i8, ptr %arg1, i64 8
  store i32 %5, ptr %6, align 8, !alias.scope !5
  %7 = add i32 %2, 3
  %8 = getelementptr inbounds nuw i8, ptr %arg1, i64 12
  store i32 %7, ptr %8, align 4, !alias.scope !5
  %9 = add i32 %2, 4
  %10 = getelementptr inbounds nuw i8, ptr %arg1, i64 16
  store i32 %9, ptr %10, align 16, !alias.scope !5
  %11 = add i32 %2, 5
  %12 = getelementptr inbounds nuw i8, ptr %arg1, i64 20
  store i32 %11, ptr %12, align 4, !alias.scope !5
  %13 = add i32 %2, 6
  %14 = getelementptr inbounds nuw i8, ptr %arg1, i64 24
  store i32 %13, ptr %14, align 8, !alias.scope !5
  %15 = add i32 %2, 7
  %16 = getelementptr inbounds nuw i8, ptr %arg1, i64 28
  store i32 %15, ptr %16, align 4, !alias.scope !5
  ret ptr null
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 4}
!1 = !{}
!2 = !{i64 8}
!3 = !{i64 64}
!4 = !{i64 32}
!5 = !{!6}
!6 = !{!"result slice: {index:7, offset:192, size:32}", !7}
!7 = !{!"XLA host kernel broadcast_add_fusion.2 AA domain"}
