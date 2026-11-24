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
  %17 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
  %wide.load621 = load <8 x i32>, ptr %17, align 64, !invariant.load !1, !noalias !6
  %18 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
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
  %41 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index620
  store <8 x i32> %40, ptr %41, align 64, !alias.scope !6
  %index.next623 = or disjoint i64 %index620, 8
  %42 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
  %wide.load621.1 = load <8 x i32>, ptr %42, align 32, !invariant.load !1, !noalias !6
  %43 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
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
  %66 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, i64 %index.next623
  store <8 x i32> %65, ptr %66, align 32, !alias.scope !6
  %index.next623.1 = add nuw nsw i64 %index620, 16
  %67 = icmp eq i64 %index.next623.1, 2048
  br i1 %67, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split, label %vector.body619, !llvm.loop !9

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split: ; preds = %vector.body619
  %invar.inc11.us.us14 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13, 1
  %exitcond86 = icmp eq i64 %invar.inc11.us.us14, 768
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
  %index505 = phi i64 [ %index.next508.1, %vector.body504 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us ]
  %68 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  %wide.load506 = load <8 x i32>, ptr %68, align 64, !invariant.load !1, !noalias !6
  %69 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  %wide.load507 = load <8 x i32>, ptr %69, align 64, !invariant.load !1, !noalias !6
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
  %87 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index505
  store <8 x i32> %86, ptr %87, align 64, !alias.scope !6
  %index.next508 = or disjoint i64 %index505, 8
  %88 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
  %wide.load506.1 = load <8 x i32>, ptr %88, align 32, !invariant.load !1, !noalias !6
  %89 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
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
  %107 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next508
  store <8 x i32> %106, ptr %107, align 32, !alias.scope !6
  %index.next508.1 = add nuw nsw i64 %index505, 16
  %108 = icmp eq i64 %index.next508.1, 2048
  br i1 %108, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body504, !llvm.loop !14

vector.body481:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, %vector.body481
  %index482 = phi i64 [ %index.next485.1, %vector.body481 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us ]
  %109 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  %wide.load483 = load <8 x i32>, ptr %109, align 64, !invariant.load !1, !noalias !6
  %110 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  %wide.load484 = load <8 x i32>, ptr %110, align 64, !invariant.load !1, !noalias !6
  %111 = add <8 x i32> %wide.load484, %wide.load483
  %112 = shl <8 x i32> %wide.load484, %broadcast.splat466
  %113 = xor <8 x i32> %112, %111
  %114 = add <8 x i32> %113, %111
  %115 = shl <8 x i32> %113, %broadcast.splat468
  %116 = lshr <8 x i32> %113, %broadcast.splat470
  %117 = or disjoint <8 x i32> %115, %116
  %118 = xor <8 x i32> %117, %114
  %119 = add <8 x i32> %118, %114
  %120 = shl <8 x i32> %118, %broadcast.splat472
  %121 = lshr <8 x i32> %118, %broadcast.splat474
  %122 = or disjoint <8 x i32> %120, %121
  %123 = xor <8 x i32> %122, %119
  %124 = add <8 x i32> %123, %119
  %125 = shl <8 x i32> %123, %broadcast.splat476
  %126 = lshr <8 x i32> %123, %broadcast.splat478
  %127 = or disjoint <8 x i32> %125, %126
  %128 = xor <8 x i32> %127, %124
  %129 = add <8 x i32> %broadcast.splat480, %128
  %130 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index482
  store <8 x i32> %129, ptr %130, align 64, !alias.scope !6
  %index.next485 = or disjoint i64 %index482, 8
  %131 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  %wide.load483.1 = load <8 x i32>, ptr %131, align 32, !invariant.load !1, !noalias !6
  %132 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  %wide.load484.1 = load <8 x i32>, ptr %132, align 32, !invariant.load !1, !noalias !6
  %133 = add <8 x i32> %wide.load484.1, %wide.load483.1
  %134 = shl <8 x i32> %wide.load484.1, %broadcast.splat466
  %135 = xor <8 x i32> %134, %133
  %136 = add <8 x i32> %135, %133
  %137 = shl <8 x i32> %135, %broadcast.splat468
  %138 = lshr <8 x i32> %135, %broadcast.splat470
  %139 = or disjoint <8 x i32> %137, %138
  %140 = xor <8 x i32> %139, %136
  %141 = add <8 x i32> %140, %136
  %142 = shl <8 x i32> %140, %broadcast.splat472
  %143 = lshr <8 x i32> %140, %broadcast.splat474
  %144 = or disjoint <8 x i32> %142, %143
  %145 = xor <8 x i32> %144, %141
  %146 = add <8 x i32> %145, %141
  %147 = shl <8 x i32> %145, %broadcast.splat476
  %148 = lshr <8 x i32> %145, %broadcast.splat478
  %149 = or disjoint <8 x i32> %147, %148
  %150 = xor <8 x i32> %149, %146
  %151 = add <8 x i32> %broadcast.splat480, %150
  %152 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, i64 %index.next485
  store <8 x i32> %151, ptr %152, align 32, !alias.scope !6
  %index.next485.1 = add nuw nsw i64 %index482, 16
  %153 = icmp eq i64 %index.next485.1, 2048
  br i1 %153, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body481, !llvm.loop !15

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us: ; preds = %vector.body504, %vector.body481
  %invar.inc11.us.us14.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us.us, 1
  %exitcond97 = icmp eq i64 %invar.inc11.us.us14.us.us.us.us.us, 768
  br i1 %exitcond97, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us12.us.us.us.us.us, !llvm.loop !12

vector.ph512:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us = phi i64 [ %invar.inc11.us.us14.us.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us.split.us ]
  br label %vector.body527

vector.body527:                                   ; preds = %vector.body527, %vector.ph512
  %index528 = phi i64 [ 0, %vector.ph512 ], [ %index.next531.1, %vector.body527 ]
  %154 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  %wide.load529 = load <8 x i32>, ptr %154, align 64, !invariant.load !1, !noalias !6
  %155 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  %wide.load530 = load <8 x i32>, ptr %155, align 64, !invariant.load !1, !noalias !6
  %156 = add <8 x i32> %wide.load530, %wide.load529
  %157 = shl <8 x i32> %wide.load530, %broadcast.splat514
  %158 = xor <8 x i32> %157, %156
  %159 = add <8 x i32> %158, %156
  %160 = shl <8 x i32> %158, %broadcast.splat516
  %161 = lshr <8 x i32> %158, %broadcast.splat518
  %162 = or disjoint <8 x i32> %160, %161
  %163 = xor <8 x i32> %162, %159
  %164 = add <8 x i32> %163, %159
  %165 = shl <8 x i32> %163, %broadcast.splat520
  %166 = lshr <8 x i32> %163, %broadcast.splat522
  %167 = or disjoint <8 x i32> %165, %166
  %168 = xor <8 x i32> %167, %164
  %169 = add <8 x i32> %168, %164
  %170 = lshr <8 x i32> %168, %broadcast.splat524
  %171 = select i1 %shft.chk22, <8 x i32> %170, <8 x i32> zeroinitializer
  %172 = xor <8 x i32> %171, %169
  %173 = add <8 x i32> %broadcast.splat526, %172
  %174 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index528
  store <8 x i32> %173, ptr %174, align 64, !alias.scope !6
  %index.next531 = or disjoint i64 %index528, 8
  %175 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  %wide.load529.1 = load <8 x i32>, ptr %175, align 32, !invariant.load !1, !noalias !6
  %176 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  %wide.load530.1 = load <8 x i32>, ptr %176, align 32, !invariant.load !1, !noalias !6
  %177 = add <8 x i32> %wide.load530.1, %wide.load529.1
  %178 = shl <8 x i32> %wide.load530.1, %broadcast.splat514
  %179 = xor <8 x i32> %178, %177
  %180 = add <8 x i32> %179, %177
  %181 = shl <8 x i32> %179, %broadcast.splat516
  %182 = lshr <8 x i32> %179, %broadcast.splat518
  %183 = or disjoint <8 x i32> %181, %182
  %184 = xor <8 x i32> %183, %180
  %185 = add <8 x i32> %184, %180
  %186 = shl <8 x i32> %184, %broadcast.splat520
  %187 = lshr <8 x i32> %184, %broadcast.splat522
  %188 = or disjoint <8 x i32> %186, %187
  %189 = xor <8 x i32> %188, %185
  %190 = add <8 x i32> %189, %185
  %191 = lshr <8 x i32> %189, %broadcast.splat524
  %192 = select i1 %shft.chk22, <8 x i32> %191, <8 x i32> zeroinitializer
  %193 = xor <8 x i32> %192, %190
  %194 = add <8 x i32> %broadcast.splat526, %193
  %195 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, i64 %index.next531
  store <8 x i32> %194, ptr %195, align 32, !alias.scope !6
  %index.next531.1 = add nuw nsw i64 %index528, 16
  %196 = icmp eq i64 %index.next531.1, 2048
  br i1 %196, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split, label %vector.body527, !llvm.loop !16

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body527
  %invar.inc11.us.us14.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us.us, 1
  %exitcond94 = icmp eq i64 %invar.inc11.us.us14.us.us.us.us, 768
  br i1 %exitcond94, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph512, !llvm.loop !12

