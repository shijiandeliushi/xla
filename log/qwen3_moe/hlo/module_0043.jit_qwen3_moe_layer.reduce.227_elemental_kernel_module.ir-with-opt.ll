; ModuleID = '__compute_module_reduce.227_elemental_kernel_module'
source_filename = "__compute_module_reduce.227_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @reduce.227_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
reduce.227.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %scevgep = getelementptr inbounds nuw i8, ptr %arg2, i64 8192
  %scevgep19 = getelementptr inbounds nuw i8, ptr %arg1, i64 4
  %scevgep20 = getelementptr inbounds nuw i8, ptr %arg0, i64 16384
  %bound0 = icmp ult ptr %arg2, %scevgep19
  %bound1 = icmp ult ptr %arg1, %scevgep
  %found.conflict = and i1 %bound0, %bound1
  %bound021 = icmp ult ptr %arg2, %scevgep20
  %bound122 = icmp ult ptr %arg0, %scevgep
  %found.conflict23 = and i1 %bound021, %bound122
  %conflict.rdx = or i1 %found.conflict, %found.conflict23
  br label %vector.memcheck

vector.memcheck:                                  ; preds = %reduce.227.loop_exit.dim.2, %reduce.227.loop_body.dim.0.critedge
  %reduce.227.invar_address.dim.1.017 = phi i64 [ 0, %reduce.227.loop_body.dim.0.critedge ], [ %invar.inc5, %reduce.227.loop_exit.dim.2 ]
  br i1 %conflict.rdx, label %reduce.227.inner.loop_header.reduction_dim.3.preheader, label %vector.body

vector.body:                                      ; preds = %vector.memcheck
  %1 = load float, ptr %arg1, align 64, !alias.scope !6
  %broadcast.splatinsert = insertelement <8 x float> poison, float %1, i64 0
  %broadcast.splat = shufflevector <8 x float> %broadcast.splatinsert, <8 x float> poison, <8 x i32> zeroinitializer
  %2 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 0, i64 0
  %3 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 8, i64 0
  %wide.vec = load <16 x float>, ptr %2, align 64, !invariant.load !1, !noalias !9
  %strided.vec = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec24 = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %wide.vec25 = load <16 x float>, ptr %3, align 64, !invariant.load !1, !noalias !9
  %strided.vec26 = shufflevector <16 x float> %wide.vec25, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec27 = shufflevector <16 x float> %wide.vec25, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %4 = fadd reassoc <8 x float> %broadcast.splat, %strided.vec
  %5 = fadd reassoc <8 x float> %broadcast.splat, %strided.vec26
  %6 = fadd reassoc <8 x float> %4, %strided.vec24
  %7 = fadd reassoc <8 x float> %5, %strided.vec27
  %8 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 0
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store <8 x float> %6, ptr %8, align 64, !alias.scope !12, !noalias !14
  store <8 x float> %7, ptr %9, align 32, !alias.scope !12, !noalias !14
  %10 = load float, ptr %arg1, align 64, !alias.scope !6
  %broadcast.splatinsert.1 = insertelement <8 x float> poison, float %10, i64 0
  %broadcast.splat.1 = shufflevector <8 x float> %broadcast.splatinsert.1, <8 x float> poison, <8 x i32> zeroinitializer
  %11 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 16, i64 0
  %12 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 24, i64 0
  %wide.vec.1 = load <16 x float>, ptr %11, align 64, !invariant.load !1, !noalias !9
  %strided.vec.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec24.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %wide.vec25.1 = load <16 x float>, ptr %12, align 64, !invariant.load !1, !noalias !9
  %strided.vec26.1 = shufflevector <16 x float> %wide.vec25.1, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec27.1 = shufflevector <16 x float> %wide.vec25.1, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %13 = fadd reassoc <8 x float> %broadcast.splat.1, %strided.vec.1
  %14 = fadd reassoc <8 x float> %broadcast.splat.1, %strided.vec26.1
  %15 = fadd reassoc <8 x float> %13, %strided.vec24.1
  %16 = fadd reassoc <8 x float> %14, %strided.vec27.1
  %17 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 16
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 32
  store <8 x float> %15, ptr %17, align 64, !alias.scope !12, !noalias !14
  store <8 x float> %16, ptr %18, align 32, !alias.scope !12, !noalias !14
  %19 = load float, ptr %arg1, align 64, !alias.scope !6
  %broadcast.splatinsert.2 = insertelement <8 x float> poison, float %19, i64 0
  %broadcast.splat.2 = shufflevector <8 x float> %broadcast.splatinsert.2, <8 x float> poison, <8 x i32> zeroinitializer
  %20 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 32, i64 0
  %21 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 40, i64 0
  %wide.vec.2 = load <16 x float>, ptr %20, align 64, !invariant.load !1, !noalias !9
  %strided.vec.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec24.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %wide.vec25.2 = load <16 x float>, ptr %21, align 64, !invariant.load !1, !noalias !9
  %strided.vec26.2 = shufflevector <16 x float> %wide.vec25.2, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec27.2 = shufflevector <16 x float> %wide.vec25.2, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %22 = fadd reassoc <8 x float> %broadcast.splat.2, %strided.vec.2
  %23 = fadd reassoc <8 x float> %broadcast.splat.2, %strided.vec26.2
  %24 = fadd reassoc <8 x float> %22, %strided.vec24.2
  %25 = fadd reassoc <8 x float> %23, %strided.vec27.2
  %26 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 32
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  store <8 x float> %24, ptr %26, align 64, !alias.scope !12, !noalias !14
  store <8 x float> %25, ptr %27, align 32, !alias.scope !12, !noalias !14
  %28 = load float, ptr %arg1, align 64, !alias.scope !6
  %broadcast.splatinsert.3 = insertelement <8 x float> poison, float %28, i64 0
  %broadcast.splat.3 = shufflevector <8 x float> %broadcast.splatinsert.3, <8 x float> poison, <8 x i32> zeroinitializer
  %29 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 48, i64 0
  %30 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 56, i64 0
  %wide.vec.3 = load <16 x float>, ptr %29, align 64, !invariant.load !1, !noalias !9
  %strided.vec.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec24.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %wide.vec25.3 = load <16 x float>, ptr %30, align 64, !invariant.load !1, !noalias !9
  %strided.vec26.3 = shufflevector <16 x float> %wide.vec25.3, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec27.3 = shufflevector <16 x float> %wide.vec25.3, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %31 = fadd reassoc <8 x float> %broadcast.splat.3, %strided.vec.3
  %32 = fadd reassoc <8 x float> %broadcast.splat.3, %strided.vec26.3
  %33 = fadd reassoc <8 x float> %31, %strided.vec24.3
  %34 = fadd reassoc <8 x float> %32, %strided.vec27.3
  %35 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 48
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 32
  store <8 x float> %33, ptr %35, align 64, !alias.scope !12, !noalias !14
  store <8 x float> %34, ptr %36, align 32, !alias.scope !12, !noalias !14
  br label %reduce.227.loop_exit.dim.2

