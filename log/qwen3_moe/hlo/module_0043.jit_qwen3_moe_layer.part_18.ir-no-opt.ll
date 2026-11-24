; ModuleID = '__compute_module_part_18'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.22 = private unnamed_addr constant [4 x i8] c"\00\00\80\FF"
@__llvmsplit_unnamed.120 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@multiply_bitcast_fusion.1.clone_parallel_bounds = private constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #0

; Function Attrs: uwtable
define ptr @slice_reduce_fusion(ptr %0) #1 {
  %reduce_function_parameter_addresses = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr = alloca float, align 4
  %arg_addr5 = alloca float, align 4
  %arg_addr = alloca float, align 4
  %reduce.56.inner.invar_address.reduction_dim.2 = alloca i64, align 8
  %accumulator_0 = alloca float, align 4
  %slice_reduce_fusion.invar_address.dim.1 = alloca i64, align 8
  %slice_reduce_fusion.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %slice_reduce_fusion.invar_address.dim.0, align 4
  br label %slice_reduce_fusion.loop_header.dim.0

slice_reduce_fusion.loop_header.dim.0:            ; preds = %slice_reduce_fusion.loop_exit.dim.1, %1
  %slice_reduce_fusion.indvar.dim.0 = load i64, ptr %slice_reduce_fusion.invar_address.dim.0, align 4
  %2 = icmp uge i64 %slice_reduce_fusion.indvar.dim.0, 1
  br i1 %2, label %slice_reduce_fusion.loop_exit.dim.0, label %slice_reduce_fusion.loop_body.dim.0

slice_reduce_fusion.loop_body.dim.0:              ; preds = %slice_reduce_fusion.loop_header.dim.0
  store i64 0, ptr %slice_reduce_fusion.invar_address.dim.1, align 4
  br label %slice_reduce_fusion.loop_header.dim.1

slice_reduce_fusion.loop_header.dim.1:            ; preds = %reduce.56.inner.loop_exit.reduction_dim.2, %slice_reduce_fusion.loop_body.dim.0
  %slice_reduce_fusion.indvar.dim.1 = load i64, ptr %slice_reduce_fusion.invar_address.dim.1, align 4
  %3 = icmp uge i64 %slice_reduce_fusion.indvar.dim.1, 64
  br i1 %3, label %slice_reduce_fusion.loop_exit.dim.1, label %slice_reduce_fusion.loop_body.dim.1

slice_reduce_fusion.loop_body.dim.1:              ; preds = %slice_reduce_fusion.loop_header.dim.1
  %constant.439 = load float, ptr @__llvmsplit_unnamed.22, align 4
  store float %constant.439, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.56.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.56.inner.loop_header.reduction_dim.2

reduce.56.inner.loop_header.reduction_dim.2:      ; preds = %reduce.56.inner.loop_body.reduction_dim.2, %slice_reduce_fusion.loop_body.dim.1
  %reduce.56.inner.indvar.reduction_dim.2 = load i64, ptr %reduce.56.inner.invar_address.reduction_dim.2, align 4
  %4 = icmp uge i64 %reduce.56.inner.indvar.reduction_dim.2, 8
  br i1 %4, label %reduce.56.inner.loop_exit.reduction_dim.2, label %reduce.56.inner.loop_body.reduction_dim.2

