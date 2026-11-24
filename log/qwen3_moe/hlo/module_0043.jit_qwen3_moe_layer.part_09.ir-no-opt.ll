; ModuleID = '__compute_module_part_09'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@broadcast_bitcast_fusion.1.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 8]], [1 x [2 x i64]] [[2 x i64] [i64 8, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 24]], [1 x [2 x i64]] [[2 x i64] [i64 24, i64 32]]]
@__llvmsplit_unnamed.83 = private unnamed_addr constant [4 x i8] c"\00\00\C0\7F"
@__llvmsplit_unnamed.84 = private unnamed_addr constant [4 x i8] c"\80\00\00\00"
@__llvmsplit_unnamed.85 = private unnamed_addr constant [4 x i8] zeroinitializer
@__llvmsplit_unnamed.86 = private unnamed_addr constant [4 x i8] c"\7F\00\00\00"
@select_bitcast_fusion.10.clone_parallel_bounds = private constant [4 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 16]], [1 x [2 x i64]] [[2 x i64] [i64 16, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 48]], [1 x [2 x i64]] [[2 x i64] [i64 48, i64 64]]]

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.cos.f32(float) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sin.f32(float) #0

; Function Attrs: uwtable
define ptr @broadcast_bitcast_fusion.1.clone(ptr %0) #1 {
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.2 = alloca i64, align 8
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.1 = alloca i64, align 8
  %broadcast_bitcast_fusion.1.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @broadcast_bitcast_fusion.1.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.0

broadcast_bitcast_fusion.1.clone.loop_header.dim.0: ; preds = %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  %broadcast_bitcast_fusion.1.clone.indvar.dim.0 = load i64, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %broadcast_bitcast_fusion.1.clone.loop_exit.dim.0, label %broadcast_bitcast_fusion.1.clone.loop_body.dim.0

broadcast_bitcast_fusion.1.clone.loop_body.dim.0: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.0
  store i64 0, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.1

broadcast_bitcast_fusion.1.clone.loop_header.dim.1: ; preds = %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2, %broadcast_bitcast_fusion.1.clone.loop_body.dim.0
  %broadcast_bitcast_fusion.1.clone.indvar.dim.1 = load i64, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.1, 64
  br i1 %3, label %broadcast_bitcast_fusion.1.clone.loop_exit.dim.1, label %broadcast_bitcast_fusion.1.clone.loop_body.dim.1

broadcast_bitcast_fusion.1.clone.loop_body.dim.1: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.1
  store i64 0, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.2

broadcast_bitcast_fusion.1.clone.loop_header.dim.2: ; preds = %concatenate.5.merge, %broadcast_bitcast_fusion.1.clone.loop_body.dim.1
  %broadcast_bitcast_fusion.1.clone.indvar.dim.2 = load i64, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.2, 64
  br i1 %4, label %broadcast_bitcast_fusion.1.clone.loop_exit.dim.2, label %broadcast_bitcast_fusion.1.clone.loop_body.dim.2

broadcast_bitcast_fusion.1.clone.loop_body.dim.2: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.2
  %5 = mul nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.2, 1
  %6 = add nuw nsw i64 0, %5
  %7 = udiv i64 %6, 64
  %8 = mul nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.1, 1
  %9 = add nuw nsw i64 0, %8
  %10 = udiv i64 %9, 64
  %11 = mul nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.0, 1
  %12 = add nuw nsw i64 0, %11
  %13 = urem i64 %12, 8
  %14 = udiv i64 %12, 8
  %15 = udiv i64 %14, 4
  br label %concatenate.pivot.32.

