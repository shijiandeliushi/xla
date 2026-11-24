; ModuleID = '__compute_module_part_18'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@multiply_bitcast_fusion.1.clone_parallel_bounds = private unnamed_addr constant [2 x [1 x [2 x i64]]] [[1 x [2 x i64]] [[2 x i64] [i64 0, i64 32]], [1 x [2 x i64]] [[2 x i64] [i64 32, i64 64]]]

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @slice_reduce_fusion(ptr readonly captures(none) %0) local_unnamed_addr #0 {
slice_reduce_fusion.loop_body.dim.0.critedge:
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !2, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !4, !align !3
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %slice_reduce_fusion.loop_body.dim.0.critedge
  %index = phi i64 [ 0, %slice_reduce_fusion.loop_body.dim.0.critedge ], [ %index.next, %vector.body ]
  %1 = or disjoint i64 %index, 1
  %2 = or disjoint i64 %index, 2
  %3 = or disjoint i64 %index, 3
  %4 = or disjoint i64 %index, 4
  %5 = or disjoint i64 %index, 5
  %6 = or disjoint i64 %index, 6
  %7 = or disjoint i64 %index, 7
  %8 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 0
  %9 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 0
  %10 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 0
  %11 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 0
  %12 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 0
  %13 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 0
  %14 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 0
  %15 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 0
  %16 = load float, ptr %8, align 64, !invariant.load !1, !noalias !5
  %17 = load float, ptr %9, align 64, !invariant.load !1, !noalias !5
  %18 = load float, ptr %10, align 64, !invariant.load !1, !noalias !5
  %19 = load float, ptr %11, align 64, !invariant.load !1, !noalias !5
  %20 = load float, ptr %12, align 64, !invariant.load !1, !noalias !5
  %21 = load float, ptr %13, align 64, !invariant.load !1, !noalias !5
  %22 = load float, ptr %14, align 64, !invariant.load !1, !noalias !5
  %23 = load float, ptr %15, align 64, !invariant.load !1, !noalias !5
  %24 = insertelement <8 x float> poison, float %16, i64 0
  %25 = insertelement <8 x float> %24, float %17, i64 1
  %26 = insertelement <8 x float> %25, float %18, i64 2
  %27 = insertelement <8 x float> %26, float %19, i64 3
  %28 = insertelement <8 x float> %27, float %20, i64 4
  %29 = insertelement <8 x float> %28, float %21, i64 5
  %30 = insertelement <8 x float> %29, float %22, i64 6
  %31 = insertelement <8 x float> %30, float %23, i64 7
  %32 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 1
  %33 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 1
  %34 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 1
  %35 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 1
  %36 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 1
  %37 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 1
  %38 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 1
  %39 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 1
  %40 = load float, ptr %32, align 4, !invariant.load !1, !noalias !5
  %41 = load float, ptr %33, align 4, !invariant.load !1, !noalias !5
  %42 = load float, ptr %34, align 4, !invariant.load !1, !noalias !5
  %43 = load float, ptr %35, align 4, !invariant.load !1, !noalias !5
  %44 = load float, ptr %36, align 4, !invariant.load !1, !noalias !5
  %45 = load float, ptr %37, align 4, !invariant.load !1, !noalias !5
  %46 = load float, ptr %38, align 4, !invariant.load !1, !noalias !5
  %47 = load float, ptr %39, align 4, !invariant.load !1, !noalias !5
  %48 = insertelement <8 x float> poison, float %40, i64 0
  %49 = insertelement <8 x float> %48, float %41, i64 1
  %50 = insertelement <8 x float> %49, float %42, i64 2
  %51 = insertelement <8 x float> %50, float %43, i64 3
  %52 = insertelement <8 x float> %51, float %44, i64 4
  %53 = insertelement <8 x float> %52, float %45, i64 5
  %54 = insertelement <8 x float> %53, float %46, i64 6
  %55 = insertelement <8 x float> %54, float %47, i64 7
  %56 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %31, <8 x float> %55)
  %57 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 2
  %58 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 2
  %59 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 2
  %60 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 2
  %61 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 2
  %62 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 2
  %63 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 2
  %64 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 2
  %65 = load float, ptr %57, align 8, !invariant.load !1, !noalias !5
  %66 = load float, ptr %58, align 8, !invariant.load !1, !noalias !5
  %67 = load float, ptr %59, align 8, !invariant.load !1, !noalias !5
  %68 = load float, ptr %60, align 8, !invariant.load !1, !noalias !5
  %69 = load float, ptr %61, align 8, !invariant.load !1, !noalias !5
  %70 = load float, ptr %62, align 8, !invariant.load !1, !noalias !5
  %71 = load float, ptr %63, align 8, !invariant.load !1, !noalias !5
  %72 = load float, ptr %64, align 8, !invariant.load !1, !noalias !5
  %73 = insertelement <8 x float> poison, float %65, i64 0
  %74 = insertelement <8 x float> %73, float %66, i64 1
  %75 = insertelement <8 x float> %74, float %67, i64 2
  %76 = insertelement <8 x float> %75, float %68, i64 3
  %77 = insertelement <8 x float> %76, float %69, i64 4
  %78 = insertelement <8 x float> %77, float %70, i64 5
  %79 = insertelement <8 x float> %78, float %71, i64 6
  %80 = insertelement <8 x float> %79, float %72, i64 7
  %81 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %56, <8 x float> %80)
  %82 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 3
  %83 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 3
  %84 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 3
  %85 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 3
  %86 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 3
  %87 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 3
  %88 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 3
  %89 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 3
  %90 = load float, ptr %82, align 4, !invariant.load !1, !noalias !5
  %91 = load float, ptr %83, align 4, !invariant.load !1, !noalias !5
  %92 = load float, ptr %84, align 4, !invariant.load !1, !noalias !5
  %93 = load float, ptr %85, align 4, !invariant.load !1, !noalias !5
  %94 = load float, ptr %86, align 4, !invariant.load !1, !noalias !5
  %95 = load float, ptr %87, align 4, !invariant.load !1, !noalias !5
  %96 = load float, ptr %88, align 4, !invariant.load !1, !noalias !5
  %97 = load float, ptr %89, align 4, !invariant.load !1, !noalias !5
  %98 = insertelement <8 x float> poison, float %90, i64 0
  %99 = insertelement <8 x float> %98, float %91, i64 1
  %100 = insertelement <8 x float> %99, float %92, i64 2
  %101 = insertelement <8 x float> %100, float %93, i64 3
  %102 = insertelement <8 x float> %101, float %94, i64 4
  %103 = insertelement <8 x float> %102, float %95, i64 5
  %104 = insertelement <8 x float> %103, float %96, i64 6
  %105 = insertelement <8 x float> %104, float %97, i64 7
  %106 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %81, <8 x float> %105)
  %107 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 4
  %108 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 4
  %109 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 4
  %110 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 4
  %111 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 4
  %112 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 4
  %113 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 4
  %114 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 4
  %115 = load float, ptr %107, align 16, !invariant.load !1, !noalias !5
  %116 = load float, ptr %108, align 16, !invariant.load !1, !noalias !5
  %117 = load float, ptr %109, align 16, !invariant.load !1, !noalias !5
  %118 = load float, ptr %110, align 16, !invariant.load !1, !noalias !5
  %119 = load float, ptr %111, align 16, !invariant.load !1, !noalias !5
  %120 = load float, ptr %112, align 16, !invariant.load !1, !noalias !5
  %121 = load float, ptr %113, align 16, !invariant.load !1, !noalias !5
  %122 = load float, ptr %114, align 16, !invariant.load !1, !noalias !5
  %123 = insertelement <8 x float> poison, float %115, i64 0
  %124 = insertelement <8 x float> %123, float %116, i64 1
  %125 = insertelement <8 x float> %124, float %117, i64 2
  %126 = insertelement <8 x float> %125, float %118, i64 3
  %127 = insertelement <8 x float> %126, float %119, i64 4
  %128 = insertelement <8 x float> %127, float %120, i64 5
  %129 = insertelement <8 x float> %128, float %121, i64 6
  %130 = insertelement <8 x float> %129, float %122, i64 7
  %131 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %106, <8 x float> %130)
  %132 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 5
  %133 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 5
  %134 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 5
  %135 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 5
  %136 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 5
  %137 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 5
  %138 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 5
  %139 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 5
  %140 = load float, ptr %132, align 4, !invariant.load !1, !noalias !5
  %141 = load float, ptr %133, align 4, !invariant.load !1, !noalias !5
  %142 = load float, ptr %134, align 4, !invariant.load !1, !noalias !5
  %143 = load float, ptr %135, align 4, !invariant.load !1, !noalias !5
  %144 = load float, ptr %136, align 4, !invariant.load !1, !noalias !5
  %145 = load float, ptr %137, align 4, !invariant.load !1, !noalias !5
  %146 = load float, ptr %138, align 4, !invariant.load !1, !noalias !5
  %147 = load float, ptr %139, align 4, !invariant.load !1, !noalias !5
  %148 = insertelement <8 x float> poison, float %140, i64 0
  %149 = insertelement <8 x float> %148, float %141, i64 1
  %150 = insertelement <8 x float> %149, float %142, i64 2
  %151 = insertelement <8 x float> %150, float %143, i64 3
  %152 = insertelement <8 x float> %151, float %144, i64 4
  %153 = insertelement <8 x float> %152, float %145, i64 5
  %154 = insertelement <8 x float> %153, float %146, i64 6
  %155 = insertelement <8 x float> %154, float %147, i64 7
  %156 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %131, <8 x float> %155)
  %157 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 6
  %158 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 6
  %159 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 6
  %160 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 6
  %161 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 6
  %162 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 6
  %163 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 6
  %164 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 6
  %165 = load float, ptr %157, align 8, !invariant.load !1, !noalias !5
  %166 = load float, ptr %158, align 8, !invariant.load !1, !noalias !5
  %167 = load float, ptr %159, align 8, !invariant.load !1, !noalias !5
  %168 = load float, ptr %160, align 8, !invariant.load !1, !noalias !5
  %169 = load float, ptr %161, align 8, !invariant.load !1, !noalias !5
  %170 = load float, ptr %162, align 8, !invariant.load !1, !noalias !5
  %171 = load float, ptr %163, align 8, !invariant.load !1, !noalias !5
  %172 = load float, ptr %164, align 8, !invariant.load !1, !noalias !5
  %173 = insertelement <8 x float> poison, float %165, i64 0
  %174 = insertelement <8 x float> %173, float %166, i64 1
  %175 = insertelement <8 x float> %174, float %167, i64 2
  %176 = insertelement <8 x float> %175, float %168, i64 3
  %177 = insertelement <8 x float> %176, float %169, i64 4
  %178 = insertelement <8 x float> %177, float %170, i64 5
  %179 = insertelement <8 x float> %178, float %171, i64 6
  %180 = insertelement <8 x float> %179, float %172, i64 7
  %181 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %156, <8 x float> %180)
  %182 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %index, i64 7
  %183 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %1, i64 7
  %184 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %2, i64 7
  %185 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %3, i64 7
  %186 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %4, i64 7
  %187 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %5, i64 7
  %188 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %6, i64 7
  %189 = getelementptr inbounds nuw [1 x [64 x [128 x float]]], ptr %arg0, i64 0, i64 0, i64 %7, i64 7
  %190 = load float, ptr %182, align 4, !invariant.load !1, !noalias !5
  %191 = load float, ptr %183, align 4, !invariant.load !1, !noalias !5
  %192 = load float, ptr %184, align 4, !invariant.load !1, !noalias !5
  %193 = load float, ptr %185, align 4, !invariant.load !1, !noalias !5
  %194 = load float, ptr %186, align 4, !invariant.load !1, !noalias !5
  %195 = load float, ptr %187, align 4, !invariant.load !1, !noalias !5
  %196 = load float, ptr %188, align 4, !invariant.load !1, !noalias !5
  %197 = load float, ptr %189, align 4, !invariant.load !1, !noalias !5
  %198 = insertelement <8 x float> poison, float %190, i64 0
  %199 = insertelement <8 x float> %198, float %191, i64 1
  %200 = insertelement <8 x float> %199, float %192, i64 2
  %201 = insertelement <8 x float> %200, float %193, i64 3
  %202 = insertelement <8 x float> %201, float %194, i64 4
  %203 = insertelement <8 x float> %202, float %195, i64 5
  %204 = insertelement <8 x float> %203, float %196, i64 6
  %205 = insertelement <8 x float> %204, float %197, i64 7
  %206 = tail call reassoc <8 x float> @llvm.maximum.v8f32(<8 x float> %181, <8 x float> %205)
  %207 = getelementptr inbounds nuw [1 x [64 x float]], ptr %arg1, i64 0, i64 0, i64 %index
  store <8 x float> %206, ptr %207, align 32, !alias.scope !5
  %index.next = add nuw i64 %index, 8
  %208 = icmp eq i64 %index.next, 64
  br i1 %208, label %return, label %vector.body, !llvm.loop !8