reduce.56.inner.loop_body.reduction_dim.2:        ; preds = %reduce.56.inner.loop_header.reduction_dim.2
  %5 = load float, ptr %accumulator_0, align 4
  %6 = add i64 %slice_reduce_fusion.indvar.dim.0, 0
  %7 = add i64 %slice_reduce_fusion.indvar.dim.1, 0
  %8 = add i64 %reduce.56.inner.indvar.reduction_dim.2, 0
  %9 = getelementptr inbounds [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 %8
  %10 = load float, ptr %9, align 4, !invariant.load !1, !noalias !5
  store float %5, ptr %arg_addr, align 4
  store float %10, ptr %arg_addr5, align 4
  %11 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %11, align 8
  %12 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr5, ptr %12, align 8
  call void @reduce.56(ptr %reduce_function_return_value_addr, ptr null, ptr %reduce_function_parameter_addresses, ptr null, ptr null, ptr null)
  %13 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %13, ptr %accumulator_0, align 4
  %invar.inc4 = add nuw nsw i64 %reduce.56.inner.indvar.reduction_dim.2, 1
  store i64 %invar.inc4, ptr %reduce.56.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.56.inner.loop_header.reduction_dim.2

reduce.56.inner.loop_exit.reduction_dim.2:        ; preds = %reduce.56.inner.loop_header.reduction_dim.2
  %14 = load float, ptr %accumulator_0, align 4
  %15 = getelementptr inbounds [1 x [64 x float]], ptr %arg1, i64 0, i64 0, i64 %slice_reduce_fusion.indvar.dim.1
  store float %14, ptr %15, align 4, !alias.scope !5
  %invar.inc3 = add nuw nsw i64 %slice_reduce_fusion.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %slice_reduce_fusion.invar_address.dim.1, align 4
  br label %slice_reduce_fusion.loop_header.dim.1

slice_reduce_fusion.loop_exit.dim.1:              ; preds = %slice_reduce_fusion.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %slice_reduce_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %slice_reduce_fusion.invar_address.dim.0, align 4
  br label %slice_reduce_fusion.loop_header.dim.0, !llvm.loop !8

slice_reduce_fusion.loop_exit.dim.0:              ; preds = %slice_reduce_fusion.loop_header.dim.0
  br label %return

return:                                           ; preds = %slice_reduce_fusion.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: alwaysinline uwtable
define internal void @reduce.56(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #2 {
entry:
  %maximum.263 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %Arg_0.261 = load ptr, ptr %0, align 8, !dereferenceable !10, !align !10
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %Arg_1.262 = load ptr, ptr %1, align 8, !dereferenceable !10, !align !10
  %2 = load float, ptr %Arg_0.261, align 4, !alias.scope !11, !noalias !14
  %3 = load float, ptr %Arg_1.262, align 4, !alias.scope !16, !noalias !14
  %4 = call reassoc float @llvm.maximum.f32(float %2, float %3)
  store float %4, ptr %maximum.263, align 4, !alias.scope !14
  %load_ret_value = load float, ptr %maximum.263, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maximum.f32(float, float) #0

; Function Attrs: uwtable
define ptr @multiply_bitcast_fusion.1.clone(ptr %0) #1 {
  %multiply_bitcast_fusion.1.clone.invar_address.dim.1 = alloca i64, align 8
  %multiply_bitcast_fusion.1.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !18, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !18, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !18, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.1.clone.loop_header.dim.0

multiply_bitcast_fusion.1.clone.loop_header.dim.0: ; preds = %multiply_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  %multiply_bitcast_fusion.1.clone.indvar.dim.0 = load i64, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %multiply_bitcast_fusion.1.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %multiply_bitcast_fusion.1.clone.loop_exit.dim.0, label %multiply_bitcast_fusion.1.clone.loop_body.dim.0

multiply_bitcast_fusion.1.clone.loop_body.dim.0:  ; preds = %multiply_bitcast_fusion.1.clone.loop_header.dim.0
  store i64 0, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.1.clone.loop_header.dim.1

multiply_bitcast_fusion.1.clone.loop_header.dim.1: ; preds = %multiply_bitcast_fusion.1.clone.loop_body.dim.1, %multiply_bitcast_fusion.1.clone.loop_body.dim.0
  %multiply_bitcast_fusion.1.clone.indvar.dim.1 = load i64, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %multiply_bitcast_fusion.1.clone.indvar.dim.1, 768
  br i1 %3, label %multiply_bitcast_fusion.1.clone.loop_exit.dim.1, label %multiply_bitcast_fusion.1.clone.loop_body.dim.1

multiply_bitcast_fusion.1.clone.loop_body.dim.1:  ; preds = %multiply_bitcast_fusion.1.clone.loop_header.dim.1
  %4 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.1
  %5 = load float, ptr %4, align 4, !invariant.load !1, !noalias !19
  %constant.475 = load float, ptr @__llvmsplit_unnamed.120, align 4
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.138 = fadd float %7, %constant.475
  %divide.28 = fdiv float %constant.475, %add.138
  %multiply.102 = fmul float %5, %divide.28
  %8 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.1
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !19
  %multiply.101 = fmul float %multiply.102, %9
  %10 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.1.clone.indvar.dim.1
  store float %multiply.101, ptr %10, align 4, !alias.scope !19
  %invar.inc5 = add nuw nsw i64 %multiply_bitcast_fusion.1.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.1.clone.loop_header.dim.1

multiply_bitcast_fusion.1.clone.loop_exit.dim.1:  ; preds = %multiply_bitcast_fusion.1.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.1.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %multiply_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.1.clone.loop_header.dim.0, !llvm.loop !22

multiply_bitcast_fusion.1.clone.loop_exit.dim.0:  ; preds = %multiply_bitcast_fusion.1.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %multiply_bitcast_fusion.1.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #2 = { alwaysinline uwtable "denormal-fp-math"="preserve-sign" "frame-pointer"="none" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 18}
!1 = !{}
!2 = !{i64 32768}
!3 = !{i64 64}
!4 = !{i64 256}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:9664266240, size:256}", !7}
!7 = !{!"XLA host kernel slice_reduce_fusion AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = !{i64 4}
!11 = !{!12}
!12 = !{!"buffer: {index:43, offset:0, size:4}", !13}
!13 = !{!"XLA global AA domain"}
!14 = !{!15}
!15 = !{!"buffer: {index:45, offset:0, size:4}", !13}
!16 = !{!17}
!17 = !{!"buffer: {index:44, offset:0, size:4}", !13}
!18 = !{i64 196608}
!19 = !{!20}
!20 = !{!"result slice: {index:70, offset:9262399488, size:196608}", !21}
!21 = !{!"XLA host kernel multiply_bitcast_fusion.1.clone AA domain"}
!22 = distinct !{!22, !9}
