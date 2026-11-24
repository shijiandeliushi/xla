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
  %index516 = phi i64 [ 0, %vector.ph504 ], [ %index.next519.1, %vector.body515 ]
  %11 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  %wide.load517 = load <8 x i32>, ptr %11, align 64, !invariant.load !1, !noalias !6
  %12 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  %wide.load518 = load <8 x i32>, ptr %12, align 64, !invariant.load !1, !noalias !6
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
  %29 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index516
  store <8 x i32> %28, ptr %29, align 64, !alias.scope !6
  %index.next519 = or disjoint i64 %index516, 8
  %30 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
  %wide.load517.1 = load <8 x i32>, ptr %30, align 32, !invariant.load !1, !noalias !6
  %31 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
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
  %48 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, i64 %index.next519
  store <8 x i32> %47, ptr %48, align 32, !alias.scope !6
  %index.next519.1 = add nuw nsw i64 %index516, 16
  %49 = icmp eq i64 %index.next519.1, 2048
  br i1 %49, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split, label %vector.body515, !llvm.loop !9

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split: ; preds = %vector.body515
  %invar.inc9.us.us12 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11, 1
  %exitcond94 = icmp eq i64 %invar.inc9.us.us12, 768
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
  %index423 = phi i64 [ 0, %vector.ph409 ], [ %index.next426.1, %vector.body422 ]
  %50 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  %wide.load424 = load <8 x i32>, ptr %50, align 64, !invariant.load !1, !noalias !6
  %51 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  %wide.load425 = load <8 x i32>, ptr %51, align 64, !invariant.load !1, !noalias !6
  %52 = add <8 x i32> %wide.load425, %wide.load424
  %53 = shl <8 x i32> %wide.load425, %broadcast.splat411
  %54 = xor <8 x i32> %53, %52
  %55 = add <8 x i32> %54, %52
  %56 = shl <8 x i32> %54, %broadcast.splat413
  %57 = lshr <8 x i32> %54, %broadcast.splat415
  %58 = or disjoint <8 x i32> %56, %57
  %59 = xor <8 x i32> %58, %55
  %60 = add <8 x i32> %59, %55
  %61 = shl <8 x i32> %59, %broadcast.splat417
  %62 = lshr <8 x i32> %59, %broadcast.splat419
  %63 = or disjoint <8 x i32> %61, %62
  %64 = xor <8 x i32> %63, %60
  %65 = add <8 x i32> %60, %broadcast.splat421
  %66 = add <8 x i32> %65, %64
  %67 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index423
  store <8 x i32> %66, ptr %67, align 64, !alias.scope !6
  %index.next426 = or disjoint i64 %index423, 8
  %68 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  %wide.load424.1 = load <8 x i32>, ptr %68, align 32, !invariant.load !1, !noalias !6
  %69 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  %wide.load425.1 = load <8 x i32>, ptr %69, align 32, !invariant.load !1, !noalias !6
  %70 = add <8 x i32> %wide.load425.1, %wide.load424.1
  %71 = shl <8 x i32> %wide.load425.1, %broadcast.splat411
  %72 = xor <8 x i32> %71, %70
  %73 = add <8 x i32> %72, %70
  %74 = shl <8 x i32> %72, %broadcast.splat413
  %75 = lshr <8 x i32> %72, %broadcast.splat415
  %76 = or disjoint <8 x i32> %74, %75
  %77 = xor <8 x i32> %76, %73
  %78 = add <8 x i32> %77, %73
  %79 = shl <8 x i32> %77, %broadcast.splat417
  %80 = lshr <8 x i32> %77, %broadcast.splat419
  %81 = or disjoint <8 x i32> %79, %80
  %82 = xor <8 x i32> %81, %78
  %83 = add <8 x i32> %78, %broadcast.splat421
  %84 = add <8 x i32> %83, %82
  %85 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, i64 %index.next426
  store <8 x i32> %84, ptr %85, align 32, !alias.scope !6
  %index.next426.1 = add nuw nsw i64 %index423, 16
  %86 = icmp eq i64 %index.next426.1, 2048
  br i1 %86, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us, label %vector.body422, !llvm.loop !14

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split.us.us: ; preds = %vector.body422
  %invar.inc9.us.us12.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us.us, 1
  %exitcond104 = icmp eq i64 %invar.inc9.us.us12.us.us.us.us, 768
  br i1 %exitcond104, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph409, !llvm.loop !12

vector.ph430:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us = phi i64 [ %invar.inc9.us.us12.us.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split.us ]
  br label %vector.body441

vector.body441:                                   ; preds = %vector.body441, %vector.ph430
  %index442 = phi i64 [ 0, %vector.ph430 ], [ %index.next445.1, %vector.body441 ]
  %87 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  %wide.load443 = load <8 x i32>, ptr %87, align 64, !invariant.load !1, !noalias !6
  %88 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  %wide.load444 = load <8 x i32>, ptr %88, align 64, !invariant.load !1, !noalias !6
  %89 = add <8 x i32> %wide.load444, %wide.load443
  %90 = shl <8 x i32> %wide.load444, %broadcast.splat432
  %91 = xor <8 x i32> %90, %89
  %92 = add <8 x i32> %91, %89
  %93 = shl <8 x i32> %91, %broadcast.splat434
  %94 = lshr <8 x i32> %91, %broadcast.splat436
  %95 = or disjoint <8 x i32> %93, %94
  %96 = xor <8 x i32> %95, %92
  %97 = add <8 x i32> %96, %92
  %98 = shl <8 x i32> %96, %broadcast.splat438
  %99 = xor <8 x i32> %98, %97
  %100 = add <8 x i32> %97, %broadcast.splat440
  %101 = add <8 x i32> %100, %99
  %102 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index442
  store <8 x i32> %101, ptr %102, align 64, !alias.scope !6
  %index.next445 = or disjoint i64 %index442, 8
  %103 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  %wide.load443.1 = load <8 x i32>, ptr %103, align 32, !invariant.load !1, !noalias !6
  %104 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  %wide.load444.1 = load <8 x i32>, ptr %104, align 32, !invariant.load !1, !noalias !6
  %105 = add <8 x i32> %wide.load444.1, %wide.load443.1
  %106 = shl <8 x i32> %wide.load444.1, %broadcast.splat432
  %107 = xor <8 x i32> %106, %105
  %108 = add <8 x i32> %107, %105
  %109 = shl <8 x i32> %107, %broadcast.splat434
  %110 = lshr <8 x i32> %107, %broadcast.splat436
  %111 = or disjoint <8 x i32> %109, %110
  %112 = xor <8 x i32> %111, %108
  %113 = add <8 x i32> %112, %108
  %114 = shl <8 x i32> %112, %broadcast.splat438
  %115 = xor <8 x i32> %114, %113
  %116 = add <8 x i32> %113, %broadcast.splat440
  %117 = add <8 x i32> %116, %115
  %118 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, i64 %index.next445
  store <8 x i32> %117, ptr %118, align 32, !alias.scope !6
  %index.next445.1 = add nuw nsw i64 %index442, 16
  %119 = icmp eq i64 %index.next445.1, 2048
  br i1 %119, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split, label %vector.body441, !llvm.loop !15

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.us.us.split: ; preds = %vector.body441
  %invar.inc9.us.us12.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us, 1
  %exitcond102 = icmp eq i64 %invar.inc9.us.us12.us.us.us, 768
  br i1 %exitcond102, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph430, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us
  br i1 %shft.chk17, label %vector.ph449, label %vector.ph468

vector.ph449:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47 = phi i64 [ %invar.inc9.us.us12.us.us.us48, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split ]
  br label %vector.body460