return:                                           ; preds = %vector.body
  ret ptr null
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define noalias noundef ptr @multiply_bitcast_fusion.1.clone(ptr readonly captures(none) %0) local_unnamed_addr #0 {
  %workgroup_id_gep = getelementptr inbounds nuw i8, ptr %0, i64 8
  %workgroup_id = load ptr, ptr %workgroup_id_gep, align 8
  %workgroup_id_x = load i64, ptr %workgroup_id, align 4
  %args_gep = getelementptr inbounds nuw i8, ptr %0, i64 24
  %args = load ptr, ptr %args_gep, align 8
  %arg0 = load ptr, ptr %args, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %arg1_gep = getelementptr i8, ptr %args, i64 16
  %arg1 = load ptr, ptr %arg1_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %arg2_gep = getelementptr i8, ptr %args, i64 32
  %arg2 = load ptr, ptr %arg2_gep, align 8, !invariant.load !1, !dereferenceable !11, !align !3
  %lo_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 0
  %up_dim_0_gep = getelementptr inbounds [2 x [1 x [2 x i64]]], ptr @multiply_bitcast_fusion.1.clone_parallel_bounds, i64 0, i64 %workgroup_id_x, i64 0, i64 1
  %lo_dim_0 = load i64, ptr %lo_dim_0_gep, align 16
  %up_dim_0 = load i64, ptr %up_dim_0_gep, align 8
  %.not2 = icmp ult i64 %lo_dim_0, %up_dim_0
  br i1 %.not2, label %vector.ph, label %return

