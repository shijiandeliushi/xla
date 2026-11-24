; ModuleID = '__compute_module_part_17'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.20 = private unnamed_addr constant [4 x i8] c"\FF\FF\FF\7F"
@__llvmsplit_unnamed.21 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.119 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@multiply_bitcast_fusion.clone_parallel_bounds = private constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #0

; Function Attrs: uwtable
define void @compare-greater-than.6(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #1 {
entry:
  %select_compare_fusion = alloca i8, align 1
  %0 = getelementptr inbounds ptr, ptr %params, i64 2
  %p.1.lhs.3 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %1 = getelementptr inbounds ptr, ptr %params, i64 3
  %p.1.rhs.4 = load ptr, ptr %1, align 8, !dereferenceable !1, !align !1
  %2 = getelementptr inbounds ptr, ptr %params, i64 1
  %p.0.rhs.2 = load ptr, ptr %2, align 8, !dereferenceable !1, !align !1
  %3 = getelementptr inbounds ptr, ptr %params, i64 0
  %p.0.lhs.1 = load ptr, ptr %3, align 8, !dereferenceable !1, !align !1
  %4 = load float, ptr %p.0.lhs.1, align 4, !alias.scope !2, !noalias !5
  %5 = bitcast float %4 to i32
  %constant.326 = load i32, ptr @__llvmsplit_unnamed.21, align 4
  %6 = icmp slt i32 %5, %constant.326
  %7 = zext i1 %6 to i8
  %constant.325 = load i32, ptr @__llvmsplit_unnamed.20, align 4
  %8 = xor i32 %constant.325, %5
  %9 = trunc i8 %7 to i1
  %10 = select i1 %9, i32 %8, i32 %5
  %11 = load float, ptr %p.0.rhs.2, align 4, !alias.scope !7, !noalias !5
  %12 = bitcast float %11 to i32
  %constant.3261 = load i32, ptr @__llvmsplit_unnamed.21, align 4
  %13 = icmp slt i32 %12, %constant.3261
  %14 = zext i1 %13 to i8
  %constant.3252 = load i32, ptr @__llvmsplit_unnamed.20, align 4
  %15 = xor i32 %constant.3252, %12
  %16 = trunc i8 %14 to i1
  %17 = select i1 %16, i32 %15, i32 %12
  %18 = icmp sgt i32 %10, %17
  %19 = zext i1 %18 to i8
  store i8 %19, ptr %select_compare_fusion, align 1, !alias.scope !5
  %load_ret_value = load i8, ptr %select_compare_fusion, align 1
  store i8 %load_ret_value, ptr %retval, align 1
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: uwtable
define ptr @multiply_bitcast_fusion.clone(ptr %0) #2 {
  %multiply_bitcast_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %multiply_bitcast_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %multiply_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.clone.loop_header.dim.0

multiply_bitcast_fusion.clone.loop_header.dim.0:  ; preds = %multiply_bitcast_fusion.clone.loop_exit.dim.1, %1
  %multiply_bitcast_fusion.clone.indvar.dim.0 = load i64, ptr %multiply_bitcast_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %multiply_bitcast_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %multiply_bitcast_fusion.clone.loop_exit.dim.0, label %multiply_bitcast_fusion.clone.loop_body.dim.0

multiply_bitcast_fusion.clone.loop_body.dim.0:    ; preds = %multiply_bitcast_fusion.clone.loop_header.dim.0
  store i64 0, ptr %multiply_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.clone.loop_header.dim.1

multiply_bitcast_fusion.clone.loop_header.dim.1:  ; preds = %multiply_bitcast_fusion.clone.loop_body.dim.1, %multiply_bitcast_fusion.clone.loop_body.dim.0
  %multiply_bitcast_fusion.clone.indvar.dim.1 = load i64, ptr %multiply_bitcast_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %multiply_bitcast_fusion.clone.indvar.dim.1, 768
  br i1 %3, label %multiply_bitcast_fusion.clone.loop_exit.dim.1, label %multiply_bitcast_fusion.clone.loop_body.dim.1

multiply_bitcast_fusion.clone.loop_body.dim.1:    ; preds = %multiply_bitcast_fusion.clone.loop_header.dim.1
  %4 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.clone.indvar.dim.1
  %5 = load float, ptr %4, align 4, !invariant.load !9, !noalias !12
  %constant.462 = load float, ptr @__llvmsplit_unnamed.119, align 4
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.134 = fadd float %7, %constant.462
  %divide.27 = fdiv float %constant.462, %add.134
  %multiply.99 = fmul float %5, %divide.27
  %8 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.clone.indvar.dim.1
  %9 = load float, ptr %8, align 4, !invariant.load !9, !noalias !12
  %multiply.98 = fmul float %multiply.99, %9
  %10 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.clone.indvar.dim.1
  store float %multiply.98, ptr %10, align 4, !alias.scope !12
  %invar.inc5 = add nuw nsw i64 %multiply_bitcast_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %multiply_bitcast_fusion.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.clone.loop_header.dim.1

multiply_bitcast_fusion.clone.loop_exit.dim.1:    ; preds = %multiply_bitcast_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %multiply_bitcast_fusion.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.clone.loop_header.dim.0, !llvm.loop !15

multiply_bitcast_fusion.clone.loop_exit.dim.0:    ; preds = %multiply_bitcast_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %multiply_bitcast_fusion.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { uwtable "denormal-fp-math"="preserve-sign" "frame-pointer"="none" }
attributes #2 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 17}
!1 = !{i64 4}
!2 = !{!3}
!3 = !{!"buffer: {index:67, offset:0, size:4}", !4}
!4 = !{!"XLA global AA domain"}
!5 = !{!6}
!6 = !{!"buffer: {index:12, offset:0, size:1}", !4}
!7 = !{!8}
!8 = !{!"buffer: {index:66, offset:0, size:4}", !4}
!9 = !{}
!10 = !{i64 196608}
!11 = !{i64 64}
!12 = !{!13}
!13 = !{!"result slice: {index:70, offset:9262202880, size:196608}", !14}
!14 = !{!"XLA host kernel multiply_bitcast_fusion.clone AA domain"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