concat_index_from_operand_id0:                    ; preds = %concatenate.pivot.0.
  %16 = phi i64 [ 0, %concatenate.pivot.0. ]
  %17 = sub nsw i64 %6, %16
  %18 = add i64 %9, 0
  %19 = add i64 %14, 0
  %20 = add i64 %17, 0
  %21 = mul nuw nsw i64 %20, 1
  %22 = add nuw nsw i64 0, %21
  %23 = mul nuw nsw i64 %19, 64
  %24 = add nuw nsw i64 %22, %23
  %25 = udiv i64 %24, 256
  %26 = mul nuw nsw i64 %18, 1
  %27 = add nuw nsw i64 0, %26
  %28 = udiv i64 %27, 64
  %29 = add i64 %27, 0
  %30 = add i64 %24, 2048
  %31 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %29, i64 %30
  %32 = load float, ptr %31, align 4, !invariant.load !1, !noalias !7
  %33 = getelementptr inbounds [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %18, i64 %19
  %34 = load float, ptr %33, align 4, !invariant.load !1, !noalias !7
  %multiply.126 = fmul float %32, %34
  %35 = getelementptr inbounds [4 x [64 x float]], ptr %arg0, i64 0, i64 %19, i64 %20
  %36 = load float, ptr %35, align 4, !invariant.load !1, !noalias !7
  %multiply.125 = fmul float %multiply.126, %36
  %37 = mul nuw nsw i64 %9, 1
  %38 = add nuw nsw i64 0, %37
  %39 = uitofp i64 %38 to float
  %40 = getelementptr inbounds [32 x float], ptr %arg2, i64 0, i64 %17
  %41 = load float, ptr %40, align 4, !invariant.load !1, !noalias !7
  %multiply.127 = fmul float %39, %41
  %42 = call float @llvm.cos.f32(float %multiply.127)
  %multiply.124 = fmul float %multiply.125, %42
  %43 = add i64 %9, 0
  %44 = add i64 %14, 0
  %45 = add i64 %17, 32
  %46 = mul nuw nsw i64 %45, 1
  %47 = add nuw nsw i64 0, %46
  %48 = mul nuw nsw i64 %44, 64
  %49 = add nuw nsw i64 %47, %48
  %50 = udiv i64 %49, 256
  %51 = mul nuw nsw i64 %43, 1
  %52 = add nuw nsw i64 0, %51
  %53 = udiv i64 %52, 64
  %54 = add i64 %52, 0
  %55 = add i64 %49, 2048
  %56 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %54, i64 %55
  %57 = load float, ptr %56, align 4, !invariant.load !1, !noalias !7
  %58 = getelementptr inbounds [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %43, i64 %44
  %59 = load float, ptr %58, align 4, !invariant.load !1, !noalias !7
  %multiply.12611 = fmul float %57, %59
  %60 = getelementptr inbounds [4 x [64 x float]], ptr %arg0, i64 0, i64 %44, i64 %45
  %61 = load float, ptr %60, align 4, !invariant.load !1, !noalias !7
  %multiply.12512 = fmul float %multiply.12611, %61
  %62 = call float @llvm.sin.f32(float %multiply.127)
  %multiply.123 = fmul float %multiply.12512, %62
  %subtract.5 = fsub float %multiply.124, %multiply.123
  br label %concatenate.5.merge

concat_index_from_operand_id1:                    ; preds = %concatenate.pivot.32.18
  %63 = phi i64 [ 32, %concatenate.pivot.32.18 ]
  %64 = sub nsw i64 %6, %63
  %65 = add i64 %9, 0
  %66 = add i64 %14, 0
  %67 = add i64 %64, 0
  %68 = mul nuw nsw i64 %67, 1
  %69 = add nuw nsw i64 0, %68
  %70 = mul nuw nsw i64 %66, 64
  %71 = add nuw nsw i64 %69, %70
  %72 = udiv i64 %71, 256
  %73 = mul nuw nsw i64 %65, 1
  %74 = add nuw nsw i64 0, %73
  %75 = udiv i64 %74, 64
  %76 = add i64 %74, 0
  %77 = add i64 %71, 2048
  %78 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %76, i64 %77
  %79 = load float, ptr %78, align 4, !invariant.load !1, !noalias !7
  %80 = getelementptr inbounds [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %65, i64 %66
  %81 = load float, ptr %80, align 4, !invariant.load !1, !noalias !7
  %multiply.12613 = fmul float %79, %81
  %82 = getelementptr inbounds [4 x [64 x float]], ptr %arg0, i64 0, i64 %66, i64 %67
  %83 = load float, ptr %82, align 4, !invariant.load !1, !noalias !7
  %multiply.12514 = fmul float %multiply.12613, %83
  %84 = mul nuw nsw i64 %9, 1
  %85 = add nuw nsw i64 0, %84
  %86 = uitofp i64 %85 to float
  %87 = getelementptr inbounds [32 x float], ptr %arg2, i64 0, i64 %64
  %88 = load float, ptr %87, align 4, !invariant.load !1, !noalias !7
  %multiply.12715 = fmul float %86, %88
  %89 = call float @llvm.sin.f32(float %multiply.12715)
  %multiply.122 = fmul float %multiply.12514, %89
  %90 = add i64 %9, 0
  %91 = add i64 %14, 0
  %92 = add i64 %64, 32
  %93 = mul nuw nsw i64 %92, 1
  %94 = add nuw nsw i64 0, %93
  %95 = mul nuw nsw i64 %91, 64
  %96 = add nuw nsw i64 %94, %95
  %97 = udiv i64 %96, 256
  %98 = mul nuw nsw i64 %90, 1
  %99 = add nuw nsw i64 0, %98
  %100 = udiv i64 %99, 64
  %101 = add i64 %99, 0
  %102 = add i64 %96, 2048
  %103 = getelementptr inbounds [64 x [2560 x float]], ptr %arg3, i64 0, i64 %101, i64 %102
  %104 = load float, ptr %103, align 4, !invariant.load !1, !noalias !7
  %105 = getelementptr inbounds [1 x [64 x [4 x float]]], ptr %arg1, i64 0, i64 0, i64 %90, i64 %91
  %106 = load float, ptr %105, align 4, !invariant.load !1, !noalias !7
  %multiply.12616 = fmul float %104, %106
  %107 = getelementptr inbounds [4 x [64 x float]], ptr %arg0, i64 0, i64 %91, i64 %92
  %108 = load float, ptr %107, align 4, !invariant.load !1, !noalias !7
  %multiply.12517 = fmul float %multiply.12616, %108
  %109 = call float @llvm.cos.f32(float %multiply.12715)
  %multiply.121 = fmul float %multiply.12517, %109
  %add.167 = fadd float %multiply.122, %multiply.121
  br label %concatenate.5.merge

concatenate.pivot.32.:                            ; preds = %broadcast_bitcast_fusion.1.clone.loop_body.dim.2
  %110 = icmp ult i64 %6, 32
  br i1 %110, label %concatenate.pivot.0., label %concatenate.pivot.32.18

concatenate.pivot.0.:                             ; preds = %concatenate.pivot.32.
  br label %concat_index_from_operand_id0

concatenate.pivot.32.18:                          ; preds = %concatenate.pivot.32.
  br label %concat_index_from_operand_id1

concatenate.5.merge:                              ; preds = %concat_index_from_operand_id1, %concat_index_from_operand_id0
  %111 = phi float [ %subtract.5, %concat_index_from_operand_id0 ], [ %add.167, %concat_index_from_operand_id1 ]
  %112 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg4, i64 0, i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.0, i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.1, i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.2
  store float %111, ptr %112, align 4, !alias.scope !7
  %invar.inc10 = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.2, 1
  store i64 %invar.inc10, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.2, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.2

broadcast_bitcast_fusion.1.clone.loop_exit.dim.2: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.2
  %invar.inc9 = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.1, 1
  store i64 %invar.inc9, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.1, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.1, !llvm.loop !10

broadcast_bitcast_fusion.1.clone.loop_exit.dim.1: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %broadcast_bitcast_fusion.1.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_bitcast_fusion.1.clone.invar_address.dim.0, align 4
  br label %broadcast_bitcast_fusion.1.clone.loop_header.dim.0, !llvm.loop !12

broadcast_bitcast_fusion.1.clone.loop_exit.dim.0: ; preds = %broadcast_bitcast_fusion.1.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %broadcast_bitcast_fusion.1.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: uwtable
define ptr @select_bitcast_fusion.10.clone(ptr %0) #1 {
  %select_bitcast_fusion.10.clone.invar_address.dim.2 = alloca i64, align 8
  %select_bitcast_fusion.10.clone.invar_address.dim.1 = alloca i64, align 8
  %select_bitcast_fusion.10.clone.invar_address.dim.0 = alloca i64, align 8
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
  %lo_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.10.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [4 x [1 x [2 x i64]]], ptr @select_bitcast_fusion.10.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %select_bitcast_fusion.10.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.0

select_bitcast_fusion.10.clone.loop_header.dim.0: ; preds = %select_bitcast_fusion.10.clone.loop_exit.dim.1, %1
  %select_bitcast_fusion.10.clone.indvar.dim.0 = load i64, ptr %select_bitcast_fusion.10.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %select_bitcast_fusion.10.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %select_bitcast_fusion.10.clone.loop_exit.dim.0, label %select_bitcast_fusion.10.clone.loop_body.dim.0

select_bitcast_fusion.10.clone.loop_body.dim.0:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.0
  store i64 0, ptr %select_bitcast_fusion.10.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.1

select_bitcast_fusion.10.clone.loop_header.dim.1: ; preds = %select_bitcast_fusion.10.clone.loop_exit.dim.2, %select_bitcast_fusion.10.clone.loop_body.dim.0
  %select_bitcast_fusion.10.clone.indvar.dim.1 = load i64, ptr %select_bitcast_fusion.10.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %select_bitcast_fusion.10.clone.indvar.dim.1, 2048
  br i1 %3, label %select_bitcast_fusion.10.clone.loop_exit.dim.1, label %select_bitcast_fusion.10.clone.loop_body.dim.1

select_bitcast_fusion.10.clone.loop_body.dim.1:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.1
  store i64 0, ptr %select_bitcast_fusion.10.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.2

select_bitcast_fusion.10.clone.loop_header.dim.2: ; preds = %select_bitcast_fusion.10.clone.loop_body.dim.2, %select_bitcast_fusion.10.clone.loop_body.dim.1
  %select_bitcast_fusion.10.clone.indvar.dim.2 = load i64, ptr %select_bitcast_fusion.10.clone.invar_address.dim.2, align 4
  %4 = icmp uge i64 %select_bitcast_fusion.10.clone.indvar.dim.2, 768
  br i1 %4, label %select_bitcast_fusion.10.clone.loop_exit.dim.2, label %select_bitcast_fusion.10.clone.loop_body.dim.2

select_bitcast_fusion.10.clone.loop_body.dim.2:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.2
  %5 = add i64 %select_bitcast_fusion.10.clone.indvar.dim.0, 0
  %6 = getelementptr inbounds [1 x [64 x [128 x i32]]], ptr %arg1, i64 0, i64 0, i64 %5, i64 4
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !16
  %constant.505 = load i32, ptr @__llvmsplit_unnamed.85, align 4
  %8 = icmp slt i32 %7, %constant.505
  %9 = zext i1 %8 to i8
  %constant.504 = load i32, ptr @__llvmsplit_unnamed.84, align 4
  %10 = add i32 %7, %constant.504
  %11 = trunc i8 %9 to i1
  %12 = select i1 %11, i32 %10, i32 %7
  %13 = icmp sge i32 %12, %constant.505
  %14 = zext i1 %13 to i8
  %constant.503 = load i32, ptr @__llvmsplit_unnamed.86, align 4
  %15 = icmp sle i32 %12, %constant.503
  %16 = zext i1 %15 to i8
  %17 = and i8 %14, %16
  %18 = sext i32 %12 to i64
  %19 = icmp sge i64 0, %18
  %20 = select i1 %19, i64 0, i64 %18
  %21 = icmp sle i64 127, %20
  %22 = select i1 %21, i64 127, i64 %20
  %23 = add i64 0, %22
  %24 = getelementptr inbounds [128 x [2048 x [768 x float]]], ptr %arg0, i64 0, i64 %23, i64 %select_bitcast_fusion.10.clone.indvar.dim.1, i64 %select_bitcast_fusion.10.clone.indvar.dim.2
  %25 = load float, ptr %24, align 4, !invariant.load !1, !noalias !16
  %constant.502 = load float, ptr @__llvmsplit_unnamed.83, align 4
  %26 = trunc i8 %17 to i1
  %27 = select i1 %26, float %25, float %constant.502
  %28 = getelementptr inbounds [64 x [2048 x [768 x float]]], ptr %arg2, i64 0, i64 %select_bitcast_fusion.10.clone.indvar.dim.0, i64 %select_bitcast_fusion.10.clone.indvar.dim.1, i64 %select_bitcast_fusion.10.clone.indvar.dim.2
  store float %27, ptr %28, align 4, !alias.scope !16
  %invar.inc6 = add nuw nsw i64 %select_bitcast_fusion.10.clone.indvar.dim.2, 1
  store i64 %invar.inc6, ptr %select_bitcast_fusion.10.clone.invar_address.dim.2, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.2

select_bitcast_fusion.10.clone.loop_exit.dim.2:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.2
  %invar.inc5 = add nuw nsw i64 %select_bitcast_fusion.10.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %select_bitcast_fusion.10.clone.invar_address.dim.1, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.1, !llvm.loop !19

select_bitcast_fusion.10.clone.loop_exit.dim.1:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %select_bitcast_fusion.10.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %select_bitcast_fusion.10.clone.invar_address.dim.0, align 4
  br label %select_bitcast_fusion.10.clone.loop_header.dim.0, !llvm.loop !20

select_bitcast_fusion.10.clone.loop_exit.dim.0:   ; preds = %select_bitcast_fusion.10.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %select_bitcast_fusion.10.clone.loop_exit.dim.0
  ret ptr null
}

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 9}
!1 = !{}
!2 = !{i64 1024}
!3 = !{i64 64}
!4 = !{i64 128}
!5 = !{i64 655360}
!6 = !{i64 524288}
!7 = !{!8}
!8 = !{!"result slice: {index:70, offset:1179648, size:524288}", !9}
!9 = !{!"XLA host kernel broadcast_bitcast_fusion.1.clone AA domain"}
!10 = distinct !{!10, !11}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !11}
!13 = !{i64 805306368}
!14 = !{i64 32768}
!15 = !{i64 402653184}
!16 = !{!17}
!17 = !{!"result slice: {index:70, offset:4831838208, size:402653184}", !18}
!18 = !{!"XLA host kernel select_bitcast_fusion.10.clone AA domain"}
!19 = distinct !{!19, !11}
!20 = distinct !{!20, !11}
