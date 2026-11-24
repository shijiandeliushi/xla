; ModuleID = '__compute_module_part_10'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.13 = private unnamed_addr constant [4 x i8] c"\F9\02\15\D0"
@__llvmsplit_unnamed.14 = private unnamed_addr constant [4 x i8] c"\00\00\00>"
@broadcast_select_fusion.clone_parallel_bounds = private constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 8]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 8, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 24]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 24, i64 32]]]
@__llvmsplit_unnamed.121 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@multiply_bitcast_fusion.2.clone_parallel_bounds = private constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: uwtable
define ptr @broadcast_select_fusion.clone(ptr %0) #0 {
  %broadcast_select_fusion.clone.invar_address.dim.3 = alloca i64, align 8
  %broadcast_select_fusion.clone.invar_address.dim.2 = alloca i64, align 8
  %broadcast_select_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %broadcast_select_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 1, i32 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 4
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 4
  store i64 %lo_dim_0, ptr %broadcast_select_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.0

broadcast_select_fusion.clone.loop_header.dim.0:  ; preds = %broadcast_select_fusion.clone.loop_exit.dim.1, %1
  %broadcast_select_fusion.clone.indvar.dim.0 = load i64, ptr %broadcast_select_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %broadcast_select_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %broadcast_select_fusion.clone.loop_exit.dim.0, label %broadcast_select_fusion.clone.loop_body.dim.0

broadcast_select_fusion.clone.loop_body.dim.0:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.0
  store i64 %lo_dim_1, ptr %broadcast_select_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.1

broadcast_select_fusion.clone.loop_header.dim.1:  ; preds = %broadcast_select_fusion.clone.loop_exit.dim.2, %broadcast_select_fusion.clone.loop_body.dim.0
  %broadcast_select_fusion.clone.indvar.dim.1 = load i64, ptr %broadcast_select_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %broadcast_select_fusion.clone.indvar.dim.1, %up_dim_1
  br i1 %3, label %broadcast_select_fusion.clone.loop_exit.dim.1, label %broadcast_select_fusion.clone.loop_body.dim.1

broadcast_select_fusion.clone.loop_body.dim.1:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.1
  store i64 0, ptr %broadcast_select_fusion.clone.invar_address.dim.2, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.2

broadcast_select_fusion.clone.loop_header.dim.2:  ; preds = %broadcast_select_fusion.clone.loop_exit.dim.3, %broadcast_select_fusion.clone.loop_body.dim.1
  %broadcast_select_fusion.clone.indvar.dim.2 = load i64, ptr %broadcast_select_fusion.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %broadcast_select_fusion.clone.indvar.dim.2, 64
  br i1 %4, label %broadcast_select_fusion.clone.loop_exit.dim.2, label %broadcast_select_fusion.clone.loop_body.dim.2

broadcast_select_fusion.clone.loop_body.dim.2:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.2
  store i64 0, ptr %broadcast_select_fusion.clone.invar_address.dim.3, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.3

broadcast_select_fusion.clone.loop_header.dim.3:  ; preds = %broadcast_select_fusion.clone.loop_body.dim.3, %broadcast_select_fusion.clone.loop_body.dim.2
  %broadcast_select_fusion.clone.indvar.dim.3 = load i64, ptr %broadcast_select_fusion.clone.invar_address.dim.3, align 4
  %5 = icmp uge i64 %broadcast_select_fusion.clone.indvar.dim.3, 64
  br i1 %5, label %broadcast_select_fusion.clone.loop_exit.dim.3, label %broadcast_select_fusion.clone.loop_body.dim.3

broadcast_select_fusion.clone.loop_body.dim.3:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.3
  %6 = mul nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.2, 1
  %7 = add nuw nsw i64 0, %6
  %8 = trunc i64 %7 to i32
  %9 = mul nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.3, 1
  %10 = add nuw nsw i64 0, %9
  %11 = trunc i64 %10 to i32
  %12 = icmp sge i32 %8, %11
  %13 = zext i1 %12 to i8
  %14 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg0, i64 0, i64 %broadcast_select_fusion.clone.indvar.dim.1, i64 %broadcast_select_fusion.clone.indvar.dim.2, i64 %broadcast_select_fusion.clone.indvar.dim.3
  %15 = load float, ptr %14, align 4, !invariant.load !1, !noalias !4
  %constant.565 = load float, ptr @__llvmsplit_unnamed.14, align 4
  %multiply.120 = fmul float %15, %constant.565
  %constant.564 = load float, ptr @__llvmsplit_unnamed.13, align 4
  %16 = trunc i8 %13 to i1
  %17 = select i1 %16, float %multiply.120, float %constant.564
  %18 = getelementptr inbounds [1 x [32 x [64 x [64 x float]]]], ptr %arg1, i64 0, i64 0, i64 %broadcast_select_fusion.clone.indvar.dim.1, i64 %broadcast_select_fusion.clone.indvar.dim.2, i64 %broadcast_select_fusion.clone.indvar.dim.3
  store float %17, ptr %18, align 4, !alias.scope !4
  %invar.inc5 = add nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.3, 1
  store i64 %invar.inc5, ptr %broadcast_select_fusion.clone.invar_address.dim.3, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.3

