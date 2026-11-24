; ModuleID = '__compute_module_part_07'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.10 = private unnamed_addr constant [4 x i8] c"\BD7\865"
@__llvmsplit_unnamed.11 = private unnamed_addr constant [4 x i8] c"\00\00\80<"
@__llvmsplit_unnamed.12 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.124 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@multiply_bitcast_fusion.5.clone_parallel_bounds = private constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #0

; Function Attrs: uwtable
define ptr @add_rsqrt_fusion.1(ptr %0) #1 {
  %reduce_function_parameter_addresses = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr = alloca float, align 4
  %arg_addr6 = alloca float, align 4
  %arg_addr = alloca float, align 4
  %reduce.58.inner.invar_address.reduction_dim.3 = alloca i64, align 8
  %accumulator_0 = alloca float, align 4
  %add_rsqrt_fusion.1.invar_address.dim.2 = alloca i64, align 8
  %add_rsqrt_fusion.1.invar_address.dim.1 = alloca i64, align 8
  %add_rsqrt_fusion.1.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %add_rsqrt_fusion.1.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.0

add_rsqrt_fusion.1.loop_header.dim.0:             ; preds = %add_rsqrt_fusion.1.loop_exit.dim.1, %1
  %add_rsqrt_fusion.1.indvar.dim.0 = load i64, ptr %add_rsqrt_fusion.1.invar_address.dim.0, align 4
  %2 = icmp uge i64 %add_rsqrt_fusion.1.indvar.dim.0, 1
  br i1 %2, label %add_rsqrt_fusion.1.loop_exit.dim.0, label %add_rsqrt_fusion.1.loop_body.dim.0

add_rsqrt_fusion.1.loop_body.dim.0:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.0
  store i64 0, ptr %add_rsqrt_fusion.1.invar_address.dim.1, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.1

add_rsqrt_fusion.1.loop_header.dim.1:             ; preds = %add_rsqrt_fusion.1.loop_exit.dim.2, %add_rsqrt_fusion.1.loop_body.dim.0
  %add_rsqrt_fusion.1.indvar.dim.1 = load i64, ptr %add_rsqrt_fusion.1.invar_address.dim.1, align 4
  %3 = icmp uge i64 %add_rsqrt_fusion.1.indvar.dim.1, 64
  br i1 %3, label %add_rsqrt_fusion.1.loop_exit.dim.1, label %add_rsqrt_fusion.1.loop_body.dim.1

add_rsqrt_fusion.1.loop_body.dim.1:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.1
  store i64 0, ptr %add_rsqrt_fusion.1.invar_address.dim.2, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.2

add_rsqrt_fusion.1.loop_header.dim.2:             ; preds = %reduce.58.inner.loop_exit.reduction_dim.3, %add_rsqrt_fusion.1.loop_body.dim.1
  %add_rsqrt_fusion.1.indvar.dim.2 = load i64, ptr %add_rsqrt_fusion.1.invar_address.dim.2, align 4
  %4 = icmp uge i64 %add_rsqrt_fusion.1.indvar.dim.2, 4
  br i1 %4, label %add_rsqrt_fusion.1.loop_exit.dim.2, label %add_rsqrt_fusion.1.loop_body.dim.2

add_rsqrt_fusion.1.loop_body.dim.2:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.2
  %constant.449 = load float, ptr @__llvmsplit_unnamed.12, align 4
  store float %constant.449, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.58.inner.invar_address.reduction_dim.3, align 4
  br label %reduce.58.inner.loop_header.reduction_dim.3

reduce.58.inner.loop_header.reduction_dim.3:      ; preds = %reduce.58.inner.loop_body.reduction_dim.3, %add_rsqrt_fusion.1.loop_body.dim.2
  %reduce.58.inner.indvar.reduction_dim.3 = load i64, ptr %reduce.58.inner.invar_address.reduction_dim.3, align 4
  %5 = icmp uge i64 %reduce.58.inner.indvar.reduction_dim.3, 2
  br i1 %5, label %reduce.58.inner.loop_exit.reduction_dim.3, label %reduce.58.inner.loop_body.reduction_dim.3