vector.ph535:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us = phi i64 [ %invar.inc11.us.us14.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us.split.us ]
  br label %vector.body550

vector.body550:                                   ; preds = %vector.body550, %vector.ph535
  %index551 = phi i64 [ 0, %vector.ph535 ], [ %index.next554.1, %vector.body550 ]
  %197 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  %wide.load552 = load <8 x i32>, ptr %197, align 64, !invariant.load !1, !noalias !6
  %198 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  %wide.load553 = load <8 x i32>, ptr %198, align 64, !invariant.load !1, !noalias !6
  %199 = add <8 x i32> %wide.load553, %wide.load552
  %200 = shl <8 x i32> %wide.load553, %broadcast.splat537
  %201 = xor <8 x i32> %200, %199
  %202 = add <8 x i32> %201, %199
  %203 = shl <8 x i32> %201, %broadcast.splat539
  %204 = lshr <8 x i32> %201, %broadcast.splat541
  %205 = or disjoint <8 x i32> %203, %204
  %206 = xor <8 x i32> %205, %202
  %207 = add <8 x i32> %206, %202
  %208 = shl <8 x i32> %206, %broadcast.splat543
  %209 = xor <8 x i32> %208, %207
  %210 = add <8 x i32> %209, %207
  %211 = shl <8 x i32> %209, %broadcast.splat545
  %212 = select i1 %shft.chk20, <8 x i32> %211, <8 x i32> zeroinitializer
  %213 = lshr <8 x i32> %209, %broadcast.splat547
  %214 = select i1 %shft.chk22, <8 x i32> %213, <8 x i32> zeroinitializer
  %215 = or <8 x i32> %212, %214
  %216 = xor <8 x i32> %215, %210
  %217 = add <8 x i32> %broadcast.splat549, %216
  %218 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index551
  store <8 x i32> %217, ptr %218, align 64, !alias.scope !6
  %index.next554 = or disjoint i64 %index551, 8
  %219 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  %wide.load552.1 = load <8 x i32>, ptr %219, align 32, !invariant.load !1, !noalias !6
  %220 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  %wide.load553.1 = load <8 x i32>, ptr %220, align 32, !invariant.load !1, !noalias !6
  %221 = add <8 x i32> %wide.load553.1, %wide.load552.1
  %222 = shl <8 x i32> %wide.load553.1, %broadcast.splat537
  %223 = xor <8 x i32> %222, %221
  %224 = add <8 x i32> %223, %221
  %225 = shl <8 x i32> %223, %broadcast.splat539
  %226 = lshr <8 x i32> %223, %broadcast.splat541
  %227 = or disjoint <8 x i32> %225, %226
  %228 = xor <8 x i32> %227, %224
  %229 = add <8 x i32> %228, %224
  %230 = shl <8 x i32> %228, %broadcast.splat543
  %231 = xor <8 x i32> %230, %229
  %232 = add <8 x i32> %231, %229
  %233 = shl <8 x i32> %231, %broadcast.splat545
  %234 = select i1 %shft.chk20, <8 x i32> %233, <8 x i32> zeroinitializer
  %235 = lshr <8 x i32> %231, %broadcast.splat547
  %236 = select i1 %shft.chk22, <8 x i32> %235, <8 x i32> zeroinitializer
  %237 = or <8 x i32> %234, %236
  %238 = xor <8 x i32> %237, %232
  %239 = add <8 x i32> %broadcast.splat549, %238
  %240 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, i64 %index.next554
  store <8 x i32> %239, ptr %240, align 32, !alias.scope !6
  %index.next554.1 = add nuw nsw i64 %index551, 16
  %241 = icmp eq i64 %index.next554.1, 2048
  br i1 %241, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, label %vector.body550, !llvm.loop !17

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body550
  %invar.inc11.us.us14.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us.us, 1
  %exitcond92 = icmp eq i64 %invar.inc11.us.us14.us.us.us, 768
  br i1 %exitcond92, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph535, !llvm.loop !12

vector.ph558:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us = phi i64 [ %invar.inc11.us.us14.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us.split.us ]
  br label %vector.body573

vector.body573:                                   ; preds = %vector.body573, %vector.ph558
  %index574 = phi i64 [ 0, %vector.ph558 ], [ %index.next577.1, %vector.body573 ]
  %242 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  %wide.load575 = load <8 x i32>, ptr %242, align 64, !invariant.load !1, !noalias !6
  %243 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  %wide.load576 = load <8 x i32>, ptr %243, align 64, !invariant.load !1, !noalias !6
  %244 = add <8 x i32> %wide.load576, %wide.load575
  %245 = shl <8 x i32> %wide.load576, %broadcast.splat560
  %246 = xor <8 x i32> %245, %244
  %247 = add <8 x i32> %246, %244
  %248 = shl <8 x i32> %246, %broadcast.splat562
  %249 = lshr <8 x i32> %246, %broadcast.splat564
  %250 = or disjoint <8 x i32> %248, %249
  %251 = xor <8 x i32> %250, %247
  %252 = add <8 x i32> %251, %247
  %253 = lshr <8 x i32> %251, %broadcast.splat566
  %254 = select i1 %shft.chk19, <8 x i32> %253, <8 x i32> zeroinitializer
  %255 = xor <8 x i32> %254, %252
  %256 = add <8 x i32> %255, %252
  %257 = shl <8 x i32> %255, %broadcast.splat568
  %258 = select i1 %shft.chk20, <8 x i32> %257, <8 x i32> zeroinitializer
  %259 = lshr <8 x i32> %255, %broadcast.splat570
  %260 = select i1 %shft.chk22, <8 x i32> %259, <8 x i32> zeroinitializer
  %261 = or <8 x i32> %258, %260
  %262 = xor <8 x i32> %261, %256
  %263 = add <8 x i32> %broadcast.splat572, %262
  %264 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index574
  store <8 x i32> %263, ptr %264, align 64, !alias.scope !6
  %index.next577 = or disjoint i64 %index574, 8
  %265 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  %wide.load575.1 = load <8 x i32>, ptr %265, align 32, !invariant.load !1, !noalias !6
  %266 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  %wide.load576.1 = load <8 x i32>, ptr %266, align 32, !invariant.load !1, !noalias !6
  %267 = add <8 x i32> %wide.load576.1, %wide.load575.1
  %268 = shl <8 x i32> %wide.load576.1, %broadcast.splat560
  %269 = xor <8 x i32> %268, %267
  %270 = add <8 x i32> %269, %267
  %271 = shl <8 x i32> %269, %broadcast.splat562
  %272 = lshr <8 x i32> %269, %broadcast.splat564
  %273 = or disjoint <8 x i32> %271, %272
  %274 = xor <8 x i32> %273, %270
  %275 = add <8 x i32> %274, %270
  %276 = lshr <8 x i32> %274, %broadcast.splat566
  %277 = select i1 %shft.chk19, <8 x i32> %276, <8 x i32> zeroinitializer
  %278 = xor <8 x i32> %277, %275
  %279 = add <8 x i32> %278, %275
  %280 = shl <8 x i32> %278, %broadcast.splat568
  %281 = select i1 %shft.chk20, <8 x i32> %280, <8 x i32> zeroinitializer
  %282 = lshr <8 x i32> %278, %broadcast.splat570
  %283 = select i1 %shft.chk22, <8 x i32> %282, <8 x i32> zeroinitializer
  %284 = or <8 x i32> %281, %283
  %285 = xor <8 x i32> %284, %279
  %286 = add <8 x i32> %broadcast.splat572, %285
  %287 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, i64 %index.next577
  store <8 x i32> %286, ptr %287, align 32, !alias.scope !6
  %index.next577.1 = add nuw nsw i64 %index574, 16
  %288 = icmp eq i64 %index.next577.1, 2048
  br i1 %288, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split, label %vector.body573, !llvm.loop !18

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split: ; preds = %vector.body573
  %invar.inc11.us.us14.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us.us, 1
  %exitcond90 = icmp eq i64 %invar.inc11.us.us14.us.us, 768
  br i1 %exitcond90, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph558, !llvm.loop !12

vector.ph581:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us = phi i64 [ %invar.inc11.us.us14.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us16.split.us ]
  br label %vector.body596

