; ModuleID = '__compute_module_part_02'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@select_bitcast_fusion.18.clone_parallel_bounds = private unnamed_addr constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.9.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %arg3_gep = getelementptr i8, ptr %args, i64 48
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.18.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.18.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.9.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.9.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  %2 = getelementptr inbounds [1 x [64 x float]], ptr %arg2, i64 0, i64 0, i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03
  %3 = load float, ptr %2, align 4, !invariant.load !1, !noalias !6
  %broadcast.splatinsert = insertelement <8 x float> poison, float %3, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %4 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03, i64 %index
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 64
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 96
  %wide.load = load <8 x float>, ptr %4, align 64, !invariant.load !1, !noalias !6
  %wide.load5 = load <8 x float>, ptr %5, align 32, !invariant.load !1, !noalias !6
  %wide.load6 = load <8 x float>, ptr %6, align 64, !invariant.load !1, !noalias !6
  %wide.load7 = load <8 x float>, ptr %7, align 32, !invariant.load !1, !noalias !6
  %8 = fmul <8 x float> %wide.load, %broadcast.splat
  %9 = fmul <8 x float> %wide.load5, %broadcast.splat
  %10 = fmul <8 x float> %wide.load6, %broadcast.splat
  %11 = fmul <8 x float> %wide.load7, %broadcast.splat
  %12 = getelementptr inbounds nuw [2048 x float], ptr %arg0, i64 0, i64 %index
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 32
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 64
  %15 = getelementptr inbounds nuw i8, ptr %12, i64 96
  %wide.load8 = load <8 x float>, ptr %12, align 64, !invariant.load !1, !noalias !6
  %wide.load9 = load <8 x float>, ptr %13, align 32, !invariant.load !1, !noalias !6
  %wide.load10 = load <8 x float>, ptr %14, align 64, !invariant.load !1, !noalias !6
  %wide.load11 = load <8 x float>, ptr %15, align 32, !invariant.load !1, !noalias !6
  %16 = fmul <8 x float> %8, %wide.load8
  %17 = fmul <8 x float> %9, %wide.load9
  %18 = fmul <8 x float> %10, %wide.load10
  %19 = fmul <8 x float> %11, %wide.load11
  %20 = getelementptr inbounds [64 x [2048 x float]], ptr %arg3, i64 0, i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03, i64 %index
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 32
  %22 = getelementptr inbounds nuw i8, ptr %20, i64 64
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 96
  store <8 x float> %16, ptr %20, align 64, !alias.scope !6
  store <8 x float> %17, ptr %21, align 32, !alias.scope !6
  store <8 x float> %18, ptr %22, align 64, !alias.scope !6
  store <8 x float> %19, ptr %23, align 32, !alias.scope !6
  %index.next = or disjoint i64 %index, 32
  %24 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg1, i64 0, i64 0, i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03, i64 %index.next
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 32
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 96
  %wide.load.1 = load <8 x float>, ptr %24, align 64, !invariant.load !1, !noalias !6
  %wide.load5.1 = load <8 x float>, ptr %25, align 32, !invariant.load !1, !noalias !6
  %wide.load6.1 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !6
  %wide.load7.1 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !6
  %28 = fmul <8 x float> %wide.load.1, %broadcast.splat
  %29 = fmul <8 x float> %wide.load5.1, %broadcast.splat
  %30 = fmul <8 x float> %wide.load6.1, %broadcast.splat
  %31 = fmul <8 x float> %wide.load7.1, %broadcast.splat
  %32 = getelementptr inbounds nuw [2048 x float], ptr %arg0, i64 0, i64 %index.next
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 64
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 96
  %wide.load8.1 = load <8 x float>, ptr %32, align 64, !invariant.load !1, !noalias !6
  %wide.load9.1 = load <8 x float>, ptr %33, align 32, !invariant.load !1, !noalias !6
  %wide.load10.1 = load <8 x float>, ptr %34, align 64, !invariant.load !1, !noalias !6
  %wide.load11.1 = load <8 x float>, ptr %35, align 32, !invariant.load !1, !noalias !6
  %36 = fmul <8 x float> %28, %wide.load8.1
  %37 = fmul <8 x float> %29, %wide.load9.1
  %38 = fmul <8 x float> %30, %wide.load10.1
  %39 = fmul <8 x float> %31, %wide.load11.1
  %40 = getelementptr inbounds [64 x [2048 x float]], ptr %arg3, i64 0, i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03, i64 %index.next
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 32
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 64
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 96
  store <8 x float> %36, ptr %40, align 64, !alias.scope !6
  store <8 x float> %37, ptr %41, align 32, !alias.scope !6
  store <8 x float> %38, ptr %42, align 64, !alias.scope !6
  store <8 x float> %39, ptr %43, align 32, !alias.scope !6
  %index.next.1 = add nuw nsw i64 %index, 64
  %44 = icmp eq i64 %index.next.1, 2048
  br i1 %44, label %multiply_bitcast_fusion.9.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !9

