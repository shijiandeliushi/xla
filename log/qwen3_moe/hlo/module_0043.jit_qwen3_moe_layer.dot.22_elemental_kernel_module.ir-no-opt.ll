; ModuleID = '__compute_module_dot.22_elemental_kernel_module'
source_filename = "__compute_module_dot.22_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%XLA_CPU_KernelCallFrame = type { ptr, ptr, i64, ptr }
%XLA_CPU_NumWorkGroups = type { i64, i64, i64 }
%XLA_CPU_WorkGroupId = type { i64, i64, i64 }
%XLA_CPU_KernelArg = type { ptr, i64 }

; Function Attrs: uwtable
define ptr @dot.22_kernel(ptr %0) #0 {
  %dot.22.bdot.invar_address = alloca i64, align 8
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
  store i64 0, ptr %dot.22.bdot.invar_address, align 4
  br label %dot.22.bdot.loop_header

dot.22.bdot.loop_header:                          ; preds = %dot.22.bdot.loop_body, %1
  %dot.22.bdot.indvar = load i64, ptr %dot.22.bdot.invar_address, align 4
  %2 = icmp uge i64 %dot.22.bdot.indvar, 64
  br i1 %2, label %dot.22.bdot.loop_exit, label %dot.22.bdot.loop_body

dot.22.bdot.loop_body:                            ; preds = %dot.22.bdot.loop_header
  %invar.inc = add nuw nsw i64 %dot.22.bdot.indvar, 1
  store i64 %invar.inc, ptr %dot.22.bdot.invar_address, align 4
  %3 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %dot.22.bdot.indvar, i64 0
  %4 = getelementptr inbounds [64 x [768 x [2048 x float]]], ptr %arg1, i64 0, i64 %dot.22.bdot.indvar, i64 0, i64 0
  %5 = getelementptr inbounds [64 x [2048 x float]], ptr %arg2, i64 0, i64 %dot.22.bdot.indvar, i64 0
  call void @col_major_gemv_F32_8_8_2048_768(ptr %4, ptr %3, ptr %5)
  br label %dot.22.bdot.loop_header, !llvm.loop !6

dot.22.bdot.loop_exit:                            ; preds = %dot.22.bdot.loop_header
  br label %return

return:                                           ; preds = %dot.22.bdot.loop_exit
  ret ptr null
}

; Function Attrs: uwtable
define internal void @col_major_gemv_F32_8_8_2048_768(ptr %0, ptr %1, ptr %2) #1 {
entry:
  %dot.inner.tiled.invar_address35 = alloca i64, align 8
  %dot.outer.tiled.invar_address = alloca i64, align 8
  %dot.inner.tiled.invar_address = alloca i64, align 8
  br i1 true, label %-true, label %-false

-after:                                           ; preds = %-false, %dot.outer.tiled.loop_exit
  ret void

-true:                                            ; preds = %entry
  %3 = getelementptr inbounds float, ptr %0, i64 0
  %4 = getelementptr inbounds float, ptr %0, i64 2048
  %5 = getelementptr inbounds float, ptr %0, i64 4096
  %6 = getelementptr inbounds float, ptr %0, i64 6144
  %7 = getelementptr inbounds float, ptr %0, i64 8192
  %8 = getelementptr inbounds float, ptr %0, i64 10240
  %9 = getelementptr inbounds float, ptr %0, i64 12288
  %10 = getelementptr inbounds float, ptr %0, i64 14336
  %11 = getelementptr inbounds float, ptr %1, i64 0
  %12 = getelementptr inbounds float, ptr %11, i64 0
  %13 = load float, ptr %12, align 4
  %.splatinsert = insertelement <8 x float> poison, float %13, i64 0
  %.splat = shufflevector <8 x float> %.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %14 = getelementptr inbounds float, ptr %11, i64 1
  %15 = load float, ptr %14, align 4
  %.splatinsert1 = insertelement <8 x float> poison, float %15, i64 0
  %.splat2 = shufflevector <8 x float> %.splatinsert1, <8 x float> poison, <8 x i32> zeroinitializer
  %16 = getelementptr inbounds float, ptr %11, i64 2
  %17 = load float, ptr %16, align 4
  %.splatinsert3 = insertelement <8 x float> poison, float %17, i64 0
  %.splat4 = shufflevector <8 x float> %.splatinsert3, <8 x float> poison, <8 x i32> zeroinitializer
  %18 = getelementptr inbounds float, ptr %11, i64 3
  %19 = load float, ptr %18, align 4
  %.splatinsert5 = insertelement <8 x float> poison, float %19, i64 0
  %.splat6 = shufflevector <8 x float> %.splatinsert5, <8 x float> poison, <8 x i32> zeroinitializer
  %20 = getelementptr inbounds float, ptr %11, i64 4
  %21 = load float, ptr %20, align 4
  %.splatinsert7 = insertelement <8 x float> poison, float %21, i64 0
  %.splat8 = shufflevector <8 x float> %.splatinsert7, <8 x float> poison, <8 x i32> zeroinitializer
  %22 = getelementptr inbounds float, ptr %11, i64 5
  %23 = load float, ptr %22, align 4
  %.splatinsert9 = insertelement <8 x float> poison, float %23, i64 0
  %.splat10 = shufflevector <8 x float> %.splatinsert9, <8 x float> poison, <8 x i32> zeroinitializer
  %24 = getelementptr inbounds float, ptr %11, i64 6
  %25 = load float, ptr %24, align 4
  %.splatinsert11 = insertelement <8 x float> poison, float %25, i64 0
  %.splat12 = shufflevector <8 x float> %.splatinsert11, <8 x float> poison, <8 x i32> zeroinitializer
  %26 = getelementptr inbounds float, ptr %11, i64 7
  %27 = load float, ptr %26, align 4
  %.splatinsert13 = insertelement <8 x float> poison, float %27, i64 0
  %.splat14 = shufflevector <8 x float> %.splatinsert13, <8 x float> poison, <8 x i32> zeroinitializer
  store i64 0, ptr %dot.inner.tiled.invar_address, align 4
  br label %dot.inner.tiled.loop_header

