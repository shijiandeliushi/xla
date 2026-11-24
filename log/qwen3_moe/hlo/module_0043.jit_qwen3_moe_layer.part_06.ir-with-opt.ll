; ModuleID = '__compute_module_part_06'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@multiply_bitcast_fusion.4.clone_parallel_bounds = private unnamed_addr constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @add_rsqrt_fusion.2(ptr readonly captures(none) %0) local_unnamed_addr #0 {
add_rsqrt_fusion.2.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  br label %vector.ph

vector.ph:                                        ; preds = %vector.ph, %add_rsqrt_fusion.2.loop_body.dim.0.critedge
  %add_rsqrt_fusion.2.invar_address.dim.1.06 = phi i64 [ 0, %add_rsqrt_fusion.2.loop_body.dim.0.critedge ], [ %invar.inc3, %vector.ph ]
  %1 = getelementptr inbounds nuw [1 x [64 x [32 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 0, i64 0
  %wide.vec = load <16 x float>, ptr %1, align 64, !invariant.load !1, !noalias !5
  %strided.vec = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec8 = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %2 = fadd reassoc <8 x float> %strided.vec, zeroinitializer
  %3 = fadd reassoc <8 x float> %2, %strided.vec8
  %4 = fmul <8 x float> %3, splat (float 1.562500e-02)
  %5 = fadd <8 x float> %4, splat (float 0x3EB0C6F7A0000000)
  %6 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %5)
  %7 = fdiv <8 x float> splat (float 1.000000e+00), %6
  %8 = getelementptr inbounds nuw [1 x [64 x [32 x float]]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 0
  store <8 x float> %7, ptr %8, align 64, !alias.scope !5
  %9 = getelementptr inbounds nuw [1 x [64 x [32 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 8, i64 0
  %wide.vec.1 = load <16 x float>, ptr %9, align 64, !invariant.load !1, !noalias !5
  %strided.vec.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec8.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %10 = fadd reassoc <8 x float> %strided.vec.1, zeroinitializer
  %11 = fadd reassoc <8 x float> %10, %strided.vec8.1
  %12 = fmul <8 x float> %11, splat (float 1.562500e-02)
  %13 = fadd <8 x float> %12, splat (float 0x3EB0C6F7A0000000)
  %14 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %13)
  %15 = fdiv <8 x float> splat (float 1.000000e+00), %14
  %16 = getelementptr inbounds nuw [1 x [64 x [32 x float]]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 8
  store <8 x float> %15, ptr %16, align 32, !alias.scope !5
  %17 = getelementptr inbounds nuw [1 x [64 x [32 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 16, i64 0
  %wide.vec.2 = load <16 x float>, ptr %17, align 64, !invariant.load !1, !noalias !5
  %strided.vec.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec8.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %18 = fadd reassoc <8 x float> %strided.vec.2, zeroinitializer
  %19 = fadd reassoc <8 x float> %18, %strided.vec8.2
  %20 = fmul <8 x float> %19, splat (float 1.562500e-02)
  %21 = fadd <8 x float> %20, splat (float 0x3EB0C6F7A0000000)
  %22 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %21)
  %23 = fdiv <8 x float> splat (float 1.000000e+00), %22
  %24 = getelementptr inbounds nuw [1 x [64 x [32 x float]]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 16
  store <8 x float> %23, ptr %24, align 64, !alias.scope !5
  %25 = getelementptr inbounds nuw [1 x [64 x [32 x [2 x float]]]], ptr %arg0, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 24, i64 0
  %wide.vec.3 = load <16 x float>, ptr %25, align 64, !invariant.load !1, !noalias !5
  %strided.vec.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec8.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %26 = fadd reassoc <8 x float> %strided.vec.3, zeroinitializer
  %27 = fadd reassoc <8 x float> %26, %strided.vec8.3
  %28 = fmul <8 x float> %27, splat (float 1.562500e-02)
  %29 = fadd <8 x float> %28, splat (float 0x3EB0C6F7A0000000)
  %30 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %29)
  %31 = fdiv <8 x float> splat (float 1.000000e+00), %30
  %32 = getelementptr inbounds nuw [1 x [64 x [32 x float]]], ptr %arg1, i64 0, i64 0, i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, i64 24
  store <8 x float> %31, ptr %32, align 32, !alias.scope !5
  %invar.inc3 = add nuw nsw i64 %add_rsqrt_fusion.2.invar_address.dim.1.06, 1
  %exitcond7 = icmp eq i64 %invar.inc3, 64
  br i1 %exitcond7, label %return, label %vector.ph, !llvm.loop !8

return:                                           ; preds = %vector.ph
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.4.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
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
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.4.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.4.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.4.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.4.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.4.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.4.clone.invar_address.dim.0.03, i64 %index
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
  %22 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.4.clone.invar_address.dim.0.03, i64 %index
  %wide.load5 = load <8 x float>, ptr %22, align 32, !invariant.load !1, !noalias !11
  %23 = fmul <8 x float> %wide.load5, %21
  %24 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.4.clone.invar_address.dim.0.03, i64 %index
  store <8 x float> %23, ptr %24, align 32, !alias.scope !11
  %index.next = add nuw i64 %index, 8
  %25 = icmp eq i64 %index.next, 768
  br i1 %25, label %multiply_bitcast_fusion.4.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !14

multiply_bitcast_fusion.4.clone.loop_exit.dim.1:  ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.4.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !17

return:                                           ; preds = %multiply_bitcast_fusion.4.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.sqrt.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 6}
!1 = !{}
!2 = !{i64 16384}
!3 = !{i64 64}
!4 = !{i64 8192}
!5 = !{!6}
!6 = !{!"result slice: {index:6, offset:0, size:8192}", !7}
!7 = !{!"XLA host kernel add_rsqrt_fusion.2 AA domain"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.unroll.disable"}
!10 = !{i64 196608}
!11 = !{!12}
!12 = !{!"result slice: {index:70, offset:9261809664, size:196608}", !13}
!13 = !{!"XLA host kernel multiply_bitcast_fusion.4.clone AA domain"}
!14 = distinct !{!14, !15, !16}
!15 = !{!"llvm.loop.isvectorized", i32 1}
!16 = !{!"llvm.loop.unroll.runtime.disable"}
!17 = distinct !{!17, !9}
