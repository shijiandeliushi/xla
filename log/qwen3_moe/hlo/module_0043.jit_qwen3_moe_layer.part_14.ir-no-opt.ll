; ModuleID = '__compute_module_part_14'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@bitcast_add_fusion.clone_parallel_bounds = private constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 32]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 32, i64 48]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 48, i64 64]]]
@__llvmsplit_unnamed.99 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.100 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.101 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.102 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.16.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @bitcast_add_fusion.clone(ptr %0) #0 {
  %bitcast_add_fusion.clone.invar_address.dim.2 = alloca i64, align 8
  %bitcast_add_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %bitcast_add_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @bitcast_add_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 4
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 4
  store i64 %lo_dim_0, ptr %bitcast_add_fusion.clone.invar_address.dim.0, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.0

bitcast_add_fusion.clone.loop_header.dim.0:       ; preds = %bitcast_add_fusion.clone.loop_exit.dim.1, %1
  %bitcast_add_fusion.clone.indvar.dim.0 = load i64, ptr %bitcast_add_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %bitcast_add_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %bitcast_add_fusion.clone.loop_exit.dim.0, label %bitcast_add_fusion.clone.loop_body.dim.0

bitcast_add_fusion.clone.loop_body.dim.0:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.0
  store i64 %lo_dim_1, ptr %bitcast_add_fusion.clone.invar_address.dim.1, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.1

bitcast_add_fusion.clone.loop_header.dim.1:       ; preds = %bitcast_add_fusion.clone.loop_exit.dim.2, %bitcast_add_fusion.clone.loop_body.dim.0
  %bitcast_add_fusion.clone.indvar.dim.1 = load i64, ptr %bitcast_add_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %bitcast_add_fusion.clone.indvar.dim.1, %up_dim_1
  br i1 %3, label %bitcast_add_fusion.clone.loop_exit.dim.1, label %bitcast_add_fusion.clone.loop_body.dim.1

bitcast_add_fusion.clone.loop_body.dim.1:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.1
  store i64 0, ptr %bitcast_add_fusion.clone.invar_address.dim.2, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.2

bitcast_add_fusion.clone.loop_header.dim.2:       ; preds = %bitcast_add_fusion.clone.loop_body.dim.2, %bitcast_add_fusion.clone.loop_body.dim.1
  %bitcast_add_fusion.clone.indvar.dim.2 = load i64, ptr %bitcast_add_fusion.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %bitcast_add_fusion.clone.indvar.dim.2, 2048
  br i1 %4, label %bitcast_add_fusion.clone.loop_exit.dim.2, label %bitcast_add_fusion.clone.loop_body.dim.2

bitcast_add_fusion.clone.loop_body.dim.2:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.2
  %5 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %bitcast_add_fusion.clone.indvar.dim.1, i64 %bitcast_add_fusion.clone.indvar.dim.2
  %6 = load float, ptr %5, align 4, !invariant.load !1, !noalias !4
  %7 = getelementptr inbounds [64 x [2048 x float]], ptr %arg1, i64 0, i64 %bitcast_add_fusion.clone.indvar.dim.1, i64 %bitcast_add_fusion.clone.indvar.dim.2
  %8 = load float, ptr %7, align 4, !invariant.load !1, !noalias !4
  %add.166 = fadd float %6, %8
  %9 = getelementptr inbounds [1 x [64 x [2048 x float]]], ptr %arg2, i64 0, i64 0, i64 %bitcast_add_fusion.clone.indvar.dim.1, i64 %bitcast_add_fusion.clone.indvar.dim.2
  store float %add.166, ptr %9, align 4, !alias.scope !4
  %invar.inc6 = add nuw nsw i64 %bitcast_add_fusion.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %bitcast_add_fusion.clone.invar_address.dim.2, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.2

bitcast_add_fusion.clone.loop_exit.dim.2:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %bitcast_add_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %bitcast_add_fusion.clone.invar_address.dim.1, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.1, !llvm.loop !7

