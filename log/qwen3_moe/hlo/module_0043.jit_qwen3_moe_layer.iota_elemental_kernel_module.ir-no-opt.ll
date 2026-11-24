; ModuleID = '__compute_module_iota_elemental_kernel_module'
source_filename = "__compute_module_iota_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@0 = private unnamed_addr constant [4 x i8] zeroinitializer, align 4
@1 = private unnamed_addr constant [4 x i8] c"\00\00\80\FF", align 4

; Function Attrs: uwtable
define ptr @iota_kernel(ptr %0) #0 {
  %iota.invar_address.dim.2 = alloca i64, align 8
  %iota.invar_address.dim.1 = alloca i64, align 8
  %iota.invar_address.dim.0 = alloca i64, align 8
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
  store i64 0, ptr %iota.invar_address.dim.0, align 4
  br label %iota.loop_header.dim.0

iota.loop_header.dim.0:                           ; preds = %iota.loop_exit.dim.1, %1
  %iota.indvar.dim.0 = load i64, ptr %iota.invar_address.dim.0, align 4
  %2 = icmp uge i64 %iota.indvar.dim.0, 1
  br i1 %2, label %iota.loop_exit.dim.0, label %iota.loop_body.dim.0

iota.loop_body.dim.0:                             ; preds = %iota.loop_header.dim.0
  store i64 0, ptr %iota.invar_address.dim.1, align 4
  br label %iota.loop_header.dim.1

iota.loop_header.dim.1:                           ; preds = %iota.loop_exit.dim.2, %iota.loop_body.dim.0
  %iota.indvar.dim.1 = load i64, ptr %iota.invar_address.dim.1, align 4
  %3 = icmp uge i64 %iota.indvar.dim.1, 64
  br i1 %3, label %iota.loop_exit.dim.1, label %iota.loop_body.dim.1

iota.loop_body.dim.1:                             ; preds = %iota.loop_header.dim.1
  store i64 0, ptr %iota.invar_address.dim.2, align 4
  br label %iota.loop_header.dim.2

iota.loop_header.dim.2:                           ; preds = %iota.loop_body.dim.2, %iota.loop_body.dim.1
  %iota.indvar.dim.2 = load i64, ptr %iota.invar_address.dim.2, align 4
  %4 = icmp uge i64 %iota.indvar.dim.2, 128
  br i1 %4, label %iota.loop_exit.dim.2, label %iota.loop_body.dim.2

iota.loop_body.dim.2:                             ; preds = %iota.loop_header.dim.2
  %5 = mul nuw nsw i64 %iota.indvar.dim.2, 1
  %6 = add nuw nsw i64 0, %5
  %7 = trunc i64 %6 to i32
  %8 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg0, i64 0, i64 0, i64 %iota.indvar.dim.1, i64 %iota.indvar.dim.2
  store i32 %7, ptr %8, align 4, !alias.scope !4
  %invar.inc2 = add nuw nsw i64 %iota.indvar.dim.2, 1
  store i64 %invar.inc2, ptr %iota.invar_address.dim.2, align 4
  br label %iota.loop_header.dim.2

iota.loop_exit.dim.2:                             ; preds = %iota.loop_header.dim.2
  %invar.inc1 = add nuw nsw i64 %iota.indvar.dim.1, 1
  store i64 %invar.inc1, ptr %iota.invar_address.dim.1, align 4
  br label %iota.loop_header.dim.1, !llvm.loop !7

iota.loop_exit.dim.1:                             ; preds = %iota.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %iota.indvar.dim.0, 1
  store i64 %invar.inc, ptr %iota.invar_address.dim.0, align 4
  br label %iota.loop_header.dim.0, !llvm.loop !9

iota.loop_exit.dim.0:                             ; preds = %iota.loop_header.dim.0
  br label %return

return:                                           ; preds = %iota.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 32768}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:70, offset:9664200704, size:32768}", !6}
!6 = !{!"XLA host kernel iota_kernel AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !8}
