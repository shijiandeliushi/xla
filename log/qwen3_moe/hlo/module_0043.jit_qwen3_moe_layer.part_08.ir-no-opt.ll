; ModuleID = '__compute_module_part_08'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@copy_bitcast_fusion.1.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 8]], [1 x [2 x i64]] [[2 x i64] [i64 8, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 24]], [1 x [2 x i64]] [[2 x i64] [i64 24, i64 32]]]
@__llvmsplit_unnamed.111 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.112 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.113 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.114 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.21.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: uwtable
define ptr @copy_bitcast_fusion.1.clone(ptr %0) #0 {
  %copy_bitcast_fusion.1.clone.invar_address.dim.2 = alloca i64, align 8
  %copy_bitcast_fusion.1.clone.invar_address.dim.1 = alloca i64, align 8
  %copy_bitcast_fusion.1.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %args_gep5 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args6 = load ptr, ptr %args_gep5, align 8
  %arg3_gep = getelementptr %XLA_CPU_KernelArg, ptr %args6, i32 3, i32 0
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %args_gep7 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args8 = load ptr, ptr %args_gep7, align 8
  %arg4_gep = getelementptr %XLA_CPU_KernelArg, ptr %args8, i32 4, i32 0
  %arg4 = load ptr, ptr %arg4_gep, align 8, !invariant.load !1, !dereferenceable !6, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @copy_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @copy_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.0

copy_bitcast_fusion.1.clone.loop_header.dim.0:    ; preds = %copy_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  %copy_bitcast_fusion.1.clone.indvar.dim.0 = load i64, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %copy_bitcast_fusion.1.clone.loop_exit.dim.0, label %copy_bitcast_fusion.1.clone.loop_body.dim.0

copy_bitcast_fusion.1.clone.loop_body.dim.0:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.0
  store i64 0, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.1

copy_bitcast_fusion.1.clone.loop_header.dim.1:    ; preds = %copy_bitcast_fusion.1.clone.loop_exit.dim.2, %copy_bitcast_fusion.1.clone.loop_body.dim.0
  %copy_bitcast_fusion.1.clone.indvar.dim.1 = load i64, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 64
  br i1 %3, label %copy_bitcast_fusion.1.clone.loop_exit.dim.1, label %copy_bitcast_fusion.1.clone.loop_body.dim.1

copy_bitcast_fusion.1.clone.loop_body.dim.1:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.1
  store i64 0, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.2

copy_bitcast_fusion.1.clone.loop_header.dim.2:    ; preds = %concatenate.6.merge, %copy_bitcast_fusion.1.clone.loop_body.dim.1
  %copy_bitcast_fusion.1.clone.indvar.dim.2 = load i64, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %copy_bitcast_fusion.1.clone.indvar.dim.2, 64
  br i1 %4, label %copy_bitcast_fusion.1.clone.loop_exit.dim.2, label %copy_bitcast_fusion.1.clone.loop_body.dim.2

copy_bitcast_fusion.1.clone.loop_body.dim.2:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.2
  br label %concatenate.pivot.32.

