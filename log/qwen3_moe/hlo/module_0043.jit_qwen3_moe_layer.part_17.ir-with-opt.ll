; ModuleID = '__compute_module_part_17'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@multiply_bitcast_fusion.clone_parallel_bounds = private unnamed_addr constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none) uwtable
define void @compare-greater-than.6(ptr writeonly captures(none) initializes((0, 1)) %retval, ptr noalias readnone captures(none) %run_options, ptr noalias readonly captures(none) %params, ptr noalias readnone captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %0 = getelementptr inbounds nuw i8, ptr %params, i64 8
  %p.0.rhs.2 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %p.0.lhs.1 = load ptr, ptr %params, align 8, !dereferenceable !1, !align !1
  %1 = load i32, ptr %p.0.lhs.1, align 4, !alias.scope !2, !noalias !5
  %2 = icmp slt i32 %1, 0
  %3 = xor i32 %1, 2147483647
  %4 = select i1 %2, i32 %3, i32 %1
  %5 = load i32, ptr %p.0.rhs.2, align 4, !alias.scope !7, !noalias !5
  %6 = icmp slt i32 %5, 0
  %7 = xor i32 %5, 2147483647
  %8 = select i1 %6, i32 %7, i32 %5
  %9 = icmp sgt i32 %4, %8
  %10 = zext i1 %9 to i8
  store i8 %10, ptr %retval, align 1
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.clone(ptr readonly captures(none) %0) local_unnamed_addr #1 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !9, !dereferenceable !10, !align !11
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.clone.invar_address.dim.0.03, i64 %index
  %wide.load = load <8 x float>, ptr %2, align 32, !invariant.load !9, !noalias !12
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
  %22 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.clone.invar_address.dim.0.03, i64 %index
  %wide.load5 = load <8 x float>, ptr %22, align 32, !invariant.load !9, !noalias !12
  %23 = fmul <8 x float> %wide.load5, %21
  %24 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.clone.invar_address.dim.0.03, i64 %index
  store <8 x float> %23, ptr %24, align 32, !alias.scope !12
  %index.next = add nuw i64 %index, 8
  %25 = icmp eq i64 %index.next, 768
  br i1 %25, label %multiply_bitcast_fusion.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !15

multiply_bitcast_fusion.clone.loop_exit.dim.1:    ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !18

return:                                           ; preds = %multiply_bitcast_fusion.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "frame-pointer"="none" }
attributes #1 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 17}
!1 = !{i64 4}
!2 = !{!3}
!3 = !{!"buffer: {index:67, offset:0, size:4}", !4}
!4 = !{!"XLA global AA domain"}
!5 = !{!6}
!6 = !{!"buffer: {index:12, offset:0, size:1}", !4}
!7 = !{!8}
!8 = !{!"buffer: {index:66, offset:0, size:4}", !4}
!9 = !{}
!10 = !{i64 196608}
!11 = !{i64 64}
!12 = !{!13}
!13 = !{!"result slice: {index:70, offset:9262202880, size:196608}", !14}
!14 = !{!"XLA host kernel multiply_bitcast_fusion.clone AA domain"}
!15 = distinct !{!15, !16, !17}
!16 = !{!"llvm.loop.isvectorized", i32 1}
!17 = !{!"llvm.loop.unroll.runtime.disable"}
!18 = distinct !{!18, !19}
!19 = !{!"llvm.loop.unroll.disable"}
