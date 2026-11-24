; ModuleID = '__compute_module_part_28'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.59 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.60 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.61 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.62 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.1.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]
@add_add_fusion.clone_parallel_bounds = private constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 32]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 32, i64 48]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.1.clone(ptr %0) #0 {
  %select_bitcast_fusion.1.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.1.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.1.clone.invar_address.dim.0 = alloca i64, align 8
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
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.0

select_bitcast_fusion.1.clone.loop_header.dim.0:  ; preds = %select_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.1.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.1.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.1.clone.loop_exit.dim.0, label %select_bitcast_fusion.1.clone.loop_body.dim.0

select_bitcast_fusion.1.clone.loop_body.dim.0:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.1

select_bitcast_fusion.1.clone.loop_header.dim.1:  ; preds = %select_bitcast_fusion.1.clone.loop_exit.dim.2, %select_bitcast_fusion.1.clone.loop_body.dim.0
  %select_bitcast_fusion.1.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.1.clone.indvar.dim.1, 2048
  br i1 %3, label %select_bitcast_fusion.1.clone.loop_exit.dim.1, label %select_bitcast_fusion.1.clone.loop_body.dim.1

select_bitcast_fusion.1.clone.loop_body.dim.1:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.2

select_bitcast_fusion.1.clone.loop_header.dim.2:  ; preds = %select_bitcast_fusion.1.clone.loop_body.dim.2, %select_bitcast_fusion.1.clone.loop_body.dim.1
  %select_bitcast_fusion.1.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.1.clone.indvar.dim.2, 768
  br i1 %4, label %select_bitcast_fusion.1.clone.loop_exit.dim.2, label %select_bitcast_fusion.1.clone.loop_body.dim.2

select_bitcast_fusion.1.clone.loop_body.dim.2:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.1.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 7
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !6
  %constant.466 = load i32, ptr @__llvmsplit_unnamed.61, align 4
  %8 = icmp slt i32 %7, %constant.466
  %9 = zext i1 %8 to i8
  %constant.465 = load i32, ptr @__llvmsplit_unnamed.60, align 4
  %10 = add i32 %7, %constant.465
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.466
  %14 = zext i1 %13 to i8
  %constant.464 = load i32, ptr @__llvmsplit_unnamed.62, align 4
  %15 = icmp sle i32 %12, %constant.464
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.1.clone.indvar.dim.1, i64 %select_bitcast_fusion.1.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !6
  %constant.463 = load float, ptr @__llvmsplit_unnamed.59, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.463
  %28 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.1.clone.indvar.dim.0, i64 %select_bitcast_fusion.1.clone.indvar.dim.1, i64 %select_bitcast_fusion.1.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !6
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.1.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.2

select_bitcast_fusion.1.clone.loop_exit.dim.2:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.1.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.1, !llvm.loop !9

select_bitcast_fusion.1.clone.loop_exit.dim.1:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.1.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.1.clone.loop_header.dim.0, !llvm.loop !11

select_bitcast_fusion.1.clone.loop_exit.dim.0:    ; preds = %select_bitcast_fusion.1.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.1.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @add_add_fusion.clone(ptr %0) #0 {
  %add_add_fusion.clone.invar_address.dim.2 = alloca i64, align 8
  %add_add_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %add_add_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  %args_gep5 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args6 = load ptr, ptr %args_gep5, align 8
  %arg3_gep = getelementptr %XLA_CPU_KernelArg, ptr %args6, i32 3, i32 0
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep7 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args8 = load ptr, ptr %args_gep7, align 8
  %arg4_gep = getelementptr %XLA_CPU_KernelArg, ptr %args8, i32 4, i32 0
  %arg4 = load ptr, ptr %arg4_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep9 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args10 = load ptr, ptr %args_gep9, align 8
  %arg5_gep = getelementptr %XLA_CPU_KernelArg, ptr %args10, i32 5, i32 0
  %arg5 = load ptr, ptr %arg5_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep11 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args12 = load ptr, ptr %args_gep11, align 8
  %arg6_gep = getelementptr %XLA_CPU_KernelArg, ptr %args12, i32 6, i32 0
  %arg6 = load ptr, ptr %arg6_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep13 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args14 = load ptr, ptr %args_gep13, align 8
  %arg7_gep = getelementptr %XLA_CPU_KernelArg, ptr %args14, i32 7, i32 0
  %arg7 = load ptr, ptr %arg7_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep15 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args16 = load ptr, ptr %args_gep15, align 8
  %arg8_gep = getelementptr %XLA_CPU_KernelArg, ptr %args16, i32 8, i32 0
  %arg8 = load ptr, ptr %arg8_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep17 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args18 = load ptr, ptr %args_gep17, align 8
  %arg9_gep = getelementptr %XLA_CPU_KernelArg, ptr %args18, i32 9, i32 0
  %arg9 = load ptr, ptr %arg9_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %args_gep19 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args20 = load ptr, ptr %args_gep19, align 8
  %arg10_gep = getelementptr %XLA_CPU_KernelArg, ptr %args20, i32 10, i32 0
  %arg10 = load ptr, ptr %arg10_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @add_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @add_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @add_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @add_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 4
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 4
  store i64 %lo_dim_0, ptr %add_add_fusion.clone.invar_address.dim.0, align 4
  br label %add_add_fusion.clone.loop_header.dim.0