dot.inner.tiled.loop_header:                      ; preds = %dot.inner.tiled.loop_body, %-true
  %dot.inner.tiled.indvar = load i64, ptr %dot.inner.tiled.invar_address, align 4
  %28 = icmp uge i64 %dot.inner.tiled.indvar, 2048
  br i1 %28, label %dot.inner.tiled.loop_exit, label %dot.inner.tiled.loop_body

dot.inner.tiled.loop_body:                        ; preds = %dot.inner.tiled.loop_header
  %invar.inc = add nuw nsw i64 %dot.inner.tiled.indvar, 8
  store i64 %invar.inc, ptr %dot.inner.tiled.invar_address, align 4
  %29 = getelementptr inbounds float, ptr %3, i64 %dot.inner.tiled.indvar
  %30 = load <8 x float>, ptr %29, align 4
  %31 = getelementptr inbounds float, ptr %4, i64 %dot.inner.tiled.indvar
  %32 = load <8 x float>, ptr %31, align 4
  %33 = getelementptr inbounds float, ptr %5, i64 %dot.inner.tiled.indvar
  %34 = load <8 x float>, ptr %33, align 4
  %35 = getelementptr inbounds float, ptr %6, i64 %dot.inner.tiled.indvar
  %36 = load <8 x float>, ptr %35, align 4
  %37 = getelementptr inbounds float, ptr %7, i64 %dot.inner.tiled.indvar
  %38 = load <8 x float>, ptr %37, align 4
  %39 = getelementptr inbounds float, ptr %8, i64 %dot.inner.tiled.indvar
  %40 = load <8 x float>, ptr %39, align 4
  %41 = getelementptr inbounds float, ptr %9, i64 %dot.inner.tiled.indvar
  %42 = load <8 x float>, ptr %41, align 4
  %43 = getelementptr inbounds float, ptr %10, i64 %dot.inner.tiled.indvar
  %44 = load <8 x float>, ptr %43, align 4
  %45 = fmul <8 x float> %30, %.splat
  %46 = fadd <8 x float> zeroinitializer, %45
  %47 = fmul <8 x float> %32, %.splat2
  %48 = fadd <8 x float> %46, %47
  %49 = fmul <8 x float> %34, %.splat4
  %50 = fadd <8 x float> %48, %49
  %51 = fmul <8 x float> %36, %.splat6
  %52 = fadd <8 x float> %50, %51
  %53 = fmul <8 x float> %38, %.splat8
  %54 = fadd <8 x float> %52, %53
  %55 = fmul <8 x float> %40, %.splat10
  %56 = fadd <8 x float> %54, %55
  %57 = fmul <8 x float> %42, %.splat12
  %58 = fadd <8 x float> %56, %57
  %59 = fmul <8 x float> %44, %.splat14
  %60 = fadd <8 x float> %58, %59
  %61 = getelementptr inbounds float, ptr %2, i64 %dot.inner.tiled.indvar
  store <8 x float> %60, ptr %61, align 4
  br label %dot.inner.tiled.loop_header, !llvm.loop !9