concat_index_from_operand_id0:                    ; preds = %concatenate.pivot.0.
  %5 = phi i64 [ 0, %concatenate.pivot.0. ]
  %6 = sub nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.2, %5
  %7 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 0
  %8 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, 0
  %9 = add i64 %6, 0
  %10 = mul nuw nsw i64 %9, 1
  %11 = add nuw nsw i64 0, %10
  %12 = mul nuw nsw i64 %8, 64
  %13 = add nuw nsw i64 %11, %12
  %14 = udiv i64 %13, 2048
  %15 = mul nuw nsw i64 %7, 1
  %16 = add nuw nsw i64 0, %15
  %17 = udiv i64 %16, 64
  %18 = add i64 %16, 0
  %19 = add i64 %13, 0
  %20 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %18, i64 %19
  %21 = load float, ptr %20, align 4, !invariant.load !1, !noalias !7
  %22 = getelementptr inbounds [1 x [64 x [32 x float]]], ptr %arg2, i64 0, i64 0, i64 %7, i64 %8
  %23 = load float, ptr %22, align 4, !invariant.load !1, !noalias !7
  %multiply.138 = fmul float %21, %23
  %24 = getelementptr inbounds [32 x [64 x float]], ptr %arg1, i64 0, i64 %8, i64 %9
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !7
  %multiply.136 = fmul float %multiply.138, %25
  %26 = mul nuw nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 1
  %27 = add nuw nsw i64 0, %26
  %28 = uitofp i64 %27 to float
  %29 = getelementptr inbounds [32 x float], ptr %arg0, i64 0, i64 %6
  %30 = load float, ptr %29, align 4, !invariant.load !1, !noalias !7
  %multiply.135 = fmul float %28, %30
  %31 = call float @llvm.cos.f32(float %multiply.135)
  %multiply.134 = fmul float %multiply.136, %31
  %32 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 0
  %33 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, 0
  %34 = add i64 %6, 32
  %35 = mul nuw nsw i64 %34, 1
  %36 = add nuw nsw i64 0, %35
  %37 = mul nuw nsw i64 %33, 64
  %38 = add nuw nsw i64 %36, %37
  %39 = udiv i64 %38, 2048
  %40 = mul nuw nsw i64 %32, 1
  %41 = add nuw nsw i64 0, %40
  %42 = udiv i64 %41, 64
  %43 = add i64 %41, 0
  %44 = add i64 %38, 0
  %45 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %43, i64 %44
  %46 = load float, ptr %45, align 4, !invariant.load !1, !noalias !7
  %47 = getelementptr inbounds [1 x [64 x [32 x float]]], ptr %arg2, i64 0, i64 0, i64 %32, i64 %33
  %48 = load float, ptr %47, align 4, !invariant.load !1, !noalias !7
  %multiply.13811 = fmul float %46, %48
  %49 = getelementptr inbounds [32 x [64 x float]], ptr %arg1, i64 0, i64 %33, i64 %34
  %50 = load float, ptr %49, align 4, !invariant.load !1, !noalias !7
  %multiply.13612 = fmul float %multiply.13811, %50
  %51 = call float @llvm.sin.f32(float %multiply.135)
  %multiply.133 = fmul float %multiply.13612, %51
  %subtract.6 = fsub float %multiply.134, %multiply.133
  br label %concatenate.6.merge