vector.body596:                                   ; preds = %vector.body596, %vector.ph581
  %index597 = phi i64 [ 0, %vector.ph581 ], [ %index.next600.1, %vector.body596 ]
  %289 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  %wide.load598 = load <8 x i32>, ptr %289, align 64, !invariant.load !1, !noalias !6
  %290 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  %wide.load599 = load <8 x i32>, ptr %290, align 64, !invariant.load !1, !noalias !6
  %291 = add <8 x i32> %wide.load599, %wide.load598
  %292 = shl <8 x i32> %wide.load599, %broadcast.splat583
  %293 = xor <8 x i32> %292, %291
  %294 = add <8 x i32> %293, %291
  %295 = shl <8 x i32> %293, %broadcast.splat585
  %296 = xor <8 x i32> %295, %294
  %297 = add <8 x i32> %296, %294
  %298 = shl <8 x i32> %296, %broadcast.splat587
  %299 = select i1 %shft.chk17, <8 x i32> %298, <8 x i32> zeroinitializer
  %300 = lshr <8 x i32> %296, %broadcast.splat589
  %301 = select i1 %shft.chk19, <8 x i32> %300, <8 x i32> zeroinitializer
  %302 = or <8 x i32> %299, %301
  %303 = xor <8 x i32> %302, %297
  %304 = add <8 x i32> %303, %297
  %305 = shl <8 x i32> %303, %broadcast.splat591
  %306 = select i1 %shft.chk20, <8 x i32> %305, <8 x i32> zeroinitializer
  %307 = lshr <8 x i32> %303, %broadcast.splat593
  %308 = select i1 %shft.chk22, <8 x i32> %307, <8 x i32> zeroinitializer
  %309 = or <8 x i32> %306, %308
  %310 = xor <8 x i32> %309, %304
  %311 = add <8 x i32> %broadcast.splat595, %310
  %312 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index597
  store <8 x i32> %311, ptr %312, align 64, !alias.scope !6
  %index.next600 = or disjoint i64 %index597, 8
  %313 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  %wide.load598.1 = load <8 x i32>, ptr %313, align 32, !invariant.load !1, !noalias !6
  %314 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  %wide.load599.1 = load <8 x i32>, ptr %314, align 32, !invariant.load !1, !noalias !6
  %315 = add <8 x i32> %wide.load599.1, %wide.load598.1
  %316 = shl <8 x i32> %wide.load599.1, %broadcast.splat583
  %317 = xor <8 x i32> %316, %315
  %318 = add <8 x i32> %317, %315
  %319 = shl <8 x i32> %317, %broadcast.splat585
  %320 = xor <8 x i32> %319, %318
  %321 = add <8 x i32> %320, %318
  %322 = shl <8 x i32> %320, %broadcast.splat587
  %323 = select i1 %shft.chk17, <8 x i32> %322, <8 x i32> zeroinitializer
  %324 = lshr <8 x i32> %320, %broadcast.splat589
  %325 = select i1 %shft.chk19, <8 x i32> %324, <8 x i32> zeroinitializer
  %326 = or <8 x i32> %323, %325
  %327 = xor <8 x i32> %326, %321
  %328 = add <8 x i32> %327, %321
  %329 = shl <8 x i32> %327, %broadcast.splat591
  %330 = select i1 %shft.chk20, <8 x i32> %329, <8 x i32> zeroinitializer
  %331 = lshr <8 x i32> %327, %broadcast.splat593
  %332 = select i1 %shft.chk22, <8 x i32> %331, <8 x i32> zeroinitializer
  %333 = or <8 x i32> %330, %332
  %334 = xor <8 x i32> %333, %328
  %335 = add <8 x i32> %broadcast.splat595, %334
  %336 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, i64 %index.next600
  store <8 x i32> %335, ptr %336, align 32, !alias.scope !6
  %index.next600.1 = add nuw nsw i64 %index597, 16
  %337 = icmp eq i64 %index.next600.1, 2048
  br i1 %337, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, label %vector.body596, !llvm.loop !19

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split: ; preds = %vector.body596
  %invar.inc11.us.us14.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us13.us, 1
  %exitcond88 = icmp eq i64 %invar.inc11.us.us14.us, 768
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
  %338 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  %wide.load458 = load <8 x i32>, ptr %338, align 64, !invariant.load !1, !noalias !6
  %339 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  %wide.load459 = load <8 x i32>, ptr %339, align 64, !invariant.load !1, !noalias !6
  %340 = add <8 x i32> %wide.load459, %wide.load458
  %341 = shl <8 x i32> %wide.load459, %broadcast.splat418
  %342 = lshr <8 x i32> %wide.load459, %broadcast.splat420
  %343 = or disjoint <8 x i32> %342, %341
  %344 = xor <8 x i32> %343, %340
  %345 = add <8 x i32> %344, %340
  %346 = shl <8 x i32> %345, splat (i32 1)
  %347 = shl <8 x i32> %345, %broadcast.splat447
  %348 = select i1 %shft.chk17, <8 x i32> %347, <8 x i32> zeroinitializer
  %349 = lshr <8 x i32> %345, %broadcast.splat449
  %350 = select i1 %shft.chk19, <8 x i32> %349, <8 x i32> zeroinitializer
  %351 = or <8 x i32> %348, %350
  %352 = xor <8 x i32> %351, %346
  %353 = add <8 x i32> %352, %346
  %354 = shl <8 x i32> %352, %broadcast.splat451
  %355 = select i1 %shft.chk20, <8 x i32> %354, <8 x i32> zeroinitializer
  %356 = lshr <8 x i32> %352, %broadcast.splat453
  %357 = select i1 %shft.chk22, <8 x i32> %356, <8 x i32> zeroinitializer
  %358 = or <8 x i32> %355, %357
  %359 = xor <8 x i32> %358, %353
  %360 = add <8 x i32> %broadcast.splat455, %359
  %361 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index457
  store <8 x i32> %360, ptr %361, align 64, !alias.scope !6
  %index.next460 = or disjoint i64 %index457, 8
  %362 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  %wide.load458.1 = load <8 x i32>, ptr %362, align 32, !invariant.load !1, !noalias !6
  %363 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  %wide.load459.1 = load <8 x i32>, ptr %363, align 32, !invariant.load !1, !noalias !6
  %364 = add <8 x i32> %wide.load459.1, %wide.load458.1
  %365 = shl <8 x i32> %wide.load459.1, %broadcast.splat418
  %366 = lshr <8 x i32> %wide.load459.1, %broadcast.splat420
  %367 = or disjoint <8 x i32> %366, %365
  %368 = xor <8 x i32> %367, %364
  %369 = add <8 x i32> %368, %364
  %370 = shl <8 x i32> %369, splat (i32 1)
  %371 = shl <8 x i32> %369, %broadcast.splat447
  %372 = select i1 %shft.chk17, <8 x i32> %371, <8 x i32> zeroinitializer
  %373 = lshr <8 x i32> %369, %broadcast.splat449
  %374 = select i1 %shft.chk19, <8 x i32> %373, <8 x i32> zeroinitializer
  %375 = or <8 x i32> %372, %374
  %376 = xor <8 x i32> %375, %370
  %377 = add <8 x i32> %376, %370
  %378 = shl <8 x i32> %376, %broadcast.splat451
  %379 = select i1 %shft.chk20, <8 x i32> %378, <8 x i32> zeroinitializer
  %380 = lshr <8 x i32> %376, %broadcast.splat453
  %381 = select i1 %shft.chk22, <8 x i32> %380, <8 x i32> zeroinitializer
  %382 = or <8 x i32> %379, %381
  %383 = xor <8 x i32> %382, %377
  %384 = add <8 x i32> %broadcast.splat455, %383
  %385 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next460
  store <8 x i32> %384, ptr %385, align 32, !alias.scope !6
  %index.next460.1 = add nuw nsw i64 %index457, 16
  %386 = icmp eq i64 %index.next460.1, 2048
  br i1 %386, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us, label %vector.body456, !llvm.loop !21