add_add_fusion.clone.loop_header.dim.0:           ; preds = %add_add_fusion.clone.loop_exit.dim.1, %1
  %add_add_fusion.clone.indvar.dim.0 = load i64, ptr %add_add_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %add_add_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %add_add_fusion.clone.loop_exit.dim.0, label %add_add_fusion.clone.loop_body.dim.0

add_add_fusion.clone.loop_body.dim.0:             ; preds = %add_add_fusion.clone.loop_header.dim.0
  store i64 %lo_dim_1, ptr %add_add_fusion.clone.invar_address.dim.1, align 4
  br label %add_add_fusion.clone.loop_header.dim.1

add_add_fusion.clone.loop_header.dim.1:           ; preds = %add_add_fusion.clone.loop_exit.dim.2, %add_add_fusion.clone.loop_body.dim.0
  %add_add_fusion.clone.indvar.dim.1 = load i64, ptr %add_add_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %add_add_fusion.clone.indvar.dim.1, %up_dim_1
  br i1 %3, label %add_add_fusion.clone.loop_exit.dim.1, label %add_add_fusion.clone.loop_body.dim.1

add_add_fusion.clone.loop_body.dim.1:             ; preds = %add_add_fusion.clone.loop_header.dim.1
  store i64 0, ptr %add_add_fusion.clone.invar_address.dim.2, align 4
  br label %add_add_fusion.clone.loop_header.dim.2

add_add_fusion.clone.loop_header.dim.2:           ; preds = %add_add_fusion.clone.loop_body.dim.2, %add_add_fusion.clone.loop_body.dim.1
  %add_add_fusion.clone.indvar.dim.2 = load i64, ptr %add_add_fusion.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %add_add_fusion.clone.indvar.dim.2, 2048
  br i1 %4, label %add_add_fusion.clone.loop_exit.dim.2, label %add_add_fusion.clone.loop_body.dim.2

