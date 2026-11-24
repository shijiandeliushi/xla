; ModuleID = '__compute_module_part_09'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_bitcast_fusion.1.clone_parallel_bounds = private unnamed_addr constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 8]], [1 x [2 x i64]] [[2 x i64] [i64 8, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 24]], [1 x [2 x i64]] [[2 x i64] [i64 24, i64 32]]]
@select_bitcast_fusion.10.clone_parallel_bounds = private unnamed_addr constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.cos.f32(float) #0

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sin.f32(float) #0

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_bitcast_fusion.1.clone(ptr readonly captures(none) %0) local_unnamed_addr #1 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg3_gep = getelementptr i8, ptr %args, i64 48
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %arg4_gep = getelementptr i8, ptr %args, i64 64
  %arg4 = load ptr, ptr %arg4_gep, align 8, !invariant.load !1, !dereferenceable !6, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not3 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not3, label %broadcast_bitcast_fusion.1.clone.loop_header.dim.1.preheader, label %return

broadcast_bitcast_fusion.1.clone.loop_header.dim.1.preheader: ; preds = %1, %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  %2 = lshr i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.0.04, 3
  %3 = shl nuw nsw i64 %2, 6
  %4 = add nuw i64 %3, 2048
  %invariant.op = or disjoint i64 %4, 32
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.2.preheader

