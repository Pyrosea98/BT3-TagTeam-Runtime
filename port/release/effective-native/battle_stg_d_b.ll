; ModuleID = '/src/src/battle/stg_d_b.c'
source_filename = "/src/src/battle/stg_d_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gStgAnimTable = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gCommonRes = external local_unnamed_addr global i32, align 4
@gBtlStage = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_InitStage() local_unnamed_addr #0 !dbg !62 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !70
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !71
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !72
    #dbg_value(ptr addrspace(271) %3, !66, !DIExpression(), !73)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !74
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !74
  %6 = and i32 %5, -4, !dbg !75
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %6, !dbg !76
    #dbg_value(ptr addrspace(271) %7, !68, !DIExpression(), !73)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !77
  tail call void @BtlStage_Init(ptr noundef %8, ptr noundef %8) #4, !dbg !78
  ret void, !dbg !79
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !80 dso_local void @BtlStage_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_ResetAnims() local_unnamed_addr #0 !dbg !84 {
  %1 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !127
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !129
  br i1 %2, label %45, label %3, !dbg !130

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !131
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !132
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !133
    #dbg_value(ptr addrspace(271) %6, !86, !DIExpression(), !134)
    #dbg_value(ptr addrspace(271) poison, !112, !DIExpression(), !134)
    #dbg_value(i32 0, !113, !DIExpression(), !134)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !135
  %9 = icmp sgt i32 %8, 0, !dbg !136
  br i1 %9, label %10, label %45, !dbg !137

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !138
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !139
    #dbg_value(ptr addrspace(271) %12, !112, !DIExpression(), !134)
  br label %13, !dbg !140

13:                                               ; preds = %10, %40
  %14 = phi ptr addrspace(271) [ %41, %40 ], [ %12, %10 ]
  %15 = phi i32 [ %42, %40 ], [ 0, %10 ]
    #dbg_value(ptr addrspace(271) %14, !112, !DIExpression(), !134)
    #dbg_value(i32 %15, !113, !DIExpression(), !134)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !141
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !142
    #dbg_value(i32 %17, !114, !DIExpression(), !134)
  %18 = icmp slt i32 %17, 1, !dbg !143
  br i1 %18, label %40, label %19, !dbg !145

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !146
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !146
  %22 = and i32 %21, 1073741824, !dbg !148
  %23 = icmp eq i32 %22, 0, !dbg !149
  br i1 %23, label %24, label %27, !dbg !150

24:                                               ; preds = %19
  %25 = tail call i32 @BtlStage_IsObjBroken(i32 noundef %15) #4, !dbg !151
  %26 = icmp eq i32 %25, 0, !dbg !152
  br i1 %26, label %27, label %40, !dbg !153

27:                                               ; preds = %24, %19
  %28 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !154
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !154
  %30 = mul nuw nsw i32 %17, 3, !dbg !155
  %31 = add nsw i32 %30, -1, !dbg !156
  %32 = tail call ptr @StgOfsTable_Get(ptr noundef %29, i32 noundef %31) #4, !dbg !157
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !158
    #dbg_value(ptr addrspace(271) %33, !115, !DIExpression(), !159)
  %34 = tail call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef 1.000000e+00) #4, !dbg !160
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !161
  %36 = load i16, ptr addrspace(271) %35, align 2, !dbg !161
  %37 = uitofp i16 %36 to float, !dbg !162
  %38 = fmul float %34, %37, !dbg !163
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !164
  store float %38, ptr addrspace(271) %39, align 4, !dbg !165
    #dbg_value(ptr addrspace(271) %14, !112, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !134)
  br label %40, !dbg !166

40:                                               ; preds = %24, %13, %27
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !167
    #dbg_value(ptr addrspace(271) %41, !112, !DIExpression(), !134)
  %42 = add nuw nsw i32 %15, 1, !dbg !168
    #dbg_value(i32 %42, !113, !DIExpression(), !134)
  %43 = load i32, ptr addrspace(271) %7, align 4, !dbg !135
  %44 = icmp slt i32 %42, %43, !dbg !169
  br i1 %44, label %13, label %45, !dbg !170, !llvm.loop !171

