; ModuleID = '__compute_module_part_01'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@multiply_bitcast_fusion.6.clone_parallel_bounds = private unnamed_addr constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @add_rsqrt_fusion.3(ptr readonly captures(none) %0) local_unnamed_addr #0 {
add_rsqrt_fusion.3.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  %wide.vec = load <16 x float>, ptr %arg0, align 64, !invariant.load !1, !noalias !5
  %strided.vec = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6 = shufflevector <16 x float> %wide.vec, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %1 = fadd reassoc <8 x float> %strided.vec, zeroinitializer
  %2 = fadd reassoc <8 x float> %1, %strided.vec6
  %3 = fmul <8 x float> %2, splat (float 0x3F40000000000000)
  %4 = fadd <8 x float> %3, splat (float 0x3EB0C6F7A0000000)
  %5 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %4)
  %6 = fdiv <8 x float> splat (float 1.000000e+00), %5
  store <8 x float> %6, ptr %arg1, align 64, !alias.scope !5
  %7 = getelementptr inbounds nuw i8, ptr %arg0, i64 64
  %wide.vec.1 = load <16 x float>, ptr %7, align 64, !invariant.load !1, !noalias !5
  %strided.vec.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.1 = shufflevector <16 x float> %wide.vec.1, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %8 = fadd reassoc <8 x float> %strided.vec.1, zeroinitializer
  %9 = fadd reassoc <8 x float> %8, %strided.vec6.1
  %10 = fmul <8 x float> %9, splat (float 0x3F40000000000000)
  %11 = fadd <8 x float> %10, splat (float 0x3EB0C6F7A0000000)
  %12 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %11)
  %13 = fdiv <8 x float> splat (float 1.000000e+00), %12
  %14 = getelementptr inbounds nuw i8, ptr %arg1, i64 32
  store <8 x float> %13, ptr %14, align 32, !alias.scope !5
  %15 = getelementptr inbounds nuw i8, ptr %arg0, i64 128
  %wide.vec.2 = load <16 x float>, ptr %15, align 64, !invariant.load !1, !noalias !5
  %strided.vec.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.2 = shufflevector <16 x float> %wide.vec.2, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %16 = fadd reassoc <8 x float> %strided.vec.2, zeroinitializer
  %17 = fadd reassoc <8 x float> %16, %strided.vec6.2
  %18 = fmul <8 x float> %17, splat (float 0x3F40000000000000)
  %19 = fadd <8 x float> %18, splat (float 0x3EB0C6F7A0000000)
  %20 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %19)
  %21 = fdiv <8 x float> splat (float 1.000000e+00), %20
  %22 = getelementptr inbounds nuw i8, ptr %arg1, i64 64
  store <8 x float> %21, ptr %22, align 64, !alias.scope !5
  %23 = getelementptr inbounds nuw i8, ptr %arg0, i64 192
  %wide.vec.3 = load <16 x float>, ptr %23, align 64, !invariant.load !1, !noalias !5
  %strided.vec.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.3 = shufflevector <16 x float> %wide.vec.3, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %24 = fadd reassoc <8 x float> %strided.vec.3, zeroinitializer
  %25 = fadd reassoc <8 x float> %24, %strided.vec6.3
  %26 = fmul <8 x float> %25, splat (float 0x3F40000000000000)
  %27 = fadd <8 x float> %26, splat (float 0x3EB0C6F7A0000000)
  %28 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %27)
  %29 = fdiv <8 x float> splat (float 1.000000e+00), %28
  %30 = getelementptr inbounds nuw i8, ptr %arg1, i64 96
  store <8 x float> %29, ptr %30, align 32, !alias.scope !5
  %31 = getelementptr inbounds nuw i8, ptr %arg0, i64 256
  %wide.vec.4 = load <16 x float>, ptr %31, align 64, !invariant.load !1, !noalias !5
  %strided.vec.4 = shufflevector <16 x float> %wide.vec.4, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.4 = shufflevector <16 x float> %wide.vec.4, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %32 = fadd reassoc <8 x float> %strided.vec.4, zeroinitializer
  %33 = fadd reassoc <8 x float> %32, %strided.vec6.4
  %34 = fmul <8 x float> %33, splat (float 0x3F40000000000000)
  %35 = fadd <8 x float> %34, splat (float 0x3EB0C6F7A0000000)
  %36 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %35)
  %37 = fdiv <8 x float> splat (float 1.000000e+00), %36
  %38 = getelementptr inbounds nuw i8, ptr %arg1, i64 128
  store <8 x float> %37, ptr %38, align 64, !alias.scope !5
  %39 = getelementptr inbounds nuw i8, ptr %arg0, i64 320
  %wide.vec.5 = load <16 x float>, ptr %39, align 64, !invariant.load !1, !noalias !5
  %strided.vec.5 = shufflevector <16 x float> %wide.vec.5, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.5 = shufflevector <16 x float> %wide.vec.5, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %40 = fadd reassoc <8 x float> %strided.vec.5, zeroinitializer
  %41 = fadd reassoc <8 x float> %40, %strided.vec6.5
  %42 = fmul <8 x float> %41, splat (float 0x3F40000000000000)
  %43 = fadd <8 x float> %42, splat (float 0x3EB0C6F7A0000000)
  %44 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %43)
  %45 = fdiv <8 x float> splat (float 1.000000e+00), %44
  %46 = getelementptr inbounds nuw i8, ptr %arg1, i64 160
  store <8 x float> %45, ptr %46, align 32, !alias.scope !5
  %47 = getelementptr inbounds nuw i8, ptr %arg0, i64 384
  %wide.vec.6 = load <16 x float>, ptr %47, align 64, !invariant.load !1, !noalias !5
  %strided.vec.6 = shufflevector <16 x float> %wide.vec.6, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.6 = shufflevector <16 x float> %wide.vec.6, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %48 = fadd reassoc <8 x float> %strided.vec.6, zeroinitializer
  %49 = fadd reassoc <8 x float> %48, %strided.vec6.6
  %50 = fmul <8 x float> %49, splat (float 0x3F40000000000000)
  %51 = fadd <8 x float> %50, splat (float 0x3EB0C6F7A0000000)
  %52 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %51)
  %53 = fdiv <8 x float> splat (float 1.000000e+00), %52
  %54 = getelementptr inbounds nuw i8, ptr %arg1, i64 192
  store <8 x float> %53, ptr %54, align 64, !alias.scope !5
  %55 = getelementptr inbounds nuw i8, ptr %arg0, i64 448
  %wide.vec.7 = load <16 x float>, ptr %55, align 64, !invariant.load !1, !noalias !5
  %strided.vec.7 = shufflevector <16 x float> %wide.vec.7, <16 x float> poison, <8 x i32> <i32 0, i32 2, i32 4, i32 6, i32 8, i32 10, i32 12, i32 14>
  %strided.vec6.7 = shufflevector <16 x float> %wide.vec.7, <16 x float> poison, <8 x i32> <i32 1, i32 3, i32 5, i32 7, i32 9, i32 11, i32 13, i32 15>
  %56 = fadd reassoc <8 x float> %strided.vec.7, zeroinitializer
  %57 = fadd reassoc <8 x float> %56, %strided.vec6.7
  %58 = fmul <8 x float> %57, splat (float 0x3F40000000000000)
  %59 = fadd <8 x float> %58, splat (float 0x3EB0C6F7A0000000)
  %60 = tail call <8 x float> @llvm.sqrt.v8f32(<8 x float> %59)
  %61 = fdiv <8 x float> splat (float 1.000000e+00), %60
  %62 = getelementptr inbounds nuw i8, ptr %arg1, i64 224
  store <8 x float> %61, ptr %62, align 32, !alias.scope !5
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.6.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !8, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !8, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !8, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.6.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.6.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.6.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.6.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.6.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.6.clone.invar_address.dim.0.03, i64 %index
  %wide.load = load <8 x float>, ptr %2, align 32, !invariant.load !1, !noalias !9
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
  %22 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.6.clone.invar_address.dim.0.03, i64 %index
  %wide.load5 = load <8 x float>, ptr %22, align 32, !invariant.load !1, !noalias !9
  %23 = fmul <8 x float> %wide.load5, %21
  %24 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.6.clone.invar_address.dim.0.03, i64 %index
  store <8 x float> %23, ptr %24, align 32, !alias.scope !9
  %index.next = add nuw i64 %index, 8
  %25 = icmp eq i64 %index.next, 768
  br i1 %25, label %multiply_bitcast_fusion.6.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !12

multiply_bitcast_fusion.6.clone.loop_exit.dim.1:  ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.6.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !15

return:                                           ; preds = %multiply_bitcast_fusion.6.clone.loop_exit.dim.1, %1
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

!0 = !{i32 1, !"xla_dylib_index", i64 1}
!1 = !{}
!2 = !{i64 256}
!3 = !{i64 64}
!4 = !{i64 512}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:0, size:256}", !7}
!7 = !{!"XLA host kernel add_rsqrt_fusion.3 AA domain"}
!8 = !{i64 196608}
!9 = !{!10}
!10 = !{!"result slice: {index:70, offset:9261416448, size:196608}", !11}
!11 = !{!"XLA host kernel multiply_bitcast_fusion.6.clone AA domain"}
!12 = distinct !{!12, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