broadcast_bitcast_fusion.1.clone.loop_header.dim.2.preheader: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.1.preheader, %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_bitcast_fusion.1.clone.loop_header.dim.1.preheader ], [ %invar.inc9, %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2 ]
  %5 = getelementptr inbounds nuw [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %2
  %6 = uitofp nneg i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02 to float
  br label %broadcast_bitcast_fusion.1.clone.loop_body.dim.2

broadcast_bitcast_fusion.1.clone.loop_body.dim.2: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.2.preheader, %concatenate.5.merge
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01 = phi i64 [ 0, %broadcast_bitcast_fusion.1.clone.loop_header.dim.2.preheader ], [ %invar.inc10, %concatenate.5.merge ]
  %7 = icmp samesign ult i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01, 32
  br i1 %7, label %concatenate.pivot.0., label %concatenate.pivot.32.18

concatenate.pivot.0.:                             ; preds = %broadcast_bitcast_fusion.1.clone.loop_body.dim.2
  %8 = or disjoint i64 %4, %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  %9 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %8
  %10 = load float, ptr %9, align 4, !invariant.load !1, !noalias !7
  %11 = load float, ptr %5, align 4, !invariant.load !1, !noalias !7
  %multiply.126 = fmul float %10, %11
  %12 = getelementptr inbounds nuw [4 x [64 x float]], ptr %arg0, i64 0, i64 %2, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  %13 = load float, ptr %12, align 4, !invariant.load !1, !noalias !7
  %multiply.125 = fmul float %multiply.126, %13
  %14 = getelementptr inbounds nuw [32 x float], ptr %arg2, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  %15 = load float, ptr %14, align 4, !invariant.load !1, !noalias !7
  %multiply.127 = fmul float %15, %6
  %16 = tail call float @llvm.cos.f32(float %multiply.127)
  %multiply.124 = fmul float %multiply.125, %16
  %17 = or disjoint i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01, 32
  %.reass = or disjoint i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01, %invariant.op
  %18 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %.reass
  %19 = load float, ptr %18, align 4, !invariant.load !1, !noalias !7
  %multiply.12611 = fmul float %11, %19
  %20 = getelementptr inbounds nuw [4 x [64 x float]], ptr %arg0, i64 0, i64 %2, i64 %17
  %21 = load float, ptr %20, align 4, !invariant.load !1, !noalias !7
  %multiply.12512 = fmul float %multiply.12611, %21
  %22 = tail call float @llvm.sin.f32(float %multiply.127)
  %multiply.123 = fmul float %22, %multiply.12512
  %subtract.5 = fsub float %multiply.124, %multiply.123
  br label %concatenate.5.merge

concatenate.pivot.32.18:                          ; preds = %broadcast_bitcast_fusion.1.clone.loop_body.dim.2
  %23 = add nsw i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01, -32
  %24 = add nuw i64 %4, %23
  %25 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %24
  %26 = load float, ptr %25, align 4, !invariant.load !1, !noalias !7
  %27 = load float, ptr %5, align 4, !invariant.load !1, !noalias !7
  %multiply.12613 = fmul float %26, %27
  %28 = getelementptr inbounds nuw [4 x [64 x float]], ptr %arg0, i64 0, i64 %2, i64 %23
  %29 = load float, ptr %28, align 4, !invariant.load !1, !noalias !7
  %multiply.12514 = fmul float %multiply.12613, %29
  %30 = getelementptr inbounds nuw [32 x float], ptr %arg2, i64 0, i64 %23
  %31 = load float, ptr %30, align 4, !invariant.load !1, !noalias !7
  %multiply.12715 = fmul float %31, %6
  %32 = tail call float @llvm.sin.f32(float %multiply.12715)
  %multiply.122 = fmul float %multiply.12514, %32
  %33 = add nuw nsw i64 %4, %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  %34 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %33
  %35 = load float, ptr %34, align 4, !invariant.load !1, !noalias !7
  %multiply.12616 = fmul float %27, %35
  %36 = getelementptr inbounds nuw [4 x [64 x float]], ptr %arg0, i64 0, i64 %2, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  %37 = load float, ptr %36, align 4, !invariant.load !1, !noalias !7
  %multiply.12517 = fmul float %multiply.12616, %37
  %38 = tail call float @llvm.cos.f32(float %multiply.12715)
  %multiply.121 = fmul float %38, %multiply.12517
  %add.167 = fadd float %multiply.122, %multiply.121
  br label %concatenate.5.merge

concatenate.5.merge:                              ; preds = %concatenate.pivot.32.18, %concatenate.pivot.0.
  %39 = phi float [ %subtract.5, %concatenate.pivot.0. ], [ %add.167, %concatenate.pivot.32.18 ]
  %40 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg4, i64 0, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01
  store float %39, ptr %40, align 4, !alias.scope !7
  %invar.inc10 = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.2.01, 1
  %exitcond = icmp eq i64 %invar.inc10, 64
  br i1 %exitcond, label %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2, label %broadcast_bitcast_fusion.1.clone.loop_body.dim.2

broadcast_bitcast_fusion.1.clone.loop_exit.dim.2: ; preds = %concatenate.5.merge
  %invar.inc9 = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.1.02, 1
  %exitcond5 = icmp eq i64 %invar.inc9, 64
  br i1 %exitcond5, label %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1, label %broadcast_bitcast_fusion.1.clone.loop_header.dim.2.preheader, !llvm.loop !10

broadcast_bitcast_fusion.1.clone.loop_exit.dim.1: ; preds = %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2
  %invar.inc = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.invar_address.dim.0.04, 1
  %exitcond6.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond6.not, label %return, label %broadcast_bitcast_fusion.1.clone.loop_header.dim.1.preheader, !llvm.loop !12

return:                                           ; preds = %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @select_bitcast_fusion.10.clone(ptr readonly captures(none) %0) local_unnamed_addr #1 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !14, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !15, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.10.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.10.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not4 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not4, label %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader, label %return

select_bitcast_fusion.10.clone.loop_header.dim.1.preheader: ; preds = %1, %select_bitcast_fusion.10.clone.loop_exit.dim.1
  %select_bitcast_fusion.10.clone.invar_address.dim.0.05 = phi i64 [ %invar.inc, %select_bitcast_fusion.10.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  %2 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 4
  %3 = load i32, ptr %2, align 16, !invariant.load !1, !noalias !16
  %4 = lshr i32 %3, 24
  %5 = and i32 %4, 128
  %6 = add i32 %5, %3
  %.fr6 = freeze i32 %6
  %7 = icmp ult i32 %.fr6, 128
  %narrow = tail call i32 @llvm.smax.i32(i32 %.fr6, i32 0)
  %8 = tail call i32 @llvm.umin.i32(i32 %narrow, i32 127)
  %9 = zext nneg i32 %8 to i64
  br i1 %7, label %vector.ph, label %vector.ph19

vector.ph:                                        ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader, %vector.ph
  %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us = phi i64 [ %invar.inc5.us, %vector.ph ], [ 0, %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader ]
  %10 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 0
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 96
  %wide.load = load <8 x float>, ptr %10, align 64, !invariant.load !1, !noalias !16
  %wide.load15 = load <8 x float>, ptr %11, align 32, !invariant.load !1, !noalias !16
  %wide.load16 = load <8 x float>, ptr %12, align 64, !invariant.load !1, !noalias !16
  %wide.load17 = load <8 x float>, ptr %13, align 32, !invariant.load !1, !noalias !16
  %14 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 0
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 96
  store <8 x float> %wide.load, ptr %14, align 64, !alias.scope !16
  store <8 x float> %wide.load15, ptr %15, align 32, !alias.scope !16
  store <8 x float> %wide.load16, ptr %16, align 64, !alias.scope !16
  store <8 x float> %wide.load17, ptr %17, align 32, !alias.scope !16
  %18 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 32
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load.1 = load <8 x float>, ptr %18, align 64, !invariant.load !1, !noalias !16
  %wide.load15.1 = load <8 x float>, ptr %19, align 32, !invariant.load !1, !noalias !16
  %wide.load16.1 = load <8 x float>, ptr %20, align 64, !invariant.load !1, !noalias !16
  %wide.load17.1 = load <8 x float>, ptr %21, align 32, !invariant.load !1, !noalias !16
  %22 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 96
  store <8 x float> %wide.load.1, ptr %22, align 64, !alias.scope !16
  store <8 x float> %wide.load15.1, ptr %23, align 32, !alias.scope !16
  store <8 x float> %wide.load16.1, ptr %24, align 64, !alias.scope !16
  store <8 x float> %wide.load17.1, ptr %25, align 32, !alias.scope !16
  %26 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  %wide.load.2 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !16
  %wide.load15.2 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !16
  %wide.load16.2 = load <8 x float>, ptr %28, align 64, !invariant.load !1, !noalias !16
  %wide.load17.2 = load <8 x float>, ptr %29, align 32, !invariant.load !1, !noalias !16
  %30 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 64
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 96
  store <8 x float> %wide.load.2, ptr %30, align 64, !alias.scope !16
  store <8 x float> %wide.load15.2, ptr %31, align 32, !alias.scope !16
  store <8 x float> %wide.load16.2, ptr %32, align 64, !alias.scope !16
  store <8 x float> %wide.load17.2, ptr %33, align 32, !alias.scope !16
  %34 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 96
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 64
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 96
  %wide.load.3 = load <8 x float>, ptr %34, align 64, !invariant.load !1, !noalias !16
  %wide.load15.3 = load <8 x float>, ptr %35, align 32, !invariant.load !1, !noalias !16
  %wide.load16.3 = load <8 x float>, ptr %36, align 64, !invariant.load !1, !noalias !16
  %wide.load17.3 = load <8 x float>, ptr %37, align 32, !invariant.load !1, !noalias !16
  %38 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 96
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 96
  store <8 x float> %wide.load.3, ptr %38, align 64, !alias.scope !16
  store <8 x float> %wide.load15.3, ptr %39, align 32, !alias.scope !16
  store <8 x float> %wide.load16.3, ptr %40, align 64, !alias.scope !16
  store <8 x float> %wide.load17.3, ptr %41, align 32, !alias.scope !16
  %42 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 128
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 32
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 64
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 96
  %wide.load.4 = load <8 x float>, ptr %42, align 64, !invariant.load !1, !noalias !16
  %wide.load15.4 = load <8 x float>, ptr %43, align 32, !invariant.load !1, !noalias !16
  %wide.load16.4 = load <8 x float>, ptr %44, align 64, !invariant.load !1, !noalias !16
  %wide.load17.4 = load <8 x float>, ptr %45, align 32, !invariant.load !1, !noalias !16
  %46 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 128
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 64
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 96
  store <8 x float> %wide.load.4, ptr %46, align 64, !alias.scope !16
  store <8 x float> %wide.load15.4, ptr %47, align 32, !alias.scope !16
  store <8 x float> %wide.load16.4, ptr %48, align 64, !alias.scope !16
  store <8 x float> %wide.load17.4, ptr %49, align 32, !alias.scope !16
  %50 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 160
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 64
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 96
  %wide.load.5 = load <8 x float>, ptr %50, align 64, !invariant.load !1, !noalias !16
  %wide.load15.5 = load <8 x float>, ptr %51, align 32, !invariant.load !1, !noalias !16
  %wide.load16.5 = load <8 x float>, ptr %52, align 64, !invariant.load !1, !noalias !16
  %wide.load17.5 = load <8 x float>, ptr %53, align 32, !invariant.load !1, !noalias !16
  %54 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 160
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 32
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 64
  %57 = getelementptr inbounds nuw i8, ptr %54, i64 96
  store <8 x float> %wide.load.5, ptr %54, align 64, !alias.scope !16
  store <8 x float> %wide.load15.5, ptr %55, align 32, !alias.scope !16
  store <8 x float> %wide.load16.5, ptr %56, align 64, !alias.scope !16
  store <8 x float> %wide.load17.5, ptr %57, align 32, !alias.scope !16
  %58 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 192
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 32
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 96
  %wide.load.6 = load <8 x float>, ptr %58, align 64, !invariant.load !1, !noalias !16
  %wide.load15.6 = load <8 x float>, ptr %59, align 32, !invariant.load !1, !noalias !16
  %wide.load16.6 = load <8 x float>, ptr %60, align 64, !invariant.load !1, !noalias !16
  %wide.load17.6 = load <8 x float>, ptr %61, align 32, !invariant.load !1, !noalias !16
  %62 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 192
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 32
  %64 = getelementptr inbounds nuw i8, ptr %62, i64 64
  %65 = getelementptr inbounds nuw i8, ptr %62, i64 96
  store <8 x float> %wide.load.6, ptr %62, align 64, !alias.scope !16
  store <8 x float> %wide.load15.6, ptr %63, align 32, !alias.scope !16
  store <8 x float> %wide.load16.6, ptr %64, align 64, !alias.scope !16
  store <8 x float> %wide.load17.6, ptr %65, align 32, !alias.scope !16
  %66 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 224
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 32
  %68 = getelementptr inbounds nuw i8, ptr %66, i64 64
  %69 = getelementptr inbounds nuw i8, ptr %66, i64 96
  %wide.load.7 = load <8 x float>, ptr %66, align 64, !invariant.load !1, !noalias !16
  %wide.load15.7 = load <8 x float>, ptr %67, align 32, !invariant.load !1, !noalias !16
  %wide.load16.7 = load <8 x float>, ptr %68, align 64, !invariant.load !1, !noalias !16
  %wide.load17.7 = load <8 x float>, ptr %69, align 32, !invariant.load !1, !noalias !16
  %70 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 224
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 32
  %72 = getelementptr inbounds nuw i8, ptr %70, i64 64
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 96
  store <8 x float> %wide.load.7, ptr %70, align 64, !alias.scope !16
  store <8 x float> %wide.load15.7, ptr %71, align 32, !alias.scope !16
  store <8 x float> %wide.load16.7, ptr %72, align 64, !alias.scope !16
  store <8 x float> %wide.load17.7, ptr %73, align 32, !alias.scope !16
  %74 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 256
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 32
  %76 = getelementptr inbounds nuw i8, ptr %74, i64 64
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 96
  %wide.load.8 = load <8 x float>, ptr %74, align 64, !invariant.load !1, !noalias !16
  %wide.load15.8 = load <8 x float>, ptr %75, align 32, !invariant.load !1, !noalias !16
  %wide.load16.8 = load <8 x float>, ptr %76, align 64, !invariant.load !1, !noalias !16
  %wide.load17.8 = load <8 x float>, ptr %77, align 32, !invariant.load !1, !noalias !16
  %78 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 256
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 32
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 64
  %81 = getelementptr inbounds nuw i8, ptr %78, i64 96
  store <8 x float> %wide.load.8, ptr %78, align 64, !alias.scope !16
  store <8 x float> %wide.load15.8, ptr %79, align 32, !alias.scope !16
  store <8 x float> %wide.load16.8, ptr %80, align 64, !alias.scope !16
  store <8 x float> %wide.load17.8, ptr %81, align 32, !alias.scope !16
  %82 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 288
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 32
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 64
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 96
  %wide.load.9 = load <8 x float>, ptr %82, align 64, !invariant.load !1, !noalias !16
  %wide.load15.9 = load <8 x float>, ptr %83, align 32, !invariant.load !1, !noalias !16
  %wide.load16.9 = load <8 x float>, ptr %84, align 64, !invariant.load !1, !noalias !16
  %wide.load17.9 = load <8 x float>, ptr %85, align 32, !invariant.load !1, !noalias !16
  %86 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 288
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 32
  %88 = getelementptr inbounds nuw i8, ptr %86, i64 64
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 96
  store <8 x float> %wide.load.9, ptr %86, align 64, !alias.scope !16
  store <8 x float> %wide.load15.9, ptr %87, align 32, !alias.scope !16
  store <8 x float> %wide.load16.9, ptr %88, align 64, !alias.scope !16
  store <8 x float> %wide.load17.9, ptr %89, align 32, !alias.scope !16
  %90 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 320
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 32
  %92 = getelementptr inbounds nuw i8, ptr %90, i64 64
  %93 = getelementptr inbounds nuw i8, ptr %90, i64 96
  %wide.load.10 = load <8 x float>, ptr %90, align 64, !invariant.load !1, !noalias !16
  %wide.load15.10 = load <8 x float>, ptr %91, align 32, !invariant.load !1, !noalias !16
  %wide.load16.10 = load <8 x float>, ptr %92, align 64, !invariant.load !1, !noalias !16
  %wide.load17.10 = load <8 x float>, ptr %93, align 32, !invariant.load !1, !noalias !16
  %94 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 320
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 32
  %96 = getelementptr inbounds nuw i8, ptr %94, i64 64
  %97 = getelementptr inbounds nuw i8, ptr %94, i64 96
  store <8 x float> %wide.load.10, ptr %94, align 64, !alias.scope !16
  store <8 x float> %wide.load15.10, ptr %95, align 32, !alias.scope !16
  store <8 x float> %wide.load16.10, ptr %96, align 64, !alias.scope !16
  store <8 x float> %wide.load17.10, ptr %97, align 32, !alias.scope !16
  %98 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 352
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 32
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 64
  %101 = getelementptr inbounds nuw i8, ptr %98, i64 96
  %wide.load.11 = load <8 x float>, ptr %98, align 64, !invariant.load !1, !noalias !16
  %wide.load15.11 = load <8 x float>, ptr %99, align 32, !invariant.load !1, !noalias !16
  %wide.load16.11 = load <8 x float>, ptr %100, align 64, !invariant.load !1, !noalias !16
  %wide.load17.11 = load <8 x float>, ptr %101, align 32, !invariant.load !1, !noalias !16
  %102 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 352
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 32
  %104 = getelementptr inbounds nuw i8, ptr %102, i64 64
  %105 = getelementptr inbounds nuw i8, ptr %102, i64 96
  store <8 x float> %wide.load.11, ptr %102, align 64, !alias.scope !16
  store <8 x float> %wide.load15.11, ptr %103, align 32, !alias.scope !16
  store <8 x float> %wide.load16.11, ptr %104, align 64, !alias.scope !16
  store <8 x float> %wide.load17.11, ptr %105, align 32, !alias.scope !16
  %106 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 384
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 32
  %108 = getelementptr inbounds nuw i8, ptr %106, i64 64
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 96
  %wide.load.12 = load <8 x float>, ptr %106, align 64, !invariant.load !1, !noalias !16
  %wide.load15.12 = load <8 x float>, ptr %107, align 32, !invariant.load !1, !noalias !16
  %wide.load16.12 = load <8 x float>, ptr %108, align 64, !invariant.load !1, !noalias !16
  %wide.load17.12 = load <8 x float>, ptr %109, align 32, !invariant.load !1, !noalias !16
  %110 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 384
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 32
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 64
  %113 = getelementptr inbounds nuw i8, ptr %110, i64 96
  store <8 x float> %wide.load.12, ptr %110, align 64, !alias.scope !16
  store <8 x float> %wide.load15.12, ptr %111, align 32, !alias.scope !16
  store <8 x float> %wide.load16.12, ptr %112, align 64, !alias.scope !16
  store <8 x float> %wide.load17.12, ptr %113, align 32, !alias.scope !16
  %114 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 416
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 32
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 64
  %117 = getelementptr inbounds nuw i8, ptr %114, i64 96
  %wide.load.13 = load <8 x float>, ptr %114, align 64, !invariant.load !1, !noalias !16
  %wide.load15.13 = load <8 x float>, ptr %115, align 32, !invariant.load !1, !noalias !16
  %wide.load16.13 = load <8 x float>, ptr %116, align 64, !invariant.load !1, !noalias !16
  %wide.load17.13 = load <8 x float>, ptr %117, align 32, !invariant.load !1, !noalias !16
  %118 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 416
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 32
  %120 = getelementptr inbounds nuw i8, ptr %118, i64 64
  %121 = getelementptr inbounds nuw i8, ptr %118, i64 96
  store <8 x float> %wide.load.13, ptr %118, align 64, !alias.scope !16
  store <8 x float> %wide.load15.13, ptr %119, align 32, !alias.scope !16
  store <8 x float> %wide.load16.13, ptr %120, align 64, !alias.scope !16
  store <8 x float> %wide.load17.13, ptr %121, align 32, !alias.scope !16
  %122 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 448
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 32
  %124 = getelementptr inbounds nuw i8, ptr %122, i64 64
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 96
  %wide.load.14 = load <8 x float>, ptr %122, align 64, !invariant.load !1, !noalias !16
  %wide.load15.14 = load <8 x float>, ptr %123, align 32, !invariant.load !1, !noalias !16
  %wide.load16.14 = load <8 x float>, ptr %124, align 64, !invariant.load !1, !noalias !16
  %wide.load17.14 = load <8 x float>, ptr %125, align 32, !invariant.load !1, !noalias !16
  %126 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 448
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 32
  %128 = getelementptr inbounds nuw i8, ptr %126, i64 64
  %129 = getelementptr inbounds nuw i8, ptr %126, i64 96
  store <8 x float> %wide.load.14, ptr %126, align 64, !alias.scope !16
  store <8 x float> %wide.load15.14, ptr %127, align 32, !alias.scope !16
  store <8 x float> %wide.load16.14, ptr %128, align 64, !alias.scope !16
  store <8 x float> %wide.load17.14, ptr %129, align 32, !alias.scope !16
  %130 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 480
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 32
  %132 = getelementptr inbounds nuw i8, ptr %130, i64 64
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 96
  %wide.load.15 = load <8 x float>, ptr %130, align 64, !invariant.load !1, !noalias !16
  %wide.load15.15 = load <8 x float>, ptr %131, align 32, !invariant.load !1, !noalias !16
  %wide.load16.15 = load <8 x float>, ptr %132, align 64, !invariant.load !1, !noalias !16
  %wide.load17.15 = load <8 x float>, ptr %133, align 32, !invariant.load !1, !noalias !16
  %134 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 480
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 32
  %136 = getelementptr inbounds nuw i8, ptr %134, i64 64
  %137 = getelementptr inbounds nuw i8, ptr %134, i64 96
  store <8 x float> %wide.load.15, ptr %134, align 64, !alias.scope !16
  store <8 x float> %wide.load15.15, ptr %135, align 32, !alias.scope !16
  store <8 x float> %wide.load16.15, ptr %136, align 64, !alias.scope !16
  store <8 x float> %wide.load17.15, ptr %137, align 32, !alias.scope !16
  %138 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 512
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 32
  %140 = getelementptr inbounds nuw i8, ptr %138, i64 64
  %141 = getelementptr inbounds nuw i8, ptr %138, i64 96
  %wide.load.16 = load <8 x float>, ptr %138, align 64, !invariant.load !1, !noalias !16
  %wide.load15.16 = load <8 x float>, ptr %139, align 32, !invariant.load !1, !noalias !16
  %wide.load16.16 = load <8 x float>, ptr %140, align 64, !invariant.load !1, !noalias !16
  %wide.load17.16 = load <8 x float>, ptr %141, align 32, !invariant.load !1, !noalias !16
  %142 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 512
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 32
  %144 = getelementptr inbounds nuw i8, ptr %142, i64 64
  %145 = getelementptr inbounds nuw i8, ptr %142, i64 96
  store <8 x float> %wide.load.16, ptr %142, align 64, !alias.scope !16
  store <8 x float> %wide.load15.16, ptr %143, align 32, !alias.scope !16
  store <8 x float> %wide.load16.16, ptr %144, align 64, !alias.scope !16
  store <8 x float> %wide.load17.16, ptr %145, align 32, !alias.scope !16
  %146 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 544
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 32
  %148 = getelementptr inbounds nuw i8, ptr %146, i64 64
  %149 = getelementptr inbounds nuw i8, ptr %146, i64 96
  %wide.load.17 = load <8 x float>, ptr %146, align 64, !invariant.load !1, !noalias !16
  %wide.load15.17 = load <8 x float>, ptr %147, align 32, !invariant.load !1, !noalias !16
  %wide.load16.17 = load <8 x float>, ptr %148, align 64, !invariant.load !1, !noalias !16
  %wide.load17.17 = load <8 x float>, ptr %149, align 32, !invariant.load !1, !noalias !16
  %150 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 544
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 32
  %152 = getelementptr inbounds nuw i8, ptr %150, i64 64
  %153 = getelementptr inbounds nuw i8, ptr %150, i64 96
  store <8 x float> %wide.load.17, ptr %150, align 64, !alias.scope !16
  store <8 x float> %wide.load15.17, ptr %151, align 32, !alias.scope !16
  store <8 x float> %wide.load16.17, ptr %152, align 64, !alias.scope !16
  store <8 x float> %wide.load17.17, ptr %153, align 32, !alias.scope !16
  %154 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 576
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 32
  %156 = getelementptr inbounds nuw i8, ptr %154, i64 64
  %157 = getelementptr inbounds nuw i8, ptr %154, i64 96
  %wide.load.18 = load <8 x float>, ptr %154, align 64, !invariant.load !1, !noalias !16
  %wide.load15.18 = load <8 x float>, ptr %155, align 32, !invariant.load !1, !noalias !16
  %wide.load16.18 = load <8 x float>, ptr %156, align 64, !invariant.load !1, !noalias !16
  %wide.load17.18 = load <8 x float>, ptr %157, align 32, !invariant.load !1, !noalias !16
  %158 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 576
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 32
  %160 = getelementptr inbounds nuw i8, ptr %158, i64 64
  %161 = getelementptr inbounds nuw i8, ptr %158, i64 96
  store <8 x float> %wide.load.18, ptr %158, align 64, !alias.scope !16
  store <8 x float> %wide.load15.18, ptr %159, align 32, !alias.scope !16
  store <8 x float> %wide.load16.18, ptr %160, align 64, !alias.scope !16
  store <8 x float> %wide.load17.18, ptr %161, align 32, !alias.scope !16
  %162 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 608
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 32
  %164 = getelementptr inbounds nuw i8, ptr %162, i64 64
  %165 = getelementptr inbounds nuw i8, ptr %162, i64 96
  %wide.load.19 = load <8 x float>, ptr %162, align 64, !invariant.load !1, !noalias !16
  %wide.load15.19 = load <8 x float>, ptr %163, align 32, !invariant.load !1, !noalias !16
  %wide.load16.19 = load <8 x float>, ptr %164, align 64, !invariant.load !1, !noalias !16
  %wide.load17.19 = load <8 x float>, ptr %165, align 32, !invariant.load !1, !noalias !16
  %166 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 608
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 32
  %168 = getelementptr inbounds nuw i8, ptr %166, i64 64
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 96
  store <8 x float> %wide.load.19, ptr %166, align 64, !alias.scope !16
  store <8 x float> %wide.load15.19, ptr %167, align 32, !alias.scope !16
  store <8 x float> %wide.load16.19, ptr %168, align 64, !alias.scope !16
  store <8 x float> %wide.load17.19, ptr %169, align 32, !alias.scope !16
  %170 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 640
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 32
  %172 = getelementptr inbounds nuw i8, ptr %170, i64 64
  %173 = getelementptr inbounds nuw i8, ptr %170, i64 96
  %wide.load.20 = load <8 x float>, ptr %170, align 64, !invariant.load !1, !noalias !16
  %wide.load15.20 = load <8 x float>, ptr %171, align 32, !invariant.load !1, !noalias !16
  %wide.load16.20 = load <8 x float>, ptr %172, align 64, !invariant.load !1, !noalias !16
  %wide.load17.20 = load <8 x float>, ptr %173, align 32, !invariant.load !1, !noalias !16
  %174 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 640
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 32
  %176 = getelementptr inbounds nuw i8, ptr %174, i64 64
  %177 = getelementptr inbounds nuw i8, ptr %174, i64 96
  store <8 x float> %wide.load.20, ptr %174, align 64, !alias.scope !16
  store <8 x float> %wide.load15.20, ptr %175, align 32, !alias.scope !16
  store <8 x float> %wide.load16.20, ptr %176, align 64, !alias.scope !16
  store <8 x float> %wide.load17.20, ptr %177, align 32, !alias.scope !16
  %178 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 672
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 32
  %180 = getelementptr inbounds nuw i8, ptr %178, i64 64
  %181 = getelementptr inbounds nuw i8, ptr %178, i64 96
  %wide.load.21 = load <8 x float>, ptr %178, align 64, !invariant.load !1, !noalias !16
  %wide.load15.21 = load <8 x float>, ptr %179, align 32, !invariant.load !1, !noalias !16
  %wide.load16.21 = load <8 x float>, ptr %180, align 64, !invariant.load !1, !noalias !16
  %wide.load17.21 = load <8 x float>, ptr %181, align 32, !invariant.load !1, !noalias !16
  %182 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 672
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 32
  %184 = getelementptr inbounds nuw i8, ptr %182, i64 64
  %185 = getelementptr inbounds nuw i8, ptr %182, i64 96
  store <8 x float> %wide.load.21, ptr %182, align 64, !alias.scope !16
  store <8 x float> %wide.load15.21, ptr %183, align 32, !alias.scope !16
  store <8 x float> %wide.load16.21, ptr %184, align 64, !alias.scope !16
  store <8 x float> %wide.load17.21, ptr %185, align 32, !alias.scope !16
  %186 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 704
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 32
  %188 = getelementptr inbounds nuw i8, ptr %186, i64 64
  %189 = getelementptr inbounds nuw i8, ptr %186, i64 96
  %wide.load.22 = load <8 x float>, ptr %186, align 64, !invariant.load !1, !noalias !16
  %wide.load15.22 = load <8 x float>, ptr %187, align 32, !invariant.load !1, !noalias !16
  %wide.load16.22 = load <8 x float>, ptr %188, align 64, !invariant.load !1, !noalias !16
  %wide.load17.22 = load <8 x float>, ptr %189, align 32, !invariant.load !1, !noalias !16
  %190 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 704
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 32
  %192 = getelementptr inbounds nuw i8, ptr %190, i64 64
  %193 = getelementptr inbounds nuw i8, ptr %190, i64 96
  store <8 x float> %wide.load.22, ptr %190, align 64, !alias.scope !16
  store <8 x float> %wide.load15.22, ptr %191, align 32, !alias.scope !16
  store <8 x float> %wide.load16.22, ptr %192, align 64, !alias.scope !16
  store <8 x float> %wide.load17.22, ptr %193, align 32, !alias.scope !16
  %194 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 736
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 32
  %196 = getelementptr inbounds nuw i8, ptr %194, i64 64
  %197 = getelementptr inbounds nuw i8, ptr %194, i64 96
  %wide.load.23 = load <8 x float>, ptr %194, align 64, !invariant.load !1, !noalias !16
  %wide.load15.23 = load <8 x float>, ptr %195, align 32, !invariant.load !1, !noalias !16
  %wide.load16.23 = load <8 x float>, ptr %196, align 64, !invariant.load !1, !noalias !16
  %wide.load17.23 = load <8 x float>, ptr %197, align 32, !invariant.load !1, !noalias !16
  %198 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, i64 736
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 32
  %200 = getelementptr inbounds nuw i8, ptr %198, i64 64
  %201 = getelementptr inbounds nuw i8, ptr %198, i64 96
  store <8 x float> %wide.load.23, ptr %198, align 64, !alias.scope !16
  store <8 x float> %wide.load15.23, ptr %199, align 32, !alias.scope !16
  store <8 x float> %wide.load16.23, ptr %200, align 64, !alias.scope !16
  store <8 x float> %wide.load17.23, ptr %201, align 32, !alias.scope !16
  %invar.inc5.us = add nuw nsw i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03.us, 1
  %exitcond11 = icmp eq i64 %invar.inc5.us, 2048
  br i1 %exitcond11, label %select_bitcast_fusion.10.clone.loop_exit.dim.1, label %vector.ph, !llvm.loop !19

vector.ph19:                                      ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader, %vector.ph19
  %select_bitcast_fusion.10.clone.invar_address.dim.1.03 = phi i64 [ %invar.inc5, %vector.ph19 ], [ 0, %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader ]
  %202 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 0
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 32
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 64
  %205 = getelementptr inbounds nuw i8, ptr %202, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %202, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %203, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %204, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %205, align 32, !alias.scope !16
  %206 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 32
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 32
  %208 = getelementptr inbounds nuw i8, ptr %206, i64 64
  %209 = getelementptr inbounds nuw i8, ptr %206, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %206, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %207, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %208, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %209, align 32, !alias.scope !16
  %210 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 64
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 32
  %212 = getelementptr inbounds nuw i8, ptr %210, i64 64
  %213 = getelementptr inbounds nuw i8, ptr %210, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %210, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %211, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %212, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %213, align 32, !alias.scope !16
  %214 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 96
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 32
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 64
  %217 = getelementptr inbounds nuw i8, ptr %214, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %214, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %215, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %216, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %217, align 32, !alias.scope !16
  %218 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 128
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 32
  %220 = getelementptr inbounds nuw i8, ptr %218, i64 64
  %221 = getelementptr inbounds nuw i8, ptr %218, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %218, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %219, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %220, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %221, align 32, !alias.scope !16
  %222 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 160
  %223 = getelementptr inbounds nuw i8, ptr %222, i64 32
  %224 = getelementptr inbounds nuw i8, ptr %222, i64 64
  %225 = getelementptr inbounds nuw i8, ptr %222, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %222, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %223, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %224, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %225, align 32, !alias.scope !16
  %226 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 192
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 32
  %228 = getelementptr inbounds nuw i8, ptr %226, i64 64
  %229 = getelementptr inbounds nuw i8, ptr %226, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %226, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %227, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %228, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %229, align 32, !alias.scope !16
  %230 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 224
  %231 = getelementptr inbounds nuw i8, ptr %230, i64 32
  %232 = getelementptr inbounds nuw i8, ptr %230, i64 64
  %233 = getelementptr inbounds nuw i8, ptr %230, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %230, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %231, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %232, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %233, align 32, !alias.scope !16
  %234 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 256
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 32
  %236 = getelementptr inbounds nuw i8, ptr %234, i64 64
  %237 = getelementptr inbounds nuw i8, ptr %234, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %234, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %235, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %236, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %237, align 32, !alias.scope !16
  %238 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 288
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 32
  %240 = getelementptr inbounds nuw i8, ptr %238, i64 64
  %241 = getelementptr inbounds nuw i8, ptr %238, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %238, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %239, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %240, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %241, align 32, !alias.scope !16
  %242 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 320
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 32
  %244 = getelementptr inbounds nuw i8, ptr %242, i64 64
  %245 = getelementptr inbounds nuw i8, ptr %242, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %242, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %243, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %244, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %245, align 32, !alias.scope !16
  %246 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 352
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 32
  %248 = getelementptr inbounds nuw i8, ptr %246, i64 64
  %249 = getelementptr inbounds nuw i8, ptr %246, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %246, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %247, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %248, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %249, align 32, !alias.scope !16
  %250 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 384
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 32
  %252 = getelementptr inbounds nuw i8, ptr %250, i64 64
  %253 = getelementptr inbounds nuw i8, ptr %250, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %250, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %251, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %252, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %253, align 32, !alias.scope !16
  %254 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 416
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 32
  %256 = getelementptr inbounds nuw i8, ptr %254, i64 64
  %257 = getelementptr inbounds nuw i8, ptr %254, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %254, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %255, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %256, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %257, align 32, !alias.scope !16
  %258 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 448
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 32
  %260 = getelementptr inbounds nuw i8, ptr %258, i64 64
  %261 = getelementptr inbounds nuw i8, ptr %258, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %258, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %259, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %260, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %261, align 32, !alias.scope !16
  %262 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 480
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 32
  %264 = getelementptr inbounds nuw i8, ptr %262, i64 64
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %262, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %263, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %264, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %265, align 32, !alias.scope !16
  %266 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 512
  %267 = getelementptr inbounds nuw i8, ptr %266, i64 32
  %268 = getelementptr inbounds nuw i8, ptr %266, i64 64
  %269 = getelementptr inbounds nuw i8, ptr %266, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %266, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %267, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %268, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %269, align 32, !alias.scope !16
  %270 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 544
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 32
  %272 = getelementptr inbounds nuw i8, ptr %270, i64 64
  %273 = getelementptr inbounds nuw i8, ptr %270, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %270, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %271, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %272, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %273, align 32, !alias.scope !16
  %274 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 576
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 32
  %276 = getelementptr inbounds nuw i8, ptr %274, i64 64
  %277 = getelementptr inbounds nuw i8, ptr %274, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %274, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %275, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %276, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %277, align 32, !alias.scope !16
  %278 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 608
  %279 = getelementptr inbounds nuw i8, ptr %278, i64 32
  %280 = getelementptr inbounds nuw i8, ptr %278, i64 64
  %281 = getelementptr inbounds nuw i8, ptr %278, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %278, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %279, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %280, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %281, align 32, !alias.scope !16
  %282 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 640
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 32
  %284 = getelementptr inbounds nuw i8, ptr %282, i64 64
  %285 = getelementptr inbounds nuw i8, ptr %282, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %282, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %283, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %284, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %285, align 32, !alias.scope !16
  %286 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 672
  %287 = getelementptr inbounds nuw i8, ptr %286, i64 32
  %288 = getelementptr inbounds nuw i8, ptr %286, i64 64
  %289 = getelementptr inbounds nuw i8, ptr %286, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %286, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %287, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %288, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %289, align 32, !alias.scope !16
  %290 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 704
  %291 = getelementptr inbounds nuw i8, ptr %290, i64 32
  %292 = getelementptr inbounds nuw i8, ptr %290, i64 64
  %293 = getelementptr inbounds nuw i8, ptr %290, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %290, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %291, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %292, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %293, align 32, !alias.scope !16
  %294 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, i64 736
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 32
  %296 = getelementptr inbounds nuw i8, ptr %294, i64 64
  %297 = getelementptr inbounds nuw i8, ptr %294, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %294, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %295, align 32, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %296, align 64, !alias.scope !16
  store <8 x float> splat (float 0x7FF8000000000000), ptr %297, align 32, !alias.scope !16
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.10.clone.invar_address.dim.1.03, 1
  %exitcond8 = icmp eq i64 %invar.inc5, 2048
  br i1 %exitcond8, label %select_bitcast_fusion.10.clone.loop_exit.dim.1, label %vector.ph19, !llvm.loop !19

select_bitcast_fusion.10.clone.loop_exit.dim.1:   ; preds = %vector.ph19, %vector.ph
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.10.clone.invar_address.dim.0.05, 1
  %exitcond12.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond12.not, label %return, label %select_bitcast_fusion.10.clone.loop_header.dim.1.preheader, !llvm.loop !20

return:                                           ; preds = %select_bitcast_fusion.10.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #2

attributes #0 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 9}
!1 = !{}
!2 = !{i64 1024}
!3 = !{i64 64}
!4 = !{i64 128}
!5 = !{i64 655360}
!6 = !{i64 524288}
!7 = !{!8}
!8 = !{!"result slice: {index:70, offset:1179648, size:524288}", !9}
!9 = !{!"XLA host kernel broadcast_bitcast_fusion.1.clone AA domain"}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !11}
!13 = !{i64 805306368}
!14 = !{i64 32768}
!15 = !{i64 402653184}
!16 = !{!17}
!17 = !{!"result slice: {index:70, offset:4831838208, size:402653184}", !18}
!18 = !{!"XLA host kernel select_bitcast_fusion.10.clone AA domain"}
!19 = distinct !{!19, !11}
!20 = distinct !{!20, !11}
