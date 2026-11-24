; ModuleID = '__compute_module_part_04'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@broadcast_bitcast_fusion.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 8]], [1 x [2 x i64]] [[2 x i64] [i64 8, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 24]], [1 x [2 x i64]] [[2 x i64] [i64 24, i64 32]]]
@__llvmsplit_unnamed.79 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.80 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.81 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.82 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.9.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @broadcast_bitcast_fusion.clone(ptr %0) #0 {
  %broadcast_bitcast_fusion.clone.invar_address.dim.2 = alloca i64, align 8
  %broadcast_bitcast_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %broadcast_bitcast_fusion.clone.invar_address.dim.0 = alloca i64, align 8
  %num_workgroups_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 0
  %num_workgroups = load ptr, ptr %num_workgroups_gep, align 8
  %num_workgroups_x_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 0
  %num_workgroups_y_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 1
  %num_workgroups_z_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 2
  %num_workgroups_x = load i64, ptr %num_workgroups_x_gep, align 4
  %num_workgroups_y = load i64, ptr %num_workgroups_y_gep, align 4
  %num_workgroups_z = load i64, ptr %num_workgroups_z_gep, align 4
  %workgroup_id_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 1
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 0
  %workgroup_id_y_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 1
  %workgroup_id_z_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 2
  %workgroup_id_x = load i64, ptr %workgroup_id_x_gep, align 4
  %workgroup_id_y = load i64, ptr %workgroup_id_y_gep, align 4
  %workgroup_id_z = load i64, ptr %workgroup_id_z_gep, align 4
  %args_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args = load ptr, ptr %args_gep, align 8
  %arg0_gep = getelementptr %XLA_CPU_KernelArg, ptr %args, i32 0, i32 0
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.0

broadcast_bitcast_fusion.clone.loop_header.dim.0: ; preds = %broadcast_bitcast_fusion.clone.loop_exit.dim.1, %1
  %broadcast_bitcast_fusion.clone.indvar.dim.0 = load i64, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %broadcast_bitcast_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %broadcast_bitcast_fusion.clone.loop_exit.dim.0, label %broadcast_bitcast_fusion.clone.loop_body.dim.0

broadcast_bitcast_fusion.clone.loop_body.dim.0:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.0
  store i64 0, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.1

broadcast_bitcast_fusion.clone.loop_header.dim.1: ; preds = %broadcast_bitcast_fusion.clone.loop_exit.dim.2, %broadcast_bitcast_fusion.clone.loop_body.dim.0
  %broadcast_bitcast_fusion.clone.indvar.dim.1 = load i64, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %broadcast_bitcast_fusion.clone.indvar.dim.1, 64
  br i1 %3, label %broadcast_bitcast_fusion.clone.loop_exit.dim.1, label %broadcast_bitcast_fusion.clone.loop_body.dim.1

broadcast_bitcast_fusion.clone.loop_body.dim.1:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.1
  store i64 0, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.2, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.2

broadcast_bitcast_fusion.clone.loop_header.dim.2: ; preds = %concatenate.4.merge, %broadcast_bitcast_fusion.clone.loop_body.dim.1
  %broadcast_bitcast_fusion.clone.indvar.dim.2 = load i64, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %broadcast_bitcast_fusion.clone.indvar.dim.2, 64
  br i1 %4, label %broadcast_bitcast_fusion.clone.loop_exit.dim.2, label %broadcast_bitcast_fusion.clone.loop_body.dim.2

broadcast_bitcast_fusion.clone.loop_body.dim.2:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.2
  %5 = mul nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.2, 1
  %6 = add nuw nsw i64 0, %5
  %7 = udiv i64 %6, 64
  %8 = mul nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.1, 1
  %9 = add nuw nsw i64 0, %8
  %10 = udiv i64 %9, 64
  %11 = mul nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.0, 1
  %12 = add nuw nsw i64 0, %11
  %13 = urem i64 %12, 8
  %14 = udiv i64 %12, 8
  %15 = udiv i64 %14, 4
  %16 = mul nuw nsw i64 %6, 1
  %17 = add nuw nsw i64 0, %16
  %18 = udiv i64 %17, 64
  %19 = mul nuw nsw i64 %9, 1
  %20 = add nuw nsw i64 0, %19
  %21 = mul nuw nsw i64 %14, 64
  %22 = add nuw nsw i64 %20, %21
  %23 = udiv i64 %22, 256
  br label %concatenate.pivot.128.