vector.ph:                                        ; preds = %1, %multiply_bitcast_fusion.1.clone.loop_exit.dim.1
  %multiply_bitcast_fusion.1.clone.invar_address.dim.0.03 = phi i64 [ %invar.inc, %multiply_bitcast_fusion.1.clone.loop_exit.dim.1 ], [ %lo_dim_0, %1 ]
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = getelementptr inbounds [64 x [768 x float]], ptr %arg1, i64 0, i64 %multiply_bitcast_fusion.1.clone.invar_address.dim.0.03, i64 %index
  %wide.load = load <8 x float>, ptr %2, align 32, !invariant.load !1, !noalias !12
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
  %22 = getelementptr inbounds [64 x [768 x float]], ptr %arg0, i64 0, i64 %multiply_bitcast_fusion.1.clone.invar_address.dim.0.03, i64 %index
  %wide.load5 = load <8 x float>, ptr %22, align 32, !invariant.load !1, !noalias !12
  %23 = fmul <8 x float> %wide.load5, %21
  %24 = getelementptr inbounds [64 x [768 x float]], ptr %arg2, i64 0, i64 %multiply_bitcast_fusion.1.clone.invar_address.dim.0.03, i64 %index
  store <8 x float> %23, ptr %24, align 32, !alias.scope !12
  %index.next = add nuw i64 %index, 8
  %25 = icmp eq i64 %index.next, 768
  br i1 %25, label %multiply_bitcast_fusion.1.clone.loop_exit.dim.1, label %vector.body, !llvm.loop !15

