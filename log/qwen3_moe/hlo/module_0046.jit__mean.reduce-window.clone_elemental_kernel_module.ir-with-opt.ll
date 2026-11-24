; ModuleID = '__compute_module_reduce-window.clone_elemental_kernel_module'
source_filename = "__compute_module_reduce-window.clone_elemental_kernel_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@reduce-window.clone_parallel_bounds = private unnamed_addr constant [2 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 1]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 1, i64 2]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @reduce-window.clone_kernel(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %lo_dim_1_gep = getelementptr inbounds [2 x [2 x [2 x i64]]], ptr @reduce-window.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 0
  %up_dim_1_gep = getelementptr inbounds [2 x [2 x [2 x i64]]], ptr @reduce-window.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 16
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 8
  %.not1421 = icmp ult i64 %lo_dim_1, %up_dim_1
  %2 = load float, ptr %arg1, align 64
  br i1 %.not1421, label %reduce-window.clone.loop_header.dim.2.preheader.us, label %return

reduce-window.clone.loop_body.dim.2.us:           ; preds = %reduce-window.clone.loop_header.dim.2.preheader.us, %reduce-window.clone.loop_header.window.0.loopexit.us
  %reduce-window.clone.invar_address.dim.2.020.us = phi i64 [ 0, %reduce-window.clone.loop_header.dim.2.preheader.us ], [ %invar.inc6.us, %reduce-window.clone.loop_header.window.0.loopexit.us ]
  %3 = shl nuw nsw i64 %reduce-window.clone.invar_address.dim.2.020.us, 5
  %4 = or disjoint i64 %3, 1
  %5 = or disjoint i64 %3, 2
  %6 = or disjoint i64 %3, 3
  %7 = or disjoint i64 %3, 4
  %8 = or disjoint i64 %3, 5
  %9 = or disjoint i64 %3, 6
  %10 = or disjoint i64 %3, 7
  %11 = or disjoint i64 %3, 8
  %12 = or disjoint i64 %3, 9
  %13 = or disjoint i64 %3, 10
  %14 = or disjoint i64 %3, 11
  %15 = or disjoint i64 %3, 12
  %16 = or disjoint i64 %3, 13
  %17 = or disjoint i64 %3, 14
  %18 = or disjoint i64 %3, 15
  %19 = or disjoint i64 %3, 16
  %20 = or disjoint i64 %3, 17
  %21 = or disjoint i64 %3, 18
  %22 = or disjoint i64 %3, 19
  %23 = or disjoint i64 %3, 20
  %24 = or disjoint i64 %3, 21
  %25 = or disjoint i64 %3, 22
  %26 = or disjoint i64 %3, 23
  %27 = or disjoint i64 %3, 24
  %28 = or disjoint i64 %3, 25
  %29 = or disjoint i64 %3, 26
  %30 = or disjoint i64 %3, 27
  %31 = or disjoint i64 %3, 28
  %32 = or disjoint i64 %3, 29
  %33 = or disjoint i64 %3, 30
  %34 = or disjoint i64 %3, 31
  br label %reduce-window.clone.loop_header.window.2.preheader.us

reduce-window.clone.loop_exit.dim.2.us:           ; preds = %reduce-window.clone.loop_header.window.0.loopexit.us
  %invar.inc5.us = add nuw nsw i64 %reduce-window.clone.invar_address.dim.1.022.us, 1
  %exitcond31.not = icmp eq i64 %invar.inc5.us, %up_dim_1
  br i1 %exitcond31.not, label %return, label %reduce-window.clone.loop_header.dim.2.preheader.us, !llvm.loop !6

reduce-window.clone.loop_header.window.2.preheader.us: ; preds = %reduce-window.clone.loop_exit.window.2.us, %reduce-window.clone.loop_body.dim.2.us
  %reduce_window_accum_ptr.118.us = phi float [ %2, %reduce-window.clone.loop_body.dim.2.us ], [ %.us-phi.us, %reduce-window.clone.loop_exit.window.2.us ]
  %reduce-window.clone.invar_address.window.1.017.us = phi i64 [ 0, %reduce-window.clone.loop_body.dim.2.us ], [ %invar.inc8.us, %reduce-window.clone.loop_exit.window.2.us ]
  %35 = add nuw nsw i64 %reduce-window.clone.invar_address.window.1.017.us, %102
  %36 = icmp ult i64 %35, 64
  br i1 %36, label %reduce-window.clone.loop_body.window.2.us.us.preheader, label %reduce-window.clone.loop_exit.window.2.us