vector.body460:                                   ; preds = %vector.body460, %vector.ph449
  %index461 = phi i64 [ 0, %vector.ph449 ], [ %index.next464.1, %vector.body460 ]
  %120 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  %wide.load462 = load <8 x i32>, ptr %120, align 64, !invariant.load !1, !noalias !6
  %121 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  %wide.load463 = load <8 x i32>, ptr %121, align 64, !invariant.load !1, !noalias !6
  %122 = add <8 x i32> %wide.load463, %wide.load462
  %123 = shl <8 x i32> %wide.load463, %broadcast.splat451
  %124 = xor <8 x i32> %123, %122
  %125 = add <8 x i32> %124, %122
  %126 = shl <8 x i32> %124, %broadcast.splat453
  %127 = lshr <8 x i32> %124, %broadcast.splat455
  %128 = or disjoint <8 x i32> %126, %127
  %129 = xor <8 x i32> %128, %125
  %130 = add <8 x i32> %129, %125
  %131 = lshr <8 x i32> %129, %broadcast.splat457
  %132 = xor <8 x i32> %131, %130
  %133 = add <8 x i32> %130, %broadcast.splat459
  %134 = add <8 x i32> %133, %132
  %135 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index461
  store <8 x i32> %134, ptr %135, align 64, !alias.scope !6
  %index.next464 = or disjoint i64 %index461, 8
  %136 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  %wide.load462.1 = load <8 x i32>, ptr %136, align 32, !invariant.load !1, !noalias !6
  %137 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  %wide.load463.1 = load <8 x i32>, ptr %137, align 32, !invariant.load !1, !noalias !6
  %138 = add <8 x i32> %wide.load463.1, %wide.load462.1
  %139 = shl <8 x i32> %wide.load463.1, %broadcast.splat451
  %140 = xor <8 x i32> %139, %138
  %141 = add <8 x i32> %140, %138
  %142 = shl <8 x i32> %140, %broadcast.splat453
  %143 = lshr <8 x i32> %140, %broadcast.splat455
  %144 = or disjoint <8 x i32> %142, %143
  %145 = xor <8 x i32> %144, %141
  %146 = add <8 x i32> %145, %141
  %147 = lshr <8 x i32> %145, %broadcast.splat457
  %148 = xor <8 x i32> %147, %146
  %149 = add <8 x i32> %146, %broadcast.splat459
  %150 = add <8 x i32> %149, %148
  %151 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, i64 %index.next464
  store <8 x i32> %150, ptr %151, align 32, !alias.scope !6
  %index.next464.1 = add nuw nsw i64 %index461, 16
  %152 = icmp eq i64 %index.next464.1, 2048
  br i1 %152, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us, label %vector.body460, !llvm.loop !16

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split.us.us: ; preds = %vector.body460
  %invar.inc9.us.us12.us.us.us48 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us.us47, 1
  %exitcond100 = icmp eq i64 %invar.inc9.us.us12.us.us.us48, 768
  br i1 %exitcond100, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph449, !llvm.loop !12

vector.ph468:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us = phi i64 [ %invar.inc9.us.us12.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us.split.us.split ]
  br label %vector.body477

vector.body477:                                   ; preds = %vector.body477, %vector.ph468
  %index478 = phi i64 [ 0, %vector.ph468 ], [ %index.next481.3, %vector.body477 ]
  %153 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  %wide.load479 = load <8 x i32>, ptr %153, align 64, !invariant.load !1, !noalias !6
  %154 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  %wide.load480 = load <8 x i32>, ptr %154, align 64, !invariant.load !1, !noalias !6
  %155 = add <8 x i32> %wide.load480, %wide.load479
  %156 = shl <8 x i32> %wide.load480, %broadcast.splat470
  %157 = xor <8 x i32> %156, %155
  %158 = add <8 x i32> %157, %155
  %159 = shl <8 x i32> %157, %broadcast.splat472
  %160 = lshr <8 x i32> %157, %broadcast.splat474
  %161 = or disjoint <8 x i32> %159, %160
  %162 = xor <8 x i32> %161, %158
  %163 = add <8 x i32> %162, %158
  %164 = shl <8 x i32> %163, splat (i32 1)
  %165 = add <8 x i32> %broadcast.splat476, %164
  %166 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index478
  store <8 x i32> %165, ptr %166, align 64, !alias.scope !6
  %index.next481 = or disjoint i64 %index478, 8
  %167 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  %wide.load479.1 = load <8 x i32>, ptr %167, align 32, !invariant.load !1, !noalias !6
  %168 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  %wide.load480.1 = load <8 x i32>, ptr %168, align 32, !invariant.load !1, !noalias !6
  %169 = add <8 x i32> %wide.load480.1, %wide.load479.1
  %170 = shl <8 x i32> %wide.load480.1, %broadcast.splat470
  %171 = xor <8 x i32> %170, %169
  %172 = add <8 x i32> %171, %169
  %173 = shl <8 x i32> %171, %broadcast.splat472
  %174 = lshr <8 x i32> %171, %broadcast.splat474
  %175 = or disjoint <8 x i32> %173, %174
  %176 = xor <8 x i32> %175, %172
  %177 = add <8 x i32> %176, %172
  %178 = shl <8 x i32> %177, splat (i32 1)
  %179 = add <8 x i32> %broadcast.splat476, %178
  %180 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481
  store <8 x i32> %179, ptr %180, align 32, !alias.scope !6
  %index.next481.1 = or disjoint i64 %index478, 16
  %181 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  %wide.load479.2 = load <8 x i32>, ptr %181, align 64, !invariant.load !1, !noalias !6
  %182 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  %wide.load480.2 = load <8 x i32>, ptr %182, align 64, !invariant.load !1, !noalias !6
  %183 = add <8 x i32> %wide.load480.2, %wide.load479.2
  %184 = shl <8 x i32> %wide.load480.2, %broadcast.splat470
  %185 = xor <8 x i32> %184, %183
  %186 = add <8 x i32> %185, %183
  %187 = shl <8 x i32> %185, %broadcast.splat472
  %188 = lshr <8 x i32> %185, %broadcast.splat474
  %189 = or disjoint <8 x i32> %187, %188
  %190 = xor <8 x i32> %189, %186
  %191 = add <8 x i32> %190, %186
  %192 = shl <8 x i32> %191, splat (i32 1)
  %193 = add <8 x i32> %broadcast.splat476, %192
  %194 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.1
  store <8 x i32> %193, ptr %194, align 64, !alias.scope !6
  %index.next481.2 = or disjoint i64 %index478, 24
  %195 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  %wide.load479.3 = load <8 x i32>, ptr %195, align 32, !invariant.load !1, !noalias !6
  %196 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  %wide.load480.3 = load <8 x i32>, ptr %196, align 32, !invariant.load !1, !noalias !6
  %197 = add <8 x i32> %wide.load480.3, %wide.load479.3
  %198 = shl <8 x i32> %wide.load480.3, %broadcast.splat470
  %199 = xor <8 x i32> %198, %197
  %200 = add <8 x i32> %199, %197
  %201 = shl <8 x i32> %199, %broadcast.splat472
  %202 = lshr <8 x i32> %199, %broadcast.splat474
  %203 = or disjoint <8 x i32> %201, %202
  %204 = xor <8 x i32> %203, %200
  %205 = add <8 x i32> %204, %200
  %206 = shl <8 x i32> %205, splat (i32 1)
  %207 = add <8 x i32> %broadcast.splat476, %206
  %208 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, i64 %index.next481.2
  store <8 x i32> %207, ptr %208, align 32, !alias.scope !6
  %index.next481.3 = add nuw nsw i64 %index478, 32
  %209 = icmp eq i64 %index.next481.3, 2048
  br i1 %209, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split, label %vector.body477, !llvm.loop !17

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split.us.us.split.split: ; preds = %vector.body477
  %invar.inc9.us.us12.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us.us, 1
  %exitcond98 = icmp eq i64 %invar.inc9.us.us12.us.us, 768
  br i1 %exitcond98, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph468, !llvm.loop !12

vector.ph485:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us = phi i64 [ %invar.inc9.us.us12.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us14.split.us ]
  br label %vector.body496

