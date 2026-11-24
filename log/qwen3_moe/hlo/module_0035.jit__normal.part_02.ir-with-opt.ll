; ModuleID = '__compute_module_part_02'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_add_fusion.3.clone_parallel_bounds = private unnamed_addr constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 10]], [1 x [2 x i64]] [[2 x i64] [i64 10, i64 20]], [1 x [2 x i64]] [[2 x i64] [i64 20, i64 30]], [1 x [2 x i64]] [[2 x i64] [i64 30, i64 40]], [1 x [2 x i64]] [[2 x i64] [i64 40, i64 50]], [1 x [2 x i64]] [[2 x i64] [i64 50, i64 60]], [1 x [2 x i64]] [[2 x i64] [i64 60, i64 70]], [1 x [2 x i64]] [[2 x i64] [i64 70, i64 80]], [1 x [2 x i64]] [[2 x i64] [i64 80, i64 90]], [1 x [2 x i64]] [[2 x i64] [i64 90, i64 100]], [1 x [2 x i64]] [[2 x i64] [i64 100, i64 110]], [1 x [2 x i64]] [[2 x i64] [i64 110, i64 128]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_add_fusion.3.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.3.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.3.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not3 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not3, label %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph, label %return

broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph: ; preds = %1
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %2 = load i32, ptr %arg0, align 64, !invariant.load !1, !noalias !5
  br label %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader

broadcast_add_fusion.3.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph, %broadcast_add_fusion.3.clone.loop_exit.dim.1
  %broadcast_add_fusion.3.clone.invar_address.dim.0.04 = phi i64 [ %lo_dim_0, %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph ], [ %invar.inc, %broadcast_add_fusion.3.clone.loop_exit.dim.1 ]
  %3 = mul i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, 1572864
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.3.clone.loop_exit.dim.2, %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.3.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader ], [ %invar.inc3, %broadcast_add_fusion.3.clone.loop_exit.dim.2 ]
  %4 = shl nuw nsw i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, 11
  %5 = add i64 %4, %3
  %6 = lshr i64 %5, 32
  %7 = trunc nuw i64 %6 to i32
  %8 = add i32 %2, %7
  %broadcast.splatinsert = insertelement <8 x i32> poison, i32 %8, i64 0
  %broadcast.splat = shufflevector <8 x i32> %broadcast.splatinsert, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.7, %vector.body ]
  %9 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 64
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 96
  store <8 x i32> %broadcast.splat, ptr %9, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %10, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %11, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %12, align 32, !alias.scope !5
  %index.next = or disjoint i64 %index, 32
  %13 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 64
  %16 = getelementptr inbounds nuw i8, ptr %13, i64 96
  store <8 x i32> %broadcast.splat, ptr %13, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %14, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %15, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %16, align 32, !alias.scope !5
  %index.next.1 = or disjoint i64 %index, 64
  %17 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.1
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 64
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 96
  store <8 x i32> %broadcast.splat, ptr %17, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %18, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %19, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %20, align 32, !alias.scope !5
  %index.next.2 = or disjoint i64 %index, 96
  %21 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.2
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 64
  %24 = getelementptr inbounds nuw i8, ptr %21, i64 96
  store <8 x i32> %broadcast.splat, ptr %21, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %22, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %23, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %24, align 32, !alias.scope !5
  %index.next.3 = or disjoint i64 %index, 128
  %25 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.3
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 32
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 64
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 96
  store <8 x i32> %broadcast.splat, ptr %25, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %26, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %27, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %28, align 32, !alias.scope !5
  %index.next.4 = or disjoint i64 %index, 160
  %29 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.4
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 64
  %32 = getelementptr inbounds nuw i8, ptr %29, i64 96
  store <8 x i32> %broadcast.splat, ptr %29, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %30, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %31, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %32, align 32, !alias.scope !5
  %index.next.5 = or disjoint i64 %index, 192
  %33 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.5
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 32
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 64
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 96
  store <8 x i32> %broadcast.splat, ptr %33, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %34, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %35, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %36, align 32, !alias.scope !5
  %index.next.6 = or disjoint i64 %index, 224
  %37 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, i64 %index.next.6
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %37, i64 64
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 96
  store <8 x i32> %broadcast.splat, ptr %37, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %38, align 32, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %39, align 64, !alias.scope !5
  store <8 x i32> %broadcast.splat, ptr %40, align 32, !alias.scope !5
  %index.next.7 = add nuw nsw i64 %index, 256
  %41 = icmp eq i64 %index.next.7, 2048
  br i1 %41, label %broadcast_add_fusion.3.clone.loop_exit.dim.2, label %vector.body, !llvm.loop !8

broadcast_add_fusion.3.clone.loop_exit.dim.2:     ; preds = %vector.body
  %invar.inc3 = add nuw nsw i64 %broadcast_add_fusion.3.clone.invar_address.dim.1.02, 1
  %exitcond5 = icmp eq i64 %invar.inc3, 768
  br i1 %exitcond5, label %broadcast_add_fusion.3.clone.loop_exit.dim.1, label %vector.ph, !llvm.loop !11

broadcast_add_fusion.3.clone.loop_exit.dim.1:     ; preds = %broadcast_add_fusion.3.clone.loop_exit.dim.2
  %invar.inc = add nuw nsw i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.04, 1
  %exitcond6.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond6.not, label %return, label %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader, !llvm.loop !13

return:                                           ; preds = %broadcast_add_fusion.3.clone.loop_exit.dim.1, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 2}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 8}
!5 = !{!6}
!6 = !{!"result slice: {index:7, offset:1610612800, size:805306368}", !7}
!7 = !{!"XLA host kernel broadcast_add_fusion.3.clone AA domain"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.isvectorized", i32 1}
!10 = !{!"llvm.loop.unroll.runtime.disable"}
!11 = distinct !{!11, !12}
!12 = !{!"llvm.loop.unroll.disable"}
!13 = distinct !{!13, !12}
