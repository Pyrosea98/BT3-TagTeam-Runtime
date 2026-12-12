; ModuleID = '/src/src/battle/eft_l_c.c'
source_filename = "/src/src/battle/eft_l_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftModelPart = type { i32, i32, i8, [7 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftAbsorbArg = type { %struct.EftAbsorbOwner, i32 }
%struct.EftAbsorbOwner = type { i32, float }

@gEftAbsorbClass = external global [24 x i8], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_DrawOne(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) local_unnamed_addr #0 !dbg !78 {
    #dbg_value(i32 %0, !122, !DIExpression(), !176)
    #dbg_value(ptr %1, !123, !DIExpression(), !176)
    #dbg_value(ptr %2, !124, !DIExpression(), !176)
    #dbg_value(ptr %3, !125, !DIExpression(), !176)
    #dbg_value(ptr %4, !126, !DIExpression(), !176)
    #dbg_value(ptr %5, !127, !DIExpression(), !176)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !177
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !178
    #dbg_value(ptr addrspace(271) %8, !128, !DIExpression(), !176)
    #dbg_value(i32 0, !166, !DIExpression(), !176)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2116
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2120
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1520
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2124
  br label %15, !dbg !179

15:                                               ; preds = %6, %43
  %16 = phi i64 [ 0, %6 ], [ %44, %43 ]
    #dbg_value(i64 %16, !166, !DIExpression(), !176)
  %17 = load ptr addrspace(271), ptr %2, align 4, !dbg !180
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !181
  %19 = trunc nuw nsw i64 %16 to i32, !dbg !182
  %20 = shl nuw nsw i32 1, %19, !dbg !182
  %21 = and i32 %18, %20, !dbg !183
  %22 = icmp eq i32 %21, 0, !dbg !184
  br i1 %22, label %43, label %23, !dbg !185

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw %struct.EftModelPart, ptr %9, i64 %16, !dbg !186
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !187
    #dbg_value(ptr addrspace(271) %25, !168, !DIExpression(), !188)
    #dbg_value(i32 0, !167, !DIExpression(), !176)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 1
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !189
  %28 = icmp eq i8 %27, 0, !dbg !190
  br i1 %28, label %43, label %29, !dbg !191

29:                                               ; preds = %23, %38
  %30 = phi i32 [ %39, %38 ], [ 0, %23 ]
    #dbg_value(i32 %30, !167, !DIExpression(), !176)
  %31 = load i32, ptr addrspace(271) %10, align 4, !dbg !192
  %32 = and i32 %31, 2, !dbg !193
  %33 = load i32, ptr addrspace(271) %11, align 4, !dbg !194
  %34 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %3, i32 noundef %0, i32 noundef %19, i32 noundef %30, i32 noundef %32, i32 noundef 0, i32 noundef %33) #4, !dbg !195
    #dbg_value(i32 %34, !173, !DIExpression(), !196)
  %35 = icmp eq i32 %34, 0, !dbg !197
  br i1 %35, label %38, label %36, !dbg !199

36:                                               ; preds = %29
  %37 = load float, ptr addrspace(271) %14, align 4, !dbg !200
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %3, ptr noundef %13, ptr noundef %4, ptr noundef %5, i32 noundef %0, i32 noundef 0, i32 noundef 3, i32 noundef %19, i32 noundef %30, i32 noundef %34, float noundef %37) #4, !dbg !202
  br label %38, !dbg !203

38:                                               ; preds = %36, %29
  %39 = add nuw nsw i32 %30, 1, !dbg !204
    #dbg_value(i32 %39, !167, !DIExpression(), !176)
  %40 = load i8, ptr addrspace(271) %26, align 1, !dbg !189
  %41 = zext i8 %40 to i32, !dbg !205
  %42 = icmp samesign ult i32 %39, %41, !dbg !206
  br i1 %42, label %29, label %43, !dbg !207, !llvm.loop !208

43:                                               ; preds = %38, %23, %15
  %44 = add nuw nsw i64 %16, 1, !dbg !211
    #dbg_value(i64 %44, !166, !DIExpression(), !176)
  %45 = icmp eq i64 %44, 19, !dbg !212
  br i1 %45, label %46, label %15, !dbg !213, !llvm.loop !214

46:                                               ; preds = %43
  ret void, !dbg !217
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !221 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !225 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !249
    #dbg_assign(i1 poison, !247, !DIExpression(), !249, ptr %3, !DIExpression(), !250)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !251
    #dbg_assign(i1 poison, !248, !DIExpression(), !251, ptr %4, !DIExpression(), !250)
    #dbg_value(ptr %0, !235, !DIExpression(), !250)
    #dbg_value(ptr %1, !236, !DIExpression(), !250)
  %5 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #4, !dbg !252
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !253
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !254
    #dbg_value(ptr addrspace(271) %7, !237, !DIExpression(), !250)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !255
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !256
    #dbg_value(ptr addrspace(271) %9, !243, !DIExpression(), !250)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !257
    #dbg_value(ptr addrspace(271) %10, !244, !DIExpression(), !250)
  %11 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !258
    #dbg_value(ptr addrspace(271) %11, !246, !DIExpression(), !250)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !259
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !260
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !261
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 2144) #4, !dbg !262
  %14 = load i64, ptr %1, align 4, !dbg !263
  store i64 %14, ptr addrspace(271) %10, align 4, !dbg !263
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !264
  %16 = load i32, ptr %15, align 4, !dbg !265
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2112, !dbg !266
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !267
  %18 = lshr i64 %14, 32, !dbg !268
  %19 = trunc nuw i64 %18 to i32, !dbg !268
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2124, !dbg !269
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !270
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2116, !dbg !271
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !272
  %23 = or i32 %22, 1, !dbg !273
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !274
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !275
  store ptr addrspace(271) %11, ptr addrspace(271) %24, align 4, !dbg !276
  %25 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !277
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !278
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !279
  tail call void @EftEmit_InitState(ptr noundef %25, ptr noundef %27) #4, !dbg !280
  %28 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !281
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !282
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 792, !dbg !283
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !284
  tail call void @EftEmit_InitState(ptr noundef %29, ptr noundef %31) #4, !dbg !285
  %32 = load i32, ptr addrspace(271) %21, align 4, !dbg !286
  %33 = or i32 %32, 8, !dbg !287
  store i32 %33, ptr addrspace(271) %21, align 4, !dbg !288
  %34 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !289
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !290
  %36 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %35) #4, !dbg !291
  %37 = sitofp i32 %36 to float, !dbg !292
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2132, !dbg !293
  store float %37, ptr addrspace(271) %38, align 4, !dbg !294
  %39 = load i32, ptr addrspace(271) %10, align 4, !dbg !295
  %40 = icmp eq i32 %39, 0, !dbg !296
  br i1 %40, label %47, label %41, !dbg !297

41:                                               ; preds = %2
  %42 = add i32 %39, -2, !dbg !298
  %43 = icmp ult i32 %42, 14, !dbg !299
  br i1 %43, label %44, label %47, !dbg !300

44:                                               ; preds = %41
  %45 = shl nuw nsw i32 %39, 20, !dbg !301
  %46 = add nsw i32 %45, -1048576, !dbg !301
  br label %47, !dbg !302

47:                                               ; preds = %44, %41, %2
  %48 = phi i32 [ 2048, %2 ], [ %46, %44 ], [ 4096, %41 ], !dbg !303
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %48) #4, !dbg !304
  %49 = load i32, ptr addrspace(271) %17, align 4, !dbg !305
  %50 = icmp eq i32 %49, 0, !dbg !307
  %51 = load i32, ptr addrspace(271) %10, align 4, !dbg !308
  br i1 %50, label %52, label %60, !dbg !309

52:                                               ; preds = %47
  tail call void @BtlCharApi_GetNodePos(i32 noundef %51, i32 noundef 54, ptr noundef %12) #4, !dbg !310
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !312
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !313
  tail call void @Vec4_Set(ptr noundef %54, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #4, !dbg !314
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2120, !dbg !315
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !316
  %57 = or i32 %56, 1, !dbg !317
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !318
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1520, !dbg !319
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !320
  tail call void @EftEmit_SetNode(ptr noundef %59, i32 noundef 0, i32 noundef 54, ptr noundef null) #4, !dbg !321
  br label %77, !dbg !322

60:                                               ; preds = %47
  tail call void @BtlCharApi_GetNodePos(i32 noundef %51, i32 noundef 21, ptr noundef %12) #4, !dbg !323
  %61 = load i32, ptr addrspace(271) %10, align 4, !dbg !325
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !326
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !327
  tail call void @BtlCharApi_GetNodePos(i32 noundef %61, i32 noundef 35, ptr noundef %63) #4, !dbg !328
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2120, !dbg !329
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !330
  %66 = or i32 %65, 2, !dbg !331
  store i32 %66, ptr addrspace(271) %64, align 4, !dbg !332
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1520, !dbg !333
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !334
  tail call void @EftEmit_SetNode(ptr noundef %68, i32 noundef 1, i32 noundef 54, ptr noundef null) #4, !dbg !335
  %69 = load i32, ptr addrspace(271) %10, align 4, !dbg !336
  call void @BtlCharApi_GetNodePos(i32 noundef %69, i32 noundef 20, ptr noundef nonnull %3) #4, !dbg !337
  %70 = load i32, ptr addrspace(271) %10, align 4, !dbg !338
  call void @BtlCharApi_GetNodePos(i32 noundef %70, i32 noundef 34, ptr noundef nonnull %4) #4, !dbg !339
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !340
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !341
  call void @Vec3_Sub(ptr noundef %72, ptr noundef %12, ptr noundef nonnull %3) #4, !dbg !342
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !343
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !344
  call void @Vec3_Sub(ptr noundef %74, ptr noundef %12, ptr noundef nonnull %4) #4, !dbg !345
  call void @Vec3_Normalize(ptr noundef %72, ptr noundef %72) #4, !dbg !346
  call void @Vec3_Normalize(ptr noundef %74, ptr noundef %74) #4, !dbg !347
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !348
  store float 1.000000e+00, ptr addrspace(271) %75, align 4, !dbg !349
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !350
  store float 1.000000e+00, ptr addrspace(271) %76, align 4, !dbg !351
  br label %77

77:                                               ; preds = %60, %52
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !352
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !352
  ret void, !dbg !353
}

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !357 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !360 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !363 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !384 {
    #dbg_value(ptr %0, !388, !DIExpression(), !391)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !392
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !393
    #dbg_value(ptr addrspace(271) %3, !389, !DIExpression(), !391)
    #dbg_value(ptr addrspace(271) %3, !390, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !391)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !394
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !394
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !395
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !396
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !397
  tail call void @EftEmit_TermState(ptr noundef %6, ptr noundef %8) #4, !dbg !398
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !399
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !400
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 792, !dbg !401
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !402
  tail call void @EftEmit_TermState(ptr noundef %10, ptr noundef %12) #4, !dbg !403
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2116, !dbg !404
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !405
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2112, !dbg !406
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !406
  %16 = icmp eq i32 %15, 0, !dbg !408
  br i1 %16, label %17, label %20, !dbg !409

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !410
    #dbg_value(ptr addrspace(271) %18, !390, !DIExpression(), !391)
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !411
  tail call void @EftCharSlot_ClearAbsorb(i32 noundef %19) #4, !dbg !413
  br label %20, !dbg !414

20:                                               ; preds = %17, %1
  ret void, !dbg !415
}

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !417 dso_local void @EftCharSlot_ClearAbsorb(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !420 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !429
    #dbg_assign(i1 poison, !426, !DIExpression(), !429, ptr %2, !DIExpression(), !430)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !431
    #dbg_assign(i1 poison, !427, !DIExpression(), !431, ptr %3, !DIExpression(), !430)
    #dbg_value(ptr %0, !422, !DIExpression(), !430)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !432
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !433
    #dbg_value(ptr addrspace(271) %5, !423, !DIExpression(), !430)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !434
    #dbg_value(ptr addrspace(271) %6, !424, !DIExpression(), !430)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !435
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !436
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !437
  %8 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef 3) #4, !dbg !439
  %9 = icmp eq i32 %8, 0, !dbg !440
  br i1 %9, label %13, label %10, !dbg !441

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2116
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !442
  br label %99, !dbg !441

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2112, !dbg !444
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !444
  %16 = icmp eq i32 %15, 0, !dbg !447
  %17 = load i32, ptr addrspace(271) %6, align 4, !dbg !448
  %18 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !448
  br i1 %16, label %19, label %34, !dbg !449

