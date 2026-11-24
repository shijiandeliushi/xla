; ModuleID = '__compute_module_part_01'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.4 = private unnamed_addr constant [4 x i8] c"\BD7\865"
@__llvmsplit_unnamed.5 = private unnamed_addr constant [4 x i8] c"\00\00\00:"
@__llvmsplit_unnamed.6 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.125 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@multiply_bitcast_fusion.6.clone_parallel_bounds = private constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: uwtable
define ptr @add_rsqrt_fusion.3(ptr %0) #0 {
  %reduce_function_parameter_addresses = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr = alloca float, align 4
  %arg_addr5 = alloca float, align 4
  %arg_addr = alloca float, align 4
  %reduce.60.inner.invar_address.reduction_dim.2 = alloca i64, align 8
  %accumulator_0 = alloca float, align 4
  %add_rsqrt_fusion.3.invar_address.dim.1 = alloca i64, align 8
  %add_rsqrt_fusion.3.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %add_rsqrt_fusion.3.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.3.loop_header.dim.0

add_rsqrt_fusion.3.loop_header.dim.0:             ; preds = %add_rsqrt_fusion.3.loop_exit.dim.1, %1
  %add_rsqrt_fusion.3.indvar.dim.0 = load i64, ptr %add_rsqrt_fusion.3.invar_address.dim.0, align 4
  %2 = icmp uge i64 %add_rsqrt_fusion.3.indvar.dim.0, 1
  br i1 %2, label %add_rsqrt_fusion.3.loop_exit.dim.0, label %add_rsqrt_fusion.3.loop_body.dim.0

add_rsqrt_fusion.3.loop_body.dim.0:               ; preds = %add_rsqrt_fusion.3.loop_header.dim.0
  store i64 0, ptr %add_rsqrt_fusion.3.invar_address.dim.1, align 4
  br label %add_rsqrt_fusion.3.loop_header.dim.1

add_rsqrt_fusion.3.loop_header.dim.1:             ; preds = %reduce.60.inner.loop_exit.reduction_dim.2, %add_rsqrt_fusion.3.loop_body.dim.0
  %add_rsqrt_fusion.3.indvar.dim.1 = load i64, ptr %add_rsqrt_fusion.3.invar_address.dim.1, align 4
  %3 = icmp uge i64 %add_rsqrt_fusion.3.indvar.dim.1, 64
  br i1 %3, label %add_rsqrt_fusion.3.loop_exit.dim.1, label %add_rsqrt_fusion.3.loop_body.dim.1

add_rsqrt_fusion.3.loop_body.dim.1:               ; preds = %add_rsqrt_fusion.3.loop_header.dim.1
  %constant.457 = load float, ptr @__llvmsplit_unnamed.6, align 4
  store float %constant.457, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.60.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.60.inner.loop_header.reduction_dim.2

reduce.60.inner.loop_header.reduction_dim.2:      ; preds = %reduce.60.inner.loop_body.reduction_dim.2, %add_rsqrt_fusion.3.loop_body.dim.1
  %reduce.60.inner.indvar.reduction_dim.2 = load i64, ptr %reduce.60.inner.invar_address.reduction_dim.2, align 4
  %4 = icmp uge i64 %reduce.60.inner.indvar.reduction_dim.2, 2
  br i1 %4, label %reduce.60.inner.loop_exit.reduction_dim.2, label %reduce.60.inner.loop_body.reduction_dim.2

