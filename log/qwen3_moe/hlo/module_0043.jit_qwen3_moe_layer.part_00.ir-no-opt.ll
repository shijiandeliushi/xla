; ModuleID = '__compute_module_part_00'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.2 = private unnamed_addr constant [4 x i8] c"\00\00\00="
@__llvmsplit_unnamed.3 = private unnamed_addr constant [4 x i8] c"\00$tI"
@__llvmsplit_unnamed.115 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.116 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.117 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.118 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.22.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @negate_power_fusion(ptr %0) #0 {
  %negate_power_fusion.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %negate_power_fusion.invar_address.dim.0, align 4
  br label %negate_power_fusion.loop_header.dim.0

negate_power_fusion.loop_header.dim.0:            ; preds = %negate_power_fusion.loop_body.dim.0, %1
  %negate_power_fusion.indvar.dim.0 = load i64, ptr %negate_power_fusion.invar_address.dim.0, align 4
  %2 = icmp uge i64 %negate_power_fusion.indvar.dim.0, 32
  br i1 %2, label %negate_power_fusion.loop_exit.dim.0, label %negate_power_fusion.loop_body.dim.0

negate_power_fusion.loop_body.dim.0:              ; preds = %negate_power_fusion.loop_header.dim.0
  %constant.451 = load float, ptr @__llvmsplit_unnamed.3, align 4
  %3 = mul nuw nsw i64 %negate_power_fusion.indvar.dim.0, 1
  %4 = add nuw nsw i64 0, %3
  %5 = uitofp i64 %4 to float
  %constant.450 = load float, ptr @__llvmsplit_unnamed.2, align 4
  %multiply.82 = fmul float %5, %constant.450
  %6 = fneg float %multiply.82
  %power.2 = call float @llvm.pow.f32(float %constant.451, float %6)
  %7 = getelementptr inbounds [32 x float], ptr %arg0, i64 0, i64 %negate_power_fusion.indvar.dim.0
  store float %power.2, ptr %7, align 4, !alias.scope !4
  %invar.inc = add nuw nsw i64 %negate_power_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %negate_power_fusion.invar_address.dim.0, align 4
  br label %negate_power_fusion.loop_header.dim.0

negate_power_fusion.loop_exit.dim.0:              ; preds = %negate_power_fusion.loop_header.dim.0
  br label %return

return:                                           ; preds = %negate_power_fusion.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.pow.f32(float, float) #1

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.22.clone(ptr %0) #0 {
  %select_bitcast_fusion.22.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.22.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.22.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !7, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !8, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !9, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.22.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.22.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.22.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.0

select_bitcast_fusion.22.clone.loop_header.dim.0: ; preds = %select_bitcast_fusion.22.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.22.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.22.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.22.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.22.clone.loop_exit.dim.0, label %select_bitcast_fusion.22.clone.loop_body.dim.0

select_bitcast_fusion.22.clone.loop_body.dim.0:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.22.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.1

select_bitcast_fusion.22.clone.loop_header.dim.1: ; preds = %select_bitcast_fusion.22.clone.loop_exit.dim.2, %select_bitcast_fusion.22.clone.loop_body.dim.0
  %select_bitcast_fusion.22.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.22.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.22.clone.indvar.dim.1, 2048
  br i1 %3, label %select_bitcast_fusion.22.clone.loop_exit.dim.1, label %select_bitcast_fusion.22.clone.loop_body.dim.1

select_bitcast_fusion.22.clone.loop_body.dim.1:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.22.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.2

select_bitcast_fusion.22.clone.loop_header.dim.2: ; preds = %select_bitcast_fusion.22.clone.loop_body.dim.2, %select_bitcast_fusion.22.clone.loop_body.dim.1
  %select_bitcast_fusion.22.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.22.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.22.clone.indvar.dim.2, 768
  br i1 %4, label %select_bitcast_fusion.22.clone.loop_exit.dim.2, label %select_bitcast_fusion.22.clone.loop_body.dim.2

select_bitcast_fusion.22.clone.loop_body.dim.2:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.22.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 0
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !10
  %constant.557 = load i32, ptr @__llvmsplit_unnamed.117, align 4
  %8 = icmp slt i32 %7, %constant.557
  %9 = zext i1 %8 to i8
  %constant.556 = load i32, ptr @__llvmsplit_unnamed.116, align 4
  %10 = add i32 %7, %constant.556
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.557
  %14 = zext i1 %13 to i8
  %constant.555 = load i32, ptr @__llvmsplit_unnamed.118, align 4
  %15 = icmp sle i32 %12, %constant.555
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.22.clone.indvar.dim.1, i64 %select_bitcast_fusion.22.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !10
  %constant.554 = load float, ptr @__llvmsplit_unnamed.115, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.554
  %28 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.22.clone.indvar.dim.0, i64 %select_bitcast_fusion.22.clone.indvar.dim.1, i64 %select_bitcast_fusion.22.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !10
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.22.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.22.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.2

select_bitcast_fusion.22.clone.loop_exit.dim.2:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.22.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.22.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.1, !llvm.loop !13

select_bitcast_fusion.22.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.22.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.22.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.22.clone.loop_header.dim.0, !llvm.loop !15

select_bitcast_fusion.22.clone.loop_exit.dim.0:   ; preds = %select_bitcast_fusion.22.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.22.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 128}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:70, offset:2229248, size:128}", !6}
!6 = !{!"XLA host kernel negate_power_fusion AA domain"}
!7 = !{i64 805306368}
!8 = !{i64 32768}
!9 = !{i64 402653184}
!10 = !{!11}
!11 = !{!"result slice: {index:70, offset:6442450944, size:402653184}", !12}
!12 = !{!"XLA host kernel select_bitcast_fusion.22.clone AA domain"}
!13 = distinct !{!13, !14}
!14 = !{!"llvm.loop.unroll.disable"}
!15 = distinct !{!15, !14}