reduce.58.inner.loop_body.reduction_dim.3:        ; preds = %reduce.58.inner.loop_header.reduction_dim.3
  %6 = load float, ptr %accumulator_0, align 4
  %7 = getelementptr inbounds [1 x [64 x [4 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.1.indvar.dim.1, i64 %add_rsqrt_fusion.1.indvar.dim.2, i64 %reduce.58.inner.indvar.reduction_dim.3
  %8 = load float, ptr %7, align 4, !invariant.load !1, !noalias !5
  store float %6, ptr %arg_addr, align 4
  store float %8, ptr %arg_addr6, align 4
  %9 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %9, align 8
  %10 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr6, ptr %10, align 8
  call void @reduce.58(ptr %reduce_function_return_value_addr, ptr null, ptr %reduce_function_parameter_addresses, ptr null, ptr null, ptr null)
  %11 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %11, ptr %accumulator_0, align 4
  %invar.inc5 = add nuw nsw i64 %reduce.58.inner.indvar.reduction_dim.3, 1
  store i64 %invar.inc5, ptr %reduce.58.inner.invar_address.reduction_dim.3, align 4
  br label %reduce.58.inner.loop_header.reduction_dim.3

reduce.58.inner.loop_exit.reduction_dim.3:        ; preds = %reduce.58.inner.loop_header.reduction_dim.3
  %12 = load float, ptr %accumulator_0, align 4
  %constant.447 = load float, ptr @__llvmsplit_unnamed.11, align 4
  %multiply.72 = fmul float %12, %constant.447
  %constant.448 = load float, ptr @__llvmsplit_unnamed.10, align 4
  %add.121 = fadd float %multiply.72, %constant.448
  %13 = call float @llvm.sqrt.f32(float %add.121)
  %14 = fdiv float 1.000000e+00, %13
  %15 = getelementptr inbounds [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.1.indvar.dim.1, i64 %add_rsqrt_fusion.1.indvar.dim.2
  store float %14, ptr %15, align 4, !alias.scope !5
  %invar.inc4 = add nuw nsw i64 %add_rsqrt_fusion.1.indvar.dim.2, 1
  store i64 %invar.inc4, ptr %add_rsqrt_fusion.1.invar_address.dim.2, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.2

add_rsqrt_fusion.1.loop_exit.dim.2:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.2
  %invar.inc3 = add nuw nsw i64 %add_rsqrt_fusion.1.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %add_rsqrt_fusion.1.invar_address.dim.1, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.1, !llvm.loop !8

add_rsqrt_fusion.1.loop_exit.dim.1:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %add_rsqrt_fusion.1.indvar.dim.0, 1
  store i64 %invar.inc, ptr %add_rsqrt_fusion.1.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.1.loop_header.dim.0, !llvm.loop !10

add_rsqrt_fusion.1.loop_exit.dim.0:               ; preds = %add_rsqrt_fusion.1.loop_header.dim.0
  br label %return

return:                                           ; preds = %add_rsqrt_fusion.1.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: alwaysinline uwtable
define internal void @reduce.58(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #2 {
entry:
  %add.70 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %Arg_0.80 = load ptr, ptr %0, align 8, !dereferenceable !11, !align !11
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %Arg_1.73 = load ptr, ptr %1, align 8, !dereferenceable !11, !align !11
  %2 = load float, ptr %Arg_0.80, align 4, !alias.scope !12, !noalias !15
  %3 = load float, ptr %Arg_1.73, align 4, !alias.scope !17, !noalias !15
  %add.701 = fadd reassoc float %2, %3
  store float %add.701, ptr %add.70, align 4, !alias.scope !15
  %load_ret_value = load float, ptr %add.70, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #0

; Function Attrs: uwtable
define ptr @multiply_bitcast_fusion.5.clone(ptr %0) #1 {
  %multiply_bitcast_fusion.5.clone.invar_address.dim.1 = alloca i64, align 8
  %multiply_bitcast_fusion.5.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !19, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !19, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !19, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.5.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.5.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.5.clone.loop_header.dim.0

multiply_bitcast_fusion.5.clone.loop_header.dim.0: ; preds = %multiply_bitcast_fusion.5.clone.loop_exit.dim.1, %1
  %multiply_bitcast_fusion.5.clone.indvar.dim.0 = load i64, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %multiply_bitcast_fusion.5.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %multiply_bitcast_fusion.5.clone.loop_exit.dim.0, label %multiply_bitcast_fusion.5.clone.loop_body.dim.0

multiply_bitcast_fusion.5.clone.loop_body.dim.0:  ; preds = %multiply_bitcast_fusion.5.clone.loop_header.dim.0
  store i64 0, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.5.clone.loop_header.dim.1

multiply_bitcast_fusion.5.clone.loop_header.dim.1: ; preds = %multiply_bitcast_fusion.5.clone.loop_body.dim.1, %multiply_bitcast_fusion.5.clone.loop_body.dim.0
  %multiply_bitcast_fusion.5.clone.indvar.dim.1 = load i64, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %multiply_bitcast_fusion.5.clone.indvar.dim.1, 768
  br i1 %3, label %multiply_bitcast_fusion.5.clone.loop_exit.dim.1, label %multiply_bitcast_fusion.5.clone.loop_body.dim.1

multiply_bitcast_fusion.5.clone.loop_body.dim.1:  ; preds = %multiply_bitcast_fusion.5.clone.loop_header.dim.1
  %4 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.1
  %5 = load float, ptr %4, align 4, !invariant.load !1, !noalias !20
  %constant.527 = load float, ptr @__llvmsplit_unnamed.124, align 4
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.155 = fadd float %7, %constant.527
  %divide.32 = fdiv float %constant.527, %add.155
  %multiply.111 = fmul float %5, %divide.32
  %8 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.1
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !20
  %multiply.110 = fmul float %multiply.111, %9
  %10 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.5.clone.indvar.dim.1
  store float %multiply.110, ptr %10, align 4, !alias.scope !20
  %invar.inc5 = add nuw nsw i64 %multiply_bitcast_fusion.5.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.5.clone.loop_header.dim.1

multiply_bitcast_fusion.5.clone.loop_exit.dim.1:  ; preds = %multiply_bitcast_fusion.5.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.5.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %multiply_bitcast_fusion.5.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.5.clone.loop_header.dim.0, !llvm.loop !23

multiply_bitcast_fusion.5.clone.loop_exit.dim.0:  ; preds = %multiply_bitcast_fusion.5.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %multiply_bitcast_fusion.5.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #2 = { alwaysinline uwtable "denormal-fp-math"="preserve-sign" "frame-pointer"="none" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 7}
!1 = !{}
!2 = !{i64 2048}
!3 = !{i64 64}
!4 = !{i64 1024}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:2228224, size:1024}", !7}
!7 = !{!"XLA host kernel add_rsqrt_fusion.1 AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = distinct !{!10, !9}
!11 = !{i64 4}
!12 = !{!13}
!13 = !{!"buffer: {index:37, offset:0, size:4}", !14}
!14 = !{!"XLA global AA domain"}
!15 = !{!16}
!16 = !{!"buffer: {index:39, offset:0, size:4}", !14}
!17 = !{!18}
!18 = !{!"buffer: {index:38, offset:0, size:4}", !14}
!19 = !{i64 196608}
!20 = !{!21}
!21 = !{!"result slice: {index:70, offset:9261613056, size:196608}", !22}
!22 = !{!"XLA host kernel multiply_bitcast_fusion.5.clone AA domain"}
!23 = distinct !{!23, !9}