vector.body496:                                   ; preds = %vector.body496, %vector.ph485
  %index497 = phi i64 [ 0, %vector.ph485 ], [ %index.next500.1, %vector.body496 ]
  %210 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  %wide.load498 = load <8 x i32>, ptr %210, align 64, !invariant.load !1, !noalias !6
  %211 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  %wide.load499 = load <8 x i32>, ptr %211, align 64, !invariant.load !1, !noalias !6
  %212 = add <8 x i32> %wide.load499, %wide.load498
  %213 = shl <8 x i32> %wide.load499, %broadcast.splat487
  %214 = xor <8 x i32> %213, %212
  %215 = add <8 x i32> %214, %212
  %216 = shl <8 x i32> %214, %broadcast.splat489
  %217 = xor <8 x i32> %216, %215
  %218 = add <8 x i32> %217, %215
  %219 = shl <8 x i32> %217, %broadcast.splat491
  %220 = select i1 %shft.chk15, <8 x i32> %219, <8 x i32> zeroinitializer
  %221 = lshr <8 x i32> %217, %broadcast.splat493
  %222 = select i1 %shft.chk17, <8 x i32> %221, <8 x i32> zeroinitializer
  %223 = or <8 x i32> %220, %222
  %224 = xor <8 x i32> %223, %218
  %225 = add <8 x i32> %218, %broadcast.splat495
  %226 = add <8 x i32> %225, %224
  %227 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index497
  store <8 x i32> %226, ptr %227, align 64, !alias.scope !6
  %index.next500 = or disjoint i64 %index497, 8
  %228 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  %wide.load498.1 = load <8 x i32>, ptr %228, align 32, !invariant.load !1, !noalias !6
  %229 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  %wide.load499.1 = load <8 x i32>, ptr %229, align 32, !invariant.load !1, !noalias !6
  %230 = add <8 x i32> %wide.load499.1, %wide.load498.1
  %231 = shl <8 x i32> %wide.load499.1, %broadcast.splat487
  %232 = xor <8 x i32> %231, %230
  %233 = add <8 x i32> %232, %230
  %234 = shl <8 x i32> %232, %broadcast.splat489
  %235 = xor <8 x i32> %234, %233
  %236 = add <8 x i32> %235, %233
  %237 = shl <8 x i32> %235, %broadcast.splat491
  %238 = select i1 %shft.chk15, <8 x i32> %237, <8 x i32> zeroinitializer
  %239 = lshr <8 x i32> %235, %broadcast.splat493
  %240 = select i1 %shft.chk17, <8 x i32> %239, <8 x i32> zeroinitializer
  %241 = or <8 x i32> %238, %240
  %242 = xor <8 x i32> %241, %236
  %243 = add <8 x i32> %236, %broadcast.splat495
  %244 = add <8 x i32> %243, %242
  %245 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, i64 %index.next500
  store <8 x i32> %244, ptr %245, align 32, !alias.scope !6
  %index.next500.1 = add nuw nsw i64 %index497, 16
  %246 = icmp eq i64 %index.next500.1, 2048
  br i1 %246, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split, label %vector.body496, !llvm.loop !18

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.split.us.us.split: ; preds = %vector.body496
  %invar.inc9.us.us12.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us11.us, 1
  %exitcond96 = icmp eq i64 %invar.inc9.us.us12.us, 768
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
  %index402 = phi i64 [ 0, %vector.ph390 ], [ %index.next405.1, %vector.body401 ]
  %247 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  %wide.load403 = load <8 x i32>, ptr %247, align 64, !invariant.load !1, !noalias !6
  %248 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  %wide.load404 = load <8 x i32>, ptr %248, align 64, !invariant.load !1, !noalias !6
  %249 = add <8 x i32> %wide.load404, %wide.load403
  %250 = shl <8 x i32> %wide.load404, %broadcast.splat392
  %251 = lshr <8 x i32> %wide.load404, %broadcast.splat394
  %252 = or disjoint <8 x i32> %251, %250
  %253 = xor <8 x i32> %252, %249
  %254 = add <8 x i32> %253, %249
  %255 = shl <8 x i32> %254, splat (i32 1)
  %256 = shl <8 x i32> %254, %broadcast.splat396
  %257 = select i1 %shft.chk15, <8 x i32> %256, <8 x i32> zeroinitializer
  %258 = lshr <8 x i32> %254, %broadcast.splat398
  %259 = select i1 %shft.chk17, <8 x i32> %258, <8 x i32> zeroinitializer
  %260 = or <8 x i32> %257, %259
  %261 = xor <8 x i32> %260, %255
  %262 = add <8 x i32> %255, %broadcast.splat400
  %263 = add <8 x i32> %262, %261
  %264 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index402
  store <8 x i32> %263, ptr %264, align 64, !alias.scope !6
  %index.next405 = or disjoint i64 %index402, 8
  %265 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  %wide.load403.1 = load <8 x i32>, ptr %265, align 32, !invariant.load !1, !noalias !6
  %266 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  %wide.load404.1 = load <8 x i32>, ptr %266, align 32, !invariant.load !1, !noalias !6
  %267 = add <8 x i32> %wide.load404.1, %wide.load403.1
  %268 = shl <8 x i32> %wide.load404.1, %broadcast.splat392
  %269 = lshr <8 x i32> %wide.load404.1, %broadcast.splat394
  %270 = or disjoint <8 x i32> %269, %268
  %271 = xor <8 x i32> %270, %267
  %272 = add <8 x i32> %271, %267
  %273 = shl <8 x i32> %272, splat (i32 1)
  %274 = shl <8 x i32> %272, %broadcast.splat396
  %275 = select i1 %shft.chk15, <8 x i32> %274, <8 x i32> zeroinitializer
  %276 = lshr <8 x i32> %272, %broadcast.splat398
  %277 = select i1 %shft.chk17, <8 x i32> %276, <8 x i32> zeroinitializer
  %278 = or <8 x i32> %275, %277
  %279 = xor <8 x i32> %278, %273
  %280 = add <8 x i32> %273, %broadcast.splat400
  %281 = add <8 x i32> %280, %279
  %282 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, i64 %index.next405
  store <8 x i32> %281, ptr %282, align 32, !alias.scope !6
  %index.next405.1 = add nuw nsw i64 %index402, 16
  %283 = icmp eq i64 %index.next405.1, 2048
  br i1 %283, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split, label %vector.body401, !llvm.loop !20

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split: ; preds = %vector.body401
  %invar.inc9.us.us.us17 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16, 1
  %exitcond106 = icmp eq i64 %invar.inc9.us.us.us17, 768
  br i1 %exitcond106, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph390, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk14, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, label %vector.ph390

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19
  br i1 %shft.chk15, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us = phi i64 [ %invar.inc9.us.us.us17.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us ]
  br i1 %shft.chk17, label %vector.body327, label %vector.body346

vector.body346:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, %vector.body346
  %index347 = phi i64 [ %index.next350.1, %vector.body346 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us ]
  %284 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  %wide.load348 = load <8 x i32>, ptr %284, align 64, !invariant.load !1, !noalias !6
  %285 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  %wide.load349 = load <8 x i32>, ptr %285, align 64, !invariant.load !1, !noalias !6
  %286 = add <8 x i32> %wide.load349, %wide.load348
  %287 = shl <8 x i32> %wide.load349, %broadcast.splat316
  %288 = lshr <8 x i32> %wide.load349, %broadcast.splat318
  %289 = or disjoint <8 x i32> %288, %287
  %290 = xor <8 x i32> %289, %286
  %291 = add <8 x i32> %290, %286
  %292 = lshr <8 x i32> %290, %broadcast.splat320
  %293 = xor <8 x i32> %292, %291
  %294 = add <8 x i32> %293, %291
  %295 = shl <8 x i32> %293, %broadcast.splat322
  %296 = xor <8 x i32> %295, %294
  %297 = add <8 x i32> %294, %broadcast.splat345
  %298 = add <8 x i32> %297, %296
  %299 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index347
  store <8 x i32> %298, ptr %299, align 64, !alias.scope !6
  %index.next350 = or disjoint i64 %index347, 8
  %300 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  %wide.load348.1 = load <8 x i32>, ptr %300, align 32, !invariant.load !1, !noalias !6
  %301 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  %wide.load349.1 = load <8 x i32>, ptr %301, align 32, !invariant.load !1, !noalias !6
  %302 = add <8 x i32> %wide.load349.1, %wide.load348.1
  %303 = shl <8 x i32> %wide.load349.1, %broadcast.splat316
  %304 = lshr <8 x i32> %wide.load349.1, %broadcast.splat318
  %305 = or disjoint <8 x i32> %304, %303
  %306 = xor <8 x i32> %305, %302
  %307 = add <8 x i32> %306, %302
  %308 = lshr <8 x i32> %306, %broadcast.splat320
  %309 = xor <8 x i32> %308, %307
  %310 = add <8 x i32> %309, %307
  %311 = shl <8 x i32> %309, %broadcast.splat322
  %312 = xor <8 x i32> %311, %310
  %313 = add <8 x i32> %310, %broadcast.splat345
  %314 = add <8 x i32> %313, %312
  %315 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next350
  store <8 x i32> %314, ptr %315, align 32, !alias.scope !6
  %index.next350.1 = add nuw nsw i64 %index347, 16
  %316 = icmp eq i64 %index.next350.1, 2048
  br i1 %316, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us, label %vector.body346, !llvm.loop !21