19:                                               ; preds = %13
  tail call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef 54, ptr noundef %18) #4, !dbg !450
  %20 = load i32, ptr addrspace(271) %6, align 4, !dbg !452
  %21 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %20, i64 noundef 1024) #4, !dbg !454
  %22 = icmp eq i32 %21, 0, !dbg !455
  br i1 %22, label %29, label %23, !dbg !456

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2120, !dbg !457
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !459
  %26 = or i32 %25, 1, !dbg !460
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !461
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1520, !dbg !462
    #dbg_value(ptr addrspace(271) %27, !425, !DIExpression(), !430)
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !463
  tail call void @EftEmit_SetNode(ptr noundef %28, i32 noundef 0, i32 noundef 54, ptr noundef null) #4, !dbg !464
  br label %51, !dbg !465

29:                                               ; preds = %19
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1520, !dbg !466
    #dbg_value(ptr addrspace(271) %30, !425, !DIExpression(), !430)
  %31 = load i32, ptr addrspace(271) %6, align 4, !dbg !468
  %32 = tail call i32 @BtlCharApi_ObjTestAttr(i32 noundef %31, i64 noundef 4096) #4, !dbg !469
  %33 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !470
  br label %51

34:                                               ; preds = %13
  tail call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef 21, ptr noundef %18) #4, !dbg !471
  %35 = load i32, ptr addrspace(271) %6, align 4, !dbg !473
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !474
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !475
  tail call void @BtlCharApi_GetNodePos(i32 noundef %35, i32 noundef 35, ptr noundef %37) #4, !dbg !476
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2120, !dbg !477
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !478
  %40 = or i32 %39, 2, !dbg !479
  store i32 %40, ptr addrspace(271) %38, align 4, !dbg !480
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1520, !dbg !481
    #dbg_value(ptr addrspace(271) %41, !425, !DIExpression(), !430)
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !482
  tail call void @EftEmit_SetNode(ptr noundef %42, i32 noundef 1, i32 noundef 54, ptr noundef null) #4, !dbg !483
  %43 = load i32, ptr addrspace(271) %6, align 4, !dbg !484
  call void @BtlCharApi_GetNodePos(i32 noundef %43, i32 noundef 20, ptr noundef nonnull %2) #4, !dbg !485
  %44 = load i32, ptr addrspace(271) %6, align 4, !dbg !486
  call void @BtlCharApi_GetNodePos(i32 noundef %44, i32 noundef 34, ptr noundef nonnull %3) #4, !dbg !487
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !488
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !489
  call void @Vec3_Sub(ptr noundef %46, ptr noundef %18, ptr noundef nonnull %2) #4, !dbg !490
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !491
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !492
  call void @Vec3_Sub(ptr noundef %48, ptr noundef %37, ptr noundef nonnull %3) #4, !dbg !493
  call void @Vec3_Normalize(ptr noundef %46, ptr noundef %46) #4, !dbg !494
  call void @Vec3_Normalize(ptr noundef %48, ptr noundef %48) #4, !dbg !495
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !496
  store float 1.000000e+00, ptr addrspace(271) %49, align 4, !dbg !497
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !498
  store float 1.000000e+00, ptr addrspace(271) %50, align 4, !dbg !499
  br label %51

51:                                               ; preds = %23, %29, %34
  %52 = phi ptr [ %28, %23 ], [ %33, %29 ], [ %42, %34 ], !dbg !470
    #dbg_value(ptr addrspace(271) poison, !425, !DIExpression(), !430)
  %53 = load i32, ptr addrspace(271) %6, align 4, !dbg !500
  call void @EftEmit_RefreshFixedNodes(i32 noundef %53, ptr noundef %52) #4, !dbg !501
  %54 = load i32, ptr addrspace(271) %14, align 4, !dbg !502
  %55 = icmp eq i32 %54, 0, !dbg !504
  br i1 %55, label %75, label %56, !dbg !505

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32
    #dbg_value(i32 0, !428, !DIExpression(), !430)
    #dbg_value(i32 0, !428, !DIExpression(), !430)
  %60 = load i32, ptr addrspace(271) %6, align 4, !dbg !506
  %61 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !510
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !511
  %63 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !512
  %64 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !513
  %65 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !514
  call void @EftAbsorb_DrawOne(i32 noundef %60, ptr noundef nonnull %0, ptr noundef %62, ptr noundef %63, ptr noundef %64, ptr noundef %65) #6, !dbg !515
    #dbg_value(i32 1, !428, !DIExpression(), !430)
  %66 = load i32, ptr addrspace(271) %6, align 4, !dbg !506
  %67 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !510
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !511
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 792, !dbg !516
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !512
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !517
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !513
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !518
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !514
  call void @EftAbsorb_DrawOne(i32 noundef %66, ptr noundef nonnull %0, ptr noundef %68, ptr noundef %70, ptr noundef %72, ptr noundef %74) #6, !dbg !515
    #dbg_value(i32 2, !428, !DIExpression(), !430)
  br label %85, !dbg !519

75:                                               ; preds = %51
  %76 = load i32, ptr addrspace(271) %6, align 4, !dbg !521
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !523
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !523
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !524
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76, !dbg !525
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !526
  %82 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !527
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !528
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !529
  call void @EftAbsorb_DrawOne(i32 noundef %76, ptr noundef nonnull %0, ptr noundef %79, ptr noundef %81, ptr noundef %82, ptr noundef %84) #6, !dbg !530
  br label %85, !dbg !531

85:                                               ; preds = %56, %75
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2116, !dbg !519
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !519
  %88 = and i32 %87, 2, !dbg !532
  %89 = icmp eq i32 %88, 0, !dbg !533
  br i1 %89, label %99, label %90, !dbg !534

90:                                               ; preds = %85
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2128, !dbg !535
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !537
  %93 = fadd float %92, 1.000000e+00, !dbg !538
  store float %93, ptr addrspace(271) %91, align 4, !dbg !539
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2132, !dbg !540
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !540
  %96 = fcmp ult float %93, %95, !dbg !542
  br i1 %96, label %99, label %97, !dbg !543

97:                                               ; preds = %90
  %98 = or i32 %87, 4, !dbg !544
  store i32 %98, ptr addrspace(271) %86, align 4, !dbg !546
  br label %99, !dbg !547

99:                                               ; preds = %10, %85, %97, %90
  %100 = phi i32 [ %12, %10 ], [ %87, %85 ], [ %98, %97 ], [ %87, %90 ], !dbg !442
  %101 = and i32 %100, 4, !dbg !548
  %102 = icmp eq i32 %101, 0, !dbg !549
  br i1 %102, label %104, label %103, !dbg !550

103:                                              ; preds = %99
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #4, !dbg !551
  br label %104, !dbg !553

104:                                              ; preds = %103, %99
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !554
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !554
  ret void, !dbg !555
}

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !559 dso_local i32 @BtlCharApi_ObjTestAttr(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @EftEmit_RefreshFixedNodes(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !568 {
    #dbg_value(ptr %0, !570, !DIExpression(), !572)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !573
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !574
    #dbg_value(ptr addrspace(271) %3, !571, !DIExpression(), !572)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2116, !dbg !575
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !575
  %6 = and i32 %5, 32, !dbg !577
  %7 = icmp eq i32 %6, 0, !dbg !578
  br i1 %7, label %8, label %19, !dbg !579

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 32, !dbg !580
  store i32 %9, ptr addrspace(271) %4, align 4, !dbg !582
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !583
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !583
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !584
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !585
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !586
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #4, !dbg !587
  %15 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !588
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !589
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 792, !dbg !590
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !591
  tail call void @EftEmit_KillAll(ptr noundef %16, ptr noundef %18) #4, !dbg !592
  br label %19, !dbg !593

19:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #4, !dbg !594
  ret void, !dbg !595
}

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !597 {
    #dbg_value(ptr %0, !599, !DIExpression(), !601)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !602
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !603
    #dbg_value(ptr addrspace(271) %3, !600, !DIExpression(), !601)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2116, !dbg !604
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !604
  %6 = and i32 %5, 16, !dbg !606
  %7 = icmp eq i32 %6, 0, !dbg !607
  br i1 %7, label %31, label %8, !dbg !608

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !609
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !609
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !612
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !613
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !614
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #4, !dbg !615
  %15 = icmp eq i32 %14, 0, !dbg !616
  br i1 %15, label %16, label %25, !dbg !617

16:                                               ; preds = %8
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2112, !dbg !618
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !618
  %19 = icmp eq i32 %18, 0, !dbg !621
  %20 = load i32, ptr addrspace(271) %4, align 4, !dbg !622
  br i1 %19, label %21, label %23, !dbg !623

21:                                               ; preds = %16
  %22 = and i32 %20, -9, !dbg !624
  br label %28, !dbg !626

23:                                               ; preds = %16
  %24 = or i32 %20, 2, !dbg !627
  br label %28

25:                                               ; preds = %8
  %26 = load i32, ptr addrspace(271) %4, align 4, !dbg !629
  %27 = or i32 %26, 8, !dbg !631
  br label %28

28:                                               ; preds = %21, %23, %25
  %29 = phi i32 [ %22, %21 ], [ %24, %23 ], [ %27, %25 ]
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2120, !dbg !632
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !633
  br label %31, !dbg !634

31:                                               ; preds = %28, %1
  %32 = phi i32 [ %29, %28 ], [ %5, %1 ], !dbg !635
  %33 = or i32 %32, 16, !dbg !636
  store i32 %33, ptr addrspace(271) %4, align 4, !dbg !637
  ret void, !dbg !638
}

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftAbsorb_Nop() local_unnamed_addr #3 !dbg !642 {
  ret void, !dbg !645
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorbMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !646 {
    #dbg_value(ptr %0, !651, !DIExpression(), !660)
    #dbg_value(ptr %1, !652, !DIExpression(), !660)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !661
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !662
    #dbg_value(ptr addrspace(271) %4, !653, !DIExpression(), !660)
    #dbg_value(i64 804, !657, !DIExpression(), !663)
  %5 = tail call i32 @BtlPool_GetCurrent() #4, !dbg !664
    #dbg_value(i32 %5, !659, !DIExpression(), !663)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 804) #4, !dbg !665
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !666
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !667
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 804) #4, !dbg !668
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !669
    #dbg_value(ptr addrspace(271) %9, !654, !DIExpression(), !660)
  %10 = load i32, ptr %1, align 4, !dbg !670
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 11) #4, !dbg !671
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !672
    #dbg_value(ptr addrspace(271) %12, !655, !DIExpression(), !660)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 800, !dbg !673
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !674
  %14 = icmp eq ptr addrspace(271) %12, null, !dbg !675
  br i1 %14, label %17, label %15, !dbg !677

15:                                               ; preds = %2
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !678
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, i32 noundef 0, ptr noundef %11, i32 noundef 2, i32 noundef 1) #4, !dbg !680
  br label %17, !dbg !681

