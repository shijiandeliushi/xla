; ModuleID = '__compute_module_part_12'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@divide_bitcast_fusion.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 8]], [1 x [2 x i64]] [[2 x i64] [i64 8, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 24]], [1 x [2 x i64]] [[2 x i64] [i64 24, i64 32]]]
@__llvmsplit_unnamed.87 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.88 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.89 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.90 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.12.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @divide_bitcast_fusion.clone(ptr %0) #0 {
  %divide_bitcast_fusion.clone.invar_address.dim.2 = alloca i64, align 8
  %divide_bitcast_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %divide_bitcast_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @divide_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @divide_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %divide_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.0

divide_bitcast_fusion.clone.loop_header.dim.0:    ; preds = %divide_bitcast_fusion.clone.loop_exit.dim.1, %1
  %divide_bitcast_fusion.clone.indvar.dim.0 = load i64, ptr %divide_bitcast_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %divide_bitcast_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %divide_bitcast_fusion.clone.loop_exit.dim.0, label %divide_bitcast_fusion.clone.loop_body.dim.0

divide_bitcast_fusion.clone.loop_body.dim.0:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.0
  store i64 0, ptr %divide_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.1

divide_bitcast_fusion.clone.loop_header.dim.1:    ; preds = %divide_bitcast_fusion.clone.loop_exit.dim.2, %divide_bitcast_fusion.clone.loop_body.dim.0
  %divide_bitcast_fusion.clone.indvar.dim.1 = load i64, ptr %divide_bitcast_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %divide_bitcast_fusion.clone.indvar.dim.1, 64
  br i1 %3, label %divide_bitcast_fusion.clone.loop_exit.dim.1, label %divide_bitcast_fusion.clone.loop_body.dim.1

divide_bitcast_fusion.clone.loop_body.dim.1:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.1
  store i64 0, ptr %divide_bitcast_fusion.clone.invar_address.dim.2, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.2

divide_bitcast_fusion.clone.loop_header.dim.2:    ; preds = %divide_bitcast_fusion.clone.loop_body.dim.2, %divide_bitcast_fusion.clone.loop_body.dim.1
  %divide_bitcast_fusion.clone.indvar.dim.2 = load i64, ptr %divide_bitcast_fusion.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %divide_bitcast_fusion.clone.indvar.dim.2, 64
  br i1 %4, label %divide_bitcast_fusion.clone.loop_exit.dim.2, label %divide_bitcast_fusion.clone.loop_body.dim.2

divide_bitcast_fusion.clone.loop_body.dim.2:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.2
  %5 = getelementptr inbounds [1 x [32 x [64 x [64 x float]]]], ptr %arg0, i64 0, i64 0, i64 %divide_bitcast_fusion.clone.indvar.dim.0, i64 %divide_bitcast_fusion.clone.indvar.dim.1, i64 %divide_bitcast_fusion.clone.indvar.dim.2
  %6 = load float, ptr %5, align 4, !invariant.load !1, !noalias !5
  %7 = getelementptr inbounds [1 x [32 x [64 x float]]], ptr %arg1, i64 0, i64 0, i64 %divide_bitcast_fusion.clone.indvar.dim.0, i64 %divide_bitcast_fusion.clone.indvar.dim.1
  %8 = load float, ptr %7, align 4, !invariant.load !1, !noalias !5
  %divide.35 = fdiv float %6, %8
  %9 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg2, i64 0, i64 %divide_bitcast_fusion.clone.indvar.dim.0, i64 %divide_bitcast_fusion.clone.indvar.dim.1, i64 %divide_bitcast_fusion.clone.indvar.dim.2
  store float %divide.35, ptr %9, align 4, !alias.scope !5
  %invar.inc6 = add nuw nsw i64 %divide_bitcast_fusion.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %divide_bitcast_fusion.clone.invar_address.dim.2, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.2