vector.body327:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, %vector.body327
  %index328 = phi i64 [ %index.next331.1, %vector.body327 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us ]
  %317 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  %wide.load329 = load <8 x i32>, ptr %317, align 64, !invariant.load !1, !noalias !6
  %318 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  %wide.load330 = load <8 x i32>, ptr %318, align 64, !invariant.load !1, !noalias !6
  %319 = add <8 x i32> %wide.load330, %wide.load329
  %320 = shl <8 x i32> %wide.load330, %broadcast.splat316
  %321 = lshr <8 x i32> %wide.load330, %broadcast.splat318
  %322 = or disjoint <8 x i32> %321, %320
  %323 = xor <8 x i32> %322, %319
  %324 = add <8 x i32> %323, %319
  %325 = lshr <8 x i32> %323, %broadcast.splat320
  %326 = xor <8 x i32> %325, %324
  %327 = add <8 x i32> %326, %324
  %328 = shl <8 x i32> %326, %broadcast.splat322
  %329 = lshr <8 x i32> %326, %broadcast.splat324
  %330 = or disjoint <8 x i32> %328, %329
  %331 = xor <8 x i32> %330, %327
  %332 = add <8 x i32> %327, %broadcast.splat326
  %333 = add <8 x i32> %332, %331
  %334 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index328
  store <8 x i32> %333, ptr %334, align 64, !alias.scope !6
  %index.next331 = or disjoint i64 %index328, 8
  %335 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  %wide.load329.1 = load <8 x i32>, ptr %335, align 32, !invariant.load !1, !noalias !6
  %336 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  %wide.load330.1 = load <8 x i32>, ptr %336, align 32, !invariant.load !1, !noalias !6
  %337 = add <8 x i32> %wide.load330.1, %wide.load329.1
  %338 = shl <8 x i32> %wide.load330.1, %broadcast.splat316
  %339 = lshr <8 x i32> %wide.load330.1, %broadcast.splat318
  %340 = or disjoint <8 x i32> %339, %338
  %341 = xor <8 x i32> %340, %337
  %342 = add <8 x i32> %341, %337
  %343 = lshr <8 x i32> %341, %broadcast.splat320
  %344 = xor <8 x i32> %343, %342
  %345 = add <8 x i32> %344, %342
  %346 = shl <8 x i32> %344, %broadcast.splat322
  %347 = lshr <8 x i32> %344, %broadcast.splat324
  %348 = or disjoint <8 x i32> %346, %347
  %349 = xor <8 x i32> %348, %345
  %350 = add <8 x i32> %345, %broadcast.splat326
  %351 = add <8 x i32> %350, %349
  %352 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, i64 %index.next331
  store <8 x i32> %351, ptr %352, align 32, !alias.scope !6
  %index.next331.1 = add nuw nsw i64 %index328, 16
  %353 = icmp eq i64 %index.next331.1, 2048
  br i1 %353, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us, label %vector.body327, !llvm.loop !22

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split.us.us: ; preds = %vector.body346, %vector.body327
  %invar.inc9.us.us.us17.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us.us, 1
  %exitcond112 = icmp eq i64 %invar.inc9.us.us.us17.us.us, 768
  br i1 %exitcond112, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us.us, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us = phi i64 [ %invar.inc9.us.us.us17.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us19.split.us ]
  br i1 %shft.chk17, label %vector.body365, label %vector.body382

vector.body382:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, %vector.body382
  %index383 = phi i64 [ %index.next386.3, %vector.body382 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us ]
  %354 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  %wide.load384 = load <8 x i32>, ptr %354, align 64, !invariant.load !1, !noalias !6
  %355 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  %wide.load385 = load <8 x i32>, ptr %355, align 64, !invariant.load !1, !noalias !6
  %356 = add <8 x i32> %wide.load385, %wide.load384
  %357 = shl <8 x i32> %wide.load385, %broadcast.splat356
  %358 = lshr <8 x i32> %wide.load385, %broadcast.splat358
  %359 = or disjoint <8 x i32> %358, %357
  %360 = xor <8 x i32> %359, %356
  %361 = add <8 x i32> %360, %356
  %362 = lshr <8 x i32> %360, %broadcast.splat360
  %363 = xor <8 x i32> %362, %361
  %364 = add <8 x i32> %363, %361
  %365 = shl <8 x i32> %364, splat (i32 1)
  %366 = add <8 x i32> %broadcast.splat381, %365
  %367 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index383
  store <8 x i32> %366, ptr %367, align 64, !alias.scope !6
  %index.next386 = or disjoint i64 %index383, 8
  %368 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  %wide.load384.1 = load <8 x i32>, ptr %368, align 32, !invariant.load !1, !noalias !6
  %369 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  %wide.load385.1 = load <8 x i32>, ptr %369, align 32, !invariant.load !1, !noalias !6
  %370 = add <8 x i32> %wide.load385.1, %wide.load384.1
  %371 = shl <8 x i32> %wide.load385.1, %broadcast.splat356
  %372 = lshr <8 x i32> %wide.load385.1, %broadcast.splat358
  %373 = or disjoint <8 x i32> %372, %371
  %374 = xor <8 x i32> %373, %370
  %375 = add <8 x i32> %374, %370
  %376 = lshr <8 x i32> %374, %broadcast.splat360
  %377 = xor <8 x i32> %376, %375
  %378 = add <8 x i32> %377, %375
  %379 = shl <8 x i32> %378, splat (i32 1)
  %380 = add <8 x i32> %broadcast.splat381, %379
  %381 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386
  store <8 x i32> %380, ptr %381, align 32, !alias.scope !6
  %index.next386.1 = or disjoint i64 %index383, 16
  %382 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  %wide.load384.2 = load <8 x i32>, ptr %382, align 64, !invariant.load !1, !noalias !6
  %383 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  %wide.load385.2 = load <8 x i32>, ptr %383, align 64, !invariant.load !1, !noalias !6
  %384 = add <8 x i32> %wide.load385.2, %wide.load384.2
  %385 = shl <8 x i32> %wide.load385.2, %broadcast.splat356
  %386 = lshr <8 x i32> %wide.load385.2, %broadcast.splat358
  %387 = or disjoint <8 x i32> %386, %385
  %388 = xor <8 x i32> %387, %384
  %389 = add <8 x i32> %388, %384
  %390 = lshr <8 x i32> %388, %broadcast.splat360
  %391 = xor <8 x i32> %390, %389
  %392 = add <8 x i32> %391, %389
  %393 = shl <8 x i32> %392, splat (i32 1)
  %394 = add <8 x i32> %broadcast.splat381, %393
  %395 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.1
  store <8 x i32> %394, ptr %395, align 64, !alias.scope !6
  %index.next386.2 = or disjoint i64 %index383, 24
  %396 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  %wide.load384.3 = load <8 x i32>, ptr %396, align 32, !invariant.load !1, !noalias !6
  %397 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  %wide.load385.3 = load <8 x i32>, ptr %397, align 32, !invariant.load !1, !noalias !6
  %398 = add <8 x i32> %wide.load385.3, %wide.load384.3
  %399 = shl <8 x i32> %wide.load385.3, %broadcast.splat356
  %400 = lshr <8 x i32> %wide.load385.3, %broadcast.splat358
  %401 = or disjoint <8 x i32> %400, %399
  %402 = xor <8 x i32> %401, %398
  %403 = add <8 x i32> %402, %398
  %404 = lshr <8 x i32> %402, %broadcast.splat360
  %405 = xor <8 x i32> %404, %403
  %406 = add <8 x i32> %405, %403
  %407 = shl <8 x i32> %406, splat (i32 1)
  %408 = add <8 x i32> %broadcast.splat381, %407
  %409 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next386.2
  store <8 x i32> %408, ptr %409, align 32, !alias.scope !6
  %index.next386.3 = add nuw nsw i64 %index383, 32
  %410 = icmp eq i64 %index.next386.3, 2048
  br i1 %410, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split, label %vector.body382, !llvm.loop !23