45:                                               ; preds = %40, %3, %0
  ret void, !dbg !173
}

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local i32 @BtlStage_IsObjBroken(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !177 dso_local ptr @StgOfsTable_Get(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_BindAnims() local_unnamed_addr #0 !dbg !185 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !192
    #dbg_assign(i1 poison, !188, !DIExpression(), !192, ptr %1, !DIExpression(), !193)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !194
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !195
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !196
    #dbg_value(ptr addrspace(271) %4, !187, !DIExpression(), !193)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !197
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !198
  br i1 %5, label %39, label %6, !dbg !200

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !201
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !201
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !203
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !203
  %11 = icmp eq i32 %8, %10, !dbg !204
  br i1 %11, label %12, label %13, !dbg !205

12:                                               ; preds = %6
  store ptr addrspace(271) null, ptr @gStgAnimTable, align 4, !dbg !206
  br label %39, !dbg !208

13:                                               ; preds = %6
  %14 = and i32 %10, -4, !dbg !209
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %14, !dbg !210
  store ptr addrspace(271) %15, ptr @gStgAnimTable, align 4, !dbg !211
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !212
  tail call void @StgOfsTable_Relocate(ptr noundef %16) #4, !dbg !213
  %17 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !214
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !214
  %19 = tail call i32 @StgOfsTable_GetCount(ptr noundef %18) #4, !dbg !215
    #dbg_value(i32 %19, !191, !DIExpression(), !193)
    #dbg_value(i32 0, !190, !DIExpression(), !193)
  %20 = icmp sgt i32 %19, 0, !dbg !216
  br i1 %20, label %21, label %38, !dbg !218

21:                                               ; preds = %13, %21
  %22 = phi i32 [ %36, %21 ], [ 0, %13 ]
    #dbg_value(i32 %22, !190, !DIExpression(), !193)
  %23 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !219
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !219
  %25 = call ptr @StgOfsTable_Get(ptr noundef %24, i32 noundef %22) #4, !dbg !221
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !222
  store ptr addrspace(271) %26, ptr %1, align 4, !dbg !223, !DIAssignID !224
    #dbg_assign(ptr addrspace(271) %26, !188, !DIExpression(), !224, ptr %1, !DIExpression(), !193)
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %25, ptr noundef %25) #4, !dbg !225
  %27 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !226
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !226
  %29 = add nuw nsw i32 %22, 1, !dbg !227
  %30 = call ptr @StgOfsTable_Get(ptr noundef %28, i32 noundef %29) #4, !dbg !228
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !229
    #dbg_value(ptr addrspace(271) %31, !189, !DIExpression(), !193)
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !230
  %33 = and i32 %32, -4, !dbg !231
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %33, !dbg !232
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !233
  call void @Vu1Node_OrFlags(ptr noundef %35, i32 noundef 13440, i32 noundef 14080) #4, !dbg !234
  %36 = add nuw nsw i32 %22, 3, !dbg !235
    #dbg_value(i32 %36, !190, !DIExpression(), !193)
  %37 = icmp slt i32 %36, %19, !dbg !236
  br i1 %37, label %21, label %38, !dbg !237, !llvm.loop !238

38:                                               ; preds = %21, %13
  call void @StgModel_ResetAnims() #6, !dbg !241
  br label %39, !dbg !242

39:                                               ; preds = %0, %38, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !242
  ret void, !dbg !243
}

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local void @StgOfsTable_Relocate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !247 dso_local i32 @StgOfsTable_GetCount(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !250 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local void @Vu1Node_OrFlags(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgModel_ClearAnims() local_unnamed_addr #3 !dbg !257 {
  store ptr addrspace(271) null, ptr @gStgAnimTable, align 4, !dbg !258
  ret void, !dbg !259
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_UpdateAnims() local_unnamed_addr #0 !dbg !260 {
  %1 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !267
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !269
  br i1 %2, label %54, label %3, !dbg !270

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #4, !dbg !271
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !273
  %6 = load i64, ptr %5, align 8, !dbg !273
  %7 = and i64 %6, 256, !dbg !274
  %8 = icmp eq i64 %7, 0, !dbg !275
  br i1 %8, label %9, label %54, !dbg !276

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !277
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !278
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !279
    #dbg_value(ptr addrspace(271) %12, !262, !DIExpression(), !280)
    #dbg_value(ptr addrspace(271) poison, !263, !DIExpression(), !280)
    #dbg_value(i32 0, !264, !DIExpression(), !280)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !281
  %15 = icmp sgt i32 %14, 0, !dbg !283
  br i1 %15, label %16, label %54, !dbg !284

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !285
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !286
    #dbg_value(ptr addrspace(271) %18, !263, !DIExpression(), !280)
  br label %19, !dbg !287

19:                                               ; preds = %16, %49
  %20 = phi ptr addrspace(271) [ %50, %49 ], [ %18, %16 ]
  %21 = phi i32 [ %51, %49 ], [ 0, %16 ]
    #dbg_value(ptr addrspace(271) %20, !263, !DIExpression(), !280)
    #dbg_value(i32 %21, !264, !DIExpression(), !280)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !288
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !290
    #dbg_value(i32 %23, !265, !DIExpression(), !280)
  %24 = icmp slt i32 %23, 1, !dbg !291
  br i1 %24, label %49, label %25, !dbg !293

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !294
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !294
  %28 = and i32 %27, 1073741824, !dbg !296
  %29 = icmp eq i32 %28, 0, !dbg !297
  br i1 %29, label %30, label %33, !dbg !298

30:                                               ; preds = %25
  %31 = tail call i32 @BtlStage_IsObjBroken(i32 noundef %21) #4, !dbg !299
  %32 = icmp eq i32 %31, 0, !dbg !300
  br i1 %32, label %33, label %49, !dbg !301

33:                                               ; preds = %30, %25
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 28, !dbg !302
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !303
  %36 = fadd float %35, 2.000000e+00, !dbg !304
  store float %36, ptr addrspace(271) %34, align 4, !dbg !305
  %37 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !306
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !306
  %39 = mul nuw nsw i32 %23, 3, !dbg !307
  %40 = add nsw i32 %39, -1, !dbg !308
  %41 = tail call ptr @StgOfsTable_Get(ptr noundef %38, i32 noundef %40) #4, !dbg !309
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !310
    #dbg_value(ptr addrspace(271) %42, !266, !DIExpression(), !280)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !311
  %44 = load i16, ptr addrspace(271) %43, align 2, !dbg !311
  %45 = uitofp i16 %44 to float, !dbg !313
  %46 = load float, ptr addrspace(271) %34, align 4, !dbg !314
  %47 = fcmp ogt float %46, %45, !dbg !315
  br i1 %47, label %48, label %49, !dbg !316

48:                                               ; preds = %33
  store float 0.000000e+00, ptr addrspace(271) %34, align 4, !dbg !317
  br label %49, !dbg !319

49:                                               ; preds = %33, %48, %30, %19
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !320
    #dbg_value(ptr addrspace(271) %50, !263, !DIExpression(), !280)
  %51 = add nuw nsw i32 %21, 1, !dbg !321
    #dbg_value(i32 %51, !264, !DIExpression(), !280)
  %52 = load i32, ptr addrspace(271) %13, align 4, !dbg !281
  %53 = icmp slt i32 %51, %52, !dbg !322
  br i1 %53, label %19, label %54, !dbg !323, !llvm.loop !324

54:                                               ; preds = %49, %9, %3, %0
  ret void, !dbg !326
}

; Function Attrs: noimplicitfloat
declare !dbg !327 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!54, !55, !56, !57, !58, !59, !60}
!llvm.ident = !{!61}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gStgAnimTable", scope: !2, file: !13, line: 71, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !53, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/stg_d_b.c", directory: "/src")
!4 = !{!5, !9, !11, !26}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !10)
!10 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAnimTable", file: !13, line: 24, baseType: !14)
!13 = !DIFile(filename: "src/battle/stg_d_b.c", directory: "/src")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAnimTable", file: !13, line: 18, size: 160, elements: !15)
!15 = !{!16, !19, !20, !21, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !14, file: !13, line: 19, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !18)
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !14, file: !13, line: 20, baseType: !17, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !14, file: !13, line: 21, baseType: !17, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "relocated", scope: !14, file: !13, line: 22, baseType: !17, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !14, file: !13, line: 23, baseType: !23, size: 32, offset: 128)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 32, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 1)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Node", file: !28, line: 48, baseType: !29)
!28 = !DIFile(filename: "include/sys/vu1_packet.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Node", file: !28, line: 34, size: 1952, elements: !30)
!30 = !{!31, !32, !33, !34, !35, !39, !40, !41, !42, !46, !47, !48, !49}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !29, file: !28, line: 35, baseType: !17, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "popCount", scope: !29, file: !28, line: 36, baseType: !17, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !29, file: !28, line: 37, baseType: !17, size: 32, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "hasMesh", scope: !29, file: !28, line: 38, baseType: !17, size: 32, offset: 96)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !29, file: !28, line: 39, baseType: !36, size: 128, offset: 128)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 4)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !29, file: !28, line: 40, baseType: !36, size: 128, offset: 256)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !29, file: !28, line: 41, baseType: !36, size: 128, offset: 384)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !29, file: !28, line: 42, baseType: !36, size: 128, offset: 512)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !29, file: !28, line: 43, baseType: !43, size: 512, offset: 640)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 16)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !29, file: !28, line: 44, baseType: !43, size: 512, offset: 1152)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !29, file: !28, line: 45, baseType: !36, size: 128, offset: 1664)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !29, file: !28, line: 46, baseType: !36, size: 128, offset: 1792)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !29, file: !28, line: 47, baseType: !50, size: 32, offset: 1920)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 32, elements: !24)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !52)
!52 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!53 = !{!0}
!54 = !{i32 7, !"Dwarf Version", i32 4}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 2}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"uwtable", i32 2}
!59 = !{i32 1, !"MaxTLSAlign", i32 65536}
!60 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!61 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!62 = distinct !DISubprogram(name: "StgModel_InitStage", scope: !13, file: !13, line: 82, type: !63, scopeLine: 82, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !65, keyInstructions: true)
!63 = !DISubroutineType(types: !64)
!64 = !{null}
!65 = !{!66, !68}
!66 = !DILocalVariable(name: "file", scope: !62, file: !13, line: 83, type: !67)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!68 = !DILocalVariable(name: "stage", scope: !62, file: !13, line: 84, type: !69)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!70 = !DILocation(line: 83, column: 33, scope: !62)
!71 = !DILocation(line: 83, column: 45, scope: !62)
!72 = !DILocation(line: 83, column: 45, scope: !62, atomGroup: 1, atomRank: 2)
!73 = !DILocation(line: 0, scope: !62)
!74 = !DILocation(line: 84, column: 64, scope: !62)
!75 = !DILocation(line: 84, column: 76, scope: !62)
!76 = !DILocation(line: 84, column: 62, scope: !62, atomGroup: 2, atomRank: 2)
!77 = !DILocation(line: 86, column: 19, scope: !62)
!78 = !DILocation(line: 86, column: 5, scope: !62)
!79 = !DILocation(line: 87, column: 1, scope: !62, atomGroup: 3, atomRank: 1)
!80 = !DISubprogram(name: "BtlStage_Init", scope: !13, file: !13, line: 74, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!81 = !DISubroutineType(types: !82)
!82 = !{null, !83, !83}
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!84 = distinct !DISubprogram(name: "StgModel_ResetAnims", scope: !13, file: !13, line: 90, type: !63, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !85, keyInstructions: true)
!85 = !{!86, !112, !113, !114, !115}
!86 = !DILocalVariable(name: "data", scope: !84, file: !13, line: 91, type: !87)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAnimData", file: !13, line: 49, baseType: !89)
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAnimData", file: !13, line: 44, size: 128, elements: !90)
!90 = !{!91, !92, !93, !94}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !89, file: !13, line: 45, baseType: !17, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !89, file: !13, line: 46, baseType: !17, size: 32, offset: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !89, file: !13, line: 47, baseType: !17, size: 32, offset: 64)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "objDefs", scope: !89, file: !13, line: 48, baseType: !95, size: 32, offset: 96)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAnimObjDef", file: !13, line: 41, baseType: !97)
!97 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAnimObjDef", file: !13, line: 33, size: 512, elements: !98)
!98 = !{!99, !100, !101, !102, !103, !107, !108}
!99 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !97, file: !13, line: 34, baseType: !17, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !97, file: !13, line: 35, baseType: !17, size: 32, offset: 32)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !97, file: !13, line: 36, baseType: !17, size: 32, offset: 64)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !97, file: !13, line: 37, baseType: !17, size: 32, offset: 96)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !97, file: !13, line: 38, baseType: !104, size: 96, offset: 128)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 12)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !97, file: !13, line: 39, baseType: !9, size: 32, offset: 224)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !97, file: !13, line: 40, baseType: !109, size: 256, offset: 256)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 32)
!112 = !DILocalVariable(name: "def", scope: !84, file: !13, line: 92, type: !95)
!113 = !DILocalVariable(name: "i", scope: !84, file: !13, line: 93, type: !17)
!114 = !DILocalVariable(name: "anim", scope: !84, file: !13, line: 94, type: !17)
!115 = !DILocalVariable(name: "track", scope: !116, file: !13, line: 112, type: !119)
!116 = distinct !DILexicalBlock(scope: !117, file: !13, line: 111, column: 9)
!117 = distinct !DILexicalBlock(scope: !118, file: !13, line: 101, column: 42)
!118 = distinct !DILexicalBlock(scope: !84, file: !13, line: 101, column: 5)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAnimTrack", file: !13, line: 30, baseType: !121)
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAnimTrack", file: !13, line: 27, size: 112, elements: !122)
!122 = !{!123, !124}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !121, file: !13, line: 28, baseType: !104, size: 96)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !121, file: !13, line: 29, baseType: !125, size: 16, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !126)
!126 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!127 = !DILocation(line: 96, column: 9, scope: !128)
!128 = distinct !DILexicalBlock(scope: !84, file: !13, line: 96, column: 9)
!129 = !DILocation(line: 96, column: 23, scope: !128, atomGroup: 1, atomRank: 2)
!130 = !DILocation(line: 96, column: 23, scope: !128, atomGroup: 1, atomRank: 1)
!131 = !DILocation(line: 99, column: 12, scope: !84)
!132 = !DILocation(line: 99, column: 23, scope: !84)
!133 = !DILocation(line: 99, column: 23, scope: !84, atomGroup: 3, atomRank: 2)
!134 = !DILocation(line: 0, scope: !84)
!135 = !DILocation(line: 101, column: 27, scope: !118)
!136 = !DILocation(line: 101, column: 19, scope: !118, atomGroup: 26, atomRank: 1)
!137 = !DILocation(line: 101, column: 5, scope: !84, atomGroup: 27, atomRank: 1)
!138 = !DILocation(line: 100, column: 17, scope: !84)
!139 = !DILocation(line: 100, column: 17, scope: !84, atomGroup: 4, atomRank: 2)
!140 = !DILocation(line: 101, column: 5, scope: !84)
!141 = !DILocation(line: 102, column: 21, scope: !117)
!142 = !DILocation(line: 102, column: 21, scope: !117, atomGroup: 8, atomRank: 2)
!143 = !DILocation(line: 103, column: 18, scope: !144, atomGroup: 9, atomRank: 2)
!144 = distinct !DILexicalBlock(scope: !117, file: !13, line: 103, column: 13)
!145 = !DILocation(line: 103, column: 18, scope: !144, atomGroup: 9, atomRank: 1)
!146 = !DILocation(line: 107, column: 20, scope: !147)
!147 = distinct !DILexicalBlock(scope: !117, file: !13, line: 107, column: 13)
!148 = !DILocation(line: 107, column: 25, scope: !147)
!149 = !DILocation(line: 107, column: 25, scope: !147, atomGroup: 12, atomRank: 2)
!150 = !DILocation(line: 107, column: 39, scope: !147, atomGroup: 12, atomRank: 1)
!151 = !DILocation(line: 107, column: 42, scope: !147)
!152 = !DILocation(line: 107, column: 42, scope: !147, atomGroup: 13, atomRank: 2)
!153 = !DILocation(line: 107, column: 39, scope: !147, atomGroup: 13, atomRank: 1)
!154 = !DILocation(line: 112, column: 67, scope: !116)
!155 = !DILocation(line: 112, column: 87, scope: !116)
!156 = !DILocation(line: 112, column: 91, scope: !116)
!157 = !DILocation(line: 112, column: 51, scope: !116, atomGroup: 16, atomRank: 3)
!158 = !DILocation(line: 112, column: 51, scope: !116, atomGroup: 16, atomRank: 2)
!159 = !DILocation(line: 0, scope: !116)
!160 = !DILocation(line: 114, column: 26, scope: !116)
!161 = !DILocation(line: 114, column: 79, scope: !116)
!162 = !DILocation(line: 114, column: 67, scope: !116)
!163 = !DILocation(line: 114, column: 65, scope: !116, atomGroup: 17, atomRank: 2)
!164 = !DILocation(line: 114, column: 18, scope: !116)
!165 = !DILocation(line: 114, column: 24, scope: !116, atomGroup: 17, atomRank: 1)
!166 = !DILocation(line: 117, column: 5, scope: !117, atomGroup: 20, atomRank: 1)
!167 = !DILocation(line: 0, scope: !117)
!168 = !DILocation(line: 101, column: 38, scope: !118, atomGroup: 19, atomRank: 2)
!169 = !DILocation(line: 101, column: 19, scope: !118, atomGroup: 6, atomRank: 1)
!170 = !DILocation(line: 101, column: 5, scope: !84, atomGroup: 7, atomRank: 1)
!171 = distinct !{!171, !140, !172}
!172 = !DILocation(line: 117, column: 5, scope: !84)
!173 = !DILocation(line: 118, column: 1, scope: !84, atomGroup: 21, atomRank: 1)
!174 = !DISubprogram(name: "BtlStage_IsObjBroken", scope: !13, file: !13, line: 75, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{!17, !17}
!177 = !DISubprogram(name: "StgOfsTable_Get", scope: !13, file: !13, line: 77, type: !178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!178 = !DISubroutineType(types: !179)
!179 = !{!83, !180, !17}
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!181 = !DISubprogram(name: "Rand_FloatRange", scope: !182, file: !182, line: 10, type: !183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DIFile(filename: "include/sys/randf.h", directory: "/src")
!183 = !DISubroutineType(types: !184)
!184 = !{!9, !9, !9}
!185 = distinct !DISubprogram(name: "StgModel_BindAnims", scope: !13, file: !13, line: 121, type: !63, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !186, keyInstructions: true)
!186 = !{!187, !188, !189, !190, !191}
!187 = !DILocalVariable(name: "file", scope: !185, file: !13, line: 122, type: !67)
!188 = !DILocalVariable(name: "res", scope: !185, file: !13, line: 123, type: !69)
!189 = !DILocalVariable(name: "node", scope: !185, file: !13, line: 124, type: !67)
!190 = !DILocalVariable(name: "i", scope: !185, file: !13, line: 125, type: !17)
!191 = !DILocalVariable(name: "count", scope: !185, file: !13, line: 126, type: !17)
!192 = distinct !DIAssignID()
!193 = !DILocation(line: 0, scope: !185)
!194 = !DILocation(line: 122, column: 33, scope: !185)
!195 = !DILocation(line: 122, column: 45, scope: !185)
!196 = !DILocation(line: 122, column: 45, scope: !185, atomGroup: 1, atomRank: 2)
!197 = !DILocation(line: 123, column: 5, scope: !185)
!198 = !DILocation(line: 128, column: 14, scope: !199, atomGroup: 2, atomRank: 2)
!199 = distinct !DILexicalBlock(scope: !185, file: !13, line: 128, column: 9)
!200 = !DILocation(line: 128, column: 14, scope: !199, atomGroup: 2, atomRank: 1)
!201 = !DILocation(line: 131, column: 9, scope: !202)
!202 = distinct !DILexicalBlock(scope: !185, file: !13, line: 131, column: 9)
!203 = !DILocation(line: 131, column: 21, scope: !202)
!204 = !DILocation(line: 131, column: 18, scope: !202, atomGroup: 4, atomRank: 2)
!205 = !DILocation(line: 131, column: 18, scope: !202, atomGroup: 4, atomRank: 1)
!206 = !DILocation(line: 132, column: 23, scope: !207, atomGroup: 5, atomRank: 1)
!207 = distinct !DILexicalBlock(scope: !202, file: !13, line: 131, column: 30)
!208 = !DILocation(line: 133, column: 9, scope: !207, atomGroup: 6, atomRank: 1)
!209 = !DILocation(line: 135, column: 95, scope: !185)
!210 = !DILocation(line: 135, column: 81, scope: !185, atomGroup: 7, atomRank: 2)
!211 = !DILocation(line: 135, column: 19, scope: !185, atomGroup: 7, atomRank: 1)
!212 = !DILocation(line: 136, column: 26, scope: !185)
!213 = !DILocation(line: 136, column: 5, scope: !185)
!214 = !DILocation(line: 137, column: 34, scope: !185)
!215 = !DILocation(line: 137, column: 13, scope: !185, atomGroup: 8, atomRank: 2)
!216 = !DILocation(line: 138, column: 19, scope: !217, atomGroup: 28, atomRank: 1)
!217 = distinct !DILexicalBlock(scope: !185, file: !13, line: 138, column: 5)
!218 = !DILocation(line: 138, column: 5, scope: !185, atomGroup: 29, atomRank: 1)
!219 = !DILocation(line: 139, column: 31, scope: !220)
!220 = distinct !DILexicalBlock(scope: !217, file: !13, line: 138, column: 36)
!221 = !DILocation(line: 139, column: 15, scope: !220, atomGroup: 12, atomRank: 3)
!222 = !DILocation(line: 139, column: 15, scope: !220, atomGroup: 12, atomRank: 2)
!223 = !DILocation(line: 139, column: 13, scope: !220, atomGroup: 12, atomRank: 1)
!224 = distinct !DIAssignID()
!225 = !DILocation(line: 140, column: 9, scope: !220)
!226 = !DILocation(line: 141, column: 32, scope: !220)
!227 = !DILocation(line: 141, column: 49, scope: !220)
!228 = !DILocation(line: 141, column: 16, scope: !220, atomGroup: 13, atomRank: 3)
!229 = !DILocation(line: 141, column: 16, scope: !220, atomGroup: 13, atomRank: 2)
!230 = !DILocation(line: 142, column: 82, scope: !220)
!231 = !DILocation(line: 142, column: 94, scope: !220)
!232 = !DILocation(line: 142, column: 80, scope: !220)
!233 = !DILocation(line: 142, column: 25, scope: !220)
!234 = !DILocation(line: 142, column: 9, scope: !220)
!235 = !DILocation(line: 138, column: 30, scope: !217, atomGroup: 14, atomRank: 2)
!236 = !DILocation(line: 138, column: 19, scope: !217, atomGroup: 10, atomRank: 1)
!237 = !DILocation(line: 138, column: 5, scope: !185, atomGroup: 11, atomRank: 1)
!238 = distinct !{!238, !239, !240}
!239 = !DILocation(line: 138, column: 5, scope: !185)
!240 = !DILocation(line: 143, column: 5, scope: !185)
!241 = !DILocation(line: 144, column: 5, scope: !185)
!242 = !DILocation(line: 145, column: 1, scope: !185)
!243 = !DILocation(line: 145, column: 1, scope: !185, atomGroup: 16, atomRank: 1)
!244 = !DISubprogram(name: "StgOfsTable_Relocate", scope: !13, file: !13, line: 76, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubroutineType(types: !246)
!246 = !{null, !180}
!247 = !DISubprogram(name: "StgOfsTable_GetCount", scope: !13, file: !13, line: 78, type: !248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!248 = !DISubroutineType(types: !249)
!249 = !{!17, !180}
!250 = !DISubprogram(name: "Res_RelocateOffsets", scope: !13, file: !13, line: 79, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !83, !83, !83}
!253 = !DISubprogram(name: "Vu1Node_OrFlags", scope: !28, file: !28, line: 81, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !256, !51, !51}
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!257 = distinct !DISubprogram(name: "StgModel_ClearAnims", scope: !13, file: !13, line: 148, type: !63, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!258 = !DILocation(line: 149, column: 19, scope: !257, atomGroup: 1, atomRank: 1)
!259 = !DILocation(line: 150, column: 1, scope: !257, atomGroup: 2, atomRank: 1)
!260 = distinct !DISubprogram(name: "StgModel_UpdateAnims", scope: !13, file: !13, line: 153, type: !63, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !261, keyInstructions: true)
!261 = !{!262, !263, !264, !265, !266}
!262 = !DILocalVariable(name: "data", scope: !260, file: !13, line: 154, type: !87)
!263 = !DILocalVariable(name: "def", scope: !260, file: !13, line: 155, type: !95)
!264 = !DILocalVariable(name: "i", scope: !260, file: !13, line: 156, type: !17)
!265 = !DILocalVariable(name: "anim", scope: !260, file: !13, line: 157, type: !17)
!266 = !DILocalVariable(name: "track", scope: !260, file: !13, line: 158, type: !119)
!267 = !DILocation(line: 160, column: 9, scope: !268)
!268 = distinct !DILexicalBlock(scope: !260, file: !13, line: 160, column: 9)
!269 = !DILocation(line: 160, column: 23, scope: !268, atomGroup: 1, atomRank: 2)
!270 = !DILocation(line: 160, column: 23, scope: !268, atomGroup: 1, atomRank: 1)
!271 = !DILocation(line: 163, column: 9, scope: !272)
!272 = distinct !DILexicalBlock(scope: !260, file: !13, line: 163, column: 9)
!273 = !DILocation(line: 163, column: 27, scope: !272)
!274 = !DILocation(line: 163, column: 33, scope: !272)
!275 = !DILocation(line: 163, column: 33, scope: !272, atomGroup: 3, atomRank: 2)
!276 = !DILocation(line: 163, column: 33, scope: !272, atomGroup: 3, atomRank: 1)
!277 = !DILocation(line: 166, column: 12, scope: !260)
!278 = !DILocation(line: 166, column: 23, scope: !260)
!279 = !DILocation(line: 166, column: 23, scope: !260, atomGroup: 5, atomRank: 2)
!280 = !DILocation(line: 0, scope: !260)
!281 = !DILocation(line: 168, column: 27, scope: !282)
!282 = distinct !DILexicalBlock(scope: !260, file: !13, line: 168, column: 5)
!283 = !DILocation(line: 168, column: 19, scope: !282, atomGroup: 30, atomRank: 1)
!284 = !DILocation(line: 168, column: 5, scope: !260, atomGroup: 31, atomRank: 1)
!285 = !DILocation(line: 167, column: 17, scope: !260)
!286 = !DILocation(line: 167, column: 17, scope: !260, atomGroup: 6, atomRank: 2)
!287 = !DILocation(line: 168, column: 5, scope: !260)
!288 = !DILocation(line: 169, column: 21, scope: !289)
!289 = distinct !DILexicalBlock(scope: !282, file: !13, line: 168, column: 42)
!290 = !DILocation(line: 169, column: 21, scope: !289, atomGroup: 10, atomRank: 2)
!291 = !DILocation(line: 170, column: 18, scope: !292, atomGroup: 11, atomRank: 2)
!292 = distinct !DILexicalBlock(scope: !289, file: !13, line: 170, column: 13)
!293 = !DILocation(line: 170, column: 18, scope: !292, atomGroup: 11, atomRank: 1)
!294 = !DILocation(line: 174, column: 20, scope: !295)
!295 = distinct !DILexicalBlock(scope: !289, file: !13, line: 174, column: 13)
!296 = !DILocation(line: 174, column: 25, scope: !295)
!297 = !DILocation(line: 174, column: 25, scope: !295, atomGroup: 14, atomRank: 2)
!298 = !DILocation(line: 174, column: 39, scope: !295, atomGroup: 14, atomRank: 1)
!299 = !DILocation(line: 174, column: 42, scope: !295)
!300 = !DILocation(line: 174, column: 42, scope: !295, atomGroup: 15, atomRank: 2)
!301 = !DILocation(line: 174, column: 39, scope: !295, atomGroup: 15, atomRank: 1)
!302 = !DILocation(line: 178, column: 14, scope: !289)
!303 = !DILocation(line: 178, column: 20, scope: !289)
!304 = !DILocation(line: 178, column: 20, scope: !289, atomGroup: 18, atomRank: 2)
!305 = !DILocation(line: 178, column: 20, scope: !289, atomGroup: 18, atomRank: 1)
!306 = !DILocation(line: 179, column: 33, scope: !289)
!307 = !DILocation(line: 179, column: 53, scope: !289)
!308 = !DILocation(line: 179, column: 57, scope: !289)
!309 = !DILocation(line: 179, column: 17, scope: !289, atomGroup: 19, atomRank: 3)
!310 = !DILocation(line: 179, column: 17, scope: !289, atomGroup: 19, atomRank: 2)
!311 = !DILocation(line: 180, column: 25, scope: !312)
!312 = distinct !DILexicalBlock(scope: !289, file: !13, line: 180, column: 13)
!313 = !DILocation(line: 180, column: 13, scope: !312)
!314 = !DILocation(line: 180, column: 39, scope: !312)
!315 = !DILocation(line: 180, column: 32, scope: !312, atomGroup: 20, atomRank: 2)
!316 = !DILocation(line: 180, column: 32, scope: !312, atomGroup: 20, atomRank: 1)
!317 = !DILocation(line: 181, column: 24, scope: !318, atomGroup: 21, atomRank: 1)
!318 = distinct !DILexicalBlock(scope: !312, file: !13, line: 180, column: 46)
!319 = !DILocation(line: 182, column: 9, scope: !318)
!320 = !DILocation(line: 0, scope: !289)
!321 = !DILocation(line: 168, column: 38, scope: !282, atomGroup: 23, atomRank: 2)
!322 = !DILocation(line: 168, column: 19, scope: !282, atomGroup: 8, atomRank: 1)
!323 = !DILocation(line: 168, column: 5, scope: !260, atomGroup: 9, atomRank: 1)
!324 = distinct !{!324, !287, !325}
!325 = !DILocation(line: 184, column: 5, scope: !260)
!326 = !DILocation(line: 185, column: 1, scope: !260, atomGroup: 25, atomRank: 1)
!327 = !DISubprogram(name: "Battle_GetWork", scope: !13, file: !13, line: 73, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!328 = !DISubroutineType(types: !329)
!329 = !{!330}
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 64)
!331 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAnimWork", file: !13, line: 66, baseType: !332)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAnimWork", file: !13, line: 63, size: 53184, elements: !333)
!333 = !{!334, !338}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !332, file: !13, line: 64, baseType: !335, size: 53120)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 53120, elements: !336)
!336 = !{!337}
!337 = !DISubrange(count: 6640)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !332, file: !13, line: 65, baseType: !339, size: 64, offset: 53120)
!339 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !340)
!340 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