dot.inner.tiled.loop_exit:                        ; preds = %dot.inner.tiled.loop_header
  store i64 8, ptr %dot.outer.tiled.invar_address, align 4
  br label %dot.outer.tiled.loop_header

dot.outer.tiled.loop_header:                      ; preds = %dot.inner.tiled.loop_exit32, %dot.inner.tiled.loop_exit
  %dot.outer.tiled.indvar = load i64, ptr %dot.outer.tiled.invar_address, align 4
  %62 = icmp uge i64 %dot.outer.tiled.indvar, 768
  br i1 %62, label %dot.outer.tiled.loop_exit, label %dot.outer.tiled.loop_body

dot.outer.tiled.loop_body:                        ; preds = %dot.outer.tiled.loop_header
  %invar.inc15 = add nuw nsw i64 %dot.outer.tiled.indvar, 8
  store i64 %invar.inc15, ptr %dot.outer.tiled.invar_address, align 4
  %63 = add i64 0, %dot.outer.tiled.indvar
  %64 = mul i64 2048, %63
  %65 = getelementptr inbounds float, ptr %0, i64 %64
  %66 = add i64 1, %dot.outer.tiled.indvar
  %67 = mul i64 2048, %66
  %68 = getelementptr inbounds float, ptr %0, i64 %67
  %69 = add i64 2, %dot.outer.tiled.indvar
  %70 = mul i64 2048, %69
  %71 = getelementptr inbounds float, ptr %0, i64 %70
  %72 = add i64 3, %dot.outer.tiled.indvar
  %73 = mul i64 2048, %72
  %74 = getelementptr inbounds float, ptr %0, i64 %73
  %75 = add i64 4, %dot.outer.tiled.indvar
  %76 = mul i64 2048, %75
  %77 = getelementptr inbounds float, ptr %0, i64 %76
  %78 = add i64 5, %dot.outer.tiled.indvar
  %79 = mul i64 2048, %78
  %80 = getelementptr inbounds float, ptr %0, i64 %79
  %81 = add i64 6, %dot.outer.tiled.indvar
  %82 = mul i64 2048, %81
  %83 = getelementptr inbounds float, ptr %0, i64 %82
  %84 = add i64 7, %dot.outer.tiled.indvar
  %85 = mul i64 2048, %84
  %86 = getelementptr inbounds float, ptr %0, i64 %85
  %87 = getelementptr inbounds float, ptr %1, i64 %dot.outer.tiled.indvar
  %88 = getelementptr inbounds float, ptr %87, i64 0
  %89 = load float, ptr %88, align 4
  %.splatinsert16 = insertelement <8 x float> poison, float %89, i64 0
  %.splat17 = shufflevector <8 x float> %.splatinsert16, <8 x float> poison, <8 x i32> zeroinitializer
  %90 = getelementptr inbounds float, ptr %87, i64 1
  %91 = load float, ptr %90, align 4
  %.splatinsert18 = insertelement <8 x float> poison, float %91, i64 0
  %.splat19 = shufflevector <8 x float> %.splatinsert18, <8 x float> poison, <8 x i32> zeroinitializer
  %92 = getelementptr inbounds float, ptr %87, i64 2
  %93 = load float, ptr %92, align 4
  %.splatinsert20 = insertelement <8 x float> poison, float %93, i64 0
  %.splat21 = shufflevector <8 x float> %.splatinsert20, <8 x float> poison, <8 x i32> zeroinitializer
  %94 = getelementptr inbounds float, ptr %87, i64 3
  %95 = load float, ptr %94, align 4
  %.splatinsert22 = insertelement <8 x float> poison, float %95, i64 0
  %.splat23 = shufflevector <8 x float> %.splatinsert22, <8 x float> poison, <8 x i32> zeroinitializer
  %96 = getelementptr inbounds float, ptr %87, i64 4
  %97 = load float, ptr %96, align 4
  %.splatinsert24 = insertelement <8 x float> poison, float %97, i64 0
  %.splat25 = shufflevector <8 x float> %.splatinsert24, <8 x float> poison, <8 x i32> zeroinitializer
  %98 = getelementptr inbounds float, ptr %87, i64 5
  %99 = load float, ptr %98, align 4
  %.splatinsert26 = insertelement <8 x float> poison, float %99, i64 0
  %.splat27 = shufflevector <8 x float> %.splatinsert26, <8 x float> poison, <8 x i32> zeroinitializer
  %100 = getelementptr inbounds float, ptr %87, i64 6
  %101 = load float, ptr %100, align 4
  %.splatinsert28 = insertelement <8 x float> poison, float %101, i64 0
  %.splat29 = shufflevector <8 x float> %.splatinsert28, <8 x float> poison, <8 x i32> zeroinitializer
  %102 = getelementptr inbounds float, ptr %87, i64 7
  %103 = load float, ptr %102, align 4
  %.splatinsert30 = insertelement <8 x float> poison, float %103, i64 0
  %.splat31 = shufflevector <8 x float> %.splatinsert30, <8 x float> poison, <8 x i32> zeroinitializer
  store i64 0, ptr %dot.inner.tiled.invar_address35, align 4
  br label %dot.inner.tiled.loop_header33

