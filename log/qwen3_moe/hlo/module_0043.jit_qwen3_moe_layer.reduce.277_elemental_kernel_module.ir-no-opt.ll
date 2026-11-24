; ModuleID = '__compute_module_reduce.277_elemental_kernel_module'
source_filename = "__compute_module_reduce.277_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@0 = private unnamed_addr constant [4 x i8] zeroinitializer, align 4
@1 = private unnamed_addr constant [4 x i8] c"\00\00\80\FF", align 4

; Function Attrs: uwtable
define ptr @reduce.277_kernel(ptr %0) #0 {
  %reduce_function_parameter_addresses = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr = alloca float, align 4
  %arg_addr7 = alloca float, align 4
  %arg_addr = alloca float, align 4
  %reduce.277.inner.invar_address.reduction_dim.2 = alloca i64, align 8
  %accumulator_0 = alloca float, align 4
  %reduce.277.invar_address.dim.1 = alloca i64, align 8
  %reduce.277.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %reduce.277.invar_address.dim.0, align 4
  br label %reduce.277.loop_header.dim.0

reduce.277.loop_header.dim.0:                     ; preds = %reduce.277.loop_exit.dim.1, %1
  %reduce.277.indvar.dim.0 = load i64, ptr %reduce.277.invar_address.dim.0, align 4
  %2 = icmp uge i64 %reduce.277.indvar.dim.0, 1
  br i1 %2, label %reduce.277.loop_exit.dim.0, label %reduce.277.loop_body.dim.0

reduce.277.loop_body.dim.0:                       ; preds = %reduce.277.loop_header.dim.0
  store i64 0, ptr %reduce.277.invar_address.dim.1, align 4
  br label %reduce.277.loop_header.dim.1

reduce.277.loop_header.dim.1:                     ; preds = %reduce.277.inner.loop_exit.reduction_dim.2, %reduce.277.loop_body.dim.0
  %reduce.277.indvar.dim.1 = load i64, ptr %reduce.277.invar_address.dim.1, align 4
  %3 = icmp uge i64 %reduce.277.indvar.dim.1, 64
  br i1 %3, label %reduce.277.loop_exit.dim.1, label %reduce.277.loop_body.dim.1

reduce.277.loop_body.dim.1:                       ; preds = %reduce.277.loop_header.dim.1
  %4 = load float, ptr %arg1, align 4, !invariant.load !1, !noalias !6
  store float %4, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.277.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.277.inner.loop_header.reduction_dim.2

reduce.277.inner.loop_header.reduction_dim.2:     ; preds = %reduce.277.inner.loop_body.reduction_dim.2, %reduce.277.loop_body.dim.1
  %reduce.277.inner.indvar.reduction_dim.2 = load i64, ptr %reduce.277.inner.invar_address.reduction_dim.2, align 4
  %5 = icmp uge i64 %reduce.277.inner.indvar.reduction_dim.2, 8
  br i1 %5, label %reduce.277.inner.loop_exit.reduction_dim.2, label %reduce.277.inner.loop_body.reduction_dim.2

reduce.277.inner.loop_body.reduction_dim.2:       ; preds = %reduce.277.inner.loop_header.reduction_dim.2
  %6 = load float, ptr %accumulator_0, align 4
  %7 = getelementptr inbounds [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.indvar.dim.1, i64 %reduce.277.inner.indvar.reduction_dim.2
  %8 = load float, ptr %7, align 4, !invariant.load !1, !noalias !6
  store float %6, ptr %arg_addr, align 4
  store float %8, ptr %arg_addr7, align 4
  %9 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %9, align 8
  %10 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr7, ptr %10, align 8
  call void @region_7.276(ptr %reduce_function_return_value_addr, ptr null, ptr %reduce_function_parameter_addresses, ptr null, ptr null, ptr null)
  %11 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %11, ptr %accumulator_0, align 4
  %invar.inc6 = add nuw nsw i64 %reduce.277.inner.indvar.reduction_dim.2, 1
  store i64 %invar.inc6, ptr %reduce.277.inner.invar_address.reduction_dim.2, align 4
  br label %reduce.277.inner.loop_header.reduction_dim.2

reduce.277.inner.loop_exit.reduction_dim.2:       ; preds = %reduce.277.inner.loop_header.reduction_dim.2
  %12 = load float, ptr %accumulator_0, align 4
  %13 = getelementptr inbounds [1 x [64 x float]], ptr %arg2, i64 0, i64 0, i64 %reduce.277.indvar.dim.1
  store float %12, ptr %13, align 4, !alias.scope !6
  %invar.inc5 = add nuw nsw i64 %reduce.277.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %reduce.277.invar_address.dim.1, align 4
  br label %reduce.277.loop_header.dim.1

reduce.277.loop_exit.dim.1:                       ; preds = %reduce.277.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %reduce.277.indvar.dim.0, 1
  store i64 %invar.inc, ptr %reduce.277.invar_address.dim.0, align 4
  br label %reduce.277.loop_header.dim.0, !llvm.loop !9

reduce.277.loop_exit.dim.0:                       ; preds = %reduce.277.loop_header.dim.0
  br label %return

return:                                           ; preds = %reduce.277.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: alwaysinline uwtable
define internal void @region_7.276(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #1 {
entry:
  %add.275 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %Arg_0.273 = load ptr, ptr %0, align 8, !dereferenceable !4, !align !4
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %Arg_1.274 = load ptr, ptr %1, align 8, !dereferenceable !4, !align !4
  %2 = load float, ptr %Arg_0.273, align 4, !alias.scope !11, !noalias !14
  %3 = load float, ptr %Arg_1.274, align 4, !alias.scope !16, !noalias !14
  %add.2751 = fadd reassoc float %2, %3
  store float %add.2751, ptr %add.275, align 4, !alias.scope !14
  %load_ret_value = load float, ptr %add.275, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { alwaysinline uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 29}
!1 = !{}
!2 = !{i64 2048}
!3 = !{i64 64}
!4 = !{i64 4}
!5 = !{i64 256}
!6 = !{!7}
!7 = !{!"result slice: {index:70, offset:9264168960, size:256}", !8}
!8 = !{!"XLA host kernel reduce.277_kernel AA domain"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.unroll.disable"}
!11 = !{!12}
!12 = !{!"buffer: {index:68, offset:0, size:4}", !13}
!13 = !{!"XLA global AA domain"}
!14 = !{!15}
!15 = !{!"buffer: {index:15, offset:0, size:4}", !13}
!16 = !{!17}
!17 = !{!"buffer: {index:69, offset:0, size:4}", !13}