multiply_bitcast_fusion.1.clone.loop_exit.dim.1:  ; preds = %vector.body
  %invar.inc = add nuw nsw i64 %multiply_bitcast_fusion.1.clone.invar_address.dim.0.03, 1
  %exitcond4.not = icmp eq i64 %invar.inc, %up_dim_0
  br i1 %exitcond4.not, label %return, label %vector.ph, !llvm.loop !16

return:                                           ; preds = %multiply_bitcast_fusion.1.clone.loop_exit.dim.1, %1
  ret ptr null
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.maximum.v8f32(<8 x float>, <8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "frame-pointer"="all" "prefer-vector-width"="256" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 18}
!1 = !{}
!2 = !{i64 32768}
!3 = !{i64 64}
!4 = !{i64 256}
!5 = !{!6}
!6 = !{!"result slice: {index:70, offset:9664266240, size:256}", !7}
!7 = !{!"XLA host kernel slice_reduce_fusion AA domain"}
!8 = distinct !{!8, !9, !10}
!9 = !{!"llvm.loop.isvectorized", i32 1}
!10 = !{!"llvm.loop.unroll.runtime.disable"}
!11 = !{i64 196608}
!12 = !{!13}
!13 = !{!"result slice: {index:70, offset:9262399488, size:196608}", !14}
!14 = !{!"XLA host kernel multiply_bitcast_fusion.1.clone AA domain"}
!15 = distinct !{!15, !9, !10}
!16 = distinct !{!16, !17}
!17 = !{!"llvm.loop.unroll.disable"}