bitcast_add_fusion.clone.loop_exit.dim.1:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %bitcast_add_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %bitcast_add_fusion.clone.invar_address.dim.0, align 4
  br label %bitcast_add_fusion.clone.loop_header.dim.0, !llvm.loop !9

bitcast_add_fusion.clone.loop_exit.dim.0:         ; preds = %bitcast_add_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %bitcast_add_fusion.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.16.clone(ptr %0) #0 {
  %select_bitcast_fusion.16.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.16.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.16.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !10, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !12, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.16.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.16.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.16.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.0

select_bitcast_fusion.16.clone.loop_header.dim.0: ; preds = %select_bitcast_fusion.16.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.16.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.16.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.16.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.16.clone.loop_exit.dim.0, label %select_bitcast_fusion.16.clone.loop_body.dim.0

select_bitcast_fusion.16.clone.loop_body.dim.0:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.16.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.1

select_bitcast_fusion.16.clone.loop_header.dim.1: ; preds = %select_bitcast_fusion.16.clone.loop_exit.dim.2, %select_bitcast_fusion.16.clone.loop_body.dim.0
  %select_bitcast_fusion.16.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.16.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.16.clone.indvar.dim.1, 2048
  br i1 %3, label %select_bitcast_fusion.16.clone.loop_exit.dim.1, label %select_bitcast_fusion.16.clone.loop_body.dim.1

select_bitcast_fusion.16.clone.loop_body.dim.1:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.16.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.2

select_bitcast_fusion.16.clone.loop_header.dim.2: ; preds = %select_bitcast_fusion.16.clone.loop_body.dim.2, %select_bitcast_fusion.16.clone.loop_body.dim.1
  %select_bitcast_fusion.16.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.16.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.16.clone.indvar.dim.2, 768
  br i1 %4, label %select_bitcast_fusion.16.clone.loop_exit.dim.2, label %select_bitcast_fusion.16.clone.loop_body.dim.2

select_bitcast_fusion.16.clone.loop_body.dim.2:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.16.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 2
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !13
  %constant.531 = load i32, ptr @__llvmsplit_unnamed.101, align 4
  %8 = icmp slt i32 %7, %constant.531
  %9 = zext i1 %8 to i8
  %constant.530 = load i32, ptr @__llvmsplit_unnamed.100, align 4
  %10 = add i32 %7, %constant.530
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.531
  %14 = zext i1 %13 to i8
  %constant.529 = load i32, ptr @__llvmsplit_unnamed.102, align 4
  %15 = icmp sle i32 %12, %constant.529
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.16.clone.indvar.dim.1, i64 %select_bitcast_fusion.16.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !13
  %constant.528 = load float, ptr @__llvmsplit_unnamed.99, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.528
  %28 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.16.clone.indvar.dim.0, i64 %select_bitcast_fusion.16.clone.indvar.dim.1, i64 %select_bitcast_fusion.16.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !13
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.16.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.16.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.2

select_bitcast_fusion.16.clone.loop_exit.dim.2:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.16.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.16.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.1, !llvm.loop !16

select_bitcast_fusion.16.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.16.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.16.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.16.clone.loop_header.dim.0, !llvm.loop !17

select_bitcast_fusion.16.clone.loop_exit.dim.0:   ; preds = %select_bitcast_fusion.16.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.16.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 14}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:70, offset:9663676416, size:524288}", !6}
!6 = !{!"XLA host kernel bitcast_add_fusion.clone AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !8}
!10 = !{i64 805306368}
!11 = !{i64 32768}
!12 = !{i64 402653184}
!13 = !{!14}
!14 = !{!"result slice: {index:70, offset:5637144576, size:402653184}", !15}
!15 = !{!"XLA host kernel select_bitcast_fusion.16.clone AA domain"}
!16 = distinct !{!16, !8}
!17 = distinct !{!17, !8}