dot.inner.tiled.loop_header33:                    ; preds = %dot.inner.tiled.loop_body34, %dot.outer.tiled.loop_body
  %dot.inner.tiled.indvar36 = load i64, ptr %dot.inner.tiled.invar_address35, align 4
  %104 = icmp uge i64 %dot.inner.tiled.indvar36, 2048
  br i1 %104, label %dot.inner.tiled.loop_exit32, label %dot.inner.tiled.loop_body34

dot.inner.tiled.loop_body34:                      ; preds = %dot.inner.tiled.loop_header33
  %invar.inc37 = add nuw nsw i64 %dot.inner.tiled.indvar36, 8
  store i64 %invar.inc37, ptr %dot.inner.tiled.invar_address35, align 4
  %105 = getelementptr inbounds float, ptr %65, i64 %dot.inner.tiled.indvar36
  %106 = load <8 x float>, ptr %105, align 4
  %107 = getelementptr inbounds float, ptr %68, i64 %dot.inner.tiled.indvar36
  %108 = load <8 x float>, ptr %107, align 4
  %109 = getelementptr inbounds float, ptr %71, i64 %dot.inner.tiled.indvar36
  %110 = load <8 x float>, ptr %109, align 4
  %111 = getelementptr inbounds float, ptr %74, i64 %dot.inner.tiled.indvar36
  %112 = load <8 x float>, ptr %111, align 4
  %113 = getelementptr inbounds float, ptr %77, i64 %dot.inner.tiled.indvar36
  %114 = load <8 x float>, ptr %113, align 4
  %115 = getelementptr inbounds float, ptr %80, i64 %dot.inner.tiled.indvar36
  %116 = load <8 x float>, ptr %115, align 4
  %117 = getelementptr inbounds float, ptr %83, i64 %dot.inner.tiled.indvar36
  %118 = load <8 x float>, ptr %117, align 4
  %119 = getelementptr inbounds float, ptr %86, i64 %dot.inner.tiled.indvar36
  %120 = load <8 x float>, ptr %119, align 4
  %121 = getelementptr inbounds float, ptr %2, i64 %dot.inner.tiled.indvar36
  %122 = load <8 x float>, ptr %121, align 4
  %123 = fmul <8 x float> %106, %.splat17
  %124 = fadd <8 x float> %122, %123
  %125 = fmul <8 x float> %108, %.splat19
  %126 = fadd <8 x float> %124, %125
  %127 = fmul <8 x float> %110, %.splat21
  %128 = fadd <8 x float> %126, %127
  %129 = fmul <8 x float> %112, %.splat23
  %130 = fadd <8 x float> %128, %129
  %131 = fmul <8 x float> %114, %.splat25
  %132 = fadd <8 x float> %130, %131
  %133 = fmul <8 x float> %116, %.splat27
  %134 = fadd <8 x float> %132, %133
  %135 = fmul <8 x float> %118, %.splat29
  %136 = fadd <8 x float> %134, %135
  %137 = fmul <8 x float> %120, %.splat31
  %138 = fadd <8 x float> %136, %137
  %139 = getelementptr inbounds float, ptr %2, i64 %dot.inner.tiled.indvar36
  store <8 x float> %138, ptr %139, align 4
  br label %dot.inner.tiled.loop_header33, !llvm.loop !10

dot.inner.tiled.loop_exit32:                      ; preds = %dot.inner.tiled.loop_header33
  br label %dot.outer.tiled.loop_header, !llvm.loop !11

dot.outer.tiled.loop_exit:                        ; preds = %dot.outer.tiled.loop_header
  br label %-after

-false:                                           ; preds = %entry
  br label %-after
}

attributes #0 = { uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 31}
!1 = !{}
!2 = !{i64 196608}
!3 = !{i64 64}
!4 = !{i64 402653184}
!5 = !{i64 524288}
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.unroll.disable"}
!8 = !{!"llvm.loop.vectorize.enable", i1 false}
!9 = distinct !{!9, !7, !8}
!10 = distinct !{!10, !7, !8}
!11 = distinct !{!11, !7, !8}
