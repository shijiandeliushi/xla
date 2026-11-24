; ModuleID = '__compute_module_dot.22_elemental_kernel_module'
source_filename = "__compute_module_dot.22_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @dot.22_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  br label %dot.22.bdot.loop_body

dot.22.bdot.loop_body:                            ; preds = %1, %dot.22.bdot.loop_body
  %dot.22.bdot.invar_address.05 = phi i64 [ 0, %1 ], [ %invar.inc, %dot.22.bdot.loop_body ]
  %invar.inc = add nuw nsw i64 %dot.22.bdot.invar_address.05, 1
  %2 = getelementptr inbounds nuw [64 x [768 x float]], ptr %arg0, i64 0, i64 %dot.22.bdot.invar_address.05, i64 0
  %3 = getelementptr inbounds nuw [64 x [768 x [2048 x float]]], ptr %arg1, i64 0, i64 %dot.22.bdot.invar_address.05, i64 0, i64 0
  %4 = getelementptr inbounds nuw [64 x [2048 x float]], ptr %arg2, i64 0, i64 %dot.22.bdot.invar_address.05, i64 0
  tail call fastcc void @col_major_gemv_F32_8_8_2048_768(ptr nonnull %3, ptr nonnull %2, ptr nonnull %4)
  %exitcond = icmp eq i64 %invar.inc, 64
  br i1 %exitcond, label %return, label %dot.22.bdot.loop_body, !llvm.loop !6

return:                                           ; preds = %dot.22.bdot.loop_body
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc void @col_major_gemv_F32_8_8_2048_768(ptr readonly captures(none) %0, ptr readonly captures(none) %1, ptr captures(none) %2) unnamed_addr #1 {
entry:
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8192
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16384
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24576
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32768
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40960
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 49152
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 57344
  %10 = load float, ptr %1, align 4
  %.splatinsert = insertelement <8 x float> poison, float %10, i64 0
  %.splat = shufflevector <8 x float> %.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %12 = load float, ptr %11, align 4
  %.splatinsert1 = insertelement <8 x float> poison, float %12, i64 0
  %.splat2 = shufflevector <8 x float> %.splatinsert1, <8 x float> poison, <8 x i32> zeroinitializer
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %14 = load float, ptr %13, align 4
  %.splatinsert3 = insertelement <8 x float> poison, float %14, i64 0
  %.splat4 = shufflevector <8 x float> %.splatinsert3, <8 x float> poison, <8 x i32> zeroinitializer
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %16 = load float, ptr %15, align 4
  %.splatinsert5 = insertelement <8 x float> poison, float %16, i64 0
  %.splat6 = shufflevector <8 x float> %.splatinsert5, <8 x float> poison, <8 x i32> zeroinitializer
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %18 = load float, ptr %17, align 4
  %.splatinsert7 = insertelement <8 x float> poison, float %18, i64 0
  %.splat8 = shufflevector <8 x float> %.splatinsert7, <8 x float> poison, <8 x i32> zeroinitializer
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %20 = load float, ptr %19, align 4
  %.splatinsert9 = insertelement <8 x float> poison, float %20, i64 0
  %.splat10 = shufflevector <8 x float> %.splatinsert9, <8 x float> poison, <8 x i32> zeroinitializer
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %22 = load float, ptr %21, align 4
  %.splatinsert11 = insertelement <8 x float> poison, float %22, i64 0
  %.splat12 = shufflevector <8 x float> %.splatinsert11, <8 x float> poison, <8 x i32> zeroinitializer
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %24 = load float, ptr %23, align 4
  %.splatinsert13 = insertelement <8 x float> poison, float %24, i64 0
  %.splat14 = shufflevector <8 x float> %.splatinsert13, <8 x float> poison, <8 x i32> zeroinitializer
  br label %dot.inner.tiled.loop_body