divide_bitcast_fusion.clone.loop_exit.dim.2:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %divide_bitcast_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %divide_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.1, !llvm.loop !8

divide_bitcast_fusion.clone.loop_exit.dim.1:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %divide_bitcast_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %divide_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %divide_bitcast_fusion.clone.loop_header.dim.0, !llvm.loop !10

divide_bitcast_fusion.clone.loop_exit.dim.0:      ; preds = %divide_bitcast_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %divide_bitcast_fusion.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.12.clone(ptr %0) #0 {
  %select_bitcast_fusion.12.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.12.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.12.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.12.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.12.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.12.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.0

select_bitcast_fusion.12.clone.loop_header.dim.0: ; preds = %select_bitcast_fusion.12.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.12.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.12.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.12.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.12.clone.loop_exit.dim.0, label %select_bitcast_fusion.12.clone.loop_body.dim.0

select_bitcast_fusion.12.clone.loop_body.dim.0:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.12.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.1

select_bitcast_fusion.12.clone.loop_header.dim.1: ; preds = %select_bitcast_fusion.12.clone.loop_exit.dim.2, %select_bitcast_fusion.12.clone.loop_body.dim.0
  %select_bitcast_fusion.12.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.12.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.12.clone.indvar.dim.1, 768
  br i1 %3, label %select_bitcast_fusion.12.clone.loop_exit.dim.1, label %select_bitcast_fusion.12.clone.loop_body.dim.1

select_bitcast_fusion.12.clone.loop_body.dim.1:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.12.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.2

select_bitcast_fusion.12.clone.loop_header.dim.2: ; preds = %select_bitcast_fusion.12.clone.loop_body.dim.2, %select_bitcast_fusion.12.clone.loop_body.dim.1
  %select_bitcast_fusion.12.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.12.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.12.clone.indvar.dim.2, 2048
  br i1 %4, label %select_bitcast_fusion.12.clone.loop_exit.dim.2, label %select_bitcast_fusion.12.clone.loop_body.dim.2

select_bitcast_fusion.12.clone.loop_body.dim.2:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.12.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 3
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !14
  %constant.513 = load i32, ptr @__llvmsplit_unnamed.89, align 4
  %8 = icmp slt i32 %7, %constant.513
  %9 = zext i1 %8 to i8
  %constant.512 = load i32, ptr @__llvmsplit_unnamed.88, align 4
  %10 = add i32 %7, %constant.512
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.513
  %14 = zext i1 %13 to i8
  %constant.511 = load i32, ptr @__llvmsplit_unnamed.90, align 4
  %15 = icmp sle i32 %12, %constant.511
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.12.clone.indvar.dim.1, i64 %select_bitcast_fusion.12.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !14
  %constant.510 = load float, ptr @__llvmsplit_unnamed.87, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.510
  %28 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.12.clone.indvar.dim.0, i64 %select_bitcast_fusion.12.clone.indvar.dim.1, i64 %select_bitcast_fusion.12.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !14
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.12.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.12.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.2

select_bitcast_fusion.12.clone.loop_exit.dim.2:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.12.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.12.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.1, !llvm.loop !17

select_bitcast_fusion.12.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.12.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.12.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.12.clone.loop_header.dim.0, !llvm.loop !18

select_bitcast_fusion.12.clone.loop_exit.dim.0:   ; preds = %select_bitcast_fusion.12.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.12.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 12}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = !{i64 8192}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:0, size:524288}", !7}
!7 = !{!"XLA host kernel divide_bitcast_fusion.clone AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = distinct !{!10, !9}
!11 = !{i64 805306368}
!12 = !{i64 32768}
!13 = !{i64 402653184}
!14 = !{!15}
!15 = !{!"result slice: {index:70, offset:1207959552, size:402653184}", !16}
!16 = !{!"XLA host kernel select_bitcast_fusion.12.clone AA domain"}
!17 = distinct !{!17, !9}
!18 = distinct !{!18, !9}
