; ModuleID = '__compute_module_part_01'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_add_fusion.2.clone_parallel_bounds = private unnamed_addr constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 10]], [1 x [2 x i64]] [[2 x i64] [i64 10, i64 20]], [1 x [2 x i64]] [[2 x i64] [i64 20, i64 30]], [1 x [2 x i64]] [[2 x i64] [i64 30, i64 40]], [1 x [2 x i64]] [[2 x i64] [i64 40, i64 50]], [1 x [2 x i64]] [[2 x i64] [i64 50, i64 60]], [1 x [2 x i64]] [[2 x i64] [i64 60, i64 70]], [1 x [2 x i64]] [[2 x i64] [i64 70, i64 80]], [1 x [2 x i64]] [[2 x i64] [i64 80, i64 90]], [1 x [2 x i64]] [[2 x i64] [i64 90, i64 100]], [1 x [2 x i64]] [[2 x i64] [i64 100, i64 110]], [1 x [2 x i64]] [[2 x i64] [i64 110, i64 128]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_add_fusion.2.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not3 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not3, label %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader.lr.ph, label %return

broadcast_add_fusion.2.clone.loop_header.dim.1.preheader.lr.ph: ; preds = %1
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %2 = getelementptr inbounds nuw i8, ptr %arg0, i64 4
  %3 = load i32, ptr %2, align 4, !invariant.load !1, !noalias !5
  %broadcast.splatinsert7 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat8 = shufflevector <8 x i32> %broadcast.splatinsert7, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader

broadcast_add_fusion.2.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader.lr.ph, %broadcast_add_fusion.2.clone.loop_exit.dim.1
  %broadcast_add_fusion.2.clone.invar_address.dim.0.04 = phi i64 [ %lo_dim_0, %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader.lr.ph ], [ %invar.inc, %broadcast_add_fusion.2.clone.loop_exit.dim.1 ]
  %4 = mul i64 %broadcast_add_fusion.2.clone.invar_address.dim.0.04, 1572864
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.2.clone.loop_exit.dim.2, %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.2.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader ], [ %invar.inc3, %broadcast_add_fusion.2.clone.loop_exit.dim.2 ]
  %5 = mul nuw nsw i64 %broadcast_add_fusion.2.clone.invar_address.dim.1.02, 768
  %6 = add i64 %5, %4
  %broadcast.splatinsert = insertelement <8 x i64> poison, i64 %6, i64 0
  %broadcast.splat = shufflevector <8 x i64> %broadcast.splatinsert, <8 x i64> poison, <8 x i32> zeroinitializer
  %invariant.op = add <8 x i64> splat (i64 8), %broadcast.splat
  %invariant.op10 = add <8 x i64> splat (i64 16), %broadcast.splat
  %invariant.op12 = add <8 x i64> splat (i64 24), %broadcast.splat
  %invariant.op14 = add <8 x i64> splat (i64 32), %broadcast.splat
  %invariant.op16 = add <8 x i64> splat (i64 40), %broadcast.splat
  %invariant.op18 = add <8 x i64> splat (i64 48), %broadcast.splat
  %invariant.op20 = add <8 x i64> splat (i64 56), %broadcast.splat
  %invariant.op22 = add <8 x i64> splat (i64 64), %broadcast.splat
  %invariant.op24 = add <8 x i64> splat (i64 72), %broadcast.splat
  %invariant.op26 = add <8 x i64> splat (i64 80), %broadcast.splat
  %invariant.op28 = add <8 x i64> splat (i64 88), %broadcast.splat
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.2, %vector.body ]
  %vec.ind = phi <8 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, %vector.ph ], [ %vec.ind.next.2, %vector.body ]
  %7 = add <8 x i64> %broadcast.splat, %vec.ind
  %.reass = add <8 x i64> %vec.ind, %invariant.op
  %.reass11 = add <8 x i64> %vec.ind, %invariant.op10
  %.reass13 = add <8 x i64> %vec.ind, %invariant.op12
  %8 = trunc <8 x i64> %7 to <8 x i32>
  %9 = trunc <8 x i64> %.reass to <8 x i32>
  %10 = trunc <8 x i64> %.reass11 to <8 x i32>
  %11 = trunc <8 x i64> %.reass13 to <8 x i32>
  %12 = add <8 x i32> %broadcast.splat8, %8
  %13 = add <8 x i32> %broadcast.splat8, %9
  %14 = add <8 x i32> %broadcast.splat8, %10
  %15 = add <8 x i32> %broadcast.splat8, %11
  %16 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.2.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.2.clone.invar_address.dim.1.02, i64 %index
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 32
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 64
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 96
  store <8 x i32> %12, ptr %16, align 64, !alias.scope !5
  store <8 x i32> %13, ptr %17, align 32, !alias.scope !5
  store <8 x i32> %14, ptr %18, align 64, !alias.scope !5
  store <8 x i32> %15, ptr %19, align 32, !alias.scope !5
  %index.next = add nuw nsw i64 %index, 32
  %.reass15 = add <8 x i64> %vec.ind, %invariant.op14
  %.reass17 = add <8 x i64> %vec.ind, %invariant.op16
  %.reass19 = add <8 x i64> %vec.ind, %invariant.op18
  %.reass21 = add <8 x i64> %vec.ind, %invariant.op20
  %20 = trunc <8 x i64> %.reass15 to <8 x i32>
  %21 = trunc <8 x i64> %.reass17 to <8 x i32>
  %22 = trunc <8 x i64> %.reass19 to <8 x i32>
  %23 = trunc <8 x i64> %.reass21 to <8 x i32>
  %24 = add <8 x i32> %broadcast.splat8, %20
  %25 = add <8 x i32> %broadcast.splat8, %21
  %26 = add <8 x i32> %broadcast.splat8, %22
  %27 = add <8 x i32> %broadcast.splat8, %23
  %28 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.2.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.2.clone.invar_address.dim.1.02, i64 %index.next
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 32
  %30 = getelementptr inbounds nuw i8, ptr %28, i64 64
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 96
  store <8 x i32> %24, ptr %28, align 64, !alias.scope !5
  store <8 x i32> %25, ptr %29, align 32, !alias.scope !5
  store <8 x i32> %26, ptr %30, align 64, !alias.scope !5
  store <8 x i32> %27, ptr %31, align 32, !alias.scope !5
  %index.next.1 = add nuw nsw i64 %index, 64
  %.reass23 = add <8 x i64> %vec.ind, %invariant.op22
  %.reass25 = add <8 x i64> %vec.ind, %invariant.op24
  %.reass27 = add <8 x i64> %vec.ind, %invariant.op26
  %.reass29 = add <8 x i64> %vec.ind, %invariant.op28
  %32 = trunc <8 x i64> %.reass23 to <8 x i32>
  %33 = trunc <8 x i64> %.reass25 to <8 x i32>
  %34 = trunc <8 x i64> %.reass27 to <8 x i32>
  %35 = trunc <8 x i64> %.reass29 to <8 x i32>
  %36 = add <8 x i32> %broadcast.splat8, %32
  %37 = add <8 x i32> %broadcast.splat8, %33
  %38 = add <8 x i32> %broadcast.splat8, %34
  %39 = add <8 x i32> %broadcast.splat8, %35
  %40 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.2.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.2.clone.invar_address.dim.1.02, i64 %index.next.1
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 32
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 64
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 96
  store <8 x i32> %36, ptr %40, align 64, !alias.scope !5
  store <8 x i32> %37, ptr %41, align 32, !alias.scope !5
  store <8 x i32> %38, ptr %42, align 64, !alias.scope !5
  store <8 x i32> %39, ptr %43, align 32, !alias.scope !5
  %index.next.2 = add nuw nsw i64 %index, 96
  %vec.ind.next.2 = add <8 x i64> %vec.ind, splat (i64 96)
  %44 = icmp eq i64 %index.next.2, 768
  br i1 %44, label %broadcast_add_fusion.2.clone.loop_exit.dim.2, label %vector.body, !llvm.loop !8