reduce-window.clone.loop_body.window.2.us.us.preheader: ; preds = %reduce-window.clone.loop_header.window.2.preheader.us
  %37 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %3
  %38 = load float, ptr %37, align 64, !invariant.load !1, !noalias !8
  %add.61.i.us.us = fadd reassoc float %reduce_window_accum_ptr.118.us, %38
  %39 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %4
  %40 = load float, ptr %39, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.1 = fadd reassoc float %add.61.i.us.us, %40
  %41 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %5
  %42 = load float, ptr %41, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.2 = fadd reassoc float %add.61.i.us.us.1, %42
  %43 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %6
  %44 = load float, ptr %43, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.3 = fadd reassoc float %add.61.i.us.us.2, %44
  %45 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %7
  %46 = load float, ptr %45, align 16, !invariant.load !1, !noalias !8
  %add.61.i.us.us.4 = fadd reassoc float %add.61.i.us.us.3, %46
  %47 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %8
  %48 = load float, ptr %47, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.5 = fadd reassoc float %add.61.i.us.us.4, %48
  %49 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %9
  %50 = load float, ptr %49, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.6 = fadd reassoc float %add.61.i.us.us.5, %50
  %51 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %10
  %52 = load float, ptr %51, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.7 = fadd reassoc float %add.61.i.us.us.6, %52
  %53 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %11
  %54 = load float, ptr %53, align 32, !invariant.load !1, !noalias !8
  %add.61.i.us.us.8 = fadd reassoc float %add.61.i.us.us.7, %54
  %55 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %12
  %56 = load float, ptr %55, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.9 = fadd reassoc float %add.61.i.us.us.8, %56
  %57 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %13
  %58 = load float, ptr %57, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.10 = fadd reassoc float %add.61.i.us.us.9, %58
  %59 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %14
  %60 = load float, ptr %59, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.11 = fadd reassoc float %add.61.i.us.us.10, %60
  %61 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %15
  %62 = load float, ptr %61, align 16, !invariant.load !1, !noalias !8
  %add.61.i.us.us.12 = fadd reassoc float %add.61.i.us.us.11, %62
  %63 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %16
  %64 = load float, ptr %63, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.13 = fadd reassoc float %add.61.i.us.us.12, %64
  %65 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %17
  %66 = load float, ptr %65, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.14 = fadd reassoc float %add.61.i.us.us.13, %66
  %67 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %18
  %68 = load float, ptr %67, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.15 = fadd reassoc float %add.61.i.us.us.14, %68
  %69 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %19
  %70 = load float, ptr %69, align 64, !invariant.load !1, !noalias !8
  %add.61.i.us.us.16 = fadd reassoc float %add.61.i.us.us.15, %70
  %71 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %20
  %72 = load float, ptr %71, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.17 = fadd reassoc float %add.61.i.us.us.16, %72
  %73 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %21
  %74 = load float, ptr %73, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.18 = fadd reassoc float %add.61.i.us.us.17, %74
  %75 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %22
  %76 = load float, ptr %75, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.19 = fadd reassoc float %add.61.i.us.us.18, %76
  %77 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %23
  %78 = load float, ptr %77, align 16, !invariant.load !1, !noalias !8
  %add.61.i.us.us.20 = fadd reassoc float %add.61.i.us.us.19, %78
  %79 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %24
  %80 = load float, ptr %79, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.21 = fadd reassoc float %add.61.i.us.us.20, %80
  %81 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %25
  %82 = load float, ptr %81, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.22 = fadd reassoc float %add.61.i.us.us.21, %82
  %83 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %26
  %84 = load float, ptr %83, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.23 = fadd reassoc float %add.61.i.us.us.22, %84
  %85 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %27
  %86 = load float, ptr %85, align 32, !invariant.load !1, !noalias !8
  %add.61.i.us.us.24 = fadd reassoc float %add.61.i.us.us.23, %86
  %87 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %28
  %88 = load float, ptr %87, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.25 = fadd reassoc float %add.61.i.us.us.24, %88
  %89 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %29
  %90 = load float, ptr %89, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.26 = fadd reassoc float %add.61.i.us.us.25, %90
  %91 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %30
  %92 = load float, ptr %91, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.27 = fadd reassoc float %add.61.i.us.us.26, %92
  %93 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %31
  %94 = load float, ptr %93, align 16, !invariant.load !1, !noalias !8
  %add.61.i.us.us.28 = fadd reassoc float %add.61.i.us.us.27, %94
  %95 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %32
  %96 = load float, ptr %95, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.29 = fadd reassoc float %add.61.i.us.us.28, %96
  %97 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %33
  %98 = load float, ptr %97, align 8, !invariant.load !1, !noalias !8
  %add.61.i.us.us.30 = fadd reassoc float %add.61.i.us.us.29, %98
  %99 = getelementptr inbounds nuw [1 x [64 x [2048 x float]]], ptr %arg0, i64 0, i64 0, i64 %35, i64 %34
  %100 = load float, ptr %99, align 4, !invariant.load !1, !noalias !8
  %add.61.i.us.us.31 = fadd reassoc float %add.61.i.us.us.30, %100
  br label %reduce-window.clone.loop_exit.window.2.us

