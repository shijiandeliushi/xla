; ModuleID = '__compute_module_part_10'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@broadcast_select_fusion.clone_parallel_bounds = private unnamed_addr constant [4 x [2 x [2 x i64]]] [[2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 0, i64 8]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 8, i64 16]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 16, i64 24]], [2 x [2 x i64]] [[2 x i64] [i64 0, i64 1], [2 x i64] [i64 24, i64 32]]]
@multiply_bitcast_fusion.2.clone_parallel_bounds = private unnamed_addr constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @broadcast_select_fusion.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %lo_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 0
  %up_dim_1_gep = getelementptr inbounds [4 x [2 x [2 x i64]]], ptr @broadcast_select_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 1, i64 1
  %lo_dim_1 = load i64, ptr %lo_dim_1_gep, align 16
  %up_dim_1 = load i64, ptr %up_dim_1_gep, align 8
  %.not15 = icmp ult i64 %lo_dim_1, %up_dim_1
  br i1 %.not15, label %broadcast_select_fusion.clone.loop_header.dim.2.preheader.us, label %return

broadcast_select_fusion.clone.loop_exit.dim.2.us: ; preds = %vector.ph
  %invar.inc3.us = add nuw nsw i64 %broadcast_select_fusion.clone.invar_address.dim.1.06.us, 1
  %exitcond9.not = icmp eq i64 %invar.inc3.us, %up_dim_1
  br i1 %exitcond9.not, label %return, label %broadcast_select_fusion.clone.loop_header.dim.2.preheader.us, !llvm.loop !4

