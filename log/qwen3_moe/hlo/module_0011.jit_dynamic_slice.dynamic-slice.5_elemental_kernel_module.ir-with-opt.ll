; ModuleID = '__compute_module_dynamic-slice.5_elemental_kernel_module'
source_filename = "__compute_module_dynamic-slice.5_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @dynamic-slice.5_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
dynamic-slice.5.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !2
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  %arg3_gep = getelementptr i8, ptr %args, i64 48
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !2
  %1 = load i32, ptr %arg1, align 64, !invariant.load !1, !noalias !5
  %narrow = tail call i32 @llvm.smax.i32(i32 %1, i32 0)
  %2 = tail call i32 @llvm.umin.i32(i32 %narrow, i32 7)
  %dynamic-slice.5.start_idx0 = zext nneg i32 %2 to i64
  %3 = getelementptr inbounds nuw [8 x [2 x i32]], ptr %arg0, i64 0, i64 %dynamic-slice.5.start_idx0, i64 0
  %4 = load i32, ptr %3, align 8, !invariant.load !1, !noalias !5
  store i32 %4, ptr %arg3, align 64, !alias.scope !5
  %5 = getelementptr inbounds nuw [8 x [2 x i32]], ptr %arg0, i64 0, i64 %dynamic-slice.5.start_idx0, i64 1
  %6 = load i32, ptr %5, align 4, !invariant.load !1, !noalias !5
  %7 = getelementptr inbounds nuw i8, ptr %arg3, i64 4
  store i32 %6, ptr %7, align 4, !alias.scope !5
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{i64 4}
!4 = !{i64 8}
!5 = !{!6}
!6 = !{!"result slice: {index:1, offset:0, size:8}", !7}
!7 = !{!"XLA host kernel dynamic-slice.5_kernel AA domain"}
