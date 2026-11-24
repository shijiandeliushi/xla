; ModuleID = '__compute_module_part_03'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@bitcast_multiply_fusion.1.clone_parallel_bounds = private constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 32]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 32, i64 48]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 48, i64 64]]]
@__llvmsplit_unnamed.75 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.76 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.77 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.78 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.7.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @bitcast_multiply_fusion.1.clone(ptr %0) #0 {
  %bitcast_multiply_fusion.1.clone.invar_address.dim.3 = alloca i64, align 8
  %bitcast_multiply_fusion.1.clone.invar_address.dim.2 = alloca i64, align 8
  %bitcast_multiply_fusion.1.clone.invar_address.dim.1 = alloca i64, align 8
  %bitcast_multiply_fusion.1.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_multiply_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_multiply_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_multiply_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_multiply_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 4
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 4
  store i64 %lo_dim_0, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.0, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.0

bitcast_multiply_fusion.1.clone.loop_header.dim.0: ; preds = %bitcast_multiply_fusion.1.clone.loop_exit.dim.1, %1
  %bitcast_multiply_fusion.1.clone.indvar.dim.0 = load i64, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %bitcast_multiply_fusion.1.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %bitcast_multiply_fusion.1.clone.loop_exit.dim.0, label %bitcast_multiply_fusion.1.clone.loop_body.dim.0

bitcast_multiply_fusion.1.clone.loop_body.dim.0:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.0
  store i64 %lo_dim_1, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.1, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.1

bitcast_multiply_fusion.1.clone.loop_header.dim.1: ; preds = %bitcast_multiply_fusion.1.clone.loop_exit.dim.2, %bitcast_multiply_fusion.1.clone.loop_body.dim.0
  %bitcast_multiply_fusion.1.clone.indvar.dim.1 = load i64, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %bitcast_multiply_fusion.1.clone.indvar.dim.1, %up_dim_1
  br i1 %3, label %bitcast_multiply_fusion.1.clone.loop_exit.dim.1, label %bitcast_multiply_fusion.1.clone.loop_body.dim.1

bitcast_multiply_fusion.1.clone.loop_body.dim.1:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.1
  store i64 0, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.2, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.2

bitcast_multiply_fusion.1.clone.loop_header.dim.2: ; preds = %bitcast_multiply_fusion.1.clone.loop_exit.dim.3, %bitcast_multiply_fusion.1.clone.loop_body.dim.1
  %bitcast_multiply_fusion.1.clone.indvar.dim.2 = load i64, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %bitcast_multiply_fusion.1.clone.indvar.dim.2, 32
  br i1 %4, label %bitcast_multiply_fusion.1.clone.loop_exit.dim.2, label %bitcast_multiply_fusion.1.clone.loop_body.dim.2

bitcast_multiply_fusion.1.clone.loop_body.dim.2:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.2
  store i64 0, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.3, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.3

bitcast_multiply_fusion.1.clone.loop_header.dim.3: ; preds = %bitcast_multiply_fusion.1.clone.loop_body.dim.3, %bitcast_multiply_fusion.1.clone.loop_body.dim.2
  %bitcast_multiply_fusion.1.clone.indvar.dim.3 = load i64, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.3, align 4
  %5 = icmp uge i64 %bitcast_multiply_fusion.1.clone.indvar.dim.3, 64
  br i1 %5, label %bitcast_multiply_fusion.1.clone.loop_exit.dim.3, label %bitcast_multiply_fusion.1.clone.loop_body.dim.3

bitcast_multiply_fusion.1.clone.loop_body.dim.3:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.3
  %6 = mul nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.3, 1
  %7 = add nuw nsw i64 0, %6
  %8 = mul nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.2, 64
  %9 = add nuw nsw i64 %7, %8
  %10 = udiv i64 %9, 2048
  %11 = mul nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.1, 1
  %12 = add nuw nsw i64 0, %11
  %13 = udiv i64 %12, 64
  %14 = mul nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.0, 1
  %15 = add nuw nsw i64 0, %14
  %16 = udiv i64 %15, 1
  %17 = add i64 %12, 0
  %18 = add i64 %9, 0
  %19 = getelementptr inbounds [64 x [2560 x float]], ptr %arg0, i64 0, i64 %17, i64 %18
  %20 = load float, ptr %19, align 4, !invariant.load !1, !noalias !5
  %multiply.139 = fmul float %20, %20
  %21 = getelementptr inbounds [1 x [64 x [32 x [64 x float]]]], ptr %arg1, i64 0, i64 0, i64 %bitcast_multiply_fusion.1.clone.indvar.dim.1, i64 %bitcast_multiply_fusion.1.clone.indvar.dim.2, i64 %bitcast_multiply_fusion.1.clone.indvar.dim.3
  store float %multiply.139, ptr %21, align 4, !alias.scope !5
  %invar.inc5 = add nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.3, 1
  store i64 %invar.inc5, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.3, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.3