multiply_bitcast_fusion.9.clone.loop_exit.dim.1:  ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.9.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !12

return:                                           ; preds = %multiply_bitcast_fusion.9.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @select_bitcast_fusion.18.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !14, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !15, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !16, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.18.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.18.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not4 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not4, label %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader, label %return

select_bitcast_fusion.18.clone.loop_header.dim.1.preheader: ; preds = %1, %select_bitcast_fusion.18.clone.loop_exit.dim.1
  %select_bitcast_fusion.18.clone.invar_address.dim.0.05 = phi i64 [ %invar.inc, %select_bitcast_fusion.18.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  %2 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 1
  %3 = load i32, ptr %2, align 4, !invariant.load !1, !noalias !17
  %4 = lshr i32 %3, 24
  %5 = and i32 %4, 128
  %6 = add i32 %5, %3
  %.fr6 = freeze i32 %6
  %7 = icmp ult i32 %.fr6, 128
  %narrow = tail call i32 @llvm.smax.i32(i32 %.fr6, i32 0)
  %8 = tail call i32 @llvm.umin.i32(i32 %narrow, i32 127)
  %9 = zext nneg i32 %8 to i64
  br i1 %7, label %vector.ph, label %vector.ph19

vector.ph:                                        ; preds = %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader, %select_bitcast_fusion.18.clone.loop_exit.dim.2.split.us.us
  %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us = phi i64 [ %invar.inc5.us, %select_bitcast_fusion.18.clone.loop_exit.dim.2.split.us.us ], [ 0, %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.3, %vector.body ]
  %10 = getelementptr inbounds nuw [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 96
  %wide.load = load <8 x float>, ptr %10, align 64, !invariant.load !1, !noalias !17
  %wide.load15 = load <8 x float>, ptr %11, align 32, !invariant.load !1, !noalias !17
  %wide.load16 = load <8 x float>, ptr %12, align 64, !invariant.load !1, !noalias !17
  %wide.load17 = load <8 x float>, ptr %13, align 32, !invariant.load !1, !noalias !17
  %14 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 96
  store <8 x float> %wide.load, ptr %14, align 64, !alias.scope !17
  store <8 x float> %wide.load15, ptr %15, align 32, !alias.scope !17
  store <8 x float> %wide.load16, ptr %16, align 64, !alias.scope !17
  store <8 x float> %wide.load17, ptr %17, align 32, !alias.scope !17
  %index.next = or disjoint i64 %index, 32
  %18 = getelementptr inbounds nuw [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load.1 = load <8 x float>, ptr %18, align 64, !invariant.load !1, !noalias !17
  %wide.load15.1 = load <8 x float>, ptr %19, align 32, !invariant.load !1, !noalias !17
  %wide.load16.1 = load <8 x float>, ptr %20, align 64, !invariant.load !1, !noalias !17
  %wide.load17.1 = load <8 x float>, ptr %21, align 32, !invariant.load !1, !noalias !17
  %22 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 96
  store <8 x float> %wide.load.1, ptr %22, align 64, !alias.scope !17
  store <8 x float> %wide.load15.1, ptr %23, align 32, !alias.scope !17
  store <8 x float> %wide.load16.1, ptr %24, align 64, !alias.scope !17
  store <8 x float> %wide.load17.1, ptr %25, align 32, !alias.scope !17
  %index.next.1 = or disjoint i64 %index, 64
  %26 = getelementptr inbounds nuw [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next.1
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  %wide.load.2 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !17
  %wide.load15.2 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !17
  %wide.load16.2 = load <8 x float>, ptr %28, align 64, !invariant.load !1, !noalias !17
  %wide.load17.2 = load <8 x float>, ptr %29, align 32, !invariant.load !1, !noalias !17
  %30 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next.1
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 96
  store <8 x float> %wide.load.2, ptr %30, align 64, !alias.scope !17
  store <8 x float> %wide.load15.2, ptr %31, align 32, !alias.scope !17
  store <8 x float> %wide.load16.2, ptr %32, align 64, !alias.scope !17
  store <8 x float> %wide.load17.2, ptr %33, align 32, !alias.scope !17
  %index.next.2 = or disjoint i64 %index, 96
  %34 = getelementptr inbounds nuw [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next.2
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 64
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 96
  %wide.load.3 = load <8 x float>, ptr %34, align 64, !invariant.load !1, !noalias !17
  %wide.load15.3 = load <8 x float>, ptr %35, align 32, !invariant.load !1, !noalias !17
  %wide.load16.3 = load <8 x float>, ptr %36, align 64, !invariant.load !1, !noalias !17
  %wide.load17.3 = load <8 x float>, ptr %37, align 32, !invariant.load !1, !noalias !17
  %38 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, i64 %index.next.2
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 96
  store <8 x float> %wide.load.3, ptr %38, align 64, !alias.scope !17
  store <8 x float> %wide.load15.3, ptr %39, align 32, !alias.scope !17
  store <8 x float> %wide.load16.3, ptr %40, align 64, !alias.scope !17
  store <8 x float> %wide.load17.3, ptr %41, align 32, !alias.scope !17
  %index.next.3 = add nuw nsw i64 %index, 128
  %42 = icmp eq i64 %index.next.3, 2048
  br i1 %42, label %select_bitcast_fusion.18.clone.loop_exit.dim.2.split.us.us, label %vector.body, !llvm.loop !20

select_bitcast_fusion.18.clone.loop_exit.dim.2.split.us.us: ; preds = %vector.body
  %invar.inc5.us = add nuw nsw i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03.us, 1
  %exitcond11 = icmp eq i64 %invar.inc5.us, 768
  br i1 %exitcond11, label %select_bitcast_fusion.18.clone.loop_exit.dim.1, label %vector.ph, !llvm.loop !21

vector.ph19:                                      ; preds = %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader, %select_bitcast_fusion.18.clone.loop_exit.dim.2.split
  %select_bitcast_fusion.18.clone.invar_address.dim.1.03 = phi i64 [ %invar.inc5, %select_bitcast_fusion.18.clone.loop_exit.dim.2.split ], [ 0, %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader ]
  br label %vector.body20

vector.body20:                                    ; preds = %vector.body20, %vector.ph19
  %index21 = phi i64 [ 0, %vector.ph19 ], [ %index.next22.7, %vector.body20 ]
  %43 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index21
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 32
  %45 = getelementptr inbounds nuw i8, ptr %43, i64 64
  %46 = getelementptr inbounds nuw i8, ptr %43, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %43, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %44, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %45, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %46, align 32, !alias.scope !17
  %index.next22 = or disjoint i64 %index21, 32
  %47 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %49 = getelementptr inbounds nuw i8, ptr %47, i64 64
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %47, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %48, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %49, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %50, align 32, !alias.scope !17
  %index.next22.1 = or disjoint i64 %index21, 64
  %51 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.1
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 32
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 64
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %51, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %52, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %53, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %54, align 32, !alias.scope !17
  %index.next22.2 = or disjoint i64 %index21, 96
  %55 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.2
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 32
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 64
  %58 = getelementptr inbounds nuw i8, ptr %55, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %55, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %56, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %57, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %58, align 32, !alias.scope !17
  %index.next22.3 = or disjoint i64 %index21, 128
  %59 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.3
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 32
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 64
  %62 = getelementptr inbounds nuw i8, ptr %59, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %59, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %60, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %61, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %62, align 32, !alias.scope !17
  %index.next22.4 = or disjoint i64 %index21, 160
  %63 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.4
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 32
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 64
  %66 = getelementptr inbounds nuw i8, ptr %63, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %63, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %64, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %65, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %66, align 32, !alias.scope !17
  %index.next22.5 = or disjoint i64 %index21, 192
  %67 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.5
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 32
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 64
  %70 = getelementptr inbounds nuw i8, ptr %67, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %67, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %68, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %69, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %70, align 32, !alias.scope !17
  %index.next22.6 = or disjoint i64 %index21, 224
  %71 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, i64 %index.next22.6
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 32
  %73 = getelementptr inbounds nuw i8, ptr %71, i64 64
  %74 = getelementptr inbounds nuw i8, ptr %71, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %71, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %72, align 32, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %73, align 64, !alias.scope !17
  store <8 x float> splat (float 0x7FF8000000000000), ptr %74, align 32, !alias.scope !17
  %index.next22.7 = add nuw nsw i64 %index21, 256
  %75 = icmp eq i64 %index.next22.7, 2048
  br i1 %75, label %select_bitcast_fusion.18.clone.loop_exit.dim.2.split, label %vector.body20, !llvm.loop !22

select_bitcast_fusion.18.clone.loop_exit.dim.2.split: ; preds = %vector.body20
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.18.clone.invar_address.dim.1.03, 1
  %exitcond8 = icmp eq i64 %invar.inc5, 768
  br i1 %exitcond8, label %select_bitcast_fusion.18.clone.loop_exit.dim.1, label %vector.ph19, !llvm.loop !21

select_bitcast_fusion.18.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.18.clone.loop_exit.dim.2.split, %select_bitcast_fusion.18.clone.loop_exit.dim.2.split.us.us
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.18.clone.invar_address.dim.0.05, 1
  %exitcond12.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond12.not, label %return, label %select_bitcast_fusion.18.clone.loop_header.dim.1.preheader, !llvm.loop !23

return:                                           ; preds = %select_bitcast_fusion.18.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 2}
!1 = !{}
!2 = !{i64 8192}
!3 = !{i64 64}
!4 = !{i64 524288}
!5 = !{i64 256}
!6 = !{!7}
!7 = !{!"result slice: {index:6, offset:0, size:524288}", !8}
!8 = !{!"XLA host kernel multiply_bitcast_fusion.9.clone AA domain"}
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.isvectorized", i32 1}
!11 = !{!"llvm.loop.unroll.runtime.disable"}
!12 = distinct !{!12, !13}
!13 = !{!"llvm.loop.unroll.disable"}
!14 = !{i64 805306368}
!15 = !{i64 32768}
!16 = !{i64 402653184}
!17 = !{!18}
!18 = !{!"result slice: {index:70, offset:402653184, size:402653184}", !19}
!19 = !{!"XLA host kernel select_bitcast_fusion.18.clone AA domain"}
!20 = distinct !{!20, !10, !11}
!21 = distinct !{!21, !13}
!22 = distinct !{!22, !10, !11}
!23 = distinct !{!23, !13}
