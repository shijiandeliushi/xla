; ModuleID = '__compute_module_dynamic-slice.5_elemental_kernel_module'
source_filename = "__compute_module_dynamic-slice.5_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@0 = private unnamed_addr constant [4 x i8] zeroinitializer, align 4

; Function Attrs: uwtable
define ptr @dynamic-slice.5_kernel(ptr %0) #0 {
  %dynamic-slice.5.invar_address.dim.1 = alloca i64, align 8
  %dynamic-slice.5.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !2
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  %args_gep5 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args6 = load ptr, ptr %args_gep5, align 8
  %arg3_gep = getelementptr %XLA_CPU_KernelArg, ptr %args6, i32 3, i32 0
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !2
  store i64 0, ptr %dynamic-slice.5.invar_address.dim.0, align 4
  br label %dynamic-slice.5.loop_header.dim.0

dynamic-slice.5.loop_header.dim.0:                ; preds = %dynamic-slice.5.loop_exit.dim.1, %1
  %dynamic-slice.5.indvar.dim.0 = load i64, ptr %dynamic-slice.5.invar_address.dim.0, align 4
  %2 = icmp uge i64 %dynamic-slice.5.indvar.dim.0, 1
  br i1 %2, label %dynamic-slice.5.loop_exit.dim.0, label %dynamic-slice.5.loop_body.dim.0

dynamic-slice.5.loop_body.dim.0:                  ; preds = %dynamic-slice.5.loop_header.dim.0
  store i64 0, ptr %dynamic-slice.5.invar_address.dim.1, align 4
  br label %dynamic-slice.5.loop_header.dim.1

dynamic-slice.5.loop_header.dim.1:                ; preds = %dynamic-slice.5.loop_body.dim.1, %dynamic-slice.5.loop_body.dim.0
  %dynamic-slice.5.indvar.dim.1 = load i64, ptr %dynamic-slice.5.invar_address.dim.1, align 4
  %3 = icmp uge i64 %dynamic-slice.5.indvar.dim.1, 2
  br i1 %3, label %dynamic-slice.5.loop_exit.dim.1, label %dynamic-slice.5.loop_body.dim.1

dynamic-slice.5.loop_body.dim.1:                  ; preds = %dynamic-slice.5.loop_header.dim.1
  %4 = load i32, ptr %arg1, align 4, !invariant.load !1, !noalias !5
  %5 = sext i32 %4 to i64
  %6 = icmp sge i64 0, %5
  %7 = select i1 %6, i64 0, i64 %5
  %8 = icmp sle i64 7, %7
  %dynamic-slice.5.start_idx0 = select i1 %8, i64 7, i64 %7
  %9 = load i32, ptr %arg2, align 4, !invariant.load !1, !noalias !5
  %10 = sext i32 %9 to i64
  %11 = icmp sge i64 0, %10
  %12 = select i1 %11, i64 0, i64 %10
  %13 = icmp sle i64 0, %12
  %dynamic-slice.5.start_idx1 = select i1 %13, i64 0, i64 %12
  %14 = add i64 %dynamic-slice.5.start_idx0, %dynamic-slice.5.indvar.dim.0
  %15 = add i64 %dynamic-slice.5.start_idx1, %dynamic-slice.5.indvar.dim.1
  %16 = getelementptr inbounds [8 x [2 x i32]], ptr %arg0, i64 0, i64 %14, i64 %15
  %17 = load i32, ptr %16, align 4, !invariant.load !1, !noalias !5
  %18 = getelementptr inbounds [1 x [2 x i32]], ptr %arg3, i64 0, i64 0, i64 %dynamic-slice.5.indvar.dim.1
  store i32 %17, ptr %18, align 4, !alias.scope !5
  %invar.inc7 = add nuw nsw i64 %dynamic-slice.5.indvar.dim.1, 1
  store i64 %invar.inc7, ptr %dynamic-slice.5.invar_address.dim.1, align 4
  br label %dynamic-slice.5.loop_header.dim.1

dynamic-slice.5.loop_exit.dim.1:                  ; preds = %dynamic-slice.5.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %dynamic-slice.5.indvar.dim.0, 1
  store i64 %invar.inc, ptr %dynamic-slice.5.invar_address.dim.0, align 4
  br label %dynamic-slice.5.loop_header.dim.0, !llvm.loop !8

dynamic-slice.5.loop_exit.dim.0:                  ; preds = %dynamic-slice.5.loop_header.dim.0
  br label %return

return:                                           ; preds = %dynamic-slice.5.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{i64 4}
!4 = !{i64 8}
!5 = !{!6}
!6 = !{!"result slice: {index:1, offset:0, size:8}", !7}
!7 = !{!"XLA host kernel dynamic-slice.5_kernel AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