vector.ph:                                        ; preds = %vector.ph, %broadcast_select_fusion.clone.loop_header.dim.2.preheader.us
  %broadcast_select_fusion.clone.invar_address.dim.2.04.us = phi i64 [ 0, %broadcast_select_fusion.clone.loop_header.dim.2.preheader.us ], [ %invar.inc4.us, %vector.ph ]
  %broadcast.splatinsert = insertelement <8 x i64> poison, i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, i64 0
  %broadcast.splat = shufflevector <8 x i64> %broadcast.splatinsert, <8 x i64> poison, <8 x i32> zeroinitializer
  %2 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>
  %3 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>
  %4 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 16, i64 17, i64 18, i64 19, i64 20, i64 21, i64 22, i64 23>
  %5 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 24, i64 25, i64 26, i64 27, i64 28, i64 29, i64 30, i64 31>
  %6 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg0, i64 0, i64 %broadcast_select_fusion.clone.invar_address.dim.1.06.us, i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, i64 0
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 64
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 96
  %wide.load = load <8 x float>, ptr %6, align 64, !invariant.load !1, !noalias !6
  %wide.load10 = load <8 x float>, ptr %7, align 32, !invariant.load !1, !noalias !6
  %wide.load11 = load <8 x float>, ptr %8, align 64, !invariant.load !1, !noalias !6
  %wide.load12 = load <8 x float>, ptr %9, align 32, !invariant.load !1, !noalias !6
  %10 = fmul <8 x float> %wide.load, splat (float 1.250000e-01)
  %11 = fmul <8 x float> %wide.load10, splat (float 1.250000e-01)
  %12 = fmul <8 x float> %wide.load11, splat (float 1.250000e-01)
  %13 = fmul <8 x float> %wide.load12, splat (float 1.250000e-01)
  %14 = select <8 x i1> %2, <8 x float> splat (float -1.000000e+10), <8 x float> %10
  %15 = select <8 x i1> %3, <8 x float> splat (float -1.000000e+10), <8 x float> %11
  %16 = select <8 x i1> %4, <8 x float> splat (float -1.000000e+10), <8 x float> %12
  %17 = select <8 x i1> %5, <8 x float> splat (float -1.000000e+10), <8 x float> %13
  %18 = getelementptr inbounds [1 x [32 x [64 x [64 x float]]]], ptr %arg1, i64 0, i64 0, i64 %broadcast_select_fusion.clone.invar_address.dim.1.06.us, i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, i64 0
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 32
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 64
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 96
  store <8 x float> %14, ptr %18, align 64, !alias.scope !6
  store <8 x float> %15, ptr %19, align 32, !alias.scope !6
  store <8 x float> %16, ptr %20, align 64, !alias.scope !6
  store <8 x float> %17, ptr %21, align 32, !alias.scope !6
  %22 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 32, i64 33, i64 34, i64 35, i64 36, i64 37, i64 38, i64 39>
  %23 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 40, i64 41, i64 42, i64 43, i64 44, i64 45, i64 46, i64 47>
  %24 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 48, i64 49, i64 50, i64 51, i64 52, i64 53, i64 54, i64 55>
  %25 = icmp samesign ult <8 x i64> %broadcast.splat, <i64 56, i64 57, i64 58, i64 59, i64 60, i64 61, i64 62, i64 63>
  %26 = getelementptr inbounds [32 x [64 x [64 x float]]], ptr %arg0, i64 0, i64 %broadcast_select_fusion.clone.invar_address.dim.1.06.us, i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, i64 32
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 96
  %wide.load.1 = load <8 x float>, ptr %26, align 64, !invariant.load !1, !noalias !6
  %wide.load10.1 = load <8 x float>, ptr %27, align 32, !invariant.load !1, !noalias !6
  %wide.load11.1 = load <8 x float>, ptr %28, align 64, !invariant.load !1, !noalias !6
  %wide.load12.1 = load <8 x float>, ptr %29, align 32, !invariant.load !1, !noalias !6
  %30 = fmul <8 x float> %wide.load.1, splat (float 1.250000e-01)
  %31 = fmul <8 x float> %wide.load10.1, splat (float 1.250000e-01)
  %32 = fmul <8 x float> %wide.load11.1, splat (float 1.250000e-01)
  %33 = fmul <8 x float> %wide.load12.1, splat (float 1.250000e-01)
  %34 = select <8 x i1> %22, <8 x float> splat (float -1.000000e+10), <8 x float> %30
  %35 = select <8 x i1> %23, <8 x float> splat (float -1.000000e+10), <8 x float> %31
  %36 = select <8 x i1> %24, <8 x float> splat (float -1.000000e+10), <8 x float> %32
  %37 = select <8 x i1> %25, <8 x float> splat (float -1.000000e+10), <8 x float> %33
  %38 = getelementptr inbounds [1 x [32 x [64 x [64 x float]]]], ptr %arg1, i64 0, i64 0, i64 %broadcast_select_fusion.clone.invar_address.dim.1.06.us, i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 64
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 96
  store <8 x float> %34, ptr %38, align 64, !alias.scope !6
  store <8 x float> %35, ptr %39, align 32, !alias.scope !6
  store <8 x float> %36, ptr %40, align 64, !alias.scope !6
  store <8 x float> %37, ptr %41, align 32, !alias.scope !6
  %invar.inc4.us = add nuw nsw i64 %broadcast_select_fusion.clone.invar_address.dim.2.04.us, 1
  %exitcond8 = icmp eq i64 %invar.inc4.us, 64
  br i1 %exitcond8, label %broadcast_select_fusion.clone.loop_exit.dim.2.us, label %vector.ph, !llvm.loop !9

broadcast_select_fusion.clone.loop_header.dim.2.preheader.us: ; preds = %1, %broadcast_select_fusion.clone.loop_exit.dim.2.us
  %broadcast_select_fusion.clone.invar_address.dim.1.06.us = phi i64 [ %invar.inc3.us, %broadcast_select_fusion.clone.loop_exit.dim.2.us ], [ %lo_dim_1, %1 ]
  br label %vector.ph