dot.inner.tiled.loop_body:                        ; preds = %entry, %dot.inner.tiled.loop_body
  %dot.inner.tiled.invar_address.045 = phi i64 [ 0, %entry ], [ %invar.inc, %dot.inner.tiled.loop_body ]
  %invar.inc = add nuw nsw i64 %dot.inner.tiled.invar_address.045, 8
  %25 = getelementptr inbounds nuw float, ptr %0, i64 %dot.inner.tiled.invar_address.045
  %26 = load <8 x float>, ptr %25, align 4
  %27 = getelementptr inbounds nuw float, ptr %3, i64 %dot.inner.tiled.invar_address.045
  %28 = load <8 x float>, ptr %27, align 4
  %29 = getelementptr inbounds nuw float, ptr %4, i64 %dot.inner.tiled.invar_address.045
  %30 = load <8 x float>, ptr %29, align 4
  %31 = getelementptr inbounds nuw float, ptr %5, i64 %dot.inner.tiled.invar_address.045
  %32 = load <8 x float>, ptr %31, align 4
  %33 = getelementptr inbounds nuw float, ptr %6, i64 %dot.inner.tiled.invar_address.045
  %34 = load <8 x float>, ptr %33, align 4
  %35 = getelementptr inbounds nuw float, ptr %7, i64 %dot.inner.tiled.invar_address.045
  %36 = load <8 x float>, ptr %35, align 4
  %37 = getelementptr inbounds nuw float, ptr %8, i64 %dot.inner.tiled.invar_address.045
  %38 = load <8 x float>, ptr %37, align 4
  %39 = getelementptr inbounds nuw float, ptr %9, i64 %dot.inner.tiled.invar_address.045
  %40 = load <8 x float>, ptr %39, align 4
  %41 = fmul <8 x float> %.splat, %26
  %42 = fadd <8 x float> %41, zeroinitializer
  %43 = fmul <8 x float> %.splat2, %28
  %44 = fadd <8 x float> %42, %43
  %45 = fmul <8 x float> %.splat4, %30
  %46 = fadd <8 x float> %44, %45
  %47 = fmul <8 x float> %.splat6, %32
  %48 = fadd <8 x float> %46, %47
  %49 = fmul <8 x float> %.splat8, %34
  %50 = fadd <8 x float> %48, %49
  %51 = fmul <8 x float> %.splat10, %36
  %52 = fadd <8 x float> %50, %51
  %53 = fmul <8 x float> %.splat12, %38
  %54 = fadd <8 x float> %52, %53
  %55 = fmul <8 x float> %.splat14, %40
  %56 = fadd <8 x float> %54, %55
  %57 = getelementptr inbounds nuw float, ptr %2, i64 %dot.inner.tiled.invar_address.045
  store <8 x float> %56, ptr %57, align 4
  %58 = icmp samesign ugt i64 %dot.inner.tiled.invar_address.045, 2039
  br i1 %58, label %dot.outer.tiled.loop_body, label %dot.inner.tiled.loop_body, !llvm.loop !9

dot.outer.tiled.loop_header.loopexit:             ; preds = %dot.inner.tiled.loop_body34
  %invar.inc15 = add nuw nsw i64 %dot.outer.tiled.invar_address.047, 8
  %59 = icmp samesign ugt i64 %dot.outer.tiled.invar_address.047, 759
  br i1 %59, label %dot.outer.tiled.loop_exit, label %dot.outer.tiled.loop_body, !llvm.loop !10

dot.outer.tiled.loop_body:                        ; preds = %dot.inner.tiled.loop_body, %dot.outer.tiled.loop_header.loopexit
  %dot.outer.tiled.invar_address.047 = phi i64 [ %invar.inc15, %dot.outer.tiled.loop_header.loopexit ], [ 8, %dot.inner.tiled.loop_body ]
  %.idx = shl nuw nsw i64 %dot.outer.tiled.invar_address.047, 13
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 %.idx
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 8192
  %62 = getelementptr inbounds nuw i8, ptr %60, i64 16384
  %63 = getelementptr inbounds nuw i8, ptr %60, i64 24576
  %64 = getelementptr inbounds nuw i8, ptr %60, i64 32768
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 40960
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 49152
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 57344
  %68 = getelementptr inbounds nuw float, ptr %1, i64 %dot.outer.tiled.invar_address.047
  %69 = load float, ptr %68, align 4
  %.splatinsert16 = insertelement <8 x float> poison, float %69, i64 0
  %.splat17 = shufflevector <8 x float> %.splatinsert16, <8 x float> poison, <8 x i32> zeroinitializer
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 4
  %71 = load float, ptr %70, align 4
  %.splatinsert18 = insertelement <8 x float> poison, float %71, i64 0
  %.splat19 = shufflevector <8 x float> %.splatinsert18, <8 x float> poison, <8 x i32> zeroinitializer
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 8
  %73 = load float, ptr %72, align 4
  %.splatinsert20 = insertelement <8 x float> poison, float %73, i64 0
  %.splat21 = shufflevector <8 x float> %.splatinsert20, <8 x float> poison, <8 x i32> zeroinitializer
  %74 = getelementptr inbounds nuw i8, ptr %68, i64 12
  %75 = load float, ptr %74, align 4
  %.splatinsert22 = insertelement <8 x float> poison, float %75, i64 0
  %.splat23 = shufflevector <8 x float> %.splatinsert22, <8 x float> poison, <8 x i32> zeroinitializer
  %76 = getelementptr inbounds nuw i8, ptr %68, i64 16
  %77 = load float, ptr %76, align 4
  %.splatinsert24 = insertelement <8 x float> poison, float %77, i64 0
  %.splat25 = shufflevector <8 x float> %.splatinsert24, <8 x float> poison, <8 x i32> zeroinitializer
  %78 = getelementptr inbounds nuw i8, ptr %68, i64 20
  %79 = load float, ptr %78, align 4
  %.splatinsert26 = insertelement <8 x float> poison, float %79, i64 0
  %.splat27 = shufflevector <8 x float> %.splatinsert26, <8 x float> poison, <8 x i32> zeroinitializer
  %80 = getelementptr inbounds nuw i8, ptr %68, i64 24
  %81 = load float, ptr %80, align 4
  %.splatinsert28 = insertelement <8 x float> poison, float %81, i64 0
  %.splat29 = shufflevector <8 x float> %.splatinsert28, <8 x float> poison, <8 x i32> zeroinitializer
  %82 = getelementptr inbounds nuw i8, ptr %68, i64 28
  %83 = load float, ptr %82, align 4
  %.splatinsert30 = insertelement <8 x float> poison, float %83, i64 0
  %.splat31 = shufflevector <8 x float> %.splatinsert30, <8 x float> poison, <8 x i32> zeroinitializer
  br label %dot.inner.tiled.loop_body34

