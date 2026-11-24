; ModuleID = '__compute_module_multiply.238.clone_elemental_kernel_module'
source_filename = "__compute_module_multiply.238.clone_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@multiply.238.clone_parallel_bounds = private unnamed_addr constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 32]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 32, i64 48]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 48, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply.238.clone_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @multiply.238.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @multiply.238.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 16
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 8
  %.not79 = icmp ult i64 %lo_dim_1, %up_dim_1
  br i1 %.not79, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %middle.block
  %multiply.238.clone.invar_address.dim.1.010.us = phi i64 [ %invar.inc5.us, %middle.block ], [ %lo_dim_1, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.3, %vector.body ]
  %2 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 96
  %wide.load = load <8 x float>, ptr %2, align 64, !invariant.load !1, !noalias !4
  %wide.load13 = load <8 x float>, ptr %3, align 32, !invariant.load !1, !noalias !4
  %wide.load14 = load <8 x float>, ptr %4, align 64, !invariant.load !1, !noalias !4
  %wide.load15 = load <8 x float>, ptr %5, align 32, !invariant.load !1, !noalias !4
  %6 = fmul <8 x float> %wide.load, %wide.load
  %7 = fmul <8 x float> %wide.load13, %wide.load13
  %8 = fmul <8 x float> %wide.load14, %wide.load14
  %9 = fmul <8 x float> %wide.load15, %wide.load15
  %10 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg2, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 96
  store <8 x float> %6, ptr %10, align 64, !alias.scope !4
  store <8 x float> %7, ptr %11, align 32, !alias.scope !4
  store <8 x float> %8, ptr %12, align 64, !alias.scope !4
  store <8 x float> %9, ptr %13, align 32, !alias.scope !4
  %index.next = or disjoint i64 %index, 32
  %14 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 96
  %wide.load.1 = load <8 x float>, ptr %14, align 64, !invariant.load !1, !noalias !4
  %wide.load13.1 = load <8 x float>, ptr %15, align 32, !invariant.load !1, !noalias !4
  %wide.load14.1 = load <8 x float>, ptr %16, align 64, !invariant.load !1, !noalias !4
  %wide.load15.1 = load <8 x float>, ptr %17, align 32, !invariant.load !1, !noalias !4
  %18 = fmul <8 x float> %wide.load.1, %wide.load.1
  %19 = fmul <8 x float> %wide.load13.1, %wide.load13.1
  %20 = fmul <8 x float> %wide.load14.1, %wide.load14.1
  %21 = fmul <8 x float> %wide.load15.1, %wide.load15.1
  %22 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg2, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 96
  store <8 x float> %18, ptr %22, align 64, !alias.scope !4
  store <8 x float> %19, ptr %23, align 32, !alias.scope !4
  store <8 x float> %20, ptr %24, align 64, !alias.scope !4
  store <8 x float> %21, ptr %25, align 32, !alias.scope !4
  %index.next.1 = or disjoint i64 %index, 64
  %26 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next.1
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  %wide.load.2 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !4
  %wide.load13.2 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !4
  %wide.load14.2 = load <8 x float>, ptr %28, align 64, !invariant.load !1, !noalias !4
  %wide.load15.2 = load <8 x float>, ptr %29, align 32, !invariant.load !1, !noalias !4
  %30 = fmul <8 x float> %wide.load.2, %wide.load.2
  %31 = fmul <8 x float> %wide.load13.2, %wide.load13.2
  %32 = fmul <8 x float> %wide.load14.2, %wide.load14.2
  %33 = fmul <8 x float> %wide.load15.2, %wide.load15.2
  %34 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg2, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next.1
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 64
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 96
  store <8 x float> %30, ptr %34, align 64, !alias.scope !4
  store <8 x float> %31, ptr %35, align 32, !alias.scope !4
  store <8 x float> %32, ptr %36, align 64, !alias.scope !4
  store <8 x float> %33, ptr %37, align 32, !alias.scope !4
  %index.next.2 = or disjoint i64 %index, 96
  %38 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next.2
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 96
  %wide.load.3 = load <8 x float>, ptr %38, align 64, !invariant.load !1, !noalias !4
  %wide.load13.3 = load <8 x float>, ptr %39, align 32, !invariant.load !1, !noalias !4
  %wide.load14.3 = load <8 x float>, ptr %40, align 64, !invariant.load !1, !noalias !4
  %wide.load15.3 = load <8 x float>, ptr %41, align 32, !invariant.load !1, !noalias !4
  %42 = fmul <8 x float> %wide.load.3, %wide.load.3
  %43 = fmul <8 x float> %wide.load13.3, %wide.load13.3
  %44 = fmul <8 x float> %wide.load14.3, %wide.load14.3
  %45 = fmul <8 x float> %wide.load15.3, %wide.load15.3
  %46 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg2, i64 0, i64 0, i64 %multiply.238.clone.invar_address.dim.1.010.us, i64 %index.next.2
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 64
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 96
  store <8 x float> %42, ptr %46, align 64, !alias.scope !4
  store <8 x float> %43, ptr %47, align 32, !alias.scope !4
  store <8 x float> %44, ptr %48, align 64, !alias.scope !4
  store <8 x float> %45, ptr %49, align 32, !alias.scope !4
  %index.next.3 = add nuw nsw i64 %index, 128
  %50 = icmp eq i64 %index.next.3, 2048
  br i1 %50, label %middle.block, label %vector.body, !llvm.loop !7

middle.block:                                     ; preds = %vector.body
  %invar.inc5.us = add nuw nsw i64 %multiply.238.clone.invar_address.dim.1.010.us, 1
  %exitcond12.not = icmp eq i64 %invar.inc5.us, %up_dim_1
  br i1 %exitcond12.not, label %return, label %vector.ph, !llvm.loop !10

return:                                           ; preds = %middle.block, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 10}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:6, offset:0, size:524288}", !6}
!6 = !{!"XLA host kernel multiply.238.clone_kernel AA domain"}
!7 = distinct !{!7, !8, !9}
!8 = !{!"llvm.loop.isvectorized", i32 1}
!9 = !{!"llvm.loop.unroll.runtime.disable"}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.unroll.disable"}