concat_index_from_operand_id1:                    ; preds = %concatenate.pivot.32.18
  %52 = phi i64 [ 32, %concatenate.pivot.32.18 ]
  %53 = sub nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.2, %52
  %54 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 0
  %55 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, 0
  %56 = add i64 %53, 0
  %57 = mul nuw nsw i64 %56, 1
  %58 = add nuw nsw i64 0, %57
  %59 = mul nuw nsw i64 %55, 64
  %60 = add nuw nsw i64 %58, %59
  %61 = udiv i64 %60, 2048
  %62 = mul nuw nsw i64 %54, 1
  %63 = add nuw nsw i64 0, %62
  %64 = udiv i64 %63, 64
  %65 = add i64 %63, 0
  %66 = add i64 %60, 0
  %67 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %65, i64 %66
  %68 = load float, ptr %67, align 4, !invariant.load !1, !noalias !7
  %69 = getelementptr inbounds [1 x [64 x [32 x float]]], ptr %arg2, i64 0, i64 0, i64 %54, i64 %55
  %70 = load float, ptr %69, align 4, !invariant.load !1, !noalias !7
  %multiply.13813 = fmul float %68, %70
  %71 = getelementptr inbounds [32 x [64 x float]], ptr %arg1, i64 0, i64 %55, i64 %56
  %72 = load float, ptr %71, align 4, !invariant.load !1, !noalias !7
  %multiply.13614 = fmul float %multiply.13813, %72
  %73 = mul nuw nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 1
  %74 = add nuw nsw i64 0, %73
  %75 = uitofp i64 %74 to float
  %76 = getelementptr inbounds [32 x float], ptr %arg0, i64 0, i64 %53
  %77 = load float, ptr %76, align 4, !invariant.load !1, !noalias !7
  %multiply.13515 = fmul float %75, %77
  %78 = call float @llvm.sin.f32(float %multiply.13515)
  %multiply.131 = fmul float %multiply.13614, %78
  %79 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 0
  %80 = add i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, 0
  %81 = add i64 %53, 32
  %82 = mul nuw nsw i64 %81, 1
  %83 = add nuw nsw i64 0, %82
  %84 = mul nuw nsw i64 %80, 64
  %85 = add nuw nsw i64 %83, %84
  %86 = udiv i64 %85, 2048
  %87 = mul nuw nsw i64 %79, 1
  %88 = add nuw nsw i64 0, %87
  %89 = udiv i64 %88, 64
  %90 = add i64 %88, 0
  %91 = add i64 %85, 0
  %92 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %90, i64 %91
  %93 = load float, ptr %92, align 4, !invariant.load !1, !noalias !7
  %94 = getelementptr inbounds [1 x [64 x [32 x float]]], ptr %arg2, i64 0, i64 0, i64 %79, i64 %80
  %95 = load float, ptr %94, align 4, !invariant.load !1, !noalias !7
  %multiply.13816 = fmul float %93, %95
  %96 = getelementptr inbounds [32 x [64 x float]], ptr %arg1, i64 0, i64 %80, i64 %81
  %97 = load float, ptr %96, align 4, !invariant.load !1, !noalias !7
  %multiply.13617 = fmul float %multiply.13816, %97
  %98 = call float @llvm.cos.f32(float %multiply.13515)
  %multiply.130 = fmul float %multiply.13617, %98
  %add.168 = fadd float %multiply.131, %multiply.130
  br label %concatenate.6.merge

concatenate.pivot.32.:                            ; preds = %copy_bitcast_fusion.1.clone.loop_body.dim.2
  %99 = icmp ult i64 %copy_bitcast_fusion.1.clone.indvar.dim.2, 32
  br i1 %99, label %concatenate.pivot.0., label %concatenate.pivot.32.18

concatenate.pivot.0.:                             ; preds = %concatenate.pivot.32.
  br label %concat_index_from_operand_id0

concatenate.pivot.32.18:                          ; preds = %concatenate.pivot.32.
  br label %concat_index_from_operand_id1

concatenate.6.merge:                              ; preds = %concat_index_from_operand_id1, %concat_index_from_operand_id0
  %100 = phi float [ %subtract.6, %concat_index_from_operand_id0 ], [ %add.168, %concat_index_from_operand_id1 ]
  %101 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg4, i64 0, i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, i64 %copy_bitcast_fusion.1.clone.indvar.dim.2
  store float %100, ptr %101, align 4, !alias.scope !7
  %invar.inc10 = add nuw nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.2, 1
  store i64 %invar.inc10, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.2

copy_bitcast_fusion.1.clone.loop_exit.dim.2:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.2
  %invar.inc9 = add nuw nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.1, 1
  store i64 %invar.inc9, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.1, !llvm.loop !10

copy_bitcast_fusion.1.clone.loop_exit.dim.1:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %copy_bitcast_fusion.1.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %copy_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %copy_bitcast_fusion.1.clone.loop_header.dim.0, !llvm.loop !12

copy_bitcast_fusion.1.clone.loop_exit.dim.0:      ; preds = %copy_bitcast_fusion.1.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %copy_bitcast_fusion.1.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.cos.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sin.f32(float) #1

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.21.clone(ptr %0) #0 {
  %select_bitcast_fusion.21.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.21.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.21.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg0 = load ptr, ptr %arg0_gep, align 8, !invariant.load !1, !dereferenceable !13, !align !3
  %args_gep1 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args2 = load ptr, ptr %args_gep1, align 8
  %arg1_gep = getelementptr %XLA_CPU_KernelArg, ptr %args2, i32 1, i32 0
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !14, !align !3
  %args_gep3 = getelementptr inbounds nuw %XLA_CPU_KernelCallFrame, ptr %0, i32 0, i32 3
  %args4 = load ptr, ptr %args_gep3, align 8
  %arg2_gep = getelementptr %XLA_CPU_KernelArg, ptr %args4, i32 2, i32 0
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !15, !align !3
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.21.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.21.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.21.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.0