reduce-window.clone.loop_header.window.0.loopexit.us: ; preds = %reduce-window.clone.loop_exit.window.2.us
  %101 = getelementptr inbounds [1 x [2 x [64 x float]]], ptr %arg2, i64 0, i64 0, i64 %reduce-window.clone.invar_address.dim.1.022.us, i64 %reduce-window.clone.invar_address.dim.2.020.us
  store float %.us-phi.us, ptr %101, align 4, !alias.scope !8
  %invar.inc6.us = add nuw nsw i64 %reduce-window.clone.invar_address.dim.2.020.us, 1
  %exitcond30 = icmp eq i64 %invar.inc6.us, 64
  br i1 %exitcond30, label %reduce-window.clone.loop_exit.dim.2.us, label %reduce-window.clone.loop_body.dim.2.us

reduce-window.clone.loop_header.dim.2.preheader.us: ; preds = %1, %reduce-window.clone.loop_exit.dim.2.us
  %reduce-window.clone.invar_address.dim.1.022.us = phi i64 [ %invar.inc5.us, %reduce-window.clone.loop_exit.dim.2.us ], [ %lo_dim_1, %1 ]
  %102 = shl nsw i64 %reduce-window.clone.invar_address.dim.1.022.us, 5
  br label %reduce-window.clone.loop_body.dim.2.us

reduce-window.clone.loop_exit.window.2.us:        ; preds = %reduce-window.clone.loop_header.window.2.preheader.us, %reduce-window.clone.loop_body.window.2.us.us.preheader
  %.us-phi.us = phi float [ %add.61.i.us.us.31, %reduce-window.clone.loop_body.window.2.us.us.preheader ], [ %reduce_window_accum_ptr.118.us, %reduce-window.clone.loop_header.window.2.preheader.us ]
  %invar.inc8.us = add nuw nsw i64 %reduce-window.clone.invar_address.window.1.017.us, 1
  %exitcond = icmp eq i64 %invar.inc8.us, 32
  br i1 %exitcond, label %reduce-window.clone.loop_header.window.0.loopexit.us, label %reduce-window.clone.loop_header.window.2.preheader.us

return:                                           ; preds = %reduce-window.clone.loop_exit.dim.2.us, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = !{i64 4}
!5 = !{i64 512}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.unroll.disable"}
!8 = !{!9}
!9 = !{!"result slice: {index:12, offset:0, size:512}", !10}
!10 = !{!"XLA host kernel reduce-window.clone_kernel AA domain"}