vector.body433:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17, %vector.body433
  %index434 = phi i64 [ %index.next437.1, %vector.body433 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17 ]
  %387 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  %wide.load435 = load <8 x i32>, ptr %387, align 64, !invariant.load !1, !noalias !6
  %388 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  %wide.load436 = load <8 x i32>, ptr %388, align 64, !invariant.load !1, !noalias !6
  %389 = add <8 x i32> %wide.load436, %wide.load435
  %390 = shl <8 x i32> %wide.load436, %broadcast.splat418
  %391 = lshr <8 x i32> %wide.load436, %broadcast.splat420
  %392 = or disjoint <8 x i32> %391, %390
  %393 = xor <8 x i32> %392, %389
  %394 = add <8 x i32> %393, %389
  %395 = lshr <8 x i32> %393, %broadcast.splat422
  %396 = xor <8 x i32> %395, %394
  %397 = add <8 x i32> %396, %394
  %398 = shl <8 x i32> %396, %broadcast.splat424
  %399 = select i1 %shft.chk17, <8 x i32> %398, <8 x i32> zeroinitializer
  %400 = lshr <8 x i32> %396, %broadcast.splat426
  %401 = select i1 %shft.chk19, <8 x i32> %400, <8 x i32> zeroinitializer
  %402 = or <8 x i32> %399, %401
  %403 = xor <8 x i32> %402, %397
  %404 = add <8 x i32> %403, %397
  %405 = shl <8 x i32> %403, %broadcast.splat428
  %406 = select i1 %shft.chk20, <8 x i32> %405, <8 x i32> zeroinitializer
  %407 = lshr <8 x i32> %403, %broadcast.splat430
  %408 = select i1 %shft.chk22, <8 x i32> %407, <8 x i32> zeroinitializer
  %409 = or <8 x i32> %406, %408
  %410 = xor <8 x i32> %409, %404
  %411 = add <8 x i32> %broadcast.splat432, %410
  %412 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index434
  store <8 x i32> %411, ptr %412, align 64, !alias.scope !6
  %index.next437 = or disjoint i64 %index434, 8
  %413 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  %wide.load435.1 = load <8 x i32>, ptr %413, align 32, !invariant.load !1, !noalias !6
  %414 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  %wide.load436.1 = load <8 x i32>, ptr %414, align 32, !invariant.load !1, !noalias !6
  %415 = add <8 x i32> %wide.load436.1, %wide.load435.1
  %416 = shl <8 x i32> %wide.load436.1, %broadcast.splat418
  %417 = lshr <8 x i32> %wide.load436.1, %broadcast.splat420
  %418 = or disjoint <8 x i32> %417, %416
  %419 = xor <8 x i32> %418, %415
  %420 = add <8 x i32> %419, %415
  %421 = lshr <8 x i32> %419, %broadcast.splat422
  %422 = xor <8 x i32> %421, %420
  %423 = add <8 x i32> %422, %420
  %424 = shl <8 x i32> %422, %broadcast.splat424
  %425 = select i1 %shft.chk17, <8 x i32> %424, <8 x i32> zeroinitializer
  %426 = lshr <8 x i32> %422, %broadcast.splat426
  %427 = select i1 %shft.chk19, <8 x i32> %426, <8 x i32> zeroinitializer
  %428 = or <8 x i32> %425, %427
  %429 = xor <8 x i32> %428, %423
  %430 = add <8 x i32> %429, %423
  %431 = shl <8 x i32> %429, %broadcast.splat428
  %432 = select i1 %shft.chk20, <8 x i32> %431, <8 x i32> zeroinitializer
  %433 = lshr <8 x i32> %429, %broadcast.splat430
  %434 = select i1 %shft.chk22, <8 x i32> %433, <8 x i32> zeroinitializer
  %435 = or <8 x i32> %432, %434
  %436 = xor <8 x i32> %435, %430
  %437 = add <8 x i32> %broadcast.splat432, %436
  %438 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, i64 %index.next437
  store <8 x i32> %437, ptr %438, align 32, !alias.scope !6
  %index.next437.1 = add nuw nsw i64 %index434, 16
  %439 = icmp eq i64 %index.next437.1, 2048
  br i1 %439, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us, label %vector.body433, !llvm.loop !22

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us: ; preds = %vector.body456, %vector.body433
  %invar.inc11.us.us.us19 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us18, 1
  %exitcond100 = icmp eq i64 %invar.inc11.us.us.us19, 768
  br i1 %exitcond100, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us17, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk16, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23 = phi i64 [ %invar.inc11.us.us.us.us24, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us ]
  br i1 %shft.chk17, label %vector.body385, label %vector.body408

vector.body408:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, %vector.body408
  %index409 = phi i64 [ %index.next412.1, %vector.body408 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22 ]
  %440 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  %wide.load410 = load <8 x i32>, ptr %440, align 64, !invariant.load !1, !noalias !6
  %441 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  %wide.load411 = load <8 x i32>, ptr %441, align 64, !invariant.load !1, !noalias !6
  %442 = add <8 x i32> %wide.load411, %wide.load410
  %443 = shl <8 x i32> %wide.load411, %broadcast.splat370
  %444 = lshr <8 x i32> %wide.load411, %broadcast.splat372
  %445 = or disjoint <8 x i32> %444, %443
  %446 = xor <8 x i32> %445, %442
  %447 = add <8 x i32> %446, %442
  %448 = shl <8 x i32> %446, %broadcast.splat374
  %449 = xor <8 x i32> %448, %447
  %450 = add <8 x i32> %449, %447
  %451 = lshr <8 x i32> %449, %broadcast.splat401
  %452 = select i1 %shft.chk19, <8 x i32> %451, <8 x i32> zeroinitializer
  %453 = xor <8 x i32> %452, %450
  %454 = add <8 x i32> %453, %450
  %455 = shl <8 x i32> %453, %broadcast.splat403
  %456 = select i1 %shft.chk20, <8 x i32> %455, <8 x i32> zeroinitializer
  %457 = lshr <8 x i32> %453, %broadcast.splat405
  %458 = select i1 %shft.chk22, <8 x i32> %457, <8 x i32> zeroinitializer
  %459 = or <8 x i32> %456, %458
  %460 = xor <8 x i32> %459, %454
  %461 = add <8 x i32> %broadcast.splat407, %460
  %462 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index409
  store <8 x i32> %461, ptr %462, align 64, !alias.scope !6
  %index.next412 = or disjoint i64 %index409, 8
  %463 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  %wide.load410.1 = load <8 x i32>, ptr %463, align 32, !invariant.load !1, !noalias !6
  %464 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  %wide.load411.1 = load <8 x i32>, ptr %464, align 32, !invariant.load !1, !noalias !6
  %465 = add <8 x i32> %wide.load411.1, %wide.load410.1
  %466 = shl <8 x i32> %wide.load411.1, %broadcast.splat370
  %467 = lshr <8 x i32> %wide.load411.1, %broadcast.splat372
  %468 = or disjoint <8 x i32> %467, %466
  %469 = xor <8 x i32> %468, %465
  %470 = add <8 x i32> %469, %465
  %471 = shl <8 x i32> %469, %broadcast.splat374
  %472 = xor <8 x i32> %471, %470
  %473 = add <8 x i32> %472, %470
  %474 = lshr <8 x i32> %472, %broadcast.splat401
  %475 = select i1 %shft.chk19, <8 x i32> %474, <8 x i32> zeroinitializer
  %476 = xor <8 x i32> %475, %473
  %477 = add <8 x i32> %476, %473
  %478 = shl <8 x i32> %476, %broadcast.splat403
  %479 = select i1 %shft.chk20, <8 x i32> %478, <8 x i32> zeroinitializer
  %480 = lshr <8 x i32> %476, %broadcast.splat405
  %481 = select i1 %shft.chk22, <8 x i32> %480, <8 x i32> zeroinitializer
  %482 = or <8 x i32> %479, %481
  %483 = xor <8 x i32> %482, %477
  %484 = add <8 x i32> %broadcast.splat407, %483
  %485 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next412
  store <8 x i32> %484, ptr %485, align 32, !alias.scope !6
  %index.next412.1 = add nuw nsw i64 %index409, 16
  %486 = icmp eq i64 %index.next412.1, 2048
  br i1 %486, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body408, !llvm.loop !23