concat_index_from_operand_id0:                    ; preds = %concatenate.pivot.0.
  %24 = phi i64 [ 0, %concatenate.pivot.0. ]
  %25 = sub nsw i64 %22, %24
  %26 = add i64 %25, 0
  %27 = add i64 %17, 2304
  %28 = getelementptr inbounds [64 x [2560 x float]], ptr %arg0, i64 0, i64 %26, i64 %27
  %29 = load float, ptr %28, align 4, !invariant.load !1, !noalias !5
  br label %concatenate.4.merge

concat_index_from_operand_id1:                    ; preds = %concatenate.pivot.64.5
  %30 = phi i64 [ 64, %concatenate.pivot.64.5 ]
  %31 = sub nsw i64 %22, %30
  %32 = add i64 %31, 0
  %33 = add i64 %17, 2368
  %34 = getelementptr inbounds [64 x [2560 x float]], ptr %arg0, i64 0, i64 %32, i64 %33
  %35 = load float, ptr %34, align 4, !invariant.load !1, !noalias !5
  br label %concatenate.4.merge

concat_index_from_operand_id2:                    ; preds = %concatenate.pivot.128.6
  %36 = phi i64 [ 128, %concatenate.pivot.128.6 ]
  %37 = sub nsw i64 %22, %36
  %38 = add i64 %37, 0
  %39 = add i64 %17, 2432
  %40 = getelementptr inbounds [64 x [2560 x float]], ptr %arg0, i64 0, i64 %38, i64 %39
  %41 = load float, ptr %40, align 4, !invariant.load !1, !noalias !5
  br label %concatenate.4.merge

concat_index_from_operand_id3:                    ; preds = %concatenate.pivot.192.7
  %42 = phi i64 [ 192, %concatenate.pivot.192.7 ]
  %43 = sub nsw i64 %22, %42
  %44 = add i64 %43, 0
  %45 = add i64 %17, 2496
  %46 = getelementptr inbounds [64 x [2560 x float]], ptr %arg0, i64 0, i64 %44, i64 %45
  %47 = load float, ptr %46, align 4, !invariant.load !1, !noalias !5
  br label %concatenate.4.merge

concatenate.pivot.128.:                           ; preds = %broadcast_bitcast_fusion.clone.loop_body.dim.2
  %48 = icmp ult i64 %22, 128
  br i1 %48, label %concatenate.pivot.64., label %concatenate.pivot.192.

concatenate.pivot.64.:                            ; preds = %concatenate.pivot.128.
  %49 = icmp ult i64 %22, 64
  br i1 %49, label %concatenate.pivot.0., label %concatenate.pivot.64.5

concatenate.pivot.0.:                             ; preds = %concatenate.pivot.64.
  br label %concat_index_from_operand_id0

concatenate.pivot.64.5:                           ; preds = %concatenate.pivot.64.
  br label %concat_index_from_operand_id1

concatenate.pivot.192.:                           ; preds = %concatenate.pivot.128.
  %50 = icmp ult i64 %22, 192
  br i1 %50, label %concatenate.pivot.128.6, label %concatenate.pivot.192.7

concatenate.pivot.128.6:                          ; preds = %concatenate.pivot.192.
  br label %concat_index_from_operand_id2

concatenate.pivot.192.7:                          ; preds = %concatenate.pivot.192.
  br label %concat_index_from_operand_id3

concatenate.4.merge:                              ; preds = %concat_index_from_operand_id3, %concat_index_from_operand_id2, %concat_index_from_operand_id1, %concat_index_from_operand_id0
  %51 = phi float [ %29, %concat_index_from_operand_id0 ], [ %35, %concat_index_from_operand_id1 ], [ %41, %concat_index_from_operand_id2 ], [ %47, %concat_index_from_operand_id3 ]
  %52 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg1, i64 0, i64 %broadcast_bitcast_fusion.clone.indvar.dim.0, i64 %broadcast_bitcast_fusion.clone.indvar.dim.1, i64 %broadcast_bitcast_fusion.clone.indvar.dim.2
  store float %51, ptr %52, align 4, !alias.scope !5
  %invar.inc4 = add nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.2, 1
  store i64 %invar.inc4, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.2, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.2

broadcast_bitcast_fusion.clone.loop_exit.dim.2:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.2
  %invar.inc3 = add nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.1, !llvm.loop !8

broadcast_bitcast_fusion.clone.loop_exit.dim.1:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %broadcast_bitcast_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_bitcast_fusion.clone.loop_header.dim.0, !llvm.loop !10