reduce.60.inner.loop_body.reduction_dim.2:        ; preds = %reduce.60.inner.loop_header.reduction_dim.2
  %5 = load float, ptr %accumulator_0, align 4
  %6 = getelementptr inbounds [1 x [64 x [2 x float]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.3.indvar.dim.1, i64 %reduce.60.inner.indvar.reduction_dim.2
  %7 = load float, ptr %6, align 4, !invariant.load !1, !noalias !5
  store float %5, ptr %arg_addr, align 4
  store float %7, ptr %arg_addr5, align 4
  %8 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %8, align 8
  %9 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr5, ptr %9, align 8
  call void @reduce.60(ptr %reduce_function_return_value_addr, ptr null, ptr %reduce_function_parameter_addresses, ptr null, ptr null, ptr null)
  %10 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %10, ptr %accumulator_0, align 4
  %invar.inc4 = add nuw nsw i64 %reduce.60.inner.indvar.reduction_dim.2, 1
  store i64 %invar.inc4, ptr %reduce.60.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.60.inner.loop_header.reduction_dim.2

reduce.60.inner.loop_exit.reduction_dim.2:        ; preds = %reduce.60.inner.loop_header.reduction_dim.2
  %11 = load float, ptr %accumulator_0, align 4
  %constant.456 = load float, ptr @__llvmsplit_unnamed.5, align 4
  %multiply.89 = fmul float %11, %constant.456
  %constant.455 = load float, ptr @__llvmsplit_unnamed.4, align 4
  %add.124 = fadd float %multiply.89, %constant.455
  %12 = call float @llvm.sqrt.f32(float %add.124)
  %13 = fdiv float 1.000000e+00, %12
  %14 = getelementptr inbounds [1 x [64 x float]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.3.indvar.dim.1
  store float %13, ptr %14, align 4, !alias.scope !5
  %invar.inc3 = add nuw nsw i64 %add_rsqrt_fusion.3.indvar.dim.1, 1
  store i64 %invar.inc3, ptr %add_rsqrt_fusion.3.invar_address.dim.1, align 4
  br label %add_rsqrt_fusion.3.loop_header.dim.1

add_rsqrt_fusion.3.loop_exit.dim.1:               ; preds = %add_rsqrt_fusion.3.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %add_rsqrt_fusion.3.indvar.dim.0, 1
  store i64 %invar.inc, ptr %add_rsqrt_fusion.3.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.3.loop_header.dim.0, !llvm.loop !8

add_rsqrt_fusion.3.loop_exit.dim.0:               ; preds = %add_rsqrt_fusion.3.loop_header.dim.0
  br label %return

return:                                           ; preds = %add_rsqrt_fusion.3.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: alwaysinline uwtable
define internal void @reduce.60(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #1 {
entry:
  %add.68 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %Arg_0.78 = load ptr, ptr %0, align 8, !dereferenceable !10, !align !10
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %Arg_1.71 = load ptr, ptr %1, align 8, !dereferenceable !10, !align !10
  %2 = load float, ptr %Arg_0.78, align 4, !alias.scope !11, !noalias !14
  %3 = load float, ptr %Arg_1.71, align 4, !alias.scope !16, !noalias !14
  %add.681 = fadd reassoc float %2, %3
  store float %add.681, ptr %add.68, align 4, !alias.scope !14
  %load_ret_value = load float, ptr %add.68, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #2

; Function Attrs: uwtable
define ptr @multiply_bitcast_fusion.6.clone(ptr %0) #0 {
  %multiply_bitcast_fusion.6.clone.invar_address.dim.1 = alloca i64, align 8
  %multiply_bitcast_fusion.6.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.6.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.6.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.6.clone.loop_header.dim.0

multiply_bitcast_fusion.6.clone.loop_header.dim.0: ; preds = %multiply_bitcast_fusion.6.clone.loop_exit.dim.1, %1
  %multiply_bitcast_fusion.6.clone.indvar.dim.0 = load i64, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %multiply_bitcast_fusion.6.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %multiply_bitcast_fusion.6.clone.loop_exit.dim.0, label %multiply_bitcast_fusion.6.clone.loop_body.dim.0

multiply_bitcast_fusion.6.clone.loop_body.dim.0:  ; preds = %multiply_bitcast_fusion.6.clone.loop_header.dim.0
  store i64 0, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.6.clone.loop_header.dim.1

multiply_bitcast_fusion.6.clone.loop_header.dim.1: ; preds = %multiply_bitcast_fusion.6.clone.loop_body.dim.1, %multiply_bitcast_fusion.6.clone.loop_body.dim.0
  %multiply_bitcast_fusion.6.clone.indvar.dim.1 = load i64, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %multiply_bitcast_fusion.6.clone.indvar.dim.1, 768
  br i1 %3, label %multiply_bitcast_fusion.6.clone.loop_exit.dim.1, label %multiply_bitcast_fusion.6.clone.loop_body.dim.1

multiply_bitcast_fusion.6.clone.loop_body.dim.1:  ; preds = %multiply_bitcast_fusion.6.clone.loop_header.dim.1
  %4 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.1
  %5 = load float, ptr %4, align 4, !invariant.load !1, !noalias !19
  %constant.540 = load float, ptr @__llvmsplit_unnamed.125, align 4
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.159 = fadd float %7, %constant.540
  %divide.33 = fdiv float %constant.540, %add.159
  %multiply.113 = fmul float %5, %divide.33
  %8 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.1
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !19
  %multiply.112 = fmul float %multiply.113, %9
  %10 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.0, i64 %multiply_bitcast_fusion.6.clone.indvar.dim.1
  store float %multiply.112, ptr %10, align 4, !alias.scope !19
  %invar.inc5 = add nuw nsw i64 %multiply_bitcast_fusion.6.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.1, align 4
  br label %multiply_bitcast_fusion.6.clone.loop_header.dim.1

multiply_bitcast_fusion.6.clone.loop_exit.dim.1:  ; preds = %multiply_bitcast_fusion.6.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.6.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %multiply_bitcast_fusion.6.clone.invar_address.dim.0, align 4
  br label %multiply_bitcast_fusion.6.clone.loop_header.dim.0, !llvm.loop !22

multiply_bitcast_fusion.6.clone.loop_exit.dim.0:  ; preds = %multiply_bitcast_fusion.6.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %multiply_bitcast_fusion.6.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { alwaysinline uwtable "denormal-fp-math"="preserve-sign" "frame-pointer"="none" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 1}
!1 = !{}
!2 = !{i64 512}
!3 = !{i64 64}
!4 = !{i64 256}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:0, size:256}", !7}
!7 = !{!"XLA host kernel add_rsqrt_fusion.3 AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = !{i64 4}
!11 = !{!12}
!12 = !{!"buffer: {index:31, offset:0, size:4}", !13}
!13 = !{!"XLA global AA domain"}
!14 = !{!15}
!15 = !{!"buffer: {index:33, offset:0, size:4}", !13}
!16 = !{!17}
!17 = !{!"buffer: {index:32, offset:0, size:4}", !13}
!18 = !{i64 196608}
!19 = !{!20}
!20 = !{!"result slice: {index:70, offset:9261416448, size:196608}", !21}
!21 = !{!"XLA host kernel multiply_bitcast_fusion.6.clone AA domain"}
!22 = distinct !{!22, !9}
