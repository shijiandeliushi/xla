; ModuleID = '__compute_module_part_03'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_add_fusion.1.clone_parallel_bounds = private unnamed_addr constant [12 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 10]], [1 x [2 x i64]] [[2 x i64] [i64 10, i64 20]], [1 x [2 x i64]] [[2 x i64] [i64 20, i64 30]], [1 x [2 x i64]] [[2 x i64] [i64 30, i64 40]], [1 x [2 x i64]] [[2 x i64] [i64 40, i64 50]], [1 x [2 x i64]] [[2 x i64] [i64 50, i64 60]], [1 x [2 x i64]] [[2 x i64] [i64 60, i64 70]], [1 x [2 x i64]] [[2 x i64] [i64 70, i64 80]], [1 x [2 x i64]] [[2 x i64] [i64 80, i64 90]], [1 x [2 x i64]] [[2 x i64] [i64 90, i64 100]], [1 x [2 x i64]] [[2 x i64] [i64 100, i64 110]], [1 x [2 x i64]] [[2 x i64] [i64 110, i64 128]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_add_fusion.1.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg3_gep = getelementptr i8, ptr %args, i64 48
  %arg3 = load ptr, ptr %arg3_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg4_gep = getelementptr i8, ptr %args, i64 64
  %arg4 = load ptr, ptr %arg4_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [12 x [1 x [2 x i64]]], ptr @broadcast_add_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not3 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not3, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.lr.ph, label %return

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.lr.ph: ; preds = %1
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !5, !align !3
  %2 = load i32, ptr %arg1, align 64, !invariant.load !1, !noalias !6
  %.fr = freeze i32 %2
  %shft.chk = icmp ult i32 %.fr, 32
  %3 = sub i32 32, %.fr
  %shft.chk11 = icmp ult i32 %3, 32
  %4 = getelementptr inbounds nuw i8, ptr %arg1, i64 4
  %5 = load i32, ptr %4, align 4, !invariant.load !1, !noalias !6
  %.fr68 = freeze i32 %5
  %shft.chk12 = icmp ult i32 %.fr68, 32
  %6 = sub i32 32, %.fr68
  %shft.chk14 = icmp ult i32 %6, 32
  %7 = getelementptr inbounds nuw i8, ptr %arg1, i64 8
  %8 = load i32, ptr %7, align 8, !invariant.load !1, !noalias !6
  %.fr69 = freeze i32 %8
  %shft.chk15 = icmp ult i32 %.fr69, 32
  %9 = sub i32 32, %.fr69
  %shft.chk17 = icmp ult i32 %9, 32
  %10 = load i32, ptr %arg0, align 64, !invariant.load !1, !noalias !6
  br i1 %shft.chk, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us.preheader, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.lr.ph
  %broadcast.splatinsert = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat = shufflevector <8 x i32> %broadcast.splatinsert, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert161 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat162 = shufflevector <8 x i32> %broadcast.splatinsert161, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert163 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat164 = shufflevector <8 x i32> %broadcast.splatinsert163, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert165 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat166 = shufflevector <8 x i32> %broadcast.splatinsert165, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert167 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat168 = shufflevector <8 x i32> %broadcast.splatinsert167, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert169 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat170 = shufflevector <8 x i32> %broadcast.splatinsert169, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us.preheader: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.lr.ph
  %broadcast.splatinsert505 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat506 = shufflevector <8 x i32> %broadcast.splatinsert505, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert507 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat508 = shufflevector <8 x i32> %broadcast.splatinsert507, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert509 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat510 = shufflevector <8 x i32> %broadcast.splatinsert509, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert511 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat512 = shufflevector <8 x i32> %broadcast.splatinsert511, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert513 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat514 = shufflevector <8 x i32> %broadcast.splatinsert513, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert486 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat487 = shufflevector <8 x i32> %broadcast.splatinsert486, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert488 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat489 = shufflevector <8 x i32> %broadcast.splatinsert488, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert490 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat491 = shufflevector <8 x i32> %broadcast.splatinsert490, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert492 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat493 = shufflevector <8 x i32> %broadcast.splatinsert492, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert494 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat495 = shufflevector <8 x i32> %broadcast.splatinsert494, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert469 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat470 = shufflevector <8 x i32> %broadcast.splatinsert469, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert471 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat472 = shufflevector <8 x i32> %broadcast.splatinsert471, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert473 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat474 = shufflevector <8 x i32> %broadcast.splatinsert473, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert475 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat476 = shufflevector <8 x i32> %broadcast.splatinsert475, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert450 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat451 = shufflevector <8 x i32> %broadcast.splatinsert450, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert452 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat453 = shufflevector <8 x i32> %broadcast.splatinsert452, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert454 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat455 = shufflevector <8 x i32> %broadcast.splatinsert454, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert456 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat457 = shufflevector <8 x i32> %broadcast.splatinsert456, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert458 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat459 = shufflevector <8 x i32> %broadcast.splatinsert458, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert431 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat432 = shufflevector <8 x i32> %broadcast.splatinsert431, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert433 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat434 = shufflevector <8 x i32> %broadcast.splatinsert433, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert435 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat436 = shufflevector <8 x i32> %broadcast.splatinsert435, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert437 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat438 = shufflevector <8 x i32> %broadcast.splatinsert437, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert439 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat440 = shufflevector <8 x i32> %broadcast.splatinsert439, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert410 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat411 = shufflevector <8 x i32> %broadcast.splatinsert410, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert412 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat413 = shufflevector <8 x i32> %broadcast.splatinsert412, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert414 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat415 = shufflevector <8 x i32> %broadcast.splatinsert414, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert416 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat417 = shufflevector <8 x i32> %broadcast.splatinsert416, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert418 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat419 = shufflevector <8 x i32> %broadcast.splatinsert418, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert420 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat421 = shufflevector <8 x i32> %broadcast.splatinsert420, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert391 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat392 = shufflevector <8 x i32> %broadcast.splatinsert391, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert393 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat394 = shufflevector <8 x i32> %broadcast.splatinsert393, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert395 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat396 = shufflevector <8 x i32> %broadcast.splatinsert395, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert397 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat398 = shufflevector <8 x i32> %broadcast.splatinsert397, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert399 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat400 = shufflevector <8 x i32> %broadcast.splatinsert399, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert355 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat356 = shufflevector <8 x i32> %broadcast.splatinsert355, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert357 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat358 = shufflevector <8 x i32> %broadcast.splatinsert357, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert359 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat360 = shufflevector <8 x i32> %broadcast.splatinsert359, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert380 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat381 = shufflevector <8 x i32> %broadcast.splatinsert380, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert361 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat362 = shufflevector <8 x i32> %broadcast.splatinsert361, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert363 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat364 = shufflevector <8 x i32> %broadcast.splatinsert363, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert315 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat316 = shufflevector <8 x i32> %broadcast.splatinsert315, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert317 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat318 = shufflevector <8 x i32> %broadcast.splatinsert317, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert319 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat320 = shufflevector <8 x i32> %broadcast.splatinsert319, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert321 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat322 = shufflevector <8 x i32> %broadcast.splatinsert321, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert344 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat345 = shufflevector <8 x i32> %broadcast.splatinsert344, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert323 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat324 = shufflevector <8 x i32> %broadcast.splatinsert323, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert325 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat326 = shufflevector <8 x i32> %broadcast.splatinsert325, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert258 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat259 = shufflevector <8 x i32> %broadcast.splatinsert258, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert260 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat261 = shufflevector <8 x i32> %broadcast.splatinsert260, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert262 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat263 = shufflevector <8 x i32> %broadcast.splatinsert262, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert304 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat305 = shufflevector <8 x i32> %broadcast.splatinsert304, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert285 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat286 = shufflevector <8 x i32> %broadcast.splatinsert285, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert287 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat288 = shufflevector <8 x i32> %broadcast.splatinsert287, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert264 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat265 = shufflevector <8 x i32> %broadcast.splatinsert264, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert266 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat267 = shufflevector <8 x i32> %broadcast.splatinsert266, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert268 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat269 = shufflevector <8 x i32> %broadcast.splatinsert268, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert218 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat219 = shufflevector <8 x i32> %broadcast.splatinsert218, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert220 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat221 = shufflevector <8 x i32> %broadcast.splatinsert220, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert222 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat223 = shufflevector <8 x i32> %broadcast.splatinsert222, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert224 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat225 = shufflevector <8 x i32> %broadcast.splatinsert224, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert247 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat248 = shufflevector <8 x i32> %broadcast.splatinsert247, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert226 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat227 = shufflevector <8 x i32> %broadcast.splatinsert226, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert228 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat229 = shufflevector <8 x i32> %broadcast.splatinsert228, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert197 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat198 = shufflevector <8 x i32> %broadcast.splatinsert197, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert199 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat200 = shufflevector <8 x i32> %broadcast.splatinsert199, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert201 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat202 = shufflevector <8 x i32> %broadcast.splatinsert201, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert203 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat204 = shufflevector <8 x i32> %broadcast.splatinsert203, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert205 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat206 = shufflevector <8 x i32> %broadcast.splatinsert205, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert207 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat208 = shufflevector <8 x i32> %broadcast.splatinsert207, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert174 = insertelement <8 x i32> poison, i32 %.fr, i64 0
  %broadcast.splat175 = shufflevector <8 x i32> %broadcast.splatinsert174, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert176 = insertelement <8 x i32> poison, i32 %3, i64 0
  %broadcast.splat177 = shufflevector <8 x i32> %broadcast.splatinsert176, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert178 = insertelement <8 x i32> poison, i32 %.fr68, i64 0
  %broadcast.splat179 = shufflevector <8 x i32> %broadcast.splatinsert178, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert180 = insertelement <8 x i32> poison, i32 %6, i64 0
  %broadcast.splat181 = shufflevector <8 x i32> %broadcast.splatinsert180, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert182 = insertelement <8 x i32> poison, i32 %.fr69, i64 0
  %broadcast.splat183 = shufflevector <8 x i32> %broadcast.splatinsert182, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert184 = insertelement <8 x i32> poison, i32 %9, i64 0
  %broadcast.splat185 = shufflevector <8 x i32> %broadcast.splatinsert184, <8 x i32> poison, <8 x i32> zeroinitializer
  %broadcast.splatinsert186 = insertelement <8 x i32> poison, i32 %10, i64 0
  %broadcast.splat187 = shufflevector <8 x i32> %broadcast.splatinsert186, <8 x i32> poison, <8 x i32> zeroinitializer
  br label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us.preheader, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us = phi i64 [ %invar.inc.us, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us ], [ %lo_dim_0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us.preheader ]
  br i1 %shft.chk11, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14

vector.ph504:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11 = phi i64 [ %invar.inc9.us.us12, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14 ]
  br label %vector.body515

vector.body515:                                   ; preds = %vector.body515, %vector.ph504
  %index516 = phi i64 [ 0, %vector.ph504 ], [ %index.next519.2, %vector.body515 ]
  %11 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  %wide.load517 = load <8 x i32>, ptr %11, align 32, !invariant.load !1, !noalias !6
  %12 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  %wide.load518 = load <8 x i32>, ptr %12, align 32, !invariant.load !1, !noalias !6
  %13 = add <8 x i32> %wide.load518, %wide.load517
  %14 = shl <8 x i32> %wide.load518, %broadcast.splat506
  %15 = xor <8 x i32> %14, %13
  %16 = add <8 x i32> %15, %13
  %17 = lshr <8 x i32> %15, %broadcast.splat508
  %18 = select i1 %shft.chk14, <8 x i32> %17, <8 x i32> zeroinitializer
  %19 = xor <8 x i32> %18, %16
  %20 = add <8 x i32> %19, %16
  %21 = shl <8 x i32> %19, %broadcast.splat510
  %22 = select i1 %shft.chk15, <8 x i32> %21, <8 x i32> zeroinitializer
  %23 = lshr <8 x i32> %19, %broadcast.splat512
  %24 = select i1 %shft.chk17, <8 x i32> %23, <8 x i32> zeroinitializer
  %25 = or <8 x i32> %22, %24
  %26 = xor <8 x i32> %25, %20
  %27 = add <8 x i32> %20, %broadcast.splat514
  %28 = add <8 x i32> %27, %26
  %29 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  store <8 x i32> %28, ptr %29, align 32, !alias.scope !6
  %index.next519 = add nuw nsw i64 %index516, 8
  %30 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
  %wide.load517.1 = load <8 x i32>, ptr %30, align 32, !invariant.load !1, !noalias !6
  %31 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
  %wide.load518.1 = load <8 x i32>, ptr %31, align 32, !invariant.load !1, !noalias !6
  %32 = add <8 x i32> %wide.load518.1, %wide.load517.1
  %33 = shl <8 x i32> %wide.load518.1, %broadcast.splat506
  %34 = xor <8 x i32> %33, %32
  %35 = add <8 x i32> %34, %32
  %36 = lshr <8 x i32> %34, %broadcast.splat508
  %37 = select i1 %shft.chk14, <8 x i32> %36, <8 x i32> zeroinitializer
  %38 = xor <8 x i32> %37, %35
  %39 = add <8 x i32> %38, %35
  %40 = shl <8 x i32> %38, %broadcast.splat510
  %41 = select i1 %shft.chk15, <8 x i32> %40, <8 x i32> zeroinitializer
  %42 = lshr <8 x i32> %38, %broadcast.splat512
  %43 = select i1 %shft.chk17, <8 x i32> %42, <8 x i32> zeroinitializer
  %44 = or <8 x i32> %41, %43
  %45 = xor <8 x i32> %44, %39
  %46 = add <8 x i32> %39, %broadcast.splat514
  %47 = add <8 x i32> %46, %45
  %48 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
  store <8 x i32> %47, ptr %48, align 32, !alias.scope !6
  %index.next519.1 = add nuw nsw i64 %index516, 16
  %49 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519.1
  %wide.load517.2 = load <8 x i32>, ptr %49, align 32, !invariant.load !1, !noalias !6
  %50 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519.1
  %wide.load518.2 = load <8 x i32>, ptr %50, align 32, !invariant.load !1, !noalias !6
  %51 = add <8 x i32> %wide.load518.2, %wide.load517.2
  %52 = shl <8 x i32> %wide.load518.2, %broadcast.splat506
  %53 = xor <8 x i32> %52, %51
  %54 = add <8 x i32> %53, %51
  %55 = lshr <8 x i32> %53, %broadcast.splat508
  %56 = select i1 %shft.chk14, <8 x i32> %55, <8 x i32> zeroinitializer
  %57 = xor <8 x i32> %56, %54
  %58 = add <8 x i32> %57, %54
  %59 = shl <8 x i32> %57, %broadcast.splat510
  %60 = select i1 %shft.chk15, <8 x i32> %59, <8 x i32> zeroinitializer
  %61 = lshr <8 x i32> %57, %broadcast.splat512
  %62 = select i1 %shft.chk17, <8 x i32> %61, <8 x i32> zeroinitializer
  %63 = or <8 x i32> %60, %62
  %64 = xor <8 x i32> %63, %58
  %65 = add <8 x i32> %58, %broadcast.splat514
  %66 = add <8 x i32> %65, %64
  %67 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519.1
  store <8 x i32> %66, ptr %67, align 32, !alias.scope !6
  %index.next519.2 = add nuw nsw i64 %index516, 24
  %68 = icmp eq i64 %index.next519.2, 768
  br i1 %68, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split, label %vector.body515, !llvm.loop !9

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split: ; preds = %vector.body515
  %invar.inc9.us.us12 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, 1
  %exitcond94 = icmp eq i64 %invar.inc9.us.us12, 2048
  br i1 %exitcond94, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph504, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us
  br i1 %shft.chk12, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us, label %vector.ph504

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14
  br i1 %shft.chk14, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us, label %vector.ph485

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us
  br i1 %shft.chk15, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us
  br i1 %shft.chk17, label %vector.ph409, label %vector.ph430

vector.ph409:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us = phi i64 [ %invar.inc9.us.us12.us.us.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us ]
  br label %vector.body422

vector.body422:                                   ; preds = %vector.body422, %vector.ph409
  %index423 = phi i64 [ 0, %vector.ph409 ], [ %index.next426.2, %vector.body422 ]
  %69 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  %wide.load424 = load <8 x i32>, ptr %69, align 32, !invariant.load !1, !noalias !6
  %70 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  %wide.load425 = load <8 x i32>, ptr %70, align 32, !invariant.load !1, !noalias !6
  %71 = add <8 x i32> %wide.load425, %wide.load424
  %72 = shl <8 x i32> %wide.load425, %broadcast.splat411
  %73 = xor <8 x i32> %72, %71
  %74 = add <8 x i32> %73, %71
  %75 = shl <8 x i32> %73, %broadcast.splat413
  %76 = lshr <8 x i32> %73, %broadcast.splat415
  %77 = or disjoint <8 x i32> %75, %76
  %78 = xor <8 x i32> %77, %74
  %79 = add <8 x i32> %78, %74
  %80 = shl <8 x i32> %78, %broadcast.splat417
  %81 = lshr <8 x i32> %78, %broadcast.splat419
  %82 = or disjoint <8 x i32> %80, %81
  %83 = xor <8 x i32> %82, %79
  %84 = add <8 x i32> %79, %broadcast.splat421
  %85 = add <8 x i32> %84, %83
  %86 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  store <8 x i32> %85, ptr %86, align 32, !alias.scope !6
  %index.next426 = add nuw nsw i64 %index423, 8
  %87 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  %wide.load424.1 = load <8 x i32>, ptr %87, align 32, !invariant.load !1, !noalias !6
  %88 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  %wide.load425.1 = load <8 x i32>, ptr %88, align 32, !invariant.load !1, !noalias !6
  %89 = add <8 x i32> %wide.load425.1, %wide.load424.1
  %90 = shl <8 x i32> %wide.load425.1, %broadcast.splat411
  %91 = xor <8 x i32> %90, %89
  %92 = add <8 x i32> %91, %89
  %93 = shl <8 x i32> %91, %broadcast.splat413
  %94 = lshr <8 x i32> %91, %broadcast.splat415
  %95 = or disjoint <8 x i32> %93, %94
  %96 = xor <8 x i32> %95, %92
  %97 = add <8 x i32> %96, %92
  %98 = shl <8 x i32> %96, %broadcast.splat417
  %99 = lshr <8 x i32> %96, %broadcast.splat419
  %100 = or disjoint <8 x i32> %98, %99
  %101 = xor <8 x i32> %100, %97
  %102 = add <8 x i32> %97, %broadcast.splat421
  %103 = add <8 x i32> %102, %101
  %104 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  store <8 x i32> %103, ptr %104, align 32, !alias.scope !6
  %index.next426.1 = add nuw nsw i64 %index423, 16
  %105 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426.1
  %wide.load424.2 = load <8 x i32>, ptr %105, align 32, !invariant.load !1, !noalias !6
  %106 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426.1
  %wide.load425.2 = load <8 x i32>, ptr %106, align 32, !invariant.load !1, !noalias !6
  %107 = add <8 x i32> %wide.load425.2, %wide.load424.2
  %108 = shl <8 x i32> %wide.load425.2, %broadcast.splat411
  %109 = xor <8 x i32> %108, %107
  %110 = add <8 x i32> %109, %107
  %111 = shl <8 x i32> %109, %broadcast.splat413
  %112 = lshr <8 x i32> %109, %broadcast.splat415
  %113 = or disjoint <8 x i32> %111, %112
  %114 = xor <8 x i32> %113, %110
  %115 = add <8 x i32> %114, %110
  %116 = shl <8 x i32> %114, %broadcast.splat417
  %117 = lshr <8 x i32> %114, %broadcast.splat419
  %118 = or disjoint <8 x i32> %116, %117
  %119 = xor <8 x i32> %118, %115
  %120 = add <8 x i32> %115, %broadcast.splat421
  %121 = add <8 x i32> %120, %119
  %122 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426.1
  store <8 x i32> %121, ptr %122, align 32, !alias.scope !6
  %index.next426.2 = add nuw nsw i64 %index423, 24
  %123 = icmp eq i64 %index.next426.2, 768
  br i1 %123, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body422, !llvm.loop !14

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us: ; preds = %vector.body422
  %invar.inc9.us.us12.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, 1
  %exitcond104 = icmp eq i64 %invar.inc9.us.us12.us.us.us.us, 2048
  br i1 %exitcond104, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph409, !llvm.loop !12

vector.ph430:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us = phi i64 [ %invar.inc9.us.us12.us.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us ]
  br label %vector.body441

vector.body441:                                   ; preds = %vector.body441, %vector.ph430
  %index442 = phi i64 [ 0, %vector.ph430 ], [ %index.next445.2, %vector.body441 ]
  %124 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  %wide.load443 = load <8 x i32>, ptr %124, align 32, !invariant.load !1, !noalias !6
  %125 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  %wide.load444 = load <8 x i32>, ptr %125, align 32, !invariant.load !1, !noalias !6
  %126 = add <8 x i32> %wide.load444, %wide.load443
  %127 = shl <8 x i32> %wide.load444, %broadcast.splat432
  %128 = xor <8 x i32> %127, %126
  %129 = add <8 x i32> %128, %126
  %130 = shl <8 x i32> %128, %broadcast.splat434
  %131 = lshr <8 x i32> %128, %broadcast.splat436
  %132 = or disjoint <8 x i32> %130, %131
  %133 = xor <8 x i32> %132, %129
  %134 = add <8 x i32> %133, %129
  %135 = shl <8 x i32> %133, %broadcast.splat438
  %136 = xor <8 x i32> %135, %134
  %137 = add <8 x i32> %134, %broadcast.splat440
  %138 = add <8 x i32> %137, %136
  %139 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  store <8 x i32> %138, ptr %139, align 32, !alias.scope !6
  %index.next445 = add nuw nsw i64 %index442, 8
  %140 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  %wide.load443.1 = load <8 x i32>, ptr %140, align 32, !invariant.load !1, !noalias !6
  %141 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  %wide.load444.1 = load <8 x i32>, ptr %141, align 32, !invariant.load !1, !noalias !6
  %142 = add <8 x i32> %wide.load444.1, %wide.load443.1
  %143 = shl <8 x i32> %wide.load444.1, %broadcast.splat432
  %144 = xor <8 x i32> %143, %142
  %145 = add <8 x i32> %144, %142
  %146 = shl <8 x i32> %144, %broadcast.splat434
  %147 = lshr <8 x i32> %144, %broadcast.splat436
  %148 = or disjoint <8 x i32> %146, %147
  %149 = xor <8 x i32> %148, %145
  %150 = add <8 x i32> %149, %145
  %151 = shl <8 x i32> %149, %broadcast.splat438
  %152 = xor <8 x i32> %151, %150
  %153 = add <8 x i32> %150, %broadcast.splat440
  %154 = add <8 x i32> %153, %152
  %155 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  store <8 x i32> %154, ptr %155, align 32, !alias.scope !6
  %index.next445.1 = add nuw nsw i64 %index442, 16
  %156 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445.1
  %wide.load443.2 = load <8 x i32>, ptr %156, align 32, !invariant.load !1, !noalias !6
  %157 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445.1
  %wide.load444.2 = load <8 x i32>, ptr %157, align 32, !invariant.load !1, !noalias !6
  %158 = add <8 x i32> %wide.load444.2, %wide.load443.2
  %159 = shl <8 x i32> %wide.load444.2, %broadcast.splat432
  %160 = xor <8 x i32> %159, %158
  %161 = add <8 x i32> %160, %158
  %162 = shl <8 x i32> %160, %broadcast.splat434
  %163 = lshr <8 x i32> %160, %broadcast.splat436
  %164 = or disjoint <8 x i32> %162, %163
  %165 = xor <8 x i32> %164, %161
  %166 = add <8 x i32> %165, %161
  %167 = shl <8 x i32> %165, %broadcast.splat438
  %168 = xor <8 x i32> %167, %166
  %169 = add <8 x i32> %166, %broadcast.splat440
  %170 = add <8 x i32> %169, %168
  %171 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445.1
  store <8 x i32> %170, ptr %171, align 32, !alias.scope !6
  %index.next445.2 = add nuw nsw i64 %index442, 24
  %172 = icmp eq i64 %index.next445.2, 768
  br i1 %172, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, label %vector.body441, !llvm.loop !15

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body441
  %invar.inc9.us.us12.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, 1
  %exitcond102 = icmp eq i64 %invar.inc9.us.us12.us.us.us, 2048
  br i1 %exitcond102, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph430, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us
  br i1 %shft.chk17, label %vector.ph449, label %vector.ph468

vector.ph449:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47 = phi i64 [ %invar.inc9.us.us12.us.us.us48, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split ]
  br label %vector.body460

vector.body460:                                   ; preds = %vector.body460, %vector.ph449
  %index461 = phi i64 [ 0, %vector.ph449 ], [ %index.next464.2, %vector.body460 ]
  %173 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  %wide.load462 = load <8 x i32>, ptr %173, align 32, !invariant.load !1, !noalias !6
  %174 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  %wide.load463 = load <8 x i32>, ptr %174, align 32, !invariant.load !1, !noalias !6
  %175 = add <8 x i32> %wide.load463, %wide.load462
  %176 = shl <8 x i32> %wide.load463, %broadcast.splat451
  %177 = xor <8 x i32> %176, %175
  %178 = add <8 x i32> %177, %175
  %179 = shl <8 x i32> %177, %broadcast.splat453
  %180 = lshr <8 x i32> %177, %broadcast.splat455
  %181 = or disjoint <8 x i32> %179, %180
  %182 = xor <8 x i32> %181, %178
  %183 = add <8 x i32> %182, %178
  %184 = lshr <8 x i32> %182, %broadcast.splat457
  %185 = xor <8 x i32> %184, %183
  %186 = add <8 x i32> %183, %broadcast.splat459
  %187 = add <8 x i32> %186, %185
  %188 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  store <8 x i32> %187, ptr %188, align 32, !alias.scope !6
  %index.next464 = add nuw nsw i64 %index461, 8
  %189 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  %wide.load462.1 = load <8 x i32>, ptr %189, align 32, !invariant.load !1, !noalias !6
  %190 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  %wide.load463.1 = load <8 x i32>, ptr %190, align 32, !invariant.load !1, !noalias !6
  %191 = add <8 x i32> %wide.load463.1, %wide.load462.1
  %192 = shl <8 x i32> %wide.load463.1, %broadcast.splat451
  %193 = xor <8 x i32> %192, %191
  %194 = add <8 x i32> %193, %191
  %195 = shl <8 x i32> %193, %broadcast.splat453
  %196 = lshr <8 x i32> %193, %broadcast.splat455
  %197 = or disjoint <8 x i32> %195, %196
  %198 = xor <8 x i32> %197, %194
  %199 = add <8 x i32> %198, %194
  %200 = lshr <8 x i32> %198, %broadcast.splat457
  %201 = xor <8 x i32> %200, %199
  %202 = add <8 x i32> %199, %broadcast.splat459
  %203 = add <8 x i32> %202, %201
  %204 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  store <8 x i32> %203, ptr %204, align 32, !alias.scope !6
  %index.next464.1 = add nuw nsw i64 %index461, 16
  %205 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464.1
  %wide.load462.2 = load <8 x i32>, ptr %205, align 32, !invariant.load !1, !noalias !6
  %206 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464.1
  %wide.load463.2 = load <8 x i32>, ptr %206, align 32, !invariant.load !1, !noalias !6
  %207 = add <8 x i32> %wide.load463.2, %wide.load462.2
  %208 = shl <8 x i32> %wide.load463.2, %broadcast.splat451
  %209 = xor <8 x i32> %208, %207
  %210 = add <8 x i32> %209, %207
  %211 = shl <8 x i32> %209, %broadcast.splat453
  %212 = lshr <8 x i32> %209, %broadcast.splat455
  %213 = or disjoint <8 x i32> %211, %212
  %214 = xor <8 x i32> %213, %210
  %215 = add <8 x i32> %214, %210
  %216 = lshr <8 x i32> %214, %broadcast.splat457
  %217 = xor <8 x i32> %216, %215
  %218 = add <8 x i32> %215, %broadcast.splat459
  %219 = add <8 x i32> %218, %217
  %220 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464.1
  store <8 x i32> %219, ptr %220, align 32, !alias.scope !6
  %index.next464.2 = add nuw nsw i64 %index461, 24
  %221 = icmp eq i64 %index.next464.2, 768
  br i1 %221, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us, label %vector.body460, !llvm.loop !16

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us: ; preds = %vector.body460
  %invar.inc9.us.us12.us.us.us48 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, 1
  %exitcond100 = icmp eq i64 %invar.inc9.us.us12.us.us.us48, 2048
  br i1 %exitcond100, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph449, !llvm.loop !12

vector.ph468:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us = phi i64 [ %invar.inc9.us.us12.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split ]
  br label %vector.body477

vector.body477:                                   ; preds = %vector.body477, %vector.ph468
  %index478 = phi i64 [ 0, %vector.ph468 ], [ %index.next481.3, %vector.body477 ]
  %222 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  %wide.load479 = load <8 x i32>, ptr %222, align 64, !invariant.load !1, !noalias !6
  %223 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  %wide.load480 = load <8 x i32>, ptr %223, align 64, !invariant.load !1, !noalias !6
  %224 = add <8 x i32> %wide.load480, %wide.load479
  %225 = shl <8 x i32> %wide.load480, %broadcast.splat470
  %226 = xor <8 x i32> %225, %224
  %227 = add <8 x i32> %226, %224
  %228 = shl <8 x i32> %226, %broadcast.splat472
  %229 = lshr <8 x i32> %226, %broadcast.splat474
  %230 = or disjoint <8 x i32> %228, %229
  %231 = xor <8 x i32> %230, %227
  %232 = add <8 x i32> %231, %227
  %233 = shl <8 x i32> %232, splat (i32 1)
  %234 = add <8 x i32> %broadcast.splat476, %233
  %235 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  store <8 x i32> %234, ptr %235, align 64, !alias.scope !6
  %index.next481 = or disjoint i64 %index478, 8
  %236 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  %wide.load479.1 = load <8 x i32>, ptr %236, align 32, !invariant.load !1, !noalias !6
  %237 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  %wide.load480.1 = load <8 x i32>, ptr %237, align 32, !invariant.load !1, !noalias !6
  %238 = add <8 x i32> %wide.load480.1, %wide.load479.1
  %239 = shl <8 x i32> %wide.load480.1, %broadcast.splat470
  %240 = xor <8 x i32> %239, %238
  %241 = add <8 x i32> %240, %238
  %242 = shl <8 x i32> %240, %broadcast.splat472
  %243 = lshr <8 x i32> %240, %broadcast.splat474
  %244 = or disjoint <8 x i32> %242, %243
  %245 = xor <8 x i32> %244, %241
  %246 = add <8 x i32> %245, %241
  %247 = shl <8 x i32> %246, splat (i32 1)
  %248 = add <8 x i32> %broadcast.splat476, %247
  %249 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  store <8 x i32> %248, ptr %249, align 32, !alias.scope !6
  %index.next481.1 = or disjoint i64 %index478, 16
  %250 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  %wide.load479.2 = load <8 x i32>, ptr %250, align 64, !invariant.load !1, !noalias !6
  %251 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  %wide.load480.2 = load <8 x i32>, ptr %251, align 64, !invariant.load !1, !noalias !6
  %252 = add <8 x i32> %wide.load480.2, %wide.load479.2
  %253 = shl <8 x i32> %wide.load480.2, %broadcast.splat470
  %254 = xor <8 x i32> %253, %252
  %255 = add <8 x i32> %254, %252
  %256 = shl <8 x i32> %254, %broadcast.splat472
  %257 = lshr <8 x i32> %254, %broadcast.splat474
  %258 = or disjoint <8 x i32> %256, %257
  %259 = xor <8 x i32> %258, %255
  %260 = add <8 x i32> %259, %255
  %261 = shl <8 x i32> %260, splat (i32 1)
  %262 = add <8 x i32> %broadcast.splat476, %261
  %263 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  store <8 x i32> %262, ptr %263, align 64, !alias.scope !6
  %index.next481.2 = or disjoint i64 %index478, 24
  %264 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  %wide.load479.3 = load <8 x i32>, ptr %264, align 32, !invariant.load !1, !noalias !6
  %265 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  %wide.load480.3 = load <8 x i32>, ptr %265, align 32, !invariant.load !1, !noalias !6
  %266 = add <8 x i32> %wide.load480.3, %wide.load479.3
  %267 = shl <8 x i32> %wide.load480.3, %broadcast.splat470
  %268 = xor <8 x i32> %267, %266
  %269 = add <8 x i32> %268, %266
  %270 = shl <8 x i32> %268, %broadcast.splat472
  %271 = lshr <8 x i32> %268, %broadcast.splat474
  %272 = or disjoint <8 x i32> %270, %271
  %273 = xor <8 x i32> %272, %269
  %274 = add <8 x i32> %273, %269
  %275 = shl <8 x i32> %274, splat (i32 1)
  %276 = add <8 x i32> %broadcast.splat476, %275
  %277 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  store <8 x i32> %276, ptr %277, align 32, !alias.scope !6
  %index.next481.3 = add nuw nsw i64 %index478, 32
  %278 = icmp eq i64 %index.next481.3, 768
  br i1 %278, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split, label %vector.body477, !llvm.loop !17

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split: ; preds = %vector.body477
  %invar.inc9.us.us12.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, 1
  %exitcond98 = icmp eq i64 %invar.inc9.us.us12.us.us, 2048
  br i1 %exitcond98, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph468, !llvm.loop !12

vector.ph485:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us = phi i64 [ %invar.inc9.us.us12.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us ]
  br label %vector.body496

vector.body496:                                   ; preds = %vector.body496, %vector.ph485
  %index497 = phi i64 [ 0, %vector.ph485 ], [ %index.next500.2, %vector.body496 ]
  %279 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  %wide.load498 = load <8 x i32>, ptr %279, align 32, !invariant.load !1, !noalias !6
  %280 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  %wide.load499 = load <8 x i32>, ptr %280, align 32, !invariant.load !1, !noalias !6
  %281 = add <8 x i32> %wide.load499, %wide.load498
  %282 = shl <8 x i32> %wide.load499, %broadcast.splat487
  %283 = xor <8 x i32> %282, %281
  %284 = add <8 x i32> %283, %281
  %285 = shl <8 x i32> %283, %broadcast.splat489
  %286 = xor <8 x i32> %285, %284
  %287 = add <8 x i32> %286, %284
  %288 = shl <8 x i32> %286, %broadcast.splat491
  %289 = select i1 %shft.chk15, <8 x i32> %288, <8 x i32> zeroinitializer
  %290 = lshr <8 x i32> %286, %broadcast.splat493
  %291 = select i1 %shft.chk17, <8 x i32> %290, <8 x i32> zeroinitializer
  %292 = or <8 x i32> %289, %291
  %293 = xor <8 x i32> %292, %287
  %294 = add <8 x i32> %287, %broadcast.splat495
  %295 = add <8 x i32> %294, %293
  %296 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  store <8 x i32> %295, ptr %296, align 32, !alias.scope !6
  %index.next500 = add nuw nsw i64 %index497, 8
  %297 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  %wide.load498.1 = load <8 x i32>, ptr %297, align 32, !invariant.load !1, !noalias !6
  %298 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  %wide.load499.1 = load <8 x i32>, ptr %298, align 32, !invariant.load !1, !noalias !6
  %299 = add <8 x i32> %wide.load499.1, %wide.load498.1
  %300 = shl <8 x i32> %wide.load499.1, %broadcast.splat487
  %301 = xor <8 x i32> %300, %299
  %302 = add <8 x i32> %301, %299
  %303 = shl <8 x i32> %301, %broadcast.splat489
  %304 = xor <8 x i32> %303, %302
  %305 = add <8 x i32> %304, %302
  %306 = shl <8 x i32> %304, %broadcast.splat491
  %307 = select i1 %shft.chk15, <8 x i32> %306, <8 x i32> zeroinitializer
  %308 = lshr <8 x i32> %304, %broadcast.splat493
  %309 = select i1 %shft.chk17, <8 x i32> %308, <8 x i32> zeroinitializer
  %310 = or <8 x i32> %307, %309
  %311 = xor <8 x i32> %310, %305
  %312 = add <8 x i32> %305, %broadcast.splat495
  %313 = add <8 x i32> %312, %311
  %314 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  store <8 x i32> %313, ptr %314, align 32, !alias.scope !6
  %index.next500.1 = add nuw nsw i64 %index497, 16
  %315 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500.1
  %wide.load498.2 = load <8 x i32>, ptr %315, align 32, !invariant.load !1, !noalias !6
  %316 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500.1
  %wide.load499.2 = load <8 x i32>, ptr %316, align 32, !invariant.load !1, !noalias !6
  %317 = add <8 x i32> %wide.load499.2, %wide.load498.2
  %318 = shl <8 x i32> %wide.load499.2, %broadcast.splat487
  %319 = xor <8 x i32> %318, %317
  %320 = add <8 x i32> %319, %317
  %321 = shl <8 x i32> %319, %broadcast.splat489
  %322 = xor <8 x i32> %321, %320
  %323 = add <8 x i32> %322, %320
  %324 = shl <8 x i32> %322, %broadcast.splat491
  %325 = select i1 %shft.chk15, <8 x i32> %324, <8 x i32> zeroinitializer
  %326 = lshr <8 x i32> %322, %broadcast.splat493
  %327 = select i1 %shft.chk17, <8 x i32> %326, <8 x i32> zeroinitializer
  %328 = or <8 x i32> %325, %327
  %329 = xor <8 x i32> %328, %323
  %330 = add <8 x i32> %323, %broadcast.splat495
  %331 = add <8 x i32> %330, %329
  %332 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500.1
  store <8 x i32> %331, ptr %332, align 32, !alias.scope !6
  %index.next500.2 = add nuw nsw i64 %index497, 24
  %333 = icmp eq i64 %index.next500.2, 768
  br i1 %333, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, label %vector.body496, !llvm.loop !18

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split: ; preds = %vector.body496
  %invar.inc9.us.us12.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, 1
  %exitcond96 = icmp eq i64 %invar.inc9.us.us12.us, 2048
  br i1 %exitcond96, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph485, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %invar.inc.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, 1
  %exitcond124.not = icmp eq i64 %invar.inc.us, %up_dim_0
  br i1 %exitcond124.not, label %return, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us, !llvm.loop !19

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.us
  br i1 %shft.chk12, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19

vector.ph390:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16 = phi i64 [ %invar.inc9.us.us.us17, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19 ]
  br label %vector.body401

vector.body401:                                   ; preds = %vector.body401, %vector.ph390
  %index402 = phi i64 [ 0, %vector.ph390 ], [ %index.next405.2, %vector.body401 ]
  %334 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  %wide.load403 = load <8 x i32>, ptr %334, align 32, !invariant.load !1, !noalias !6
  %335 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  %wide.load404 = load <8 x i32>, ptr %335, align 32, !invariant.load !1, !noalias !6
  %336 = add <8 x i32> %wide.load404, %wide.load403
  %337 = shl <8 x i32> %wide.load404, %broadcast.splat392
  %338 = lshr <8 x i32> %wide.load404, %broadcast.splat394
  %339 = or disjoint <8 x i32> %338, %337
  %340 = xor <8 x i32> %339, %336
  %341 = add <8 x i32> %340, %336
  %342 = shl <8 x i32> %341, splat (i32 1)
  %343 = shl <8 x i32> %341, %broadcast.splat396
  %344 = select i1 %shft.chk15, <8 x i32> %343, <8 x i32> zeroinitializer
  %345 = lshr <8 x i32> %341, %broadcast.splat398
  %346 = select i1 %shft.chk17, <8 x i32> %345, <8 x i32> zeroinitializer
  %347 = or <8 x i32> %344, %346
  %348 = xor <8 x i32> %347, %342
  %349 = add <8 x i32> %342, %broadcast.splat400
  %350 = add <8 x i32> %349, %348
  %351 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  store <8 x i32> %350, ptr %351, align 32, !alias.scope !6
  %index.next405 = add nuw nsw i64 %index402, 8
  %352 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  %wide.load403.1 = load <8 x i32>, ptr %352, align 32, !invariant.load !1, !noalias !6
  %353 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  %wide.load404.1 = load <8 x i32>, ptr %353, align 32, !invariant.load !1, !noalias !6
  %354 = add <8 x i32> %wide.load404.1, %wide.load403.1
  %355 = shl <8 x i32> %wide.load404.1, %broadcast.splat392
  %356 = lshr <8 x i32> %wide.load404.1, %broadcast.splat394
  %357 = or disjoint <8 x i32> %356, %355
  %358 = xor <8 x i32> %357, %354
  %359 = add <8 x i32> %358, %354
  %360 = shl <8 x i32> %359, splat (i32 1)
  %361 = shl <8 x i32> %359, %broadcast.splat396
  %362 = select i1 %shft.chk15, <8 x i32> %361, <8 x i32> zeroinitializer
  %363 = lshr <8 x i32> %359, %broadcast.splat398
  %364 = select i1 %shft.chk17, <8 x i32> %363, <8 x i32> zeroinitializer
  %365 = or <8 x i32> %362, %364
  %366 = xor <8 x i32> %365, %360
  %367 = add <8 x i32> %360, %broadcast.splat400
  %368 = add <8 x i32> %367, %366
  %369 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  store <8 x i32> %368, ptr %369, align 32, !alias.scope !6
  %index.next405.1 = add nuw nsw i64 %index402, 16
  %370 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405.1
  %wide.load403.2 = load <8 x i32>, ptr %370, align 32, !invariant.load !1, !noalias !6
  %371 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405.1
  %wide.load404.2 = load <8 x i32>, ptr %371, align 32, !invariant.load !1, !noalias !6
  %372 = add <8 x i32> %wide.load404.2, %wide.load403.2
  %373 = shl <8 x i32> %wide.load404.2, %broadcast.splat392
  %374 = lshr <8 x i32> %wide.load404.2, %broadcast.splat394
  %375 = or disjoint <8 x i32> %374, %373
  %376 = xor <8 x i32> %375, %372
  %377 = add <8 x i32> %376, %372
  %378 = shl <8 x i32> %377, splat (i32 1)
  %379 = shl <8 x i32> %377, %broadcast.splat396
  %380 = select i1 %shft.chk15, <8 x i32> %379, <8 x i32> zeroinitializer
  %381 = lshr <8 x i32> %377, %broadcast.splat398
  %382 = select i1 %shft.chk17, <8 x i32> %381, <8 x i32> zeroinitializer
  %383 = or <8 x i32> %380, %382
  %384 = xor <8 x i32> %383, %378
  %385 = add <8 x i32> %378, %broadcast.splat400
  %386 = add <8 x i32> %385, %384
  %387 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405.1
  store <8 x i32> %386, ptr %387, align 32, !alias.scope !6
  %index.next405.2 = add nuw nsw i64 %index402, 24
  %388 = icmp eq i64 %index.next405.2, 768
  br i1 %388, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split, label %vector.body401, !llvm.loop !20

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split: ; preds = %vector.body401
  %invar.inc9.us.us.us17 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, 1
  %exitcond106 = icmp eq i64 %invar.inc9.us.us.us17, 2048
  br i1 %exitcond106, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph390, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk14, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, label %vector.ph390

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19
  br i1 %shft.chk15, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us = phi i64 [ %invar.inc9.us.us.us17.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us ]
  br i1 %shft.chk17, label %vector.body327, label %vector.body346

vector.body346:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, %vector.body346
  %index347 = phi i64 [ %index.next350.2, %vector.body346 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us ]
  %389 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  %wide.load348 = load <8 x i32>, ptr %389, align 32, !invariant.load !1, !noalias !6
  %390 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  %wide.load349 = load <8 x i32>, ptr %390, align 32, !invariant.load !1, !noalias !6
  %391 = add <8 x i32> %wide.load349, %wide.load348
  %392 = shl <8 x i32> %wide.load349, %broadcast.splat316
  %393 = lshr <8 x i32> %wide.load349, %broadcast.splat318
  %394 = or disjoint <8 x i32> %393, %392
  %395 = xor <8 x i32> %394, %391
  %396 = add <8 x i32> %395, %391
  %397 = lshr <8 x i32> %395, %broadcast.splat320
  %398 = xor <8 x i32> %397, %396
  %399 = add <8 x i32> %398, %396
  %400 = shl <8 x i32> %398, %broadcast.splat322
  %401 = xor <8 x i32> %400, %399
  %402 = add <8 x i32> %399, %broadcast.splat345
  %403 = add <8 x i32> %402, %401
  %404 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  store <8 x i32> %403, ptr %404, align 32, !alias.scope !6
  %index.next350 = add nuw nsw i64 %index347, 8
  %405 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  %wide.load348.1 = load <8 x i32>, ptr %405, align 32, !invariant.load !1, !noalias !6
  %406 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  %wide.load349.1 = load <8 x i32>, ptr %406, align 32, !invariant.load !1, !noalias !6
  %407 = add <8 x i32> %wide.load349.1, %wide.load348.1
  %408 = shl <8 x i32> %wide.load349.1, %broadcast.splat316
  %409 = lshr <8 x i32> %wide.load349.1, %broadcast.splat318
  %410 = or disjoint <8 x i32> %409, %408
  %411 = xor <8 x i32> %410, %407
  %412 = add <8 x i32> %411, %407
  %413 = lshr <8 x i32> %411, %broadcast.splat320
  %414 = xor <8 x i32> %413, %412
  %415 = add <8 x i32> %414, %412
  %416 = shl <8 x i32> %414, %broadcast.splat322
  %417 = xor <8 x i32> %416, %415
  %418 = add <8 x i32> %415, %broadcast.splat345
  %419 = add <8 x i32> %418, %417
  %420 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  store <8 x i32> %419, ptr %420, align 32, !alias.scope !6
  %index.next350.1 = add nuw nsw i64 %index347, 16
  %421 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350.1
  %wide.load348.2 = load <8 x i32>, ptr %421, align 32, !invariant.load !1, !noalias !6
  %422 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350.1
  %wide.load349.2 = load <8 x i32>, ptr %422, align 32, !invariant.load !1, !noalias !6
  %423 = add <8 x i32> %wide.load349.2, %wide.load348.2
  %424 = shl <8 x i32> %wide.load349.2, %broadcast.splat316
  %425 = lshr <8 x i32> %wide.load349.2, %broadcast.splat318
  %426 = or disjoint <8 x i32> %425, %424
  %427 = xor <8 x i32> %426, %423
  %428 = add <8 x i32> %427, %423
  %429 = lshr <8 x i32> %427, %broadcast.splat320
  %430 = xor <8 x i32> %429, %428
  %431 = add <8 x i32> %430, %428
  %432 = shl <8 x i32> %430, %broadcast.splat322
  %433 = xor <8 x i32> %432, %431
  %434 = add <8 x i32> %431, %broadcast.splat345
  %435 = add <8 x i32> %434, %433
  %436 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350.1
  store <8 x i32> %435, ptr %436, align 32, !alias.scope !6
  %index.next350.2 = add nuw nsw i64 %index347, 24
  %437 = icmp eq i64 %index.next350.2, 768
  br i1 %437, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us, label %vector.body346, !llvm.loop !21

vector.body327:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, %vector.body327
  %index328 = phi i64 [ %index.next331.2, %vector.body327 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us ]
  %438 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  %wide.load329 = load <8 x i32>, ptr %438, align 32, !invariant.load !1, !noalias !6
  %439 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  %wide.load330 = load <8 x i32>, ptr %439, align 32, !invariant.load !1, !noalias !6
  %440 = add <8 x i32> %wide.load330, %wide.load329
  %441 = shl <8 x i32> %wide.load330, %broadcast.splat316
  %442 = lshr <8 x i32> %wide.load330, %broadcast.splat318
  %443 = or disjoint <8 x i32> %442, %441
  %444 = xor <8 x i32> %443, %440
  %445 = add <8 x i32> %444, %440
  %446 = lshr <8 x i32> %444, %broadcast.splat320
  %447 = xor <8 x i32> %446, %445
  %448 = add <8 x i32> %447, %445
  %449 = shl <8 x i32> %447, %broadcast.splat322
  %450 = lshr <8 x i32> %447, %broadcast.splat324
  %451 = or disjoint <8 x i32> %449, %450
  %452 = xor <8 x i32> %451, %448
  %453 = add <8 x i32> %448, %broadcast.splat326
  %454 = add <8 x i32> %453, %452
  %455 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  store <8 x i32> %454, ptr %455, align 32, !alias.scope !6
  %index.next331 = add nuw nsw i64 %index328, 8
  %456 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  %wide.load329.1 = load <8 x i32>, ptr %456, align 32, !invariant.load !1, !noalias !6
  %457 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  %wide.load330.1 = load <8 x i32>, ptr %457, align 32, !invariant.load !1, !noalias !6
  %458 = add <8 x i32> %wide.load330.1, %wide.load329.1
  %459 = shl <8 x i32> %wide.load330.1, %broadcast.splat316
  %460 = lshr <8 x i32> %wide.load330.1, %broadcast.splat318
  %461 = or disjoint <8 x i32> %460, %459
  %462 = xor <8 x i32> %461, %458
  %463 = add <8 x i32> %462, %458
  %464 = lshr <8 x i32> %462, %broadcast.splat320
  %465 = xor <8 x i32> %464, %463
  %466 = add <8 x i32> %465, %463
  %467 = shl <8 x i32> %465, %broadcast.splat322
  %468 = lshr <8 x i32> %465, %broadcast.splat324
  %469 = or disjoint <8 x i32> %467, %468
  %470 = xor <8 x i32> %469, %466
  %471 = add <8 x i32> %466, %broadcast.splat326
  %472 = add <8 x i32> %471, %470
  %473 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  store <8 x i32> %472, ptr %473, align 32, !alias.scope !6
  %index.next331.1 = add nuw nsw i64 %index328, 16
  %474 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331.1
  %wide.load329.2 = load <8 x i32>, ptr %474, align 32, !invariant.load !1, !noalias !6
  %475 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331.1
  %wide.load330.2 = load <8 x i32>, ptr %475, align 32, !invariant.load !1, !noalias !6
  %476 = add <8 x i32> %wide.load330.2, %wide.load329.2
  %477 = shl <8 x i32> %wide.load330.2, %broadcast.splat316
  %478 = lshr <8 x i32> %wide.load330.2, %broadcast.splat318
  %479 = or disjoint <8 x i32> %478, %477
  %480 = xor <8 x i32> %479, %476
  %481 = add <8 x i32> %480, %476
  %482 = lshr <8 x i32> %480, %broadcast.splat320
  %483 = xor <8 x i32> %482, %481
  %484 = add <8 x i32> %483, %481
  %485 = shl <8 x i32> %483, %broadcast.splat322
  %486 = lshr <8 x i32> %483, %broadcast.splat324
  %487 = or disjoint <8 x i32> %485, %486
  %488 = xor <8 x i32> %487, %484
  %489 = add <8 x i32> %484, %broadcast.splat326
  %490 = add <8 x i32> %489, %488
  %491 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331.1
  store <8 x i32> %490, ptr %491, align 32, !alias.scope !6
  %index.next331.2 = add nuw nsw i64 %index328, 24
  %492 = icmp eq i64 %index.next331.2, 768
  br i1 %492, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us, label %vector.body327, !llvm.loop !22

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us: ; preds = %vector.body346, %vector.body327
  %invar.inc9.us.us.us17.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, 1
  %exitcond112 = icmp eq i64 %invar.inc9.us.us.us17.us.us, 2048
  br i1 %exitcond112, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us = phi i64 [ %invar.inc9.us.us.us17.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us ]
  br i1 %shft.chk17, label %vector.body365, label %vector.body382

vector.body382:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, %vector.body382
  %index383 = phi i64 [ %index.next386.3, %vector.body382 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us ]
  %493 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  %wide.load384 = load <8 x i32>, ptr %493, align 64, !invariant.load !1, !noalias !6
  %494 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  %wide.load385 = load <8 x i32>, ptr %494, align 64, !invariant.load !1, !noalias !6
  %495 = add <8 x i32> %wide.load385, %wide.load384
  %496 = shl <8 x i32> %wide.load385, %broadcast.splat356
  %497 = lshr <8 x i32> %wide.load385, %broadcast.splat358
  %498 = or disjoint <8 x i32> %497, %496
  %499 = xor <8 x i32> %498, %495
  %500 = add <8 x i32> %499, %495
  %501 = lshr <8 x i32> %499, %broadcast.splat360
  %502 = xor <8 x i32> %501, %500
  %503 = add <8 x i32> %502, %500
  %504 = shl <8 x i32> %503, splat (i32 1)
  %505 = add <8 x i32> %broadcast.splat381, %504
  %506 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  store <8 x i32> %505, ptr %506, align 64, !alias.scope !6
  %index.next386 = or disjoint i64 %index383, 8
  %507 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  %wide.load384.1 = load <8 x i32>, ptr %507, align 32, !invariant.load !1, !noalias !6
  %508 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  %wide.load385.1 = load <8 x i32>, ptr %508, align 32, !invariant.load !1, !noalias !6
  %509 = add <8 x i32> %wide.load385.1, %wide.load384.1
  %510 = shl <8 x i32> %wide.load385.1, %broadcast.splat356
  %511 = lshr <8 x i32> %wide.load385.1, %broadcast.splat358
  %512 = or disjoint <8 x i32> %511, %510
  %513 = xor <8 x i32> %512, %509
  %514 = add <8 x i32> %513, %509
  %515 = lshr <8 x i32> %513, %broadcast.splat360
  %516 = xor <8 x i32> %515, %514
  %517 = add <8 x i32> %516, %514
  %518 = shl <8 x i32> %517, splat (i32 1)
  %519 = add <8 x i32> %broadcast.splat381, %518
  %520 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  store <8 x i32> %519, ptr %520, align 32, !alias.scope !6
  %index.next386.1 = or disjoint i64 %index383, 16
  %521 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  %wide.load384.2 = load <8 x i32>, ptr %521, align 64, !invariant.load !1, !noalias !6
  %522 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  %wide.load385.2 = load <8 x i32>, ptr %522, align 64, !invariant.load !1, !noalias !6
  %523 = add <8 x i32> %wide.load385.2, %wide.load384.2
  %524 = shl <8 x i32> %wide.load385.2, %broadcast.splat356
  %525 = lshr <8 x i32> %wide.load385.2, %broadcast.splat358
  %526 = or disjoint <8 x i32> %525, %524
  %527 = xor <8 x i32> %526, %523
  %528 = add <8 x i32> %527, %523
  %529 = lshr <8 x i32> %527, %broadcast.splat360
  %530 = xor <8 x i32> %529, %528
  %531 = add <8 x i32> %530, %528
  %532 = shl <8 x i32> %531, splat (i32 1)
  %533 = add <8 x i32> %broadcast.splat381, %532
  %534 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  store <8 x i32> %533, ptr %534, align 64, !alias.scope !6
  %index.next386.2 = or disjoint i64 %index383, 24
  %535 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  %wide.load384.3 = load <8 x i32>, ptr %535, align 32, !invariant.load !1, !noalias !6
  %536 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  %wide.load385.3 = load <8 x i32>, ptr %536, align 32, !invariant.load !1, !noalias !6
  %537 = add <8 x i32> %wide.load385.3, %wide.load384.3
  %538 = shl <8 x i32> %wide.load385.3, %broadcast.splat356
  %539 = lshr <8 x i32> %wide.load385.3, %broadcast.splat358
  %540 = or disjoint <8 x i32> %539, %538
  %541 = xor <8 x i32> %540, %537
  %542 = add <8 x i32> %541, %537
  %543 = lshr <8 x i32> %541, %broadcast.splat360
  %544 = xor <8 x i32> %543, %542
  %545 = add <8 x i32> %544, %542
  %546 = shl <8 x i32> %545, splat (i32 1)
  %547 = add <8 x i32> %broadcast.splat381, %546
  %548 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  store <8 x i32> %547, ptr %548, align 32, !alias.scope !6
  %index.next386.3 = add nuw nsw i64 %index383, 32
  %549 = icmp eq i64 %index.next386.3, 768
  br i1 %549, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split, label %vector.body382, !llvm.loop !23

vector.body365:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, %vector.body365
  %index366 = phi i64 [ %index.next369.2, %vector.body365 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us ]
  %550 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  %wide.load367 = load <8 x i32>, ptr %550, align 32, !invariant.load !1, !noalias !6
  %551 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  %wide.load368 = load <8 x i32>, ptr %551, align 32, !invariant.load !1, !noalias !6
  %552 = add <8 x i32> %wide.load368, %wide.load367
  %553 = shl <8 x i32> %wide.load368, %broadcast.splat356
  %554 = lshr <8 x i32> %wide.load368, %broadcast.splat358
  %555 = or disjoint <8 x i32> %554, %553
  %556 = xor <8 x i32> %555, %552
  %557 = add <8 x i32> %556, %552
  %558 = lshr <8 x i32> %556, %broadcast.splat360
  %559 = xor <8 x i32> %558, %557
  %560 = add <8 x i32> %559, %557
  %561 = lshr <8 x i32> %559, %broadcast.splat362
  %562 = xor <8 x i32> %561, %560
  %563 = add <8 x i32> %560, %broadcast.splat364
  %564 = add <8 x i32> %563, %562
  %565 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  store <8 x i32> %564, ptr %565, align 32, !alias.scope !6
  %index.next369 = add nuw nsw i64 %index366, 8
  %566 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  %wide.load367.1 = load <8 x i32>, ptr %566, align 32, !invariant.load !1, !noalias !6
  %567 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  %wide.load368.1 = load <8 x i32>, ptr %567, align 32, !invariant.load !1, !noalias !6
  %568 = add <8 x i32> %wide.load368.1, %wide.load367.1
  %569 = shl <8 x i32> %wide.load368.1, %broadcast.splat356
  %570 = lshr <8 x i32> %wide.load368.1, %broadcast.splat358
  %571 = or disjoint <8 x i32> %570, %569
  %572 = xor <8 x i32> %571, %568
  %573 = add <8 x i32> %572, %568
  %574 = lshr <8 x i32> %572, %broadcast.splat360
  %575 = xor <8 x i32> %574, %573
  %576 = add <8 x i32> %575, %573
  %577 = lshr <8 x i32> %575, %broadcast.splat362
  %578 = xor <8 x i32> %577, %576
  %579 = add <8 x i32> %576, %broadcast.splat364
  %580 = add <8 x i32> %579, %578
  %581 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  store <8 x i32> %580, ptr %581, align 32, !alias.scope !6
  %index.next369.1 = add nuw nsw i64 %index366, 16
  %582 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369.1
  %wide.load367.2 = load <8 x i32>, ptr %582, align 32, !invariant.load !1, !noalias !6
  %583 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369.1
  %wide.load368.2 = load <8 x i32>, ptr %583, align 32, !invariant.load !1, !noalias !6
  %584 = add <8 x i32> %wide.load368.2, %wide.load367.2
  %585 = shl <8 x i32> %wide.load368.2, %broadcast.splat356
  %586 = lshr <8 x i32> %wide.load368.2, %broadcast.splat358
  %587 = or disjoint <8 x i32> %586, %585
  %588 = xor <8 x i32> %587, %584
  %589 = add <8 x i32> %588, %584
  %590 = lshr <8 x i32> %588, %broadcast.splat360
  %591 = xor <8 x i32> %590, %589
  %592 = add <8 x i32> %591, %589
  %593 = lshr <8 x i32> %591, %broadcast.splat362
  %594 = xor <8 x i32> %593, %592
  %595 = add <8 x i32> %592, %broadcast.splat364
  %596 = add <8 x i32> %595, %594
  %597 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369.1
  store <8 x i32> %596, ptr %597, align 32, !alias.scope !6
  %index.next369.2 = add nuw nsw i64 %index366, 24
  %598 = icmp eq i64 %index.next369.2, 768
  br i1 %598, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split, label %vector.body365, !llvm.loop !24

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split: ; preds = %vector.body382, %vector.body365
  %invar.inc9.us.us.us17.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, 1
  %exitcond109 = icmp eq i64 %invar.inc9.us.us.us17.us, 2048
  br i1 %exitcond109, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk14, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21 = phi i64 [ %invar.inc9.us.us.us.us22, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us ]
  br i1 %shft.chk15, label %vector.body270, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split

vector.body270:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20, %vector.body270
  %index271 = phi i64 [ %index.next274.2, %vector.body270 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20 ]
  %599 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  %wide.load272 = load <8 x i32>, ptr %599, align 32, !invariant.load !1, !noalias !6
  %600 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  %wide.load273 = load <8 x i32>, ptr %600, align 32, !invariant.load !1, !noalias !6
  %601 = add <8 x i32> %wide.load273, %wide.load272
  %602 = shl <8 x i32> %wide.load273, %broadcast.splat259
  %603 = lshr <8 x i32> %wide.load273, %broadcast.splat261
  %604 = or disjoint <8 x i32> %603, %602
  %605 = xor <8 x i32> %604, %601
  %606 = add <8 x i32> %605, %601
  %607 = shl <8 x i32> %605, %broadcast.splat263
  %608 = xor <8 x i32> %607, %606
  %609 = add <8 x i32> %608, %606
  %610 = shl <8 x i32> %608, %broadcast.splat265
  %611 = lshr <8 x i32> %608, %broadcast.splat267
  %612 = select i1 %shft.chk17, <8 x i32> %611, <8 x i32> zeroinitializer
  %613 = or <8 x i32> %610, %612
  %614 = xor <8 x i32> %613, %609
  %615 = add <8 x i32> %609, %broadcast.splat269
  %616 = add <8 x i32> %615, %614
  %617 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  store <8 x i32> %616, ptr %617, align 32, !alias.scope !6
  %index.next274 = add nuw nsw i64 %index271, 8
  %618 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  %wide.load272.1 = load <8 x i32>, ptr %618, align 32, !invariant.load !1, !noalias !6
  %619 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  %wide.load273.1 = load <8 x i32>, ptr %619, align 32, !invariant.load !1, !noalias !6
  %620 = add <8 x i32> %wide.load273.1, %wide.load272.1
  %621 = shl <8 x i32> %wide.load273.1, %broadcast.splat259
  %622 = lshr <8 x i32> %wide.load273.1, %broadcast.splat261
  %623 = or disjoint <8 x i32> %622, %621
  %624 = xor <8 x i32> %623, %620
  %625 = add <8 x i32> %624, %620
  %626 = shl <8 x i32> %624, %broadcast.splat263
  %627 = xor <8 x i32> %626, %625
  %628 = add <8 x i32> %627, %625
  %629 = shl <8 x i32> %627, %broadcast.splat265
  %630 = lshr <8 x i32> %627, %broadcast.splat267
  %631 = select i1 %shft.chk17, <8 x i32> %630, <8 x i32> zeroinitializer
  %632 = or <8 x i32> %629, %631
  %633 = xor <8 x i32> %632, %628
  %634 = add <8 x i32> %628, %broadcast.splat269
  %635 = add <8 x i32> %634, %633
  %636 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  store <8 x i32> %635, ptr %636, align 32, !alias.scope !6
  %index.next274.1 = add nuw nsw i64 %index271, 16
  %637 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274.1
  %wide.load272.2 = load <8 x i32>, ptr %637, align 32, !invariant.load !1, !noalias !6
  %638 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274.1
  %wide.load273.2 = load <8 x i32>, ptr %638, align 32, !invariant.load !1, !noalias !6
  %639 = add <8 x i32> %wide.load273.2, %wide.load272.2
  %640 = shl <8 x i32> %wide.load273.2, %broadcast.splat259
  %641 = lshr <8 x i32> %wide.load273.2, %broadcast.splat261
  %642 = or disjoint <8 x i32> %641, %640
  %643 = xor <8 x i32> %642, %639
  %644 = add <8 x i32> %643, %639
  %645 = shl <8 x i32> %643, %broadcast.splat263
  %646 = xor <8 x i32> %645, %644
  %647 = add <8 x i32> %646, %644
  %648 = shl <8 x i32> %646, %broadcast.splat265
  %649 = lshr <8 x i32> %646, %broadcast.splat267
  %650 = select i1 %shft.chk17, <8 x i32> %649, <8 x i32> zeroinitializer
  %651 = or <8 x i32> %648, %650
  %652 = xor <8 x i32> %651, %647
  %653 = add <8 x i32> %647, %broadcast.splat269
  %654 = add <8 x i32> %653, %652
  %655 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274.1
  store <8 x i32> %654, ptr %655, align 32, !alias.scope !6
  %index.next274.2 = add nuw nsw i64 %index271, 24
  %656 = icmp eq i64 %index.next274.2, 768
  br i1 %656, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body270, !llvm.loop !25

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20
  br i1 %shft.chk17, label %vector.body289, label %vector.body306

vector.body306:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split, %vector.body306
  %index307 = phi i64 [ %index.next310.3, %vector.body306 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split ]
  %657 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  %wide.load308 = load <8 x i32>, ptr %657, align 64, !invariant.load !1, !noalias !6
  %658 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  %wide.load309 = load <8 x i32>, ptr %658, align 64, !invariant.load !1, !noalias !6
  %659 = add <8 x i32> %wide.load309, %wide.load308
  %660 = shl <8 x i32> %wide.load309, %broadcast.splat259
  %661 = lshr <8 x i32> %wide.load309, %broadcast.splat261
  %662 = or disjoint <8 x i32> %661, %660
  %663 = xor <8 x i32> %662, %659
  %664 = add <8 x i32> %663, %659
  %665 = shl <8 x i32> %663, %broadcast.splat263
  %666 = xor <8 x i32> %665, %664
  %667 = add <8 x i32> %666, %664
  %668 = shl <8 x i32> %667, splat (i32 1)
  %669 = add <8 x i32> %broadcast.splat305, %668
  %670 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  store <8 x i32> %669, ptr %670, align 64, !alias.scope !6
  %index.next310 = or disjoint i64 %index307, 8
  %671 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  %wide.load308.1 = load <8 x i32>, ptr %671, align 32, !invariant.load !1, !noalias !6
  %672 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  %wide.load309.1 = load <8 x i32>, ptr %672, align 32, !invariant.load !1, !noalias !6
  %673 = add <8 x i32> %wide.load309.1, %wide.load308.1
  %674 = shl <8 x i32> %wide.load309.1, %broadcast.splat259
  %675 = lshr <8 x i32> %wide.load309.1, %broadcast.splat261
  %676 = or disjoint <8 x i32> %675, %674
  %677 = xor <8 x i32> %676, %673
  %678 = add <8 x i32> %677, %673
  %679 = shl <8 x i32> %677, %broadcast.splat263
  %680 = xor <8 x i32> %679, %678
  %681 = add <8 x i32> %680, %678
  %682 = shl <8 x i32> %681, splat (i32 1)
  %683 = add <8 x i32> %broadcast.splat305, %682
  %684 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  store <8 x i32> %683, ptr %684, align 32, !alias.scope !6
  %index.next310.1 = or disjoint i64 %index307, 16
  %685 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  %wide.load308.2 = load <8 x i32>, ptr %685, align 64, !invariant.load !1, !noalias !6
  %686 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  %wide.load309.2 = load <8 x i32>, ptr %686, align 64, !invariant.load !1, !noalias !6
  %687 = add <8 x i32> %wide.load309.2, %wide.load308.2
  %688 = shl <8 x i32> %wide.load309.2, %broadcast.splat259
  %689 = lshr <8 x i32> %wide.load309.2, %broadcast.splat261
  %690 = or disjoint <8 x i32> %689, %688
  %691 = xor <8 x i32> %690, %687
  %692 = add <8 x i32> %691, %687
  %693 = shl <8 x i32> %691, %broadcast.splat263
  %694 = xor <8 x i32> %693, %692
  %695 = add <8 x i32> %694, %692
  %696 = shl <8 x i32> %695, splat (i32 1)
  %697 = add <8 x i32> %broadcast.splat305, %696
  %698 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  store <8 x i32> %697, ptr %698, align 64, !alias.scope !6
  %index.next310.2 = or disjoint i64 %index307, 24
  %699 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  %wide.load308.3 = load <8 x i32>, ptr %699, align 32, !invariant.load !1, !noalias !6
  %700 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  %wide.load309.3 = load <8 x i32>, ptr %700, align 32, !invariant.load !1, !noalias !6
  %701 = add <8 x i32> %wide.load309.3, %wide.load308.3
  %702 = shl <8 x i32> %wide.load309.3, %broadcast.splat259
  %703 = lshr <8 x i32> %wide.load309.3, %broadcast.splat261
  %704 = or disjoint <8 x i32> %703, %702
  %705 = xor <8 x i32> %704, %701
  %706 = add <8 x i32> %705, %701
  %707 = shl <8 x i32> %705, %broadcast.splat263
  %708 = xor <8 x i32> %707, %706
  %709 = add <8 x i32> %708, %706
  %710 = shl <8 x i32> %709, splat (i32 1)
  %711 = add <8 x i32> %broadcast.splat305, %710
  %712 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  store <8 x i32> %711, ptr %712, align 32, !alias.scope !6
  %index.next310.3 = add nuw nsw i64 %index307, 32
  %713 = icmp eq i64 %index.next310.3, 768
  br i1 %713, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body306, !llvm.loop !26

vector.body289:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split, %vector.body289
  %index290 = phi i64 [ %index.next293.2, %vector.body289 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split ]
  %714 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  %wide.load291 = load <8 x i32>, ptr %714, align 32, !invariant.load !1, !noalias !6
  %715 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  %wide.load292 = load <8 x i32>, ptr %715, align 32, !invariant.load !1, !noalias !6
  %716 = add <8 x i32> %wide.load292, %wide.load291
  %717 = shl <8 x i32> %wide.load292, %broadcast.splat259
  %718 = lshr <8 x i32> %wide.load292, %broadcast.splat261
  %719 = or disjoint <8 x i32> %718, %717
  %720 = xor <8 x i32> %719, %716
  %721 = add <8 x i32> %720, %716
  %722 = shl <8 x i32> %720, %broadcast.splat263
  %723 = xor <8 x i32> %722, %721
  %724 = add <8 x i32> %723, %721
  %725 = lshr <8 x i32> %723, %broadcast.splat286
  %726 = xor <8 x i32> %725, %724
  %727 = add <8 x i32> %724, %broadcast.splat288
  %728 = add <8 x i32> %727, %726
  %729 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  store <8 x i32> %728, ptr %729, align 32, !alias.scope !6
  %index.next293 = add nuw nsw i64 %index290, 8
  %730 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  %wide.load291.1 = load <8 x i32>, ptr %730, align 32, !invariant.load !1, !noalias !6
  %731 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  %wide.load292.1 = load <8 x i32>, ptr %731, align 32, !invariant.load !1, !noalias !6
  %732 = add <8 x i32> %wide.load292.1, %wide.load291.1
  %733 = shl <8 x i32> %wide.load292.1, %broadcast.splat259
  %734 = lshr <8 x i32> %wide.load292.1, %broadcast.splat261
  %735 = or disjoint <8 x i32> %734, %733
  %736 = xor <8 x i32> %735, %732
  %737 = add <8 x i32> %736, %732
  %738 = shl <8 x i32> %736, %broadcast.splat263
  %739 = xor <8 x i32> %738, %737
  %740 = add <8 x i32> %739, %737
  %741 = lshr <8 x i32> %739, %broadcast.splat286
  %742 = xor <8 x i32> %741, %740
  %743 = add <8 x i32> %740, %broadcast.splat288
  %744 = add <8 x i32> %743, %742
  %745 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  store <8 x i32> %744, ptr %745, align 32, !alias.scope !6
  %index.next293.1 = add nuw nsw i64 %index290, 16
  %746 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293.1
  %wide.load291.2 = load <8 x i32>, ptr %746, align 32, !invariant.load !1, !noalias !6
  %747 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293.1
  %wide.load292.2 = load <8 x i32>, ptr %747, align 32, !invariant.load !1, !noalias !6
  %748 = add <8 x i32> %wide.load292.2, %wide.load291.2
  %749 = shl <8 x i32> %wide.load292.2, %broadcast.splat259
  %750 = lshr <8 x i32> %wide.load292.2, %broadcast.splat261
  %751 = or disjoint <8 x i32> %750, %749
  %752 = xor <8 x i32> %751, %748
  %753 = add <8 x i32> %752, %748
  %754 = shl <8 x i32> %752, %broadcast.splat263
  %755 = xor <8 x i32> %754, %753
  %756 = add <8 x i32> %755, %753
  %757 = lshr <8 x i32> %755, %broadcast.splat286
  %758 = xor <8 x i32> %757, %756
  %759 = add <8 x i32> %756, %broadcast.splat288
  %760 = add <8 x i32> %759, %758
  %761 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293.1
  store <8 x i32> %760, ptr %761, align 32, !alias.scope !6
  %index.next293.2 = add nuw nsw i64 %index290, 24
  %762 = icmp eq i64 %index.next293.2, 768
  br i1 %762, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body289, !llvm.loop !27

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body306, %vector.body289, %vector.body270
  %invar.inc9.us.us.us.us22 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, 1
  %exitcond116 = icmp eq i64 %invar.inc9.us.us.us.us22, 2048
  br i1 %exitcond116, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us
  br i1 %shft.chk15, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26 = phi i64 [ %invar.inc9.us.us.us.us.us27, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk17, label %vector.body230, label %vector.body249

vector.body249:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, %vector.body249
  %index250 = phi i64 [ %index.next253.2, %vector.body249 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25 ]
  %763 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  %wide.load251 = load <8 x i32>, ptr %763, align 32, !invariant.load !1, !noalias !6
  %764 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  %wide.load252 = load <8 x i32>, ptr %764, align 32, !invariant.load !1, !noalias !6
  %765 = add <8 x i32> %wide.load252, %wide.load251
  %766 = shl <8 x i32> %wide.load252, %broadcast.splat219
  %767 = lshr <8 x i32> %wide.load252, %broadcast.splat221
  %768 = or disjoint <8 x i32> %767, %766
  %769 = xor <8 x i32> %768, %765
  %770 = add <8 x i32> %769, %765
  %771 = shl <8 x i32> %769, %broadcast.splat223
  %772 = lshr <8 x i32> %769, %broadcast.splat225
  %773 = or disjoint <8 x i32> %771, %772
  %774 = xor <8 x i32> %773, %770
  %775 = add <8 x i32> %774, %770
  %776 = shl <8 x i32> %775, splat (i32 1)
  %777 = add <8 x i32> %broadcast.splat248, %776
  %778 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  store <8 x i32> %777, ptr %778, align 32, !alias.scope !6
  %index.next253 = add nuw nsw i64 %index250, 8
  %779 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  %wide.load251.1 = load <8 x i32>, ptr %779, align 32, !invariant.load !1, !noalias !6
  %780 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  %wide.load252.1 = load <8 x i32>, ptr %780, align 32, !invariant.load !1, !noalias !6
  %781 = add <8 x i32> %wide.load252.1, %wide.load251.1
  %782 = shl <8 x i32> %wide.load252.1, %broadcast.splat219
  %783 = lshr <8 x i32> %wide.load252.1, %broadcast.splat221
  %784 = or disjoint <8 x i32> %783, %782
  %785 = xor <8 x i32> %784, %781
  %786 = add <8 x i32> %785, %781
  %787 = shl <8 x i32> %785, %broadcast.splat223
  %788 = lshr <8 x i32> %785, %broadcast.splat225
  %789 = or disjoint <8 x i32> %787, %788
  %790 = xor <8 x i32> %789, %786
  %791 = add <8 x i32> %790, %786
  %792 = shl <8 x i32> %791, splat (i32 1)
  %793 = add <8 x i32> %broadcast.splat248, %792
  %794 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  store <8 x i32> %793, ptr %794, align 32, !alias.scope !6
  %index.next253.1 = add nuw nsw i64 %index250, 16
  %795 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253.1
  %wide.load251.2 = load <8 x i32>, ptr %795, align 32, !invariant.load !1, !noalias !6
  %796 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253.1
  %wide.load252.2 = load <8 x i32>, ptr %796, align 32, !invariant.load !1, !noalias !6
  %797 = add <8 x i32> %wide.load252.2, %wide.load251.2
  %798 = shl <8 x i32> %wide.load252.2, %broadcast.splat219
  %799 = lshr <8 x i32> %wide.load252.2, %broadcast.splat221
  %800 = or disjoint <8 x i32> %799, %798
  %801 = xor <8 x i32> %800, %797
  %802 = add <8 x i32> %801, %797
  %803 = shl <8 x i32> %801, %broadcast.splat223
  %804 = lshr <8 x i32> %801, %broadcast.splat225
  %805 = or disjoint <8 x i32> %803, %804
  %806 = xor <8 x i32> %805, %802
  %807 = add <8 x i32> %806, %802
  %808 = shl <8 x i32> %807, splat (i32 1)
  %809 = add <8 x i32> %broadcast.splat248, %808
  %810 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253.1
  store <8 x i32> %809, ptr %810, align 32, !alias.scope !6
  %index.next253.2 = add nuw nsw i64 %index250, 24
  %811 = icmp eq i64 %index.next253.2, 768
  br i1 %811, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body249, !llvm.loop !28

vector.body230:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, %vector.body230
  %index231 = phi i64 [ %index.next234.2, %vector.body230 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25 ]
  %812 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  %wide.load232 = load <8 x i32>, ptr %812, align 32, !invariant.load !1, !noalias !6
  %813 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  %wide.load233 = load <8 x i32>, ptr %813, align 32, !invariant.load !1, !noalias !6
  %814 = add <8 x i32> %wide.load233, %wide.load232
  %815 = shl <8 x i32> %wide.load233, %broadcast.splat219
  %816 = lshr <8 x i32> %wide.load233, %broadcast.splat221
  %817 = or disjoint <8 x i32> %816, %815
  %818 = xor <8 x i32> %817, %814
  %819 = add <8 x i32> %818, %814
  %820 = shl <8 x i32> %818, %broadcast.splat223
  %821 = lshr <8 x i32> %818, %broadcast.splat225
  %822 = or disjoint <8 x i32> %820, %821
  %823 = xor <8 x i32> %822, %819
  %824 = add <8 x i32> %823, %819
  %825 = lshr <8 x i32> %823, %broadcast.splat227
  %826 = xor <8 x i32> %825, %824
  %827 = add <8 x i32> %824, %broadcast.splat229
  %828 = add <8 x i32> %827, %826
  %829 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  store <8 x i32> %828, ptr %829, align 32, !alias.scope !6
  %index.next234 = add nuw nsw i64 %index231, 8
  %830 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  %wide.load232.1 = load <8 x i32>, ptr %830, align 32, !invariant.load !1, !noalias !6
  %831 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  %wide.load233.1 = load <8 x i32>, ptr %831, align 32, !invariant.load !1, !noalias !6
  %832 = add <8 x i32> %wide.load233.1, %wide.load232.1
  %833 = shl <8 x i32> %wide.load233.1, %broadcast.splat219
  %834 = lshr <8 x i32> %wide.load233.1, %broadcast.splat221
  %835 = or disjoint <8 x i32> %834, %833
  %836 = xor <8 x i32> %835, %832
  %837 = add <8 x i32> %836, %832
  %838 = shl <8 x i32> %836, %broadcast.splat223
  %839 = lshr <8 x i32> %836, %broadcast.splat225
  %840 = or disjoint <8 x i32> %838, %839
  %841 = xor <8 x i32> %840, %837
  %842 = add <8 x i32> %841, %837
  %843 = lshr <8 x i32> %841, %broadcast.splat227
  %844 = xor <8 x i32> %843, %842
  %845 = add <8 x i32> %842, %broadcast.splat229
  %846 = add <8 x i32> %845, %844
  %847 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  store <8 x i32> %846, ptr %847, align 32, !alias.scope !6
  %index.next234.1 = add nuw nsw i64 %index231, 16
  %848 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234.1
  %wide.load232.2 = load <8 x i32>, ptr %848, align 32, !invariant.load !1, !noalias !6
  %849 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234.1
  %wide.load233.2 = load <8 x i32>, ptr %849, align 32, !invariant.load !1, !noalias !6
  %850 = add <8 x i32> %wide.load233.2, %wide.load232.2
  %851 = shl <8 x i32> %wide.load233.2, %broadcast.splat219
  %852 = lshr <8 x i32> %wide.load233.2, %broadcast.splat221
  %853 = or disjoint <8 x i32> %852, %851
  %854 = xor <8 x i32> %853, %850
  %855 = add <8 x i32> %854, %850
  %856 = shl <8 x i32> %854, %broadcast.splat223
  %857 = lshr <8 x i32> %854, %broadcast.splat225
  %858 = or disjoint <8 x i32> %856, %857
  %859 = xor <8 x i32> %858, %855
  %860 = add <8 x i32> %859, %855
  %861 = lshr <8 x i32> %859, %broadcast.splat227
  %862 = xor <8 x i32> %861, %860
  %863 = add <8 x i32> %860, %broadcast.splat229
  %864 = add <8 x i32> %863, %862
  %865 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234.1
  store <8 x i32> %864, ptr %865, align 32, !alias.scope !6
  %index.next234.2 = add nuw nsw i64 %index231, 24
  %866 = icmp eq i64 %index.next234.2, 768
  br i1 %866, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body230, !llvm.loop !29

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body249, %vector.body230
  %invar.inc9.us.us.us.us.us27 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, 1
  %exitcond119 = icmp eq i64 %invar.inc9.us.us.us.us.us27, 2048
  br i1 %exitcond119, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk17, label %vector.ph173, label %vector.ph196

vector.ph196:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31 = phi i64 [ %invar.inc9.us.us.us.us.us.us32, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body209

vector.body209:                                   ; preds = %vector.body209, %vector.ph196
  %index210 = phi i64 [ 0, %vector.ph196 ], [ %index.next213.2, %vector.body209 ]
  %867 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  %wide.load211 = load <8 x i32>, ptr %867, align 32, !invariant.load !1, !noalias !6
  %868 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  %wide.load212 = load <8 x i32>, ptr %868, align 32, !invariant.load !1, !noalias !6
  %869 = add <8 x i32> %wide.load212, %wide.load211
  %870 = shl <8 x i32> %wide.load212, %broadcast.splat198
  %871 = lshr <8 x i32> %wide.load212, %broadcast.splat200
  %872 = or disjoint <8 x i32> %871, %870
  %873 = xor <8 x i32> %872, %869
  %874 = add <8 x i32> %873, %869
  %875 = shl <8 x i32> %873, %broadcast.splat202
  %876 = lshr <8 x i32> %873, %broadcast.splat204
  %877 = or disjoint <8 x i32> %875, %876
  %878 = xor <8 x i32> %877, %874
  %879 = add <8 x i32> %878, %874
  %880 = shl <8 x i32> %878, %broadcast.splat206
  %881 = xor <8 x i32> %880, %879
  %882 = add <8 x i32> %879, %broadcast.splat208
  %883 = add <8 x i32> %882, %881
  %884 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  store <8 x i32> %883, ptr %884, align 32, !alias.scope !6
  %index.next213 = add nuw nsw i64 %index210, 8
  %885 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  %wide.load211.1 = load <8 x i32>, ptr %885, align 32, !invariant.load !1, !noalias !6
  %886 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  %wide.load212.1 = load <8 x i32>, ptr %886, align 32, !invariant.load !1, !noalias !6
  %887 = add <8 x i32> %wide.load212.1, %wide.load211.1
  %888 = shl <8 x i32> %wide.load212.1, %broadcast.splat198
  %889 = lshr <8 x i32> %wide.load212.1, %broadcast.splat200
  %890 = or disjoint <8 x i32> %889, %888
  %891 = xor <8 x i32> %890, %887
  %892 = add <8 x i32> %891, %887
  %893 = shl <8 x i32> %891, %broadcast.splat202
  %894 = lshr <8 x i32> %891, %broadcast.splat204
  %895 = or disjoint <8 x i32> %893, %894
  %896 = xor <8 x i32> %895, %892
  %897 = add <8 x i32> %896, %892
  %898 = shl <8 x i32> %896, %broadcast.splat206
  %899 = xor <8 x i32> %898, %897
  %900 = add <8 x i32> %897, %broadcast.splat208
  %901 = add <8 x i32> %900, %899
  %902 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  store <8 x i32> %901, ptr %902, align 32, !alias.scope !6
  %index.next213.1 = add nuw nsw i64 %index210, 16
  %903 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213.1
  %wide.load211.2 = load <8 x i32>, ptr %903, align 32, !invariant.load !1, !noalias !6
  %904 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213.1
  %wide.load212.2 = load <8 x i32>, ptr %904, align 32, !invariant.load !1, !noalias !6
  %905 = add <8 x i32> %wide.load212.2, %wide.load211.2
  %906 = shl <8 x i32> %wide.load212.2, %broadcast.splat198
  %907 = lshr <8 x i32> %wide.load212.2, %broadcast.splat200
  %908 = or disjoint <8 x i32> %907, %906
  %909 = xor <8 x i32> %908, %905
  %910 = add <8 x i32> %909, %905
  %911 = shl <8 x i32> %909, %broadcast.splat202
  %912 = lshr <8 x i32> %909, %broadcast.splat204
  %913 = or disjoint <8 x i32> %911, %912
  %914 = xor <8 x i32> %913, %910
  %915 = add <8 x i32> %914, %910
  %916 = shl <8 x i32> %914, %broadcast.splat206
  %917 = xor <8 x i32> %916, %915
  %918 = add <8 x i32> %915, %broadcast.splat208
  %919 = add <8 x i32> %918, %917
  %920 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213.1
  store <8 x i32> %919, ptr %920, align 32, !alias.scope !6
  %index.next213.2 = add nuw nsw i64 %index210, 24
  %921 = icmp eq i64 %index.next213.2, 768
  br i1 %921, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body209, !llvm.loop !30

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body209
  %invar.inc9.us.us.us.us.us.us32 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, 1
  %exitcond121 = icmp eq i64 %invar.inc9.us.us.us.us.us.us32, 2048
  br i1 %exitcond121, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph196, !llvm.loop !12

vector.ph173:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us = phi i64 [ %invar.inc9.us.us.us.us.us.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body188

vector.body188:                                   ; preds = %vector.body188, %vector.ph173
  %index189 = phi i64 [ 0, %vector.ph173 ], [ %index.next192.2, %vector.body188 ]
  %922 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  %wide.load190 = load <8 x i32>, ptr %922, align 32, !invariant.load !1, !noalias !6
  %923 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  %wide.load191 = load <8 x i32>, ptr %923, align 32, !invariant.load !1, !noalias !6
  %924 = add <8 x i32> %wide.load191, %wide.load190
  %925 = shl <8 x i32> %wide.load191, %broadcast.splat175
  %926 = lshr <8 x i32> %wide.load191, %broadcast.splat177
  %927 = or disjoint <8 x i32> %926, %925
  %928 = xor <8 x i32> %927, %924
  %929 = add <8 x i32> %928, %924
  %930 = shl <8 x i32> %928, %broadcast.splat179
  %931 = lshr <8 x i32> %928, %broadcast.splat181
  %932 = or disjoint <8 x i32> %930, %931
  %933 = xor <8 x i32> %932, %929
  %934 = add <8 x i32> %933, %929
  %935 = shl <8 x i32> %933, %broadcast.splat183
  %936 = lshr <8 x i32> %933, %broadcast.splat185
  %937 = or disjoint <8 x i32> %935, %936
  %938 = xor <8 x i32> %937, %934
  %939 = add <8 x i32> %934, %broadcast.splat187
  %940 = add <8 x i32> %939, %938
  %941 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  store <8 x i32> %940, ptr %941, align 32, !alias.scope !6
  %index.next192 = add nuw nsw i64 %index189, 8
  %942 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  %wide.load190.1 = load <8 x i32>, ptr %942, align 32, !invariant.load !1, !noalias !6
  %943 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  %wide.load191.1 = load <8 x i32>, ptr %943, align 32, !invariant.load !1, !noalias !6
  %944 = add <8 x i32> %wide.load191.1, %wide.load190.1
  %945 = shl <8 x i32> %wide.load191.1, %broadcast.splat175
  %946 = lshr <8 x i32> %wide.load191.1, %broadcast.splat177
  %947 = or disjoint <8 x i32> %946, %945
  %948 = xor <8 x i32> %947, %944
  %949 = add <8 x i32> %948, %944
  %950 = shl <8 x i32> %948, %broadcast.splat179
  %951 = lshr <8 x i32> %948, %broadcast.splat181
  %952 = or disjoint <8 x i32> %950, %951
  %953 = xor <8 x i32> %952, %949
  %954 = add <8 x i32> %953, %949
  %955 = shl <8 x i32> %953, %broadcast.splat183
  %956 = lshr <8 x i32> %953, %broadcast.splat185
  %957 = or disjoint <8 x i32> %955, %956
  %958 = xor <8 x i32> %957, %954
  %959 = add <8 x i32> %954, %broadcast.splat187
  %960 = add <8 x i32> %959, %958
  %961 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  store <8 x i32> %960, ptr %961, align 32, !alias.scope !6
  %index.next192.1 = add nuw nsw i64 %index189, 16
  %962 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192.1
  %wide.load190.2 = load <8 x i32>, ptr %962, align 32, !invariant.load !1, !noalias !6
  %963 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192.1
  %wide.load191.2 = load <8 x i32>, ptr %963, align 32, !invariant.load !1, !noalias !6
  %964 = add <8 x i32> %wide.load191.2, %wide.load190.2
  %965 = shl <8 x i32> %wide.load191.2, %broadcast.splat175
  %966 = lshr <8 x i32> %wide.load191.2, %broadcast.splat177
  %967 = or disjoint <8 x i32> %966, %965
  %968 = xor <8 x i32> %967, %964
  %969 = add <8 x i32> %968, %964
  %970 = shl <8 x i32> %968, %broadcast.splat179
  %971 = lshr <8 x i32> %968, %broadcast.splat181
  %972 = or disjoint <8 x i32> %970, %971
  %973 = xor <8 x i32> %972, %969
  %974 = add <8 x i32> %973, %969
  %975 = shl <8 x i32> %973, %broadcast.splat183
  %976 = lshr <8 x i32> %973, %broadcast.splat185
  %977 = or disjoint <8 x i32> %975, %976
  %978 = xor <8 x i32> %977, %974
  %979 = add <8 x i32> %974, %broadcast.splat187
  %980 = add <8 x i32> %979, %978
  %981 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192.1
  store <8 x i32> %980, ptr %981, align 32, !alias.scope !6
  %index.next192.2 = add nuw nsw i64 %index189, 24
  %982 = icmp eq i64 %index.next192.2, 768
  br i1 %982, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us, label %vector.body188, !llvm.loop !31

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us: ; preds = %vector.body188
  %invar.inc9.us.us.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, 1
  %exitcond123 = icmp eq i64 %invar.inc9.us.us.us.us.us.us.us, 2048
  br i1 %exitcond123, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph173, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split
  %broadcast_add_fusion.1.clone.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split ], [ %lo_dim_0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader ]
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.1.clone.loop_exit.dim.2.split, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader ], [ %invar.inc9, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %983 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  %wide.load = load <8 x i32>, ptr %983, align 64, !invariant.load !1, !noalias !6
  %984 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  %wide.load171 = load <8 x i32>, ptr %984, align 64, !invariant.load !1, !noalias !6
  %985 = add <8 x i32> %wide.load171, %wide.load
  %986 = lshr <8 x i32> %wide.load171, %broadcast.splat
  %987 = select i1 %shft.chk11, <8 x i32> %986, <8 x i32> zeroinitializer
  %988 = xor <8 x i32> %987, %985
  %989 = add <8 x i32> %988, %985
  %990 = shl <8 x i32> %988, %broadcast.splat162
  %991 = select i1 %shft.chk12, <8 x i32> %990, <8 x i32> zeroinitializer
  %992 = lshr <8 x i32> %988, %broadcast.splat164
  %993 = select i1 %shft.chk14, <8 x i32> %992, <8 x i32> zeroinitializer
  %994 = or <8 x i32> %991, %993
  %995 = xor <8 x i32> %994, %989
  %996 = add <8 x i32> %995, %989
  %997 = shl <8 x i32> %995, %broadcast.splat166
  %998 = select i1 %shft.chk15, <8 x i32> %997, <8 x i32> zeroinitializer
  %999 = lshr <8 x i32> %995, %broadcast.splat168
  %1000 = select i1 %shft.chk17, <8 x i32> %999, <8 x i32> zeroinitializer
  %1001 = or <8 x i32> %998, %1000
  %1002 = xor <8 x i32> %1001, %996
  %1003 = add <8 x i32> %996, %broadcast.splat170
  %1004 = add <8 x i32> %1003, %1002
  %1005 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  store <8 x i32> %1004, ptr %1005, align 64, !alias.scope !6
  %index.next = or disjoint i64 %index, 8
  %1006 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load.1 = load <8 x i32>, ptr %1006, align 32, !invariant.load !1, !noalias !6
  %1007 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load171.1 = load <8 x i32>, ptr %1007, align 32, !invariant.load !1, !noalias !6
  %1008 = add <8 x i32> %wide.load171.1, %wide.load.1
  %1009 = lshr <8 x i32> %wide.load171.1, %broadcast.splat
  %1010 = select i1 %shft.chk11, <8 x i32> %1009, <8 x i32> zeroinitializer
  %1011 = xor <8 x i32> %1010, %1008
  %1012 = add <8 x i32> %1011, %1008
  %1013 = shl <8 x i32> %1011, %broadcast.splat162
  %1014 = select i1 %shft.chk12, <8 x i32> %1013, <8 x i32> zeroinitializer
  %1015 = lshr <8 x i32> %1011, %broadcast.splat164
  %1016 = select i1 %shft.chk14, <8 x i32> %1015, <8 x i32> zeroinitializer
  %1017 = or <8 x i32> %1014, %1016
  %1018 = xor <8 x i32> %1017, %1012
  %1019 = add <8 x i32> %1018, %1012
  %1020 = shl <8 x i32> %1018, %broadcast.splat166
  %1021 = select i1 %shft.chk15, <8 x i32> %1020, <8 x i32> zeroinitializer
  %1022 = lshr <8 x i32> %1018, %broadcast.splat168
  %1023 = select i1 %shft.chk17, <8 x i32> %1022, <8 x i32> zeroinitializer
  %1024 = or <8 x i32> %1021, %1023
  %1025 = xor <8 x i32> %1024, %1019
  %1026 = add <8 x i32> %1019, %broadcast.splat170
  %1027 = add <8 x i32> %1026, %1025
  %1028 = getelementptr inbounds [128 x [2048 x [768 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  store <8 x i32> %1027, ptr %1028, align 32, !alias.scope !6
  %index.next.1 = add nuw nsw i64 %index, 16
  %1029 = icmp eq i64 %index.next.1, 768
  br i1 %1029, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split, label %vector.body, !llvm.loop !32

broadcast_add_fusion.1.clone.loop_exit.dim.2.split: ; preds = %vector.body
  %invar.inc9 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, 1
  %exitcond91 = icmp eq i64 %invar.inc9, 2048
  br i1 %exitcond91, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split, label %vector.ph, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_exit.dim.1.split: ; preds = %broadcast_add_fusion.1.clone.loop_exit.dim.2.split
  %invar.inc = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, 1
  %exitcond92.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond92.not, label %return, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader, !llvm.loop !19

return:                                           ; preds = %broadcast_add_fusion.1.clone.loop_exit.dim.1.split, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, %1
  ret ptr null
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 3}
!1 = !{}
!2 = !{i64 805306368}
!3 = !{i64 64}
!4 = !{i64 16}
!5 = !{i64 4}
!6 = !{!7}
!7 = !{!"result slice: {index:7, offset:1610612800, size:805306368}", !8}
!8 = !{!"XLA host kernel broadcast_add_fusion.1.clone AA domain"}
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
!19 = distinct !{!19, !13}
!20 = distinct !{!20, !10, !11}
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