vector.body365:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, %vector.body365
  %index366 = phi i64 [ %index.next369.1, %vector.body365 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us ]
  %411 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  %wide.load367 = load <8 x i32>, ptr %411, align 64, !invariant.load !1, !noalias !6
  %412 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  %wide.load368 = load <8 x i32>, ptr %412, align 64, !invariant.load !1, !noalias !6
  %413 = add <8 x i32> %wide.load368, %wide.load367
  %414 = shl <8 x i32> %wide.load368, %broadcast.splat356
  %415 = lshr <8 x i32> %wide.load368, %broadcast.splat358
  %416 = or disjoint <8 x i32> %415, %414
  %417 = xor <8 x i32> %416, %413
  %418 = add <8 x i32> %417, %413
  %419 = lshr <8 x i32> %417, %broadcast.splat360
  %420 = xor <8 x i32> %419, %418
  %421 = add <8 x i32> %420, %418
  %422 = lshr <8 x i32> %420, %broadcast.splat362
  %423 = xor <8 x i32> %422, %421
  %424 = add <8 x i32> %421, %broadcast.splat364
  %425 = add <8 x i32> %424, %423
  %426 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index366
  store <8 x i32> %425, ptr %426, align 64, !alias.scope !6
  %index.next369 = or disjoint i64 %index366, 8
  %427 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  %wide.load367.1 = load <8 x i32>, ptr %427, align 32, !invariant.load !1, !noalias !6
  %428 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  %wide.load368.1 = load <8 x i32>, ptr %428, align 32, !invariant.load !1, !noalias !6
  %429 = add <8 x i32> %wide.load368.1, %wide.load367.1
  %430 = shl <8 x i32> %wide.load368.1, %broadcast.splat356
  %431 = lshr <8 x i32> %wide.load368.1, %broadcast.splat358
  %432 = or disjoint <8 x i32> %431, %430
  %433 = xor <8 x i32> %432, %429
  %434 = add <8 x i32> %433, %429
  %435 = lshr <8 x i32> %433, %broadcast.splat360
  %436 = xor <8 x i32> %435, %434
  %437 = add <8 x i32> %436, %434
  %438 = lshr <8 x i32> %436, %broadcast.splat362
  %439 = xor <8 x i32> %438, %437
  %440 = add <8 x i32> %437, %broadcast.splat364
  %441 = add <8 x i32> %440, %439
  %442 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, i64 %index.next369
  store <8 x i32> %441, ptr %442, align 32, !alias.scope !6
  %index.next369.1 = add nuw nsw i64 %index366, 16
  %443 = icmp eq i64 %index.next369.1, 2048
  br i1 %443, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split, label %vector.body365, !llvm.loop !24

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.split.us.us.split: ; preds = %vector.body382, %vector.body365
  %invar.inc9.us.us.us17.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us16.us, 1
  %exitcond109 = icmp eq i64 %invar.inc9.us.us.us17.us, 768
  br i1 %exitcond109, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us15.us, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.us
  br i1 %shft.chk14, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21 = phi i64 [ %invar.inc9.us.us.us.us22, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us ]
  br i1 %shft.chk15, label %vector.body270, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split

vector.body270:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20, %vector.body270
  %index271 = phi i64 [ %index.next274.1, %vector.body270 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20 ]
  %444 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  %wide.load272 = load <8 x i32>, ptr %444, align 64, !invariant.load !1, !noalias !6
  %445 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  %wide.load273 = load <8 x i32>, ptr %445, align 64, !invariant.load !1, !noalias !6
  %446 = add <8 x i32> %wide.load273, %wide.load272
  %447 = shl <8 x i32> %wide.load273, %broadcast.splat259
  %448 = lshr <8 x i32> %wide.load273, %broadcast.splat261
  %449 = or disjoint <8 x i32> %448, %447
  %450 = xor <8 x i32> %449, %446
  %451 = add <8 x i32> %450, %446
  %452 = shl <8 x i32> %450, %broadcast.splat263
  %453 = xor <8 x i32> %452, %451
  %454 = add <8 x i32> %453, %451
  %455 = shl <8 x i32> %453, %broadcast.splat265
  %456 = lshr <8 x i32> %453, %broadcast.splat267
  %457 = select i1 %shft.chk17, <8 x i32> %456, <8 x i32> zeroinitializer
  %458 = or <8 x i32> %455, %457
  %459 = xor <8 x i32> %458, %454
  %460 = add <8 x i32> %454, %broadcast.splat269
  %461 = add <8 x i32> %460, %459
  %462 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index271
  store <8 x i32> %461, ptr %462, align 64, !alias.scope !6
  %index.next274 = or disjoint i64 %index271, 8
  %463 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  %wide.load272.1 = load <8 x i32>, ptr %463, align 32, !invariant.load !1, !noalias !6
  %464 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  %wide.load273.1 = load <8 x i32>, ptr %464, align 32, !invariant.load !1, !noalias !6
  %465 = add <8 x i32> %wide.load273.1, %wide.load272.1
  %466 = shl <8 x i32> %wide.load273.1, %broadcast.splat259
  %467 = lshr <8 x i32> %wide.load273.1, %broadcast.splat261
  %468 = or disjoint <8 x i32> %467, %466
  %469 = xor <8 x i32> %468, %465
  %470 = add <8 x i32> %469, %465
  %471 = shl <8 x i32> %469, %broadcast.splat263
  %472 = xor <8 x i32> %471, %470
  %473 = add <8 x i32> %472, %470
  %474 = shl <8 x i32> %472, %broadcast.splat265
  %475 = lshr <8 x i32> %472, %broadcast.splat267
  %476 = select i1 %shft.chk17, <8 x i32> %475, <8 x i32> zeroinitializer
  %477 = or <8 x i32> %474, %476
  %478 = xor <8 x i32> %477, %473
  %479 = add <8 x i32> %473, %broadcast.splat269
  %480 = add <8 x i32> %479, %478
  %481 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next274
  store <8 x i32> %480, ptr %481, align 32, !alias.scope !6
  %index.next274.1 = add nuw nsw i64 %index271, 16
  %482 = icmp eq i64 %index.next274.1, 2048
  br i1 %482, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body270, !llvm.loop !25

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20
  br i1 %shft.chk17, label %vector.body289, label %vector.body306

