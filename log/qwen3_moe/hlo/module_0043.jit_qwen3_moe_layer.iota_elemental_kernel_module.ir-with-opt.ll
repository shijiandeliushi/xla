; ModuleID = '__compute_module_iota_elemental_kernel_module'
source_filename = "__compute_module_iota_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @iota_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
iota.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  br label %vector.ph

vector.ph:                                        ; preds = %vector.ph, %iota.loop_body.dim.0.critedge
  %iota.invar_address.dim.1.04 = phi i64 [ 0, %iota.loop_body.dim.0.critedge ], [ %invar.inc1, %vector.ph ]
  %1 = getelementptr inbounds nuw [1 x [64 x [128 x i32]]], ptr %arg0, i64 0, i64 0, i64 %iota.invar_address.dim.1.04, i64 0
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 96
  store <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>, ptr %1, align 64, !alias.scope !4
  store <8 x i32> <i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>, ptr %2, align 32, !alias.scope !4
  store <8 x i32> <i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23>, ptr %3, align 64, !alias.scope !4
  store <8 x i32> <i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>, ptr %4, align 32, !alias.scope !4
  %5 = getelementptr inbounds nuw [1 x [64 x [128 x i32]]], ptr %arg0, i64 0, i64 0, i64 %iota.invar_address.dim.1.04, i64 32
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 64
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 96
  store <8 x i32> <i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39>, ptr %5, align 64, !alias.scope !4
  store <8 x i32> <i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47>, ptr %6, align 32, !alias.scope !4
  store <8 x i32> <i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55>, ptr %7, align 64, !alias.scope !4
  store <8 x i32> <i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63>, ptr %8, align 32, !alias.scope !4
  %9 = getelementptr inbounds nuw [1 x [64 x [128 x i32]]], ptr %arg0, i64 0, i64 0, i64 %iota.invar_address.dim.1.04, i64 64
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 64
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 96
  store <8 x i32> <i32 64, i32 65, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71>, ptr %9, align 64, !alias.scope !4
  store <8 x i32> <i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79>, ptr %10, align 32, !alias.scope !4
  store <8 x i32> <i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87>, ptr %11, align 64, !alias.scope !4
  store <8 x i32> <i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95>, ptr %12, align 32, !alias.scope !4
  %13 = getelementptr inbounds nuw [1 x [64 x [128 x i32]]], ptr %arg0, i64 0, i64 0, i64 %iota.invar_address.dim.1.04, i64 96
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 64
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 96
  store <8 x i32> <i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103>, ptr %13, align 64, !alias.scope !4
  store <8 x i32> <i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111>, ptr %14, align 32, !alias.scope !4
  store <8 x i32> <i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119>, ptr %15, align 64, !alias.scope !4
  store <8 x i32> <i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127>, ptr %16, align 32, !alias.scope !4
  %invar.inc1 = add nuw nsw i64 %iota.invar_address.dim.1.04, 1
  %exitcond5 = icmp eq i64 %invar.inc1, 64
  br i1 %exitcond5, label %return, label %vector.ph, !llvm.loop !7

return:                                           ; preds = %vector.ph
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 32768}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:70, offset:9664200704, size:32768}", !6}
!6 = !{!"XLA host kernel iota_kernel AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