17:                                               ; preds = %15, %2
  %18 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 2144) #4, !dbg !682
    #dbg_value(ptr addrspace(271) poison, !656, !DIExpression(), !660)
  %19 = load i32, ptr %1, align 4, !dbg !683
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !684
  %21 = load i32, ptr %20, align 4, !dbg !684
  tail call void @EftChar_SetList(i32 noundef %19, i32 noundef %21, ptr noundef %18) #4, !dbg !685
  ret void, !dbg !686
}

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @EftChar_SetList(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorbMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !705 {
    #dbg_value(ptr %0, !707, !DIExpression(), !714)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !715
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !716
    #dbg_value(ptr addrspace(271) %3, !708, !DIExpression(), !714)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !717
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !719
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !719
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !720
  br i1 %7, label %11, label %8, !dbg !721

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !722
  tail call void @EftEmit_FreeSet(ptr noundef %9) #4, !dbg !724
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !725
  br label %11, !dbg !726

11:                                               ; preds = %8, %1
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %4, %1 ], !dbg !725
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !727
  br i1 %13, label %17, label %14, !dbg !728

14:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %12, !709, !DIExpression(), !729)
  %15 = tail call i32 @BtlPool_GetCurrent() #4, !dbg !730
    #dbg_value(i32 %15, !713, !DIExpression(), !729)
  %16 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !731
  tail call void @BtlPool_Free(i32 noundef %15, ptr noundef %16) #4, !dbg !732
  br label %17, !dbg !733

17:                                               ; preds = %14, %11
  ret void, !dbg !734
}

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorbMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !739 {
    #dbg_value(ptr %0, !741, !DIExpression(), !743)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !744
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !745
    #dbg_value(ptr addrspace(271) %3, !742, !DIExpression(), !743)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !746
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 800, !dbg !748
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !748
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !749
  br i1 %7, label %10, label %8, !dbg !750

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !751
  tail call void @EftEmit_BeginFrame(ptr noundef %9) #4, !dbg !753
  br label %10, !dbg !754

10:                                               ; preds = %8, %1
  ret void, !dbg !755
}

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAbsorb_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !757 {
  %2 = alloca %struct.EftAbsorbArg, align 8, !DIAssignID !767
    #dbg_assign(i1 poison, !763, !DIExpression(), !767, ptr %2, !DIExpression(), !768)
    #dbg_value(ptr %0, !762, !DIExpression(), !768)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !769
  %3 = load i64, ptr %0, align 4, !dbg !770
  store i64 %3, ptr %2, align 8, !dbg !770, !DIAssignID !771
    #dbg_assign(i1 poison, !763, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !771, ptr %2, !DIExpression(), !768)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !772
  store i32 0, ptr %4, align 8, !dbg !773, !DIAssignID !774
    #dbg_assign(i32 0, !763, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !774, ptr %4, !DIExpression(), !768)
  %5 = trunc i64 %3 to i32, !dbg !775
  %6 = tail call ptr @EftCharSlot_GetAbsorb(i32 noundef %5) #4, !dbg !777
  %7 = icmp eq ptr %6, null, !dbg !778
  br i1 %7, label %8, label %18, !dbg !779

8:                                                ; preds = %1
  %9 = tail call ptr @EftChar_GetList(i32 noundef %5, i32 noundef 9) #4, !dbg !780
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !781
    #dbg_value(ptr addrspace(271) %10, !764, !DIExpression(), !768)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !782
  br i1 %11, label %18, label %12, !dbg !784

12:                                               ; preds = %8
  %13 = call ptr @BtlTaskList_AddTail(ptr noundef %9, ptr noundef nonnull @gEftAbsorbClass, ptr noundef nonnull %2) #4, !dbg !785
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !786
    #dbg_value(ptr addrspace(271) %14, !765, !DIExpression(), !768)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !787
  br i1 %15, label %18, label %16, !dbg !789

16:                                               ; preds = %12
  %17 = load i32, ptr %2, align 8, !dbg !790
  call void @EftCharSlot_SetAbsorb(i32 noundef %17, ptr noundef %13) #4, !dbg !791
  br label %18, !dbg !792

18:                                               ; preds = %12, %8, %1, %16
  %19 = phi i32 [ 1, %16 ], [ 0, %1 ], [ 0, %8 ], [ 0, %12 ], !dbg !768
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !793
  ret i32 %19, !dbg !794
}