vector.body306:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split, %vector.body306
  %index307 = phi i64 [ %index.next310.3, %vector.body306 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split ]
  %483 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  %wide.load308 = load <8 x i32>, ptr %483, align 64, !invariant.load !1, !noalias !6
  %484 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  %wide.load309 = load <8 x i32>, ptr %484, align 64, !invariant.load !1, !noalias !6
  %485 = add <8 x i32> %wide.load309, %wide.load308
  %486 = shl <8 x i32> %wide.load309, %broadcast.splat259
  %487 = lshr <8 x i32> %wide.load309, %broadcast.splat261
  %488 = or disjoint <8 x i32> %487, %486
  %489 = xor <8 x i32> %488, %485
  %490 = add <8 x i32> %489, %485
  %491 = shl <8 x i32> %489, %broadcast.splat263
  %492 = xor <8 x i32> %491, %490
  %493 = add <8 x i32> %492, %490
  %494 = shl <8 x i32> %493, splat (i32 1)
  %495 = add <8 x i32> %broadcast.splat305, %494
  %496 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index307
  store <8 x i32> %495, ptr %496, align 64, !alias.scope !6
  %index.next310 = or disjoint i64 %index307, 8
  %497 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  %wide.load308.1 = load <8 x i32>, ptr %497, align 32, !invariant.load !1, !noalias !6
  %498 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  %wide.load309.1 = load <8 x i32>, ptr %498, align 32, !invariant.load !1, !noalias !6
  %499 = add <8 x i32> %wide.load309.1, %wide.load308.1
  %500 = shl <8 x i32> %wide.load309.1, %broadcast.splat259
  %501 = lshr <8 x i32> %wide.load309.1, %broadcast.splat261
  %502 = or disjoint <8 x i32> %501, %500
  %503 = xor <8 x i32> %502, %499
  %504 = add <8 x i32> %503, %499
  %505 = shl <8 x i32> %503, %broadcast.splat263
  %506 = xor <8 x i32> %505, %504
  %507 = add <8 x i32> %506, %504
  %508 = shl <8 x i32> %507, splat (i32 1)
  %509 = add <8 x i32> %broadcast.splat305, %508
  %510 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310
  store <8 x i32> %509, ptr %510, align 32, !alias.scope !6
  %index.next310.1 = or disjoint i64 %index307, 16
  %511 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  %wide.load308.2 = load <8 x i32>, ptr %511, align 64, !invariant.load !1, !noalias !6
  %512 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  %wide.load309.2 = load <8 x i32>, ptr %512, align 64, !invariant.load !1, !noalias !6
  %513 = add <8 x i32> %wide.load309.2, %wide.load308.2
  %514 = shl <8 x i32> %wide.load309.2, %broadcast.splat259
  %515 = lshr <8 x i32> %wide.load309.2, %broadcast.splat261
  %516 = or disjoint <8 x i32> %515, %514
  %517 = xor <8 x i32> %516, %513
  %518 = add <8 x i32> %517, %513
  %519 = shl <8 x i32> %517, %broadcast.splat263
  %520 = xor <8 x i32> %519, %518
  %521 = add <8 x i32> %520, %518
  %522 = shl <8 x i32> %521, splat (i32 1)
  %523 = add <8 x i32> %broadcast.splat305, %522
  %524 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.1
  store <8 x i32> %523, ptr %524, align 64, !alias.scope !6
  %index.next310.2 = or disjoint i64 %index307, 24
  %525 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  %wide.load308.3 = load <8 x i32>, ptr %525, align 32, !invariant.load !1, !noalias !6
  %526 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  %wide.load309.3 = load <8 x i32>, ptr %526, align 32, !invariant.load !1, !noalias !6
  %527 = add <8 x i32> %wide.load309.3, %wide.load308.3
  %528 = shl <8 x i32> %wide.load309.3, %broadcast.splat259
  %529 = lshr <8 x i32> %wide.load309.3, %broadcast.splat261
  %530 = or disjoint <8 x i32> %529, %528
  %531 = xor <8 x i32> %530, %527
  %532 = add <8 x i32> %531, %527
  %533 = shl <8 x i32> %531, %broadcast.splat263
  %534 = xor <8 x i32> %533, %532
  %535 = add <8 x i32> %534, %532
  %536 = shl <8 x i32> %535, splat (i32 1)
  %537 = add <8 x i32> %broadcast.splat305, %536
  %538 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next310.2
  store <8 x i32> %537, ptr %538, align 32, !alias.scope !6
  %index.next310.3 = add nuw nsw i64 %index307, 32
  %539 = icmp eq i64 %index.next310.3, 2048
  br i1 %539, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body306, !llvm.loop !26

vector.body289:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split, %vector.body289
  %index290 = phi i64 [ %index.next293.1, %vector.body289 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20.split ]
  %540 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  %wide.load291 = load <8 x i32>, ptr %540, align 64, !invariant.load !1, !noalias !6
  %541 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  %wide.load292 = load <8 x i32>, ptr %541, align 64, !invariant.load !1, !noalias !6
  %542 = add <8 x i32> %wide.load292, %wide.load291
  %543 = shl <8 x i32> %wide.load292, %broadcast.splat259
  %544 = lshr <8 x i32> %wide.load292, %broadcast.splat261
  %545 = or disjoint <8 x i32> %544, %543
  %546 = xor <8 x i32> %545, %542
  %547 = add <8 x i32> %546, %542
  %548 = shl <8 x i32> %546, %broadcast.splat263
  %549 = xor <8 x i32> %548, %547
  %550 = add <8 x i32> %549, %547
  %551 = lshr <8 x i32> %549, %broadcast.splat286
  %552 = xor <8 x i32> %551, %550
  %553 = add <8 x i32> %550, %broadcast.splat288
  %554 = add <8 x i32> %553, %552
  %555 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index290
  store <8 x i32> %554, ptr %555, align 64, !alias.scope !6
  %index.next293 = or disjoint i64 %index290, 8
  %556 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  %wide.load291.1 = load <8 x i32>, ptr %556, align 32, !invariant.load !1, !noalias !6
  %557 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  %wide.load292.1 = load <8 x i32>, ptr %557, align 32, !invariant.load !1, !noalias !6
  %558 = add <8 x i32> %wide.load292.1, %wide.load291.1
  %559 = shl <8 x i32> %wide.load292.1, %broadcast.splat259
  %560 = lshr <8 x i32> %wide.load292.1, %broadcast.splat261
  %561 = or disjoint <8 x i32> %560, %559
  %562 = xor <8 x i32> %561, %558
  %563 = add <8 x i32> %562, %558
  %564 = shl <8 x i32> %562, %broadcast.splat263
  %565 = xor <8 x i32> %564, %563
  %566 = add <8 x i32> %565, %563
  %567 = lshr <8 x i32> %565, %broadcast.splat286
  %568 = xor <8 x i32> %567, %566
  %569 = add <8 x i32> %566, %broadcast.splat288
  %570 = add <8 x i32> %569, %568
  %571 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, i64 %index.next293
  store <8 x i32> %570, ptr %571, align 32, !alias.scope !6
  %index.next293.1 = add nuw nsw i64 %index290, 16
  %572 = icmp eq i64 %index.next293.1, 2048
  br i1 %572, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us, label %vector.body289, !llvm.loop !27

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body306, %vector.body289, %vector.body270
  %invar.inc9.us.us.us.us22 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us21, 1
  %exitcond116 = icmp eq i64 %invar.inc9.us.us.us.us22, 768
  br i1 %exitcond116, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us20, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.us
  br i1 %shft.chk15, label %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25

broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26 = phi i64 [ %invar.inc9.us.us.us.us.us27, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us ]
  br i1 %shft.chk17, label %vector.body230, label %vector.body249

vector.body249:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, %vector.body249
  %index250 = phi i64 [ %index.next253.1, %vector.body249 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25 ]
  %573 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  %wide.load251 = load <8 x i32>, ptr %573, align 64, !invariant.load !1, !noalias !6
  %574 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  %wide.load252 = load <8 x i32>, ptr %574, align 64, !invariant.load !1, !noalias !6
  %575 = add <8 x i32> %wide.load252, %wide.load251
  %576 = shl <8 x i32> %wide.load252, %broadcast.splat219
  %577 = lshr <8 x i32> %wide.load252, %broadcast.splat221
  %578 = or disjoint <8 x i32> %577, %576
  %579 = xor <8 x i32> %578, %575
  %580 = add <8 x i32> %579, %575
  %581 = shl <8 x i32> %579, %broadcast.splat223
  %582 = lshr <8 x i32> %579, %broadcast.splat225
  %583 = or disjoint <8 x i32> %581, %582
  %584 = xor <8 x i32> %583, %580
  %585 = add <8 x i32> %584, %580
  %586 = shl <8 x i32> %585, splat (i32 1)
  %587 = add <8 x i32> %broadcast.splat248, %586
  %588 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index250
  store <8 x i32> %587, ptr %588, align 64, !alias.scope !6
  %index.next253 = or disjoint i64 %index250, 8
  %589 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  %wide.load251.1 = load <8 x i32>, ptr %589, align 32, !invariant.load !1, !noalias !6
  %590 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  %wide.load252.1 = load <8 x i32>, ptr %590, align 32, !invariant.load !1, !noalias !6
  %591 = add <8 x i32> %wide.load252.1, %wide.load251.1
  %592 = shl <8 x i32> %wide.load252.1, %broadcast.splat219
  %593 = lshr <8 x i32> %wide.load252.1, %broadcast.splat221
  %594 = or disjoint <8 x i32> %593, %592
  %595 = xor <8 x i32> %594, %591
  %596 = add <8 x i32> %595, %591
  %597 = shl <8 x i32> %595, %broadcast.splat223
  %598 = lshr <8 x i32> %595, %broadcast.splat225
  %599 = or disjoint <8 x i32> %597, %598
  %600 = xor <8 x i32> %599, %596
  %601 = add <8 x i32> %600, %596
  %602 = shl <8 x i32> %601, splat (i32 1)
  %603 = add <8 x i32> %broadcast.splat248, %602
  %604 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next253
  store <8 x i32> %603, ptr %604, align 32, !alias.scope !6
  %index.next253.1 = add nuw nsw i64 %index250, 16
  %605 = icmp eq i64 %index.next253.1, 2048
  br i1 %605, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body249, !llvm.loop !28

