; ModuleID = '__compute_module_part_02'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_add_fusion.3.clone_parallel_bounds = private unnamed_addr constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 170]], [1 x [2 x i64]] [[2 x i64] [i64 170, i64 340]], [1 x [2 x i64]] [[2 x i64] [i64 340, i64 510]], [1 x [2 x i64]] [[2 x i64] [i64 510, i64 680]], [1 x [2 x i64]] [[2 x i64] [i64 680, i64 850]], [1 x [2 x i64]] [[2 x i64] [i64 850, i64 1020]], [1 x [2 x i64]] [[2 x i64] [i64 1020, i64 1190]], [1 x [2 x i64]] [[2 x i64] [i64 1190, i64 1360]], [1 x [2 x i64]] [[2 x i64] [i64 1360, i64 1530]], [1 x [2 x i64]] [[2 x i64] [i64 1530, i64 1700]], [1 x [2 x i64]] [[2 x i64] [i64 1700, i64 1870]], [1 x [2 x i64]] [[2 x i64] [i64 1870, i64 2048]]]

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
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph, label %return

broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph: ; preds = %1
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %2 = load i32, ptr %arg0, align 64, !invariant.load !1, !noalias !5
  %broadcast.splatinsert5 = insertelement <8 x i32> poison, i32 %2, i64 0
  %broadcast.splat6 = shufflevector <8 x i32> %broadcast.splatinsert5, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.3.clone.loop_exit.dim.1, %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph
  %broadcast_add_fusion.3.clone.invar_address.dim.0.03 = phi i64 [ %lo_dim_0, %broadcast_add_fusion.3.clone.loop_header.dim.1.preheader.lr.ph ], [ %invar.inc, %broadcast_add_fusion.3.clone.loop_exit.dim.1 ]
  %3 = mul i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.03, 2560
  %broadcast.splatinsert = insertelement <8 x i64> poison, i64 %3, i64 0
  %broadcast.splat = shufflevector <8 x i64> %broadcast.splatinsert, <8 x i64> poison, <8 x i32> zeroinitializer
  %invariant.op = add <8 x i64> splat (i64 8), %broadcast.splat
  %invariant.op7 = add <8 x i64> splat (i64 16), %broadcast.splat
  %invariant.op9 = add <8 x i64> splat (i64 24), %broadcast.splat
  %invariant.op11 = add <8 x i64> splat (i64 32), %broadcast.splat
  %invariant.op13 = add <8 x i64> splat (i64 40), %broadcast.splat
  %invariant.op15 = add <8 x i64> splat (i64 48), %broadcast.splat
  %invariant.op17 = add <8 x i64> splat (i64 56), %broadcast.splat
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.ind = phi <8 x i64> [ <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, %vector.ph ], [ %vec.ind.next.1, %vector.body ]
  %4 = add <8 x i64> %vec.ind, %broadcast.splat
  %.reass = add <8 x i64> %vec.ind, %invariant.op
  %.reass8 = add <8 x i64> %vec.ind, %invariant.op7
  %.reass10 = add <8 x i64> %vec.ind, %invariant.op9
  %5 = lshr <8 x i64> %4, splat (i64 32)
  %6 = lshr <8 x i64> %.reass, splat (i64 32)
  %7 = lshr <8 x i64> %.reass8, splat (i64 32)
  %8 = lshr <8 x i64> %.reass10, splat (i64 32)
  %9 = trunc nuw <8 x i64> %5 to <8 x i32>
  %10 = trunc nuw <8 x i64> %6 to <8 x i32>
  %11 = trunc nuw <8 x i64> %7 to <8 x i32>
  %12 = trunc nuw <8 x i64> %8 to <8 x i32>
  %13 = add <8 x i32> %broadcast.splat6, %9
  %14 = add <8 x i32> %broadcast.splat6, %10
  %15 = add <8 x i32> %broadcast.splat6, %11
  %16 = add <8 x i32> %broadcast.splat6, %12
  %17 = getelementptr inbounds [2048 x [2560 x i32]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.03, i64 %index
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 32
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 64
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 96
  store <8 x i32> %13, ptr %17, align 64, !alias.scope !5
  store <8 x i32> %14, ptr %18, align 32, !alias.scope !5
  store <8 x i32> %15, ptr %19, align 64, !alias.scope !5
  store <8 x i32> %16, ptr %20, align 32, !alias.scope !5
  %index.next = or disjoint i64 %index, 32
  %.reass12 = add <8 x i64> %vec.ind, %invariant.op11
  %.reass14 = add <8 x i64> %vec.ind, %invariant.op13
  %.reass16 = add <8 x i64> %vec.ind, %invariant.op15
  %.reass18 = add <8 x i64> %vec.ind, %invariant.op17
  %21 = lshr <8 x i64> %.reass12, splat (i64 32)
  %22 = lshr <8 x i64> %.reass14, splat (i64 32)
  %23 = lshr <8 x i64> %.reass16, splat (i64 32)
  %24 = lshr <8 x i64> %.reass18, splat (i64 32)
  %25 = trunc nuw <8 x i64> %21 to <8 x i32>
  %26 = trunc nuw <8 x i64> %22 to <8 x i32>
  %27 = trunc nuw <8 x i64> %23 to <8 x i32>
  %28 = trunc nuw <8 x i64> %24 to <8 x i32>
  %29 = add <8 x i32> %broadcast.splat6, %25
  %30 = add <8 x i32> %broadcast.splat6, %26
  %31 = add <8 x i32> %broadcast.splat6, %27
  %32 = add <8 x i32> %broadcast.splat6, %28
  %33 = getelementptr inbounds [2048 x [2560 x i32]], ptr %arg1, i64 0, i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.03, i64 %index.next
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 32
  %35 = getelementptr inbounds nuw i8, ptr %33, i64 64
  %36 = getelementptr inbounds nuw i8, ptr %33, i64 96
  store <8 x i32> %29, ptr %33, align 64, !alias.scope !5
  store <8 x i32> %30, ptr %34, align 32, !alias.scope !5
  store <8 x i32> %31, ptr %35, align 64, !alias.scope !5
  store <8 x i32> %32, ptr %36, align 32, !alias.scope !5
  %index.next.1 = add nuw nsw i64 %index, 64
  %vec.ind.next.1 = add <8 x i64> %vec.ind, splat (i64 64)
  %37 = icmp eq i64 %index.next.1, 2560
  br i1 %37, label %broadcast_add_fusion.3.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !8

broadcast_add_fusion.3.clone.loop_exit.dim.1:     ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %broadcast_add_fusion.3.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !11

return:                                           ; preds = %broadcast_add_fusion.3.clone.loop_exit.dim.1, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 2}
!1 = !{}
!2 = !{i64 20971520}
!3 = !{i64 64}
!4 = !{i64 8}
!5 = !{!6}
!6 = !{!"result slice: {index:7, offset:41943104, size:20971520}", !7}
!7 = !{!"XLA host kernel broadcast_add_fusion.3.clone AA domain"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.isvectorized", i32 1}
!10 = !{!"llvm.loop.unroll.runtime.disable"}
!11 = distinct !{!11, !12}
!12 = !{!"llvm.loop.unroll.disable"}
