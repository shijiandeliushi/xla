; ModuleID = '__compute_module_reduce.277_elemental_kernel_module'
source_filename = "__compute_module_reduce.277_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @reduce.277_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
reduce.277.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %scevgep = getelementptr inbounds nuw i8, ptr %arg2, i64 256
  %scevgep15 = getelementptr inbounds nuw i8, ptr %arg1, i64 4
  %scevgep16 = getelementptr inbounds nuw i8, ptr %arg0, i64 2048
  %bound0 = icmp ult ptr %arg2, %scevgep15
  %bound1 = icmp ult ptr %arg1, %scevgep
  %found.conflict = and i1 %bound0, %bound1
  %bound017 = icmp ult ptr %arg2, %scevgep16
  %bound118 = icmp ult ptr %arg0, %scevgep
  %found.conflict19 = and i1 %bound017, %bound118
  %conflict.rdx = or i1 %found.conflict, %found.conflict19
  br i1 %conflict.rdx, label %reduce.277.inner.loop_header.reduction_dim.2.preheader, label %vector.body.preheader

vector.body.preheader:                            ; preds = %reduce.277.loop_body.dim.0.critedge
  %1 = load float, ptr %arg1, align 64, !alias.scope !6
  %broadcast.splatinsert = insertelement <8 x float> poison, float %1, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body.preheader, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %vector.body.preheader ]
  %2 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 0
  %wide.vec = load <64 x float>, ptr %2, align 64, !invariant.load !1, !noalias !9
  %strided.vec = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 0, i32 8, i32 16, i32 24, i32 32, i32 40, i32 48, i32 56>
  %strided.vec20 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 1, i32 9, i32 17, i32 25, i32 33, i32 41, i32 49, i32 57>
  %strided.vec21 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 2, i32 10, i32 18, i32 26, i32 34, i32 42, i32 50, i32 58>
  %strided.vec22 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 3, i32 11, i32 19, i32 27, i32 35, i32 43, i32 51, i32 59>
  %strided.vec23 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 4, i32 12, i32 20, i32 28, i32 36, i32 44, i32 52, i32 60>
  %strided.vec24 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 5, i32 13, i32 21, i32 29, i32 37, i32 45, i32 53, i32 61>
  %strided.vec25 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 6, i32 14, i32 22, i32 30, i32 38, i32 46, i32 54, i32 62>
  %strided.vec26 = shufflevector <64 x float> %wide.vec, <64 x float> poison, <8 x i32> <i32 7, i32 15, i32 23, i32 31, i32 39, i32 47, i32 55, i32 63>
  %3 = fadd reassoc <8 x float> %broadcast.splat, %strided.vec
  %4 = fadd reassoc <8 x float> %3, %strided.vec20
  %5 = fadd reassoc <8 x float> %4, %strided.vec21
  %6 = fadd reassoc <8 x float> %5, %strided.vec22
  %7 = fadd reassoc <8 x float> %6, %strided.vec23
  %8 = fadd reassoc <8 x float> %7, %strided.vec24
  %9 = fadd reassoc <8 x float> %8, %strided.vec25
  %10 = fadd reassoc <8 x float> %9, %strided.vec26
  %11 = getelementptr inbounds nuw [1 x [64 x float]], ptr %arg2, i64 0, i64 0, i64 %index
  store <8 x float> %10, ptr %11, align 32, !alias.scope !12, !noalias !14
  %index.next = add nuw i64 %index, 8
  %12 = icmp eq i64 %index.next, 64
  br i1 %12, label %return, label %vector.body, !llvm.loop !16