broadcast_select_fusion.clone.loop_exit.dim.3:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.3
  %invar.inc4 = add nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.2, 1
  store i64 %invar.inc4, ptr %broadcast_select_fusion.clone.invar_address.dim.2, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.2, !llvm.loop !7

broadcast_select_fusion.clone.loop_exit.dim.2:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.2
  %invar.inc3 = add nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %broadcast_select_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.1, !llvm.loop !9

broadcast_select_fusion.clone.loop_exit.dim.1:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %broadcast_select_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_select_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_select_fusion.clone.loop_header.dim.0, !llvm.loop !10

broadcast_select_fusion.clone.loop_exit.dim.0:    ; preds = %broadcast_select_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %broadcast_select_fusion.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #1

; Function Attrs: uwtable
define ptr @multiply_bitcast_fusion.2.clone(ptr %0) #0 {
  %multiply_bitcast_fusion.2.clone.invar_address.dim.1 = alloca i64, align 8
  %multiply_bitcast_fusion.2.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.2.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.2.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.2.clone.loop_header.dim.0

multiply_bitcast_fusion.2.clone.loop_header.dim.0: ; preds = %multiply_bitcast_fusion.2.clone.loop_exit.dim.1, %1
  %multiply_bitcast_fusion.2.clone.indvar.dim.0 = load i64, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %multiply_bitcast_fusion.2.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %multiply_bitcast_fusion.2.clone.loop_exit.dim.0, label %multiply_bitcast_fusion.2.clone.loop_body.dim.0

multiply_bitcast_fusion.2.clone.loop_body.dim.0:  ; preds = %multiply_bitcast_fusion.2.clone.loop_header.dim.0
  store i64 0, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.2.clone.loop_header.dim.1

multiply_bitcast_fusion.2.clone.loop_header.dim.1: ; preds = %multiply_bitcast_fusion.2.clone.loop_body.dim.1, %multiply_bitcast_fusion.2.clone.loop_body.dim.0
  %multiply_bitcast_fusion.2.clone.indvar.dim.1 = load i64, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %multiply_bitcast_fusion.2.clone.indvar.dim.1, 768
  br i1 %3, label %multiply_bitcast_fusion.2.clone.loop_exit.dim.1, label %multiply_bitcast_fusion.2.clone.loop_body.dim.1

multiply_bitcast_fusion.2.clone.loop_body.dim.1:  ; preds = %multiply_bitcast_fusion.2.clone.loop_header.dim.1
  %4 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.1
  %5 = load float, ptr %4, align 4, !invariant.load !1, !noalias !12
  %constant.488 = load float, ptr @__llvmsplit_unnamed.121, align 4
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.143 = fadd float %7, %constant.488
  %divide.29 = fdiv float %constant.488, %add.143
  %multiply.105 = fmul float %5, %divide.29
  %8 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.1
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !12
  %multiply.103 = fmul float %multiply.105, %9
  %10 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.2.clone.indvar.dim.1
  store float %multiply.103, ptr %10, align 4, !alias.scope !12
  %invar.inc5 = add nuw nsw i64 %multiply_bitcast_fusion.2.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.2.clone.loop_header.dim.1

multiply_bitcast_fusion.2.clone.loop_exit.dim.1:  ; preds = %multiply_bitcast_fusion.2.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.2.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %multiply_bitcast_fusion.2.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.2.clone.loop_header.dim.0, !llvm.loop !15

multiply_bitcast_fusion.2.clone.loop_exit.dim.0:  ; preds = %multiply_bitcast_fusion.2.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %multiply_bitcast_fusion.2.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 10}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:70, offset:0, size:524288}", !6}
!6 = !{!"XLA host kernel broadcast_select_fusion.clone AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !8}
!10 = distinct !{!10, !8}
!11 = !{i64 196608}
!12 = !{!13}
!13 = !{!"result slice: {index:70, offset:9262596096, size:196608}", !14}
!14 = !{!"XLA host kernel multiply_bitcast_fusion.2.clone AA domain"}
!15 = distinct !{!15, !8}