vector.body385:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, %vector.body385
  %index386 = phi i64 [ %index.next389.1, %vector.body385 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22 ]
  %487 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  %wide.load387 = load <8 x i32>, ptr %487, align 64, !invariant.load !1, !noalias !6
  %488 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  %wide.load388 = load <8 x i32>, ptr %488, align 64, !invariant.load !1, !noalias !6
  %489 = add <8 x i32> %wide.load388, %wide.load387
  %490 = shl <8 x i32> %wide.load388, %broadcast.splat370
  %491 = lshr <8 x i32> %wide.load388, %broadcast.splat372
  %492 = or disjoint <8 x i32> %491, %490
  %493 = xor <8 x i32> %492, %489
  %494 = add <8 x i32> %493, %489
  %495 = shl <8 x i32> %493, %broadcast.splat374
  %496 = xor <8 x i32> %495, %494
  %497 = add <8 x i32> %496, %494
  %498 = shl <8 x i32> %496, %broadcast.splat376
  %499 = lshr <8 x i32> %496, %broadcast.splat378
  %500 = select i1 %shft.chk19, <8 x i32> %499, <8 x i32> zeroinitializer
  %501 = or <8 x i32> %498, %500
  %502 = xor <8 x i32> %501, %497
  %503 = add <8 x i32> %502, %497
  %504 = shl <8 x i32> %502, %broadcast.splat380
  %505 = select i1 %shft.chk20, <8 x i32> %504, <8 x i32> zeroinitializer
  %506 = lshr <8 x i32> %502, %broadcast.splat382
  %507 = select i1 %shft.chk22, <8 x i32> %506, <8 x i32> zeroinitializer
  %508 = or <8 x i32> %505, %507
  %509 = xor <8 x i32> %508, %503
  %510 = add <8 x i32> %broadcast.splat384, %509
  %511 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index386
  store <8 x i32> %510, ptr %511, align 64, !alias.scope !6
  %index.next389 = or disjoint i64 %index386, 8
  %512 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  %wide.load387.1 = load <8 x i32>, ptr %512, align 32, !invariant.load !1, !noalias !6
  %513 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  %wide.load388.1 = load <8 x i32>, ptr %513, align 32, !invariant.load !1, !noalias !6
  %514 = add <8 x i32> %wide.load388.1, %wide.load387.1
  %515 = shl <8 x i32> %wide.load388.1, %broadcast.splat370
  %516 = lshr <8 x i32> %wide.load388.1, %broadcast.splat372
  %517 = or disjoint <8 x i32> %516, %515
  %518 = xor <8 x i32> %517, %514
  %519 = add <8 x i32> %518, %514
  %520 = shl <8 x i32> %518, %broadcast.splat374
  %521 = xor <8 x i32> %520, %519
  %522 = add <8 x i32> %521, %519
  %523 = shl <8 x i32> %521, %broadcast.splat376
  %524 = lshr <8 x i32> %521, %broadcast.splat378
  %525 = select i1 %shft.chk19, <8 x i32> %524, <8 x i32> zeroinitializer
  %526 = or <8 x i32> %523, %525
  %527 = xor <8 x i32> %526, %522
  %528 = add <8 x i32> %527, %522
  %529 = shl <8 x i32> %527, %broadcast.splat380
  %530 = select i1 %shft.chk20, <8 x i32> %529, <8 x i32> zeroinitializer
  %531 = lshr <8 x i32> %527, %broadcast.splat382
  %532 = select i1 %shft.chk22, <8 x i32> %531, <8 x i32> zeroinitializer
  %533 = or <8 x i32> %530, %532
  %534 = xor <8 x i32> %533, %528
  %535 = add <8 x i32> %broadcast.splat384, %534
  %536 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, i64 %index.next389
  store <8 x i32> %535, ptr %536, align 32, !alias.scope !6
  %index.next389.1 = add nuw nsw i64 %index386, 16
  %537 = icmp eq i64 %index.next389.1, 2048
  br i1 %537, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body385, !llvm.loop !24

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body408, %vector.body385
  %invar.inc11.us.us.us.us24 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us23, 1
  %exitcond103 = icmp eq i64 %invar.inc11.us.us.us.us24, 768
  br i1 %exitcond103, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us22, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us
  br i1 %shft.chk17, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28 = phi i64 [ %invar.inc11.us.us.us.us.us29, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk19, label %vector.body337, label %vector.body360

vector.body360:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, %vector.body360
  %index361 = phi i64 [ %index.next364.1, %vector.body360 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27 ]
  %538 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  %wide.load362 = load <8 x i32>, ptr %538, align 64, !invariant.load !1, !noalias !6
  %539 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  %wide.load363 = load <8 x i32>, ptr %539, align 64, !invariant.load !1, !noalias !6
  %540 = add <8 x i32> %wide.load363, %wide.load362
  %541 = shl <8 x i32> %wide.load363, %broadcast.splat322
  %542 = lshr <8 x i32> %wide.load363, %broadcast.splat324
  %543 = or disjoint <8 x i32> %542, %541
  %544 = xor <8 x i32> %543, %540
  %545 = add <8 x i32> %544, %540
  %546 = shl <8 x i32> %544, %broadcast.splat326
  %547 = lshr <8 x i32> %544, %broadcast.splat328
  %548 = or disjoint <8 x i32> %546, %547
  %549 = xor <8 x i32> %548, %545
  %550 = add <8 x i32> %549, %545
  %551 = shl <8 x i32> %550, splat (i32 1)
  %552 = shl <8 x i32> %550, %broadcast.splat355
  %553 = select i1 %shft.chk20, <8 x i32> %552, <8 x i32> zeroinitializer
  %554 = lshr <8 x i32> %550, %broadcast.splat357
  %555 = select i1 %shft.chk22, <8 x i32> %554, <8 x i32> zeroinitializer
  %556 = or <8 x i32> %553, %555
  %557 = xor <8 x i32> %556, %551
  %558 = add <8 x i32> %broadcast.splat359, %557
  %559 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index361
  store <8 x i32> %558, ptr %559, align 64, !alias.scope !6
  %index.next364 = or disjoint i64 %index361, 8
  %560 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  %wide.load362.1 = load <8 x i32>, ptr %560, align 32, !invariant.load !1, !noalias !6
  %561 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  %wide.load363.1 = load <8 x i32>, ptr %561, align 32, !invariant.load !1, !noalias !6
  %562 = add <8 x i32> %wide.load363.1, %wide.load362.1
  %563 = shl <8 x i32> %wide.load363.1, %broadcast.splat322
  %564 = lshr <8 x i32> %wide.load363.1, %broadcast.splat324
  %565 = or disjoint <8 x i32> %564, %563
  %566 = xor <8 x i32> %565, %562
  %567 = add <8 x i32> %566, %562
  %568 = shl <8 x i32> %566, %broadcast.splat326
  %569 = lshr <8 x i32> %566, %broadcast.splat328
  %570 = or disjoint <8 x i32> %568, %569
  %571 = xor <8 x i32> %570, %567
  %572 = add <8 x i32> %571, %567
  %573 = shl <8 x i32> %572, splat (i32 1)
  %574 = shl <8 x i32> %572, %broadcast.splat355
  %575 = select i1 %shft.chk20, <8 x i32> %574, <8 x i32> zeroinitializer
  %576 = lshr <8 x i32> %572, %broadcast.splat357
  %577 = select i1 %shft.chk22, <8 x i32> %576, <8 x i32> zeroinitializer
  %578 = or <8 x i32> %575, %577
  %579 = xor <8 x i32> %578, %573
  %580 = add <8 x i32> %broadcast.splat359, %579
  %581 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next364
  store <8 x i32> %580, ptr %581, align 32, !alias.scope !6
  %index.next364.1 = add nuw nsw i64 %index361, 16
  %582 = icmp eq i64 %index.next364.1, 2048
  br i1 %582, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body360, !llvm.loop !25

vector.body337:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, %vector.body337
  %index338 = phi i64 [ %index.next341.1, %vector.body337 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27 ]
  %583 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  %wide.load339 = load <8 x i32>, ptr %583, align 64, !invariant.load !1, !noalias !6
  %584 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  %wide.load340 = load <8 x i32>, ptr %584, align 64, !invariant.load !1, !noalias !6
  %585 = add <8 x i32> %wide.load340, %wide.load339
  %586 = shl <8 x i32> %wide.load340, %broadcast.splat322
  %587 = lshr <8 x i32> %wide.load340, %broadcast.splat324
  %588 = or disjoint <8 x i32> %587, %586
  %589 = xor <8 x i32> %588, %585
  %590 = add <8 x i32> %589, %585
  %591 = shl <8 x i32> %589, %broadcast.splat326
  %592 = lshr <8 x i32> %589, %broadcast.splat328
  %593 = or disjoint <8 x i32> %591, %592
  %594 = xor <8 x i32> %593, %590
  %595 = add <8 x i32> %594, %590
  %596 = lshr <8 x i32> %594, %broadcast.splat330
  %597 = xor <8 x i32> %596, %595
  %598 = add <8 x i32> %597, %595
  %599 = shl <8 x i32> %597, %broadcast.splat332
  %600 = select i1 %shft.chk20, <8 x i32> %599, <8 x i32> zeroinitializer
  %601 = lshr <8 x i32> %597, %broadcast.splat334
  %602 = select i1 %shft.chk22, <8 x i32> %601, <8 x i32> zeroinitializer
  %603 = or <8 x i32> %600, %602
  %604 = xor <8 x i32> %603, %598
  %605 = add <8 x i32> %broadcast.splat336, %604
  %606 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index338
  store <8 x i32> %605, ptr %606, align 64, !alias.scope !6
  %index.next341 = or disjoint i64 %index338, 8
  %607 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  %wide.load339.1 = load <8 x i32>, ptr %607, align 32, !invariant.load !1, !noalias !6
  %608 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  %wide.load340.1 = load <8 x i32>, ptr %608, align 32, !invariant.load !1, !noalias !6
  %609 = add <8 x i32> %wide.load340.1, %wide.load339.1
  %610 = shl <8 x i32> %wide.load340.1, %broadcast.splat322
  %611 = lshr <8 x i32> %wide.load340.1, %broadcast.splat324
  %612 = or disjoint <8 x i32> %611, %610
  %613 = xor <8 x i32> %612, %609
  %614 = add <8 x i32> %613, %609
  %615 = shl <8 x i32> %613, %broadcast.splat326
  %616 = lshr <8 x i32> %613, %broadcast.splat328
  %617 = or disjoint <8 x i32> %615, %616
  %618 = xor <8 x i32> %617, %614
  %619 = add <8 x i32> %618, %614
  %620 = lshr <8 x i32> %618, %broadcast.splat330
  %621 = xor <8 x i32> %620, %619
  %622 = add <8 x i32> %621, %619
  %623 = shl <8 x i32> %621, %broadcast.splat332
  %624 = select i1 %shft.chk20, <8 x i32> %623, <8 x i32> zeroinitializer
  %625 = lshr <8 x i32> %621, %broadcast.splat334
  %626 = select i1 %shft.chk22, <8 x i32> %625, <8 x i32> zeroinitializer
  %627 = or <8 x i32> %624, %626
  %628 = xor <8 x i32> %627, %622
  %629 = add <8 x i32> %broadcast.splat336, %628
  %630 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, i64 %index.next341
  store <8 x i32> %629, ptr %630, align 32, !alias.scope !6
  %index.next341.1 = add nuw nsw i64 %index338, 16
  %631 = icmp eq i64 %index.next341.1, 2048
  br i1 %631, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body337, !llvm.loop !26

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body360, %vector.body337
  %invar.inc11.us.us.us.us.us29 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us28, 1
  %exitcond106 = icmp eq i64 %invar.inc11.us.us.us.us.us29, 768
  br i1 %exitcond106, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us27, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk19, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33 = phi i64 [ %invar.inc11.us.us.us.us.us.us34, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk20, label %vector.body289, label %vector.body312

vector.body312:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, %vector.body312
  %index313 = phi i64 [ %index.next316.1, %vector.body312 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32 ]
  %632 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  %wide.load314 = load <8 x i32>, ptr %632, align 64, !invariant.load !1, !noalias !6
  %633 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  %wide.load315 = load <8 x i32>, ptr %633, align 64, !invariant.load !1, !noalias !6
  %634 = add <8 x i32> %wide.load315, %wide.load314
  %635 = shl <8 x i32> %wide.load315, %broadcast.splat274
  %636 = lshr <8 x i32> %wide.load315, %broadcast.splat276
  %637 = or disjoint <8 x i32> %636, %635
  %638 = xor <8 x i32> %637, %634
  %639 = add <8 x i32> %638, %634
  %640 = shl <8 x i32> %638, %broadcast.splat278
  %641 = lshr <8 x i32> %638, %broadcast.splat280
  %642 = or disjoint <8 x i32> %640, %641
  %643 = xor <8 x i32> %642, %639
  %644 = add <8 x i32> %643, %639
  %645 = shl <8 x i32> %643, %broadcast.splat282
  %646 = xor <8 x i32> %645, %644
  %647 = add <8 x i32> %646, %644
  %648 = lshr <8 x i32> %646, %broadcast.splat309
  %649 = select i1 %shft.chk22, <8 x i32> %648, <8 x i32> zeroinitializer
  %650 = xor <8 x i32> %649, %647
  %651 = add <8 x i32> %broadcast.splat311, %650
  %652 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index313
  store <8 x i32> %651, ptr %652, align 64, !alias.scope !6
  %index.next316 = or disjoint i64 %index313, 8
  %653 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  %wide.load314.1 = load <8 x i32>, ptr %653, align 32, !invariant.load !1, !noalias !6
  %654 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  %wide.load315.1 = load <8 x i32>, ptr %654, align 32, !invariant.load !1, !noalias !6
  %655 = add <8 x i32> %wide.load315.1, %wide.load314.1
  %656 = shl <8 x i32> %wide.load315.1, %broadcast.splat274
  %657 = lshr <8 x i32> %wide.load315.1, %broadcast.splat276
  %658 = or disjoint <8 x i32> %657, %656
  %659 = xor <8 x i32> %658, %655
  %660 = add <8 x i32> %659, %655
  %661 = shl <8 x i32> %659, %broadcast.splat278
  %662 = lshr <8 x i32> %659, %broadcast.splat280
  %663 = or disjoint <8 x i32> %661, %662
  %664 = xor <8 x i32> %663, %660
  %665 = add <8 x i32> %664, %660
  %666 = shl <8 x i32> %664, %broadcast.splat282
  %667 = xor <8 x i32> %666, %665
  %668 = add <8 x i32> %667, %665
  %669 = lshr <8 x i32> %667, %broadcast.splat309
  %670 = select i1 %shft.chk22, <8 x i32> %669, <8 x i32> zeroinitializer
  %671 = xor <8 x i32> %670, %668
  %672 = add <8 x i32> %broadcast.splat311, %671
  %673 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next316
  store <8 x i32> %672, ptr %673, align 32, !alias.scope !6
  %index.next316.1 = add nuw nsw i64 %index313, 16
  %674 = icmp eq i64 %index.next316.1, 2048
  br i1 %674, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body312, !llvm.loop !27

vector.body289:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, %vector.body289
  %index290 = phi i64 [ %index.next293.1, %vector.body289 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32 ]
  %675 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  %wide.load291 = load <8 x i32>, ptr %675, align 64, !invariant.load !1, !noalias !6
  %676 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  %wide.load292 = load <8 x i32>, ptr %676, align 64, !invariant.load !1, !noalias !6
  %677 = add <8 x i32> %wide.load292, %wide.load291
  %678 = shl <8 x i32> %wide.load292, %broadcast.splat274
  %679 = lshr <8 x i32> %wide.load292, %broadcast.splat276
  %680 = or disjoint <8 x i32> %679, %678
  %681 = xor <8 x i32> %680, %677
  %682 = add <8 x i32> %681, %677
  %683 = shl <8 x i32> %681, %broadcast.splat278
  %684 = lshr <8 x i32> %681, %broadcast.splat280
  %685 = or disjoint <8 x i32> %683, %684
  %686 = xor <8 x i32> %685, %682
  %687 = add <8 x i32> %686, %682
  %688 = shl <8 x i32> %686, %broadcast.splat282
  %689 = xor <8 x i32> %688, %687
  %690 = add <8 x i32> %689, %687
  %691 = shl <8 x i32> %689, %broadcast.splat284
  %692 = lshr <8 x i32> %689, %broadcast.splat286
  %693 = select i1 %shft.chk22, <8 x i32> %692, <8 x i32> zeroinitializer
  %694 = or <8 x i32> %691, %693
  %695 = xor <8 x i32> %694, %690
  %696 = add <8 x i32> %broadcast.splat288, %695
  %697 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index290
  store <8 x i32> %696, ptr %697, align 64, !alias.scope !6
  %index.next293 = or disjoint i64 %index290, 8
  %698 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  %wide.load291.1 = load <8 x i32>, ptr %698, align 32, !invariant.load !1, !noalias !6
  %699 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  %wide.load292.1 = load <8 x i32>, ptr %699, align 32, !invariant.load !1, !noalias !6
  %700 = add <8 x i32> %wide.load292.1, %wide.load291.1
  %701 = shl <8 x i32> %wide.load292.1, %broadcast.splat274
  %702 = lshr <8 x i32> %wide.load292.1, %broadcast.splat276
  %703 = or disjoint <8 x i32> %702, %701
  %704 = xor <8 x i32> %703, %700
  %705 = add <8 x i32> %704, %700
  %706 = shl <8 x i32> %704, %broadcast.splat278
  %707 = lshr <8 x i32> %704, %broadcast.splat280
  %708 = or disjoint <8 x i32> %706, %707
  %709 = xor <8 x i32> %708, %705
  %710 = add <8 x i32> %709, %705
  %711 = shl <8 x i32> %709, %broadcast.splat282
  %712 = xor <8 x i32> %711, %710
  %713 = add <8 x i32> %712, %710
  %714 = shl <8 x i32> %712, %broadcast.splat284
  %715 = lshr <8 x i32> %712, %broadcast.splat286
  %716 = select i1 %shft.chk22, <8 x i32> %715, <8 x i32> zeroinitializer
  %717 = or <8 x i32> %714, %716
  %718 = xor <8 x i32> %717, %713
  %719 = add <8 x i32> %broadcast.splat288, %718
  %720 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, i64 %index.next293
  store <8 x i32> %719, ptr %720, align 32, !alias.scope !6
  %index.next293.1 = add nuw nsw i64 %index290, 16
  %721 = icmp eq i64 %index.next293.1, 2048
  br i1 %721, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body289, !llvm.loop !28

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body312, %vector.body289
  %invar.inc11.us.us.us.us.us.us34 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us33, 1
  %exitcond109 = icmp eq i64 %invar.inc11.us.us.us.us.us.us34, 768
  br i1 %exitcond109, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us32, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk20, label %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37

broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38 = phi i64 [ %invar.inc11.us.us.us.us.us.us.us39, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk22, label %vector.body241, label %vector.body264

vector.body264:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, %vector.body264
  %index265 = phi i64 [ %index.next268.1, %vector.body264 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37 ]
  %722 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  %wide.load266 = load <8 x i32>, ptr %722, align 64, !invariant.load !1, !noalias !6
  %723 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  %wide.load267 = load <8 x i32>, ptr %723, align 64, !invariant.load !1, !noalias !6
  %724 = add <8 x i32> %wide.load267, %wide.load266
  %725 = shl <8 x i32> %wide.load267, %broadcast.splat226
  %726 = lshr <8 x i32> %wide.load267, %broadcast.splat228
  %727 = or disjoint <8 x i32> %726, %725
  %728 = xor <8 x i32> %727, %724
  %729 = add <8 x i32> %728, %724
  %730 = shl <8 x i32> %728, %broadcast.splat230
  %731 = lshr <8 x i32> %728, %broadcast.splat232
  %732 = or disjoint <8 x i32> %730, %731
  %733 = xor <8 x i32> %732, %729
  %734 = add <8 x i32> %733, %729
  %735 = shl <8 x i32> %733, %broadcast.splat234
  %736 = lshr <8 x i32> %733, %broadcast.splat236
  %737 = or disjoint <8 x i32> %735, %736
  %738 = xor <8 x i32> %737, %734
  %739 = add <8 x i32> %738, %734
  %740 = add <8 x i32> %broadcast.splat263, %739
  %741 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index265
  store <8 x i32> %740, ptr %741, align 64, !alias.scope !6
  %index.next268 = or disjoint i64 %index265, 8
  %742 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  %wide.load266.1 = load <8 x i32>, ptr %742, align 32, !invariant.load !1, !noalias !6
  %743 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  %wide.load267.1 = load <8 x i32>, ptr %743, align 32, !invariant.load !1, !noalias !6
  %744 = add <8 x i32> %wide.load267.1, %wide.load266.1
  %745 = shl <8 x i32> %wide.load267.1, %broadcast.splat226
  %746 = lshr <8 x i32> %wide.load267.1, %broadcast.splat228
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
  %761 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next268
  store <8 x i32> %760, ptr %761, align 32, !alias.scope !6
  %index.next268.1 = add nuw nsw i64 %index265, 16
  %762 = icmp eq i64 %index.next268.1, 2048
  br i1 %762, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body264, !llvm.loop !29

vector.body241:                                   ; preds = %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, %vector.body241
  %index242 = phi i64 [ %index.next245.1, %vector.body241 ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37 ]
  %763 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  %wide.load243 = load <8 x i32>, ptr %763, align 64, !invariant.load !1, !noalias !6
  %764 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  %wide.load244 = load <8 x i32>, ptr %764, align 64, !invariant.load !1, !noalias !6
  %765 = add <8 x i32> %wide.load244, %wide.load243
  %766 = shl <8 x i32> %wide.load244, %broadcast.splat226
  %767 = lshr <8 x i32> %wide.load244, %broadcast.splat228
  %768 = or disjoint <8 x i32> %767, %766
  %769 = xor <8 x i32> %768, %765
  %770 = add <8 x i32> %769, %765
  %771 = shl <8 x i32> %769, %broadcast.splat230
  %772 = lshr <8 x i32> %769, %broadcast.splat232
  %773 = or disjoint <8 x i32> %771, %772
  %774 = xor <8 x i32> %773, %770
  %775 = add <8 x i32> %774, %770
  %776 = shl <8 x i32> %774, %broadcast.splat234
  %777 = lshr <8 x i32> %774, %broadcast.splat236
  %778 = or disjoint <8 x i32> %776, %777
  %779 = xor <8 x i32> %778, %775
  %780 = add <8 x i32> %779, %775
  %781 = lshr <8 x i32> %779, %broadcast.splat238
  %782 = xor <8 x i32> %781, %780
  %783 = add <8 x i32> %broadcast.splat240, %782
  %784 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index242
  store <8 x i32> %783, ptr %784, align 64, !alias.scope !6
  %index.next245 = or disjoint i64 %index242, 8
  %785 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  %wide.load243.1 = load <8 x i32>, ptr %785, align 32, !invariant.load !1, !noalias !6
  %786 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  %wide.load244.1 = load <8 x i32>, ptr %786, align 32, !invariant.load !1, !noalias !6
  %787 = add <8 x i32> %wide.load244.1, %wide.load243.1
  %788 = shl <8 x i32> %wide.load244.1, %broadcast.splat226
  %789 = lshr <8 x i32> %wide.load244.1, %broadcast.splat228
  %790 = or disjoint <8 x i32> %789, %788
  %791 = xor <8 x i32> %790, %787
  %792 = add <8 x i32> %791, %787
  %793 = shl <8 x i32> %791, %broadcast.splat230
  %794 = lshr <8 x i32> %791, %broadcast.splat232
  %795 = or disjoint <8 x i32> %793, %794
  %796 = xor <8 x i32> %795, %792
  %797 = add <8 x i32> %796, %792
  %798 = shl <8 x i32> %796, %broadcast.splat234
  %799 = lshr <8 x i32> %796, %broadcast.splat236
  %800 = or disjoint <8 x i32> %798, %799
  %801 = xor <8 x i32> %800, %797
  %802 = add <8 x i32> %801, %797
  %803 = lshr <8 x i32> %801, %broadcast.splat238
  %804 = xor <8 x i32> %803, %802
  %805 = add <8 x i32> %broadcast.splat240, %804
  %806 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, i64 %index.next245
  store <8 x i32> %805, ptr %806, align 32, !alias.scope !6
  %index.next245.1 = add nuw nsw i64 %index242, 16
  %807 = icmp eq i64 %index.next245.1, 2048
  br i1 %807, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body241, !llvm.loop !30

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body264, %vector.body241
  %invar.inc11.us.us.us.us.us.us.us39 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us38, 1
  %exitcond112 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us39, 768
  br i1 %exitcond112, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.clone.loop_header.dim.2.preheader.us.us.us.us.us.us.us37, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk22, label %vector.ph172, label %vector.ph199

vector.ph199:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43 = phi i64 [ %invar.inc11.us.us.us.us.us.us.us.us44, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body216

vector.body216:                                   ; preds = %vector.body216, %vector.ph199
  %index217 = phi i64 [ 0, %vector.ph199 ], [ %index.next220.1, %vector.body216 ]
  %808 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  %wide.load218 = load <8 x i32>, ptr %808, align 64, !invariant.load !1, !noalias !6
  %809 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  %wide.load219 = load <8 x i32>, ptr %809, align 64, !invariant.load !1, !noalias !6
  %810 = add <8 x i32> %wide.load219, %wide.load218
  %811 = shl <8 x i32> %wide.load219, %broadcast.splat201
  %812 = lshr <8 x i32> %wide.load219, %broadcast.splat203
  %813 = or disjoint <8 x i32> %812, %811
  %814 = xor <8 x i32> %813, %810
  %815 = add <8 x i32> %814, %810
  %816 = shl <8 x i32> %814, %broadcast.splat205
  %817 = lshr <8 x i32> %814, %broadcast.splat207
  %818 = or disjoint <8 x i32> %816, %817
  %819 = xor <8 x i32> %818, %815
  %820 = add <8 x i32> %819, %815
  %821 = shl <8 x i32> %819, %broadcast.splat209
  %822 = lshr <8 x i32> %819, %broadcast.splat211
  %823 = or disjoint <8 x i32> %821, %822
  %824 = xor <8 x i32> %823, %820
  %825 = add <8 x i32> %824, %820
  %826 = shl <8 x i32> %824, %broadcast.splat213
  %827 = xor <8 x i32> %826, %825
  %828 = add <8 x i32> %broadcast.splat215, %827
  %829 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index217
  store <8 x i32> %828, ptr %829, align 64, !alias.scope !6
  %index.next220 = or disjoint i64 %index217, 8
  %830 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  %wide.load218.1 = load <8 x i32>, ptr %830, align 32, !invariant.load !1, !noalias !6
  %831 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  %wide.load219.1 = load <8 x i32>, ptr %831, align 32, !invariant.load !1, !noalias !6
  %832 = add <8 x i32> %wide.load219.1, %wide.load218.1
  %833 = shl <8 x i32> %wide.load219.1, %broadcast.splat201
  %834 = lshr <8 x i32> %wide.load219.1, %broadcast.splat203
  %835 = or disjoint <8 x i32> %834, %833
  %836 = xor <8 x i32> %835, %832
  %837 = add <8 x i32> %836, %832
  %838 = shl <8 x i32> %836, %broadcast.splat205
  %839 = lshr <8 x i32> %836, %broadcast.splat207
  %840 = or disjoint <8 x i32> %838, %839
  %841 = xor <8 x i32> %840, %837
  %842 = add <8 x i32> %841, %837
  %843 = shl <8 x i32> %841, %broadcast.splat209
  %844 = lshr <8 x i32> %841, %broadcast.splat211
  %845 = or disjoint <8 x i32> %843, %844
  %846 = xor <8 x i32> %845, %842
  %847 = add <8 x i32> %846, %842
  %848 = shl <8 x i32> %846, %broadcast.splat213
  %849 = xor <8 x i32> %848, %847
  %850 = add <8 x i32> %broadcast.splat215, %849
  %851 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, i64 %index.next220
  store <8 x i32> %850, ptr %851, align 32, !alias.scope !6
  %index.next220.1 = add nuw nsw i64 %index217, 16
  %852 = icmp eq i64 %index.next220.1, 2048
  br i1 %852, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body216, !llvm.loop !31

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body216
  %invar.inc11.us.us.us.us.us.us.us.us44 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us43, 1
  %exitcond114 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us.us44, 768
  br i1 %exitcond114, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph199, !llvm.loop !12

vector.ph172:                                     ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us = phi i64 [ %invar.inc11.us.us.us.us.us.us.us.us.us, %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us ], [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body191

vector.body191:                                   ; preds = %vector.body191, %vector.ph172
  %index192 = phi i64 [ 0, %vector.ph172 ], [ %index.next195.1, %vector.body191 ]
  %853 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  %wide.load193 = load <8 x i32>, ptr %853, align 64, !invariant.load !1, !noalias !6
  %854 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  %wide.load194 = load <8 x i32>, ptr %854, align 64, !invariant.load !1, !noalias !6
  %855 = add <8 x i32> %wide.load194, %wide.load193
  %856 = shl <8 x i32> %wide.load194, %broadcast.splat174
  %857 = lshr <8 x i32> %wide.load194, %broadcast.splat176
  %858 = or disjoint <8 x i32> %857, %856
  %859 = xor <8 x i32> %858, %855
  %860 = add <8 x i32> %859, %855
  %861 = shl <8 x i32> %859, %broadcast.splat178
  %862 = lshr <8 x i32> %859, %broadcast.splat180
  %863 = or disjoint <8 x i32> %861, %862
  %864 = xor <8 x i32> %863, %860
  %865 = add <8 x i32> %864, %860
  %866 = shl <8 x i32> %864, %broadcast.splat182
  %867 = lshr <8 x i32> %864, %broadcast.splat184
  %868 = or disjoint <8 x i32> %866, %867
  %869 = xor <8 x i32> %868, %865
  %870 = add <8 x i32> %869, %865
  %871 = shl <8 x i32> %869, %broadcast.splat186
  %872 = lshr <8 x i32> %869, %broadcast.splat188
  %873 = or disjoint <8 x i32> %871, %872
  %874 = xor <8 x i32> %873, %870
  %875 = add <8 x i32> %broadcast.splat190, %874
  %876 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index192
  store <8 x i32> %875, ptr %876, align 64, !alias.scope !6
  %index.next195 = or disjoint i64 %index192, 8
  %877 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  %wide.load193.1 = load <8 x i32>, ptr %877, align 32, !invariant.load !1, !noalias !6
  %878 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  %wide.load194.1 = load <8 x i32>, ptr %878, align 32, !invariant.load !1, !noalias !6
  %879 = add <8 x i32> %wide.load194.1, %wide.load193.1
  %880 = shl <8 x i32> %wide.load194.1, %broadcast.splat174
  %881 = lshr <8 x i32> %wide.load194.1, %broadcast.splat176
  %882 = or disjoint <8 x i32> %881, %880
  %883 = xor <8 x i32> %882, %879
  %884 = add <8 x i32> %883, %879
  %885 = shl <8 x i32> %883, %broadcast.splat178
  %886 = lshr <8 x i32> %883, %broadcast.splat180
  %887 = or disjoint <8 x i32> %885, %886
  %888 = xor <8 x i32> %887, %884
  %889 = add <8 x i32> %888, %884
  %890 = shl <8 x i32> %888, %broadcast.splat182
  %891 = lshr <8 x i32> %888, %broadcast.splat184
  %892 = or disjoint <8 x i32> %890, %891
  %893 = xor <8 x i32> %892, %889
  %894 = add <8 x i32> %893, %889
  %895 = shl <8 x i32> %893, %broadcast.splat186
  %896 = lshr <8 x i32> %893, %broadcast.splat188
  %897 = or disjoint <8 x i32> %895, %896
  %898 = xor <8 x i32> %897, %894
  %899 = add <8 x i32> %broadcast.splat190, %898
  %900 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, i64 %index.next195
  store <8 x i32> %899, ptr %900, align 32, !alias.scope !6
  %index.next195.1 = add nuw nsw i64 %index192, 16
  %901 = icmp eq i64 %index.next195.1, 2048
  br i1 %901, label %broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us, label %vector.body191, !llvm.loop !32

broadcast_add_fusion.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us: ; preds = %vector.body191
  %invar.inc11.us.us.us.us.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02.us.us.us.us.us.us.us.us.us, 1
  %exitcond116 = icmp eq i64 %invar.inc11.us.us.us.us.us.us.us.us.us, 768
  br i1 %exitcond116, label %broadcast_add_fusion.clone.loop_exit.dim.1.split.us.us, label %vector.ph172, !llvm.loop !12

broadcast_add_fusion.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader, %broadcast_add_fusion.clone.loop_exit.dim.1.split
  %broadcast_add_fusion.clone.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_add_fusion.clone.loop_exit.dim.1.split ], [ %lo_dim_0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader.preheader ]
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.clone.loop_exit.dim.2.split, %broadcast_add_fusion.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.clone.loop_header.dim.1.preheader ], [ %invar.inc11, %broadcast_add_fusion.clone.loop_exit.dim.2.split ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %902 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  %wide.load = load <8 x i32>, ptr %902, align 64, !invariant.load !1, !noalias !6
  %903 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  %wide.load170 = load <8 x i32>, ptr %903, align 64, !invariant.load !1, !noalias !6
  %904 = add <8 x i32> %wide.load170, %wide.load
  %905 = lshr <8 x i32> %wide.load170, %broadcast.splat
  %906 = select i1 %shft.chk13, <8 x i32> %905, <8 x i32> zeroinitializer
  %907 = xor <8 x i32> %906, %904
  %908 = add <8 x i32> %907, %904
  %909 = shl <8 x i32> %907, %broadcast.splat157
  %910 = select i1 %shft.chk14, <8 x i32> %909, <8 x i32> zeroinitializer
  %911 = lshr <8 x i32> %907, %broadcast.splat159
  %912 = select i1 %shft.chk16, <8 x i32> %911, <8 x i32> zeroinitializer
  %913 = or <8 x i32> %910, %912
  %914 = xor <8 x i32> %913, %908
  %915 = add <8 x i32> %914, %908
  %916 = shl <8 x i32> %914, %broadcast.splat161
  %917 = select i1 %shft.chk17, <8 x i32> %916, <8 x i32> zeroinitializer
  %918 = lshr <8 x i32> %914, %broadcast.splat163
  %919 = select i1 %shft.chk19, <8 x i32> %918, <8 x i32> zeroinitializer
  %920 = or <8 x i32> %917, %919
  %921 = xor <8 x i32> %920, %915
  %922 = add <8 x i32> %921, %915
  %923 = shl <8 x i32> %921, %broadcast.splat165
  %924 = select i1 %shft.chk20, <8 x i32> %923, <8 x i32> zeroinitializer
  %925 = lshr <8 x i32> %921, %broadcast.splat167
  %926 = select i1 %shft.chk22, <8 x i32> %925, <8 x i32> zeroinitializer
  %927 = or <8 x i32> %924, %926
  %928 = xor <8 x i32> %927, %922
  %929 = add <8 x i32> %broadcast.splat169, %928
  %930 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index
  store <8 x i32> %929, ptr %930, align 64, !alias.scope !6
  %index.next = or disjoint i64 %index, 8
  %931 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load.1 = load <8 x i32>, ptr %931, align 32, !invariant.load !1, !noalias !6
  %932 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load170.1 = load <8 x i32>, ptr %932, align 32, !invariant.load !1, !noalias !6
  %933 = add <8 x i32> %wide.load170.1, %wide.load.1
  %934 = lshr <8 x i32> %wide.load170.1, %broadcast.splat
  %935 = select i1 %shft.chk13, <8 x i32> %934, <8 x i32> zeroinitializer
  %936 = xor <8 x i32> %935, %933
  %937 = add <8 x i32> %936, %933
  %938 = shl <8 x i32> %936, %broadcast.splat157
  %939 = select i1 %shft.chk14, <8 x i32> %938, <8 x i32> zeroinitializer
  %940 = lshr <8 x i32> %936, %broadcast.splat159
  %941 = select i1 %shft.chk16, <8 x i32> %940, <8 x i32> zeroinitializer
  %942 = or <8 x i32> %939, %941
  %943 = xor <8 x i32> %942, %937
  %944 = add <8 x i32> %943, %937
  %945 = shl <8 x i32> %943, %broadcast.splat161
  %946 = select i1 %shft.chk17, <8 x i32> %945, <8 x i32> zeroinitializer
  %947 = lshr <8 x i32> %943, %broadcast.splat163
  %948 = select i1 %shft.chk19, <8 x i32> %947, <8 x i32> zeroinitializer
  %949 = or <8 x i32> %946, %948
  %950 = xor <8 x i32> %949, %944
  %951 = add <8 x i32> %950, %944
  %952 = shl <8 x i32> %950, %broadcast.splat165
  %953 = select i1 %shft.chk20, <8 x i32> %952, <8 x i32> zeroinitializer
  %954 = lshr <8 x i32> %950, %broadcast.splat167
  %955 = select i1 %shft.chk22, <8 x i32> %954, <8 x i32> zeroinitializer
  %956 = or <8 x i32> %953, %955
  %957 = xor <8 x i32> %956, %951
  %958 = add <8 x i32> %broadcast.splat169, %957
  %959 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg5, i64 0, i64 %broadcast_add_fusion.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, i64 %index.next
  store <8 x i32> %958, ptr %959, align 32, !alias.scope !6
  %index.next.1 = add nuw nsw i64 %index, 16
  %960 = icmp eq i64 %index.next.1, 2048
  br i1 %960, label %broadcast_add_fusion.clone.loop_exit.dim.2.split, label %vector.body, !llvm.loop !33

broadcast_add_fusion.clone.loop_exit.dim.2.split: ; preds = %vector.body
  %invar.inc11 = add nuw nsw i64 %broadcast_add_fusion.clone.invar_address.dim.1.02, 1
  %exitcond83 = icmp eq i64 %invar.inc11, 768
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