vector.body230:                                   ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, %vector.body230
  %index231 = phi i64 [ %index.next234.1, %vector.body230 ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25 ]
  %606 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  %wide.load232 = load <8 x i32>, ptr %606, align 64, !invariant.load !1, !noalias !6
  %607 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  %wide.load233 = load <8 x i32>, ptr %607, align 64, !invariant.load !1, !noalias !6
  %608 = add <8 x i32> %wide.load233, %wide.load232
  %609 = shl <8 x i32> %wide.load233, %broadcast.splat219
  %610 = lshr <8 x i32> %wide.load233, %broadcast.splat221
  %611 = or disjoint <8 x i32> %610, %609
  %612 = xor <8 x i32> %611, %608
  %613 = add <8 x i32> %612, %608
  %614 = shl <8 x i32> %612, %broadcast.splat223
  %615 = lshr <8 x i32> %612, %broadcast.splat225
  %616 = or disjoint <8 x i32> %614, %615
  %617 = xor <8 x i32> %616, %613
  %618 = add <8 x i32> %617, %613
  %619 = lshr <8 x i32> %617, %broadcast.splat227
  %620 = xor <8 x i32> %619, %618
  %621 = add <8 x i32> %618, %broadcast.splat229
  %622 = add <8 x i32> %621, %620
  %623 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index231
  store <8 x i32> %622, ptr %623, align 64, !alias.scope !6
  %index.next234 = or disjoint i64 %index231, 8
  %624 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  %wide.load232.1 = load <8 x i32>, ptr %624, align 32, !invariant.load !1, !noalias !6
  %625 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  %wide.load233.1 = load <8 x i32>, ptr %625, align 32, !invariant.load !1, !noalias !6
  %626 = add <8 x i32> %wide.load233.1, %wide.load232.1
  %627 = shl <8 x i32> %wide.load233.1, %broadcast.splat219
  %628 = lshr <8 x i32> %wide.load233.1, %broadcast.splat221
  %629 = or disjoint <8 x i32> %628, %627
  %630 = xor <8 x i32> %629, %626
  %631 = add <8 x i32> %630, %626
  %632 = shl <8 x i32> %630, %broadcast.splat223
  %633 = lshr <8 x i32> %630, %broadcast.splat225
  %634 = or disjoint <8 x i32> %632, %633
  %635 = xor <8 x i32> %634, %631
  %636 = add <8 x i32> %635, %631
  %637 = lshr <8 x i32> %635, %broadcast.splat227
  %638 = xor <8 x i32> %637, %636
  %639 = add <8 x i32> %636, %broadcast.splat229
  %640 = add <8 x i32> %639, %638
  %641 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, i64 %index.next234
  store <8 x i32> %640, ptr %641, align 32, !alias.scope !6
  %index.next234.1 = add nuw nsw i64 %index231, 16
  %642 = icmp eq i64 %index.next234.1, 2048
  br i1 %642, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body230, !llvm.loop !29

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body249, %vector.body230
  %invar.inc9.us.us.us.us.us27 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us26, 1
  %exitcond119 = icmp eq i64 %invar.inc9.us.us.us.us.us27, 768
  br i1 %exitcond119, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %broadcast_add_fusion.1.clone.loop_header.dim.2.preheader.us.us.us.us.us25, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.us
  br i1 %shft.chk17, label %vector.ph173, label %vector.ph196

vector.ph196:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31 = phi i64 [ %invar.inc9.us.us.us.us.us.us32, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body209

vector.body209:                                   ; preds = %vector.body209, %vector.ph196
  %index210 = phi i64 [ 0, %vector.ph196 ], [ %index.next213.1, %vector.body209 ]
  %643 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  %wide.load211 = load <8 x i32>, ptr %643, align 64, !invariant.load !1, !noalias !6
  %644 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  %wide.load212 = load <8 x i32>, ptr %644, align 64, !invariant.load !1, !noalias !6
  %645 = add <8 x i32> %wide.load212, %wide.load211
  %646 = shl <8 x i32> %wide.load212, %broadcast.splat198
  %647 = lshr <8 x i32> %wide.load212, %broadcast.splat200
  %648 = or disjoint <8 x i32> %647, %646
  %649 = xor <8 x i32> %648, %645
  %650 = add <8 x i32> %649, %645
  %651 = shl <8 x i32> %649, %broadcast.splat202
  %652 = lshr <8 x i32> %649, %broadcast.splat204
  %653 = or disjoint <8 x i32> %651, %652
  %654 = xor <8 x i32> %653, %650
  %655 = add <8 x i32> %654, %650
  %656 = shl <8 x i32> %654, %broadcast.splat206
  %657 = xor <8 x i32> %656, %655
  %658 = add <8 x i32> %655, %broadcast.splat208
  %659 = add <8 x i32> %658, %657
  %660 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index210
  store <8 x i32> %659, ptr %660, align 64, !alias.scope !6
  %index.next213 = or disjoint i64 %index210, 8
  %661 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  %wide.load211.1 = load <8 x i32>, ptr %661, align 32, !invariant.load !1, !noalias !6
  %662 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  %wide.load212.1 = load <8 x i32>, ptr %662, align 32, !invariant.load !1, !noalias !6
  %663 = add <8 x i32> %wide.load212.1, %wide.load211.1
  %664 = shl <8 x i32> %wide.load212.1, %broadcast.splat198
  %665 = lshr <8 x i32> %wide.load212.1, %broadcast.splat200
  %666 = or disjoint <8 x i32> %665, %664
  %667 = xor <8 x i32> %666, %663
  %668 = add <8 x i32> %667, %663
  %669 = shl <8 x i32> %667, %broadcast.splat202
  %670 = lshr <8 x i32> %667, %broadcast.splat204
  %671 = or disjoint <8 x i32> %669, %670
  %672 = xor <8 x i32> %671, %668
  %673 = add <8 x i32> %672, %668
  %674 = shl <8 x i32> %672, %broadcast.splat206
  %675 = xor <8 x i32> %674, %673
  %676 = add <8 x i32> %673, %broadcast.splat208
  %677 = add <8 x i32> %676, %675
  %678 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, i64 %index.next213
  store <8 x i32> %677, ptr %678, align 32, !alias.scope !6
  %index.next213.1 = add nuw nsw i64 %index210, 16
  %679 = icmp eq i64 %index.next213.1, 2048
  br i1 %679, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us, label %vector.body209, !llvm.loop !30

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us: ; preds = %vector.body209
  %invar.inc9.us.us.us.us.us.us32 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us31, 1
  %exitcond121 = icmp eq i64 %invar.inc9.us.us.us.us.us.us32, 768
  br i1 %exitcond121, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph196, !llvm.loop !12

vector.ph173:                                     ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us = phi i64 [ %invar.inc9.us.us.us.us.us.us.us, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us ], [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.split.us.split.us.split.us.split.us.split.us.us ]
  br label %vector.body188

vector.body188:                                   ; preds = %vector.body188, %vector.ph173
  %index189 = phi i64 [ 0, %vector.ph173 ], [ %index.next192.1, %vector.body188 ]
  %680 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  %wide.load190 = load <8 x i32>, ptr %680, align 64, !invariant.load !1, !noalias !6
  %681 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  %wide.load191 = load <8 x i32>, ptr %681, align 64, !invariant.load !1, !noalias !6
  %682 = add <8 x i32> %wide.load191, %wide.load190
  %683 = shl <8 x i32> %wide.load191, %broadcast.splat175
  %684 = lshr <8 x i32> %wide.load191, %broadcast.splat177
  %685 = or disjoint <8 x i32> %684, %683
  %686 = xor <8 x i32> %685, %682
  %687 = add <8 x i32> %686, %682
  %688 = shl <8 x i32> %686, %broadcast.splat179
  %689 = lshr <8 x i32> %686, %broadcast.splat181
  %690 = or disjoint <8 x i32> %688, %689
  %691 = xor <8 x i32> %690, %687
  %692 = add <8 x i32> %691, %687
  %693 = shl <8 x i32> %691, %broadcast.splat183
  %694 = lshr <8 x i32> %691, %broadcast.splat185
  %695 = or disjoint <8 x i32> %693, %694
  %696 = xor <8 x i32> %695, %692
  %697 = add <8 x i32> %692, %broadcast.splat187
  %698 = add <8 x i32> %697, %696
  %699 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index189
  store <8 x i32> %698, ptr %699, align 64, !alias.scope !6
  %index.next192 = or disjoint i64 %index189, 8
  %700 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  %wide.load190.1 = load <8 x i32>, ptr %700, align 32, !invariant.load !1, !noalias !6
  %701 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  %wide.load191.1 = load <8 x i32>, ptr %701, align 32, !invariant.load !1, !noalias !6
  %702 = add <8 x i32> %wide.load191.1, %wide.load190.1
  %703 = shl <8 x i32> %wide.load191.1, %broadcast.splat175
  %704 = lshr <8 x i32> %wide.load191.1, %broadcast.splat177
  %705 = or disjoint <8 x i32> %704, %703
  %706 = xor <8 x i32> %705, %702
  %707 = add <8 x i32> %706, %702
  %708 = shl <8 x i32> %706, %broadcast.splat179
  %709 = lshr <8 x i32> %706, %broadcast.splat181
  %710 = or disjoint <8 x i32> %708, %709
  %711 = xor <8 x i32> %710, %707
  %712 = add <8 x i32> %711, %707
  %713 = shl <8 x i32> %711, %broadcast.splat183
  %714 = lshr <8 x i32> %711, %broadcast.splat185
  %715 = or disjoint <8 x i32> %713, %714
  %716 = xor <8 x i32> %715, %712
  %717 = add <8 x i32> %712, %broadcast.splat187
  %718 = add <8 x i32> %717, %716
  %719 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04.us, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, i64 %index.next192
  store <8 x i32> %718, ptr %719, align 32, !alias.scope !6
  %index.next192.1 = add nuw nsw i64 %index189, 16
  %720 = icmp eq i64 %index.next192.1, 2048
  br i1 %720, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us, label %vector.body188, !llvm.loop !31

broadcast_add_fusion.1.clone.loop_exit.dim.2.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.split.us.us.us: ; preds = %vector.body188
  %invar.inc9.us.us.us.us.us.us.us = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02.us.us.us.us.us.us.us, 1
  %exitcond123 = icmp eq i64 %invar.inc9.us.us.us.us.us.us.us, 768
  br i1 %exitcond123, label %broadcast_add_fusion.1.clone.loop_exit.dim.1.split.us.us, label %vector.ph173, !llvm.loop !12

broadcast_add_fusion.1.clone.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split
  %broadcast_add_fusion.1.clone.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_add_fusion.1.clone.loop_exit.dim.1.split ], [ %lo_dim_0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader.preheader ]
  br label %vector.ph

