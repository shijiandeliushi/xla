; ModuleID = '__compute_module_part_19'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@select_bitcast_fusion.2.clone_parallel_bounds = private unnamed_addr constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @select_bitcast_fusion.2.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not4 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not4, label %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader, label %return

select_bitcast_fusion.2.clone.loop_header.dim.1.preheader: ; preds = %1, %select_bitcast_fusion.2.clone.loop_exit.dim.1
  %select_bitcast_fusion.2.clone.invar_address.dim.0.05 = phi i64 [ %invar.inc, %select_bitcast_fusion.2.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  %2 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 7
  %3 = load i32, ptr %2, align 4, !invariant.load !1, !noalias !6
  %4 = lshr i32 %3, 24
  %5 = and i32 %4, 128
  %6 = add i32 %5, %3
  %.fr6 = freeze i32 %6
  %7 = icmp ult i32 %.fr6, 128
  %narrow = tail call i32 @llvm.smax.i32(i32 %.fr6, i32 0)
  %8 = tail call i32 @llvm.umin.i32(i32 %narrow, i32 127)
  %9 = zext nneg i32 %8 to i64
  br i1 %7, label %vector.ph, label %vector.ph19

vector.ph:                                        ; preds = %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader, %vector.ph
  %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us = phi i64 [ %invar.inc5.us, %vector.ph ], [ 0, %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader ]
  %10 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 0
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 96
  %wide.load = load <8 x float>, ptr %10, align 64, !invariant.load !1, !noalias !6
  %wide.load15 = load <8 x float>, ptr %11, align 32, !invariant.load !1, !noalias !6
  %wide.load16 = load <8 x float>, ptr %12, align 64, !invariant.load !1, !noalias !6
  %wide.load17 = load <8 x float>, ptr %13, align 32, !invariant.load !1, !noalias !6
  %14 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 0
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 96
  store <8 x float> %wide.load, ptr %14, align 64, !alias.scope !6
  store <8 x float> %wide.load15, ptr %15, align 32, !alias.scope !6
  store <8 x float> %wide.load16, ptr %16, align 64, !alias.scope !6
  store <8 x float> %wide.load17, ptr %17, align 32, !alias.scope !6
  %18 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 32
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %wide.load.1 = load <8 x float>, ptr %18, align 64, !invariant.load !1, !noalias !6
  %wide.load15.1 = load <8 x float>, ptr %19, align 32, !invariant.load !1, !noalias !6
  %wide.load16.1 = load <8 x float>, ptr %20, align 64, !invariant.load !1, !noalias !6
  %wide.load17.1 = load <8 x float>, ptr %21, align 32, !invariant.load !1, !noalias !6
  %22 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 96
  store <8 x float> %wide.load.1, ptr %22, align 64, !alias.scope !6
  store <8 x float> %wide.load15.1, ptr %23, align 32, !alias.scope !6
  store <8 x float> %wide.load16.1, ptr %24, align 64, !alias.scope !6
  store <8 x float> %wide.load17.1, ptr %25, align 32, !alias.scope !6
  %26 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  %wide.load.2 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !6
  %wide.load15.2 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !6
  %wide.load16.2 = load <8 x float>, ptr %28, align 64, !invariant.load !1, !noalias !6
  %wide.load17.2 = load <8 x float>, ptr %29, align 32, !invariant.load !1, !noalias !6
  %30 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 64
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %32 = getelementptr inbounds nuw i8, ptr %30, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 96
  store <8 x float> %wide.load.2, ptr %30, align 64, !alias.scope !6
  store <8 x float> %wide.load15.2, ptr %31, align 32, !alias.scope !6
  store <8 x float> %wide.load16.2, ptr %32, align 64, !alias.scope !6
  store <8 x float> %wide.load17.2, ptr %33, align 32, !alias.scope !6
  %34 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 96
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 64
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 96
  %wide.load.3 = load <8 x float>, ptr %34, align 64, !invariant.load !1, !noalias !6
  %wide.load15.3 = load <8 x float>, ptr %35, align 32, !invariant.load !1, !noalias !6
  %wide.load16.3 = load <8 x float>, ptr %36, align 64, !invariant.load !1, !noalias !6
  %wide.load17.3 = load <8 x float>, ptr %37, align 32, !invariant.load !1, !noalias !6
  %38 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 96
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 96
  store <8 x float> %wide.load.3, ptr %38, align 64, !alias.scope !6
  store <8 x float> %wide.load15.3, ptr %39, align 32, !alias.scope !6
  store <8 x float> %wide.load16.3, ptr %40, align 64, !alias.scope !6
  store <8 x float> %wide.load17.3, ptr %41, align 32, !alias.scope !6
  %42 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 128
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 32
  %44 = getelementptr inbounds nuw i8, ptr %42, i64 64
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 96
  %wide.load.4 = load <8 x float>, ptr %42, align 64, !invariant.load !1, !noalias !6
  %wide.load15.4 = load <8 x float>, ptr %43, align 32, !invariant.load !1, !noalias !6
  %wide.load16.4 = load <8 x float>, ptr %44, align 64, !invariant.load !1, !noalias !6
  %wide.load17.4 = load <8 x float>, ptr %45, align 32, !invariant.load !1, !noalias !6
  %46 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 128
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 32
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 64
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 96
  store <8 x float> %wide.load.4, ptr %46, align 64, !alias.scope !6
  store <8 x float> %wide.load15.4, ptr %47, align 32, !alias.scope !6
  store <8 x float> %wide.load16.4, ptr %48, align 64, !alias.scope !6
  store <8 x float> %wide.load17.4, ptr %49, align 32, !alias.scope !6
  %50 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 160
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 32
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 64
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 96
  %wide.load.5 = load <8 x float>, ptr %50, align 64, !invariant.load !1, !noalias !6
  %wide.load15.5 = load <8 x float>, ptr %51, align 32, !invariant.load !1, !noalias !6
  %wide.load16.5 = load <8 x float>, ptr %52, align 64, !invariant.load !1, !noalias !6
  %wide.load17.5 = load <8 x float>, ptr %53, align 32, !invariant.load !1, !noalias !6
  %54 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 160
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 32
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 64
  %57 = getelementptr inbounds nuw i8, ptr %54, i64 96
  store <8 x float> %wide.load.5, ptr %54, align 64, !alias.scope !6
  store <8 x float> %wide.load15.5, ptr %55, align 32, !alias.scope !6
  store <8 x float> %wide.load16.5, ptr %56, align 64, !alias.scope !6
  store <8 x float> %wide.load17.5, ptr %57, align 32, !alias.scope !6
  %58 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 192
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 32
  %60 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 96
  %wide.load.6 = load <8 x float>, ptr %58, align 64, !invariant.load !1, !noalias !6
  %wide.load15.6 = load <8 x float>, ptr %59, align 32, !invariant.load !1, !noalias !6
  %wide.load16.6 = load <8 x float>, ptr %60, align 64, !invariant.load !1, !noalias !6
  %wide.load17.6 = load <8 x float>, ptr %61, align 32, !invariant.load !1, !noalias !6
  %62 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 192
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 32
  %64 = getelementptr inbounds nuw i8, ptr %62, i64 64
  %65 = getelementptr inbounds nuw i8, ptr %62, i64 96
  store <8 x float> %wide.load.6, ptr %62, align 64, !alias.scope !6
  store <8 x float> %wide.load15.6, ptr %63, align 32, !alias.scope !6
  store <8 x float> %wide.load16.6, ptr %64, align 64, !alias.scope !6
  store <8 x float> %wide.load17.6, ptr %65, align 32, !alias.scope !6
  %66 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 224
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 32
  %68 = getelementptr inbounds nuw i8, ptr %66, i64 64
  %69 = getelementptr inbounds nuw i8, ptr %66, i64 96
  %wide.load.7 = load <8 x float>, ptr %66, align 64, !invariant.load !1, !noalias !6
  %wide.load15.7 = load <8 x float>, ptr %67, align 32, !invariant.load !1, !noalias !6
  %wide.load16.7 = load <8 x float>, ptr %68, align 64, !invariant.load !1, !noalias !6
  %wide.load17.7 = load <8 x float>, ptr %69, align 32, !invariant.load !1, !noalias !6
  %70 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 224
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 32
  %72 = getelementptr inbounds nuw i8, ptr %70, i64 64
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 96
  store <8 x float> %wide.load.7, ptr %70, align 64, !alias.scope !6
  store <8 x float> %wide.load15.7, ptr %71, align 32, !alias.scope !6
  store <8 x float> %wide.load16.7, ptr %72, align 64, !alias.scope !6
  store <8 x float> %wide.load17.7, ptr %73, align 32, !alias.scope !6
  %74 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 256
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 32
  %76 = getelementptr inbounds nuw i8, ptr %74, i64 64
  %77 = getelementptr inbounds nuw i8, ptr %74, i64 96
  %wide.load.8 = load <8 x float>, ptr %74, align 64, !invariant.load !1, !noalias !6
  %wide.load15.8 = load <8 x float>, ptr %75, align 32, !invariant.load !1, !noalias !6
  %wide.load16.8 = load <8 x float>, ptr %76, align 64, !invariant.load !1, !noalias !6
  %wide.load17.8 = load <8 x float>, ptr %77, align 32, !invariant.load !1, !noalias !6
  %78 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 256
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 32
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 64
  %81 = getelementptr inbounds nuw i8, ptr %78, i64 96
  store <8 x float> %wide.load.8, ptr %78, align 64, !alias.scope !6
  store <8 x float> %wide.load15.8, ptr %79, align 32, !alias.scope !6
  store <8 x float> %wide.load16.8, ptr %80, align 64, !alias.scope !6
  store <8 x float> %wide.load17.8, ptr %81, align 32, !alias.scope !6
  %82 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 288
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 32
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 64
  %85 = getelementptr inbounds nuw i8, ptr %82, i64 96
  %wide.load.9 = load <8 x float>, ptr %82, align 64, !invariant.load !1, !noalias !6
  %wide.load15.9 = load <8 x float>, ptr %83, align 32, !invariant.load !1, !noalias !6
  %wide.load16.9 = load <8 x float>, ptr %84, align 64, !invariant.load !1, !noalias !6
  %wide.load17.9 = load <8 x float>, ptr %85, align 32, !invariant.load !1, !noalias !6
  %86 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 288
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 32
  %88 = getelementptr inbounds nuw i8, ptr %86, i64 64
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 96
  store <8 x float> %wide.load.9, ptr %86, align 64, !alias.scope !6
  store <8 x float> %wide.load15.9, ptr %87, align 32, !alias.scope !6
  store <8 x float> %wide.load16.9, ptr %88, align 64, !alias.scope !6
  store <8 x float> %wide.load17.9, ptr %89, align 32, !alias.scope !6
  %90 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 320
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 32
  %92 = getelementptr inbounds nuw i8, ptr %90, i64 64
  %93 = getelementptr inbounds nuw i8, ptr %90, i64 96
  %wide.load.10 = load <8 x float>, ptr %90, align 64, !invariant.load !1, !noalias !6
  %wide.load15.10 = load <8 x float>, ptr %91, align 32, !invariant.load !1, !noalias !6
  %wide.load16.10 = load <8 x float>, ptr %92, align 64, !invariant.load !1, !noalias !6
  %wide.load17.10 = load <8 x float>, ptr %93, align 32, !invariant.load !1, !noalias !6
  %94 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 320
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 32
  %96 = getelementptr inbounds nuw i8, ptr %94, i64 64
  %97 = getelementptr inbounds nuw i8, ptr %94, i64 96
  store <8 x float> %wide.load.10, ptr %94, align 64, !alias.scope !6
  store <8 x float> %wide.load15.10, ptr %95, align 32, !alias.scope !6
  store <8 x float> %wide.load16.10, ptr %96, align 64, !alias.scope !6
  store <8 x float> %wide.load17.10, ptr %97, align 32, !alias.scope !6
  %98 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 352
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 32
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 64
  %101 = getelementptr inbounds nuw i8, ptr %98, i64 96
  %wide.load.11 = load <8 x float>, ptr %98, align 64, !invariant.load !1, !noalias !6
  %wide.load15.11 = load <8 x float>, ptr %99, align 32, !invariant.load !1, !noalias !6
  %wide.load16.11 = load <8 x float>, ptr %100, align 64, !invariant.load !1, !noalias !6
  %wide.load17.11 = load <8 x float>, ptr %101, align 32, !invariant.load !1, !noalias !6
  %102 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 352
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 32
  %104 = getelementptr inbounds nuw i8, ptr %102, i64 64
  %105 = getelementptr inbounds nuw i8, ptr %102, i64 96
  store <8 x float> %wide.load.11, ptr %102, align 64, !alias.scope !6
  store <8 x float> %wide.load15.11, ptr %103, align 32, !alias.scope !6
  store <8 x float> %wide.load16.11, ptr %104, align 64, !alias.scope !6
  store <8 x float> %wide.load17.11, ptr %105, align 32, !alias.scope !6
  %106 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 384
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 32
  %108 = getelementptr inbounds nuw i8, ptr %106, i64 64
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 96
  %wide.load.12 = load <8 x float>, ptr %106, align 64, !invariant.load !1, !noalias !6
  %wide.load15.12 = load <8 x float>, ptr %107, align 32, !invariant.load !1, !noalias !6
  %wide.load16.12 = load <8 x float>, ptr %108, align 64, !invariant.load !1, !noalias !6
  %wide.load17.12 = load <8 x float>, ptr %109, align 32, !invariant.load !1, !noalias !6
  %110 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 384
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 32
  %112 = getelementptr inbounds nuw i8, ptr %110, i64 64
  %113 = getelementptr inbounds nuw i8, ptr %110, i64 96
  store <8 x float> %wide.load.12, ptr %110, align 64, !alias.scope !6
  store <8 x float> %wide.load15.12, ptr %111, align 32, !alias.scope !6
  store <8 x float> %wide.load16.12, ptr %112, align 64, !alias.scope !6
  store <8 x float> %wide.load17.12, ptr %113, align 32, !alias.scope !6
  %114 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 416
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 32
  %116 = getelementptr inbounds nuw i8, ptr %114, i64 64
  %117 = getelementptr inbounds nuw i8, ptr %114, i64 96
  %wide.load.13 = load <8 x float>, ptr %114, align 64, !invariant.load !1, !noalias !6
  %wide.load15.13 = load <8 x float>, ptr %115, align 32, !invariant.load !1, !noalias !6
  %wide.load16.13 = load <8 x float>, ptr %116, align 64, !invariant.load !1, !noalias !6
  %wide.load17.13 = load <8 x float>, ptr %117, align 32, !invariant.load !1, !noalias !6
  %118 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 416
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 32
  %120 = getelementptr inbounds nuw i8, ptr %118, i64 64
  %121 = getelementptr inbounds nuw i8, ptr %118, i64 96
  store <8 x float> %wide.load.13, ptr %118, align 64, !alias.scope !6
  store <8 x float> %wide.load15.13, ptr %119, align 32, !alias.scope !6
  store <8 x float> %wide.load16.13, ptr %120, align 64, !alias.scope !6
  store <8 x float> %wide.load17.13, ptr %121, align 32, !alias.scope !6
  %122 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 448
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 32
  %124 = getelementptr inbounds nuw i8, ptr %122, i64 64
  %125 = getelementptr inbounds nuw i8, ptr %122, i64 96
  %wide.load.14 = load <8 x float>, ptr %122, align 64, !invariant.load !1, !noalias !6
  %wide.load15.14 = load <8 x float>, ptr %123, align 32, !invariant.load !1, !noalias !6
  %wide.load16.14 = load <8 x float>, ptr %124, align 64, !invariant.load !1, !noalias !6
  %wide.load17.14 = load <8 x float>, ptr %125, align 32, !invariant.load !1, !noalias !6
  %126 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 448
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 32
  %128 = getelementptr inbounds nuw i8, ptr %126, i64 64
  %129 = getelementptr inbounds nuw i8, ptr %126, i64 96
  store <8 x float> %wide.load.14, ptr %126, align 64, !alias.scope !6
  store <8 x float> %wide.load15.14, ptr %127, align 32, !alias.scope !6
  store <8 x float> %wide.load16.14, ptr %128, align 64, !alias.scope !6
  store <8 x float> %wide.load17.14, ptr %129, align 32, !alias.scope !6
  %130 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 480
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 32
  %132 = getelementptr inbounds nuw i8, ptr %130, i64 64
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 96
  %wide.load.15 = load <8 x float>, ptr %130, align 64, !invariant.load !1, !noalias !6
  %wide.load15.15 = load <8 x float>, ptr %131, align 32, !invariant.load !1, !noalias !6
  %wide.load16.15 = load <8 x float>, ptr %132, align 64, !invariant.load !1, !noalias !6
  %wide.load17.15 = load <8 x float>, ptr %133, align 32, !invariant.load !1, !noalias !6
  %134 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 480
  %135 = getelementptr inbounds nuw i8, ptr %134, i64 32
  %136 = getelementptr inbounds nuw i8, ptr %134, i64 64
  %137 = getelementptr inbounds nuw i8, ptr %134, i64 96
  store <8 x float> %wide.load.15, ptr %134, align 64, !alias.scope !6
  store <8 x float> %wide.load15.15, ptr %135, align 32, !alias.scope !6
  store <8 x float> %wide.load16.15, ptr %136, align 64, !alias.scope !6
  store <8 x float> %wide.load17.15, ptr %137, align 32, !alias.scope !6
  %138 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 512
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 32
  %140 = getelementptr inbounds nuw i8, ptr %138, i64 64
  %141 = getelementptr inbounds nuw i8, ptr %138, i64 96
  %wide.load.16 = load <8 x float>, ptr %138, align 64, !invariant.load !1, !noalias !6
  %wide.load15.16 = load <8 x float>, ptr %139, align 32, !invariant.load !1, !noalias !6
  %wide.load16.16 = load <8 x float>, ptr %140, align 64, !invariant.load !1, !noalias !6
  %wide.load17.16 = load <8 x float>, ptr %141, align 32, !invariant.load !1, !noalias !6
  %142 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 512
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 32
  %144 = getelementptr inbounds nuw i8, ptr %142, i64 64
  %145 = getelementptr inbounds nuw i8, ptr %142, i64 96
  store <8 x float> %wide.load.16, ptr %142, align 64, !alias.scope !6
  store <8 x float> %wide.load15.16, ptr %143, align 32, !alias.scope !6
  store <8 x float> %wide.load16.16, ptr %144, align 64, !alias.scope !6
  store <8 x float> %wide.load17.16, ptr %145, align 32, !alias.scope !6
  %146 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 544
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 32
  %148 = getelementptr inbounds nuw i8, ptr %146, i64 64
  %149 = getelementptr inbounds nuw i8, ptr %146, i64 96
  %wide.load.17 = load <8 x float>, ptr %146, align 64, !invariant.load !1, !noalias !6
  %wide.load15.17 = load <8 x float>, ptr %147, align 32, !invariant.load !1, !noalias !6
  %wide.load16.17 = load <8 x float>, ptr %148, align 64, !invariant.load !1, !noalias !6
  %wide.load17.17 = load <8 x float>, ptr %149, align 32, !invariant.load !1, !noalias !6
  %150 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 544
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 32
  %152 = getelementptr inbounds nuw i8, ptr %150, i64 64
  %153 = getelementptr inbounds nuw i8, ptr %150, i64 96
  store <8 x float> %wide.load.17, ptr %150, align 64, !alias.scope !6
  store <8 x float> %wide.load15.17, ptr %151, align 32, !alias.scope !6
  store <8 x float> %wide.load16.17, ptr %152, align 64, !alias.scope !6
  store <8 x float> %wide.load17.17, ptr %153, align 32, !alias.scope !6
  %154 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 576
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 32
  %156 = getelementptr inbounds nuw i8, ptr %154, i64 64
  %157 = getelementptr inbounds nuw i8, ptr %154, i64 96
  %wide.load.18 = load <8 x float>, ptr %154, align 64, !invariant.load !1, !noalias !6
  %wide.load15.18 = load <8 x float>, ptr %155, align 32, !invariant.load !1, !noalias !6
  %wide.load16.18 = load <8 x float>, ptr %156, align 64, !invariant.load !1, !noalias !6
  %wide.load17.18 = load <8 x float>, ptr %157, align 32, !invariant.load !1, !noalias !6
  %158 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 576
  %159 = getelementptr inbounds nuw i8, ptr %158, i64 32
  %160 = getelementptr inbounds nuw i8, ptr %158, i64 64
  %161 = getelementptr inbounds nuw i8, ptr %158, i64 96
  store <8 x float> %wide.load.18, ptr %158, align 64, !alias.scope !6
  store <8 x float> %wide.load15.18, ptr %159, align 32, !alias.scope !6
  store <8 x float> %wide.load16.18, ptr %160, align 64, !alias.scope !6
  store <8 x float> %wide.load17.18, ptr %161, align 32, !alias.scope !6
  %162 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 608
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 32
  %164 = getelementptr inbounds nuw i8, ptr %162, i64 64
  %165 = getelementptr inbounds nuw i8, ptr %162, i64 96
  %wide.load.19 = load <8 x float>, ptr %162, align 64, !invariant.load !1, !noalias !6
  %wide.load15.19 = load <8 x float>, ptr %163, align 32, !invariant.load !1, !noalias !6
  %wide.load16.19 = load <8 x float>, ptr %164, align 64, !invariant.load !1, !noalias !6
  %wide.load17.19 = load <8 x float>, ptr %165, align 32, !invariant.load !1, !noalias !6
  %166 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 608
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 32
  %168 = getelementptr inbounds nuw i8, ptr %166, i64 64
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 96
  store <8 x float> %wide.load.19, ptr %166, align 64, !alias.scope !6
  store <8 x float> %wide.load15.19, ptr %167, align 32, !alias.scope !6
  store <8 x float> %wide.load16.19, ptr %168, align 64, !alias.scope !6
  store <8 x float> %wide.load17.19, ptr %169, align 32, !alias.scope !6
  %170 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 640
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 32
  %172 = getelementptr inbounds nuw i8, ptr %170, i64 64
  %173 = getelementptr inbounds nuw i8, ptr %170, i64 96
  %wide.load.20 = load <8 x float>, ptr %170, align 64, !invariant.load !1, !noalias !6
  %wide.load15.20 = load <8 x float>, ptr %171, align 32, !invariant.load !1, !noalias !6
  %wide.load16.20 = load <8 x float>, ptr %172, align 64, !invariant.load !1, !noalias !6
  %wide.load17.20 = load <8 x float>, ptr %173, align 32, !invariant.load !1, !noalias !6
  %174 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 640
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 32
  %176 = getelementptr inbounds nuw i8, ptr %174, i64 64
  %177 = getelementptr inbounds nuw i8, ptr %174, i64 96
  store <8 x float> %wide.load.20, ptr %174, align 64, !alias.scope !6
  store <8 x float> %wide.load15.20, ptr %175, align 32, !alias.scope !6
  store <8 x float> %wide.load16.20, ptr %176, align 64, !alias.scope !6
  store <8 x float> %wide.load17.20, ptr %177, align 32, !alias.scope !6
  %178 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 672
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 32
  %180 = getelementptr inbounds nuw i8, ptr %178, i64 64
  %181 = getelementptr inbounds nuw i8, ptr %178, i64 96
  %wide.load.21 = load <8 x float>, ptr %178, align 64, !invariant.load !1, !noalias !6
  %wide.load15.21 = load <8 x float>, ptr %179, align 32, !invariant.load !1, !noalias !6
  %wide.load16.21 = load <8 x float>, ptr %180, align 64, !invariant.load !1, !noalias !6
  %wide.load17.21 = load <8 x float>, ptr %181, align 32, !invariant.load !1, !noalias !6
  %182 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 672
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 32
  %184 = getelementptr inbounds nuw i8, ptr %182, i64 64
  %185 = getelementptr inbounds nuw i8, ptr %182, i64 96
  store <8 x float> %wide.load.21, ptr %182, align 64, !alias.scope !6
  store <8 x float> %wide.load15.21, ptr %183, align 32, !alias.scope !6
  store <8 x float> %wide.load16.21, ptr %184, align 64, !alias.scope !6
  store <8 x float> %wide.load17.21, ptr %185, align 32, !alias.scope !6
  %186 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 704
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 32
  %188 = getelementptr inbounds nuw i8, ptr %186, i64 64
  %189 = getelementptr inbounds nuw i8, ptr %186, i64 96
  %wide.load.22 = load <8 x float>, ptr %186, align 64, !invariant.load !1, !noalias !6
  %wide.load15.22 = load <8 x float>, ptr %187, align 32, !invariant.load !1, !noalias !6
  %wide.load16.22 = load <8 x float>, ptr %188, align 64, !invariant.load !1, !noalias !6
  %wide.load17.22 = load <8 x float>, ptr %189, align 32, !invariant.load !1, !noalias !6
  %190 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 704
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 32
  %192 = getelementptr inbounds nuw i8, ptr %190, i64 64
  %193 = getelementptr inbounds nuw i8, ptr %190, i64 96
  store <8 x float> %wide.load.22, ptr %190, align 64, !alias.scope !6
  store <8 x float> %wide.load15.22, ptr %191, align 32, !alias.scope !6
  store <8 x float> %wide.load16.22, ptr %192, align 64, !alias.scope !6
  store <8 x float> %wide.load17.22, ptr %193, align 32, !alias.scope !6
  %194 = getelementptr inbounds nuw [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %9, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 736
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 32
  %196 = getelementptr inbounds nuw i8, ptr %194, i64 64
  %197 = getelementptr inbounds nuw i8, ptr %194, i64 96
  %wide.load.23 = load <8 x float>, ptr %194, align 64, !invariant.load !1, !noalias !6
  %wide.load15.23 = load <8 x float>, ptr %195, align 32, !invariant.load !1, !noalias !6
  %wide.load16.23 = load <8 x float>, ptr %196, align 64, !invariant.load !1, !noalias !6
  %wide.load17.23 = load <8 x float>, ptr %197, align 32, !invariant.load !1, !noalias !6
  %198 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, i64 736
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 32
  %200 = getelementptr inbounds nuw i8, ptr %198, i64 64
  %201 = getelementptr inbounds nuw i8, ptr %198, i64 96
  store <8 x float> %wide.load.23, ptr %198, align 64, !alias.scope !6
  store <8 x float> %wide.load15.23, ptr %199, align 32, !alias.scope !6
  store <8 x float> %wide.load16.23, ptr %200, align 64, !alias.scope !6
  store <8 x float> %wide.load17.23, ptr %201, align 32, !alias.scope !6
  %invar.inc5.us = add nuw nsw i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03.us, 1
  %exitcond11 = icmp eq i64 %invar.inc5.us, 2048
  br i1 %exitcond11, label %select_bitcast_fusion.2.clone.loop_exit.dim.1, label %vector.ph, !llvm.loop !9

vector.ph19:                                      ; preds = %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader, %vector.ph19
  %select_bitcast_fusion.2.clone.invar_address.dim.1.03 = phi i64 [ %invar.inc5, %vector.ph19 ], [ 0, %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader ]
  %202 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 0
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 32
  %204 = getelementptr inbounds nuw i8, ptr %202, i64 64
  %205 = getelementptr inbounds nuw i8, ptr %202, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %202, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %203, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %204, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %205, align 32, !alias.scope !6
  %206 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 32
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 32
  %208 = getelementptr inbounds nuw i8, ptr %206, i64 64
  %209 = getelementptr inbounds nuw i8, ptr %206, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %206, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %207, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %208, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %209, align 32, !alias.scope !6
  %210 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 64
  %211 = getelementptr inbounds nuw i8, ptr %210, i64 32
  %212 = getelementptr inbounds nuw i8, ptr %210, i64 64
  %213 = getelementptr inbounds nuw i8, ptr %210, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %210, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %211, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %212, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %213, align 32, !alias.scope !6
  %214 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 96
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 32
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 64
  %217 = getelementptr inbounds nuw i8, ptr %214, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %214, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %215, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %216, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %217, align 32, !alias.scope !6
  %218 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 128
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 32
  %220 = getelementptr inbounds nuw i8, ptr %218, i64 64
  %221 = getelementptr inbounds nuw i8, ptr %218, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %218, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %219, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %220, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %221, align 32, !alias.scope !6
  %222 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 160
  %223 = getelementptr inbounds nuw i8, ptr %222, i64 32
  %224 = getelementptr inbounds nuw i8, ptr %222, i64 64
  %225 = getelementptr inbounds nuw i8, ptr %222, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %222, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %223, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %224, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %225, align 32, !alias.scope !6
  %226 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 192
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 32
  %228 = getelementptr inbounds nuw i8, ptr %226, i64 64
  %229 = getelementptr inbounds nuw i8, ptr %226, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %226, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %227, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %228, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %229, align 32, !alias.scope !6
  %230 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 224
  %231 = getelementptr inbounds nuw i8, ptr %230, i64 32
  %232 = getelementptr inbounds nuw i8, ptr %230, i64 64
  %233 = getelementptr inbounds nuw i8, ptr %230, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %230, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %231, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %232, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %233, align 32, !alias.scope !6
  %234 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 256
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 32
  %236 = getelementptr inbounds nuw i8, ptr %234, i64 64
  %237 = getelementptr inbounds nuw i8, ptr %234, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %234, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %235, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %236, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %237, align 32, !alias.scope !6
  %238 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 288
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 32
  %240 = getelementptr inbounds nuw i8, ptr %238, i64 64
  %241 = getelementptr inbounds nuw i8, ptr %238, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %238, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %239, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %240, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %241, align 32, !alias.scope !6
  %242 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 320
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 32
  %244 = getelementptr inbounds nuw i8, ptr %242, i64 64
  %245 = getelementptr inbounds nuw i8, ptr %242, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %242, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %243, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %244, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %245, align 32, !alias.scope !6
  %246 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 352
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 32
  %248 = getelementptr inbounds nuw i8, ptr %246, i64 64
  %249 = getelementptr inbounds nuw i8, ptr %246, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %246, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %247, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %248, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %249, align 32, !alias.scope !6
  %250 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 384
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 32
  %252 = getelementptr inbounds nuw i8, ptr %250, i64 64
  %253 = getelementptr inbounds nuw i8, ptr %250, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %250, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %251, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %252, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %253, align 32, !alias.scope !6
  %254 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 416
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 32
  %256 = getelementptr inbounds nuw i8, ptr %254, i64 64
  %257 = getelementptr inbounds nuw i8, ptr %254, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %254, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %255, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %256, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %257, align 32, !alias.scope !6
  %258 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 448
  %259 = getelementptr inbounds nuw i8, ptr %258, i64 32
  %260 = getelementptr inbounds nuw i8, ptr %258, i64 64
  %261 = getelementptr inbounds nuw i8, ptr %258, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %258, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %259, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %260, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %261, align 32, !alias.scope !6
  %262 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 480
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 32
  %264 = getelementptr inbounds nuw i8, ptr %262, i64 64
  %265 = getelementptr inbounds nuw i8, ptr %262, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %262, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %263, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %264, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %265, align 32, !alias.scope !6
  %266 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 512
  %267 = getelementptr inbounds nuw i8, ptr %266, i64 32
  %268 = getelementptr inbounds nuw i8, ptr %266, i64 64
  %269 = getelementptr inbounds nuw i8, ptr %266, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %266, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %267, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %268, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %269, align 32, !alias.scope !6
  %270 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 544
  %271 = getelementptr inbounds nuw i8, ptr %270, i64 32
  %272 = getelementptr inbounds nuw i8, ptr %270, i64 64
  %273 = getelementptr inbounds nuw i8, ptr %270, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %270, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %271, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %272, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %273, align 32, !alias.scope !6
  %274 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 576
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 32
  %276 = getelementptr inbounds nuw i8, ptr %274, i64 64
  %277 = getelementptr inbounds nuw i8, ptr %274, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %274, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %275, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %276, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %277, align 32, !alias.scope !6
  %278 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 608
  %279 = getelementptr inbounds nuw i8, ptr %278, i64 32
  %280 = getelementptr inbounds nuw i8, ptr %278, i64 64
  %281 = getelementptr inbounds nuw i8, ptr %278, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %278, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %279, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %280, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %281, align 32, !alias.scope !6
  %282 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 640
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 32
  %284 = getelementptr inbounds nuw i8, ptr %282, i64 64
  %285 = getelementptr inbounds nuw i8, ptr %282, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %282, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %283, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %284, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %285, align 32, !alias.scope !6
  %286 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 672
  %287 = getelementptr inbounds nuw i8, ptr %286, i64 32
  %288 = getelementptr inbounds nuw i8, ptr %286, i64 64
  %289 = getelementptr inbounds nuw i8, ptr %286, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %286, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %287, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %288, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %289, align 32, !alias.scope !6
  %290 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 704
  %291 = getelementptr inbounds nuw i8, ptr %290, i64 32
  %292 = getelementptr inbounds nuw i8, ptr %290, i64 64
  %293 = getelementptr inbounds nuw i8, ptr %290, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %290, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %291, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %292, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %293, align 32, !alias.scope !6
  %294 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, i64 736
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 32
  %296 = getelementptr inbounds nuw i8, ptr %294, i64 64
  %297 = getelementptr inbounds nuw i8, ptr %294, i64 96
  store <8 x float> splat (float 0x7FF8000000000000), ptr %294, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %295, align 32, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %296, align 64, !alias.scope !6
  store <8 x float> splat (float 0x7FF8000000000000), ptr %297, align 32, !alias.scope !6
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.2.clone.invar_address.dim.1.03, 1
  %exitcond8 = icmp eq i64 %invar.inc5, 2048
  br i1 %exitcond8, label %select_bitcast_fusion.2.clone.loop_exit.dim.1, label %vector.ph19, !llvm.loop !9

select_bitcast_fusion.2.clone.loop_exit.dim.1:    ; preds = %vector.ph19, %vector.ph
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.2.clone.invar_address.dim.0.05, 1
  %exitcond12.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond12.not, label %return, label %select_bitcast_fusion.2.clone.loop_header.dim.1.preheader, !llvm.loop !11

return:                                           ; preds = %select_bitcast_fusion.2.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @subtract_exponential_fusion(ptr readonly captures(none) %0) local_unnamed_addr #0 {
subtract_exponential_fusion.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %subtract_exponential_fusion.loop_body.dim.0.critedge
  %index = phi i64 [ 0, %subtract_exponential_fusion.loop_body.dim.0.critedge ], [ %index.next, %vector.body ]
  %1 = or disjoint i64 %index, 1
  %2 = or disjoint i64 %index, 2
  %3 = or disjoint i64 %index, 3
  %4 = or disjoint i64 %index, 4
  %5 = or disjoint i64 %index, 5
  %6 = or disjoint i64 %index, 6
  %7 = or disjoint i64 %index, 7
  %8 = getelementptr inbounds nuw [1 x [64 x float]], ptr %arg0, i64 0, i64 0, i64 %index
  %wide.load = load <8 x float>, ptr %8, align 32, !invariant.load !1, !noalias !14
  %9 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 0
  %10 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 0
  %11 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 0
  %12 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 0
  %13 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 0
  %14 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 0
  %15 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 0
  %16 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 0
  %17 = load float, ptr %9, align 64, !invariant.load !1, !noalias !14
  %18 = load float, ptr %10, align 64, !invariant.load !1, !noalias !14
  %19 = load float, ptr %11, align 64, !invariant.load !1, !noalias !14
  %20 = load float, ptr %12, align 64, !invariant.load !1, !noalias !14
  %21 = load float, ptr %13, align 64, !invariant.load !1, !noalias !14
  %22 = load float, ptr %14, align 64, !invariant.load !1, !noalias !14
  %23 = load float, ptr %15, align 64, !invariant.load !1, !noalias !14
  %24 = load float, ptr %16, align 64, !invariant.load !1, !noalias !14
  %25 = insertelement <8 x float> poison, float %17, i64 0
  %26 = insertelement <8 x float> %25, float %18, i64 1
  %27 = insertelement <8 x float> %26, float %19, i64 2
  %28 = insertelement <8 x float> %27, float %20, i64 3
  %29 = insertelement <8 x float> %28, float %21, i64 4
  %30 = insertelement <8 x float> %29, float %22, i64 5
  %31 = insertelement <8 x float> %30, float %23, i64 6
  %32 = insertelement <8 x float> %31, float %24, i64 7
  %33 = fsub <8 x float> %32, %wide.load
  %34 = fcmp uge <8 x float> %33, splat (float 0xC055F33340000000)
  %35 = select <8 x i1> %34, <8 x float> %33, <8 x float> splat (float 0xC055F33340000000)
  %36 = fcmp ule <8 x float> %35, splat (float 0x4056333340000000)
  %37 = select <8 x i1> %36, <8 x float> %35, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i117 = fmul <8 x float> %37, splat (float 0x3FF7154760000000)
  %exp_f321.i118 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i117
  %38 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i118)
  %39 = fcmp uge <8 x float> %38, splat (float -1.270000e+02)
  %40 = select <8 x i1> %39, <8 x float> %38, <8 x float> splat (float -1.270000e+02)
  %41 = fcmp ule <8 x float> %40, splat (float 1.270000e+02)
  %42 = select <8 x i1> %41, <8 x float> %40, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i119 = fmul <8 x float> splat (float 0x3FE6300000000000), %42
  %43 = fsub <8 x float> %37, %exp_f322.i119
  %exp_f323.i120 = fmul <8 x float> splat (float 0xBF2BD01060000000), %42
  %44 = fsub <8 x float> %43, %exp_f323.i120
  %exp_f324.i121 = fmul <8 x float> %44, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i122 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i121
  %exp_f326.i123 = fmul <8 x float> %exp_f325.i122, %44
  %exp_f327.i124 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i123
  %exp_f328.i125 = fmul <8 x float> %exp_f327.i124, %44
  %exp_f329.i126 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i125
  %exp_f3210.i127 = fmul <8 x float> %exp_f329.i126, %44
  %exp_f3211.i128 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i127
  %exp_f3212.i129 = fmul <8 x float> %exp_f3211.i128, %44
  %exp_f3213.i130 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i129
  %exp_f3214.i131 = fmul <8 x float> %44, %44
  %exp_f3215.i132 = fmul <8 x float> %exp_f3213.i130, %exp_f3214.i131
  %exp_f3216.i133 = fadd <8 x float> %44, %exp_f3215.i132
  %exp_f3217.i134 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i133
  %45 = fptosi <8 x float> %42 to <8 x i32>
  %46 = add <8 x i32> %45, splat (i32 127)
  %47 = shl <8 x i32> %46, splat (i32 23)
  %48 = bitcast <8 x i32> %47 to <8 x float>
  %exp_f3218.i135 = fmul <8 x float> %exp_f3217.i134, %48
  %49 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %index, i64 0
  %50 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 1
  %51 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 1
  %52 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 1
  %53 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 1
  %54 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 1
  %55 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 1
  %56 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 1
  %57 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 1
  %58 = load float, ptr %50, align 4, !invariant.load !1, !noalias !14
  %59 = load float, ptr %51, align 4, !invariant.load !1, !noalias !14
  %60 = load float, ptr %52, align 4, !invariant.load !1, !noalias !14
  %61 = load float, ptr %53, align 4, !invariant.load !1, !noalias !14
  %62 = load float, ptr %54, align 4, !invariant.load !1, !noalias !14
  %63 = load float, ptr %55, align 4, !invariant.load !1, !noalias !14
  %64 = load float, ptr %56, align 4, !invariant.load !1, !noalias !14
  %65 = load float, ptr %57, align 4, !invariant.load !1, !noalias !14
  %66 = insertelement <8 x float> poison, float %58, i64 0
  %67 = insertelement <8 x float> %66, float %59, i64 1
  %68 = insertelement <8 x float> %67, float %60, i64 2
  %69 = insertelement <8 x float> %68, float %61, i64 3
  %70 = insertelement <8 x float> %69, float %62, i64 4
  %71 = insertelement <8 x float> %70, float %63, i64 5
  %72 = insertelement <8 x float> %71, float %64, i64 6
  %73 = insertelement <8 x float> %72, float %65, i64 7
  %74 = fsub <8 x float> %73, %wide.load
  %75 = fcmp uge <8 x float> %74, splat (float 0xC055F33340000000)
  %76 = select <8 x i1> %75, <8 x float> %74, <8 x float> splat (float 0xC055F33340000000)
  %77 = fcmp ule <8 x float> %76, splat (float 0x4056333340000000)
  %78 = select <8 x i1> %77, <8 x float> %76, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i98 = fmul <8 x float> %78, splat (float 0x3FF7154760000000)
  %exp_f321.i99 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i98
  %79 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i99)
  %80 = fcmp uge <8 x float> %79, splat (float -1.270000e+02)
  %81 = select <8 x i1> %80, <8 x float> %79, <8 x float> splat (float -1.270000e+02)
  %82 = fcmp ule <8 x float> %81, splat (float 1.270000e+02)
  %83 = select <8 x i1> %82, <8 x float> %81, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i100 = fmul <8 x float> splat (float 0x3FE6300000000000), %83
  %84 = fsub <8 x float> %78, %exp_f322.i100
  %exp_f323.i101 = fmul <8 x float> splat (float 0xBF2BD01060000000), %83
  %85 = fsub <8 x float> %84, %exp_f323.i101
  %exp_f324.i102 = fmul <8 x float> %85, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i103 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i102
  %exp_f326.i104 = fmul <8 x float> %exp_f325.i103, %85
  %exp_f327.i105 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i104
  %exp_f328.i106 = fmul <8 x float> %exp_f327.i105, %85
  %exp_f329.i107 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i106
  %exp_f3210.i108 = fmul <8 x float> %exp_f329.i107, %85
  %exp_f3211.i109 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i108
  %exp_f3212.i110 = fmul <8 x float> %exp_f3211.i109, %85
  %exp_f3213.i111 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i110
  %exp_f3214.i112 = fmul <8 x float> %85, %85
  %exp_f3215.i113 = fmul <8 x float> %exp_f3213.i111, %exp_f3214.i112
  %exp_f3216.i114 = fadd <8 x float> %85, %exp_f3215.i113
  %exp_f3217.i115 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i114
  %86 = fptosi <8 x float> %83 to <8 x i32>
  %87 = add <8 x i32> %86, splat (i32 127)
  %88 = shl <8 x i32> %87, splat (i32 23)
  %89 = bitcast <8 x i32> %88 to <8 x float>
  %exp_f3218.i116 = fmul <8 x float> %exp_f3217.i115, %89
  %90 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 2
  %91 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 2
  %92 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 2
  %93 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 2
  %94 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 2
  %95 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 2
  %96 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 2
  %97 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 2
  %98 = load float, ptr %90, align 8, !invariant.load !1, !noalias !14
  %99 = load float, ptr %91, align 8, !invariant.load !1, !noalias !14
  %100 = load float, ptr %92, align 8, !invariant.load !1, !noalias !14
  %101 = load float, ptr %93, align 8, !invariant.load !1, !noalias !14
  %102 = load float, ptr %94, align 8, !invariant.load !1, !noalias !14
  %103 = load float, ptr %95, align 8, !invariant.load !1, !noalias !14
  %104 = load float, ptr %96, align 8, !invariant.load !1, !noalias !14
  %105 = load float, ptr %97, align 8, !invariant.load !1, !noalias !14
  %106 = insertelement <8 x float> poison, float %98, i64 0
  %107 = insertelement <8 x float> %106, float %99, i64 1
  %108 = insertelement <8 x float> %107, float %100, i64 2
  %109 = insertelement <8 x float> %108, float %101, i64 3
  %110 = insertelement <8 x float> %109, float %102, i64 4
  %111 = insertelement <8 x float> %110, float %103, i64 5
  %112 = insertelement <8 x float> %111, float %104, i64 6
  %113 = insertelement <8 x float> %112, float %105, i64 7
  %114 = fsub <8 x float> %113, %wide.load
  %115 = fcmp uge <8 x float> %114, splat (float 0xC055F33340000000)
  %116 = select <8 x i1> %115, <8 x float> %114, <8 x float> splat (float 0xC055F33340000000)
  %117 = fcmp ule <8 x float> %116, splat (float 0x4056333340000000)
  %118 = select <8 x i1> %117, <8 x float> %116, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i79 = fmul <8 x float> %118, splat (float 0x3FF7154760000000)
  %exp_f321.i80 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i79
  %119 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i80)
  %120 = fcmp uge <8 x float> %119, splat (float -1.270000e+02)
  %121 = select <8 x i1> %120, <8 x float> %119, <8 x float> splat (float -1.270000e+02)
  %122 = fcmp ule <8 x float> %121, splat (float 1.270000e+02)
  %123 = select <8 x i1> %122, <8 x float> %121, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i81 = fmul <8 x float> splat (float 0x3FE6300000000000), %123
  %124 = fsub <8 x float> %118, %exp_f322.i81
  %exp_f323.i82 = fmul <8 x float> splat (float 0xBF2BD01060000000), %123
  %125 = fsub <8 x float> %124, %exp_f323.i82
  %exp_f324.i83 = fmul <8 x float> %125, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i84 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i83
  %exp_f326.i85 = fmul <8 x float> %exp_f325.i84, %125
  %exp_f327.i86 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i85
  %exp_f328.i87 = fmul <8 x float> %exp_f327.i86, %125
  %exp_f329.i88 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i87
  %exp_f3210.i89 = fmul <8 x float> %exp_f329.i88, %125
  %exp_f3211.i90 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i89
  %exp_f3212.i91 = fmul <8 x float> %exp_f3211.i90, %125
  %exp_f3213.i92 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i91
  %exp_f3214.i93 = fmul <8 x float> %125, %125
  %exp_f3215.i94 = fmul <8 x float> %exp_f3213.i92, %exp_f3214.i93
  %exp_f3216.i95 = fadd <8 x float> %125, %exp_f3215.i94
  %exp_f3217.i96 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i95
  %126 = fptosi <8 x float> %123 to <8 x i32>
  %127 = add <8 x i32> %126, splat (i32 127)
  %128 = shl <8 x i32> %127, splat (i32 23)
  %129 = bitcast <8 x i32> %128 to <8 x float>
  %exp_f3218.i97 = fmul <8 x float> %exp_f3217.i96, %129
  %130 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 3
  %131 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 3
  %132 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 3
  %133 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 3
  %134 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 3
  %135 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 3
  %136 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 3
  %137 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 3
  %138 = load float, ptr %130, align 4, !invariant.load !1, !noalias !14
  %139 = load float, ptr %131, align 4, !invariant.load !1, !noalias !14
  %140 = load float, ptr %132, align 4, !invariant.load !1, !noalias !14
  %141 = load float, ptr %133, align 4, !invariant.load !1, !noalias !14
  %142 = load float, ptr %134, align 4, !invariant.load !1, !noalias !14
  %143 = load float, ptr %135, align 4, !invariant.load !1, !noalias !14
  %144 = load float, ptr %136, align 4, !invariant.load !1, !noalias !14
  %145 = load float, ptr %137, align 4, !invariant.load !1, !noalias !14
  %146 = insertelement <8 x float> poison, float %138, i64 0
  %147 = insertelement <8 x float> %146, float %139, i64 1
  %148 = insertelement <8 x float> %147, float %140, i64 2
  %149 = insertelement <8 x float> %148, float %141, i64 3
  %150 = insertelement <8 x float> %149, float %142, i64 4
  %151 = insertelement <8 x float> %150, float %143, i64 5
  %152 = insertelement <8 x float> %151, float %144, i64 6
  %153 = insertelement <8 x float> %152, float %145, i64 7
  %154 = fsub <8 x float> %153, %wide.load
  %155 = fcmp uge <8 x float> %154, splat (float 0xC055F33340000000)
  %156 = select <8 x i1> %155, <8 x float> %154, <8 x float> splat (float 0xC055F33340000000)
  %157 = fcmp ule <8 x float> %156, splat (float 0x4056333340000000)
  %158 = select <8 x i1> %157, <8 x float> %156, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i60 = fmul <8 x float> %158, splat (float 0x3FF7154760000000)
  %exp_f321.i61 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i60
  %159 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i61)
  %160 = fcmp uge <8 x float> %159, splat (float -1.270000e+02)
  %161 = select <8 x i1> %160, <8 x float> %159, <8 x float> splat (float -1.270000e+02)
  %162 = fcmp ule <8 x float> %161, splat (float 1.270000e+02)
  %163 = select <8 x i1> %162, <8 x float> %161, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i62 = fmul <8 x float> splat (float 0x3FE6300000000000), %163
  %164 = fsub <8 x float> %158, %exp_f322.i62
  %exp_f323.i63 = fmul <8 x float> splat (float 0xBF2BD01060000000), %163
  %165 = fsub <8 x float> %164, %exp_f323.i63
  %exp_f324.i64 = fmul <8 x float> %165, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i65 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i64
  %exp_f326.i66 = fmul <8 x float> %exp_f325.i65, %165
  %exp_f327.i67 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i66
  %exp_f328.i68 = fmul <8 x float> %exp_f327.i67, %165
  %exp_f329.i69 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i68
  %exp_f3210.i70 = fmul <8 x float> %exp_f329.i69, %165
  %exp_f3211.i71 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i70
  %exp_f3212.i72 = fmul <8 x float> %exp_f3211.i71, %165
  %exp_f3213.i73 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i72
  %exp_f3214.i74 = fmul <8 x float> %165, %165
  %exp_f3215.i75 = fmul <8 x float> %exp_f3213.i73, %exp_f3214.i74
  %exp_f3216.i76 = fadd <8 x float> %165, %exp_f3215.i75
  %exp_f3217.i77 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i76
  %166 = fptosi <8 x float> %163 to <8 x i32>
  %167 = add <8 x i32> %166, splat (i32 127)
  %168 = shl <8 x i32> %167, splat (i32 23)
  %169 = bitcast <8 x i32> %168 to <8 x float>
  %exp_f3218.i78 = fmul <8 x float> %exp_f3217.i77, %169
  %170 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 4
  %171 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 4
  %172 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 4
  %173 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 4
  %174 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 4
  %175 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 4
  %176 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 4
  %177 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 4
  %178 = load float, ptr %170, align 16, !invariant.load !1, !noalias !14
  %179 = load float, ptr %171, align 16, !invariant.load !1, !noalias !14
  %180 = load float, ptr %172, align 16, !invariant.load !1, !noalias !14
  %181 = load float, ptr %173, align 16, !invariant.load !1, !noalias !14
  %182 = load float, ptr %174, align 16, !invariant.load !1, !noalias !14
  %183 = load float, ptr %175, align 16, !invariant.load !1, !noalias !14
  %184 = load float, ptr %176, align 16, !invariant.load !1, !noalias !14
  %185 = load float, ptr %177, align 16, !invariant.load !1, !noalias !14
  %186 = insertelement <8 x float> poison, float %178, i64 0
  %187 = insertelement <8 x float> %186, float %179, i64 1
  %188 = insertelement <8 x float> %187, float %180, i64 2
  %189 = insertelement <8 x float> %188, float %181, i64 3
  %190 = insertelement <8 x float> %189, float %182, i64 4
  %191 = insertelement <8 x float> %190, float %183, i64 5
  %192 = insertelement <8 x float> %191, float %184, i64 6
  %193 = insertelement <8 x float> %192, float %185, i64 7
  %194 = fsub <8 x float> %193, %wide.load
  %195 = fcmp uge <8 x float> %194, splat (float 0xC055F33340000000)
  %196 = select <8 x i1> %195, <8 x float> %194, <8 x float> splat (float 0xC055F33340000000)
  %197 = fcmp ule <8 x float> %196, splat (float 0x4056333340000000)
  %198 = select <8 x i1> %197, <8 x float> %196, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i41 = fmul <8 x float> %198, splat (float 0x3FF7154760000000)
  %exp_f321.i42 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i41
  %199 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i42)
  %200 = fcmp uge <8 x float> %199, splat (float -1.270000e+02)
  %201 = select <8 x i1> %200, <8 x float> %199, <8 x float> splat (float -1.270000e+02)
  %202 = fcmp ule <8 x float> %201, splat (float 1.270000e+02)
  %203 = select <8 x i1> %202, <8 x float> %201, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i43 = fmul <8 x float> splat (float 0x3FE6300000000000), %203
  %204 = fsub <8 x float> %198, %exp_f322.i43
  %exp_f323.i44 = fmul <8 x float> splat (float 0xBF2BD01060000000), %203
  %205 = fsub <8 x float> %204, %exp_f323.i44
  %exp_f324.i45 = fmul <8 x float> %205, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i46 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i45
  %exp_f326.i47 = fmul <8 x float> %exp_f325.i46, %205
  %exp_f327.i48 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i47
  %exp_f328.i49 = fmul <8 x float> %exp_f327.i48, %205
  %exp_f329.i50 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i49
  %exp_f3210.i51 = fmul <8 x float> %exp_f329.i50, %205
  %exp_f3211.i52 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i51
  %exp_f3212.i53 = fmul <8 x float> %exp_f3211.i52, %205
  %exp_f3213.i54 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i53
  %exp_f3214.i55 = fmul <8 x float> %205, %205
  %exp_f3215.i56 = fmul <8 x float> %exp_f3213.i54, %exp_f3214.i55
  %exp_f3216.i57 = fadd <8 x float> %205, %exp_f3215.i56
  %exp_f3217.i58 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i57
  %206 = fptosi <8 x float> %203 to <8 x i32>
  %207 = add <8 x i32> %206, splat (i32 127)
  %208 = shl <8 x i32> %207, splat (i32 23)
  %209 = bitcast <8 x i32> %208 to <8 x float>
  %exp_f3218.i59 = fmul <8 x float> %exp_f3217.i58, %209
  %210 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 5
  %211 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 5
  %212 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 5
  %213 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 5
  %214 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 5
  %215 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 5
  %216 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 5
  %217 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 5
  %218 = load float, ptr %210, align 4, !invariant.load !1, !noalias !14
  %219 = load float, ptr %211, align 4, !invariant.load !1, !noalias !14
  %220 = load float, ptr %212, align 4, !invariant.load !1, !noalias !14
  %221 = load float, ptr %213, align 4, !invariant.load !1, !noalias !14
  %222 = load float, ptr %214, align 4, !invariant.load !1, !noalias !14
  %223 = load float, ptr %215, align 4, !invariant.load !1, !noalias !14
  %224 = load float, ptr %216, align 4, !invariant.load !1, !noalias !14
  %225 = load float, ptr %217, align 4, !invariant.load !1, !noalias !14
  %226 = insertelement <8 x float> poison, float %218, i64 0
  %227 = insertelement <8 x float> %226, float %219, i64 1
  %228 = insertelement <8 x float> %227, float %220, i64 2
  %229 = insertelement <8 x float> %228, float %221, i64 3
  %230 = insertelement <8 x float> %229, float %222, i64 4
  %231 = insertelement <8 x float> %230, float %223, i64 5
  %232 = insertelement <8 x float> %231, float %224, i64 6
  %233 = insertelement <8 x float> %232, float %225, i64 7
  %234 = fsub <8 x float> %233, %wide.load
  %235 = fcmp uge <8 x float> %234, splat (float 0xC055F33340000000)
  %236 = select <8 x i1> %235, <8 x float> %234, <8 x float> splat (float 0xC055F33340000000)
  %237 = fcmp ule <8 x float> %236, splat (float 0x4056333340000000)
  %238 = select <8 x i1> %237, <8 x float> %236, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i22 = fmul <8 x float> %238, splat (float 0x3FF7154760000000)
  %exp_f321.i23 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i22
  %239 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i23)
  %240 = fcmp uge <8 x float> %239, splat (float -1.270000e+02)
  %241 = select <8 x i1> %240, <8 x float> %239, <8 x float> splat (float -1.270000e+02)
  %242 = fcmp ule <8 x float> %241, splat (float 1.270000e+02)
  %243 = select <8 x i1> %242, <8 x float> %241, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i24 = fmul <8 x float> splat (float 0x3FE6300000000000), %243
  %244 = fsub <8 x float> %238, %exp_f322.i24
  %exp_f323.i25 = fmul <8 x float> splat (float 0xBF2BD01060000000), %243
  %245 = fsub <8 x float> %244, %exp_f323.i25
  %exp_f324.i26 = fmul <8 x float> %245, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i27 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i26
  %exp_f326.i28 = fmul <8 x float> %exp_f325.i27, %245
  %exp_f327.i29 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i28
  %exp_f328.i30 = fmul <8 x float> %exp_f327.i29, %245
  %exp_f329.i31 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i30
  %exp_f3210.i32 = fmul <8 x float> %exp_f329.i31, %245
  %exp_f3211.i33 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i32
  %exp_f3212.i34 = fmul <8 x float> %exp_f3211.i33, %245
  %exp_f3213.i35 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i34
  %exp_f3214.i36 = fmul <8 x float> %245, %245
  %exp_f3215.i37 = fmul <8 x float> %exp_f3213.i35, %exp_f3214.i36
  %exp_f3216.i38 = fadd <8 x float> %245, %exp_f3215.i37
  %exp_f3217.i39 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i38
  %246 = fptosi <8 x float> %243 to <8 x i32>
  %247 = add <8 x i32> %246, splat (i32 127)
  %248 = shl <8 x i32> %247, splat (i32 23)
  %249 = bitcast <8 x i32> %248 to <8 x float>
  %exp_f3218.i40 = fmul <8 x float> %exp_f3217.i39, %249
  %250 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 6
  %251 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 6
  %252 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 6
  %253 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 6
  %254 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 6
  %255 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 6
  %256 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 6
  %257 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 6
  %258 = load float, ptr %250, align 8, !invariant.load !1, !noalias !14
  %259 = load float, ptr %251, align 8, !invariant.load !1, !noalias !14
  %260 = load float, ptr %252, align 8, !invariant.load !1, !noalias !14
  %261 = load float, ptr %253, align 8, !invariant.load !1, !noalias !14
  %262 = load float, ptr %254, align 8, !invariant.load !1, !noalias !14
  %263 = load float, ptr %255, align 8, !invariant.load !1, !noalias !14
  %264 = load float, ptr %256, align 8, !invariant.load !1, !noalias !14
  %265 = load float, ptr %257, align 8, !invariant.load !1, !noalias !14
  %266 = insertelement <8 x float> poison, float %258, i64 0
  %267 = insertelement <8 x float> %266, float %259, i64 1
  %268 = insertelement <8 x float> %267, float %260, i64 2
  %269 = insertelement <8 x float> %268, float %261, i64 3
  %270 = insertelement <8 x float> %269, float %262, i64 4
  %271 = insertelement <8 x float> %270, float %263, i64 5
  %272 = insertelement <8 x float> %271, float %264, i64 6
  %273 = insertelement <8 x float> %272, float %265, i64 7
  %274 = fsub <8 x float> %273, %wide.load
  %275 = fcmp uge <8 x float> %274, splat (float 0xC055F33340000000)
  %276 = select <8 x i1> %275, <8 x float> %274, <8 x float> splat (float 0xC055F33340000000)
  %277 = fcmp ule <8 x float> %276, splat (float 0x4056333340000000)
  %278 = select <8 x i1> %277, <8 x float> %276, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i3 = fmul <8 x float> %278, splat (float 0x3FF7154760000000)
  %exp_f321.i4 = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i3
  %279 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i4)
  %280 = fcmp uge <8 x float> %279, splat (float -1.270000e+02)
  %281 = select <8 x i1> %280, <8 x float> %279, <8 x float> splat (float -1.270000e+02)
  %282 = fcmp ule <8 x float> %281, splat (float 1.270000e+02)
  %283 = select <8 x i1> %282, <8 x float> %281, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i5 = fmul <8 x float> splat (float 0x3FE6300000000000), %283
  %284 = fsub <8 x float> %278, %exp_f322.i5
  %exp_f323.i6 = fmul <8 x float> splat (float 0xBF2BD01060000000), %283
  %285 = fsub <8 x float> %284, %exp_f323.i6
  %exp_f324.i7 = fmul <8 x float> %285, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i8 = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i7
  %exp_f326.i9 = fmul <8 x float> %exp_f325.i8, %285
  %exp_f327.i10 = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i9
  %exp_f328.i11 = fmul <8 x float> %exp_f327.i10, %285
  %exp_f329.i12 = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i11
  %exp_f3210.i13 = fmul <8 x float> %exp_f329.i12, %285
  %exp_f3211.i14 = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i13
  %exp_f3212.i15 = fmul <8 x float> %exp_f3211.i14, %285
  %exp_f3213.i16 = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i15
  %exp_f3214.i17 = fmul <8 x float> %285, %285
  %exp_f3215.i18 = fmul <8 x float> %exp_f3213.i16, %exp_f3214.i17
  %exp_f3216.i19 = fadd <8 x float> %285, %exp_f3215.i18
  %exp_f3217.i20 = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i19
  %286 = fptosi <8 x float> %283 to <8 x i32>
  %287 = add <8 x i32> %286, splat (i32 127)
  %288 = shl <8 x i32> %287, splat (i32 23)
  %289 = bitcast <8 x i32> %288 to <8 x float>
  %exp_f3218.i21 = fmul <8 x float> %exp_f3217.i20, %289
  %290 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %index, i64 7
  %291 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %1, i64 7
  %292 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %2, i64 7
  %293 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %3, i64 7
  %294 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %4, i64 7
  %295 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 7
  %296 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %6, i64 7
  %297 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg1, i64 0, i64 0, i64 %7, i64 7
  %298 = load float, ptr %290, align 4, !invariant.load !1, !noalias !14
  %299 = load float, ptr %291, align 4, !invariant.load !1, !noalias !14
  %300 = load float, ptr %292, align 4, !invariant.load !1, !noalias !14
  %301 = load float, ptr %293, align 4, !invariant.load !1, !noalias !14
  %302 = load float, ptr %294, align 4, !invariant.load !1, !noalias !14
  %303 = load float, ptr %295, align 4, !invariant.load !1, !noalias !14
  %304 = load float, ptr %296, align 4, !invariant.load !1, !noalias !14
  %305 = load float, ptr %297, align 4, !invariant.load !1, !noalias !14
  %306 = insertelement <8 x float> poison, float %298, i64 0
  %307 = insertelement <8 x float> %306, float %299, i64 1
  %308 = insertelement <8 x float> %307, float %300, i64 2
  %309 = insertelement <8 x float> %308, float %301, i64 3
  %310 = insertelement <8 x float> %309, float %302, i64 4
  %311 = insertelement <8 x float> %310, float %303, i64 5
  %312 = insertelement <8 x float> %311, float %304, i64 6
  %313 = insertelement <8 x float> %312, float %305, i64 7
  %314 = fsub <8 x float> %313, %wide.load
  %315 = fcmp uge <8 x float> %314, splat (float 0xC055F33340000000)
  %316 = select <8 x i1> %315, <8 x float> %314, <8 x float> splat (float 0xC055F33340000000)
  %317 = fcmp ule <8 x float> %316, splat (float 0x4056333340000000)
  %318 = select <8 x i1> %317, <8 x float> %316, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i = fmul <8 x float> %318, splat (float 0x3FF7154760000000)
  %exp_f321.i = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i
  %319 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i)
  %320 = fcmp uge <8 x float> %319, splat (float -1.270000e+02)
  %321 = select <8 x i1> %320, <8 x float> %319, <8 x float> splat (float -1.270000e+02)
  %322 = fcmp ule <8 x float> %321, splat (float 1.270000e+02)
  %323 = select <8 x i1> %322, <8 x float> %321, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i = fmul <8 x float> splat (float 0x3FE6300000000000), %323
  %324 = fsub <8 x float> %318, %exp_f322.i
  %exp_f323.i = fmul <8 x float> splat (float 0xBF2BD01060000000), %323
  %325 = fsub <8 x float> %324, %exp_f323.i
  %exp_f324.i = fmul <8 x float> %325, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i
  %exp_f326.i = fmul <8 x float> %exp_f325.i, %325
  %exp_f327.i = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i
  %exp_f328.i = fmul <8 x float> %exp_f327.i, %325
  %exp_f329.i = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i
  %exp_f3210.i = fmul <8 x float> %exp_f329.i, %325
  %exp_f3211.i = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i
  %exp_f3212.i = fmul <8 x float> %exp_f3211.i, %325
  %exp_f3213.i = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i
  %exp_f3214.i = fmul <8 x float> %325, %325
  %exp_f3215.i = fmul <8 x float> %exp_f3213.i, %exp_f3214.i
  %exp_f3216.i = fadd <8 x float> %325, %exp_f3215.i
  %exp_f3217.i = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i
  %326 = fptosi <8 x float> %323 to <8 x i32>
  %327 = add <8 x i32> %326, splat (i32 127)
  %328 = shl <8 x i32> %327, splat (i32 23)
  %329 = bitcast <8 x i32> %328 to <8 x float>
  %exp_f3218.i = fmul <8 x float> %exp_f3217.i, %329
  %330 = shufflevector <8 x float> %exp_f3218.i135, <8 x float> %exp_f3218.i116, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %331 = shufflevector <8 x float> %exp_f3218.i97, <8 x float> %exp_f3218.i78, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %332 = shufflevector <8 x float> %exp_f3218.i59, <8 x float> %exp_f3218.i40, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %333 = shufflevector <8 x float> %exp_f3218.i21, <8 x float> %exp_f3218.i, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15>
  %334 = shufflevector <16 x float> %330, <16 x float> %331, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  %335 = shufflevector <16 x float> %332, <16 x float> %333, <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31>
  %interleaved.vec = shufflevector <32 x float> %334, <32 x float> %335, <64 x i32> <i32 0, i32 8, i32 16, i32 24, i32 32, i32 40, i32 48, i32 56, i32 1, i32 9, i32 17, i32 25, i32 33, i32 41, i32 49, i32 57, i32 2, i32 10, i32 18, i32 26, i32 34, i32 42, i32 50, i32 58, i32 3, i32 11, i32 19, i32 27, i32 35, i32 43, i32 51, i32 59, i32 4, i32 12, i32 20, i32 28, i32 36, i32 44, i32 52, i32 60, i32 5, i32 13, i32 21, i32 29, i32 37, i32 45, i32 53, i32 61, i32 6, i32 14, i32 22, i32 30, i32 38, i32 46, i32 54, i32 62, i32 7, i32 15, i32 23, i32 31, i32 39, i32 47, i32 55, i32 63>
  store <64 x float> %interleaved.vec, ptr %49, align 64, !alias.scope !14
  %index.next = add nuw i64 %index, 8
  %336 = icmp eq i64 %index.next, 64
  br i1 %336, label %return, label %vector.body, !llvm.loop !17

return:                                           ; preds = %vector.body
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 19}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 32768}
!5 = !{i64 402653184}
!6 = !{!7}
!7 = !{!"result slice: {index:70, offset:9261023232, size:402653184}", !8}
!8 = !{!"XLA host kernel select_bitcast_fusion.2.clone AA domain"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !10}
!12 = !{i64 256}
!13 = !{i64 2048}
!14 = !{!15}
!15 = !{!"result slice: {index:70, offset:9664397312, size:2048}", !16}
!16 = !{!"XLA host kernel subtract_exponential_fusion AA domain"}
!17 = distinct !{!17, !10, !18, !19}
!18 = !{!"llvm.loop.isvectorized", i32 1}
!19 = !{!"llvm.loop.unroll.runtime.disable"}