dot.inner.tiled.loop_body34:                      ; preds = %dot.outer.tiled.loop_body, %dot.inner.tiled.loop_body34
  %dot.inner.tiled.invar_address35.046 = phi i64 [ 0, %dot.outer.tiled.loop_body ], [ %invar.inc37, %dot.inner.tiled.loop_body34 ]
  %invar.inc37 = add nuw nsw i64 %dot.inner.tiled.invar_address35.046, 8
  %84 = getelementptr inbounds nuw float, ptr %60, i64 %dot.inner.tiled.invar_address35.046
  %85 = load <8 x float>, ptr %84, align 4
  %86 = getelementptr inbounds nuw float, ptr %61, i64 %dot.inner.tiled.invar_address35.046
  %87 = load <8 x float>, ptr %86, align 4
  %88 = getelementptr inbounds nuw float, ptr %62, i64 %dot.inner.tiled.invar_address35.046
  %89 = load <8 x float>, ptr %88, align 4
  %90 = getelementptr inbounds nuw float, ptr %63, i64 %dot.inner.tiled.invar_address35.046
  %91 = load <8 x float>, ptr %90, align 4
  %92 = getelementptr inbounds nuw float, ptr %64, i64 %dot.inner.tiled.invar_address35.046
  %93 = load <8 x float>, ptr %92, align 4
  %94 = getelementptr inbounds nuw float, ptr %65, i64 %dot.inner.tiled.invar_address35.046
  %95 = load <8 x float>, ptr %94, align 4
  %96 = getelementptr inbounds nuw float, ptr %66, i64 %dot.inner.tiled.invar_address35.046
  %97 = load <8 x float>, ptr %96, align 4
  %98 = getelementptr inbounds nuw float, ptr %67, i64 %dot.inner.tiled.invar_address35.046
  %99 = load <8 x float>, ptr %98, align 4
  %100 = getelementptr inbounds nuw float, ptr %2, i64 %dot.inner.tiled.invar_address35.046
  %101 = load <8 x float>, ptr %100, align 4
  %102 = fmul <8 x float> %.splat17, %85
  %103 = fadd <8 x float> %102, %101
  %104 = fmul <8 x float> %.splat19, %87
  %105 = fadd <8 x float> %104, %103
  %106 = fmul <8 x float> %.splat21, %89
  %107 = fadd <8 x float> %106, %105
  %108 = fmul <8 x float> %.splat23, %91
  %109 = fadd <8 x float> %108, %107
  %110 = fmul <8 x float> %.splat25, %93
  %111 = fadd <8 x float> %110, %109
  %112 = fmul <8 x float> %.splat27, %95
  %113 = fadd <8 x float> %112, %111
  %114 = fmul <8 x float> %.splat29, %97
  %115 = fadd <8 x float> %114, %113
  %116 = fmul <8 x float> %.splat31, %99
  %117 = fadd <8 x float> %116, %115
  store <8 x float> %117, ptr %100, align 4
  %118 = icmp samesign ugt i64 %dot.inner.tiled.invar_address35.046, 2039
  br i1 %118, label %dot.outer.tiled.loop_header.loopexit, label %dot.inner.tiled.loop_body34, !llvm.loop !11

dot.outer.tiled.loop_exit:                        ; preds = %dot.outer.tiled.loop_header.loopexit
  ret void
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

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