return:                                           ; preds = %broadcast_select_fusion.clone.loop_exit.dim.2.us, %1
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.2.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !10, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !10, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !10, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.2.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.2.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.2.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.2.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.2.clone.invar_address.dim.0.03, i64 %index
  %wide.load = load <8 x float>, ptr %2, align 32, !invariant.load !1, !noalias !11
  %3 = fneg <8 x float> %wide.load
  %4 = fcmp uge <8 x float> %3, splat (float 0xC055F33340000000)
  %5 = select <8 x i1> %4, <8 x float> %3, <8 x float> splat (float 0xC055F33340000000)
  %6 = fcmp ule <8 x float> %5, splat (float 0x4056333340000000)
  %7 = select <8 x i1> %6, <8 x float> %5, <8 x float> splat (float 0x4056333340000000)
  %exp_f32.i = fmul <8 x float> %7, splat (float 0x3FF7154760000000)
  %exp_f321.i = fadd <8 x float> splat (float 5.000000e-01), %exp_f32.i
  %8 = call <8 x float> @llvm.floor.v8f32(<8 x float> %exp_f321.i)
  %9 = fcmp uge <8 x float> %8, splat (float -1.270000e+02)
  %10 = select <8 x i1> %9, <8 x float> %8, <8 x float> splat (float -1.270000e+02)
  %11 = fcmp ule <8 x float> %10, splat (float 1.270000e+02)
  %12 = select <8 x i1> %11, <8 x float> %10, <8 x float> splat (float 1.270000e+02)
  %exp_f322.i = fmul <8 x float> splat (float 0x3FE6300000000000), %12
  %13 = fsub <8 x float> %7, %exp_f322.i
  %exp_f323.i = fmul <8 x float> splat (float 0xBF2BD01060000000), %12
  %14 = fsub <8 x float> %13, %exp_f323.i
  %exp_f324.i = fmul <8 x float> %14, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i = fadd <8 x float> splat (float 0x3F56E879C0000000), %exp_f324.i
  %exp_f326.i = fmul <8 x float> %exp_f325.i, %14
  %exp_f327.i = fadd <8 x float> splat (float 0x3F81112100000000), %exp_f326.i
  %exp_f328.i = fmul <8 x float> %exp_f327.i, %14
  %exp_f329.i = fadd <8 x float> splat (float 0x3FA5553820000000), %exp_f328.i
  %exp_f3210.i = fmul <8 x float> %exp_f329.i, %14
  %exp_f3211.i = fadd <8 x float> splat (float 0x3FC5555540000000), %exp_f3210.i
  %exp_f3212.i = fmul <8 x float> %exp_f3211.i, %14
  %exp_f3213.i = fadd <8 x float> splat (float 5.000000e-01), %exp_f3212.i
  %exp_f3214.i = fmul <8 x float> %14, %14
  %exp_f3215.i = fmul <8 x float> %exp_f3213.i, %exp_f3214.i
  %exp_f3216.i = fadd <8 x float> %14, %exp_f3215.i
  %exp_f3217.i = fadd <8 x float> splat (float 1.000000e+00), %exp_f3216.i
  %15 = fptosi <8 x float> %12 to <8 x i32>
  %16 = add <8 x i32> %15, splat (i32 127)
  %17 = shl <8 x i32> %16, splat (i32 23)
  %18 = bitcast <8 x i32> %17 to <8 x float>
  %exp_f3218.i = fmul <8 x float> %exp_f3217.i, %18
  %19 = fadd <8 x float> %exp_f3218.i, splat (float 1.000000e+00)
  %20 = fdiv <8 x float> splat (float 1.000000e+00), %19
  %21 = fmul <8 x float> %wide.load, %20
  %22 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.2.clone.invar_address.dim.0.03, i64 %index
  %wide.load5 = load <8 x float>, ptr %22, align 32, !invariant.load !1, !noalias !11
  %23 = fmul <8 x float> %wide.load5, %21
  %24 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.2.clone.invar_address.dim.0.03, i64 %index
  store <8 x float> %23, ptr %24, align 32, !alias.scope !11
  %index.next = add nuw i64 %index, 8
  %25 = icmp eq i64 %index.next, 768
  br i1 %25, label %multiply_bitcast_fusion.2.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !14

multiply_bitcast_fusion.2.clone.loop_exit.dim.1:  ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.2.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !17

return:                                           ; preds = %multiply_bitcast_fusion.2.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 10}
!1 = !{}
!2 = !{i64 524288}
!3 = !{i64 64}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.unroll.disable"}
!6 = !{!7}
!7 = !{!"result slice: {index:70, offset:0, size:524288}", !8}
!8 = !{!"XLA host kernel broadcast_select_fusion.clone AA domain"}
!9 = distinct !{!9, !5}
!10 = !{i64 196608}
!11 = !{!12}
!12 = !{!"result slice: {index:70, offset:9262596096, size:196608}", !13}
!13 = !{!"XLA host kernel multiply_bitcast_fusion.2.clone AA domain"}
!14 = distinct !{!14, !15, !16}
!15 = !{!"llvm.loop.isvectorized", i32 1}
!16 = !{!"llvm.loop.unroll.runtime.disable"}
!17 = distinct !{!17, !5}
