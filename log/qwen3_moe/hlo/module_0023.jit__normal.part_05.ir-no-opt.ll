; ModuleID = '__compute_module_part_05'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

@__llvmsplit_unnamed.12 = private unnamed_addr constant [4 x i8] c"\F3\04\B5?"
@__llvmsplit_unnamed.13 = private unnamed_addr constant [4 x i8] c"\FF\FF\7F\BF"
@__llvmsplit_unnamed.14 = private unnamed_addr constant [4 x i8] c"\00\00\00@"
@__llvmsplit_unnamed.15 = private unnamed_addr constant [4 x i8] c"\00\00\80\BF"
@__llvmsplit_unnamed.16 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@__llvmsplit_unnamed.17 = private unnamed_addr constant [4 x i8] c"\09\00\00\00"
@__llvmsplit_unnamed.18 = private unnamed_addr constant [4 x i8] c"\00\00@\C0"
@__llvmsplit_unnamed.19 = private unnamed_addr constant [4 x i8] c"\00\00 \C0"
@__llvmsplit_unnamed.20 = private unnamed_addr constant [4 x i8] c"\00\00\A0@"
@__llvmsplit_unnamed.21 = private unnamed_addr constant [4 x i8] c"\9B\F0Q\B9"
@__llvmsplit_unnamed.22 = private unnamed_addr constant [4 x i8] c"\88e\F12"
@__llvmsplit_unnamed.23 = private unnamed_addr constant [4 x i8] c"k\B5\D38"
@__llvmsplit_unnamed.24 = private unnamed_addr constant [4 x i8] c"6K\B84"
@__llvmsplit_unnamed.25 = private unnamed_addr constant [4 x i8] c"r\DC\B0:"
@__llvmsplit_unnamed.26 = private unnamed_addr constant [4 x i8] c"Wsl\B6"
@__llvmsplit_unnamed.27 = private unnamed_addr constant [4 x i8] c"\E7\BDp\BB"
@__llvmsplit_unnamed.28 = private unnamed_addr constant [4 x i8] c"\C1Z\93\B6"
@__llvmsplit_unnamed.29 = private unnamed_addr constant [4 x i8] c"{\12\BC;"
@__llvmsplit_unnamed.30 = private unnamed_addr constant [4 x i8] c"\DB2e9"
@__llvmsplit_unnamed.31 = private unnamed_addr constant [4 x i8] c"\D7\C5\F9\BB"
@__llvmsplit_unnamed.32 = private unnamed_addr constant [4 x i8] c"\08T\A4\BA"
@__llvmsplit_unnamed.33 = private unnamed_addr constant [4 x i8] c"~\A5\1A<"
@__llvmsplit_unnamed.34 = private unnamed_addr constant [4 x i8] c"\EF\E4\88\BB"
@__llvmsplit_unnamed.35 = private unnamed_addr constant [4 x i8] c"\DB6\80?"
@__llvmsplit_unnamed.36 = private unnamed_addr constant [4 x i8] c"c\8F|>"
@__llvmsplit_unnamed.37 = private unnamed_addr constant [4 x i8] c"~O5@"
@__llvmsplit_unnamed.38 = private unnamed_addr constant [4 x i8] c"/.\C0?"
@__llvmsplit_unnamed.39 = private unnamed_addr constant [4 x i8] c"\00\00\80\7F"
@__llvmsplit_unnamed.40 = private unnamed_addr constant [4 x i8] c"\00\00\80?"
@broadcast_multiply_fusion.clone_parallel_bounds = private constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 170]], [1 x [2 x i64]] [[2 x i64] [i64 170, i64 340]], [1 x [2 x i64]] [[2 x i64] [i64 340, i64 510]], [1 x [2 x i64]] [[2 x i64] [i64 510, i64 680]], [1 x [2 x i64]] [[2 x i64] [i64 680, i64 850]], [1 x [2 x i64]] [[2 x i64] [i64 850, i64 1020]], [1 x [2 x i64]] [[2 x i64] [i64 1020, i64 1190]], [1 x [2 x i64]] [[2 x i64] [i64 1190, i64 1360]], [1 x [2 x i64]] [[2 x i64] [i64 1360, i64 1530]], [1 x [2 x i64]] [[2 x i64] [i64 1530, i64 1700]], [1 x [2 x i64]] [[2 x i64] [i64 1700, i64 1870]], [1 x [2 x i64]] [[2 x i64] [i64 1870, i64 2048]]]