bitcast_multiply_fusion.1.clone.loop_exit.dim.3:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.3
  %invar.inc4 = add nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.2, 1
  store i64 %invar.inc4, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.2, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.2, !llvm.loop !8

bitcast_multiply_fusion.1.clone.loop_exit.dim.2:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.2
  %invar.inc3 = add nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.1, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.1, !llvm.loop !10

bitcast_multiply_fusion.1.clone.loop_exit.dim.1:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %bitcast_multiply_fusion.1.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %bitcast_multiply_fusion.1.clone.invar_address.dim.0, align 4
  br label %bitcast_multiply_fusion.1.clone.loop_header.dim.0, !llvm.loop !11

bitcast_multiply_fusion.1.clone.loop_exit.dim.0:  ; preds = %bitcast_multiply_fusion.1.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %bitcast_multiply_fusion.1.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.7.clone(ptr %0) #0 {
  %select_bitcast_fusion.7.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.7.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.7.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !14, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.7.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.7.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.7.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.0

select_bitcast_fusion.7.clone.loop_header.dim.0:  ; preds = %select_bitcast_fusion.7.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.7.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.7.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.7.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.7.clone.loop_exit.dim.0, label %select_bitcast_fusion.7.clone.loop_body.dim.0

select_bitcast_fusion.7.clone.loop_body.dim.0:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.7.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.1

select_bitcast_fusion.7.clone.loop_header.dim.1:  ; preds = %select_bitcast_fusion.7.clone.loop_exit.dim.2, %select_bitcast_fusion.7.clone.loop_body.dim.0
  %select_bitcast_fusion.7.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.7.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.7.clone.indvar.dim.1, 2048
  br i1 %3, label %select_bitcast_fusion.7.clone.loop_exit.dim.1, label %select_bitcast_fusion.7.clone.loop_body.dim.1

select_bitcast_fusion.7.clone.loop_body.dim.1:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.7.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.2

select_bitcast_fusion.7.clone.loop_header.dim.2:  ; preds = %select_bitcast_fusion.7.clone.loop_body.dim.2, %select_bitcast_fusion.7.clone.loop_body.dim.1
  %select_bitcast_fusion.7.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.7.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.7.clone.indvar.dim.2, 768
  br i1 %4, label %select_bitcast_fusion.7.clone.loop_exit.dim.2, label %select_bitcast_fusion.7.clone.loop_body.dim.2

select_bitcast_fusion.7.clone.loop_body.dim.2:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.7.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 5
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !15
  %constant.492 = load i32, ptr @__llvmsplit_unnamed.77, align 4
  %8 = icmp slt i32 %7, %constant.492
  %9 = zext i1 %8 to i8
  %constant.491 = load i32, ptr @__llvmsplit_unnamed.76, align 4
  %10 = add i32 %7, %constant.491
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.492
  %14 = zext i1 %13 to i8
  %constant.490 = load i32, ptr @__llvmsplit_unnamed.78, align 4
  %15 = icmp sle i32 %12, %constant.490
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.7.clone.indvar.dim.1, i64 %select_bitcast_fusion.7.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !15
  %constant.489 = load float, ptr @__llvmsplit_unnamed.75, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.489
  %28 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.7.clone.indvar.dim.0, i64 %select_bitcast_fusion.7.clone.indvar.dim.1, i64 %select_bitcast_fusion.7.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !15
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.7.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.7.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.2

select_bitcast_fusion.7.clone.loop_exit.dim.2:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.7.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.7.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.1, !llvm.loop !18

select_bitcast_fusion.7.clone.loop_exit.dim.1:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.7.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.7.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.7.clone.loop_header.dim.0, !llvm.loop !19

select_bitcast_fusion.7.clone.loop_exit.dim.0:    ; preds = %select_bitcast_fusion.7.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.7.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 3}
!1 = !{}
!2 = !{i64 655360}
!3 = !{i64 64}
!4 = !{i64 524288}
!5 = !{!6}
!6 = !{!"result slice: {index:6, offset:0, size:524288}", !7}
!7 = !{!"XLA host kernel bitcast_multiply_fusion.1.clone AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
!12 = !{i64 805306368}
!13 = !{i64 32768}
!14 = !{i64 402653184}
!15 = !{!16}
!16 = !{!"result slice: {index:70, offset:4429185024, size:402653184}", !17}
!17 = !{!"XLA host kernel select_bitcast_fusion.7.clone AA domain"}
!18 = distinct !{!18, !9}
!19 = distinct !{!19, !9}
