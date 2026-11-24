; ModuleID = '__compute_module_part_04'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_add_fusion.clone_parallel_bounds = private unnamed_addr constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 10]], [1 x [2 x i64]] [[2 x i64] [i64 10, i64 20]], [1 x [2 x i64]] [[2 x i64] [i64 20, i64 30]], [1 x [2 x i64]] [[2 x i64] [i64 30, i64 40]], [1 x [2 x i64]] [[2 x i64] [i64 40, i64 50]], [1 x [2 x i64]] [[2 x i64] [i64 50, i64 60]], [1 x [2 x i64]] [[2 x i64] [i64 60, i64 70]], [1 x [2 x i64]] [[2 x i64] [i64 70, i64 80]], [1 x [2 x i64]] [[2 x i64] [i64 80, i64 90]], [1 x [2 x i64]] [[2 x i64] [i64 90, i64 100]], [1 x [2 x i64]] [[2 x i64] [i64 100, i64 110]], [1 x [2 x i64]] [[2 x i64] [i64 110, i64 128]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_add_fusion.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg3_gep = getelementptr i8, ptr %args, i64 48
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg5_gep = getelementptr i8, ptr %args, i64 80
  %arg5 = load ptr, ptr %arg5_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not3 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not3, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.lr.ph, label %return

broadcast_add_fusion.clone.loop_header.dim.1.preheader.lr.ph: ; preds = %1
  %arg4_gep = getelementptr i8, ptr %args, i64 64
  %arg4 = load ptr, ptr %arg4_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %2 = load i32, ptr %arg1, align 64, !invariant.load !1, !noalias !6
  %.fr = freeze i32 %2
  %shft.chk = icmp ult i32 %.fr, 32
  %3 = sub i32 32, %.fr
  %shft.chk13 = icmp ult i32 %3, 32
  %4 = getelementptr inbounds nuw i8, ptr %arg1, i64 4
  %5 = load i32, ptr %4, align 4, !invariant.load !1, !noalias !6
  %.fr61 = freeze i32 %5
  %shft.chk14 = icmp ult i32 %.fr61, 32
  %6 = sub i32 32, %.fr61
  %shft.chk16 = icmp ult i32 %6, 32
  %7 = getelementptr inbounds nuw i8, ptr %arg1, i64 8
  %8 = load i32, ptr %7, align 8, !invariant.load !1, !noalias !6
  %.fr62 = freeze i32 %8
  %shft.chk17 = icmp ult i32 %.fr62, 32
  %9 = sub i32 32, %.fr62
  %shft.chk19 = icmp ult i32 %9, 32
  %10 = getelementptr inbounds nuw i8, ptr %arg1, i64 12
  %11 = load i32, ptr %10, align 4, !invariant.load !1, !noalias !6
  %.fr63 = freeze i32 %11
  %shft.chk20 = icmp ult i32 %.fr63, 32
  %12 = sub i32 32, %.fr63
  %shft.chk22 = icmp ult i32 %12, 32
  %13 = load i32, ptr %arg0, align 64, !invariant.load !1, !noalias !6
  %14 = load i32, ptr %arg4, align 64, !invariant.load !1, !noalias !6
  %15 = add i32 %13, 1
  %16 = add i32 %15, %14
  br i1 %shft.chk, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us.preheader, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader

broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.lr.ph
  %broadcast.splatinsert = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat = shufflevector <8 x i32> %broadcast.splatinsert, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert156 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat157 = shufflevector <8 x i32> %broadcast.splatinsert156, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert158 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat159 = shufflevector <8 x i32> %broadcast.splatinsert158, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert160 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat161 = shufflevector <8 x i32> %broadcast.splatinsert160, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert162 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat163 = shufflevector <8 x i32> %broadcast.splatinsert162, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert164 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat165 = shufflevector <8 x i32> %broadcast.splatinsert164, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert166 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat167 = shufflevector <8 x i32> %broadcast.splatinsert166, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert168 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat169 = shufflevector <8 x i32> %broadcast.splatinsert168, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %broadcast_add_fusion.clone.loop_header.dim.1.preheader

broadcast_add_fusion.clone.loop_header.dim.1.preheader.us.preheader: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.lr.ph
  %broadcast.splatinsert605 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat606 = shufflevector <8 x i32> %broadcast.splatinsert605, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert607 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat608 = shufflevector <8 x i32> %broadcast.splatinsert607, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert609 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat610 = shufflevector <8 x i32> %broadcast.splatinsert609, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert611 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat612 = shufflevector <8 x i32> %broadcast.splatinsert611, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert613 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat614 = shufflevector <8 x i32> %broadcast.splatinsert613, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert615 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat616 = shufflevector <8 x i32> %broadcast.splatinsert615, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert617 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat618 = shufflevector <8 x i32> %broadcast.splatinsert617, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert582 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat583 = shufflevector <8 x i32> %broadcast.splatinsert582, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert584 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat585 = shufflevector <8 x i32> %broadcast.splatinsert584, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert586 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat587 = shufflevector <8 x i32> %broadcast.splatinsert586, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert588 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat589 = shufflevector <8 x i32> %broadcast.splatinsert588, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert590 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat591 = shufflevector <8 x i32> %broadcast.splatinsert590, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert592 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat593 = shufflevector <8 x i32> %broadcast.splatinsert592, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert594 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat595 = shufflevector <8 x i32> %broadcast.splatinsert594, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert559 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat560 = shufflevector <8 x i32> %broadcast.splatinsert559, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert561 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat562 = shufflevector <8 x i32> %broadcast.splatinsert561, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert563 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat564 = shufflevector <8 x i32> %broadcast.splatinsert563, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert565 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat566 = shufflevector <8 x i32> %broadcast.splatinsert565, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert567 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat568 = shufflevector <8 x i32> %broadcast.splatinsert567, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert569 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat570 = shufflevector <8 x i32> %broadcast.splatinsert569, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert571 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat572 = shufflevector <8 x i32> %broadcast.splatinsert571, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert536 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat537 = shufflevector <8 x i32> %broadcast.splatinsert536, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert538 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat539 = shufflevector <8 x i32> %broadcast.splatinsert538, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert540 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat541 = shufflevector <8 x i32> %broadcast.splatinsert540, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert542 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat543 = shufflevector <8 x i32> %broadcast.splatinsert542, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert544 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat545 = shufflevector <8 x i32> %broadcast.splatinsert544, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert546 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat547 = shufflevector <8 x i32> %broadcast.splatinsert546, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert548 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat549 = shufflevector <8 x i32> %broadcast.splatinsert548, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert513 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat514 = shufflevector <8 x i32> %broadcast.splatinsert513, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert515 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat516 = shufflevector <8 x i32> %broadcast.splatinsert515, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert517 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat518 = shufflevector <8 x i32> %broadcast.splatinsert517, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert519 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat520 = shufflevector <8 x i32> %broadcast.splatinsert519, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert521 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat522 = shufflevector <8 x i32> %broadcast.splatinsert521, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert523 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat524 = shufflevector <8 x i32> %broadcast.splatinsert523, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert525 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat526 = shufflevector <8 x i32> %broadcast.splatinsert525, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert465 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat466 = shufflevector <8 x i32> %broadcast.splatinsert465, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert467 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat468 = shufflevector <8 x i32> %broadcast.splatinsert467, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert469 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat470 = shufflevector <8 x i32> %broadcast.splatinsert469, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert471 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat472 = shufflevector <8 x i32> %broadcast.splatinsert471, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert473 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat474 = shufflevector <8 x i32> %broadcast.splatinsert473, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert475 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat476 = shufflevector <8 x i32> %broadcast.splatinsert475, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert502 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat503 = shufflevector <8 x i32> %broadcast.splatinsert502, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert477 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat478 = shufflevector <8 x i32> %broadcast.splatinsert477, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert479 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat480 = shufflevector <8 x i32> %broadcast.splatinsert479, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert417 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat418 = shufflevector <8 x i32> %broadcast.splatinsert417, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert419 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat420 = shufflevector <8 x i32> %broadcast.splatinsert419, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert446 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat447 = shufflevector <8 x i32> %broadcast.splatinsert446, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert448 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat449 = shufflevector <8 x i32> %broadcast.splatinsert448, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert450 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat451 = shufflevector <8 x i32> %broadcast.splatinsert450, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert452 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat453 = shufflevector <8 x i32> %broadcast.splatinsert452, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert454 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat455 = shufflevector <8 x i32> %broadcast.splatinsert454, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert421 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat422 = shufflevector <8 x i32> %broadcast.splatinsert421, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert423 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat424 = shufflevector <8 x i32> %broadcast.splatinsert423, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert425 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat426 = shufflevector <8 x i32> %broadcast.splatinsert425, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert427 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat428 = shufflevector <8 x i32> %broadcast.splatinsert427, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert429 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat430 = shufflevector <8 x i32> %broadcast.splatinsert429, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert431 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat432 = shufflevector <8 x i32> %broadcast.splatinsert431, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert369 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat370 = shufflevector <8 x i32> %broadcast.splatinsert369, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert371 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat372 = shufflevector <8 x i32> %broadcast.splatinsert371, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert373 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat374 = shufflevector <8 x i32> %broadcast.splatinsert373, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert400 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat401 = shufflevector <8 x i32> %broadcast.splatinsert400, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert402 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat403 = shufflevector <8 x i32> %broadcast.splatinsert402, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert404 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat405 = shufflevector <8 x i32> %broadcast.splatinsert404, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert406 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat407 = shufflevector <8 x i32> %broadcast.splatinsert406, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert375 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat376 = shufflevector <8 x i32> %broadcast.splatinsert375, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert377 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat378 = shufflevector <8 x i32> %broadcast.splatinsert377, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert379 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat380 = shufflevector <8 x i32> %broadcast.splatinsert379, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert381 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat382 = shufflevector <8 x i32> %broadcast.splatinsert381, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert383 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat384 = shufflevector <8 x i32> %broadcast.splatinsert383, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert321 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat322 = shufflevector <8 x i32> %broadcast.splatinsert321, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert323 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat324 = shufflevector <8 x i32> %broadcast.splatinsert323, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert325 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat326 = shufflevector <8 x i32> %broadcast.splatinsert325, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert327 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat328 = shufflevector <8 x i32> %broadcast.splatinsert327, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert354 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat355 = shufflevector <8 x i32> %broadcast.splatinsert354, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert356 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat357 = shufflevector <8 x i32> %broadcast.splatinsert356, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert358 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat359 = shufflevector <8 x i32> %broadcast.splatinsert358, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert329 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat330 = shufflevector <8 x i32> %broadcast.splatinsert329, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert331 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat332 = shufflevector <8 x i32> %broadcast.splatinsert331, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert333 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat334 = shufflevector <8 x i32> %broadcast.splatinsert333, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert335 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat336 = shufflevector <8 x i32> %broadcast.splatinsert335, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert273 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat274 = shufflevector <8 x i32> %broadcast.splatinsert273, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert275 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat276 = shufflevector <8 x i32> %broadcast.splatinsert275, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert277 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat278 = shufflevector <8 x i32> %broadcast.splatinsert277, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert279 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat280 = shufflevector <8 x i32> %broadcast.splatinsert279, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert281 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat282 = shufflevector <8 x i32> %broadcast.splatinsert281, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert308 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat309 = shufflevector <8 x i32> %broadcast.splatinsert308, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert310 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat311 = shufflevector <8 x i32> %broadcast.splatinsert310, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert283 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat284 = shufflevector <8 x i32> %broadcast.splatinsert283, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert285 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat286 = shufflevector <8 x i32> %broadcast.splatinsert285, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert287 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat288 = shufflevector <8 x i32> %broadcast.splatinsert287, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert225 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat226 = shufflevector <8 x i32> %broadcast.splatinsert225, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert227 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat228 = shufflevector <8 x i32> %broadcast.splatinsert227, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert229 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat230 = shufflevector <8 x i32> %broadcast.splatinsert229, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert231 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat232 = shufflevector <8 x i32> %broadcast.splatinsert231, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert233 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat234 = shufflevector <8 x i32> %broadcast.splatinsert233, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert235 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat236 = shufflevector <8 x i32> %broadcast.splatinsert235, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert262 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat263 = shufflevector <8 x i32> %broadcast.splatinsert262, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert237 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat238 = shufflevector <8 x i32> %broadcast.splatinsert237, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert239 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat240 = shufflevector <8 x i32> %broadcast.splatinsert239, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert200 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat201 = shufflevector <8 x i32> %broadcast.splatinsert200, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert202 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat203 = shufflevector <8 x i32> %broadcast.splatinsert202, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert204 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat205 = shufflevector <8 x i32> %broadcast.splatinsert204, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert206 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat207 = shufflevector <8 x i32> %broadcast.splatinsert206, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert208 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat209 = shufflevector <8 x i32> %broadcast.splatinsert208, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert210 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat211 = shufflevector <8 x i32> %broadcast.splatinsert210, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert212 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat213 = shufflevector <8 x i32> %broadcast.splatinsert212, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert214 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat215 = shufflevector <8 x i32> %broadcast.splatinsert214, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert173 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat174 = shufflevector <8 x i32> %broadcast.splatinsert173, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert175 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat176 = shufflevector <8 x i32> %broadcast.splatinsert175, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert177 = insertelement <8 x i32> poison, i32 %.fr61, i64 0
  %broadcast.splat178 = shufflevector <8 x i32> %broadcast.splatinsert177, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert179 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat180 = shufflevector <8 x i32> %broadcast.splatinsert179, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert181 = insertelement <8 x i32> poison, i32 %.fr62, i64 0
  %broadcast.splat182 = shufflevector <8 x i32> %broadcast.splatinsert181, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert183 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat184 = shufflevector <8 x i32> %broadcast.splatinsert183, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert185 = insertelement <8 x i32> poison, i32 %.fr63, i64 0
  %broadcast.splat186 = shufflevector <8 x i32> %broadcast.splatinsert185, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert187 = insertelement <8 x i32> poison, i32 %12, i64 0
  %broadcast.splat188 = shufflevector <8 x i32> %broadcast.splatinsert187, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert189 = insertelement <8 x i32> poison, i32 %16, i64 0
  %broadcast.splat190 = shufflevector <8 x i32> %broadcast.splatinsert189, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us

broadcast_add_fusion.clone.loop_header.dim.1.preheader.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us.preheader, %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us
  %broadcast_add_fusion.clone.invar_address.dim.0.04.us = phi i64 [ %invar.inc.us, %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us ], [ %lo_dim_0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us.preheader ]
  br i1 %shft.chk13, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16

vector.ph604:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13 = phi i64 [ %invar.inc11.us.us14, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16 ]
  br label %vector.body619

vector.body619:                                   ; preds = %vector.body619, %vector.ph604
  %index620 = phi i64 [ 0, %vector.ph604 ], [ %index.next623.1, %vector.body619 ]
  %17 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
  %wide.load621 = load <8 x i32>, ptr %17, align 64, !invariant.load !1, !noalias !6
  %18 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
  %wide.load622 = load <8 x i32>, ptr %18, align 64, !invariant.load !1, !noalias !6
  %19 = add <8 x i32> %wide.load622, %wide.load621
  %20 = shl <8 x i32> %wide.load622, %broadcast.splat606
  %21 = xor <8 x i32> %20, %19
  %22 = add <8 x i32> %21, %19
  %23 = lshr <8 x i32> %21, %broadcast.splat608
  %24 = select i1 %shft.chk16, <8 x i32> %23, <8 x i32> zeroinitializer
  %25 = xor <8 x i32> %24, %22
  %26 = add <8 x i32> %25, %22
  %27 = shl <8 x i32> %25, %broadcast.splat610
  %28 = select i1 %shft.chk17, <8 x i32> %27, <8 x i32> zeroinitializer
  %29 = lshr <8 x i32> %25, %broadcast.splat612
  %30 = select i1 %shft.chk19, <8 x i32> %29, <8 x i32> zeroinitializer
  %31 = or <8 x i32> %28, %30
  %32 = xor <8 x i32> %31, %26
  %33 = add <8 x i32> %32, %26
  %34 = shl <8 x i32> %32, %broadcast.splat614
  %35 = select i1 %shft.chk20, <8 x i32> %34, <8 x i32> zeroinitializer
  %36 = lshr <8 x i32> %32, %broadcast.splat616
  %37 = select i1 %shft.chk22, <8 x i32> %36, <8 x i32> zeroinitializer
  %38 = or <8 x i32> %35, %37
  %39 = xor <8 x i32> %38, %33
  %40 = add <8 x i32> %broadcast.splat618, %39
  %41 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
  store <8 x i32> %40, ptr %41, align 64, !alias.scope !6
  %index.next623 = or disjoint i64 %index620, 8
  %42 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
  %wide.load621.1 = load <8 x i32>, ptr %42, align 32, !invariant.load !1, !noalias !6
  %43 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
  %wide.load622.1 = load <8 x i32>, ptr %43, align 32, !invariant.load !1, !noalias !6
  %44 = add <8 x i32> %wide.load622.1, %wide.load621.1
  %45 = shl <8 x i32> %wide.load622.1, %broadcast.splat606
  %46 = xor <8 x i32> %45, %44
  %47 = add <8 x i32> %46, %44
  %48 = lshr <8 x i32> %46, %broadcast.splat608
  %49 = select i1 %shft.chk16, <8 x i32> %48, <8 x i32> zeroinitializer
  %50 = xor <8 x i32> %49, %47
  %51 = add <8 x i32> %50, %47
  %52 = shl <8 x i32> %50, %broadcast.splat610
  %53 = select i1 %shft.chk17, <8 x i32> %52, <8 x i32> zeroinitializer
  %54 = lshr <8 x i32> %50, %broadcast.splat612
  %55 = select i1 %shft.chk19, <8 x i32> %54, <8 x i32> zeroinitializer
  %56 = or <8 x i32> %53, %55
  %57 = xor <8 x i32> %56, %51
  %58 = add <8 x i32> %57, %51
  %59 = shl <8 x i32> %57, %broadcast.splat614
  %60 = select i1 %shft.chk20, <8 x i32> %59, <8 x i32> zeroinitializer
  %61 = lshr <8 x i32> %57, %broadcast.splat616
  %62 = select i1 %shft.chk22, <8 x i32> %61, <8 x i32> zeroinitializer
  %63 = or <8 x i32> %60, %62
  %64 = xor <8 x i32> %63, %58
  %65 = add <8 x i32> %broadcast.splat618, %64
  %66 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
  store <8 x i32> %65, ptr %66, align 32, !alias.scope !6
  %index.next623.1 = add nuw nsw i64 %index620, 16
  %67 = icmp eq i64 %index.next623.1, 768
  br i1 %67, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split, label %vector.body619, !llvm.loop !9

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split: ; preds = %vector.body619
  %invar.inc11.us.us14 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, 1
  %exitcond86 = icmp eq i64 %invar.inc11.us.us14, 2048
  br i1 %exitcond86, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph604, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us
  br i1 %shft.chk14, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us, label %vector.ph604

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16
  br i1 %shft.chk16, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us, label %vector.ph581

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us
  br i1 %shft.chk17, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us, label %vector.ph558

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us
  br i1 %shft.chk19, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us, label %vector.ph535

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us
  br i1 %shft.chk20, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, label %vector.ph512

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us = phi i64 [ %invar.inc11.us.us14.us.us.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us ]
  br i1 %shft.chk22, label %vector.body481, label %vector.body504

vector.body504:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, %vector.body504
  %index505 = phi i64 [ %index.next508.2, %vector.body504 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us ]
  %68 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  %wide.load506 = load <8 x i32>, ptr %68, align 32, !invariant.load !1, !noalias !6
  %69 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  %wide.load507 = load <8 x i32>, ptr %69, align 32, !invariant.load !1, !noalias !6
  %70 = add <8 x i32> %wide.load507, %wide.load506
  %71 = shl <8 x i32> %wide.load507, %broadcast.splat466
  %72 = xor <8 x i32> %71, %70
  %73 = add <8 x i32> %72, %70
  %74 = shl <8 x i32> %72, %broadcast.splat468
  %75 = lshr <8 x i32> %72, %broadcast.splat470
  %76 = or disjoint <8 x i32> %74, %75
  %77 = xor <8 x i32> %76, %73
  %78 = add <8 x i32> %77, %73
  %79 = shl <8 x i32> %77, %broadcast.splat472
  %80 = lshr <8 x i32> %77, %broadcast.splat474
  %81 = or disjoint <8 x i32> %79, %80
  %82 = xor <8 x i32> %81, %78
  %83 = add <8 x i32> %82, %78
  %84 = shl <8 x i32> %82, %broadcast.splat476
  %85 = xor <8 x i32> %84, %83
  %86 = add <8 x i32> %broadcast.splat503, %85
  %87 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  store <8 x i32> %86, ptr %87, align 32, !alias.scope !6
  %index.next508 = add nuw nsw i64 %index505, 8
  %88 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
  %wide.load506.1 = load <8 x i32>, ptr %88, align 32, !invariant.load !1, !noalias !6
  %89 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
  %wide.load507.1 = load <8 x i32>, ptr %89, align 32, !invariant.load !1, !noalias !6
  %90 = add <8 x i32> %wide.load507.1, %wide.load506.1
  %91 = shl <8 x i32> %wide.load507.1, %broadcast.splat466
  %92 = xor <8 x i32> %91, %90
  %93 = add <8 x i32> %92, %90
  %94 = shl <8 x i32> %92, %broadcast.splat468
  %95 = lshr <8 x i32> %92, %broadcast.splat470
  %96 = or disjoint <8 x i32> %94, %95
  %97 = xor <8 x i32> %96, %93
  %98 = add <8 x i32> %97, %93
  %99 = shl <8 x i32> %97, %broadcast.splat472
  %100 = lshr <8 x i32> %97, %broadcast.splat474
  %101 = or disjoint <8 x i32> %99, %100
  %102 = xor <8 x i32> %101, %98
  %103 = add <8 x i32> %102, %98
  %104 = shl <8 x i32> %102, %broadcast.splat476
  %105 = xor <8 x i32> %104, %103
  %106 = add <8 x i32> %broadcast.splat503, %105
  %107 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
  store <8 x i32> %106, ptr %107, align 32, !alias.scope !6
  %index.next508.1 = add nuw nsw i64 %index505, 16
  %108 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508.1
  %wide.load506.2 = load <8 x i32>, ptr %108, align 32, !invariant.load !1, !noalias !6
  %109 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508.1
  %wide.load507.2 = load <8 x i32>, ptr %109, align 32, !invariant.load !1, !noalias !6
  %110 = add <8 x i32> %wide.load507.2, %wide.load506.2
  %111 = shl <8 x i32> %wide.load507.2, %broadcast.splat466
  %112 = xor <8 x i32> %111, %110
  %113 = add <8 x i32> %112, %110
  %114 = shl <8 x i32> %112, %broadcast.splat468
  %115 = lshr <8 x i32> %112, %broadcast.splat470
  %116 = or disjoint <8 x i32> %114, %115
  %117 = xor <8 x i32> %116, %113
  %118 = add <8 x i32> %117, %113
  %119 = shl <8 x i32> %117, %broadcast.splat472
  %120 = lshr <8 x i32> %117, %broadcast.splat474
  %121 = or disjoint <8 x i32> %119, %120
  %122 = xor <8 x i32> %121, %118
  %123 = add <8 x i32> %122, %118
  %124 = shl <8 x i32> %122, %broadcast.splat476
  %125 = xor <8 x i32> %124, %123
  %126 = add <8 x i32> %broadcast.splat503, %125
  %127 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508.1
  store <8 x i32> %126, ptr %127, align 32, !alias.scope !6
  %index.next508.2 = add nuw nsw i64 %index505, 24
  %128 = icmp eq i64 %index.next508.2, 768
  br i1 %128, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body504, !llvm.loop !14

vector.body481:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, %vector.body481
  %index482 = phi i64 [ %index.next485.1, %vector.body481 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us ]
  %129 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  %wide.load483 = load <8 x i32>, ptr %129, align 64, !invariant.load !1, !noalias !6
  %130 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  %wide.load484 = load <8 x i32>, ptr %130, align 64, !invariant.load !1, !noalias !6
  %131 = add <8 x i32> %wide.load484, %wide.load483
  %132 = shl <8 x i32> %wide.load484, %broadcast.splat466
  %133 = xor <8 x i32> %132, %131
  %134 = add <8 x i32> %133, %131
  %135 = shl <8 x i32> %133, %broadcast.splat468
  %136 = lshr <8 x i32> %133, %broadcast.splat470
  %137 = or disjoint <8 x i32> %135, %136
  %138 = xor <8 x i32> %137, %134
  %139 = add <8 x i32> %138, %134
  %140 = shl <8 x i32> %138, %broadcast.splat472
  %141 = lshr <8 x i32> %138, %broadcast.splat474
  %142 = or disjoint <8 x i32> %140, %141
  %143 = xor <8 x i32> %142, %139
  %144 = add <8 x i32> %143, %139
  %145 = shl <8 x i32> %143, %broadcast.splat476
  %146 = lshr <8 x i32> %143, %broadcast.splat478
  %147 = or disjoint <8 x i32> %145, %146
  %148 = xor <8 x i32> %147, %144
  %149 = add <8 x i32> %broadcast.splat480, %148
  %150 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  store <8 x i32> %149, ptr %150, align 64, !alias.scope !6
  %index.next485 = or disjoint i64 %index482, 8
  %151 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  %wide.load483.1 = load <8 x i32>, ptr %151, align 32, !invariant.load !1, !noalias !6
  %152 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  %wide.load484.1 = load <8 x i32>, ptr %152, align 32, !invariant.load !1, !noalias !6
  %153 = add <8 x i32> %wide.load484.1, %wide.load483.1
  %154 = shl <8 x i32> %wide.load484.1, %broadcast.splat466
  %155 = xor <8 x i32> %154, %153
  %156 = add <8 x i32> %155, %153
  %157 = shl <8 x i32> %155, %broadcast.splat468
  %158 = lshr <8 x i32> %155, %broadcast.splat470
  %159 = or disjoint <8 x i32> %157, %158
  %160 = xor <8 x i32> %159, %156
  %161 = add <8 x i32> %160, %156
  %162 = shl <8 x i32> %160, %broadcast.splat472
  %163 = lshr <8 x i32> %160, %broadcast.splat474
  %164 = or disjoint <8 x i32> %162, %163
  %165 = xor <8 x i32> %164, %161
  %166 = add <8 x i32> %165, %161
  %167 = shl <8 x i32> %165, %broadcast.splat476
  %168 = lshr <8 x i32> %165, %broadcast.splat478
  %169 = or disjoint <8 x i32> %167, %168
  %170 = xor <8 x i32> %169, %166
  %171 = add <8 x i32> %broadcast.splat480, %170
  %172 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  store <8 x i32> %171, ptr %172, align 32, !alias.scope !6
  %index.next485.1 = add nuw nsw i64 %index482, 16
  %173 = icmp eq i64 %index.next485.1, 768
  br i1 %173, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body481, !llvm.loop !15

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us: ; preds = %vector.body504, %vector.body481
  %invar.inc11.us.us14.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, 1
  %exitcond97 = icmp eq i64 %invar.inc11.us.us14.us.us.us.us.us, 2048
  br i1 %exitcond97, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, !llvm.loop !12

vector.ph512:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us = phi i64 [ %invar.inc11.us.us14.us.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us ]
  br label %vector.body527

vector.body527:                                   ; preds = %vector.body527, %vector.ph512
  %index528 = phi i64 [ 0, %vector.ph512 ], [ %index.next531.1, %vector.body527 ]
  %174 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  %wide.load529 = load <8 x i32>, ptr %174, align 64, !invariant.load !1, !noalias !6
  %175 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  %wide.load530 = load <8 x i32>, ptr %175, align 64, !invariant.load !1, !noalias !6
  %176 = add <8 x i32> %wide.load530, %wide.load529
  %177 = shl <8 x i32> %wide.load530, %broadcast.splat514
  %178 = xor <8 x i32> %177, %176
  %179 = add <8 x i32> %178, %176
  %180 = shl <8 x i32> %178, %broadcast.splat516
  %181 = lshr <8 x i32> %178, %broadcast.splat518
  %182 = or disjoint <8 x i32> %180, %181
  %183 = xor <8 x i32> %182, %179
  %184 = add <8 x i32> %183, %179
  %185 = shl <8 x i32> %183, %broadcast.splat520
  %186 = lshr <8 x i32> %183, %broadcast.splat522
  %187 = or disjoint <8 x i32> %185, %186
  %188 = xor <8 x i32> %187, %184
  %189 = add <8 x i32> %188, %184
  %190 = lshr <8 x i32> %188, %broadcast.splat524
  %191 = select i1 %shft.chk22, <8 x i32> %190, <8 x i32> zeroinitializer
  %192 = xor <8 x i32> %191, %189
  %193 = add <8 x i32> %broadcast.splat526, %192
  %194 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  store <8 x i32> %193, ptr %194, align 64, !alias.scope !6
  %index.next531 = or disjoint i64 %index528, 8
  %195 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  %wide.load529.1 = load <8 x i32>, ptr %195, align 32, !invariant.load !1, !noalias !6
  %196 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  %wide.load530.1 = load <8 x i32>, ptr %196, align 32, !invariant.load !1, !noalias !6
  %197 = add <8 x i32> %wide.load530.1, %wide.load529.1
  %198 = shl <8 x i32> %wide.load530.1, %broadcast.splat514
  %199 = xor <8 x i32> %198, %197
  %200 = add <8 x i32> %199, %197
  %201 = shl <8 x i32> %199, %broadcast.splat516
  %202 = lshr <8 x i32> %199, %broadcast.splat518
  %203 = or disjoint <8 x i32> %201, %202
  %204 = xor <8 x i32> %203, %200
  %205 = add <8 x i32> %204, %200
  %206 = shl <8 x i32> %204, %broadcast.splat520
  %207 = lshr <8 x i32> %204, %broadcast.splat522
  %208 = or disjoint <8 x i32> %206, %207
  %209 = xor <8 x i32> %208, %205
  %210 = add <8 x i32> %209, %205
  %211 = lshr <8 x i32> %209, %broadcast.splat524
  %212 = select i1 %shft.chk22, <8 x i32> %211, <8 x i32> zeroinitializer
  %213 = xor <8 x i32> %212, %210
  %214 = add <8 x i32> %broadcast.splat526, %213
  %215 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  store <8 x i32> %214, ptr %215, align 32, !alias.scope !6
  %index.next531.1 = add nuw nsw i64 %index528, 16
  %216 = icmp eq i64 %index.next531.1, 768
  br i1 %216, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split, label %vector.body527, !llvm.loop !16

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body527
  %invar.inc11.us.us14.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, 1
  %exitcond94 = icmp eq i64 %invar.inc11.us.us14.us.us.us.us, 2048
  br i1 %exitcond94, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph512, !llvm.loop !12

vector.ph535:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us = phi i64 [ %invar.inc11.us.us14.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us ]
  br label %vector.body550

vector.body550:                                   ; preds = %vector.body550, %vector.ph535
  %index551 = phi i64 [ 0, %vector.ph535 ], [ %index.next554.1, %vector.body550 ]
  %217 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  %wide.load552 = load <8 x i32>, ptr %217, align 64, !invariant.load !1, !noalias !6
  %218 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  %wide.load553 = load <8 x i32>, ptr %218, align 64, !invariant.load !1, !noalias !6
  %219 = add <8 x i32> %wide.load553, %wide.load552
  %220 = shl <8 x i32> %wide.load553, %broadcast.splat537
  %221 = xor <8 x i32> %220, %219
  %222 = add <8 x i32> %221, %219
  %223 = shl <8 x i32> %221, %broadcast.splat539
  %224 = lshr <8 x i32> %221, %broadcast.splat541
  %225 = or disjoint <8 x i32> %223, %224
  %226 = xor <8 x i32> %225, %222
  %227 = add <8 x i32> %226, %222
  %228 = shl <8 x i32> %226, %broadcast.splat543
  %229 = xor <8 x i32> %228, %227
  %230 = add <8 x i32> %229, %227
  %231 = shl <8 x i32> %229, %broadcast.splat545
  %232 = select i1 %shft.chk20, <8 x i32> %231, <8 x i32> zeroinitializer
  %233 = lshr <8 x i32> %229, %broadcast.splat547
  %234 = select i1 %shft.chk22, <8 x i32> %233, <8 x i32> zeroinitializer
  %235 = or <8 x i32> %232, %234
  %236 = xor <8 x i32> %235, %230
  %237 = add <8 x i32> %broadcast.splat549, %236
  %238 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  store <8 x i32> %237, ptr %238, align 64, !alias.scope !6
  %index.next554 = or disjoint i64 %index551, 8
  %239 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  %wide.load552.1 = load <8 x i32>, ptr %239, align 32, !invariant.load !1, !noalias !6
  %240 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  %wide.load553.1 = load <8 x i32>, ptr %240, align 32, !invariant.load !1, !noalias !6
  %241 = add <8 x i32> %wide.load553.1, %wide.load552.1
  %242 = shl <8 x i32> %wide.load553.1, %broadcast.splat537
  %243 = xor <8 x i32> %242, %241
  %244 = add <8 x i32> %243, %241
  %245 = shl <8 x i32> %243, %broadcast.splat539
  %246 = lshr <8 x i32> %243, %broadcast.splat541
  %247 = or disjoint <8 x i32> %245, %246
  %248 = xor <8 x i32> %247, %244
  %249 = add <8 x i32> %248, %244
  %250 = shl <8 x i32> %248, %broadcast.splat543
  %251 = xor <8 x i32> %250, %249
  %252 = add <8 x i32> %251, %249
  %253 = shl <8 x i32> %251, %broadcast.splat545
  %254 = select i1 %shft.chk20, <8 x i32> %253, <8 x i32> zeroinitializer
  %255 = lshr <8 x i32> %251, %broadcast.splat547
  %256 = select i1 %shft.chk22, <8 x i32> %255, <8 x i32> zeroinitializer
  %257 = or <8 x i32> %254, %256
  %258 = xor <8 x i32> %257, %252
  %259 = add <8 x i32> %broadcast.splat549, %258
  %260 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  store <8 x i32> %259, ptr %260, align 32, !alias.scope !6
  %index.next554.1 = add nuw nsw i64 %index551, 16
  %261 = icmp eq i64 %index.next554.1, 768
  br i1 %261, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, label %vector.body550, !llvm.loop !17

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body550
  %invar.inc11.us.us14.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, 1
  %exitcond92 = icmp eq i64 %invar.inc11.us.us14.us.us.us, 2048
  br i1 %exitcond92, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph535, !llvm.loop !12

vector.ph558:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us = phi i64 [ %invar.inc11.us.us14.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us ]
  br label %vector.body573

vector.body573:                                   ; preds = %vector.body573, %vector.ph558
  %index574 = phi i64 [ 0, %vector.ph558 ], [ %index.next577.1, %vector.body573 ]
  %262 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  %wide.load575 = load <8 x i32>, ptr %262, align 64, !invariant.load !1, !noalias !6
  %263 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  %wide.load576 = load <8 x i32>, ptr %263, align 64, !invariant.load !1, !noalias !6
  %264 = add <8 x i32> %wide.load576, %wide.load575
  %265 = shl <8 x i32> %wide.load576, %broadcast.splat560
  %266 = xor <8 x i32> %265, %264
  %267 = add <8 x i32> %266, %264
  %268 = shl <8 x i32> %266, %broadcast.splat562
  %269 = lshr <8 x i32> %266, %broadcast.splat564
  %270 = or disjoint <8 x i32> %268, %269
  %271 = xor <8 x i32> %270, %267
  %272 = add <8 x i32> %271, %267
  %273 = lshr <8 x i32> %271, %broadcast.splat566
  %274 = select i1 %shft.chk19, <8 x i32> %273, <8 x i32> zeroinitializer
  %275 = xor <8 x i32> %274, %272
  %276 = add <8 x i32> %275, %272
  %277 = shl <8 x i32> %275, %broadcast.splat568
  %278 = select i1 %shft.chk20, <8 x i32> %277, <8 x i32> zeroinitializer
  %279 = lshr <8 x i32> %275, %broadcast.splat570
  %280 = select i1 %shft.chk22, <8 x i32> %279, <8 x i32> zeroinitializer
  %281 = or <8 x i32> %278, %280
  %282 = xor <8 x i32> %281, %276
  %283 = add <8 x i32> %broadcast.splat572, %282
  %284 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  store <8 x i32> %283, ptr %284, align 64, !alias.scope !6
  %index.next577 = or disjoint i64 %index574, 8
  %285 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  %wide.load575.1 = load <8 x i32>, ptr %285, align 32, !invariant.load !1, !noalias !6
  %286 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  %wide.load576.1 = load <8 x i32>, ptr %286, align 32, !invariant.load !1, !noalias !6
  %287 = add <8 x i32> %wide.load576.1, %wide.load575.1
  %288 = shl <8 x i32> %wide.load576.1, %broadcast.splat560
  %289 = xor <8 x i32> %288, %287
  %290 = add <8 x i32> %289, %287
  %291 = shl <8 x i32> %289, %broadcast.splat562
  %292 = lshr <8 x i32> %289, %broadcast.splat564
  %293 = or disjoint <8 x i32> %291, %292
  %294 = xor <8 x i32> %293, %290
  %295 = add <8 x i32> %294, %290
  %296 = lshr <8 x i32> %294, %broadcast.splat566
  %297 = select i1 %shft.chk19, <8 x i32> %296, <8 x i32> zeroinitializer
  %298 = xor <8 x i32> %297, %295
  %299 = add <8 x i32> %298, %295
  %300 = shl <8 x i32> %298, %broadcast.splat568
  %301 = select i1 %shft.chk20, <8 x i32> %300, <8 x i32> zeroinitializer
  %302 = lshr <8 x i32> %298, %broadcast.splat570
  %303 = select i1 %shft.chk22, <8 x i32> %302, <8 x i32> zeroinitializer
  %304 = or <8 x i32> %301, %303
  %305 = xor <8 x i32> %304, %299
  %306 = add <8 x i32> %broadcast.splat572, %305
  %307 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  store <8 x i32> %306, ptr %307, align 32, !alias.scope !6
  %index.next577.1 = add nuw nsw i64 %index574, 16
  %308 = icmp eq i64 %index.next577.1, 768
  br i1 %308, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split, label %vector.body573, !llvm.loop !18

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split: ; preds = %vector.body573
  %invar.inc11.us.us14.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, 1
  %exitcond90 = icmp eq i64 %invar.inc11.us.us14.us.us, 2048
  br i1 %exitcond90, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph558, !llvm.loop !12

vector.ph581:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us = phi i64 [ %invar.inc11.us.us14.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us ]
  br label %vector.body596

vector.body596:                                   ; preds = %vector.body596, %vector.ph581
  %index597 = phi i64 [ 0, %vector.ph581 ], [ %index.next600.1, %vector.body596 ]
  %309 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  %wide.load598 = load <8 x i32>, ptr %309, align 64, !invariant.load !1, !noalias !6
  %310 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  %wide.load599 = load <8 x i32>, ptr %310, align 64, !invariant.load !1, !noalias !6
  %311 = add <8 x i32> %wide.load599, %wide.load598
  %312 = shl <8 x i32> %wide.load599, %broadcast.splat583
  %313 = xor <8 x i32> %312, %311
  %314 = add <8 x i32> %313, %311
  %315 = shl <8 x i32> %313, %broadcast.splat585
  %316 = xor <8 x i32> %315, %314
  %317 = add <8 x i32> %316, %314
  %318 = shl <8 x i32> %316, %broadcast.splat587
  %319 = select i1 %shft.chk17, <8 x i32> %318, <8 x i32> zeroinitializer
  %320 = lshr <8 x i32> %316, %broadcast.splat589
  %321 = select i1 %shft.chk19, <8 x i32> %320, <8 x i32> zeroinitializer
  %322 = or <8 x i32> %319, %321
  %323 = xor <8 x i32> %322, %317
  %324 = add <8 x i32> %323, %317
  %325 = shl <8 x i32> %323, %broadcast.splat591
  %326 = select i1 %shft.chk20, <8 x i32> %325, <8 x i32> zeroinitializer
  %327 = lshr <8 x i32> %323, %broadcast.splat593
  %328 = select i1 %shft.chk22, <8 x i32> %327, <8 x i32> zeroinitializer
  %329 = or <8 x i32> %326, %328
  %330 = xor <8 x i32> %329, %324
  %331 = add <8 x i32> %broadcast.splat595, %330
  %332 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  store <8 x i32> %331, ptr %332, align 64, !alias.scope !6
  %index.next600 = or disjoint i64 %index597, 8
  %333 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  %wide.load598.1 = load <8 x i32>, ptr %333, align 32, !invariant.load !1, !noalias !6
  %334 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  %wide.load599.1 = load <8 x i32>, ptr %334, align 32, !invariant.load !1, !noalias !6
  %335 = add <8 x i32> %wide.load599.1, %wide.load598.1
  %336 = shl <8 x i32> %wide.load599.1, %broadcast.splat583
  %337 = xor <8 x i32> %336, %335
  %338 = add <8 x i32> %337, %335
  %339 = shl <8 x i32> %337, %broadcast.splat585
  %340 = xor <8 x i32> %339, %338
  %341 = add <8 x i32> %340, %338
  %342 = shl <8 x i32> %340, %broadcast.splat587
  %343 = select i1 %shft.chk17, <8 x i32> %342, <8 x i32> zeroinitializer
  %344 = lshr <8 x i32> %340, %broadcast.splat589
  %345 = select i1 %shft.chk19, <8 x i32> %344, <8 x i32> zeroinitializer
  %346 = or <8 x i32> %343, %345
  %347 = xor <8 x i32> %346, %341
  %348 = add <8 x i32> %347, %341
  %349 = shl <8 x i32> %347, %broadcast.splat591
  %350 = select i1 %shft.chk20, <8 x i32> %349, <8 x i32> zeroinitializer
  %351 = lshr <8 x i32> %347, %broadcast.splat593
  %352 = select i1 %shft.chk22, <8 x i32> %351, <8 x i32> zeroinitializer
  %353 = or <8 x i32> %350, %352
  %354 = xor <8 x i32> %353, %348
  %355 = add <8 x i32> %broadcast.splat595, %354
  %356 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  store <8 x i32> %355, ptr %356, align 32, !alias.scope !6
  %index.next600.1 = add nuw nsw i64 %index597, 16
  %357 = icmp eq i64 %index.next600.1, 768
  br i1 %357, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, label %vector.body596, !llvm.loop !19

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split: ; preds = %vector.body596
  %invar.inc11.us.us14.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, 1
  %exitcond88 = icmp eq i64 %invar.inc11.us.us14.us, 2048
  br i1 %exitcond88, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph581, !llvm.loop !12

broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %invar.inc.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, 1
  %exitcond117.not = icmp eq i64 %invar.inc.us, %up_dim_0
  br i1 %exitcond117.not, label %return, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us, !llvm.loop !20

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.us
  br i1 %shft.chk14, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18 = phi i64 [ %invar.inc11.us.us.us19, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us ]
  br i1 %shft.chk16, label %vector.body433, label %vector.body456

vector.body456:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17, %vector.body456
  %index457 = phi i64 [ %index.next460.1, %vector.body456 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17 ]
  %358 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  %wide.load458 = load <8 x i32>, ptr %358, align 64, !invariant.load !1, !noalias !6
  %359 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  %wide.load459 = load <8 x i32>, ptr %359, align 64, !invariant.load !1, !noalias !6
  %360 = add <8 x i32> %wide.load459, %wide.load458
  %361 = shl <8 x i32> %wide.load459, %broadcast.splat418
  %362 = lshr <8 x i32> %wide.load459, %broadcast.splat420
  %363 = or disjoint <8 x i32> %362, %361
  %364 = xor <8 x i32> %363, %360
  %365 = add <8 x i32> %364, %360
  %366 = shl <8 x i32> %365, splat (i32 1)
  %367 = shl <8 x i32> %365, %broadcast.splat447
  %368 = select i1 %shft.chk17, <8 x i32> %367, <8 x i32> zeroinitializer
  %369 = lshr <8 x i32> %365, %broadcast.splat449
  %370 = select i1 %shft.chk19, <8 x i32> %369, <8 x i32> zeroinitializer
  %371 = or <8 x i32> %368, %370
  %372 = xor <8 x i32> %371, %366
  %373 = add <8 x i32> %372, %366
  %374 = shl <8 x i32> %372, %broadcast.splat451
  %375 = select i1 %shft.chk20, <8 x i32> %374, <8 x i32> zeroinitializer
  %376 = lshr <8 x i32> %372, %broadcast.splat453
  %377 = select i1 %shft.chk22, <8 x i32> %376, <8 x i32> zeroinitializer
  %378 = or <8 x i32> %375, %377
  %379 = xor <8 x i32> %378, %373
  %380 = add <8 x i32> %broadcast.splat455, %379
  %381 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  store <8 x i32> %380, ptr %381, align 64, !alias.scope !6
  %index.next460 = or disjoint i64 %index457, 8
  %382 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  %wide.load458.1 = load <8 x i32>, ptr %382, align 32, !invariant.load !1, !noalias !6
  %383 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  %wide.load459.1 = load <8 x i32>, ptr %383, align 32, !invariant.load !1, !noalias !6
  %384 = add <8 x i32> %wide.load459.1, %wide.load458.1
  %385 = shl <8 x i32> %wide.load459.1, %broadcast.splat418
  %386 = lshr <8 x i32> %wide.load459.1, %broadcast.splat420
  %387 = or disjoint <8 x i32> %386, %385
  %388 = xor <8 x i32> %387, %384
  %389 = add <8 x i32> %388, %384
  %390 = shl <8 x i32> %389, splat (i32 1)
  %391 = shl <8 x i32> %389, %broadcast.splat447
  %392 = select i1 %shft.chk17, <8 x i32> %391, <8 x i32> zeroinitializer
  %393 = lshr <8 x i32> %389, %broadcast.splat449
  %394 = select i1 %shft.chk19, <8 x i32> %393, <8 x i32> zeroinitializer
  %395 = or <8 x i32> %392, %394
  %396 = xor <8 x i32> %395, %390
  %397 = add <8 x i32> %396, %390
  %398 = shl <8 x i32> %396, %broadcast.splat451
  %399 = select i1 %shft.chk20, <8 x i32> %398, <8 x i32> zeroinitializer
  %400 = lshr <8 x i32> %396, %broadcast.splat453
  %401 = select i1 %shft.chk22, <8 x i32> %400, <8 x i32> zeroinitializer
  %402 = or <8 x i32> %399, %401
  %403 = xor <8 x i32> %402, %397
  %404 = add <8 x i32> %broadcast.splat455, %403
  %405 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  store <8 x i32> %404, ptr %405, align 32, !alias.scope !6
  %index.next460.1 = add nuw nsw i64 %index457, 16
  %406 = icmp eq i64 %index.next460.1, 768
  br i1 %406, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us, label %vector.body456, !llvm.loop !21

vector.body433:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17, %vector.body433
  %index434 = phi i64 [ %index.next437.1, %vector.body433 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17 ]
  %407 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  %wide.load435 = load <8 x i32>, ptr %407, align 64, !invariant.load !1, !noalias !6
  %408 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  %wide.load436 = load <8 x i32>, ptr %408, align 64, !invariant.load !1, !noalias !6
  %409 = add <8 x i32> %wide.load436, %wide.load435
  %410 = shl <8 x i32> %wide.load436, %broadcast.splat418
  %411 = lshr <8 x i32> %wide.load436, %broadcast.splat420
  %412 = or disjoint <8 x i32> %411, %410
  %413 = xor <8 x i32> %412, %409
  %414 = add <8 x i32> %413, %409
  %415 = lshr <8 x i32> %413, %broadcast.splat422
  %416 = xor <8 x i32> %415, %414
  %417 = add <8 x i32> %416, %414
  %418 = shl <8 x i32> %416, %broadcast.splat424
  %419 = select i1 %shft.chk17, <8 x i32> %418, <8 x i32> zeroinitializer
  %420 = lshr <8 x i32> %416, %broadcast.splat426
  %421 = select i1 %shft.chk19, <8 x i32> %420, <8 x i32> zeroinitializer
  %422 = or <8 x i32> %419, %421
  %423 = xor <8 x i32> %422, %417
  %424 = add <8 x i32> %423, %417
  %425 = shl <8 x i32> %423, %broadcast.splat428
  %426 = select i1 %shft.chk20, <8 x i32> %425, <8 x i32> zeroinitializer
  %427 = lshr <8 x i32> %423, %broadcast.splat430
  %428 = select i1 %shft.chk22, <8 x i32> %427, <8 x i32> zeroinitializer
  %429 = or <8 x i32> %426, %428
  %430 = xor <8 x i32> %429, %424
  %431 = add <8 x i32> %broadcast.splat432, %430
  %432 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  store <8 x i32> %431, ptr %432, align 64, !alias.scope !6
  %index.next437 = or disjoint i64 %index434, 8
  %433 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  %wide.load435.1 = load <8 x i32>, ptr %433, align 32, !invariant.load !1, !noalias !6
  %434 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  %wide.load436.1 = load <8 x i32>, ptr %434, align 32, !invariant.load !1, !noalias !6
  %435 = add <8 x i32> %wide.load436.1, %wide.load435.1
  %436 = shl <8 x i32> %wide.load436.1, %broadcast.splat418
  %437 = lshr <8 x i32> %wide.load436.1, %broadcast.splat420
  %438 = or disjoint <8 x i32> %437, %436
  %439 = xor <8 x i32> %438, %435
  %440 = add <8 x i32> %439, %435
  %441 = lshr <8 x i32> %439, %broadcast.splat422
  %442 = xor <8 x i32> %441, %440
  %443 = add <8 x i32> %442, %440
  %444 = shl <8 x i32> %442, %broadcast.splat424
  %445 = select i1 %shft.chk17, <8 x i32> %444, <8 x i32> zeroinitializer
  %446 = lshr <8 x i32> %442, %broadcast.splat426
  %447 = select i1 %shft.chk19, <8 x i32> %446, <8 x i32> zeroinitializer
  %448 = or <8 x i32> %445, %447
  %449 = xor <8 x i32> %448, %443
  %450 = add <8 x i32> %449, %443
  %451 = shl <8 x i32> %449, %broadcast.splat428
  %452 = select i1 %shft.chk20, <8 x i32> %451, <8 x i32> zeroinitializer
  %453 = lshr <8 x i32> %449, %broadcast.splat430
  %454 = select i1 %shft.chk22, <8 x i32> %453, <8 x i32> zeroinitializer
  %455 = or <8 x i32> %452, %454
  %456 = xor <8 x i32> %455, %450
  %457 = add <8 x i32> %broadcast.splat432, %456
  %458 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  store <8 x i32> %457, ptr %458, align 32, !alias.scope !6
  %index.next437.1 = add nuw nsw i64 %index434, 16
  %459 = icmp eq i64 %index.next437.1, 768
  br i1 %459, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us, label %vector.body433, !llvm.loop !22

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us: ; preds = %vector.body456, %vector.body433
  %invar.inc11.us.us.us19 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, 1
  %exitcond100 = icmp eq i64 %invar.inc11.us.us.us19, 2048
  br i1 %exitcond100, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk16, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23 = phi i64 [ %invar.inc11.us.us.us.us24, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us ]
  br i1 %shft.chk17, label %vector.body385, label %vector.body408

vector.body408:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, %vector.body408
  %index409 = phi i64 [ %index.next412.1, %vector.body408 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22 ]
  %460 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  %wide.load410 = load <8 x i32>, ptr %460, align 64, !invariant.load !1, !noalias !6
  %461 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  %wide.load411 = load <8 x i32>, ptr %461, align 64, !invariant.load !1, !noalias !6
  %462 = add <8 x i32> %wide.load411, %wide.load410
  %463 = shl <8 x i32> %wide.load411, %broadcast.splat370
  %464 = lshr <8 x i32> %wide.load411, %broadcast.splat372
  %465 = or disjoint <8 x i32> %464, %463
  %466 = xor <8 x i32> %465, %462
  %467 = add <8 x i32> %466, %462
  %468 = shl <8 x i32> %466, %broadcast.splat374
  %469 = xor <8 x i32> %468, %467
  %470 = add <8 x i32> %469, %467
  %471 = lshr <8 x i32> %469, %broadcast.splat401
  %472 = select i1 %shft.chk19, <8 x i32> %471, <8 x i32> zeroinitializer
  %473 = xor <8 x i32> %472, %470
  %474 = add <8 x i32> %473, %470
  %475 = shl <8 x i32> %473, %broadcast.splat403
  %476 = select i1 %shft.chk20, <8 x i32> %475, <8 x i32> zeroinitializer
  %477 = lshr <8 x i32> %473, %broadcast.splat405
  %478 = select i1 %shft.chk22, <8 x i32> %477, <8 x i32> zeroinitializer
  %479 = or <8 x i32> %476, %478
  %480 = xor <8 x i32> %479, %474
  %481 = add <8 x i32> %broadcast.splat407, %480
  %482 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  store <8 x i32> %481, ptr %482, align 64, !alias.scope !6
  %index.next412 = or disjoint i64 %index409, 8
  %483 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  %wide.load410.1 = load <8 x i32>, ptr %483, align 32, !invariant.load !1, !noalias !6
  %484 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  %wide.load411.1 = load <8 x i32>, ptr %484, align 32, !invariant.load !1, !noalias !6
  %485 = add <8 x i32> %wide.load411.1, %wide.load410.1
  %486 = shl <8 x i32> %wide.load411.1, %broadcast.splat370
  %487 = lshr <8 x i32> %wide.load411.1, %broadcast.splat372
  %488 = or disjoint <8 x i32> %487, %486
  %489 = xor <8 x i32> %488, %485
  %490 = add <8 x i32> %489, %485
  %491 = shl <8 x i32> %489, %broadcast.splat374
  %492 = xor <8 x i32> %491, %490
  %493 = add <8 x i32> %492, %490
  %494 = lshr <8 x i32> %492, %broadcast.splat401
  %495 = select i1 %shft.chk19, <8 x i32> %494, <8 x i32> zeroinitializer
  %496 = xor <8 x i32> %495, %493
  %497 = add <8 x i32> %496, %493
  %498 = shl <8 x i32> %496, %broadcast.splat403
  %499 = select i1 %shft.chk20, <8 x i32> %498, <8 x i32> zeroinitializer
  %500 = lshr <8 x i32> %496, %broadcast.splat405
  %501 = select i1 %shft.chk22, <8 x i32> %500, <8 x i32> zeroinitializer
  %502 = or <8 x i32> %499, %501
  %503 = xor <8 x i32> %502, %497
  %504 = add <8 x i32> %broadcast.splat407, %503
  %505 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  store <8 x i32> %504, ptr %505, align 32, !alias.scope !6
  %index.next412.1 = add nuw nsw i64 %index409, 16
  %506 = icmp eq i64 %index.next412.1, 768
  br i1 %506, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body408, !llvm.loop !23

vector.body385:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, %vector.body385
  %index386 = phi i64 [ %index.next389.1, %vector.body385 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22 ]
  %507 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  %wide.load387 = load <8 x i32>, ptr %507, align 64, !invariant.load !1, !noalias !6
  %508 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  %wide.load388 = load <8 x i32>, ptr %508, align 64, !invariant.load !1, !noalias !6
  %509 = add <8 x i32> %wide.load388, %wide.load387
  %510 = shl <8 x i32> %wide.load388, %broadcast.splat370
  %511 = lshr <8 x i32> %wide.load388, %broadcast.splat372
  %512 = or disjoint <8 x i32> %511, %510
  %513 = xor <8 x i32> %512, %509
  %514 = add <8 x i32> %513, %509
  %515 = shl <8 x i32> %513, %broadcast.splat374
  %516 = xor <8 x i32> %515, %514
  %517 = add <8 x i32> %516, %514
  %518 = shl <8 x i32> %516, %broadcast.splat376
  %519 = lshr <8 x i32> %516, %broadcast.splat378
  %520 = select i1 %shft.chk19, <8 x i32> %519, <8 x i32> zeroinitializer
  %521 = or <8 x i32> %518, %520
  %522 = xor <8 x i32> %521, %517
  %523 = add <8 x i32> %522, %517
  %524 = shl <8 x i32> %522, %broadcast.splat380
  %525 = select i1 %shft.chk20, <8 x i32> %524, <8 x i32> zeroinitializer
  %526 = lshr <8 x i32> %522, %broadcast.splat382
  %527 = select i1 %shft.chk22, <8 x i32> %526, <8 x i32> zeroinitializer
  %528 = or <8 x i32> %525, %527
  %529 = xor <8 x i32> %528, %523
  %530 = add <8 x i32> %broadcast.splat384, %529
  %531 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  store <8 x i32> %530, ptr %531, align 64, !alias.scope !6
  %index.next389 = or disjoint i64 %index386, 8
  %532 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  %wide.load387.1 = load <8 x i32>, ptr %532, align 32, !invariant.load !1, !noalias !6
  %533 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  %wide.load388.1 = load <8 x i32>, ptr %533, align 32, !invariant.load !1, !noalias !6
  %534 = add <8 x i32> %wide.load388.1, %wide.load387.1
  %535 = shl <8 x i32> %wide.load388.1, %broadcast.splat370
  %536 = lshr <8 x i32> %wide.load388.1, %broadcast.splat372
  %537 = or disjoint <8 x i32> %536, %535
  %538 = xor <8 x i32> %537, %534
  %539 = add <8 x i32> %538, %534
  %540 = shl <8 x i32> %538, %broadcast.splat374
  %541 = xor <8 x i32> %540, %539
  %542 = add <8 x i32> %541, %539
  %543 = shl <8 x i32> %541, %broadcast.splat376
  %544 = lshr <8 x i32> %541, %broadcast.splat378
  %545 = select i1 %shft.chk19, <8 x i32> %544, <8 x i32> zeroinitializer
  %546 = or <8 x i32> %543, %545
  %547 = xor <8 x i32> %546, %542
  %548 = add <8 x i32> %547, %542
  %549 = shl <8 x i32> %547, %broadcast.splat380
  %550 = select i1 %shft.chk20, <8 x i32> %549, <8 x i32> zeroinitializer
  %551 = lshr <8 x i32> %547, %broadcast.splat382
  %552 = select i1 %shft.chk22, <8 x i32> %551, <8 x i32> zeroinitializer
  %553 = or <8 x i32> %550, %552
  %554 = xor <8 x i32> %553, %548
  %555 = add <8 x i32> %broadcast.splat384, %554
  %556 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  store <8 x i32> %555, ptr %556, align 32, !alias.scope !6
  %index.next389.1 = add nuw nsw i64 %index386, 16
  %557 = icmp eq i64 %index.next389.1, 768
  br i1 %557, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body385, !llvm.loop !24

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body408, %vector.body385
  %invar.inc11.us.us.us.us24 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, 1
  %exitcond103 = icmp eq i64 %invar.inc11.us.us.us.us24, 2048
  br i1 %exitcond103, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us
  br i1 %shft.chk17, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28 = phi i64 [ %invar.inc11.us.us.us.us.us29, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk19, label %vector.body337, label %vector.body360

vector.body360:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, %vector.body360
  %index361 = phi i64 [ %index.next364.1, %vector.body360 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27 ]
  %558 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  %wide.load362 = load <8 x i32>, ptr %558, align 64, !invariant.load !1, !noalias !6
  %559 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  %wide.load363 = load <8 x i32>, ptr %559, align 64, !invariant.load !1, !noalias !6
  %560 = add <8 x i32> %wide.load363, %wide.load362
  %561 = shl <8 x i32> %wide.load363, %broadcast.splat322
  %562 = lshr <8 x i32> %wide.load363, %broadcast.splat324
  %563 = or disjoint <8 x i32> %562, %561
  %564 = xor <8 x i32> %563, %560
  %565 = add <8 x i32> %564, %560
  %566 = shl <8 x i32> %564, %broadcast.splat326
  %567 = lshr <8 x i32> %564, %broadcast.splat328
  %568 = or disjoint <8 x i32> %566, %567
  %569 = xor <8 x i32> %568, %565
  %570 = add <8 x i32> %569, %565
  %571 = shl <8 x i32> %570, splat (i32 1)
  %572 = shl <8 x i32> %570, %broadcast.splat355
  %573 = select i1 %shft.chk20, <8 x i32> %572, <8 x i32> zeroinitializer
  %574 = lshr <8 x i32> %570, %broadcast.splat357
  %575 = select i1 %shft.chk22, <8 x i32> %574, <8 x i32> zeroinitializer
  %576 = or <8 x i32> %573, %575
  %577 = xor <8 x i32> %576, %571
  %578 = add <8 x i32> %broadcast.splat359, %577
  %579 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  store <8 x i32> %578, ptr %579, align 64, !alias.scope !6
  %index.next364 = or disjoint i64 %index361, 8
  %580 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  %wide.load362.1 = load <8 x i32>, ptr %580, align 32, !invariant.load !1, !noalias !6
  %581 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  %wide.load363.1 = load <8 x i32>, ptr %581, align 32, !invariant.load !1, !noalias !6
  %582 = add <8 x i32> %wide.load363.1, %wide.load362.1
  %583 = shl <8 x i32> %wide.load363.1, %broadcast.splat322
  %584 = lshr <8 x i32> %wide.load363.1, %broadcast.splat324
  %585 = or disjoint <8 x i32> %584, %583
  %586 = xor <8 x i32> %585, %582
  %587 = add <8 x i32> %586, %582
  %588 = shl <8 x i32> %586, %broadcast.splat326
  %589 = lshr <8 x i32> %586, %broadcast.splat328
  %590 = or disjoint <8 x i32> %588, %589
  %591 = xor <8 x i32> %590, %587
  %592 = add <8 x i32> %591, %587
  %593 = shl <8 x i32> %592, splat (i32 1)
  %594 = shl <8 x i32> %592, %broadcast.splat355
  %595 = select i1 %shft.chk20, <8 x i32> %594, <8 x i32> zeroinitializer
  %596 = lshr <8 x i32> %592, %broadcast.splat357
  %597 = select i1 %shft.chk22, <8 x i32> %596, <8 x i32> zeroinitializer
  %598 = or <8 x i32> %595, %597
  %599 = xor <8 x i32> %598, %593
  %600 = add <8 x i32> %broadcast.splat359, %599
  %601 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  store <8 x i32> %600, ptr %601, align 32, !alias.scope !6
  %index.next364.1 = add nuw nsw i64 %index361, 16
  %602 = icmp eq i64 %index.next364.1, 768
  br i1 %602, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body360, !llvm.loop !25

vector.body337:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, %vector.body337
  %index338 = phi i64 [ %index.next341.1, %vector.body337 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27 ]
  %603 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  %wide.load339 = load <8 x i32>, ptr %603, align 64, !invariant.load !1, !noalias !6
  %604 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  %wide.load340 = load <8 x i32>, ptr %604, align 64, !invariant.load !1, !noalias !6
  %605 = add <8 x i32> %wide.load340, %wide.load339
  %606 = shl <8 x i32> %wide.load340, %broadcast.splat322
  %607 = lshr <8 x i32> %wide.load340, %broadcast.splat324
  %608 = or disjoint <8 x i32> %607, %606
  %609 = xor <8 x i32> %608, %605
  %610 = add <8 x i32> %609, %605
  %611 = shl <8 x i32> %609, %broadcast.splat326
  %612 = lshr <8 x i32> %609, %broadcast.splat328
  %613 = or disjoint <8 x i32> %611, %612
  %614 = xor <8 x i32> %613, %610
  %615 = add <8 x i32> %614, %610
  %616 = lshr <8 x i32> %614, %broadcast.splat330
  %617 = xor <8 x i32> %616, %615
  %618 = add <8 x i32> %617, %615
  %619 = shl <8 x i32> %617, %broadcast.splat332
  %620 = select i1 %shft.chk20, <8 x i32> %619, <8 x i32> zeroinitializer
  %621 = lshr <8 x i32> %617, %broadcast.splat334
  %622 = select i1 %shft.chk22, <8 x i32> %621, <8 x i32> zeroinitializer
  %623 = or <8 x i32> %620, %622
  %624 = xor <8 x i32> %623, %618
  %625 = add <8 x i32> %broadcast.splat336, %624
  %626 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  store <8 x i32> %625, ptr %626, align 64, !alias.scope !6
  %index.next341 = or disjoint i64 %index338, 8
  %627 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  %wide.load339.1 = load <8 x i32>, ptr %627, align 32, !invariant.load !1, !noalias !6
  %628 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  %wide.load340.1 = load <8 x i32>, ptr %628, align 32, !invariant.load !1, !noalias !6
  %629 = add <8 x i32> %wide.load340.1, %wide.load339.1
  %630 = shl <8 x i32> %wide.load340.1, %broadcast.splat322
  %631 = lshr <8 x i32> %wide.load340.1, %broadcast.splat324
  %632 = or disjoint <8 x i32> %631, %630
  %633 = xor <8 x i32> %632, %629
  %634 = add <8 x i32> %633, %629
  %635 = shl <8 x i32> %633, %broadcast.splat326
  %636 = lshr <8 x i32> %633, %broadcast.splat328
  %637 = or disjoint <8 x i32> %635, %636
  %638 = xor <8 x i32> %637, %634
  %639 = add <8 x i32> %638, %634
  %640 = lshr <8 x i32> %638, %broadcast.splat330
  %641 = xor <8 x i32> %640, %639
  %642 = add <8 x i32> %641, %639
  %643 = shl <8 x i32> %641, %broadcast.splat332
  %644 = select i1 %shft.chk20, <8 x i32> %643, <8 x i32> zeroinitializer
  %645 = lshr <8 x i32> %641, %broadcast.splat334
  %646 = select i1 %shft.chk22, <8 x i32> %645, <8 x i32> zeroinitializer
  %647 = or <8 x i32> %644, %646
  %648 = xor <8 x i32> %647, %642
  %649 = add <8 x i32> %broadcast.splat336, %648
  %650 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  store <8 x i32> %649, ptr %650, align 32, !alias.scope !6
  %index.next341.1 = add nuw nsw i64 %index338, 16
  %651 = icmp eq i64 %index.next341.1, 768
  br i1 %651, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body337, !llvm.loop !26

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body360, %vector.body337
  %invar.inc11.us.us.us.us.us29 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, 1
  %exitcond106 = icmp eq i64 %invar.inc11.us.us.us.us.us29, 2048
  br i1 %exitcond106, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk19, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33 = phi i64 [ %invar.inc11.us.us.us.us.us.us34, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk20, label %vector.body289, label %vector.body312

vector.body312:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, %vector.body312
  %index313 = phi i64 [ %index.next316.1, %vector.body312 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32 ]
  %652 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  %wide.load314 = load <8 x i32>, ptr %652, align 64, !invariant.load !1, !noalias !6
  %653 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  %wide.load315 = load <8 x i32>, ptr %653, align 64, !invariant.load !1, !noalias !6
  %654 = add <8 x i32> %wide.load315, %wide.load314
  %655 = shl <8 x i32> %wide.load315, %broadcast.splat274
  %656 = lshr <8 x i32> %wide.load315, %broadcast.splat276
  %657 = or disjoint <8 x i32> %656, %655
  %658 = xor <8 x i32> %657, %654
  %659 = add <8 x i32> %658, %654
  %660 = shl <8 x i32> %658, %broadcast.splat278
  %661 = lshr <8 x i32> %658, %broadcast.splat280
  %662 = or disjoint <8 x i32> %660, %661
  %663 = xor <8 x i32> %662, %659
  %664 = add <8 x i32> %663, %659
  %665 = shl <8 x i32> %663, %broadcast.splat282
  %666 = xor <8 x i32> %665, %664
  %667 = add <8 x i32> %666, %664
  %668 = lshr <8 x i32> %666, %broadcast.splat309
  %669 = select i1 %shft.chk22, <8 x i32> %668, <8 x i32> zeroinitializer
  %670 = xor <8 x i32> %669, %667
  %671 = add <8 x i32> %broadcast.splat311, %670
  %672 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  store <8 x i32> %671, ptr %672, align 64, !alias.scope !6
  %index.next316 = or disjoint i64 %index313, 8
  %673 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  %wide.load314.1 = load <8 x i32>, ptr %673, align 32, !invariant.load !1, !noalias !6
  %674 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  %wide.load315.1 = load <8 x i32>, ptr %674, align 32, !invariant.load !1, !noalias !6
  %675 = add <8 x i32> %wide.load315.1, %wide.load314.1
  %676 = shl <8 x i32> %wide.load315.1, %broadcast.splat274
  %677 = lshr <8 x i32> %wide.load315.1, %broadcast.splat276
  %678 = or disjoint <8 x i32> %677, %676
  %679 = xor <8 x i32> %678, %675
  %680 = add <8 x i32> %679, %675
  %681 = shl <8 x i32> %679, %broadcast.splat278
  %682 = lshr <8 x i32> %679, %broadcast.splat280
  %683 = or disjoint <8 x i32> %681, %682
  %684 = xor <8 x i32> %683, %680
  %685 = add <8 x i32> %684, %680
  %686 = shl <8 x i32> %684, %broadcast.splat282
  %687 = xor <8 x i32> %686, %685
  %688 = add <8 x i32> %687, %685
  %689 = lshr <8 x i32> %687, %broadcast.splat309
  %690 = select i1 %shft.chk22, <8 x i32> %689, <8 x i32> zeroinitializer
  %691 = xor <8 x i32> %690, %688
  %692 = add <8 x i32> %broadcast.splat311, %691
  %693 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  store <8 x i32> %692, ptr %693, align 32, !alias.scope !6
  %index.next316.1 = add nuw nsw i64 %index313, 16
  %694 = icmp eq i64 %index.next316.1, 768
  br i1 %694, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body312, !llvm.loop !27

vector.body289:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, %vector.body289
  %index290 = phi i64 [ %index.next293.1, %vector.body289 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32 ]
  %695 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  %wide.load291 = load <8 x i32>, ptr %695, align 64, !invariant.load !1, !noalias !6
  %696 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  %wide.load292 = load <8 x i32>, ptr %696, align 64, !invariant.load !1, !noalias !6
  %697 = add <8 x i32> %wide.load292, %wide.load291
  %698 = shl <8 x i32> %wide.load292, %broadcast.splat274
  %699 = lshr <8 x i32> %wide.load292, %broadcast.splat276
  %700 = or disjoint <8 x i32> %699, %698
  %701 = xor <8 x i32> %700, %697
  %702 = add <8 x i32> %701, %697
  %703 = shl <8 x i32> %701, %broadcast.splat278
  %704 = lshr <8 x i32> %701, %broadcast.splat280
  %705 = or disjoint <8 x i32> %703, %704
  %706 = xor <8 x i32> %705, %702
  %707 = add <8 x i32> %706, %702
  %708 = shl <8 x i32> %706, %broadcast.splat282
  %709 = xor <8 x i32> %708, %707
  %710 = add <8 x i32> %709, %707
  %711 = shl <8 x i32> %709, %broadcast.splat284
  %712 = lshr <8 x i32> %709, %broadcast.splat286
  %713 = select i1 %shft.chk22, <8 x i32> %712, <8 x i32> zeroinitializer
  %714 = or <8 x i32> %711, %713
  %715 = xor <8 x i32> %714, %710
  %716 = add <8 x i32> %broadcast.splat288, %715
  %717 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  store <8 x i32> %716, ptr %717, align 64, !alias.scope !6
  %index.next293 = or disjoint i64 %index290, 8
  %718 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  %wide.load291.1 = load <8 x i32>, ptr %718, align 32, !invariant.load !1, !noalias !6
  %719 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  %wide.load292.1 = load <8 x i32>, ptr %719, align 32, !invariant.load !1, !noalias !6
  %720 = add <8 x i32> %wide.load292.1, %wide.load291.1
  %721 = shl <8 x i32> %wide.load292.1, %broadcast.splat274
  %722 = lshr <8 x i32> %wide.load292.1, %broadcast.splat276
  %723 = or disjoint <8 x i32> %722, %721
  %724 = xor <8 x i32> %723, %720
  %725 = add <8 x i32> %724, %720
  %726 = shl <8 x i32> %724, %broadcast.splat278
  %727 = lshr <8 x i32> %724, %broadcast.splat280
  %728 = or disjoint <8 x i32> %726, %727
  %729 = xor <8 x i32> %728, %725
  %730 = add <8 x i32> %729, %725
  %731 = shl <8 x i32> %729, %broadcast.splat282
  %732 = xor <8 x i32> %731, %730
  %733 = add <8 x i32> %732, %730
  %734 = shl <8 x i32> %732, %broadcast.splat284
  %735 = lshr <8 x i32> %732, %broadcast.splat286
  %736 = select i1 %shft.chk22, <8 x i32> %735, <8 x i32> zeroinitializer
  %737 = or <8 x i32> %734, %736
  %738 = xor <8 x i32> %737, %733
  %739 = add <8 x i32> %broadcast.splat288, %738
  %740 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  store <8 x i32> %739, ptr %740, align 32, !alias.scope !6
  %index.next293.1 = add nuw nsw i64 %index290, 16
  %741 = icmp eq i64 %index.next293.1, 768
  br i1 %741, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body289, !llvm.loop !28

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body312, %vector.body289
  %invar.inc11.us.us.us.us.us.us34 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, 1
  %exitcond109 = icmp eq i64 %invar.inc11.us.us.us.us.us.us34, 2048
  br i1 %exitcond109, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk20, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38 = phi i64 [ %invar.inc11.us.us.us.us.us.us.us39, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk22, label %vector.body241, label %vector.body264

vector.body264:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, %vector.body264
  %index265 = phi i64 [ %index.next268.2, %vector.body264 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37 ]
  %742 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  %wide.load266 = load <8 x i32>, ptr %742, align 32, !invariant.load !1, !noalias !6
  %743 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  %wide.load267 = load <8 x i32>, ptr %743, align 32, !invariant.load !1, !noalias !6
  %744 = add <8 x i32> %wide.load267, %wide.load266
  %745 = shl <8 x i32> %wide.load267, %broadcast.splat226
  %746 = lshr <8 x i32> %wide.load267, %broadcast.splat228
  %747 = or disjoint <8 x i32> %746, %745
  %748 = xor <8 x i32> %747, %744
  %749 = add <8 x i32> %748, %744
  %750 = shl <8 x i32> %748, %broadcast.splat230
  %751 = lshr <8 x i32> %748, %broadcast.splat232
  %752 = or disjoint <8 x i32> %750, %751
  %753 = xor <8 x i32> %752, %749
  %754 = add <8 x i32> %753, %749
  %755 = shl <8 x i32> %753, %broadcast.splat234
  %756 = lshr <8 x i32> %753, %broadcast.splat236
  %757 = or disjoint <8 x i32> %755, %756
  %758 = xor <8 x i32> %757, %754
  %759 = add <8 x i32> %758, %754
  %760 = add <8 x i32> %broadcast.splat263, %759
  %761 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  store <8 x i32> %760, ptr %761, align 32, !alias.scope !6
  %index.next268 = add nuw nsw i64 %index265, 8
  %762 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  %wide.load266.1 = load <8 x i32>, ptr %762, align 32, !invariant.load !1, !noalias !6
  %763 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  %wide.load267.1 = load <8 x i32>, ptr %763, align 32, !invariant.load !1, !noalias !6
  %764 = add <8 x i32> %wide.load267.1, %wide.load266.1
  %765 = shl <8 x i32> %wide.load267.1, %broadcast.splat226
  %766 = lshr <8 x i32> %wide.load267.1, %broadcast.splat228
  %767 = or disjoint <8 x i32> %766, %765
  %768 = xor <8 x i32> %767, %764
  %769 = add <8 x i32> %768, %764
  %770 = shl <8 x i32> %768, %broadcast.splat230
  %771 = lshr <8 x i32> %768, %broadcast.splat232
  %772 = or disjoint <8 x i32> %770, %771
  %773 = xor <8 x i32> %772, %769
  %774 = add <8 x i32> %773, %769
  %775 = shl <8 x i32> %773, %broadcast.splat234
  %776 = lshr <8 x i32> %773, %broadcast.splat236
  %777 = or disjoint <8 x i32> %775, %776
  %778 = xor <8 x i32> %777, %774
  %779 = add <8 x i32> %778, %774
  %780 = add <8 x i32> %broadcast.splat263, %779
  %781 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  store <8 x i32> %780, ptr %781, align 32, !alias.scope !6
  %index.next268.1 = add nuw nsw i64 %index265, 16
  %782 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268.1
  %wide.load266.2 = load <8 x i32>, ptr %782, align 32, !invariant.load !1, !noalias !6
  %783 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268.1
  %wide.load267.2 = load <8 x i32>, ptr %783, align 32, !invariant.load !1, !noalias !6
  %784 = add <8 x i32> %wide.load267.2, %wide.load266.2
  %785 = shl <8 x i32> %wide.load267.2, %broadcast.splat226
  %786 = lshr <8 x i32> %wide.load267.2, %broadcast.splat228
  %787 = or disjoint <8 x i32> %786, %785
  %788 = xor <8 x i32> %787, %784
  %789 = add <8 x i32> %788, %784
  %790 = shl <8 x i32> %788, %broadcast.splat230
  %791 = lshr <8 x i32> %788, %broadcast.splat232
  %792 = or disjoint <8 x i32> %790, %791
  %793 = xor <8 x i32> %792, %789
  %794 = add <8 x i32> %793, %789
  %795 = shl <8 x i32> %793, %broadcast.splat234
  %796 = lshr <8 x i32> %793, %broadcast.splat236
  %797 = or disjoint <8 x i32> %795, %796
  %798 = xor <8 x i32> %797, %794
  %799 = add <8 x i32> %798, %794
  %800 = add <8 x i32> %broadcast.splat263, %799
  %801 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268.1
  store <8 x i32> %800, ptr %801, align 32, !alias.scope !6
  %index.next268.2 = add nuw nsw i64 %index265, 24
  %802 = icmp eq i64 %index.next268.2, 768
  br i1 %802, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body264, !llvm.loop !29

vector.body241:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, %vector.body241
  %index242 = phi i64 [ %index.next245.1, %vector.body241 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37 ]
  %803 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  %wide.load243 = load <8 x i32>, ptr %803, align 64, !invariant.load !1, !noalias !6
  %804 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  %wide.load244 = load <8 x i32>, ptr %804, align 64, !invariant.load !1, !noalias !6
  %805 = add <8 x i32> %wide.load244, %wide.load243
  %806 = shl <8 x i32> %wide.load244, %broadcast.splat226
  %807 = lshr <8 x i32> %wide.load244, %broadcast.splat228
  %808 = or disjoint <8 x i32> %807, %806
  %809 = xor <8 x i32> %808, %805
  %810 = add <8 x i32> %809, %805
  %811 = shl <8 x i32> %809, %broadcast.splat230
  %812 = lshr <8 x i32> %809, %broadcast.splat232
  %813 = or disjoint <8 x i32> %811, %812
  %814 = xor <8 x i32> %813, %810
  %815 = add <8 x i32> %814, %810
  %816 = shl <8 x i32> %814, %broadcast.splat234
  %817 = lshr <8 x i32> %814, %broadcast.splat236
  %818 = or disjoint <8 x i32> %816, %817
  %819 = xor <8 x i32> %818, %815
  %820 = add <8 x i32> %819, %815
  %821 = lshr <8 x i32> %819, %broadcast.splat238
  %822 = xor <8 x i32> %821, %820
  %823 = add <8 x i32> %broadcast.splat240, %822
  %824 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  store <8 x i32> %823, ptr %824, align 64, !alias.scope !6
  %index.next245 = or disjoint i64 %index242, 8
  %825 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  %wide.load243.1 = load <8 x i32>, ptr %825, align 32, !invariant.load !1, !noalias !6
  %826 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  %wide.load244.1 = load <8 x i32>, ptr %826, align 32, !invariant.load !1, !noalias !6
  %827 = add <8 x i32> %wide.load244.1, %wide.load243.1
  %828 = shl <8 x i32> %wide.load244.1, %broadcast.splat226
  %829 = lshr <8 x i32> %wide.load244.1, %broadcast.splat228
  %830 = or disjoint <8 x i32> %829, %828
  %831 = xor <8 x i32> %830, %827
  %832 = add <8 x i32> %831, %827
  %833 = shl <8 x i32> %831, %broadcast.splat230
  %834 = lshr <8 x i32> %831, %broadcast.splat232
  %835 = or disjoint <8 x i32> %833, %834
  %836 = xor <8 x i32> %835, %832
  %837 = add <8 x i32> %836, %832
  %838 = shl <8 x i32> %836, %broadcast.splat234
  %839 = lshr <8 x i32> %836, %broadcast.splat236
  %840 = or disjoint <8 x i32> %838, %839
  %841 = xor <8 x i32> %840, %837
  %842 = add <8 x i32> %841, %837
  %843 = lshr <8 x i32> %841, %broadcast.splat238
  %844 = xor <8 x i32> %843, %842
  %845 = add <8 x i32> %broadcast.splat240, %844
  %846 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  store <8 x i32> %845, ptr %846, align 32, !alias.scope !6
  %index.next245.1 = add nuw nsw i64 %index242, 16
  %847 = icmp eq i64 %index.next245.1, 768
  br i1 %847, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body241, !llvm.loop !30

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body264, %vector.body241
  %invar.inc11.us.us.us.us.us.us.us39 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, 1
  %exitcond112 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us39, 2048
  br i1 %exitcond112, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk22, label %vector.ph172, label %vector.ph199

vector.ph199:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43 = phi i64 [ %invar.inc11.us.us.us.us.us.us.us.us44, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body216

vector.body216:                                   ; preds = %vector.body216, %vector.ph199
  %index217 = phi i64 [ 0, %vector.ph199 ], [ %index.next220.1, %vector.body216 ]
  %848 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  %wide.load218 = load <8 x i32>, ptr %848, align 64, !invariant.load !1, !noalias !6
  %849 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  %wide.load219 = load <8 x i32>, ptr %849, align 64, !invariant.load !1, !noalias !6
  %850 = add <8 x i32> %wide.load219, %wide.load218
  %851 = shl <8 x i32> %wide.load219, %broadcast.splat201
  %852 = lshr <8 x i32> %wide.load219, %broadcast.splat203
  %853 = or disjoint <8 x i32> %852, %851
  %854 = xor <8 x i32> %853, %850
  %855 = add <8 x i32> %854, %850
  %856 = shl <8 x i32> %854, %broadcast.splat205
  %857 = lshr <8 x i32> %854, %broadcast.splat207
  %858 = or disjoint <8 x i32> %856, %857
  %859 = xor <8 x i32> %858, %855
  %860 = add <8 x i32> %859, %855
  %861 = shl <8 x i32> %859, %broadcast.splat209
  %862 = lshr <8 x i32> %859, %broadcast.splat211
  %863 = or disjoint <8 x i32> %861, %862
  %864 = xor <8 x i32> %863, %860
  %865 = add <8 x i32> %864, %860
  %866 = shl <8 x i32> %864, %broadcast.splat213
  %867 = xor <8 x i32> %866, %865
  %868 = add <8 x i32> %broadcast.splat215, %867
  %869 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  store <8 x i32> %868, ptr %869, align 64, !alias.scope !6
  %index.next220 = or disjoint i64 %index217, 8
  %870 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  %wide.load218.1 = load <8 x i32>, ptr %870, align 32, !invariant.load !1, !noalias !6
  %871 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  %wide.load219.1 = load <8 x i32>, ptr %871, align 32, !invariant.load !1, !noalias !6
  %872 = add <8 x i32> %wide.load219.1, %wide.load218.1
  %873 = shl <8 x i32> %wide.load219.1, %broadcast.splat201
  %874 = lshr <8 x i32> %wide.load219.1, %broadcast.splat203
  %875 = or disjoint <8 x i32> %874, %873
  %876 = xor <8 x i32> %875, %872
  %877 = add <8 x i32> %876, %872
  %878 = shl <8 x i32> %876, %broadcast.splat205
  %879 = lshr <8 x i32> %876, %broadcast.splat207
  %880 = or disjoint <8 x i32> %878, %879
  %881 = xor <8 x i32> %880, %877
  %882 = add <8 x i32> %881, %877
  %883 = shl <8 x i32> %881, %broadcast.splat209
  %884 = lshr <8 x i32> %881, %broadcast.splat211
  %885 = or disjoint <8 x i32> %883, %884
  %886 = xor <8 x i32> %885, %882
  %887 = add <8 x i32> %886, %882
  %888 = shl <8 x i32> %886, %broadcast.splat213
  %889 = xor <8 x i32> %888, %887
  %890 = add <8 x i32> %broadcast.splat215, %889
  %891 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  store <8 x i32> %890, ptr %891, align 32, !alias.scope !6
  %index.next220.1 = add nuw nsw i64 %index217, 16
  %892 = icmp eq i64 %index.next220.1, 768
  br i1 %892, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body216, !llvm.loop !31

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body216
  %invar.inc11.us.us.us.us.us.us.us.us44 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, 1
  %exitcond114 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us.us44, 2048
  br i1 %exitcond114, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph199, !llvm.loop !12

vector.ph172:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us = phi i64 [ %invar.inc11.us.us.us.us.us.us.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body191

vector.body191:                                   ; preds = %vector.body191, %vector.ph172
  %index192 = phi i64 [ 0, %vector.ph172 ], [ %index.next195.1, %vector.body191 ]
  %893 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  %wide.load193 = load <8 x i32>, ptr %893, align 64, !invariant.load !1, !noalias !6
  %894 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  %wide.load194 = load <8 x i32>, ptr %894, align 64, !invariant.load !1, !noalias !6
  %895 = add <8 x i32> %wide.load194, %wide.load193
  %896 = shl <8 x i32> %wide.load194, %broadcast.splat174
  %897 = lshr <8 x i32> %wide.load194, %broadcast.splat176
  %898 = or disjoint <8 x i32> %897, %896
  %899 = xor <8 x i32> %898, %895
  %900 = add <8 x i32> %899, %895
  %901 = shl <8 x i32> %899, %broadcast.splat178
  %902 = lshr <8 x i32> %899, %broadcast.splat180
  %903 = or disjoint <8 x i32> %901, %902
  %904 = xor <8 x i32> %903, %900
  %905 = add <8 x i32> %904, %900
  %906 = shl <8 x i32> %904, %broadcast.splat182
  %907 = lshr <8 x i32> %904, %broadcast.splat184
  %908 = or disjoint <8 x i32> %906, %907
  %909 = xor <8 x i32> %908, %905
  %910 = add <8 x i32> %909, %905
  %911 = shl <8 x i32> %909, %broadcast.splat186
  %912 = lshr <8 x i32> %909, %broadcast.splat188
  %913 = or disjoint <8 x i32> %911, %912
  %914 = xor <8 x i32> %913, %910
  %915 = add <8 x i32> %broadcast.splat190, %914
  %916 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  store <8 x i32> %915, ptr %916, align 64, !alias.scope !6
  %index.next195 = or disjoint i64 %index192, 8
  %917 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  %wide.load193.1 = load <8 x i32>, ptr %917, align 32, !invariant.load !1, !noalias !6
  %918 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  %wide.load194.1 = load <8 x i32>, ptr %918, align 32, !invariant.load !1, !noalias !6
  %919 = add <8 x i32> %wide.load194.1, %wide.load193.1
  %920 = shl <8 x i32> %wide.load194.1, %broadcast.splat174
  %921 = lshr <8 x i32> %wide.load194.1, %broadcast.splat176
  %922 = or disjoint <8 x i32> %921, %920
  %923 = xor <8 x i32> %922, %919
  %924 = add <8 x i32> %923, %919
  %925 = shl <8 x i32> %923, %broadcast.splat178
  %926 = lshr <8 x i32> %923, %broadcast.splat180
  %927 = or disjoint <8 x i32> %925, %926
  %928 = xor <8 x i32> %927, %924
  %929 = add <8 x i32> %928, %924
  %930 = shl <8 x i32> %928, %broadcast.splat182
  %931 = lshr <8 x i32> %928, %broadcast.splat184
  %932 = or disjoint <8 x i32> %930, %931
  %933 = xor <8 x i32> %932, %929
  %934 = add <8 x i32> %933, %929
  %935 = shl <8 x i32> %933, %broadcast.splat186
  %936 = lshr <8 x i32> %933, %broadcast.splat188
  %937 = or disjoint <8 x i32> %935, %936
  %938 = xor <8 x i32> %937, %934
  %939 = add <8 x i32> %broadcast.splat190, %938
  %940 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  store <8 x i32> %939, ptr %940, align 32, !alias.scope !6
  %index.next195.1 = add nuw nsw i64 %index192, 16
  %941 = icmp eq i64 %index.next195.1, 768
  br i1 %941, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us, label %vector.body191, !llvm.loop !32

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us: ; preds = %vector.body191
  %invar.inc11.us.us.us.us.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, 1
  %exitcond116 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us.us.us, 2048
  br i1 %exitcond116, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph172, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader, %broadcast_add_fusion.clone.loop_exit.dim.1.split
  %broadcast_add_fusion.clone.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_add_fusion.clone.loop_exit.dim.1.split ], [ %lo_dim_0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader ]
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.clone.loop_exit.dim.2.split, %broadcast_add_fusion.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader ], [ %invar.inc11, %broadcast_add_fusion.clone.loop_exit.dim.2.split ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %942 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  %wide.load = load <8 x i32>, ptr %942, align 64, !invariant.load !1, !noalias !6
  %943 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  %wide.load170 = load <8 x i32>, ptr %943, align 64, !invariant.load !1, !noalias !6
  %944 = add <8 x i32> %wide.load170, %wide.load
  %945 = lshr <8 x i32> %wide.load170, %broadcast.splat
  %946 = select i1 %shft.chk13, <8 x i32> %945, <8 x i32> zeroinitializer
  %947 = xor <8 x i32> %946, %944
  %948 = add <8 x i32> %947, %944
  %949 = shl <8 x i32> %947, %broadcast.splat157
  %950 = select i1 %shft.chk14, <8 x i32> %949, <8 x i32> zeroinitializer
  %951 = lshr <8 x i32> %947, %broadcast.splat159
  %952 = select i1 %shft.chk16, <8 x i32> %951, <8 x i32> zeroinitializer
  %953 = or <8 x i32> %950, %952
  %954 = xor <8 x i32> %953, %948
  %955 = add <8 x i32> %954, %948
  %956 = shl <8 x i32> %954, %broadcast.splat161
  %957 = select i1 %shft.chk17, <8 x i32> %956, <8 x i32> zeroinitializer
  %958 = lshr <8 x i32> %954, %broadcast.splat163
  %959 = select i1 %shft.chk19, <8 x i32> %958, <8 x i32> zeroinitializer
  %960 = or <8 x i32> %957, %959
  %961 = xor <8 x i32> %960, %955
  %962 = add <8 x i32> %961, %955
  %963 = shl <8 x i32> %961, %broadcast.splat165
  %964 = select i1 %shft.chk20, <8 x i32> %963, <8 x i32> zeroinitializer
  %965 = lshr <8 x i32> %961, %broadcast.splat167
  %966 = select i1 %shft.chk22, <8 x i32> %965, <8 x i32> zeroinitializer
  %967 = or <8 x i32> %964, %966
  %968 = xor <8 x i32> %967, %962
  %969 = add <8 x i32> %broadcast.splat169, %968
  %970 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  store <8 x i32> %969, ptr %970, align 64, !alias.scope !6
  %index.next = or disjoint i64 %index, 8
  %971 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load.1 = load <8 x i32>, ptr %971, align 32, !invariant.load !1, !noalias !6
  %972 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load170.1 = load <8 x i32>, ptr %972, align 32, !invariant.load !1, !noalias !6
  %973 = add <8 x i32> %wide.load170.1, %wide.load.1
  %974 = lshr <8 x i32> %wide.load170.1, %broadcast.splat
  %975 = select i1 %shft.chk13, <8 x i32> %974, <8 x i32> zeroinitializer
  %976 = xor <8 x i32> %975, %973
  %977 = add <8 x i32> %976, %973
  %978 = shl <8 x i32> %976, %broadcast.splat157
  %979 = select i1 %shft.chk14, <8 x i32> %978, <8 x i32> zeroinitializer
  %980 = lshr <8 x i32> %976, %broadcast.splat159
  %981 = select i1 %shft.chk16, <8 x i32> %980, <8 x i32> zeroinitializer
  %982 = or <8 x i32> %979, %981
  %983 = xor <8 x i32> %982, %977
  %984 = add <8 x i32> %983, %977
  %985 = shl <8 x i32> %983, %broadcast.splat161
  %986 = select i1 %shft.chk17, <8 x i32> %985, <8 x i32> zeroinitializer
  %987 = lshr <8 x i32> %983, %broadcast.splat163
  %988 = select i1 %shft.chk19, <8 x i32> %987, <8 x i32> zeroinitializer
  %989 = or <8 x i32> %986, %988
  %990 = xor <8 x i32> %989, %984
  %991 = add <8 x i32> %990, %984
  %992 = shl <8 x i32> %990, %broadcast.splat165
  %993 = select i1 %shft.chk20, <8 x i32> %992, <8 x i32> zeroinitializer
  %994 = lshr <8 x i32> %990, %broadcast.splat167
  %995 = select i1 %shft.chk22, <8 x i32> %994, <8 x i32> zeroinitializer
  %996 = or <8 x i32> %993, %995
  %997 = xor <8 x i32> %996, %991
  %998 = add <8 x i32> %broadcast.splat169, %997
  %999 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  store <8 x i32> %998, ptr %999, align 32, !alias.scope !6
  %index.next.1 = add nuw nsw i64 %index, 16
  %1000 = icmp eq i64 %index.next.1, 768
  br i1 %1000, label %broadcast_add_fusion.clone.loop_exit.dim.2.split, label %vector.body, !llvm.loop !33

broadcast_add_fusion.clone.loop_exit.dim.2.split: ; preds = %vector.body
  %invar.inc11 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, 1
  %exitcond83 = icmp eq i64 %invar.inc11, 2048
  br i1 %exitcond83, label %broadcast_add_fusion.clone.loop_exit.dim.1.split, label %vector.ph, !llvm.loop !12

broadcast_add_fusion.clone.loop_exit.dim.1.split: ; preds = %broadcast_add_fusion.clone.loop_exit.dim.2.split
  %invar.inc = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, 1
  %exitcond84.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond84.not, label %return, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader, !llvm.loop !20

return:                                           ; preds = %broadcast_add_fusion.clone.loop_exit.dim.1.split, %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 4}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 4}
!5 = !{i64 16}
!6 = !{!7}
!7 = !{!"result slice: {index:7, offset:805306432, size:805306368}", !8}
!8 = !{!"XLA host kernel broadcast_add_fusion.clone AA domain"}
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.isvectorized", i32 1}
!11 = !{!"llvm.loop.unroll.runtime.disable"}
!12 = distinct !{!12, !13}
!13 = !{!"llvm.loop.unroll.disable"}
!14 = distinct !{!14, !10, !11}
!15 = distinct !{!15, !10, !11}
!16 = distinct !{!16, !10, !11}
!17 = distinct !{!17, !10, !11}
!18 = distinct !{!18, !10, !11}
!19 = distinct !{!19, !10, !11}
!20 = distinct !{!20, !13}
!21 = distinct !{!21, !10, !11}
!22 = distinct !{!22, !10, !11}
!23 = distinct !{!23, !10, !11}
!24 = distinct !{!24, !10, !11}
!25 = distinct !{!25, !10, !11}
!26 = distinct !{!26, !10, !11}
!27 = distinct !{!27, !10, !11}
!28 = distinct !{!28, !10, !11}
!29 = distinct !{!29, !10, !11}
!30 = distinct !{!30, !10, !11}
!31 = distinct !{!31, !10, !11}
!32 = distinct !{!32, !10, !11}
!33 = distinct !{!33, !10, !11}