broadcast_bitcast_fusion.clone.loop_exit.dim.0:   ; preds = %broadcast_bitcast_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %broadcast_bitcast_fusion.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.9.clone(ptr %0) #0 {
  %select_bitcast_fusion.9.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.9.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.9.clone.invar_address.dim.0 = alloca i64, align 8
  %num_workgroups_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 0
  %num_workgroups = load ptr, ptr %num_workgroups_gep, align 8
  %num_workgroups_x_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 0
  %num_workgroups_y_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 1
  %num_workgroups_z_gep = getelementptr inbounds nuw %XLA_CPU_NumWorkGroups, ptr %num_workgroups, i32 0, i32 2
  %num_workgroups_x = load i64, ptr %num_workgroups_x_gep, align 4
  %num_workgroups_y = load i64, ptr %num_workgroups_y_gep, align 4
  %num_workgroups_z = load i64, ptr %num_workgroups_z_gep, align 4
  %workgroup_id_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 1
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 0
  %workgroup_id_y_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 1
  %workgroup_id_z_gep = getelementptr inbounds nuw %XLA_CPU_WorkGroupId, ptr %workgroup_id, i32 0, i32 2
  %workgroup_id_x = load i64, ptr %workgroup_id_x_gep, align 4
  %workgroup_id_y = load i64, ptr %workgroup_id_y_gep, align 4
  %workgroup_id_z = load i64, ptr %workgroup_id_z_gep, align 4
  %args_gep = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args = load ptr, ptr %args_gep, align 8
  %arg0_gep = getelementptr %XLA_CPU_KernelArg, ptr %args, i32 0, i32 0
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.9.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.9.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.9.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.0

select_bitcast_fusion.9.clone.loop_header.dim.0:  ; preds = %select_bitcast_fusion.9.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.9.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.9.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.9.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.9.clone.loop_exit.dim.0, label %select_bitcast_fusion.9.clone.loop_body.dim.0

select_bitcast_fusion.9.clone.loop_body.dim.0:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.9.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.1

select_bitcast_fusion.9.clone.loop_header.dim.1:  ; preds = %select_bitcast_fusion.9.clone.loop_exit.dim.2, %select_bitcast_fusion.9.clone.loop_body.dim.0
  %select_bitcast_fusion.9.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.9.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.9.clone.indvar.dim.1, 768
  br i1 %3, label %select_bitcast_fusion.9.clone.loop_exit.dim.1, label %select_bitcast_fusion.9.clone.loop_body.dim.1

select_bitcast_fusion.9.clone.loop_body.dim.1:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.9.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.2

select_bitcast_fusion.9.clone.loop_header.dim.2:  ; preds = %select_bitcast_fusion.9.clone.loop_body.dim.2, %select_bitcast_fusion.9.clone.loop_body.dim.1
  %select_bitcast_fusion.9.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.9.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.9.clone.indvar.dim.2, 2048
  br i1 %4, label %select_bitcast_fusion.9.clone.loop_exit.dim.2, label %select_bitcast_fusion.9.clone.loop_body.dim.2

select_bitcast_fusion.9.clone.loop_body.dim.2:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.9.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 4
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !14
  %constant.500 = load i32, ptr @__llvmsplit_unnamed.81, align 4
  %8 = icmp slt i32 %7, %constant.500
  %9 = zext i1 %8 to i8
  %constant.499 = load i32, ptr @__llvmsplit_unnamed.80, align 4
  %10 = add i32 %7, %constant.499
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.500
  %14 = zext i1 %13 to i8
  %constant.498 = load i32, ptr @__llvmsplit_unnamed.82, align 4
  %15 = icmp sle i32 %12, %constant.498
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.9.clone.indvar.dim.1, i64 %select_bitcast_fusion.9.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !14
  %constant.497 = load float, ptr @__llvmsplit_unnamed.79, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.497
  %28 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.9.clone.indvar.dim.0, i64 %select_bitcast_fusion.9.clone.indvar.dim.1, i64 %select_bitcast_fusion.9.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !14
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.9.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.9.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.2

select_bitcast_fusion.9.clone.loop_exit.dim.2:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.9.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.9.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.1, !llvm.loop !17

select_bitcast_fusion.9.clone.loop_exit.dim.1:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.9.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.9.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.9.clone.loop_header.dim.0, !llvm.loop !18

select_bitcast_fusion.9.clone.loop_exit.dim.0:    ; preds = %select_bitcast_fusion.9.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.9.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 4}
!1 = !{}
!2 = !{i64 655360}
!3 = !{i64 64}
!4 = !{i64 524288}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:655360, size:524288}", !7}
!7 = !{!"XLA host kernel broadcast_bitcast_fusion.clone AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = distinct !{!10, !9}
!11 = !{i64 805306368}
!12 = !{i64 32768}
!13 = !{i64 402653184}
!14 = !{!15}
!15 = !{!"result slice: {index:70, offset:1610612736, size:402653184}", !16}
!16 = !{!"XLA host kernel select_bitcast_fusion.9.clone AA domain"}
!17 = distinct !{!17, !9}
!18 = distinct !{!18, !9}