; Function Attrs: uwtable
define ptr @broadcast_multiply_fusion.clone(ptr %0) #0 {
  %broadcast_multiply_fusion.clone.invar_address.dim.1 = alloca i64, align 8
  %broadcast_multiply_fusion.clone.invar_address.dim.0 = alloca i64, align 8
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
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_multiply_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 0
  %up_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_multiply_fusion.clone_parallel_bounds, i32 0, i64 %workgroup_id_x, i32 0, i32 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 4
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 4
  store i64 %lo_dim_0, ptr %broadcast_multiply_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_multiply_fusion.clone.loop_header.dim.0

broadcast_multiply_fusion.clone.loop_header.dim.0: ; preds = %broadcast_multiply_fusion.clone.loop_exit.dim.1, %1
  %broadcast_multiply_fusion.clone.indvar.dim.0 = load i64, ptr %broadcast_multiply_fusion.clone.invar_address.dim.0, align 4
  %2 = icmp uge i64 %broadcast_multiply_fusion.clone.indvar.dim.0, %up_dim_0
  br i1 %2, label %broadcast_multiply_fusion.clone.loop_exit.dim.0, label %broadcast_multiply_fusion.clone.loop_body.dim.0

broadcast_multiply_fusion.clone.loop_body.dim.0:  ; preds = %broadcast_multiply_fusion.clone.loop_header.dim.0
  store i64 0, ptr %broadcast_multiply_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_multiply_fusion.clone.loop_header.dim.1

broadcast_multiply_fusion.clone.loop_header.dim.1: ; preds = %broadcast_multiply_fusion.clone.loop_body.dim.1, %broadcast_multiply_fusion.clone.loop_body.dim.0
  %broadcast_multiply_fusion.clone.indvar.dim.1 = load i64, ptr %broadcast_multiply_fusion.clone.invar_address.dim.1, align 4
  %3 = icmp uge i64 %broadcast_multiply_fusion.clone.indvar.dim.1, 2048
  br i1 %3, label %broadcast_multiply_fusion.clone.loop_exit.dim.1, label %broadcast_multiply_fusion.clone.loop_body.dim.1