reduce.277.inner.loop_header.reduction_dim.2.preheader: ; preds = %reduce.277.loop_body.dim.0.critedge, %reduce.277.inner.loop_header.reduction_dim.2.preheader
  %reduce.277.invar_address.dim.1.014 = phi i64 [ %invar.inc5.1, %reduce.277.inner.loop_header.reduction_dim.2.preheader ], [ 0, %reduce.277.loop_body.dim.0.critedge ]
  %accumulator_0.010 = load float, ptr %arg1, align 64
  %13 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 0
  %14 = load float, ptr %13, align 64, !invariant.load !1, !noalias !9
  %add.2751.i = fadd reassoc float %accumulator_0.010, %14
  %15 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 1
  %16 = load float, ptr %15, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.1 = fadd reassoc float %add.2751.i, %16
  %17 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 2
  %18 = load float, ptr %17, align 8, !invariant.load !1, !noalias !9
  %add.2751.i.2 = fadd reassoc float %add.2751.i.1, %18
  %19 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 3
  %20 = load float, ptr %19, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.3 = fadd reassoc float %add.2751.i.2, %20
  %21 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 4
  %22 = load float, ptr %21, align 16, !invariant.load !1, !noalias !9
  %add.2751.i.4 = fadd reassoc float %add.2751.i.3, %22
  %23 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 5
  %24 = load float, ptr %23, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.5 = fadd reassoc float %add.2751.i.4, %24
  %25 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 6
  %26 = load float, ptr %25, align 8, !invariant.load !1, !noalias !9
  %add.2751.i.6 = fadd reassoc float %add.2751.i.5, %26
  %27 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014, i64 7
  %28 = load float, ptr %27, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.7 = fadd reassoc float %add.2751.i.6, %28
  %29 = getelementptr inbounds nuw [1 x [64 x float]], ptr %arg2, i64 0, i64 0, i64 %reduce.277.invar_address.dim.1.014
  store float %add.2751.i.7, ptr %29, align 8, !alias.scope !9
  %invar.inc5 = or disjoint i64 %reduce.277.invar_address.dim.1.014, 1
  %accumulator_0.010.1 = load float, ptr %arg1, align 64
  %30 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 0
  %31 = load float, ptr %30, align 32, !invariant.load !1, !noalias !9
  %add.2751.i.128 = fadd reassoc float %accumulator_0.010.1, %31
  %32 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 1
  %33 = load float, ptr %32, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.1.1 = fadd reassoc float %add.2751.i.128, %33
  %34 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 2
  %35 = load float, ptr %34, align 8, !invariant.load !1, !noalias !9
  %add.2751.i.2.1 = fadd reassoc float %add.2751.i.1.1, %35
  %36 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 3
  %37 = load float, ptr %36, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.3.1 = fadd reassoc float %add.2751.i.2.1, %37
  %38 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 4
  %39 = load float, ptr %38, align 16, !invariant.load !1, !noalias !9
  %add.2751.i.4.1 = fadd reassoc float %add.2751.i.3.1, %39
  %40 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 5
  %41 = load float, ptr %40, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.5.1 = fadd reassoc float %add.2751.i.4.1, %41
  %42 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 6
  %43 = load float, ptr %42, align 8, !invariant.load !1, !noalias !9
  %add.2751.i.6.1 = fadd reassoc float %add.2751.i.5.1, %43
  %44 = getelementptr inbounds nuw [1 x [64 x [8 x float]]], ptr %arg0, i64 0, i64 0, i64 %invar.inc5, i64 7
  %45 = load float, ptr %44, align 4, !invariant.load !1, !noalias !9
  %add.2751.i.7.1 = fadd reassoc float %add.2751.i.6.1, %45
  %46 = getelementptr inbounds nuw [1 x [64 x float]], ptr %arg2, i64 0, i64 0, i64 %invar.inc5
  store float %add.2751.i.7.1, ptr %46, align 4, !alias.scope !9
  %invar.inc5.1 = add nuw nsw i64 %reduce.277.invar_address.dim.1.014, 2
  %exitcond.1 = icmp eq i64 %invar.inc5.1, 64
  br i1 %exitcond.1, label %return, label %reduce.277.inner.loop_header.reduction_dim.2.preheader, !llvm.loop !19

return:                                           ; preds = %vector.body, %reduce.277.inner.loop_header.reduction_dim.2.preheader
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 29}
!1 = !{}
!2 = !{i64 2048}
!3 = !{i64 64}
!4 = !{i64 4}
!5 = !{i64 256}
!6 = !{!7}
!7 = distinct !{!7, !8}
!8 = distinct !{!8, !"LVerDomain"}
!9 = !{!10}
!10 = !{!"result slice: {index:70, offset:9264168960, size:256}", !11}
!11 = !{!"XLA host kernel reduce.277_kernel AA domain"}
!12 = !{!10, !13}
!13 = distinct !{!13, !8}
!14 = !{!7, !15}
!15 = distinct !{!15, !8}
!16 = distinct !{!16, !17, !18}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = !{!"llvm.loop.unroll.runtime.disable"}
!19 = distinct !{!19, !17}