; Function Attrs: noimplicitfloat
declare !dbg !795 dso_local ptr @EftCharSlot_GetAbsorb(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !798 dso_local ptr @EftChar_GetList(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !799 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local void @EftCharSlot_SetAbsorb(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAbsorb_Stop(i32 noundef %0) local_unnamed_addr #0 !dbg !805 {
    #dbg_value(i32 %0, !809, !DIExpression(), !812)
  %2 = tail call ptr @EftCharSlot_GetAbsorb(i32 noundef %0) #4, !dbg !813
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !814
    #dbg_value(ptr addrspace(271) %3, !810, !DIExpression(), !812)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !815
  br i1 %4, label %14, label %5, !dbg !817

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !818
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !819
    #dbg_value(ptr addrspace(271) %7, !811, !DIExpression(), !812)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2116, !dbg !820
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !820
  %10 = and i32 %9, 1, !dbg !822
  %11 = icmp eq i32 %10, 0, !dbg !823
  br i1 %11, label %14, label %12, !dbg !824

12:                                               ; preds = %5
  %13 = or i32 %9, 2, !dbg !825
  store i32 %13, ptr addrspace(271) %8, align 4, !dbg !826
  br label %14, !dbg !827

14:                                               ; preds = %5, %1, %12
  %15 = phi i32 [ 0, %1 ], [ 1, %12 ], [ 0, %5 ], !dbg !812
  ret i32 %15, !dbg !828
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAbsorb_StartHands(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !829 {
  %2 = alloca %struct.EftAbsorbArg, align 8, !DIAssignID !836
    #dbg_assign(i1 poison, !834, !DIExpression(), !836, ptr %2, !DIExpression(), !837)
    #dbg_value(ptr %0, !833, !DIExpression(), !837)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !838
  %3 = load i64, ptr %0, align 4, !dbg !839
  store i64 %3, ptr %2, align 8, !dbg !839, !DIAssignID !840
    #dbg_assign(i1 poison, !834, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !840, ptr %2, !DIExpression(), !837)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !841
  store i32 1, ptr %4, align 8, !dbg !842, !DIAssignID !843
    #dbg_assign(i32 1, !834, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !843, ptr %4, !DIExpression(), !837)
  %5 = trunc i64 %3 to i32, !dbg !844
  %6 = tail call ptr @EftChar_GetList(i32 noundef %5, i32 noundef 9) #4, !dbg !845
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !846
    #dbg_value(ptr addrspace(271) %7, !835, !DIExpression(), !837)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !847
  br i1 %8, label %11, label %9, !dbg !849

9:                                                ; preds = %1
  %10 = call ptr @BtlTaskList_AddTail(ptr noundef %6, ptr noundef nonnull @gEftAbsorbClass, ptr noundef nonnull %2) #4, !dbg !850
  br label %11, !dbg !852

11:                                               ; preds = %9, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !853
  ret void, !dbg !854
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!70, !71, !72, !73, !74, !75, !76}
!llvm.ident = !{!77}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_l_c.c", directory: "/src")
!2 = !{!3, !4}
!3 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!4 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbsorbModel", file: !6, line: 308, baseType: !7)
!6 = !DIFile(filename: "include/battle/eft_l.h", directory: "/src")
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbsorbModel", file: !6, line: 304, size: 6432, elements: !8)
!8 = !{!9, !67, !68}
!9 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !7, file: !6, line: 305, baseType: !10, size: 6368)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModel", file: !6, line: 115, baseType: !11)
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModel", file: !6, line: 109, size: 6368, elements: !12)
!12 = !{!13, !17, !20, !43, !63}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !11, file: !6, line: 110, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !3)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !11, file: !6, line: 111, baseType: !18, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !19)
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !11, file: !6, line: 112, baseType: !21, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelNode", file: !6, line: 100, baseType: !23)
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelNode", file: !6, line: 94, size: 512, elements: !24)
!24 = !{!25, !31, !32, !36, !39}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !23, file: !6, line: 95, baseType: !26, size: 72)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 72, elements: !29)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !28)
!28 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!29 = !{!30}
!30 = !DISubrange(count: 9)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !23, file: !6, line: 96, baseType: !27, size: 8, offset: 72)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !23, file: !6, line: 97, baseType: !33, size: 112, offset: 80)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 112, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 14)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !23, file: !6, line: 98, baseType: !37, size: 32, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !38)
!38 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !23, file: !6, line: 99, baseType: !40, size: 288, offset: 224)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 288, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 36)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !11, file: !6, line: 113, baseType: !44, size: 2432, offset: 96)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 2432, elements: !61)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelPart", file: !6, line: 107, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelPart", file: !6, line: 102, size: 128, elements: !47)
!47 = !{!48, !55, !56, !57}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !46, file: !6, line: 103, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelPartDef", file: !6, line: 92, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelPartDef", file: !6, line: 89, size: 16, elements: !52)
!52 = !{!53, !54}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !51, file: !6, line: 90, baseType: !27, size: 8)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !51, file: !6, line: 91, baseType: !27, size: 8, offset: 8)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !46, file: !6, line: 104, baseType: !18, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !46, file: !6, line: 105, baseType: !27, size: 8, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !46, file: !6, line: 106, baseType: !58, size: 56, offset: 72)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 56, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 7)
!61 = !{!62}
!62 = !DISubrange(count: 19)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !11, file: !6, line: 114, baseType: !64, size: 3840, offset: 2528)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 3840, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 480)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk31C", scope: !7, file: !6, line: 306, baseType: !18, size: 32, offset: 6368)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !7, file: !6, line: 307, baseType: !69, size: 32, offset: 6400)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!70 = !{i32 7, !"Dwarf Version", i32 4}
!71 = !{i32 2, !"Debug Info Version", i32 3}
!72 = !{i32 1, !"wchar_size", i32 2}
!73 = !{i32 8, !"PIC Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 1, !"MaxTLSAlign", i32 65536}
!76 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!77 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!78 = distinct !DISubprogram(name: "EftAbsorb_DrawOne", scope: !79, file: !79, line: 59, type: !80, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !121, keyInstructions: true)
!79 = !DIFile(filename: "src/battle/eft_l_c.c", directory: "/src")
!80 = !DISubroutineType(types: !81)
!81 = !{null, !18, !82, !111, !112, !120, !120}
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 64)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !6, line: 45, baseType: !84)
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !6, line: 31, size: 512, elements: !85)
!85 = !{!86, !87, !88, !91, !92, !93, !94, !95, !104, !108, !110}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !84, file: !6, line: 32, baseType: !27, size: 8)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !84, file: !6, line: 33, baseType: !27, size: 8, offset: 8)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !84, file: !6, line: 34, baseType: !89, size: 16, offset: 16)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !16, line: 16, baseType: !90)
!90 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !84, file: !6, line: 35, baseType: !15, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !84, file: !6, line: 37, baseType: !89, size: 16, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !84, file: !6, line: 39, baseType: !89, size: 16, offset: 80)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !84, file: !6, line: 40, baseType: !18, size: 32, offset: 96)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !84, file: !6, line: 41, baseType: !96, size: 128, offset: 128)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !97, line: 13, baseType: !98)
!97 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !97, line: 8, size: 128, elements: !99)
!99 = !{!100, !101, !102, !103}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !98, file: !97, line: 9, baseType: !38, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !98, file: !97, line: 10, baseType: !38, size: 32, offset: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !98, file: !97, line: 11, baseType: !38, size: 32, offset: 64)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !98, file: !97, line: 12, baseType: !38, size: 32, offset: 96)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !84, file: !6, line: 42, baseType: !105, size: 192, offset: 256)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 192, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 24)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !84, file: !6, line: 43, baseType: !109, size: 32, offset: 448)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !84, file: !6, line: 44, baseType: !18, size: 32, offset: 480)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftModelInst", file: !6, line: 86, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftModelInst", file: !6, line: 84, size: 5728, elements: !115)
!115 = !{!116}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !114, file: !6, line: 85, baseType: !117, size: 5728)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 5728, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 716)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !166, !167, !168, !173}
!122 = !DILocalVariable(name: "objId", arg: 1, scope: !78, file: !79, line: 59, type: !18)
!123 = !DILocalVariable(name: "task", arg: 2, scope: !78, file: !79, line: 59, type: !82)
!124 = !DILocalVariable(name: "model", arg: 3, scope: !78, file: !79, line: 59, type: !111)
!125 = !DILocalVariable(name: "inst", arg: 4, scope: !78, file: !79, line: 59, type: !112)
!126 = !DILocalVariable(name: "pos", arg: 5, scope: !78, file: !79, line: 59, type: !120)
!127 = !DILocalVariable(name: "dir", arg: 6, scope: !78, file: !79, line: 59, type: !120)
!128 = !DILocalVariable(name: "w", scope: !78, file: !79, line: 60, type: !129)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbsorb", file: !6, line: 335, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbsorb", file: !6, line: 319, size: 17152, elements: !132)
!132 = !{!133, !137, !138, !144, !146, !148, !152, !156, !157, !158, !159, !160, !161, !162}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !131, file: !6, line: 320, baseType: !134, size: 256)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 256, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 2)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !131, file: !6, line: 321, baseType: !134, size: 256, offset: 256)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !131, file: !6, line: 322, baseType: !139, size: 64, offset: 512)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbsorbOwner", file: !6, line: 291, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbsorbOwner", file: !6, line: 288, size: 64, elements: !141)
!141 = !{!142, !143}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !140, file: !6, line: 289, baseType: !18, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !140, file: !6, line: 290, baseType: !37, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !131, file: !6, line: 323, baseType: !145, size: 32, offset: 576)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "inst", scope: !131, file: !6, line: 324, baseType: !147, size: 11456, offset: 608)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 11456, elements: !135)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk5E4", scope: !131, file: !6, line: 325, baseType: !149, size: 96, offset: 12064)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 96, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 12)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk5F0", scope: !131, file: !6, line: 326, baseType: !153, size: 4736, offset: 12160)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 4736, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 592)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "hands", scope: !131, file: !6, line: 327, baseType: !18, size: 32, offset: 16896)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !131, file: !6, line: 328, baseType: !15, size: 32, offset: 16928)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk848", scope: !131, file: !6, line: 329, baseType: !15, size: 32, offset: 16960)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !131, file: !6, line: 331, baseType: !37, size: 32, offset: 16992)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !131, file: !6, line: 332, baseType: !37, size: 32, offset: 17024)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !131, file: !6, line: 333, baseType: !37, size: 32, offset: 17056)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk858", scope: !131, file: !6, line: 334, baseType: !163, size: 64, offset: 17088)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 64, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 8)
!166 = !DILocalVariable(name: "part", scope: !78, file: !79, line: 61, type: !18)
!167 = !DILocalVariable(name: "sub", scope: !78, file: !79, line: 62, type: !18)
!168 = !DILocalVariable(name: "def", scope: !169, file: !79, line: 66, type: !49)
!169 = distinct !DILexicalBlock(scope: !170, file: !79, line: 65, column: 41)
!170 = distinct !DILexicalBlock(scope: !171, file: !79, line: 65, column: 13)
!171 = distinct !DILexicalBlock(scope: !172, file: !79, line: 64, column: 41)
!172 = distinct !DILexicalBlock(scope: !78, file: !79, line: 64, column: 5)
!173 = !DILocalVariable(name: "spawn", scope: !174, file: !79, line: 69, type: !18)
!174 = distinct !DILexicalBlock(scope: !175, file: !79, line: 68, column: 52)
!175 = distinct !DILexicalBlock(scope: !169, file: !79, line: 68, column: 13)
!176 = !DILocation(line: 0, scope: !78)
!177 = !DILocation(line: 60, column: 42, scope: !78)
!178 = !DILocation(line: 60, column: 42, scope: !78, atomGroup: 1, atomRank: 2)
!179 = !DILocation(line: 64, column: 5, scope: !78, atomGroup: 28, atomRank: 1)
!180 = !DILocation(line: 65, column: 21, scope: !170)
!181 = !DILocation(line: 65, column: 13, scope: !170)
!182 = !DILocation(line: 65, column: 31, scope: !170)
!183 = !DILocation(line: 65, column: 26, scope: !170)
!184 = !DILocation(line: 65, column: 26, scope: !170, atomGroup: 5, atomRank: 2)
!185 = !DILocation(line: 65, column: 26, scope: !170, atomGroup: 5, atomRank: 1)
!186 = !DILocation(line: 66, column: 52, scope: !169)
!187 = !DILocation(line: 66, column: 70, scope: !169, atomGroup: 6, atomRank: 2)
!188 = !DILocation(line: 0, scope: !169)
!189 = !DILocation(line: 68, column: 38, scope: !175)
!190 = !DILocation(line: 68, column: 31, scope: !175, atomGroup: 25, atomRank: 1)
!191 = !DILocation(line: 68, column: 13, scope: !169, atomGroup: 26, atomRank: 1)
!192 = !DILocation(line: 69, column: 88, scope: !174)
!193 = !DILocation(line: 69, column: 94, scope: !174)
!194 = !DILocation(line: 69, column: 107, scope: !174)
!195 = !DILocation(line: 69, column: 29, scope: !174, atomGroup: 10, atomRank: 2)
!196 = !DILocation(line: 0, scope: !174)
!197 = !DILocation(line: 71, column: 27, scope: !198, atomGroup: 11, atomRank: 2)
!198 = distinct !DILexicalBlock(scope: !174, file: !79, line: 71, column: 21)
!199 = !DILocation(line: 71, column: 27, scope: !198, atomGroup: 11, atomRank: 1)
!200 = !DILocation(line: 72, column: 103, scope: !201)
!201 = distinct !DILexicalBlock(scope: !198, file: !79, line: 71, column: 33)
!202 = !DILocation(line: 72, column: 21, scope: !201)
!203 = !DILocation(line: 73, column: 17, scope: !201)
!204 = !DILocation(line: 68, column: 48, scope: !175, atomGroup: 12, atomRank: 2)
!205 = !DILocation(line: 68, column: 33, scope: !175)
!206 = !DILocation(line: 68, column: 31, scope: !175, atomGroup: 8, atomRank: 1)
!207 = !DILocation(line: 68, column: 13, scope: !169, atomGroup: 9, atomRank: 1)
!208 = distinct !{!208, !209, !210}
!209 = !DILocation(line: 68, column: 13, scope: !169)
!210 = !DILocation(line: 74, column: 13, scope: !169)
!211 = !DILocation(line: 64, column: 37, scope: !172, atomGroup: 14, atomRank: 2)
!212 = !DILocation(line: 64, column: 25, scope: !172, atomGroup: 3, atomRank: 1)
!213 = !DILocation(line: 64, column: 5, scope: !78, atomGroup: 4, atomRank: 1)
!214 = distinct !{!214, !215, !216}
!215 = !DILocation(line: 64, column: 5, scope: !78)
!216 = !DILocation(line: 76, column: 5, scope: !78)
!217 = !DILocation(line: 77, column: 1, scope: !78, atomGroup: 16, atomRank: 1)
!218 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !79, file: !79, line: 40, type: !219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DISubroutineType(types: !220)
!220 = !{!18, !111, !112, !18, !18, !18, !18, !18, !18}
!221 = !DISubprogram(name: "EftEmit_Spawn", scope: !79, file: !79, line: 41, type: !222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!222 = !DISubroutineType(types: !223)
!223 = !{null, !111, !112, !224, !120, !120, !18, !18, !18, !18, !18, !18, !37}
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!225 = distinct !DISubprogram(name: "EftAbsorb_Init", scope: !79, file: !79, line: 80, type: !226, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !234, keyInstructions: true)
!226 = !DISubroutineType(types: !227)
!227 = !{null, !82, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !229, size: 64)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbsorbArg", file: !6, line: 297, baseType: !230)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbsorbArg", file: !6, line: 294, size: 96, elements: !231)
!231 = !{!232, !233}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !230, file: !6, line: 295, baseType: !139, size: 64)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "hands", scope: !230, file: !6, line: 296, baseType: !18, size: 32, offset: 64)
!234 = !{!235, !236, !237, !243, !244, !246, !247, !248}
!235 = !DILocalVariable(name: "task", arg: 1, scope: !225, file: !79, line: 80, type: !82)
!236 = !DILocalVariable(name: "arg", arg: 2, scope: !225, file: !79, line: 80, type: !228)
!237 = !DILocalVariable(name: "mgr", scope: !225, file: !79, line: 81, type: !238)
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 32)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbsorbMgr", file: !6, line: 302, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbsorbMgr", file: !6, line: 300, size: 32, elements: !241)
!241 = !{!242}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !240, file: !6, line: 301, baseType: !145, size: 32)
!243 = !DILocalVariable(name: "w", scope: !225, file: !79, line: 82, type: !129)
!244 = !DILocalVariable(name: "owner", scope: !225, file: !79, line: 83, type: !245)
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!246 = !DILocalVariable(name: "model", scope: !225, file: !79, line: 84, type: !145)
!247 = !DILocalVariable(name: "a", scope: !225, file: !79, line: 85, type: !96)
!248 = !DILocalVariable(name: "b", scope: !225, file: !79, line: 86, type: !96)
!249 = distinct !DIAssignID()
!250 = !DILocation(line: 0, scope: !225)
!251 = distinct !DIAssignID()
!252 = !DILocation(line: 81, column: 41, scope: !225)
!253 = !DILocation(line: 81, column: 66, scope: !225)
!254 = !DILocation(line: 81, column: 66, scope: !225, atomGroup: 1, atomRank: 2)
!255 = !DILocation(line: 82, column: 42, scope: !225)
!256 = !DILocation(line: 82, column: 42, scope: !225, atomGroup: 2, atomRank: 2)
!257 = !DILocation(line: 83, column: 49, scope: !225, atomGroup: 3, atomRank: 2)
!258 = !DILocation(line: 84, column: 44, scope: !225, atomGroup: 4, atomRank: 2)
!259 = !DILocation(line: 85, column: 5, scope: !225)
!260 = !DILocation(line: 86, column: 5, scope: !225)
!261 = !DILocation(line: 88, column: 12, scope: !225)
!262 = !DILocation(line: 88, column: 5, scope: !225)
!263 = !DILocation(line: 89, column: 19, scope: !225, atomGroup: 5, atomRank: 1)
!264 = !DILocation(line: 90, column: 21, scope: !225)
!265 = !DILocation(line: 90, column: 21, scope: !225, atomGroup: 6, atomRank: 2)
!266 = !DILocation(line: 90, column: 8, scope: !225)
!267 = !DILocation(line: 90, column: 14, scope: !225, atomGroup: 6, atomRank: 1)
!268 = !DILocation(line: 91, column: 25, scope: !225, atomGroup: 7, atomRank: 2)
!269 = !DILocation(line: 91, column: 8, scope: !225)
!270 = !DILocation(line: 91, column: 14, scope: !225, atomGroup: 7, atomRank: 1)
!271 = !DILocation(line: 92, column: 8, scope: !225)
!272 = !DILocation(line: 92, column: 14, scope: !225)
!273 = !DILocation(line: 92, column: 14, scope: !225, atomGroup: 8, atomRank: 2)
!274 = !DILocation(line: 92, column: 14, scope: !225, atomGroup: 8, atomRank: 1)
!275 = !DILocation(line: 93, column: 8, scope: !225)
!276 = !DILocation(line: 93, column: 14, scope: !225, atomGroup: 9, atomRank: 1)
!277 = !DILocation(line: 94, column: 23, scope: !225)
!278 = !DILocation(line: 94, column: 34, scope: !225)
!279 = !DILocation(line: 94, column: 30, scope: !225)
!280 = !DILocation(line: 94, column: 5, scope: !225)
!281 = !DILocation(line: 95, column: 26, scope: !225)
!282 = !DILocation(line: 95, column: 23, scope: !225)
!283 = !DILocation(line: 95, column: 34, scope: !225)
!284 = !DILocation(line: 95, column: 33, scope: !225)
!285 = !DILocation(line: 95, column: 5, scope: !225)
!286 = !DILocation(line: 96, column: 14, scope: !225)
!287 = !DILocation(line: 96, column: 14, scope: !225, atomGroup: 10, atomRank: 2)
!288 = !DILocation(line: 96, column: 14, scope: !225, atomGroup: 10, atomRank: 1)
!289 = !DILocation(line: 97, column: 39, scope: !225)
!290 = !DILocation(line: 97, column: 36, scope: !225)
!291 = !DILocation(line: 97, column: 15, scope: !225, atomGroup: 11, atomRank: 3)
!292 = !DILocation(line: 97, column: 15, scope: !225, atomGroup: 11, atomRank: 2)
!293 = !DILocation(line: 97, column: 8, scope: !225)
!294 = !DILocation(line: 97, column: 13, scope: !225, atomGroup: 11, atomRank: 1)
!295 = !DILocation(line: 98, column: 40, scope: !225)
!296 = !DILocation(line: 98, column: 46, scope: !225, atomGroup: 12, atomRank: 2)
!297 = !DILocation(line: 98, column: 32, scope: !225, atomGroup: 12, atomRank: 1)
!298 = !DILocation(line: 98, column: 86, scope: !225)
!299 = !DILocation(line: 98, column: 88, scope: !225, atomGroup: 13, atomRank: 2)
!300 = !DILocation(line: 98, column: 61, scope: !225, atomGroup: 13, atomRank: 1)
!301 = !DILocation(line: 98, column: 124, scope: !225)
!302 = !DILocation(line: 98, column: 61, scope: !225)
!303 = !DILocation(line: 98, column: 32, scope: !225)
!304 = !DILocation(line: 98, column: 5, scope: !225)
!305 = !DILocation(line: 99, column: 12, scope: !306)
!306 = distinct !DILexicalBlock(scope: !225, file: !79, line: 99, column: 9)
!307 = !DILocation(line: 99, column: 18, scope: !306, atomGroup: 14, atomRank: 2)
!308 = !DILocation(line: 0, scope: !306)
!309 = !DILocation(line: 99, column: 18, scope: !306, atomGroup: 14, atomRank: 1)
!310 = !DILocation(line: 100, column: 9, scope: !311)
!311 = distinct !DILexicalBlock(scope: !306, file: !79, line: 99, column: 24)
!312 = !DILocation(line: 101, column: 22, scope: !311)
!313 = !DILocation(line: 101, column: 18, scope: !311)
!314 = !DILocation(line: 101, column: 9, scope: !311)
!315 = !DILocation(line: 102, column: 12, scope: !311)
!316 = !DILocation(line: 102, column: 19, scope: !311)
!317 = !DILocation(line: 102, column: 19, scope: !311, atomGroup: 15, atomRank: 2)
!318 = !DILocation(line: 102, column: 19, scope: !311, atomGroup: 15, atomRank: 1)
!319 = !DILocation(line: 103, column: 28, scope: !311)
!320 = !DILocation(line: 103, column: 25, scope: !311)
!321 = !DILocation(line: 103, column: 9, scope: !311)
!322 = !DILocation(line: 104, column: 5, scope: !311)
!323 = !DILocation(line: 105, column: 9, scope: !324)
!324 = distinct !DILexicalBlock(scope: !306, file: !79, line: 104, column: 12)
!325 = !DILocation(line: 106, column: 38, scope: !324)
!326 = !DILocation(line: 106, column: 52, scope: !324)
!327 = !DILocation(line: 106, column: 51, scope: !324)
!328 = !DILocation(line: 106, column: 9, scope: !324)
!329 = !DILocation(line: 107, column: 12, scope: !324)
!330 = !DILocation(line: 107, column: 19, scope: !324)
!331 = !DILocation(line: 107, column: 19, scope: !324, atomGroup: 16, atomRank: 2)
!332 = !DILocation(line: 107, column: 19, scope: !324, atomGroup: 16, atomRank: 1)
!333 = !DILocation(line: 108, column: 28, scope: !324)
!334 = !DILocation(line: 108, column: 25, scope: !324)
!335 = !DILocation(line: 108, column: 9, scope: !324)
!336 = !DILocation(line: 109, column: 38, scope: !324)
!337 = !DILocation(line: 109, column: 9, scope: !324)
!338 = !DILocation(line: 110, column: 38, scope: !324)
!339 = !DILocation(line: 110, column: 9, scope: !324)
!340 = !DILocation(line: 111, column: 22, scope: !324)
!341 = !DILocation(line: 111, column: 18, scope: !324)
!342 = !DILocation(line: 111, column: 9, scope: !324)
!343 = !DILocation(line: 113, column: 19, scope: !324)
!344 = !DILocation(line: 113, column: 18, scope: !324)
!345 = !DILocation(line: 113, column: 9, scope: !324)
!346 = !DILocation(line: 114, column: 9, scope: !324)
!347 = !DILocation(line: 115, column: 9, scope: !324)
!348 = !DILocation(line: 116, column: 19, scope: !324)
!349 = !DILocation(line: 116, column: 21, scope: !324, atomGroup: 17, atomRank: 1)
!350 = !DILocation(line: 117, column: 19, scope: !324)
!351 = !DILocation(line: 117, column: 21, scope: !324, atomGroup: 18, atomRank: 1)
!352 = !DILocation(line: 119, column: 1, scope: !225)
!353 = !DILocation(line: 119, column: 1, scope: !225, atomGroup: 19, atomRank: 1)
!354 = !DISubprogram(name: "BtlTask_GetParent", scope: !79, file: !79, line: 54, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = !DISubroutineType(types: !356)
!356 = !{!82, !82}
!357 = !DISubprogram(name: "memset", scope: !79, file: !79, line: 17, type: !358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!358 = !DISubroutineType(types: !359)
!359 = !{!224, !224, !18, !15}
!360 = !DISubprogram(name: "EftEmit_InitState", scope: !79, file: !79, line: 38, type: !361, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !111, !112}
!363 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !79, file: !79, line: 37, type: !364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!364 = !DISubroutineType(types: !365)
!365 = !{!18, !111}
!366 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !79, file: !79, line: 53, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !82, !18}
!369 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !79, file: !79, line: 31, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !18, !18, !120}
!372 = !DISubprogram(name: "Vec4_Set", scope: !79, file: !79, line: 19, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !120, !37, !37, !37, !37}
!375 = !DISubprogram(name: "EftEmit_SetNode", scope: !79, file: !79, line: 45, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{null, !224, !18, !18, !120}
!378 = !DISubprogram(name: "Vec3_Sub", scope: !79, file: !79, line: 20, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !120, !120, !120}
!381 = !DISubprogram(name: "Vec3_Normalize", scope: !79, file: !79, line: 21, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{null, !120, !120}
!384 = distinct !DISubprogram(name: "EftAbsorb_Term", scope: !79, file: !79, line: 122, type: !385, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !387, keyInstructions: true)
!385 = !DISubroutineType(types: !386)
!386 = !{null, !82}
!387 = !{!388, !389, !390}
!388 = !DILocalVariable(name: "task", arg: 1, scope: !384, file: !79, line: 122, type: !82)
!389 = !DILocalVariable(name: "w", scope: !384, file: !79, line: 123, type: !129)
!390 = !DILocalVariable(name: "owner", scope: !384, file: !79, line: 124, type: !245)
!391 = !DILocation(line: 0, scope: !384)
!392 = !DILocation(line: 123, column: 42, scope: !384)
!393 = !DILocation(line: 123, column: 42, scope: !384, atomGroup: 1, atomRank: 2)
!394 = !DILocation(line: 126, column: 26, scope: !384)
!395 = !DILocation(line: 126, column: 23, scope: !384)
!396 = !DILocation(line: 126, column: 37, scope: !384)
!397 = !DILocation(line: 126, column: 33, scope: !384)
!398 = !DILocation(line: 126, column: 5, scope: !384)
!399 = !DILocation(line: 127, column: 26, scope: !384)
!400 = !DILocation(line: 127, column: 23, scope: !384)
!401 = !DILocation(line: 127, column: 34, scope: !384)
!402 = !DILocation(line: 127, column: 33, scope: !384)
!403 = !DILocation(line: 127, column: 5, scope: !384)
!404 = !DILocation(line: 128, column: 8, scope: !384)
!405 = !DILocation(line: 128, column: 14, scope: !384, atomGroup: 3, atomRank: 1)
!406 = !DILocation(line: 129, column: 12, scope: !407)
!407 = distinct !DILexicalBlock(scope: !384, file: !79, line: 129, column: 9)
!408 = !DILocation(line: 129, column: 18, scope: !407, atomGroup: 4, atomRank: 2)
!409 = !DILocation(line: 129, column: 18, scope: !407, atomGroup: 4, atomRank: 1)
!410 = !DILocation(line: 124, column: 49, scope: !384, atomGroup: 2, atomRank: 2)
!411 = !DILocation(line: 130, column: 40, scope: !412)
!412 = distinct !DILexicalBlock(scope: !407, file: !79, line: 129, column: 24)
!413 = !DILocation(line: 130, column: 9, scope: !412)
!414 = !DILocation(line: 131, column: 5, scope: !412)
!415 = !DILocation(line: 132, column: 1, scope: !384, atomGroup: 5, atomRank: 1)
!416 = !DISubprogram(name: "EftEmit_TermState", scope: !79, file: !79, line: 39, type: !361, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubprogram(name: "EftCharSlot_ClearAbsorb", scope: !79, file: !79, line: 50, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!418 = !DISubroutineType(types: !419)
!419 = !{null, !18}
!420 = distinct !DISubprogram(name: "EftAbsorb_Update", scope: !79, file: !79, line: 135, type: !385, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !421, keyInstructions: true)
!421 = !{!422, !423, !424, !425, !426, !427, !428}
!422 = !DILocalVariable(name: "task", arg: 1, scope: !420, file: !79, line: 135, type: !82)
!423 = !DILocalVariable(name: "w", scope: !420, file: !79, line: 136, type: !129)
!424 = !DILocalVariable(name: "owner", scope: !420, file: !79, line: 137, type: !245)
!425 = !DILocalVariable(name: "nodes", scope: !420, file: !79, line: 138, type: !109)
!426 = !DILocalVariable(name: "a", scope: !420, file: !79, line: 139, type: !96)
!427 = !DILocalVariable(name: "b", scope: !420, file: !79, line: 140, type: !96)
!428 = !DILocalVariable(name: "i", scope: !420, file: !79, line: 141, type: !18)
!429 = distinct !DIAssignID()
!430 = !DILocation(line: 0, scope: !420)
!431 = distinct !DIAssignID()
!432 = !DILocation(line: 136, column: 42, scope: !420)
!433 = !DILocation(line: 136, column: 42, scope: !420, atomGroup: 1, atomRank: 2)
!434 = !DILocation(line: 137, column: 49, scope: !420, atomGroup: 2, atomRank: 2)
!435 = !DILocation(line: 139, column: 5, scope: !420)
!436 = !DILocation(line: 140, column: 5, scope: !420)
!437 = !DILocation(line: 143, column: 42, scope: !438)
!438 = distinct !DILexicalBlock(scope: !420, file: !79, line: 143, column: 9)
!439 = !DILocation(line: 143, column: 10, scope: !438)
!440 = !DILocation(line: 143, column: 10, scope: !438, atomGroup: 3, atomRank: 2)
!441 = !DILocation(line: 143, column: 9, scope: !438, atomGroup: 3, atomRank: 1)
!442 = !DILocation(line: 184, column: 12, scope: !443)
!443 = distinct !DILexicalBlock(scope: !420, file: !79, line: 184, column: 9)
!444 = !DILocation(line: 144, column: 16, scope: !445)
!445 = distinct !DILexicalBlock(scope: !446, file: !79, line: 144, column: 13)
!446 = distinct !DILexicalBlock(scope: !438, file: !79, line: 143, column: 53)
!447 = !DILocation(line: 144, column: 22, scope: !445, atomGroup: 4, atomRank: 2)
!448 = !DILocation(line: 0, scope: !445)
!449 = !DILocation(line: 144, column: 22, scope: !445, atomGroup: 4, atomRank: 1)
!450 = !DILocation(line: 145, column: 13, scope: !451)
!451 = distinct !DILexicalBlock(scope: !445, file: !79, line: 144, column: 28)
!452 = !DILocation(line: 146, column: 47, scope: !453)
!453 = distinct !DILexicalBlock(scope: !451, file: !79, line: 146, column: 17)
!454 = !DILocation(line: 146, column: 17, scope: !453)
!455 = !DILocation(line: 146, column: 17, scope: !453, atomGroup: 5, atomRank: 2)
!456 = !DILocation(line: 146, column: 17, scope: !453, atomGroup: 5, atomRank: 1)
!457 = !DILocation(line: 147, column: 20, scope: !458)
!458 = distinct !DILexicalBlock(scope: !453, file: !79, line: 146, column: 62)
!459 = !DILocation(line: 147, column: 27, scope: !458)
!460 = !DILocation(line: 147, column: 27, scope: !458, atomGroup: 6, atomRank: 2)
!461 = !DILocation(line: 147, column: 27, scope: !458, atomGroup: 6, atomRank: 1)
!462 = !DILocation(line: 148, column: 28, scope: !458)
!463 = !DILocation(line: 149, column: 33, scope: !458)
!464 = !DILocation(line: 149, column: 17, scope: !458)
!465 = !DILocation(line: 150, column: 13, scope: !458)
!466 = !DILocation(line: 151, column: 28, scope: !467)
!467 = distinct !DILexicalBlock(scope: !453, file: !79, line: 150, column: 20)
!468 = !DILocation(line: 152, column: 47, scope: !467)
!469 = !DILocation(line: 152, column: 17, scope: !467)
!470 = !DILocation(line: 169, column: 49, scope: !446)
!471 = !DILocation(line: 155, column: 13, scope: !472)
!472 = distinct !DILexicalBlock(scope: !445, file: !79, line: 154, column: 16)
!473 = !DILocation(line: 156, column: 42, scope: !472)
!474 = !DILocation(line: 156, column: 56, scope: !472)
!475 = !DILocation(line: 156, column: 55, scope: !472)
!476 = !DILocation(line: 156, column: 13, scope: !472)
!477 = !DILocation(line: 157, column: 16, scope: !472)
!478 = !DILocation(line: 157, column: 23, scope: !472)
!479 = !DILocation(line: 157, column: 23, scope: !472, atomGroup: 9, atomRank: 2)
!480 = !DILocation(line: 157, column: 23, scope: !472, atomGroup: 9, atomRank: 1)
!481 = !DILocation(line: 158, column: 24, scope: !472)
!482 = !DILocation(line: 159, column: 29, scope: !472)
!483 = !DILocation(line: 159, column: 13, scope: !472)
!484 = !DILocation(line: 160, column: 42, scope: !472)
!485 = !DILocation(line: 160, column: 13, scope: !472)
!486 = !DILocation(line: 161, column: 42, scope: !472)
!487 = !DILocation(line: 161, column: 13, scope: !472)
!488 = !DILocation(line: 162, column: 26, scope: !472)
!489 = !DILocation(line: 162, column: 22, scope: !472)
!490 = !DILocation(line: 162, column: 13, scope: !472)
!491 = !DILocation(line: 163, column: 23, scope: !472)
!492 = !DILocation(line: 163, column: 22, scope: !472)
!493 = !DILocation(line: 163, column: 13, scope: !472)
!494 = !DILocation(line: 164, column: 13, scope: !472)
!495 = !DILocation(line: 165, column: 13, scope: !472)
!496 = !DILocation(line: 166, column: 23, scope: !472)
!497 = !DILocation(line: 166, column: 25, scope: !472, atomGroup: 11, atomRank: 1)
!498 = !DILocation(line: 167, column: 23, scope: !472)
!499 = !DILocation(line: 167, column: 25, scope: !472, atomGroup: 12, atomRank: 1)
!500 = !DILocation(line: 169, column: 42, scope: !446)
!501 = !DILocation(line: 169, column: 9, scope: !446)
!502 = !DILocation(line: 170, column: 16, scope: !503)
!503 = distinct !DILexicalBlock(scope: !446, file: !79, line: 170, column: 13)
!504 = !DILocation(line: 170, column: 22, scope: !503, atomGroup: 13, atomRank: 2)
!505 = !DILocation(line: 170, column: 22, scope: !503, atomGroup: 13, atomRank: 1)
!506 = !DILocation(line: 174, column: 42, scope: !507)
!507 = distinct !DILexicalBlock(scope: !508, file: !79, line: 173, column: 37)
!508 = distinct !DILexicalBlock(scope: !509, file: !79, line: 173, column: 13)
!509 = distinct !DILexicalBlock(scope: !503, file: !79, line: 172, column: 16)
!510 = !DILocation(line: 174, column: 58, scope: !507)
!511 = !DILocation(line: 174, column: 55, scope: !507)
!512 = !DILocation(line: 174, column: 65, scope: !507)
!513 = !DILocation(line: 174, column: 78, scope: !507)
!514 = !DILocation(line: 174, column: 90, scope: !507)
!515 = !DILocation(line: 174, column: 17, scope: !507)
!516 = !DILocation(line: 174, column: 66, scope: !507)
!517 = !DILocation(line: 174, column: 79, scope: !507)
!518 = !DILocation(line: 174, column: 91, scope: !507)
!519 = !DILocation(line: 177, column: 16, scope: !520)
!520 = distinct !DILexicalBlock(scope: !446, file: !79, line: 177, column: 13)
!521 = !DILocation(line: 171, column: 38, scope: !522)
!522 = distinct !DILexicalBlock(scope: !503, file: !79, line: 170, column: 28)
!523 = !DILocation(line: 171, column: 54, scope: !522)
!524 = !DILocation(line: 171, column: 51, scope: !522)
!525 = !DILocation(line: 171, column: 65, scope: !522)
!526 = !DILocation(line: 171, column: 61, scope: !522)
!527 = !DILocation(line: 171, column: 74, scope: !522)
!528 = !DILocation(line: 171, column: 90, scope: !522)
!529 = !DILocation(line: 171, column: 86, scope: !522)
!530 = !DILocation(line: 171, column: 13, scope: !522)
!531 = !DILocation(line: 172, column: 9, scope: !522)
!532 = !DILocation(line: 177, column: 22, scope: !520)
!533 = !DILocation(line: 177, column: 22, scope: !520, atomGroup: 19, atomRank: 2)
!534 = !DILocation(line: 177, column: 22, scope: !520, atomGroup: 19, atomRank: 1)
!535 = !DILocation(line: 178, column: 16, scope: !536)
!536 = distinct !DILexicalBlock(scope: !520, file: !79, line: 177, column: 29)
!537 = !DILocation(line: 178, column: 22, scope: !536)
!538 = !DILocation(line: 178, column: 22, scope: !536, atomGroup: 20, atomRank: 2)
!539 = !DILocation(line: 178, column: 22, scope: !536, atomGroup: 20, atomRank: 1)
!540 = !DILocation(line: 179, column: 32, scope: !541)
!541 = distinct !DILexicalBlock(scope: !536, file: !79, line: 179, column: 17)
!542 = !DILocation(line: 179, column: 26, scope: !541, atomGroup: 21, atomRank: 2)
!543 = !DILocation(line: 179, column: 26, scope: !541, atomGroup: 21, atomRank: 1)
!544 = !DILocation(line: 180, column: 26, scope: !545, atomGroup: 22, atomRank: 2)
!545 = distinct !DILexicalBlock(scope: !541, file: !79, line: 179, column: 38)
!546 = !DILocation(line: 180, column: 26, scope: !545, atomGroup: 22, atomRank: 1)
!547 = !DILocation(line: 181, column: 13, scope: !545)
!548 = !DILocation(line: 184, column: 18, scope: !443)
!549 = !DILocation(line: 184, column: 18, scope: !443, atomGroup: 23, atomRank: 2)
!550 = !DILocation(line: 184, column: 18, scope: !443, atomGroup: 23, atomRank: 1)
!551 = !DILocation(line: 185, column: 9, scope: !552)
!552 = distinct !DILexicalBlock(scope: !443, file: !79, line: 184, column: 25)
!553 = !DILocation(line: 186, column: 5, scope: !552)
!554 = !DILocation(line: 187, column: 1, scope: !420)
!555 = !DILocation(line: 187, column: 1, scope: !420, atomGroup: 24, atomRank: 1)
!556 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !79, file: !79, line: 26, type: !557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubroutineType(types: !558)
!558 = !{!18, !18, !18}
!559 = !DISubprogram(name: "BtlCharApi_ObjTestAttr", scope: !79, file: !79, line: 32, type: !560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!560 = !DISubroutineType(types: !561)
!561 = !{!18, !18, !562}
!562 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !16, line: 20, baseType: !563)
!563 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!564 = !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !79, file: !79, line: 46, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !18, !224}
!567 = !DISubprogram(name: "BtlTask_SetDead", scope: !79, file: !79, line: 52, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = distinct !DISubprogram(name: "EftAbsorb_Reset", scope: !79, file: !79, line: 190, type: !385, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !569, keyInstructions: true)
!569 = !{!570, !571}
!570 = !DILocalVariable(name: "task", arg: 1, scope: !568, file: !79, line: 190, type: !82)
!571 = !DILocalVariable(name: "w", scope: !568, file: !79, line: 191, type: !129)
!572 = !DILocation(line: 0, scope: !568)
!573 = !DILocation(line: 191, column: 42, scope: !568)
!574 = !DILocation(line: 191, column: 42, scope: !568, atomGroup: 1, atomRank: 2)
!575 = !DILocation(line: 193, column: 14, scope: !576)
!576 = distinct !DILexicalBlock(scope: !568, file: !79, line: 193, column: 9)
!577 = !DILocation(line: 193, column: 20, scope: !576)
!578 = !DILocation(line: 193, column: 20, scope: !576, atomGroup: 2, atomRank: 2)
!579 = !DILocation(line: 193, column: 9, scope: !576, atomGroup: 2, atomRank: 1)
!580 = !DILocation(line: 194, column: 18, scope: !581, atomGroup: 3, atomRank: 2)
!581 = distinct !DILexicalBlock(scope: !576, file: !79, line: 193, column: 29)
!582 = !DILocation(line: 194, column: 18, scope: !581, atomGroup: 3, atomRank: 1)
!583 = !DILocation(line: 195, column: 28, scope: !581)
!584 = !DILocation(line: 195, column: 25, scope: !581)
!585 = !DILocation(line: 195, column: 39, scope: !581)
!586 = !DILocation(line: 195, column: 35, scope: !581)
!587 = !DILocation(line: 195, column: 9, scope: !581)
!588 = !DILocation(line: 196, column: 28, scope: !581)
!589 = !DILocation(line: 196, column: 25, scope: !581)
!590 = !DILocation(line: 196, column: 36, scope: !581)
!591 = !DILocation(line: 196, column: 35, scope: !581)
!592 = !DILocation(line: 196, column: 9, scope: !581)
!593 = !DILocation(line: 197, column: 5, scope: !581)
!594 = !DILocation(line: 198, column: 5, scope: !568)
!595 = !DILocation(line: 199, column: 1, scope: !568, atomGroup: 4, atomRank: 1)
!596 = !DISubprogram(name: "EftEmit_KillAll", scope: !79, file: !79, line: 43, type: !361, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = distinct !DISubprogram(name: "EftAbsorb_PostUpdate", scope: !79, file: !79, line: 203, type: !385, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !598, keyInstructions: true)
!598 = !{!599, !600}
!599 = !DILocalVariable(name: "task", arg: 1, scope: !597, file: !79, line: 203, type: !82)
!600 = !DILocalVariable(name: "w", scope: !597, file: !79, line: 204, type: !129)
!601 = !DILocation(line: 0, scope: !597)
!602 = !DILocation(line: 204, column: 42, scope: !597)
!603 = !DILocation(line: 204, column: 42, scope: !597, atomGroup: 1, atomRank: 2)
!604 = !DILocation(line: 206, column: 12, scope: !605)
!605 = distinct !DILexicalBlock(scope: !597, file: !79, line: 206, column: 9)
!606 = !DILocation(line: 206, column: 18, scope: !605)
!607 = !DILocation(line: 206, column: 18, scope: !605, atomGroup: 2, atomRank: 2)
!608 = !DILocation(line: 206, column: 18, scope: !605, atomGroup: 2, atomRank: 1)
!609 = !DILocation(line: 207, column: 37, scope: !610)
!610 = distinct !DILexicalBlock(scope: !611, file: !79, line: 207, column: 13)
!611 = distinct !DILexicalBlock(scope: !605, file: !79, line: 206, column: 26)
!612 = !DILocation(line: 207, column: 34, scope: !610)
!613 = !DILocation(line: 207, column: 48, scope: !610)
!614 = !DILocation(line: 207, column: 44, scope: !610)
!615 = !DILocation(line: 207, column: 14, scope: !610)
!616 = !DILocation(line: 207, column: 14, scope: !610, atomGroup: 3, atomRank: 2)
!617 = !DILocation(line: 207, column: 13, scope: !610, atomGroup: 3, atomRank: 1)
!618 = !DILocation(line: 208, column: 20, scope: !619)
!619 = distinct !DILexicalBlock(scope: !620, file: !79, line: 208, column: 17)
!620 = distinct !DILexicalBlock(scope: !610, file: !79, line: 207, column: 58)
!621 = !DILocation(line: 208, column: 26, scope: !619, atomGroup: 4, atomRank: 2)
!622 = !DILocation(line: 0, scope: !619)
!623 = !DILocation(line: 208, column: 26, scope: !619, atomGroup: 4, atomRank: 1)
!624 = !DILocation(line: 209, column: 26, scope: !625, atomGroup: 5, atomRank: 2)
!625 = distinct !DILexicalBlock(scope: !619, file: !79, line: 208, column: 32)
!626 = !DILocation(line: 210, column: 13, scope: !625)
!627 = !DILocation(line: 211, column: 26, scope: !628, atomGroup: 6, atomRank: 2)
!628 = distinct !DILexicalBlock(scope: !619, file: !79, line: 210, column: 20)
!629 = !DILocation(line: 214, column: 22, scope: !630)
!630 = distinct !DILexicalBlock(scope: !610, file: !79, line: 213, column: 16)
!631 = !DILocation(line: 214, column: 22, scope: !630, atomGroup: 7, atomRank: 2)
!632 = !DILocation(line: 216, column: 12, scope: !611)
!633 = !DILocation(line: 216, column: 19, scope: !611, atomGroup: 8, atomRank: 1)
!634 = !DILocation(line: 217, column: 5, scope: !611)
!635 = !DILocation(line: 218, column: 14, scope: !597)
!636 = !DILocation(line: 218, column: 14, scope: !597, atomGroup: 9, atomRank: 2)
!637 = !DILocation(line: 218, column: 14, scope: !597, atomGroup: 9, atomRank: 1)
!638 = !DILocation(line: 219, column: 1, scope: !597, atomGroup: 10, atomRank: 1)
!639 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !79, file: !79, line: 44, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{!18, !111, !112}
!642 = distinct !DISubprogram(name: "EftAbsorb_Nop", scope: !79, file: !79, line: 222, type: !643, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!643 = !DISubroutineType(types: !644)
!644 = !{null}
!645 = !DILocation(line: 223, column: 1, scope: !642, atomGroup: 1, atomRank: 1)
!646 = distinct !DISubprogram(name: "EftAbsorbMgr_Init", scope: !79, file: !79, line: 227, type: !647, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !650, keyInstructions: true)
!647 = !DISubroutineType(types: !648)
!648 = !{null, !82, !649}
!649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!650 = !{!651, !652, !653, !654, !655, !656, !657, !659}
!651 = !DILocalVariable(name: "task", arg: 1, scope: !646, file: !79, line: 227, type: !82)
!652 = !DILocalVariable(name: "arg", arg: 2, scope: !646, file: !79, line: 227, type: !649)
!653 = !DILocalVariable(name: "mgr", scope: !646, file: !79, line: 228, type: !238)
!654 = !DILocalVariable(name: "model", scope: !646, file: !79, line: 229, type: !4)
!655 = !DILocalVariable(name: "pack", scope: !646, file: !79, line: 230, type: !69)
!656 = !DILocalVariable(name: "list", scope: !646, file: !79, line: 231, type: !109)
!657 = !DILocalVariable(name: "__r2l1", scope: !658, file: !79, line: 233, type: !563)
!658 = distinct !DILexicalBlock(scope: !646, file: !79, line: 233, column: 19)
!659 = !DILocalVariable(name: "__r2l2", scope: !658, file: !79, line: 233, type: !18)
!660 = !DILocation(line: 0, scope: !646)
!661 = !DILocation(line: 228, column: 47, scope: !646)
!662 = !DILocation(line: 228, column: 47, scope: !646, atomGroup: 1, atomRank: 2)
!663 = !DILocation(line: 0, scope: !658)
!664 = !DILocation(line: 233, column: 90, scope: !658, atomGroup: 4, atomRank: 2)
!665 = !DILocation(line: 233, column: 113, scope: !658, atomGroup: 2, atomRank: 2)
!666 = !DILocation(line: 233, column: 18, scope: !646, atomGroup: 2, atomRank: 2)
!667 = !DILocation(line: 233, column: 16, scope: !646, atomGroup: 2, atomRank: 1)
!668 = !DILocation(line: 234, column: 5, scope: !646)
!669 = !DILocation(line: 235, column: 52, scope: !646, atomGroup: 5, atomRank: 2)
!670 = !DILocation(line: 236, column: 38, scope: !646)
!671 = !DILocation(line: 236, column: 12, scope: !646, atomGroup: 6, atomRank: 3)
!672 = !DILocation(line: 236, column: 12, scope: !646, atomGroup: 6, atomRank: 2)
!673 = !DILocation(line: 237, column: 12, scope: !646)
!674 = !DILocation(line: 237, column: 17, scope: !646, atomGroup: 7, atomRank: 1)
!675 = !DILocation(line: 238, column: 14, scope: !676, atomGroup: 8, atomRank: 2)
!676 = distinct !DILexicalBlock(scope: !646, file: !79, line: 238, column: 9)
!677 = !DILocation(line: 238, column: 14, scope: !676, atomGroup: 8, atomRank: 1)
!678 = !DILocation(line: 239, column: 28, scope: !679)
!679 = distinct !DILexicalBlock(scope: !676, file: !79, line: 238, column: 20)
!680 = !DILocation(line: 239, column: 9, scope: !679)
!681 = !DILocation(line: 240, column: 5, scope: !679)
!682 = !DILocation(line: 241, column: 12, scope: !646, atomGroup: 9, atomRank: 3)
!683 = !DILocation(line: 242, column: 21, scope: !646)
!684 = !DILocation(line: 242, column: 29, scope: !646)
!685 = !DILocation(line: 242, column: 5, scope: !646)
!686 = !DILocation(line: 243, column: 1, scope: !646, atomGroup: 10, atomRank: 1)
!687 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !79, file: !79, line: 23, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{!18}
!690 = !DISubprogram(name: "BtlPool_Alloc", scope: !79, file: !79, line: 24, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubroutineType(types: !692)
!692 = !{!224, !18, !18}
!693 = !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !79, file: !79, line: 27, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{!649, !18, !18}
!696 = !DISubprogram(name: "EftEmit_LoadSet", scope: !79, file: !79, line: 34, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !224, !224, !18, !649, !18, !18}
!699 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !79, file: !79, line: 28, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!224, !82, !18, !18}
!702 = !DISubprogram(name: "EftChar_SetList", scope: !79, file: !79, line: 47, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{null, !18, !18, !224}
!705 = distinct !DISubprogram(name: "EftAbsorbMgr_Term", scope: !79, file: !79, line: 246, type: !385, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !706, keyInstructions: true)
!706 = !{!707, !708, !709, !713}
!707 = !DILocalVariable(name: "task", arg: 1, scope: !705, file: !79, line: 246, type: !82)
!708 = !DILocalVariable(name: "mgr", scope: !705, file: !79, line: 247, type: !238)
!709 = !DILocalVariable(name: "__r2l3", scope: !710, file: !79, line: 253, type: !145)
!710 = distinct !DILexicalBlock(scope: !711, file: !79, line: 253, column: 10)
!711 = distinct !DILexicalBlock(scope: !712, file: !79, line: 252, column: 26)
!712 = distinct !DILexicalBlock(scope: !705, file: !79, line: 252, column: 9)
!713 = !DILocalVariable(name: "__r2l4", scope: !710, file: !79, line: 253, type: !18)
!714 = !DILocation(line: 0, scope: !705)
!715 = !DILocation(line: 247, column: 47, scope: !705)
!716 = !DILocation(line: 247, column: 47, scope: !705, atomGroup: 1, atomRank: 2)
!717 = !DILocation(line: 249, column: 49, scope: !718)
!718 = distinct !DILexicalBlock(scope: !705, file: !79, line: 249, column: 9)
!719 = !DILocation(line: 249, column: 57, scope: !718)
!720 = !DILocation(line: 249, column: 62, scope: !718, atomGroup: 2, atomRank: 2)
!721 = !DILocation(line: 249, column: 62, scope: !718, atomGroup: 2, atomRank: 1)
!722 = !DILocation(line: 250, column: 25, scope: !723)
!723 = distinct !DILexicalBlock(scope: !718, file: !79, line: 249, column: 68)
!724 = !DILocation(line: 250, column: 9, scope: !723)
!725 = !DILocation(line: 252, column: 14, scope: !712)
!726 = !DILocation(line: 251, column: 5, scope: !723)
!727 = !DILocation(line: 252, column: 20, scope: !712, atomGroup: 3, atomRank: 2)
!728 = !DILocation(line: 252, column: 20, scope: !712, atomGroup: 3, atomRank: 1)
!729 = !DILocation(line: 0, scope: !710)
!730 = !DILocation(line: 253, column: 69, scope: !710, atomGroup: 5, atomRank: 2)
!731 = !DILocation(line: 253, column: 113, scope: !710)
!732 = !DILocation(line: 253, column: 92, scope: !710)
!733 = !DILocation(line: 254, column: 5, scope: !711)
!734 = !DILocation(line: 255, column: 1, scope: !705, atomGroup: 6, atomRank: 1)
!735 = !DISubprogram(name: "EftEmit_FreeSet", scope: !79, file: !79, line: 35, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubroutineType(types: !737)
!737 = !{null, !224}
!738 = !DISubprogram(name: "BtlPool_Free", scope: !79, file: !79, line: 25, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = distinct !DISubprogram(name: "EftAbsorbMgr_Update", scope: !79, file: !79, line: 258, type: !385, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !740, keyInstructions: true)
!740 = !{!741, !742}
!741 = !DILocalVariable(name: "task", arg: 1, scope: !739, file: !79, line: 258, type: !82)
!742 = !DILocalVariable(name: "mgr", scope: !739, file: !79, line: 259, type: !238)
!743 = !DILocation(line: 0, scope: !739)
!744 = !DILocation(line: 259, column: 47, scope: !739)
!745 = !DILocation(line: 259, column: 47, scope: !739, atomGroup: 1, atomRank: 2)
!746 = !DILocation(line: 261, column: 49, scope: !747)
!747 = distinct !DILexicalBlock(scope: !739, file: !79, line: 261, column: 9)
!748 = !DILocation(line: 261, column: 57, scope: !747)
!749 = !DILocation(line: 261, column: 62, scope: !747, atomGroup: 2, atomRank: 2)
!750 = !DILocation(line: 261, column: 62, scope: !747, atomGroup: 2, atomRank: 1)
!751 = !DILocation(line: 262, column: 28, scope: !752)
!752 = distinct !DILexicalBlock(scope: !747, file: !79, line: 261, column: 68)
!753 = !DILocation(line: 262, column: 9, scope: !752)
!754 = !DILocation(line: 263, column: 5, scope: !752)
!755 = !DILocation(line: 264, column: 1, scope: !739, atomGroup: 3, atomRank: 1)
!756 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !79, file: !79, line: 36, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = distinct !DISubprogram(name: "EftAbsorb_Start", scope: !79, file: !79, line: 268, type: !758, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !761, keyInstructions: true)
!758 = !DISubroutineType(types: !759)
!759 = !{!18, !760}
!760 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!761 = !{!762, !763, !764, !765}
!762 = !DILocalVariable(name: "arg", arg: 1, scope: !757, file: !79, line: 268, type: !760)
!763 = !DILocalVariable(name: "init", scope: !757, file: !79, line: 269, type: !229)
!764 = !DILocalVariable(name: "list", scope: !757, file: !79, line: 270, type: !109)
!765 = !DILocalVariable(name: "task", scope: !757, file: !79, line: 271, type: !766)
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!767 = distinct !DIAssignID()
!768 = !DILocation(line: 0, scope: !757)
!769 = !DILocation(line: 269, column: 5, scope: !757)
!770 = !DILocation(line: 273, column: 18, scope: !757, atomGroup: 1, atomRank: 1)
!771 = distinct !DIAssignID()
!772 = !DILocation(line: 274, column: 10, scope: !757)
!773 = !DILocation(line: 274, column: 16, scope: !757, atomGroup: 2, atomRank: 1)
!774 = distinct !DIAssignID()
!775 = !DILocation(line: 275, column: 42, scope: !776)
!776 = distinct !DILexicalBlock(scope: !757, file: !79, line: 275, column: 9)
!777 = !DILocation(line: 275, column: 9, scope: !776)
!778 = !DILocation(line: 275, column: 49, scope: !776, atomGroup: 3, atomRank: 2)
!779 = !DILocation(line: 275, column: 49, scope: !776, atomGroup: 3, atomRank: 1)
!780 = !DILocation(line: 278, column: 12, scope: !757, atomGroup: 5, atomRank: 3)
!781 = !DILocation(line: 278, column: 12, scope: !757, atomGroup: 5, atomRank: 2)
!782 = !DILocation(line: 279, column: 14, scope: !783, atomGroup: 6, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !757, file: !79, line: 279, column: 9)
!784 = !DILocation(line: 279, column: 14, scope: !783, atomGroup: 6, atomRank: 1)
!785 = !DILocation(line: 282, column: 12, scope: !757, atomGroup: 8, atomRank: 3)
!786 = !DILocation(line: 282, column: 12, scope: !757, atomGroup: 8, atomRank: 2)
!787 = !DILocation(line: 283, column: 14, scope: !788, atomGroup: 9, atomRank: 2)
!788 = distinct !DILexicalBlock(scope: !757, file: !79, line: 283, column: 9)
!789 = !DILocation(line: 283, column: 14, scope: !788, atomGroup: 9, atomRank: 1)
!790 = !DILocation(line: 286, column: 38, scope: !757)
!791 = !DILocation(line: 286, column: 5, scope: !757)
!792 = !DILocation(line: 287, column: 5, scope: !757, atomGroup: 11, atomRank: 1)
!793 = !DILocation(line: 288, column: 1, scope: !757)
!794 = !DILocation(line: 288, column: 1, scope: !757, atomGroup: 12, atomRank: 1)
!795 = !DISubprogram(name: "EftCharSlot_GetAbsorb", scope: !79, file: !79, line: 51, type: !796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!796 = !DISubroutineType(types: !797)
!797 = !{!82, !18}
!798 = !DISubprogram(name: "EftChar_GetList", scope: !79, file: !79, line: 48, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!799 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !79, file: !79, line: 29, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!800 = !DISubroutineType(types: !801)
!801 = !{!82, !224, !224, !224}
!802 = !DISubprogram(name: "EftCharSlot_SetAbsorb", scope: !79, file: !79, line: 49, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{null, !18, !82}
!805 = distinct !DISubprogram(name: "EftAbsorb_Stop", scope: !79, file: !79, line: 291, type: !806, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !808, keyInstructions: true)
!806 = !DISubroutineType(types: !807)
!807 = !{!18, !18}
!808 = !{!809, !810, !811}
!809 = !DILocalVariable(name: "objId", arg: 1, scope: !805, file: !79, line: 291, type: !18)
!810 = !DILocalVariable(name: "task", scope: !805, file: !79, line: 292, type: !766)
!811 = !DILocalVariable(name: "w", scope: !805, file: !79, line: 294, type: !129)
!812 = !DILocation(line: 0, scope: !805)
!813 = !DILocation(line: 292, column: 37, scope: !805, atomGroup: 1, atomRank: 3)
!814 = !DILocation(line: 292, column: 37, scope: !805, atomGroup: 1, atomRank: 2)
!815 = !DILocation(line: 296, column: 14, scope: !816, atomGroup: 2, atomRank: 2)
!816 = distinct !DILexicalBlock(scope: !805, file: !79, line: 296, column: 9)
!817 = !DILocation(line: 296, column: 14, scope: !816, atomGroup: 2, atomRank: 1)
!818 = !DILocation(line: 299, column: 15, scope: !805)
!819 = !DILocation(line: 299, column: 15, scope: !805, atomGroup: 4, atomRank: 2)
!820 = !DILocation(line: 300, column: 14, scope: !821)
!821 = distinct !DILexicalBlock(scope: !805, file: !79, line: 300, column: 9)
!822 = !DILocation(line: 300, column: 20, scope: !821)
!823 = !DILocation(line: 300, column: 20, scope: !821, atomGroup: 5, atomRank: 2)
!824 = !DILocation(line: 300, column: 9, scope: !821, atomGroup: 5, atomRank: 1)
!825 = !DILocation(line: 303, column: 14, scope: !805, atomGroup: 7, atomRank: 2)
!826 = !DILocation(line: 303, column: 14, scope: !805, atomGroup: 7, atomRank: 1)
!827 = !DILocation(line: 304, column: 5, scope: !805, atomGroup: 8, atomRank: 1)
!828 = !DILocation(line: 305, column: 1, scope: !805, atomGroup: 9, atomRank: 1)
!829 = distinct !DISubprogram(name: "EftAbsorb_StartHands", scope: !79, file: !79, line: 308, type: !830, scopeLine: 308, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !832, keyInstructions: true)
!830 = !DISubroutineType(types: !831)
!831 = !{null, !760}
!832 = !{!833, !834, !835}
!833 = !DILocalVariable(name: "arg", arg: 1, scope: !829, file: !79, line: 308, type: !760)
!834 = !DILocalVariable(name: "init", scope: !829, file: !79, line: 309, type: !229)
!835 = !DILocalVariable(name: "list", scope: !829, file: !79, line: 310, type: !109)
!836 = distinct !DIAssignID()
!837 = !DILocation(line: 0, scope: !829)
!838 = !DILocation(line: 309, column: 5, scope: !829)
!839 = !DILocation(line: 312, column: 18, scope: !829, atomGroup: 1, atomRank: 1)
!840 = distinct !DIAssignID()
!841 = !DILocation(line: 313, column: 10, scope: !829)
!842 = !DILocation(line: 313, column: 16, scope: !829, atomGroup: 2, atomRank: 1)
!843 = distinct !DIAssignID()
!844 = !DILocation(line: 314, column: 39, scope: !829)
!845 = !DILocation(line: 314, column: 12, scope: !829, atomGroup: 3, atomRank: 3)
!846 = !DILocation(line: 314, column: 12, scope: !829, atomGroup: 3, atomRank: 2)
!847 = !DILocation(line: 315, column: 14, scope: !848, atomGroup: 4, atomRank: 2)
!848 = distinct !DILexicalBlock(scope: !829, file: !79, line: 315, column: 9)
!849 = !DILocation(line: 315, column: 14, scope: !848, atomGroup: 4, atomRank: 1)
!850 = !DILocation(line: 316, column: 9, scope: !851)
!851 = distinct !DILexicalBlock(scope: !848, file: !79, line: 315, column: 20)
!852 = !DILocation(line: 317, column: 5, scope: !851)
!853 = !DILocation(line: 318, column: 1, scope: !829)
!854 = !DILocation(line: 318, column: 1, scope: !829, atomGroup: 5, atomRank: 1)