broadcast_add_fusion.2.clone.loop_exit.dim.2:     ; preds = %vector.body
  %invar.inc3 = add nuw nsw i64 %broadcast_add_fusion.2.clone.invar_address.dim.1.02, 1
  %exitcond5 = icmp eq i64 %invar.inc3, 2048
  br i1 %exitcond5, label %broadcast_add_fusion.2.clone.loop_exit.dim.1, label %vector.ph, !llvm.loop !11

broadcast_add_fusion.2.clone.loop_exit.dim.1:     ; preds = %broadcast_add_fusion.2.clone.loop_exit.dim.2
  %invar.inc = add nuw nsw i64 %broadcast_add_fusion.2.clone.invar_address.dim.0.04, 1
  %exitcond6.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond6.not, label %return, label %broadcast_add_fusion.2.clone.loop_header.dim.1.preheader, !llvm.loop !13

return:                                           ; preds = %broadcast_add_fusion.2.clone.loop_exit.dim.1, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 1}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 8}
!5 = !{!6}
!6 = !{!"result slice: {index:7, offset:805306432, size:805306368}", !7}
!7 = !{!"XLA host kernel broadcast_add_fusion.2.clone AA domain"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.isvectorized", i32 1}
!10 = !{!"llvm.loop.unroll.runtime.disable"}
!11 = distinct !{!11, !12}
!12 = !{!"llvm.loop.unroll.disable"}
!13 = distinct !{!13, !12}