add_add_fusion.clone.loop_body.dim.2:             ; preds = %add_add_fusion.clone.loop_header.dim.2
  %5 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %6 = load float, ptr %5, align 4, !invariant.load !1, !noalias !14
  %7 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %8 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %7, i64 0
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !14
  %10 = getelementptr inbounds [64 x [2048 x float]], ptr %arg9, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %11 = load float, ptr %10, align 4, !invariant.load !1, !noalias !14
  %multiply.97 = fmul float %9, %11
  %12 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %13 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %12, i64 1
  %14 = load float, ptr %13, align 4, !invariant.load !1, !noalias !14
  %15 = getelementptr inbounds [64 x [2048 x float]], ptr %arg8, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %16 = load float, ptr %15, align 4, !invariant.load !1, !noalias !14
  %multiply.96 = fmul float %14, %16
  %add.132 = fadd float %multiply.97, %multiply.96
  %17 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %18 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %17, i64 2
  %19 = load float, ptr %18, align 4, !invariant.load !1, !noalias !14
  %20 = getelementptr inbounds [64 x [2048 x float]], ptr %arg7, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %21 = load float, ptr %20, align 4, !invariant.load !1, !noalias !14
  %multiply.95 = fmul float %19, %21
  %add.131 = fadd float %add.132, %multiply.95
  %22 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %23 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %22, i64 3
  %24 = load float, ptr %23, align 4, !invariant.load !1, !noalias !14
  %25 = getelementptr inbounds [64 x [2048 x float]], ptr %arg6, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %26 = load float, ptr %25, align 4, !invariant.load !1, !noalias !14
  %multiply.94 = fmul float %24, %26
  %add.130 = fadd float %add.131, %multiply.94
  %27 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %28 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %27, i64 4
  %29 = load float, ptr %28, align 4, !invariant.load !1, !noalias !14
  %30 = getelementptr inbounds [64 x [2048 x float]], ptr %arg5, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %31 = load float, ptr %30, align 4, !invariant.load !1, !noalias !14
  %multiply.93 = fmul float %29, %31
  %add.129 = fadd float %add.130, %multiply.93
  %32 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %33 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %32, i64 5
  %34 = load float, ptr %33, align 4, !invariant.load !1, !noalias !14
  %35 = getelementptr inbounds [64 x [2048 x float]], ptr %arg4, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %36 = load float, ptr %35, align 4, !invariant.load !1, !noalias !14
  %multiply.92 = fmul float %34, %36
  %add.128 = fadd float %add.129, %multiply.92
  %37 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %38 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %37, i64 6
  %39 = load float, ptr %38, align 4, !invariant.load !1, !noalias !14
  %40 = getelementptr inbounds [64 x [2048 x float]], ptr %arg3, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %41 = load float, ptr %40, align 4, !invariant.load !1, !noalias !14
  %multiply.91 = fmul float %39, %41
  %add.127 = fadd float %add.128, %multiply.91
  %42 = add i64 %add_add_fusion.clone.indvar.dim.1, 0
  %43 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg2, i64 0, i64 0, i64 %42, i64 7
  %44 = load float, ptr %43, align 4, !invariant.load !1, !noalias !14
  %45 = getelementptr inbounds [64 x [2048 x float]], ptr %arg1, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  %46 = load float, ptr %45, align 4, !invariant.load !1, !noalias !14
  %multiply.90 = fmul float %44, %46
  %add.126 = fadd float %add.127, %multiply.90
  %add.125 = fadd float %6, %add.126
  %47 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg10, i64 0, i64 0, i64 %add_add_fusion.clone.indvar.dim.1, i64 %add_add_fusion.clone.indvar.dim.2
  store float %add.125, ptr %47, align 4, !alias.scope !14
  %invar.inc22 = add nuw nsw i64 %add_add_fusion.clone.indvar.dim.2, 1
  store i64 %invar.inc22, ptr %add_add_fusion.clone.invar_address.dim.2, align 4
  br label %add_add_fusion.clone.loop_header.dim.2

add_add_fusion.clone.loop_exit.dim.2:             ; preds = %add_add_fusion.clone.loop_header.dim.2
  %invar.inc21 = add nuw nsw i64 %add_add_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc21, ptr %add_add_fusion.clone.invar_address.dim.1, align 4
  br label %add_add_fusion.clone.loop_header.dim.1, !llvm.loop !17

add_add_fusion.clone.loop_exit.dim.1:             ; preds = %add_add_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %add_add_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %add_add_fusion.clone.invar_address.dim.0, align 4
  br label %add_add_fusion.clone.loop_header.dim.0, !llvm.loop !18

add_add_fusion.clone.loop_exit.dim.0:             ; preds = %add_add_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %add_add_fusion.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 28}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 32768}
!5 = !{i64 402653184}
!6 = !{!7}
!7 = !{!"result slice: {index:70, offset:3221225472, size:402653184}", !8}
!8 = !{!"XLA host kernel select_bitcast_fusion.1.clone AA domain"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = distinct !{!11, !10}
!12 = !{i64 524288}
!13 = !{i64 2048}
!14 = !{!15}
!15 = !{!"result slice: {index:6, offset:0, size:524288}", !16}
!16 = !{!"XLA host kernel add_add_fusion.clone AA domain"}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