broadcast_multiply_fusion.clone.loop_body.dim.1:  ; preds = %broadcast_multiply_fusion.clone.loop_header.dim.1
  %constant.169 = load float, ptr @__llvmsplit_unnamed.13, align 4
  %4 = getelementptr inbounds [2048 x [2048 x i32]], ptr %arg0, i64 0, i64 %broadcast_multiply_fusion.clone.indvar.dim.0, i64 %broadcast_multiply_fusion.clone.indvar.dim.1
  %5 = load i32, ptr %4, align 4, !invariant.load !1, !noalias !4
  %6 = getelementptr inbounds [2048 x [2048 x i32]], ptr %arg1, i64 0, i64 %broadcast_multiply_fusion.clone.indvar.dim.0, i64 %broadcast_multiply_fusion.clone.indvar.dim.1
  %7 = load i32, ptr %6, align 4, !invariant.load !1, !noalias !4
  %8 = xor i32 %5, %7
  %constant.168 = load i32, ptr @__llvmsplit_unnamed.17, align 4
  %9 = lshr i32 %8, %constant.168
  %shft.chk = icmp ult i32 %constant.168, 32
  %10 = select i1 %shft.chk, i32 %9, i32 0
  %constant.167 = load i32, ptr @__llvmsplit_unnamed.16, align 4
  %11 = or i32 %10, %constant.167
  %12 = bitcast i32 %11 to float
  %constant.166 = load float, ptr @__llvmsplit_unnamed.15, align 4
  %add.117 = fadd float %12, %constant.166
  %constant.165 = load float, ptr @__llvmsplit_unnamed.14, align 4
  %multiply.48 = fmul float %add.117, %constant.165
  %add.115 = fadd float %multiply.48, %constant.169
  %13 = call float @llvm.maximum.f32(float %constant.169, float %add.115)
  %14 = call float @llvm.fabs.f32(float %13)
  %constant.164 = load float, ptr @__llvmsplit_unnamed.40, align 4
  %compare.7 = fcmp oeq float %14, %constant.164
  %15 = zext i1 %compare.7 to i8
  %constant.163 = load float, ptr @__llvmsplit_unnamed.39, align 4
  %multiply.47 = fmul float %13, %constant.163
  %16 = fneg float %13
  %multiply.46 = fmul float %13, %16
  %17 = fadd float %multiply.46, 1.000000e+00
  %18 = call float @llvm.log.f32(float %17)
  %19 = fmul float %multiply.46, %multiply.46
  %20 = fmul float 0.000000e+00, %multiply.46
  %21 = fadd float %20, 1.000000e+00
  %22 = fmul float %21, %multiply.46
  %23 = fadd float %22, 0x402E2035A0000000
  %24 = fmul float %23, %multiply.46
  %25 = fadd float %24, 0x4054C30B60000000
  %26 = fmul float %25, %multiply.46
  %27 = fadd float %26, 0x406BB865A0000000
  %28 = fmul float %27, %multiply.46
  %29 = fadd float %28, 0x4073519460000000
  %30 = fmul float %29, %multiply.46
  %31 = fadd float %30, 0x406B0DB140000000
  %32 = fmul float %31, %multiply.46
  %33 = fadd float %32, 0x404E0F3040000000
  %34 = fmul float 0.000000e+00, %multiply.46
  %35 = fadd float %34, 0x3F07BC0960000000
  %36 = fmul float %35, %multiply.46
  %37 = fadd float %36, 0x3FDFE818A0000000
  %38 = fmul float %37, %multiply.46
  %39 = fadd float %38, 0x401A509F40000000
  %40 = fmul float %39, %multiply.46
  %41 = fadd float %40, 0x403DE97380000000
  %42 = fmul float %41, %multiply.46
  %43 = fadd float %42, 0x404E798EC0000000
  %44 = fmul float %43, %multiply.46
  %45 = fadd float %44, 0x404C8E75A0000000
  %46 = fmul float %45, %multiply.46
  %47 = fadd float %46, 0x40340A2020000000
  %48 = fdiv float %47, %33
  %49 = fmul float %multiply.46, %19
  %50 = fmul float %49, %48
  %51 = fmul float -5.000000e-01, %19
  %52 = fadd float %51, %50
  %53 = fadd float %multiply.46, %52
  %54 = call float @llvm.fabs.f32(float %multiply.46)
  %55 = fcmp olt float %54, 0x3FDA8279A0000000
  %56 = select i1 %55, float %53, float %18
  %57 = fneg float %56
  %constant.162 = load float, ptr @__llvmsplit_unnamed.20, align 4
  %compare.6 = fcmp olt float %57, %constant.162
  %58 = zext i1 %compare.6 to i8
  %constant.161 = load float, ptr @__llvmsplit_unnamed.38, align 4
  %constant.160 = load float, ptr @__llvmsplit_unnamed.37, align 4
  %59 = trunc i8 %58 to i1
  %60 = select i1 %59, float %constant.161, float %constant.160
  %constant.159 = load float, ptr @__llvmsplit_unnamed.36, align 4
  %constant.158 = load float, ptr @__llvmsplit_unnamed.35, align 4
  %61 = trunc i8 %58 to i1
  %62 = select i1 %61, float %constant.159, float %constant.158
  %constant.157 = load float, ptr @__llvmsplit_unnamed.34, align 4
  %constant.156 = load float, ptr @__llvmsplit_unnamed.33, align 4
  %63 = trunc i8 %58 to i1
  %64 = select i1 %63, float %constant.157, float %constant.156
  %constant.155 = load float, ptr @__llvmsplit_unnamed.32, align 4
  %constant.154 = load float, ptr @__llvmsplit_unnamed.31, align 4
  %65 = trunc i8 %58 to i1
  %66 = select i1 %65, float %constant.155, float %constant.154
  %constant.153 = load float, ptr @__llvmsplit_unnamed.30, align 4
  %constant.152 = load float, ptr @__llvmsplit_unnamed.29, align 4
  %67 = trunc i8 %58 to i1
  %68 = select i1 %67, float %constant.153, float %constant.152
  %constant.151 = load float, ptr @__llvmsplit_unnamed.28, align 4
  %constant.150 = load float, ptr @__llvmsplit_unnamed.27, align 4
  %69 = trunc i8 %58 to i1
  %70 = select i1 %69, float %constant.151, float %constant.150
  %constant.149 = load float, ptr @__llvmsplit_unnamed.26, align 4
  %constant.148 = load float, ptr @__llvmsplit_unnamed.25, align 4
  %71 = trunc i8 %58 to i1
  %72 = select i1 %71, float %constant.149, float %constant.148
  %constant.147 = load float, ptr @__llvmsplit_unnamed.24, align 4
  %constant.146 = load float, ptr @__llvmsplit_unnamed.23, align 4
  %73 = trunc i8 %58 to i1
  %74 = select i1 %73, float %constant.147, float %constant.146
  %constant.145 = load float, ptr @__llvmsplit_unnamed.22, align 4
  %constant.144 = load float, ptr @__llvmsplit_unnamed.21, align 4
  %75 = trunc i8 %58 to i1
  %76 = select i1 %75, float %constant.145, float %constant.144
  %constant.143 = load float, ptr @__llvmsplit_unnamed.19, align 4
  %add.114 = fadd float %57, %constant.143
  %77 = call float @llvm.sqrt.f32(float %57)
  %constant.142 = load float, ptr @__llvmsplit_unnamed.18, align 4
  %add.112 = fadd float %77, %constant.142
  %78 = trunc i8 %58 to i1
  %79 = select i1 %78, float %add.114, float %add.112
  %multiply.45 = fmul float %76, %79
  %add.111 = fadd float %74, %multiply.45
  %multiply.44 = fmul float %add.111, %79
  %add.110 = fadd float %72, %multiply.44
  %multiply.43 = fmul float %add.110, %79
  %add.109 = fadd float %70, %multiply.43
  %multiply.42 = fmul float %add.109, %79
  %add.108 = fadd float %68, %multiply.42
  %multiply.41 = fmul float %add.108, %79
  %add.107 = fadd float %66, %multiply.41
  %multiply.40 = fmul float %add.107, %79
  %add.106 = fadd float %64, %multiply.40
  %multiply.39 = fmul float %add.106, %79
  %add.105 = fadd float %62, %multiply.39
  %multiply.38 = fmul float %add.105, %79
  %add.104 = fadd float %60, %multiply.38
  %multiply.37 = fmul float %add.104, %13
  %80 = trunc i8 %15 to i1
  %81 = select i1 %80, float %multiply.47, float %multiply.37
  %constant.141 = load float, ptr @__llvmsplit_unnamed.12, align 4
  %multiply.36 = fmul float %81, %constant.141
  %82 = getelementptr inbounds [2048 x [2048 x float]], ptr %arg2, i64 0, i64 %broadcast_multiply_fusion.clone.indvar.dim.0, i64 %broadcast_multiply_fusion.clone.indvar.dim.1
  store float %multiply.36, ptr %82, align 4, !alias.scope !4
  %invar.inc5 = add nuw nsw i64 %broadcast_multiply_fusion.clone.indvar.dim.1, 1
  store i64 %invar.inc5, ptr %broadcast_multiply_fusion.clone.invar_address.dim.1, align 4
  br label %broadcast_multiply_fusion.clone.loop_header.dim.1

broadcast_multiply_fusion.clone.loop_exit.dim.1:  ; preds = %broadcast_multiply_fusion.clone.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %broadcast_multiply_fusion.clone.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_multiply_fusion.clone.invar_address.dim.0, align 4
  br label %broadcast_multiply_fusion.clone.loop_header.dim.0, !llvm.loop !7

broadcast_multiply_fusion.clone.loop_exit.dim.0:  ; preds = %broadcast_multiply_fusion.clone.loop_header.dim.0
  br label %return

return:                                           ; preds = %broadcast_multiply_fusion.clone.loop_exit.dim.0
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maximum.f32(float, float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.log.f32(float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 5}
!1 = !{}
!2 = !{i64 16777216}
!3 = !{i64 64}
!4 = !{!5}
!5 = !{!"result slice: {index:0, offset:0, size:16777216}", !6}
!6 = !{!"XLA host kernel broadcast_multiply_fusion.clone AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