reduce.227.inner.loop_header.reduction_dim.3.preheader: ; preds = %vector.memcheck, %reduce.227.inner.loop_header.reduction_dim.3.preheader
  %reduce.227.invar_address.dim.2.015 = phi i64 [ %invar.inc6.7, %reduce.227.inner.loop_header.reduction_dim.3.preheader ], [ 0, %vector.memcheck ]
  %accumulator_0.011 = load float, ptr %arg1, align 64
  %37 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %reduce.227.invar_address.dim.2.015, i64 0
  %38 = load float, ptr %37, align 64, !invariant.load !1, !noalias !9
  %add.721.i = fadd reassoc float %accumulator_0.011, %38
  %39 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %reduce.227.invar_address.dim.2.015, i64 1
  %40 = load float, ptr %39, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1 = fadd reassoc float %add.721.i, %40
  %41 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %reduce.227.invar_address.dim.2.015
  store float %add.721.i.1, ptr %41, align 32, !alias.scope !9
  %invar.inc6 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 1
  %accumulator_0.011.1 = load float, ptr %arg1, align 64
  %42 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6, i64 0
  %43 = load float, ptr %42, align 8, !invariant.load !1, !noalias !9
  %add.721.i.129 = fadd reassoc float %accumulator_0.011.1, %43
  %44 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6, i64 1
  %45 = load float, ptr %44, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.1 = fadd reassoc float %add.721.i.129, %45
  %46 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6
  store float %add.721.i.1.1, ptr %46, align 4, !alias.scope !9
  %invar.inc6.1 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 2
  %accumulator_0.011.2 = load float, ptr %arg1, align 64
  %47 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.1, i64 0
  %48 = load float, ptr %47, align 16, !invariant.load !1, !noalias !9
  %add.721.i.2 = fadd reassoc float %accumulator_0.011.2, %48
  %49 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.1, i64 1
  %50 = load float, ptr %49, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.2 = fadd reassoc float %add.721.i.2, %50
  %51 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.1
  store float %add.721.i.1.2, ptr %51, align 8, !alias.scope !9
  %invar.inc6.2 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 3
  %accumulator_0.011.3 = load float, ptr %arg1, align 64
  %52 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.2, i64 0
  %53 = load float, ptr %52, align 8, !invariant.load !1, !noalias !9
  %add.721.i.3 = fadd reassoc float %accumulator_0.011.3, %53
  %54 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.2, i64 1
  %55 = load float, ptr %54, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.3 = fadd reassoc float %add.721.i.3, %55
  %56 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.2
  store float %add.721.i.1.3, ptr %56, align 4, !alias.scope !9
  %invar.inc6.3 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 4
  %accumulator_0.011.4 = load float, ptr %arg1, align 64
  %57 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.3, i64 0
  %58 = load float, ptr %57, align 32, !invariant.load !1, !noalias !9
  %add.721.i.4 = fadd reassoc float %accumulator_0.011.4, %58
  %59 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.3, i64 1
  %60 = load float, ptr %59, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.4 = fadd reassoc float %add.721.i.4, %60
  %61 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.3
  store float %add.721.i.1.4, ptr %61, align 16, !alias.scope !9
  %invar.inc6.4 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 5
  %accumulator_0.011.5 = load float, ptr %arg1, align 64
  %62 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.4, i64 0
  %63 = load float, ptr %62, align 8, !invariant.load !1, !noalias !9
  %add.721.i.5 = fadd reassoc float %accumulator_0.011.5, %63
  %64 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.4, i64 1
  %65 = load float, ptr %64, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.5 = fadd reassoc float %add.721.i.5, %65
  %66 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.4
  store float %add.721.i.1.5, ptr %66, align 4, !alias.scope !9
  %invar.inc6.5 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 6
  %accumulator_0.011.6 = load float, ptr %arg1, align 64
  %67 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.5, i64 0
  %68 = load float, ptr %67, align 16, !invariant.load !1, !noalias !9
  %add.721.i.6 = fadd reassoc float %accumulator_0.011.6, %68
  %69 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.5, i64 1
  %70 = load float, ptr %69, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.6 = fadd reassoc float %add.721.i.6, %70
  %71 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.5
  store float %add.721.i.1.6, ptr %71, align 8, !alias.scope !9
  %invar.inc6.6 = or disjoint i64 %reduce.227.invar_address.dim.2.015, 7
  %accumulator_0.011.7 = load float, ptr %arg1, align 64
  %72 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.6, i64 0
  %73 = load float, ptr %72, align 8, !invariant.load !1, !noalias !9
  %add.721.i.7 = fadd reassoc float %accumulator_0.011.7, %73
  %74 = getelementptr inbounds nuw [1 x [32 x [64 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.6, i64 1
  %75 = load float, ptr %74, align 4, !invariant.load !1, !noalias !9
  %add.721.i.1.7 = fadd reassoc float %add.721.i.7, %75
  %76 = getelementptr inbounds nuw [1 x [32 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce.227.invar_address.dim.1.017, i64 %invar.inc6.6
  store float %add.721.i.1.7, ptr %76, align 4, !alias.scope !9
  %invar.inc6.7 = add nuw nsw i64 %reduce.227.invar_address.dim.2.015, 8
  %exitcond.7 = icmp eq i64 %invar.inc6.7, 64
  br i1 %exitcond.7, label %reduce.227.loop_exit.dim.2, label %reduce.227.inner.loop_header.reduction_dim.3.preheader, !llvm.loop !16

reduce.227.loop_exit.dim.2:                       ; preds = %reduce.227.inner.loop_header.reduction_dim.3.preheader, %vector.body
  %invar.inc5 = add nuw nsw i64 %reduce.227.invar_address.dim.1.017, 1
  %exitcond18 = icmp eq i64 %invar.inc5, 32
  br i1 %exitcond18, label %return, label %vector.memcheck, !llvm.loop !18

return:                                           ; preds = %reduce.227.loop_exit.dim.2
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 9}
!1 = !{}
!2 = !{i64 16384}
!3 = !{i64 64}
!4 = !{i64 4}
!5 = !{i64 8192}
!6 = !{!7}
!7 = distinct !{!7, !8}
!8 = distinct !{!8, !"LVerDomain"}
!9 = !{!10}
!10 = !{!"result slice: {index:70, offset:524288, size:8192}", !11}
!11 = !{!"XLA host kernel reduce.227_kernel AA domain"}
!12 = !{!10, !13}
!13 = distinct !{!13, !8}
!14 = !{!7, !15}
!15 = distinct !{!15, !8}
!16 = distinct !{!16, !17}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = distinct !{!18, !19}
!19 = !{!"llvm.loop.unroll.disable"}