select_bitcast_fusion.21.clone.loop_header.dim.0: ; preds = %select_bitcast_fusion.21.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.21.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.21.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.21.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.21.clone.loop_exit.dim.0, label %select_bitcast_fusion.21.clone.loop_body.dim.0

select_bitcast_fusion.21.clone.loop_body.dim.0:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.21.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.1

select_bitcast_fusion.21.clone.loop_header.dim.1: ; preds = %select_bitcast_fusion.21.clone.loop_exit.dim.2, %select_bitcast_fusion.21.clone.loop_body.dim.0
  %select_bitcast_fusion.21.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.21.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.21.clone.indvar.dim.1, 768
  br i1 %3, label %select_bitcast_fusion.21.clone.loop_exit.dim.1, label %select_bitcast_fusion.21.clone.loop_body.dim.1

select_bitcast_fusion.21.clone.loop_body.dim.1:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.21.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.2

select_bitcast_fusion.21.clone.loop_header.dim.2: ; preds = %select_bitcast_fusion.21.clone.loop_body.dim.2, %select_bitcast_fusion.21.clone.loop_body.dim.1
  %select_bitcast_fusion.21.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.21.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.21.clone.indvar.dim.2, 2048
  br i1 %4, label %select_bitcast_fusion.21.clone.loop_exit.dim.2, label %select_bitcast_fusion.21.clone.loop_body.dim.2

select_bitcast_fusion.21.clone.loop_body.dim.2:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.21.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 0
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !16
  %constant.552 = load i32, ptr @__llvmsplit_unnamed.113, align 4
  %8 = icmp slt i32 %7, %constant.552
  %9 = zext i1 %8 to i8
  %constant.551 = load i32, ptr @__llvmsplit_unnamed.112, align 4
  %10 = add i32 %7, %constant.551
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.552
  %14 = zext i1 %13 to i8
  %constant.550 = load i32, ptr @__llvmsplit_unnamed.114, align 4
  %15 = icmp sle i32 %12, %constant.550
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [768 x [2048 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.21.clone.indvar.dim.1, i64 %select_bitcast_fusion.21.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !16
  %constant.549 = load float, ptr @__llvmsplit_unnamed.111, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.549
  %28 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.21.clone.indvar.dim.0, i64 %select_bitcast_fusion.21.clone.indvar.dim.1, i64 %select_bitcast_fusion.21.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !16
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.21.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.21.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.2

select_bitcast_fusion.21.clone.loop_exit.dim.2:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.21.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.21.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.1, !llvm.loop !19

select_bitcast_fusion.21.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.21.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.21.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.21.clone.loop_header.dim.0, !llvm.loop !20

select_bitcast_fusion.21.clone.loop_exit.dim.0:   ; preds = %select_bitcast_fusion.21.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.21.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 8}
!1 = !{}
!2 = !{i64 128}
!3 = !{i64 64}
!4 = !{i64 8192}
!5 = !{i64 655360}
!6 = !{i64 524288}
!7 = !{!8}
!8 = !{!"result slice: {index:70, offset:1703936, size:524288}", !9}
!9 = !{!"XLA host kernel copy_bitcast_fusion.1.clone AA domain"}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !11}
!13 = !{i64 805306368}
!14 = !{i64 32768}
!15 = !{i64 402653184}
!16 = !{!17}
!17 = !{!"result slice: {index:70, offset:0, size:402653184}", !18}
!18 = !{!"XLA host kernel select_bitcast_fusion.21.clone AA domain"}
!19 = distinct !{!19, !11}
!20 = distinct !{!20, !11}