vector.ph:                                        ; preds = %broadcast_add_fusion.1.clone.loop_exit.dim.2.split, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader
  %broadcast_add_fusion.1.clone.invar_address.dim.1.02 = phi i64 [ 0, %broadcast_add_fusion.1.clone.loop_header.dim.1.preheader ], [ %invar.inc9, %broadcast_add_fusion.1.clone.loop_exit.dim.2.split ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %721 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  %wide.load = load <8 x i32>, ptr %721, align 64, !invariant.load !1, !noalias !6
  %722 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  %wide.load171 = load <8 x i32>, ptr %722, align 64, !invariant.load !1, !noalias !6
  %723 = add <8 x i32> %wide.load171, %wide.load
  %724 = lshr <8 x i32> %wide.load171, %broadcast.splat
  %725 = select i1 %shft.chk11, <8 x i32> %724, <8 x i32> zeroinitializer
  %726 = xor <8 x i32> %725, %723
  %727 = add <8 x i32> %726, %723
  %728 = shl <8 x i32> %726, %broadcast.splat162
  %729 = select i1 %shft.chk12, <8 x i32> %728, <8 x i32> zeroinitializer
  %730 = lshr <8 x i32> %726, %broadcast.splat164
  %731 = select i1 %shft.chk14, <8 x i32> %730, <8 x i32> zeroinitializer
  %732 = or <8 x i32> %729, %731
  %733 = xor <8 x i32> %732, %727
  %734 = add <8 x i32> %733, %727
  %735 = shl <8 x i32> %733, %broadcast.splat166
  %736 = select i1 %shft.chk15, <8 x i32> %735, <8 x i32> zeroinitializer
  %737 = lshr <8 x i32> %733, %broadcast.splat168
  %738 = select i1 %shft.chk17, <8 x i32> %737, <8 x i32> zeroinitializer
  %739 = or <8 x i32> %736, %738
  %740 = xor <8 x i32> %739, %734
  %741 = add <8 x i32> %734, %broadcast.splat170
  %742 = add <8 x i32> %741, %740
  %743 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index
  store <8 x i32> %742, ptr %743, align 64, !alias.scope !6
  %index.next = or disjoint i64 %index, 8
  %744 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg3, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load.1 = load <8 x i32>, ptr %744, align 32, !invariant.load !1, !noalias !6
  %745 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg2, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  %wide.load171.1 = load <8 x i32>, ptr %745, align 32, !invariant.load !1, !noalias !6
  %746 = add <8 x i32> %wide.load171.1, %wide.load.1
  %747 = lshr <8 x i32> %wide.load171.1, %broadcast.splat
  %748 = select i1 %shft.chk11, <8 x i32> %747, <8 x i32> zeroinitializer
  %749 = xor <8 x i32> %748, %746
  %750 = add <8 x i32> %749, %746
  %751 = shl <8 x i32> %749, %broadcast.splat162
  %752 = select i1 %shft.chk12, <8 x i32> %751, <8 x i32> zeroinitializer
  %753 = lshr <8 x i32> %749, %broadcast.splat164
  %754 = select i1 %shft.chk14, <8 x i32> %753, <8 x i32> zeroinitializer
  %755 = or <8 x i32> %752, %754
  %756 = xor <8 x i32> %755, %750
  %757 = add <8 x i32> %756, %750
  %758 = shl <8 x i32> %756, %broadcast.splat166
  %759 = select i1 %shft.chk15, <8 x i32> %758, <8 x i32> zeroinitializer
  %760 = lshr <8 x i32> %756, %broadcast.splat168
  %761 = select i1 %shft.chk17, <8 x i32> %760, <8 x i32> zeroinitializer
  %762 = or <8 x i32> %759, %761
  %763 = xor <8 x i32> %762, %757
  %764 = add <8 x i32> %757, %broadcast.splat170
  %765 = add <8 x i32> %764, %763
  %766 = getelementptr inbounds [128 x [768 x [2048 x i32]]], ptr %arg4, i64 0, i64 %broadcast_add_fusion.1.clone.invar_address.dim.0.04, i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, i64 %index.next
  store <8 x i32> %765, ptr %766, align 32, !alias.scope !6
  %index.next.1 = add nuw nsw i64 %index, 16
  %767 = icmp eq i64 %index.next.1, 2048
  br i1 %767, label %broadcast_add_fusion.1.clone.loop_exit.dim.2.split, label %vector.body, !llvm.loop !32

broadcast_add_fusion.1.clone.loop_exit.dim.2.split: ; preds = %vector.body
  %invar.inc9 = add nuw nsw i64 %broadcast_add_fusion.1.clone.invar_address.dim.1.02, 1
  %exitcond91 = icmp eq i64 %invar.inc9, 768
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
