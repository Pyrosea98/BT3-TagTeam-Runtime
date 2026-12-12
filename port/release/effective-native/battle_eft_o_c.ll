; ModuleID = '/src/src/battle/eft_o_c.c'
source_filename = "/src/src/battle/eft_o_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftOGroup = type { i32, i32, i8, [7 x i8] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftOSet = type { i32, i32, i32, [19 x %struct.EftOGroup], [484 x i8] }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gEftBodyFx = external local_unnamed_addr global i32, align 4
@gEftBodyFxList = external local_unnamed_addr global i32, align 4
@gEftBodyFxClass = external global [6 x i32], align 16
@gEftDisc = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_UpdateParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !15 {
    #dbg_value(i32 %0, !109, !DIExpression(), !177)
    #dbg_value(ptr %1, !110, !DIExpression(), !177)
    #dbg_value(ptr %2, !111, !DIExpression(), !177)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !178
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !179
    #dbg_value(ptr addrspace(271) %5, !112, !DIExpression(), !177)
    #dbg_value(i32 0, !167, !DIExpression(), !177)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = addrspacecast ptr addrspace(271) %5 to ptr
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364
  br label %17, !dbg !180

17:                                               ; preds = %3, %45
  %18 = phi i64 [ 0, %3 ], [ %46, %45 ]
    #dbg_value(i64 %18, !167, !DIExpression(), !177)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !181
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !182
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !183
  %22 = shl nuw nsw i32 1, %21, !dbg !183
  %23 = and i32 %20, %22, !dbg !184
  %24 = icmp eq i32 %23, 0, !dbg !185
  br i1 %24, label %45, label %25, !dbg !186

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftOGroup, ptr %6, i64 %18, !dbg !187
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !188
    #dbg_value(ptr addrspace(271) %27, !169, !DIExpression(), !189)
    #dbg_value(i32 0, !168, !DIExpression(), !177)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !190
  %30 = icmp eq i8 %29, 0, !dbg !191
  br i1 %30, label %45, label %31, !dbg !192

31:                                               ; preds = %25, %40
  %32 = phi i32 [ %41, %40 ], [ 0, %25 ]
    #dbg_value(i32 %32, !168, !DIExpression(), !177)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !193
  %34 = and i32 %33, 2, !dbg !194
  %35 = load i32, ptr addrspace(271) %10, align 8, !dbg !195
  %36 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef 0, i32 noundef %35) #6, !dbg !196
    #dbg_value(i32 %36, !174, !DIExpression(), !197)
  %37 = icmp eq i32 %36, 0, !dbg !198
  br i1 %37, label %40, label %38, !dbg !200

38:                                               ; preds = %31
  %39 = load float, ptr addrspace(271) %16, align 4, !dbg !201
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %13, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 4, i32 noundef %21, i32 noundef %32, i32 noundef %36, float noundef %39) #6, !dbg !203
  br label %40, !dbg !204

40:                                               ; preds = %38, %31
  %41 = add nuw nsw i32 %32, 1, !dbg !205
    #dbg_value(i32 %41, !168, !DIExpression(), !177)
  %42 = load i8, ptr addrspace(271) %28, align 1, !dbg !190
  %43 = zext i8 %42 to i32, !dbg !206
  %44 = icmp samesign ult i32 %41, %43, !dbg !207
  br i1 %44, label %31, label %45, !dbg !208, !llvm.loop !209

45:                                               ; preds = %40, %25, %17
  %46 = add nuw nsw i64 %18, 1, !dbg !212
    #dbg_value(i64 %46, !167, !DIExpression(), !177)
  %47 = icmp eq i64 %46, 19, !dbg !213
  br i1 %47, label %48, label %17, !dbg !214, !llvm.loop !215

48:                                               ; preds = %45
  ret void, !dbg !218
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !223 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !227 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !238
    #dbg_assign(i1 poison, !234, !DIExpression(), !238, ptr %3, !DIExpression(), !239)
    #dbg_value(ptr %0, !232, !DIExpression(), !239)
    #dbg_value(ptr %1, !233, !DIExpression(), !239)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !240
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !241
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !242
    #dbg_value(ptr addrspace(271) %5, !235, !DIExpression(), !239)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !243
    #dbg_value(ptr addrspace(271) %6, !236, !DIExpression(), !239)
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !244
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 1392) #6, !dbg !245
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !246
  %p32fix.1 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(12) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(12) %1, i64 12, i1 false), !dbg !247
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !248
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !249
  %12 = or i32 %11, 1, !dbg !250
  store i32 %12, ptr addrspace(271) %10, align 16, !dbg !251
  %13 = load i32, ptr %1, align 4, !dbg !252
  %14 = tail call float @BtlScene_GetCharScale(i32 noundef %13) #6, !dbg !253
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !254
  %16 = fcmp olt float %14, 5.000000e-01, !dbg !255
  %17 = select i1 %16, float 5.000000e-01, float %14, !dbg !257
  store float %17, ptr addrspace(271) %15, align 4, !dbg !239
  %18 = load i32, ptr %1, align 4, !dbg !258
  tail call void @BtlCharApi_GetNodePos(i32 noundef %18, i32 noundef 3, ptr noundef %7) #6, !dbg !259
  %19 = load i32, ptr %1, align 4, !dbg !260
  %20 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !261
  tail call void @BtlCharApi_GetNodePos(i32 noundef %19, i32 noundef 3, ptr noundef %20) #6, !dbg !262
  %21 = load i32, ptr %1, align 4, !dbg !263
  call void @BtlCharApi_GetNodePos(i32 noundef %21, i32 noundef 46, ptr noundef nonnull %3) #6, !dbg !264
  call void @Vec3_Sub(ptr noundef %20, ptr noundef nonnull %3, ptr noundef %20) #6, !dbg !265
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !266
  store float 1.000000e+00, ptr addrspace(271) %22, align 4, !dbg !267
  call void @Vec3_Normalize(ptr noundef %20, ptr noundef %20) #6, !dbg !268
  %23 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !269
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !270
  %25 = load i32, ptr %24, align 4, !dbg !270
  %26 = getelementptr inbounds %struct.EftOSet, ptr addrspace(271) %23, i32 %25, !dbg !271
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !272
  store ptr addrspace(271) %26, ptr addrspace(271) %27, align 4, !dbg !273
  %28 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !274
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !275
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !276
  call void @EftEmit_InitState(ptr noundef %28, ptr noundef %30) #6, !dbg !277
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !278
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !279
  %33 = or i32 %32, 1, !dbg !280
  store i32 %33, ptr addrspace(271) %31, align 8, !dbg !281
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 768, !dbg !282
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !283
  call void @EftEmit_SetNode(ptr noundef %35, i32 noundef 0, i32 noundef 3, ptr noundef null) #6, !dbg !284
  %36 = load i32, ptr addrspace(271) %10, align 16, !dbg !285
  %37 = or i32 %36, 8, !dbg !286
  store i32 %37, ptr addrspace(271) %10, align 16, !dbg !287
  %38 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !288
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !289
  %40 = call i32 @EftEmit_GetEndFrames(ptr noundef %39) #6, !dbg !290
  %41 = sitofp i32 %40 to float, !dbg !291
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1376, !dbg !292
  store float %41, ptr addrspace(271) %42, align 16, !dbg !293
  %43 = load i32, ptr %1, align 4, !dbg !294
  %44 = icmp eq i32 %43, 0, !dbg !295
  br i1 %44, label %51, label %45, !dbg !296

45:                                               ; preds = %2
  %46 = add i32 %43, -2, !dbg !297
  %47 = icmp ult i32 %46, 14, !dbg !298
  br i1 %47, label %48, label %51, !dbg !299

48:                                               ; preds = %45
  %49 = shl nuw nsw i32 %43, 20, !dbg !300
  %50 = add nsw i32 %49, -1048576, !dbg !300
  br label %51, !dbg !301

51:                                               ; preds = %48, %45, %2
  %52 = phi i32 [ 2048, %2 ], [ %50, %48 ], [ 4096, %45 ], !dbg !302
  call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %52) #6, !dbg !303
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !304
  ret void, !dbg !305
}

; Function Attrs: noimplicitfloat
declare !dbg !306 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !309 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !312 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !321 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !324 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !327 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !330 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !333 {
    #dbg_value(ptr %0, !337, !DIExpression(), !341)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !342
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !343
    #dbg_value(ptr addrspace(271) %3, !338, !DIExpression(), !341)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !344
    #dbg_value(ptr addrspace(271) %4, !339, !DIExpression(), !341)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !345
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !345
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !346
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !347
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !348
  tail call void @EftEmit_TermState(ptr noundef %7, ptr noundef %9) #6, !dbg !349
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !350
  store i32 0, ptr addrspace(271) %10, align 16, !dbg !351
  %11 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !352
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 800, !dbg !353
  %13 = load i32, ptr addrspace(271) %4, align 16, !dbg !354
  %14 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %12, i32 %13, !dbg !352
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !355
  ret void, !dbg !356
}

; Function Attrs: noimplicitfloat
declare !dbg !357 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !358 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !365
    #dbg_assign(i1 poison, !361, !DIExpression(), !365, ptr %2, !DIExpression(), !366)
    #dbg_value(ptr %0, !360, !DIExpression(), !366)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !367
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !368
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !369
    #dbg_value(ptr addrspace(271) %4, !362, !DIExpression(), !366)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !370
    #dbg_value(ptr addrspace(271) %5, !363, !DIExpression(), !366)
    #dbg_value(ptr addrspace(271) %4, !364, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !366)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !371
  %7 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef 4) #6, !dbg !373
  %8 = icmp eq i32 %7, 0, !dbg !374
  br i1 %8, label %12, label %9, !dbg !375

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !376
  br label %40, !dbg !375

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !378
    #dbg_value(ptr addrspace(271) %13, !364, !DIExpression(), !366)
  %14 = load i32, ptr addrspace(271) %5, align 4, !dbg !379
  %15 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !381
  tail call void @BtlCharApi_GetNodePos(i32 noundef %14, i32 noundef 3, ptr noundef %15) #6, !dbg !382
  %16 = load i32, ptr addrspace(271) %5, align 4, !dbg !383
  %17 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !384
  tail call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 3, ptr noundef %17) #6, !dbg !385
  %18 = load i32, ptr addrspace(271) %5, align 4, !dbg !386
  call void @BtlCharApi_GetNodePos(i32 noundef %18, i32 noundef 46, ptr noundef nonnull %2) #6, !dbg !387
  call void @Vec3_Sub(ptr noundef %17, ptr noundef nonnull %2, ptr noundef %17) #6, !dbg !388
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !389
  store float 1.000000e+00, ptr addrspace(271) %19, align 4, !dbg !390
  call void @Vec3_Normalize(ptr noundef %17, ptr noundef %17) #6, !dbg !391
  %20 = load i32, ptr addrspace(271) %5, align 4, !dbg !392
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !393
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !394
  call void @EftEmit_RefreshFixedNodes(i32 noundef %20, ptr noundef %22) #6, !dbg !395
  %23 = load i32, ptr addrspace(271) %5, align 4, !dbg !396
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !397
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !397
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !398
  call void @EftBodyFx_UpdateParts(i32 noundef %23, ptr noundef nonnull %0, ptr noundef %26) #8, !dbg !399
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1360, !dbg !400
  %28 = load i32, ptr addrspace(271) %27, align 16, !dbg !400
  %29 = and i32 %28, 2, !dbg !402
  %30 = icmp eq i32 %29, 0, !dbg !403
  br i1 %30, label %40, label %31, !dbg !404

31:                                               ; preds = %12
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1372, !dbg !405
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !407
  %34 = fadd float %33, 1.000000e+00, !dbg !408
  store float %34, ptr addrspace(271) %32, align 4, !dbg !409
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1376, !dbg !410
  %36 = load float, ptr addrspace(271) %35, align 16, !dbg !410
  %37 = fcmp ugt float %36, %34, !dbg !412
  br i1 %37, label %40, label %38, !dbg !413

38:                                               ; preds = %31
  %39 = or i32 %28, 4, !dbg !414
  store i32 %39, ptr addrspace(271) %27, align 16, !dbg !416
  br label %40, !dbg !417

40:                                               ; preds = %9, %12, %38, %31
  %41 = phi i32 [ %11, %9 ], [ %28, %12 ], [ %39, %38 ], [ %28, %31 ], !dbg !376
  %42 = and i32 %41, 4, !dbg !418
  %43 = icmp eq i32 %42, 0, !dbg !419
  br i1 %43, label %45, label %44, !dbg !420

44:                                               ; preds = %40
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !421
  br label %45, !dbg !423

45:                                               ; preds = %44, %40
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !424
  ret void, !dbg !425
}

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @EftEmit_RefreshFixedNodes(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !433 {
    #dbg_value(ptr %0, !435, !DIExpression(), !437)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !438
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !439
    #dbg_value(ptr addrspace(271) %3, !436, !DIExpression(), !437)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !440
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !440
  %6 = and i32 %5, 32, !dbg !442
  %7 = icmp eq i32 %6, 0, !dbg !443
  br i1 %7, label %8, label %15, !dbg !444

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 32, !dbg !445
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !447
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !448
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !448
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !449
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !450
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !451
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #6, !dbg !452
  br label %15, !dbg !453

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !454
  ret void, !dbg !455
}

; Function Attrs: noimplicitfloat
declare !dbg !456 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFx_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !457 {
    #dbg_value(ptr %0, !459, !DIExpression(), !461)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !462
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !463
    #dbg_value(ptr addrspace(271) %3, !460, !DIExpression(), !461)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !464
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !464
  %6 = and i32 %5, 16, !dbg !466
  %7 = icmp eq i32 %6, 0, !dbg !467
  br i1 %7, label %21, label %8, !dbg !468

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !469
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !469
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !472
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !473
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !474
  %14 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %11, ptr noundef %13) #6, !dbg !475
  %15 = icmp eq i32 %14, 0, !dbg !476
  %16 = load i32, ptr addrspace(271) %4, align 16, !dbg !477
  %17 = and i32 %16, -9, !dbg !478
  %18 = select i1 %15, i32 0, i32 8, !dbg !478
  %19 = or disjoint i32 %17, %18, !dbg !478
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1368, !dbg !479
  store i32 0, ptr addrspace(271) %20, align 8, !dbg !480
  br label %21, !dbg !481

21:                                               ; preds = %8, %1
  %22 = phi i32 [ %19, %8 ], [ %5, %1 ], !dbg !482
  %23 = or i32 %22, 16, !dbg !483
  store i32 %23, ptr addrspace(271) %4, align 16, !dbg !484
  ret void, !dbg !485
}

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBodyFx_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !489 {
    #dbg_value(ptr %0, !491, !DIExpression(), !492)
  ret void, !dbg !493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFxMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !494 {
    #dbg_value(ptr %0, !496, !DIExpression(), !506)
    #dbg_value(i64 848, !502, !DIExpression(), !507)
  %2 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !508
    #dbg_value(ptr %2, !505, !DIExpression(), !507)
  %3 = tail call ptr @BtlPool_Alloc(ptr noundef %2, i32 noundef 848) #6, !dbg !509
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !510
  store ptr addrspace(271) %4, ptr @gEftBodyFx, align 4, !dbg !511
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 848) #6, !dbg !512
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 3, i32 noundef 1392) #6, !dbg !513
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !514
  store ptr addrspace(271) %7, ptr @gEftBodyFxList, align 4, !dbg !515
    #dbg_value(i32 575, !497, !DIExpression(), !506)
    #dbg_value(i32 0, !501, !DIExpression(), !506)
    #dbg_value(i32 poison, !501, !DIExpression(), !506)
  %8 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !516
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !519
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %9, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 575) #6, !dbg !520
    #dbg_value(i32 poison, !501, !DIExpression(), !506)
  ret void, !dbg !521
}

; Function Attrs: noimplicitfloat
declare !dbg !522 dso_local ptr @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !525 dso_local ptr @BtlPool_Alloc(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !531 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFxMgr_Term() local_unnamed_addr #0 !dbg !535 {
    #dbg_value(i32 0, !539, !DIExpression(), !552)
    #dbg_value(i32 poison, !539, !DIExpression(), !552)
  %1 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !553
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !556
  tail call void @EftEmit_FreeSet(ptr noundef %2) #6, !dbg !557
    #dbg_value(i32 poison, !539, !DIExpression(), !552)
  %3 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !558
    #dbg_value(ptr addrspace(271) %3, !540, !DIExpression(), !559)
  %4 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !560
    #dbg_value(ptr %4, !551, !DIExpression(), !559)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !561
  tail call void @BtlPool_Free(ptr noundef %4, ptr noundef %5) #6, !dbg !562
  store ptr addrspace(271) null, ptr @gEftBodyFx, align 4, !dbg !563
  ret void, !dbg !564
}

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !568 dso_local void @BtlPool_Free(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBodyFxMgr_Update() local_unnamed_addr #0 !dbg !569 {
    #dbg_value(i32 0, !571, !DIExpression(), !572)
    #dbg_value(i32 poison, !571, !DIExpression(), !572)
  %1 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !573
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !576
  tail call void @EftEmit_BeginFrame(ptr noundef %2) #6, !dbg !577
    #dbg_value(i32 poison, !571, !DIExpression(), !572)
  ret void, !dbg !578
}

; Function Attrs: noimplicitfloat
declare !dbg !579 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBodyFx_Start(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !580 {
    #dbg_value(ptr %0, !584, !DIExpression(DW_OP_deref), !585)
  %2 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !586
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 800, !dbg !588
  %4 = load i32, ptr %0, align 4, !dbg !589
  %5 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %4, !dbg !586
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !586
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !590
  br i1 %7, label %8, label %24, !dbg !591

8:                                                ; preds = %1
  %9 = load ptr addrspace(271), ptr @gEftBodyFxList, align 4, !dbg !592
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !592
  %11 = tail call ptr @BtlTaskList_AddTail(ptr noundef %10, ptr noundef nonnull @gEftBodyFxClass, ptr noundef nonnull %0) #6, !dbg !593
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !594
  %13 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !595
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 800, !dbg !596
  %15 = load i32, ptr %0, align 4, !dbg !597
  %16 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %14, i32 %15, !dbg !595
  store ptr addrspace(271) %12, ptr addrspace(271) %16, align 4, !dbg !598
  %17 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !599
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 800, !dbg !600
  %19 = load i32, ptr %0, align 4, !dbg !601
  %20 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %18, i32 %19, !dbg !599
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !599
  %22 = icmp ne ptr addrspace(271) %21, null, !dbg !602
  %23 = zext i1 %22 to i32, !dbg !603
  br label %24, !dbg !604

24:                                               ; preds = %1, %8
  %25 = phi i32 [ %23, %8 ], [ 0, %1 ], !dbg !585
  ret i32 %25, !dbg !605
}

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBodyFx_Stop(i32 noundef %0) local_unnamed_addr #5 !dbg !609 {
    #dbg_value(i32 %0, !613, !DIExpression(), !616)
  %2 = load ptr addrspace(271), ptr @gEftBodyFx, align 4, !dbg !617
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 800, !dbg !618
  %4 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %0, !dbg !617
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !619
    #dbg_value(ptr addrspace(271) %5, !614, !DIExpression(), !616)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !620
  br i1 %6, label %16, label %7, !dbg !622

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !623
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !624
    #dbg_value(ptr addrspace(271) %9, !615, !DIExpression(), !616)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1360, !dbg !625
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !625
  %12 = and i32 %11, 1, !dbg !627
  %13 = icmp eq i32 %12, 0, !dbg !628
  br i1 %13, label %16, label %14, !dbg !629

14:                                               ; preds = %7
  %15 = or i32 %11, 2, !dbg !630
  store i32 %15, ptr addrspace(271) %10, align 16, !dbg !631
  br label %16, !dbg !632

16:                                               ; preds = %7, %1, %14
  %17 = phi i32 [ 0, %1 ], [ 1, %14 ], [ 0, %7 ], !dbg !616
  ret i32 %17, !dbg !633
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDiscMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !634 {
    #dbg_value(ptr %0, !636, !DIExpression(), !643)
    #dbg_value(i64 4, !637, !DIExpression(), !644)
  %2 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !645
    #dbg_value(ptr %2, !639, !DIExpression(), !644)
  %3 = tail call ptr @BtlPool_Alloc(ptr noundef %2, i32 noundef 4) #6, !dbg !646
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !647
  store ptr addrspace(271) %4, ptr @gEftDisc, align 4, !dbg !648
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !649
    #dbg_value(i32 1712, !640, !DIExpression(), !650)
  %5 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !651
    #dbg_value(ptr %5, !642, !DIExpression(), !650)
  %6 = tail call ptr @BtlPool_Alloc(ptr noundef %5, i32 noundef 1712) #6, !dbg !652
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !653
  %8 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !654
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !655
  %9 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 568) #6, !dbg !656
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !657
  %11 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !658
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !659
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1344, !dbg !660
  store ptr addrspace(271) %10, ptr addrspace(271) %13, align 8, !dbg !661
  %14 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 570) #6, !dbg !662
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !663
  %16 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !664
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !665
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1348, !dbg !666
  store ptr addrspace(271) %15, ptr addrspace(271) %18, align 4, !dbg !667
  %19 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 569) #6, !dbg !668
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !669
  %21 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !670
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !671
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1352, !dbg !672
  store ptr addrspace(271) %20, ptr addrspace(271) %23, align 8, !dbg !673
  %24 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 571) #6, !dbg !674
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !675
  %26 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !676
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !677
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1356, !dbg !678
  store ptr addrspace(271) %25, ptr addrspace(271) %28, align 4, !dbg !679
  %29 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !680
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !681
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !682
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1344, !dbg !683
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 8, !dbg !683
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !684
  tail call void @EftTexSet_Load32(ptr noundef %31, ptr noundef %34) #6, !dbg !685
  %35 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !686
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !687
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 520, !dbg !688
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !689
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1348, !dbg !690
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !690
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !691
  tail call void @EftTexSet_Load32(ptr noundef %38, ptr noundef %41) #6, !dbg !692
  %42 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !693
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !694
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1056, !dbg !695
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !693
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1352, !dbg !696
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 8, !dbg !696
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !697
  tail call void @EftMesh_Init(ptr noundef %45, ptr noundef %48) #6, !dbg !698
  %49 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !699
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !700
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1200, !dbg !701
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !699
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1356, !dbg !702
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !702
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !703
  tail call void @EftMesh_Init(ptr noundef %52, ptr noundef %55) #6, !dbg !704
  %56 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !705
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !706
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1056, !dbg !707
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !705
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !708
  tail call void @EftMesh_SetTex(ptr noundef %59, ptr noundef %60) #6, !dbg !709
  %61 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !710
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !711
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1200, !dbg !712
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !710
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 520, !dbg !713
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !714
  tail call void @EftMesh_SetTex(ptr noundef %64, ptr noundef %66) #6, !dbg !715
  %67 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !716
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !717
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 1056, !dbg !718
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !716
  tail call void @EftMesh_SetTexBase(ptr noundef %70, i32 noundef 0) #6, !dbg !719
  %71 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !720
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !721
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1200, !dbg !722
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !720
  tail call void @EftMesh_SetTexBase(ptr noundef %74, i32 noundef 0) #6, !dbg !723
  %75 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !724
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !725
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 1040, !dbg !726
  store i32 0, ptr addrspace(271) %77, align 8, !dbg !727
  %78 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 20, i32 noundef 1216) #6, !dbg !728
  %79 = addrspacecast ptr %78 to ptr addrspace(271), !dbg !729
  %80 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !730
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !731
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1360, !dbg !732
  store ptr addrspace(271) %79, ptr addrspace(271) %82, align 8, !dbg !733
  ret void, !dbg !734
}

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @EftMesh_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local void @EftMesh_SetTex(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !743 dso_local void @EftMesh_SetTexBase(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftDiscMgr_Update() local_unnamed_addr #5 !dbg !746 {
  %1 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !747
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !748
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 516, !dbg !749
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !750
  %4 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !751
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !752
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1036, !dbg !753
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !754
  ret void, !dbg !755
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftDiscMgr_Reset() local_unnamed_addr #4 !dbg !756 {
  ret void, !dbg !757
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDiscMgr_Term() local_unnamed_addr #0 !dbg !758 {
  tail call void @Port_StoryNativeDiscReset() #6, !dbg !805
  %1 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !806
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !807
    #dbg_value(ptr addrspace(271) %2, !760, !DIExpression(), !808)
  %3 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !809
    #dbg_value(ptr %3, !796, !DIExpression(), !808)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !810
  tail call void @BtlPool_Free(ptr noundef %3, ptr noundef %4) #6, !dbg !811
  %5 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !812
    #dbg_value(ptr addrspace(271) %5, !797, !DIExpression(), !813)
  %6 = tail call ptr @BtlPool_GetCurrent() #6, !dbg !814
    #dbg_value(ptr %6, !804, !DIExpression(), !813)
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !815
  tail call void @BtlPool_Free(ptr noundef %6, ptr noundef %7) #6, !dbg !816
  store ptr addrspace(271) null, ptr @gEftDisc, align 4, !dbg !817
  ret void, !dbg !818
}

; Function Attrs: noimplicitfloat
declare !dbg !819 dso_local void @Port_StoryNativeDiscReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !820 {
    #dbg_value(ptr %0, !879, !DIExpression(), !931)
    #dbg_value(ptr %1, !880, !DIExpression(), !931)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !932
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !933
    #dbg_value(ptr addrspace(271) %4, !881, !DIExpression(), !931)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !934
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1216) #6, !dbg !935
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !936
  %p32fix.2 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(96) %1, i64 96, i1 false), !dbg !937
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 86, !dbg !938
  %9 = load i8, ptr %8, align 2, !dbg !938
  %10 = zext i8 %9 to i32, !dbg !939
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !940
  %12 = load i32, ptr %11, align 4, !dbg !940
  %13 = icmp eq i32 %12, 0, !dbg !941
  %14 = select i1 %13, i32 35, i32 21, !dbg !941
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !942
  tail call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef %14, ptr noundef nonnull %15) #6, !dbg !943
  %16 = load i8, ptr %8, align 2, !dbg !944
  %17 = zext i8 %16 to i32, !dbg !945
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1120, !dbg !946
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !947
  tail call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef 17, ptr noundef %19) #6, !dbg !948
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1136, !dbg !949
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !950
  tail call void @Vec4_Copy(ptr noundef %21, ptr noundef %19) #6, !dbg !951
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1104, !dbg !952
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !953
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !954
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef nonnull %24) #6, !dbg !955
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1088, !dbg !956
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !957
  tail call void @Vec4_Set(ptr noundef %26, float noundef 1.270000e+02, float noundef 1.270000e+02, float noundef 1.270000e+02, float noundef 0.000000e+00) #6, !dbg !958
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !959
  %28 = load float, ptr %27, align 4, !dbg !959
  %29 = fmul float %28, 0x401921FB40000000, !dbg !960
  %30 = tail call float @EftMath_WrapAngle(float noundef %29) #6, !dbg !961
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1168, !dbg !962
  store float %30, ptr addrspace(271) %31, align 16, !dbg !963
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !964
  %33 = load float, ptr %32, align 16, !dbg !964
  %34 = fmul float %33, 3.000000e+01, !dbg !965
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1176, !dbg !966
  store float %34, ptr addrspace(271) %35, align 8, !dbg !967
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1172, !dbg !968
  store float %34, ptr addrspace(271) %36, align 4, !dbg !969
  %37 = load float, ptr %32, align 16, !dbg !970
  %38 = fcmp olt float %37, 0.000000e+00, !dbg !972
  br i1 %38, label %39, label %40, !dbg !973

39:                                               ; preds = %2
  store float 1.000000e+00, ptr addrspace(271) %35, align 8, !dbg !974
  store float -1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !976
  br label %40, !dbg !977

40:                                               ; preds = %39, %2
  %41 = load i8, ptr %8, align 2, !dbg !978
  %42 = zext i8 %41 to i32, !dbg !979
  %43 = tail call float @BtlCharApi_GetHeight(i32 noundef %42) #6, !dbg !980
  %44 = fdiv float %43, 0x4033599980000000, !dbg !981
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1204, !dbg !982
  store float %44, ptr addrspace(271) %45, align 4, !dbg !983
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !984
  %47 = load float, ptr %46, align 8, !dbg !984
  %48 = fmul float %47, 3.000000e+01, !dbg !985
    #dbg_value(float %48, !929, !DIExpression(), !931)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1200, !dbg !986
  store float 0.000000e+00, ptr addrspace(271) %49, align 16, !dbg !987
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1196, !dbg !988
  store float %48, ptr addrspace(271) %50, align 4, !dbg !989
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !990
  %52 = load float, ptr %51, align 4, !dbg !990
  %53 = fmul float %52, 3.000000e+01, !dbg !991
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1184, !dbg !992
  store float %53, ptr addrspace(271) %54, align 16, !dbg !993
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !994
  %56 = load float, ptr %55, align 16, !dbg !994
  %57 = fsub float 1.000000e+00, %56, !dbg !995
  %58 = fmul float %48, %57, !dbg !996
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1188, !dbg !997
  store float %58, ptr addrspace(271) %59, align 4, !dbg !998
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1192, !dbg !999
  store float %58, ptr addrspace(271) %60, align 8, !dbg !1000
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 87, !dbg !1001
  %62 = load i8, ptr %61, align 1, !dbg !1002
  switch i8 %62, label %159 [
    i8 0, label %63
    i8 1, label %63
    i8 2, label %103
    i8 3, label %130
    i8 4, label %142
  ], !dbg !1003

63:                                               ; preds = %40, %40
  %64 = load float, ptr addrspace(271) %31, align 16, !dbg !1004
    #dbg_value(float %64, !930, !DIExpression(), !931)
  %65 = load i32, ptr %11, align 4, !dbg !1006
  %66 = icmp eq i32 %65, 0, !dbg !1008
  %67 = fneg float %64
  %68 = select i1 %66, float %67, float %64, !dbg !1009
    #dbg_value(float %68, !930, !DIExpression(), !931)
  store float %68, ptr addrspace(271) %31, align 16, !dbg !1010
  %69 = tail call i32 @Port_Rand() #6, !dbg !1011
  %70 = sitofp i32 %69 to float, !dbg !1012
  %71 = fdiv float %70, 0x41DFFFFFE0000000, !dbg !1013
  %72 = fmul float %71, 0x3F847AE140000000, !dbg !1014
  %73 = fadd float %72, 0x3FB9999980000000, !dbg !1015
  %74 = fmul float %73, 0x400921FB40000000, !dbg !1016
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1152, !dbg !1017
  store float %74, ptr addrspace(271) %75, align 16, !dbg !1018
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !1019
    #dbg_value(ptr addrspace(271) %76, !928, !DIExpression(), !931)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1020
  %78 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1021
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !1022
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1056, !dbg !1023
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1021
  tail call void @EftMesh_Copy(ptr noundef %77, ptr noundef %81) #6, !dbg !1024
  %82 = load i8, ptr %8, align 2, !dbg !1025
  %83 = zext i8 %82 to i32, !dbg !1027
  %84 = load i8, ptr %61, align 1, !dbg !1028
  %85 = zext i8 %84 to i32, !dbg !1029
  %86 = tail call i32 @EftDiscMgr_PushHeld(ptr noundef nonnull %0, i32 noundef %83, i32 noundef %85) #6, !dbg !1030
  %87 = icmp eq i32 %86, 0, !dbg !1031
  br i1 %87, label %88, label %92, !dbg !1032

88:                                               ; preds = %63
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1033
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1035
  %91 = or i32 %90, 4, !dbg !1036
  store i32 %91, ptr addrspace(271) %89, align 4, !dbg !1037
  br label %92, !dbg !1038

92:                                               ; preds = %88, %63
  %93 = load i8, ptr %61, align 1, !dbg !1039
  %94 = icmp eq i8 %93, 1, !dbg !1041
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1042
  %97 = or i32 %96, 4096, !dbg !1043
  %98 = select i1 %94, i32 %97, i32 %96, !dbg !1043
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1044
  %100 = or i32 %98, 8, !dbg !1045
  store i32 %100, ptr addrspace(271) %99, align 4, !dbg !1046
  %101 = load float, ptr addrspace(271) %45, align 4, !dbg !1047
  %102 = fmul float %101, 1.500000e+00, !dbg !1048
  store float %102, ptr addrspace(271) %45, align 4, !dbg !1049
  br label %163, !dbg !1050

103:                                              ; preds = %40
  %104 = load float, ptr addrspace(271) %31, align 16, !dbg !1051
    #dbg_value(float %104, !930, !DIExpression(), !931)
  %105 = load i32, ptr %11, align 4, !dbg !1052
  %106 = icmp eq i32 %105, 0, !dbg !1054
  %107 = fneg float %104
  %108 = select i1 %106, float %107, float %104, !dbg !1055
    #dbg_value(float %108, !930, !DIExpression(), !931)
  store float %108, ptr addrspace(271) %31, align 16, !dbg !1056
  %109 = tail call i32 @Port_Rand() #6, !dbg !1057
  %110 = sitofp i32 %109 to float, !dbg !1058
  %111 = fdiv float %110, 0x41DFFFFFE0000000, !dbg !1059
  %112 = fmul float %111, 0x3F847AE140000000, !dbg !1060
  %113 = fadd float %112, 0x3FB9999980000000, !dbg !1061
  %114 = fmul float %113, 0x400921FB40000000, !dbg !1062
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1152, !dbg !1063
  store float %114, ptr addrspace(271) %115, align 16, !dbg !1064
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !1065
    #dbg_value(ptr addrspace(271) %116, !928, !DIExpression(), !931)
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1066
  %118 = load ptr addrspace(271), ptr %117, align 4, !dbg !1066
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !1067
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !1068
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1069
  tail call void @EftEmit_InitState(ptr noundef %119, ptr noundef %121) #6, !dbg !1070
  %122 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !1071
  %123 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1072
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !1073
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1056, !dbg !1074
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !1072
  tail call void @EftMesh_Copy(ptr noundef %122, ptr noundef %126) #6, !dbg !1075
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1076
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !1077
  %129 = or i32 %128, 136, !dbg !1078
  store i32 %129, ptr addrspace(271) %127, align 4, !dbg !1079
  br label %163, !dbg !1080

130:                                              ; preds = %40
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1160, !dbg !1081
  store float 0x400921FB40000000, ptr addrspace(271) %131, align 8, !dbg !1082
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !1083
    #dbg_value(ptr addrspace(271) %132, !928, !DIExpression(), !931)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1180, !dbg !1084
  store float 1.000000e+00, ptr addrspace(271) %133, align 4, !dbg !1085
  %134 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1086
  %135 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1087
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1088
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1200, !dbg !1089
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !1087
  tail call void @EftMesh_Copy(ptr noundef %134, ptr noundef %138) #6, !dbg !1090
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1091
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1092
  %141 = or i32 %140, 32, !dbg !1093
  store i32 %141, ptr addrspace(271) %139, align 4, !dbg !1094
  br label %163, !dbg !1095

142:                                              ; preds = %40
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1160, !dbg !1096
  store float 0x400921FB40000000, ptr addrspace(271) %143, align 8, !dbg !1097
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1180, !dbg !1098
  store float 1.000000e+00, ptr addrspace(271) %144, align 4, !dbg !1099
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !1100
    #dbg_value(ptr addrspace(271) %145, !928, !DIExpression(), !931)
  %146 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1101
  %147 = load ptr addrspace(271), ptr %146, align 4, !dbg !1101
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !1102
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !1103
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !1104
  tail call void @EftEmit_InitState(ptr noundef %148, ptr noundef %150) #6, !dbg !1105
  %151 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1106
  %152 = load ptr addrspace(271), ptr @gEftDisc, align 4, !dbg !1107
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !1108
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 1200, !dbg !1109
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1107
  tail call void @EftMesh_Copy(ptr noundef %151, ptr noundef %155) #6, !dbg !1110
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1111
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1112
  %158 = or i32 %157, 160, !dbg !1113
  store i32 %158, ptr addrspace(271) %156, align 4, !dbg !1114
  br label %163, !dbg !1115

159:                                              ; preds = %40
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !1116
    #dbg_value(ptr addrspace(271) %160, !928, !DIExpression(), !931)
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1117
  br label %163, !dbg !1119

163:                                              ; preds = %159, %142, %130, %103, %92
  %164 = phi i32 [ %162, %159 ], [ %100, %92 ], [ %129, %103 ], [ %141, %130 ], [ %158, %142 ], !dbg !1117
  %165 = phi ptr addrspace(271) [ %160, %159 ], [ %76, %92 ], [ %116, %103 ], [ %132, %130 ], [ %145, %142 ], !dbg !1042
    #dbg_value(ptr addrspace(271) %165, !928, !DIExpression(), !931)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1212, !dbg !1117
  %167 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !1120
  %168 = load i8, ptr %8, align 2, !dbg !1120
  %169 = zext i8 %168 to i32, !dbg !1120
  %170 = lshr i32 %164, 7
  %171 = and i32 %170, 1
  tail call void @EftMesh_SetOwner(ptr noundef %167, i32 noundef %169, i32 noundef %171) #6, !dbg !1120
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1016, !dbg !1121
  %173 = load ptr addrspace(271), ptr addrspace(271) %172, align 8, !dbg !1121
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !1122
  %175 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !1123
  %176 = load i8, ptr %175, align 4, !dbg !1123
  %177 = zext i8 %176 to i32, !dbg !1124
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 85, !dbg !1125
  %179 = load i8, ptr %178, align 1, !dbg !1125
  %180 = zext i8 %179 to i32, !dbg !1126
  tail call void @EftDisc_SetTex(ptr noundef %5, ptr noundef %174, i32 noundef %177, i32 noundef %180) #6, !dbg !1127
  %181 = load i32, ptr addrspace(271) %166, align 4, !dbg !1128
  %182 = or i32 %181, 1, !dbg !1129
  store i32 %182, ptr addrspace(271) %166, align 4, !dbg !1130
  %183 = load i8, ptr %8, align 2, !dbg !1131
  %184 = zext i8 %183 to i32, !dbg !1132
  %185 = icmp eq i8 %183, 0, !dbg !1133
  br i1 %185, label %192, label %186, !dbg !1134

186:                                              ; preds = %163
  %187 = add i8 %183, -2, !dbg !1135
  %188 = icmp ult i8 %187, 14, !dbg !1135
  br i1 %188, label %189, label %192, !dbg !1136

189:                                              ; preds = %186
  %190 = shl nuw nsw i32 %184, 20, !dbg !1137
  %191 = add nsw i32 %190, -1048576, !dbg !1137
  br label %192, !dbg !1138

192:                                              ; preds = %189, %186, %163
  %193 = phi i32 [ 2048, %163 ], [ %191, %189 ], [ 4096, %186 ], !dbg !1132
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %193) #6, !dbg !1139
  ret void, !dbg !1140
}

; Function Attrs: noimplicitfloat
declare !dbg !1141 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1142 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1145 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1148 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1149 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1152 dso_local void @EftMesh_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1153 dso_local i32 @EftDiscMgr_PushHeld(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1156 dso_local void @EftMesh_SetOwner(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1159 dso_local void @EftDisc_SetTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDisc_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1163 {
  %2 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !1203
    #dbg_assign(i1 poison, !1166, !DIExpression(), !1203, ptr %2, !DIExpression(), !1204)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1205
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1205, ptr %3, !DIExpression(), !1204)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !1206
    #dbg_assign(i1 poison, !1169, !DIExpression(), !1206, ptr %4, !DIExpression(), !1204)
    #dbg_value(ptr %0, !1165, !DIExpression(), !1204)
  %5 = tail call i32 @Port_StoryNativeDiscUpdate(ptr noundef %0) #6, !dbg !1207
  %6 = icmp eq i32 %5, 0, !dbg !1209
  br i1 %6, label %7, label %369, !dbg !1210

7:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1211
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1212
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1213
    #dbg_value(i32 0, !1176, !DIExpression(), !1204)
    #dbg_value(float 0.000000e+00, !1177, !DIExpression(), !1204)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1214
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1215
    #dbg_value(ptr addrspace(271) %9, !1178, !DIExpression(), !1204)
    #dbg_value(ptr addrspace(271) %9, !1179, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !1204)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1212, !dbg !1216
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1216
  %12 = and i32 %11, 128, !dbg !1218
  %13 = icmp eq i32 %12, 0, !dbg !1219
  br i1 %13, label %14, label %42, !dbg !1220

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 134, !dbg !1221
  %16 = load i8, ptr addrspace(271) %15, align 2, !dbg !1221
  %17 = zext i8 %16 to i32, !dbg !1223
  %18 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %17, i32 noundef 0) #6, !dbg !1224
    #dbg_value(i32 %18, !1181, !DIExpression(), !1204)
  %19 = load i8, ptr addrspace(271) %15, align 2, !dbg !1225
  %20 = zext i8 %19 to i32, !dbg !1227
  %21 = tail call i32 @BtlCharApi_IsChanging(i32 noundef %20) #6, !dbg !1228
  %22 = icmp eq i32 %21, 0, !dbg !1229
  br i1 %22, label %26, label %23, !dbg !1230

23:                                               ; preds = %14
  %24 = load i32, ptr addrspace(271) %10, align 4, !dbg !1231
  %25 = or i32 %24, 4, !dbg !1233
  store i32 %25, ptr addrspace(271) %10, align 4, !dbg !1234
  br label %26, !dbg !1235

26:                                               ; preds = %23, %14
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 135, !dbg !1236
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1236
  %29 = icmp eq i8 %28, 0, !dbg !1238
  br i1 %29, label %30, label %55, !dbg !1239

30:                                               ; preds = %26
  %31 = load i32, ptr addrspace(271) %10, align 4, !dbg !1240
  %32 = and i32 %31, 8, !dbg !1241
  %33 = icmp eq i32 %32, 0, !dbg !1242
  br i1 %33, label %55, label %34, !dbg !1243

34:                                               ; preds = %30
  %35 = load i8, ptr addrspace(271) %15, align 2, !dbg !1244
  %36 = zext i8 %35 to i32, !dbg !1245
  %37 = tail call i32 @BtlCharApi_IsChargingKiBlast(i32 noundef %36) #6, !dbg !1246
  %38 = icmp eq i32 %37, 0, !dbg !1247
  br i1 %38, label %39, label %55, !dbg !1248

39:                                               ; preds = %34
  %40 = load i32, ptr addrspace(271) %10, align 4, !dbg !1249
  %41 = or i32 %40, 1028, !dbg !1251
  store i32 %41, ptr addrspace(271) %10, align 4, !dbg !1252
  br label %55, !dbg !1253

42:                                               ; preds = %7
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !1254
    #dbg_value(ptr addrspace(271) %43, !1179, !DIExpression(), !1204)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 134, !dbg !1255
  %45 = load i8, ptr addrspace(271) %44, align 2, !dbg !1255
  %46 = zext i8 %45 to i32, !dbg !1257
  %47 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %46, i32 noundef 1) #6, !dbg !1258
    #dbg_value(i32 %47, !1181, !DIExpression(), !1204)
  %48 = load ptr addrspace(271), ptr addrspace(271) %43, align 16, !dbg !1259
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 36, !dbg !1260
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !1260
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 60, !dbg !1261
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1261
    #dbg_value(i32 %52, !1176, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1204)
  %53 = and i32 %52, 2
  %54 = icmp ne i32 %53, 0
  br label %55

55:                                               ; preds = %26, %30, %34, %39, %42
  %56 = phi i32 [ %47, %42 ], [ %18, %34 ], [ %18, %39 ], [ %18, %30 ], [ %18, %26 ], !dbg !1262
  %57 = phi i1 [ %54, %42 ], [ false, %34 ], [ false, %39 ], [ false, %30 ], [ false, %26 ], !dbg !1204
    #dbg_value(i32 poison, !1176, !DIExpression(), !1204)
    #dbg_value(i32 %56, !1181, !DIExpression(), !1204)
  %58 = icmp ne i32 %56, 0, !dbg !1263
  %59 = select i1 %58, i1 true, i1 %57, !dbg !1264
  br i1 %59, label %362, label %60, !dbg !1264

60:                                               ; preds = %55
  %61 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 32) #6, !dbg !1265
  %62 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 16) #6, !dbg !1266
  %63 = load i32, ptr addrspace(271) %10, align 4, !dbg !1267
  %64 = and i32 %63, 8, !dbg !1269
  %65 = icmp eq i32 %64, 0, !dbg !1270
  br i1 %65, label %123, label %66, !dbg !1271

66:                                               ; preds = %60
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 135, !dbg !1272
  %68 = load i8, ptr addrspace(271) %67, align 1, !dbg !1272
  %69 = icmp ult i8 %68, 3, !dbg !1275
  br i1 %69, label %70, label %116, !dbg !1276

70:                                               ; preds = %66
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1208, !dbg !1277
  %72 = load float, ptr addrspace(271) %71, align 8, !dbg !1277
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1184, !dbg !1280
  %74 = load float, ptr addrspace(271) %73, align 16, !dbg !1280
  %75 = fcmp olt float %72, %74, !dbg !1281
  br i1 %75, label %76, label %83, !dbg !1282

76:                                               ; preds = %70
  %77 = fdiv float %72, %74, !dbg !1283
    #dbg_value(float %77, !1183, !DIExpression(), !1204)
  %78 = fcmp olt float %77, 0.000000e+00, !dbg !1285
  %79 = fcmp ogt float %77, 1.000000e+00, !dbg !1286
  %80 = select i1 %79, float 1.000000e+00, float %77, !dbg !1286
  %81 = select i1 %78, float 0.000000e+00, float %80, !dbg !1286
    #dbg_value(float %81, !1184, !DIExpression(), !1204)
  %82 = fmul float %81, 1.270000e+02, !dbg !1287
  br label %85, !dbg !1288

83:                                               ; preds = %70
  %84 = or i32 %63, 2048, !dbg !1289
  store i32 %84, ptr addrspace(271) %10, align 4, !dbg !1291
  br label %85

85:                                               ; preds = %83, %76
  %86 = phi float [ %81, %76 ], [ 1.000000e+00, %83 ], !dbg !1292
  %87 = phi float [ %82, %76 ], [ 1.270000e+02, %83 ], !dbg !1292
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1180, !dbg !1292
  store float %86, ptr addrspace(271) %88, align 4, !dbg !1292
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1100, !dbg !1292
  store float %87, ptr addrspace(271) %89, align 4, !dbg !1292
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 140, !dbg !1293
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1293
  %92 = icmp eq i32 %91, 0, !dbg !1295
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 134, !dbg !1296
  %94 = load i8, ptr addrspace(271) %93, align 2, !dbg !1296
  %95 = zext i8 %94 to i32, !dbg !1296
  %96 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1296
  %97 = select i1 %92, i32 34, i32 20
  %98 = select i1 %92, i32 35, i32 21
  call void @BtlCharApi_GetNodePos(i32 noundef %95, i32 noundef %97, ptr noundef nonnull %2) #6, !dbg !1296
  %99 = load i8, ptr addrspace(271) %93, align 2, !dbg !1296
  %100 = zext i8 %99 to i32, !dbg !1296
  call void @BtlCharApi_GetNodePos(i32 noundef %100, i32 noundef %98, ptr noundef nonnull %96) #6, !dbg !1296
  %101 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1297
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %101, ptr noundef nonnull %2) #6, !dbg !1298
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #6, !dbg !1299
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1204, !dbg !1300
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !1300
  %104 = fmul float %103, 3.000000e+00, !dbg !1301
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %104) #6, !dbg !1302
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1303
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1304
  call void @Vec3_Add(ptr noundef %106, ptr noundef nonnull %101, ptr noundef nonnull %3) #6, !dbg !1305
  %107 = load float, ptr addrspace(271) %71, align 8, !dbg !1306
  %108 = fmul float %107, 0x3FA47AE140000000, !dbg !1307
  %109 = fmul float %108, 0x400921FB40000000, !dbg !1308
  %110 = call float @EftMath_WrapAngle(float noundef %109) #6, !dbg !1309
  %111 = call float @Port_cosf(float noundef %110) #6, !dbg !1310
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !1311
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !1312
  %114 = fadd float %111, %113, !dbg !1313
  store float %114, ptr addrspace(271) %112, align 4, !dbg !1314
  %115 = load i32, ptr addrspace(271) %10, align 4, !dbg !1315
  br label %116, !dbg !1317

116:                                              ; preds = %85, %66
  %117 = phi i32 [ %115, %85 ], [ %63, %66 ], !dbg !1315
  %118 = and i32 %117, 6144, !dbg !1318
  %119 = icmp eq i32 %118, 6144, !dbg !1318
  br i1 %119, label %120, label %123, !dbg !1318

120:                                              ; preds = %116
  %121 = and i32 %117, -41, !dbg !1319
  %122 = or disjoint i32 %121, 32, !dbg !1323
  store i32 %122, ptr addrspace(271) %10, align 4, !dbg !1324
  br label %123, !dbg !1325

123:                                              ; preds = %116, %120, %60
  %124 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #6, !dbg !1326
  %125 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1327
  %126 = call ptr @memset(ptr noundef nonnull %125, i32 noundef 0, i32 noundef 16) #6, !dbg !1328
  %127 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 16) #6, !dbg !1329
  %128 = load i32, ptr addrspace(271) %10, align 4, !dbg !1330
  %129 = and i32 %128, 32, !dbg !1331
  %130 = icmp eq i32 %129, 0, !dbg !1332
  br i1 %130, label %266, label %131, !dbg !1333

131:                                              ; preds = %123
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !1334
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1335
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1336
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !1337
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 134, !dbg !1338
  %137 = load i8, ptr addrspace(271) %136, align 2, !dbg !1338
  %138 = zext i8 %137 to i32, !dbg !1339
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 100, !dbg !1340
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1340
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !1341
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !1341
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 120, !dbg !1342
  %144 = load float, ptr addrspace(271) %143, align 8, !dbg !1342
  call void @EftDisc_Home(ptr noundef %133, ptr noundef %135, ptr noundef %133, i32 noundef %138, float noundef %140, float noundef %142, float noundef %144) #6, !dbg !1343
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1104, !dbg !1344
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1345
  call void @Vec4_Copy(ptr noundef %146, ptr noundef %133) #6, !dbg !1346
  %147 = load float, ptr addrspace(271) %139, align 4, !dbg !1347
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef %133, float noundef %147) #6, !dbg !1348
  %148 = load i32, ptr addrspace(271) %10, align 4, !dbg !1349
  %149 = and i32 %148, 8192, !dbg !1351
  %150 = icmp eq i32 %149, 0, !dbg !1352
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1120, !dbg !1353
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !1353
  br i1 %150, label %156, label %153, !dbg !1354

153:                                              ; preds = %131
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1136, !dbg !1355
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1357
  call void @Vec4_Copy(ptr noundef %155, ptr noundef %152) #6, !dbg !1358
  call void @Vec4_Copy(ptr noundef %152, ptr noundef %135) #6, !dbg !1359
  br label %161, !dbg !1360

156:                                              ; preds = %131
  %157 = load i8, ptr addrspace(271) %136, align 2, !dbg !1361
  %158 = zext i8 %157 to i32, !dbg !1363
  call void @BtlCharApi_GetNodePos(i32 noundef %158, i32 noundef 17, ptr noundef %152) #6, !dbg !1364
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1136, !dbg !1365
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !1366
  call void @Vec4_Copy(ptr noundef %160, ptr noundef %152) #6, !dbg !1367
  br label %161

161:                                              ; preds = %156, %153
  call void @Vec3_Add(ptr noundef %135, ptr noundef %135, ptr noundef nonnull %3) #6, !dbg !1368
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !1369
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1369
  %164 = fneg float %163, !dbg !1370
  %165 = call float @Mathf_Asin(float noundef %164) #6, !dbg !1371
  %166 = call float @EftMath_WrapAngle(float noundef %165) #6, !dbg !1372
    #dbg_value(float %166, !1177, !DIExpression(), !1204)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 135, !dbg !1373
  %168 = load i8, ptr addrspace(271) %167, align 1, !dbg !1373
  %169 = icmp ult i8 %168, 3, !dbg !1375
  br i1 %169, label %186, label %170, !dbg !1376

170:                                              ; preds = %161
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1208, !dbg !1377
  %172 = load float, ptr addrspace(271) %171, align 8, !dbg !1377
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1184, !dbg !1380
  %174 = load float, ptr addrspace(271) %173, align 16, !dbg !1380
  %175 = fcmp olt float %172, %174, !dbg !1381
  br i1 %175, label %176, label %183, !dbg !1382

176:                                              ; preds = %170
  %177 = fdiv float %172, %174, !dbg !1383
    #dbg_value(float %177, !1183, !DIExpression(), !1204)
  %178 = fcmp olt float %177, 0.000000e+00, !dbg !1385
  %179 = fcmp ogt float %177, 1.000000e+00, !dbg !1386
  %180 = select i1 %179, float 1.000000e+00, float %177, !dbg !1386
    #dbg_value(float poison, !1184, !DIExpression(), !1204)
  %181 = fmul float %180, 1.270000e+02, !dbg !1387
  %182 = select i1 %178, float 0.000000e+00, float %181, !dbg !1386
  br label %183, !dbg !1388

183:                                              ; preds = %170, %176
  %184 = phi float [ %182, %176 ], [ 1.270000e+02, %170 ]
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1100, !dbg !1389
  store float %184, ptr addrspace(271) %185, align 4, !dbg !1389
  br label %186, !dbg !1390

186:                                              ; preds = %183, %161
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1196, !dbg !1390
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !1390
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1188, !dbg !1392
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !1392
  %191 = fsub float %188, %190, !dbg !1393
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1200, !dbg !1394
  %193 = load float, ptr addrspace(271) %192, align 16, !dbg !1394
  %194 = fcmp ugt float %191, %193, !dbg !1395
  br i1 %194, label %195, label %199, !dbg !1396

195:                                              ; preds = %186
  %196 = load i32, ptr addrspace(271) %10, align 4, !dbg !1397
  %197 = and i32 %196, 2, !dbg !1398
  %198 = icmp eq i32 %197, 0, !dbg !1399
  br i1 %198, label %210, label %199, !dbg !1400

199:                                              ; preds = %195, %186
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1192, !dbg !1401
  %201 = load float, ptr addrspace(271) %200, align 8, !dbg !1401
  %202 = fdiv float %201, %190, !dbg !1403
    #dbg_value(float %202, !1183, !DIExpression(), !1204)
  %203 = fcmp olt float %202, 0.000000e+00, !dbg !1404
  %204 = fcmp ogt float %202, 1.000000e+00, !dbg !1405
  %205 = select i1 %204, float 1.000000e+00, float %202, !dbg !1405
    #dbg_value(float poison, !1184, !DIExpression(), !1204)
  %206 = fmul float %205, 1.270000e+02, !dbg !1406
  %207 = select i1 %203, float 0.000000e+00, float %206, !dbg !1405
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1100, !dbg !1407
  store float %207, ptr addrspace(271) %208, align 4, !dbg !1408
  %209 = fadd float %201, -1.000000e+00, !dbg !1409
  store float %209, ptr addrspace(271) %200, align 8, !dbg !1410
  br label %210, !dbg !1411

210:                                              ; preds = %199, %195
  br i1 %169, label %211, label %258, !dbg !1412

211:                                              ; preds = %210
    #dbg_value(float 0.000000e+00, !1185, !DIExpression(), !1413)
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1172, !dbg !1414
  %213 = load float, ptr addrspace(271) %212, align 4, !dbg !1414
  %214 = fcmp ogt float %213, 0.000000e+00, !dbg !1416
  br i1 %214, label %215, label %227, !dbg !1417

215:                                              ; preds = %211
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1176, !dbg !1418
  %217 = load float, ptr addrspace(271) %216, align 8, !dbg !1418
  %218 = fdiv float %213, %217, !dbg !1420
    #dbg_value(float %218, !1183, !DIExpression(), !1204)
  %219 = fcmp olt float %218, 0.000000e+00, !dbg !1421
  %220 = fcmp ogt float %218, 1.000000e+00, !dbg !1423
  %221 = select i1 %220, float 1.000000e+00, float %218, !dbg !1423
  %222 = select i1 %219, float 0.000000e+00, float %221, !dbg !1423
    #dbg_value(float %222, !1185, !DIExpression(), !1413)
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1168, !dbg !1424
  %224 = load float, ptr addrspace(271) %223, align 16, !dbg !1424
  %225 = fmul float %224, %222, !dbg !1425
  store float %225, ptr addrspace(271) %223, align 16, !dbg !1426
  %226 = fadd float %213, -1.000000e+00, !dbg !1427
  store float %226, ptr addrspace(271) %212, align 4, !dbg !1428
  br label %227, !dbg !1429

227:                                              ; preds = %215, %211
  %228 = load i8, ptr addrspace(271) %136, align 2, !dbg !1430
  %229 = zext i8 %228 to i32, !dbg !1431
  %230 = call i32 @BtlCharApi_IsLockedOn(i32 noundef %229) #6, !dbg !1432
  %231 = icmp eq i32 %230, 0, !dbg !1433
  br i1 %231, label %258, label %232, !dbg !1434

232:                                              ; preds = %227
    #dbg_value(ptr %2, !1196, !DIExpression(), !1435)
  %233 = load i8, ptr addrspace(271) %136, align 2, !dbg !1436
  %234 = zext i8 %233 to i32, !dbg !1437
  %235 = call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %234) #6, !dbg !1438
    #dbg_value(i32 %235, !1199, !DIExpression(), !1435)
  call void @BtlCharApi_GetNodePos(i32 noundef %235, i32 noundef 3, ptr noundef nonnull %2) #6, !dbg !1439
  call void @Vec3_Sub(ptr noundef nonnull %125, ptr noundef nonnull %2, ptr noundef %135) #6, !dbg !1440
  call void @Vec3_Normalize(ptr noundef nonnull %125, ptr noundef nonnull %125) #6, !dbg !1441
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1112, !dbg !1442
  %237 = load float, ptr addrspace(271) %236, align 8, !dbg !1442
  %238 = load float, ptr %125, align 16, !dbg !1443
  %239 = load float, ptr addrspace(271) %145, align 16, !dbg !1444
  %240 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1445
  %241 = load float, ptr %240, align 8, !dbg !1445
    #dbg_value(float poison, !1193, !DIExpression(), !1446)
  %242 = call float @Vec3_Dot(ptr noundef %146, ptr noundef nonnull %125) #6, !dbg !1447
  %243 = fcmp ult float %242, 0.000000e+00, !dbg !1448
  br i1 %243, label %258, label %244, !dbg !1449

244:                                              ; preds = %232
  %245 = fmul float %237, %238, !dbg !1450
  %246 = fmul float %239, %241, !dbg !1451
  %247 = fsub float %245, %246, !dbg !1452
    #dbg_value(float %247, !1193, !DIExpression(), !1446)
  %248 = fmul float %247, 0x400921FB40000000, !dbg !1453
  %249 = fmul float %248, 0x3FF3333320000000, !dbg !1454
    #dbg_value(float %249, !1200, !DIExpression(), !1455)
  %250 = fcmp olt float %249, 0xBFE921FB40000000, !dbg !1456
  br i1 %250, label %251, label %253, !dbg !1458

251:                                              ; preds = %244
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1164, !dbg !1459
  store float 0xBFE921FB40000000, ptr addrspace(271) %252, align 4, !dbg !1461
  br label %258, !dbg !1462

253:                                              ; preds = %244
  %254 = fcmp ogt float %249, 0x3FE921FB40000000, !dbg !1463
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1164, !dbg !1465
  br i1 %254, label %256, label %257, !dbg !1466

256:                                              ; preds = %253
  store float 0x3FE921FB40000000, ptr addrspace(271) %255, align 4, !dbg !1467
  br label %258, !dbg !1469

257:                                              ; preds = %253
  store float %249, ptr addrspace(271) %255, align 4, !dbg !1470
  br label %258

258:                                              ; preds = %232, %256, %257, %251, %227, %210
  %259 = load float, ptr addrspace(271) %192, align 16, !dbg !1472
  %260 = fadd float %259, 1.000000e+00, !dbg !1473
  store float %260, ptr addrspace(271) %192, align 16, !dbg !1474
  %261 = load float, ptr addrspace(271) %187, align 4, !dbg !1475
  %262 = fcmp ugt float %261, %260, !dbg !1477
  %263 = load i32, ptr addrspace(271) %10, align 4, !dbg !1478
  %264 = select i1 %262, i32 8192, i32 8196, !dbg !1479
  %265 = or i32 %264, %263, !dbg !1479
  br label %266, !dbg !1480

266:                                              ; preds = %258, %123
  %267 = phi i32 [ %265, %258 ], [ %128, %123 ]
  %268 = phi float [ %166, %258 ], [ 0.000000e+00, %123 ], !dbg !1204
    #dbg_value(float %268, !1177, !DIExpression(), !1204)
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1180, !dbg !1481
  %270 = load float, ptr addrspace(271) %269, align 4, !dbg !1481
  %271 = fcmp ugt float %270, 0.000000e+00, !dbg !1483
  br i1 %271, label %272, label %276, !dbg !1484

272:                                              ; preds = %266
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1100, !dbg !1485
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !1485
  %275 = fcmp ugt float %274, 0.000000e+00, !dbg !1486
  br i1 %275, label %278, label %276, !dbg !1487

276:                                              ; preds = %272, %266
  %277 = and i32 %267, -65, !dbg !1488
  br label %280, !dbg !1490

278:                                              ; preds = %272
  %279 = or i32 %267, 64, !dbg !1491
  br label %280

280:                                              ; preds = %278, %276
  %281 = phi i32 [ %279, %278 ], [ %277, %276 ], !dbg !1493
  store i32 %281, ptr addrspace(271) %10, align 4, !dbg !1493
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 135, !dbg !1494
  %283 = load i8, ptr addrspace(271) %282, align 1, !dbg !1494
  %284 = icmp ult i8 %283, 3, !dbg !1496
  br i1 %284, label %285, label %295, !dbg !1497

285:                                              ; preds = %280
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1152, !dbg !1498
  %287 = load float, ptr addrspace(271) %286, align 16, !dbg !1498
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1160, !dbg !1500
  %289 = load float, ptr addrspace(271) %288, align 8, !dbg !1501
  %290 = fadd float %287, %289, !dbg !1502
  store float %290, ptr addrspace(271) %288, align 8, !dbg !1503
  %291 = fneg float %290, !dbg !1504
  %292 = call float @EftMath_WrapAngle(float noundef %291) #6, !dbg !1505
  store float %292, ptr addrspace(271) %288, align 8, !dbg !1506
  %293 = load i8, ptr addrspace(271) %282, align 1, !dbg !1507
  %294 = icmp ult i8 %293, 3, !dbg !1509
  br i1 %294, label %302, label %295, !dbg !1510

295:                                              ; preds = %280, %285
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1152, !dbg !1511
  %297 = load float, ptr addrspace(271) %296, align 16, !dbg !1511
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1156, !dbg !1513
  %299 = load float, ptr addrspace(271) %298, align 4, !dbg !1514
  %300 = fadd float %297, %299, !dbg !1515
  store float %300, ptr addrspace(271) %298, align 4, !dbg !1516
  %301 = call float @EftMath_WrapAngle(float noundef %300) #6, !dbg !1517
  store float %301, ptr addrspace(271) %298, align 4, !dbg !1518
  br label %302, !dbg !1519

302:                                              ; preds = %295, %285
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !1520
  %304 = load float, ptr addrspace(271) %303, align 16, !dbg !1521
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !1522
  %306 = load float, ptr addrspace(271) %305, align 8, !dbg !1522
  %307 = call float @Port_atan2f(float noundef %304, float noundef %306) #6, !dbg !1523
  %308 = call float @EftMath_WrapAngle(float noundef %307) #6, !dbg !1524
    #dbg_value(float %308, !1182, !DIExpression(), !1204)
  call void @Vu0Cur_Push() #6, !dbg !1525
  call void @Vu0Cur_LoadIdentity() #6, !dbg !1526
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !1527
  %310 = load float, ptr addrspace(271) %309, align 16, !dbg !1527
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1204, !dbg !1528
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1528
  %313 = fmul float %310, %312, !dbg !1529
  %314 = load float, ptr addrspace(271) %269, align 4, !dbg !1530
  %315 = fmul float %313, %314, !dbg !1531
  call void @Vu0Cur_ScaleDiagUniform(float noundef %315) #6, !dbg !1532
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1160, !dbg !1533
  %317 = load float, ptr addrspace(271) %316, align 8, !dbg !1533
  call void @Vu0Cur_RotateY(float noundef %317) #6, !dbg !1534
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1156, !dbg !1535
  %319 = load float, ptr addrspace(271) %318, align 4, !dbg !1535
  call void @Vu0Cur_RotateX(float noundef %319) #6, !dbg !1536
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1164, !dbg !1537
  %321 = load float, ptr addrspace(271) %320, align 4, !dbg !1537
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1168, !dbg !1538
  %323 = load float, ptr addrspace(271) %322, align 16, !dbg !1538
  %324 = fadd float %321, %323, !dbg !1539
  %325 = call float @EftMath_WrapAngle(float noundef %324) #6, !dbg !1540
  call void @Vu0Cur_RotateZ(float noundef %325) #6, !dbg !1541
  call void @Vu0Cur_RotateX(float noundef %268) #6, !dbg !1542
  call void @Vu0Cur_RotateY(float noundef %308) #6, !dbg !1543
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1544
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !1545
  call void @Vu0Cur_Translate(ptr noundef %327) #6, !dbg !1546
  call void @Vu0Cur_StoreMtx(ptr noundef nonnull %4) #6, !dbg !1547
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 944, !dbg !1548
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !1549
  call void @EftMesh_SetMtx(ptr noundef %329, ptr noundef nonnull %4) #6, !dbg !1550
  call void @Vu0Cur_Pop() #6, !dbg !1551
  %330 = load i32, ptr addrspace(271) %10, align 4, !dbg !1552
  %331 = and i32 %330, 66, !dbg !1554
  %332 = icmp eq i32 %331, 2, !dbg !1554
  br i1 %332, label %333, label %335, !dbg !1554

333:                                              ; preds = %302
  %334 = or i32 %330, 4, !dbg !1555
  store i32 %334, ptr addrspace(271) %10, align 4, !dbg !1559
  br label %335, !dbg !1560

335:                                              ; preds = %333, %302
  %336 = phi i32 [ %334, %333 ], [ %330, %302 ], !dbg !1561
  %337 = and i32 %336, 128, !dbg !1563
  %338 = icmp eq i32 %337, 0, !dbg !1564
  br i1 %338, label %346, label %339, !dbg !1565

339:                                              ; preds = %335
  call void @EftDisc_SpawnParts(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !1566
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !1568
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !1568
  %342 = addrspacecast ptr addrspace(271) %341 to ptr, !dbg !1569
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 224, !dbg !1570
  %344 = addrspacecast ptr addrspace(271) %343 to ptr, !dbg !1571
  call void @EftEmit_UpdateTrailWidth(ptr noundef %342, ptr noundef %344) #6, !dbg !1572
  %345 = load i32, ptr addrspace(271) %10, align 4, !dbg !1573
  br label %346, !dbg !1575

346:                                              ; preds = %339, %335
  %347 = phi i32 [ %345, %339 ], [ %336, %335 ], !dbg !1573
  %348 = and i32 %347, 38, !dbg !1576
  %349 = icmp eq i32 %348, 32, !dbg !1576
  br i1 %349, label %350, label %352, !dbg !1576

350:                                              ; preds = %346
  call void @EftDisc_AddHit(ptr noundef nonnull %0) #6, !dbg !1577
  %351 = load i32, ptr addrspace(271) %10, align 4, !dbg !1581
  br label %352, !dbg !1583

352:                                              ; preds = %350, %346
  %353 = phi i32 [ %351, %350 ], [ %347, %346 ], !dbg !1581
  %354 = and i32 %353, 4, !dbg !1584
  %355 = icmp eq i32 %354, 0, !dbg !1585
  br i1 %355, label %358, label %356, !dbg !1586

356:                                              ; preds = %352
  %357 = and i32 %353, -2, !dbg !1587
  store i32 %357, ptr addrspace(271) %10, align 4, !dbg !1589
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !1590
  br label %358, !dbg !1591

358:                                              ; preds = %356, %352
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1208, !dbg !1592
  %360 = load float, ptr addrspace(271) %359, align 8, !dbg !1593
  %361 = fadd float %360, 1.000000e+00, !dbg !1594
  store float %361, ptr addrspace(271) %359, align 8, !dbg !1595
  br label %362, !dbg !1596

362:                                              ; preds = %358, %55
  %363 = load i32, ptr addrspace(271) %10, align 4, !dbg !1597
  %364 = and i32 %363, 4, !dbg !1599
  %365 = icmp eq i32 %364, 0, !dbg !1600
  br i1 %365, label %366, label %368, !dbg !1601

366:                                              ; preds = %362
  %367 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1602
  call void @EftDisc_StepTex(ptr noundef %367) #6, !dbg !1604
  br label %368, !dbg !1605

368:                                              ; preds = %366, %362
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1606
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1606
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1606
  br label %369, !dbg !1606

369:                                              ; preds = %1, %368
  ret void, !dbg !1607
}

; Function Attrs: noimplicitfloat
declare !dbg !1608 dso_local i32 @Port_StoryNativeDiscUpdate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1611 dso_local i32 @BtlCharApi_IsChanging(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1612 dso_local i32 @BtlCharApi_IsChargingKiBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1613 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1616 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1617 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1620 dso_local void @EftDisc_Home(ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1623 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1624 dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1625 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1626 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1629 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1632 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local void @Vu0Cur_ScaleDiagUniform(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1637 dso_local void @Vu0Cur_RotateY(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1638 dso_local void @Vu0Cur_RotateX(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1639 dso_local void @Vu0Cur_RotateZ(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1640 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1643 dso_local void @Vu0Cur_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @EftMesh_SetMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1651 dso_local void @EftDisc_SpawnParts(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1652 dso_local void @EftEmit_UpdateTrailWidth(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local void @EftDisc_AddHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1654 dso_local void @EftDisc_StepTex(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!7, !8, !9, !10, !11, !12, !13}
!llvm.ident = !{!14}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_o_c.c", directory: "/src")
!2 = !{!3, !4}
!3 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !5, line: 21, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!7 = !{i32 7, !"Dwarf Version", i32 4}
!8 = !{i32 2, !"Debug Info Version", i32 3}
!9 = !{i32 1, !"wchar_size", i32 2}
!10 = !{i32 8, !"PIC Level", i32 2}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{i32 1, !"MaxTLSAlign", i32 65536}
!13 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!14 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!15 = distinct !DISubprogram(name: "EftBodyFx_UpdateParts", scope: !16, file: !16, line: 127, type: !17, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !108, keyInstructions: true)
!16 = !DIFile(filename: "src/battle/eft_o_c.c", directory: "/src")
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19, !21, !63}
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTask", file: !23, line: 49, baseType: !24)
!23 = !DIFile(filename: "include/battle/eft_o.h", directory: "/src")
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTask", file: !23, line: 36, size: 512, elements: !25)
!25 = !{!26, !29, !33, !34, !37, !41, !50, !54, !57, !61, !62}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !24, file: !23, line: 37, baseType: !27, size: 8)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !28)
!28 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !24, file: !23, line: 38, baseType: !30, size: 24, offset: 8)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 24, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 3)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !24, file: !23, line: 39, baseType: !19, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !24, file: !23, line: 40, baseType: !35, size: 16, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !36)
!36 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !24, file: !23, line: 42, baseType: !38, size: 48, offset: 80)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 48, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 6)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !24, file: !23, line: 43, baseType: !42, size: 128, offset: 128)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !43, line: 13, baseType: !44)
!43 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !43, line: 8, size: 128, elements: !45)
!45 = !{!46, !47, !48, !49}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !44, file: !43, line: 9, baseType: !6, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !44, file: !43, line: 10, baseType: !6, size: 32, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !44, file: !43, line: 11, baseType: !6, size: 32, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !44, file: !43, line: 12, baseType: !6, size: 32, offset: 96)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !24, file: !23, line: 44, baseType: !51, size: 64, offset: 256)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 64, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 8)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !24, file: !23, line: 45, baseType: !55, size: 32, offset: 320)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !24, file: !23, line: 46, baseType: !58, size: 96, offset: 352)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 96, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 12)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !24, file: !23, line: 47, baseType: !56, size: 32, offset: 448)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !24, file: !23, line: 48, baseType: !19, size: 32, offset: 480)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOSet", file: !23, line: 303, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOSet", file: !23, line: 297, size: 6400, elements: !66)
!66 = !{!67, !70, !71, !84, !104}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !65, file: !23, line: 298, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !3)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !65, file: !23, line: 299, baseType: !19, size: 32, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !65, file: !23, line: 300, baseType: !72, size: 32, offset: 64)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOPart", file: !23, line: 282, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOPart", file: !23, line: 276, size: 512, elements: !75)
!75 = !{!76, !77, !78, !79, !80}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !74, file: !23, line: 277, baseType: !51, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !74, file: !23, line: 278, baseType: !27, size: 8, offset: 64)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !74, file: !23, line: 279, baseType: !27, size: 8, offset: 72)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !74, file: !23, line: 280, baseType: !27, size: 8, offset: 80)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !74, file: !23, line: 281, baseType: !81, size: 424, offset: 88)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 424, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 53)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !65, file: !23, line: 301, baseType: !85, size: 2432, offset: 96)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 2432, elements: !102)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOGroup", file: !23, line: 294, baseType: !87)
!87 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOGroup", file: !23, line: 289, size: 128, elements: !88)
!88 = !{!89, !96, !97, !98}
!89 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !87, file: !23, line: 290, baseType: !90, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOGroupDef", file: !23, line: 287, baseType: !92)
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOGroupDef", file: !23, line: 284, size: 16, elements: !93)
!93 = !{!94, !95}
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !92, file: !23, line: 285, baseType: !27, size: 8)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !92, file: !23, line: 286, baseType: !27, size: 8, offset: 8)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !87, file: !23, line: 291, baseType: !19, size: 32, offset: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !87, file: !23, line: 292, baseType: !27, size: 8, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !87, file: !23, line: 293, baseType: !99, size: 56, offset: 72)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 56, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 7)
!102 = !{!103}
!103 = !DISubrange(count: 19)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !65, file: !23, line: 302, baseType: !105, size: 3872, offset: 2528)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 3872, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 484)
!108 = !{!109, !110, !111, !112, !167, !168, !169, !174}
!109 = !DILocalVariable(name: "objId", arg: 1, scope: !15, file: !16, line: 127, type: !19)
!110 = !DILocalVariable(name: "task", arg: 2, scope: !15, file: !16, line: 127, type: !21)
!111 = !DILocalVariable(name: "set", arg: 3, scope: !15, file: !16, line: 127, type: !63)
!112 = !DILocalVariable(name: "w", scope: !15, file: !16, line: 128, type: !113)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBodyFx", file: !23, line: 437, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBodyFx", file: !23, line: 423, size: 11136, elements: !116)
!116 = !{!117, !125, !126, !133, !135, !139, !140, !161, !162, !163, !164, !165, !166}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !115, file: !23, line: 424, baseType: !118, size: 128, align: 128)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOVec", file: !23, line: 33, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOVec", file: !23, line: 28, size: 128, align: 128, elements: !120)
!120 = !{!121, !122, !123, !124}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !119, file: !23, line: 29, baseType: !4, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !119, file: !23, line: 30, baseType: !4, size: 32, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !119, file: !23, line: 31, baseType: !4, size: 32, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !119, file: !23, line: 32, baseType: !4, size: 32, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !115, file: !23, line: 425, baseType: !118, size: 128, align: 128, offset: 128)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !115, file: !23, line: 426, baseType: !127, size: 96, offset: 256)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBodyFxArg", file: !23, line: 408, baseType: !128)
!128 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBodyFxArg", file: !23, line: 404, size: 96, elements: !129)
!129 = !{!130, !131, !132}
!130 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !128, file: !23, line: 405, baseType: !19, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !128, file: !23, line: 406, baseType: !19, size: 32, offset: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !128, file: !23, line: 407, baseType: !4, size: 32, offset: 64)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !115, file: !23, line: 427, baseType: !134, size: 32, offset: 352)
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !115, file: !23, line: 428, baseType: !136, size: 5728, offset: 384)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 5728, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 716)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk2FC", scope: !115, file: !23, line: 429, baseType: !19, size: 32, offset: 6112)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !115, file: !23, line: 430, baseType: !141, size: 4736, align: 64, offset: 6144)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOEmitNodes", file: !23, line: 273, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOEmitNodes", file: !23, line: 266, size: 4736, align: 64, elements: !143)
!143 = !{!144, !145, !146, !147, !148, !159}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !142, file: !23, line: 267, baseType: !69, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "flagsC", scope: !142, file: !23, line: 268, baseType: !69, size: 32, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "fixed", scope: !142, file: !23, line: 269, baseType: !69, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !142, file: !23, line: 270, baseType: !19, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !142, file: !23, line: 271, baseType: !149, size: 3072, offset: 128)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !150, size: 3072, elements: !157)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOEmitNode", file: !23, line: 263, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOEmitNode", file: !23, line: 259, size: 256, elements: !152)
!152 = !{!153, !154, !156}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !151, file: !23, line: 260, baseType: !19, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !151, file: !23, line: 261, baseType: !155, size: 96, offset: 32)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !31)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !151, file: !23, line: 262, baseType: !42, size: 128, offset: 128)
!157 = !{!40, !158}
!158 = !DISubrange(count: 2)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !142, file: !23, line: 272, baseType: !160, size: 1536, offset: 3200)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !150, size: 1536, elements: !39)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !115, file: !23, line: 431, baseType: !19, size: 32, offset: 10880)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !115, file: !23, line: 432, baseType: !4, size: 32, offset: 10912)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !115, file: !23, line: 433, baseType: !19, size: 32, offset: 10944)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "endTime", scope: !115, file: !23, line: 434, baseType: !4, size: 32, offset: 10976)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "endLife", scope: !115, file: !23, line: 435, baseType: !4, size: 32, offset: 11008)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk564", scope: !115, file: !23, line: 436, baseType: !155, size: 96, offset: 11040)
!167 = !DILocalVariable(name: "g", scope: !15, file: !16, line: 129, type: !19)
!168 = !DILocalVariable(name: "p", scope: !15, file: !16, line: 130, type: !19)
!169 = !DILocalVariable(name: "gd", scope: !170, file: !16, line: 134, type: !90)
!170 = distinct !DILexicalBlock(scope: !171, file: !16, line: 133, column: 36)
!171 = distinct !DILexicalBlock(scope: !172, file: !16, line: 133, column: 13)
!172 = distinct !DILexicalBlock(scope: !173, file: !16, line: 132, column: 30)
!173 = distinct !DILexicalBlock(scope: !15, file: !16, line: 132, column: 5)
!174 = !DILocalVariable(name: "f", scope: !175, file: !16, line: 137, type: !19)
!175 = distinct !DILexicalBlock(scope: !176, file: !16, line: 136, column: 45)
!176 = distinct !DILexicalBlock(scope: !170, file: !16, line: 136, column: 13)
!177 = !DILocation(line: 0, scope: !15)
!178 = !DILocation(line: 128, column: 42, scope: !15)
!179 = !DILocation(line: 128, column: 42, scope: !15, atomGroup: 1, atomRank: 2)
!180 = !DILocation(line: 132, column: 5, scope: !15, atomGroup: 105, atomRank: 1)
!181 = !DILocation(line: 133, column: 19, scope: !171)
!182 = !DILocation(line: 133, column: 13, scope: !171)
!183 = !DILocation(line: 133, column: 29, scope: !171)
!184 = !DILocation(line: 133, column: 24, scope: !171)
!185 = !DILocation(line: 133, column: 24, scope: !171, atomGroup: 5, atomRank: 2)
!186 = !DILocation(line: 133, column: 24, scope: !171, atomGroup: 5, atomRank: 1)
!187 = !DILocation(line: 134, column: 48, scope: !170)
!188 = !DILocation(line: 134, column: 60, scope: !170, atomGroup: 6, atomRank: 2)
!189 = !DILocation(line: 0, scope: !170)
!190 = !DILocation(line: 136, column: 33, scope: !176)
!191 = !DILocation(line: 136, column: 27, scope: !176, atomGroup: 102, atomRank: 1)
!192 = !DILocation(line: 136, column: 13, scope: !170, atomGroup: 103, atomRank: 1)
!193 = !DILocation(line: 137, column: 81, scope: !175)
!194 = !DILocation(line: 137, column: 87, scope: !175)
!195 = !DILocation(line: 137, column: 98, scope: !175)
!196 = !DILocation(line: 137, column: 25, scope: !175, atomGroup: 10, atomRank: 2)
!197 = !DILocation(line: 0, scope: !175)
!198 = !DILocation(line: 139, column: 23, scope: !199, atomGroup: 11, atomRank: 2)
!199 = distinct !DILexicalBlock(scope: !175, file: !16, line: 139, column: 21)
!200 = !DILocation(line: 139, column: 23, scope: !199, atomGroup: 11, atomRank: 1)
!201 = !DILocation(line: 140, column: 104, scope: !202)
!202 = distinct !DILexicalBlock(scope: !199, file: !16, line: 139, column: 29)
!203 = !DILocation(line: 140, column: 21, scope: !202)
!204 = !DILocation(line: 141, column: 17, scope: !202)
!205 = !DILocation(line: 136, column: 41, scope: !176, atomGroup: 12, atomRank: 2)
!206 = !DILocation(line: 136, column: 29, scope: !176)
!207 = !DILocation(line: 136, column: 27, scope: !176, atomGroup: 8, atomRank: 1)
!208 = !DILocation(line: 136, column: 13, scope: !170, atomGroup: 9, atomRank: 1)
!209 = distinct !{!209, !210, !211}
!210 = !DILocation(line: 136, column: 13, scope: !170)
!211 = !DILocation(line: 142, column: 13, scope: !170)
!212 = !DILocation(line: 132, column: 26, scope: !173, atomGroup: 14, atomRank: 2)
!213 = !DILocation(line: 132, column: 19, scope: !173, atomGroup: 3, atomRank: 1)
!214 = !DILocation(line: 132, column: 5, scope: !15, atomGroup: 4, atomRank: 1)
!215 = distinct !{!215, !216, !217}
!216 = !DILocation(line: 132, column: 5, scope: !15)
!217 = !DILocation(line: 144, column: 5, scope: !15)
!218 = !DILocation(line: 145, column: 1, scope: !15, atomGroup: 16, atomRank: 1)
!219 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !16, file: !16, line: 93, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DISubroutineType(types: !221)
!221 = !{!19, !63, !222, !19, !19, !19, !19, !19, !19}
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!223 = !DISubprogram(name: "EftEmit_Spawn", scope: !16, file: !16, line: 95, type: !224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!224 = !DISubroutineType(types: !225)
!225 = !{null, !63, !222, !226, !222, !222, !19, !19, !19, !19, !19, !19, !4}
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!227 = distinct !DISubprogram(name: "EftBodyFx_Init", scope: !16, file: !16, line: 148, type: !228, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !231, keyInstructions: true)
!228 = !DISubroutineType(types: !229)
!229 = !{null, !21, !230}
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!231 = !{!232, !233, !234, !235, !236}
!232 = !DILocalVariable(name: "task", arg: 1, scope: !227, file: !16, line: 148, type: !21)
!233 = !DILocalVariable(name: "arg", arg: 2, scope: !227, file: !16, line: 148, type: !230)
!234 = !DILocalVariable(name: "tip", scope: !227, file: !16, line: 149, type: !42)
!235 = !DILocalVariable(name: "w", scope: !227, file: !16, line: 150, type: !113)
!236 = !DILocalVariable(name: "dir", scope: !227, file: !16, line: 151, type: !237)
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!238 = distinct !DIAssignID()
!239 = !DILocation(line: 0, scope: !227)
!240 = !DILocation(line: 149, column: 5, scope: !227)
!241 = !DILocation(line: 150, column: 42, scope: !227)
!242 = !DILocation(line: 150, column: 42, scope: !227, atomGroup: 1, atomRank: 2)
!243 = !DILocation(line: 151, column: 40, scope: !227, atomGroup: 2, atomRank: 2)
!244 = !DILocation(line: 153, column: 12, scope: !227)
!245 = !DILocation(line: 153, column: 5, scope: !227)
!246 = !DILocation(line: 154, column: 8, scope: !227)
!247 = !DILocation(line: 154, column: 14, scope: !227, atomGroup: 3, atomRank: 1)
!248 = !DILocation(line: 155, column: 8, scope: !227)
!249 = !DILocation(line: 155, column: 14, scope: !227)
!250 = !DILocation(line: 155, column: 14, scope: !227, atomGroup: 4, atomRank: 2)
!251 = !DILocation(line: 155, column: 14, scope: !227, atomGroup: 4, atomRank: 1)
!252 = !DILocation(line: 156, column: 43, scope: !227)
!253 = !DILocation(line: 156, column: 16, scope: !227, atomGroup: 5, atomRank: 2)
!254 = !DILocation(line: 156, column: 8, scope: !227)
!255 = !DILocation(line: 157, column: 18, scope: !256, atomGroup: 6, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !227, file: !16, line: 157, column: 9)
!257 = !DILocation(line: 157, column: 18, scope: !256, atomGroup: 6, atomRank: 1)
!258 = !DILocation(line: 160, column: 32, scope: !227)
!259 = !DILocation(line: 160, column: 5, scope: !227)
!260 = !DILocation(line: 161, column: 32, scope: !227)
!261 = !DILocation(line: 161, column: 42, scope: !227)
!262 = !DILocation(line: 161, column: 5, scope: !227)
!263 = !DILocation(line: 162, column: 32, scope: !227)
!264 = !DILocation(line: 162, column: 5, scope: !227)
!265 = !DILocation(line: 163, column: 5, scope: !227)
!266 = !DILocation(line: 164, column: 12, scope: !227)
!267 = !DILocation(line: 164, column: 14, scope: !227, atomGroup: 8, atomRank: 1)
!268 = !DILocation(line: 165, column: 5, scope: !227)
!269 = !DILocation(line: 166, column: 15, scope: !227)
!270 = !DILocation(line: 166, column: 36, scope: !227)
!271 = !DILocation(line: 166, column: 15, scope: !227, atomGroup: 9, atomRank: 2)
!272 = !DILocation(line: 166, column: 8, scope: !227)
!273 = !DILocation(line: 166, column: 12, scope: !227, atomGroup: 9, atomRank: 1)
!274 = !DILocation(line: 167, column: 23, scope: !227)
!275 = !DILocation(line: 167, column: 34, scope: !227)
!276 = !DILocation(line: 167, column: 31, scope: !227)
!277 = !DILocation(line: 167, column: 5, scope: !227)
!278 = !DILocation(line: 168, column: 8, scope: !227)
!279 = !DILocation(line: 168, column: 14, scope: !227)
!280 = !DILocation(line: 168, column: 14, scope: !227, atomGroup: 10, atomRank: 2)
!281 = !DILocation(line: 168, column: 14, scope: !227, atomGroup: 10, atomRank: 1)
!282 = !DILocation(line: 169, column: 25, scope: !227)
!283 = !DILocation(line: 169, column: 21, scope: !227)
!284 = !DILocation(line: 169, column: 5, scope: !227)
!285 = !DILocation(line: 170, column: 14, scope: !227)
!286 = !DILocation(line: 170, column: 14, scope: !227, atomGroup: 11, atomRank: 2)
!287 = !DILocation(line: 170, column: 14, scope: !227, atomGroup: 11, atomRank: 1)
!288 = !DILocation(line: 171, column: 42, scope: !227)
!289 = !DILocation(line: 171, column: 39, scope: !227)
!290 = !DILocation(line: 171, column: 18, scope: !227, atomGroup: 12, atomRank: 3)
!291 = !DILocation(line: 171, column: 18, scope: !227, atomGroup: 12, atomRank: 2)
!292 = !DILocation(line: 171, column: 8, scope: !227)
!293 = !DILocation(line: 171, column: 16, scope: !227, atomGroup: 12, atomRank: 1)
!294 = !DILocation(line: 172, column: 38, scope: !227)
!295 = !DILocation(line: 172, column: 44, scope: !227, atomGroup: 13, atomRank: 2)
!296 = !DILocation(line: 172, column: 32, scope: !227, atomGroup: 13, atomRank: 1)
!297 = !DILocation(line: 172, column: 82, scope: !227)
!298 = !DILocation(line: 172, column: 84, scope: !227, atomGroup: 14, atomRank: 2)
!299 = !DILocation(line: 172, column: 59, scope: !227, atomGroup: 14, atomRank: 1)
!300 = !DILocation(line: 172, column: 118, scope: !227)
!301 = !DILocation(line: 172, column: 59, scope: !227)
!302 = !DILocation(line: 172, column: 32, scope: !227)
!303 = !DILocation(line: 172, column: 5, scope: !227)
!304 = !DILocation(line: 173, column: 1, scope: !227)
!305 = !DILocation(line: 173, column: 1, scope: !227, atomGroup: 15, atomRank: 1)
!306 = !DISubprogram(name: "memset", scope: !16, file: !16, line: 44, type: !307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!307 = !DISubroutineType(types: !308)
!308 = !{!222, !222, !19, !69}
!309 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !16, file: !16, line: 72, type: !310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!310 = !DISubroutineType(types: !311)
!311 = !{!4, !19}
!312 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !16, file: !16, line: 80, type: !313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!313 = !DISubroutineType(types: !314)
!314 = !{null, !19, !19, !222}
!315 = !DISubprogram(name: "Vec3_Sub", scope: !16, file: !16, line: 53, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DISubroutineType(types: !317)
!317 = !{null, !222, !222, !222}
!318 = !DISubprogram(name: "Vec3_Normalize", scope: !16, file: !16, line: 55, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubroutineType(types: !320)
!320 = !{null, !222, !222}
!321 = !DISubprogram(name: "EftEmit_InitState", scope: !16, file: !16, line: 91, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !63, !222}
!324 = !DISubprogram(name: "EftEmit_SetNode", scope: !16, file: !16, line: 99, type: !325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!325 = !DISubroutineType(types: !326)
!326 = !{null, !226, !19, !19, !222}
!327 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !16, file: !16, line: 90, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!328 = !DISubroutineType(types: !329)
!329 = !{!19, !63}
!330 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !16, file: !16, line: 77, type: !331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!331 = !DISubroutineType(types: !332)
!332 = !{null, !21, !19}
!333 = distinct !DISubprogram(name: "EftBodyFx_Term", scope: !16, file: !16, line: 176, type: !334, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !336, keyInstructions: true)
!334 = !DISubroutineType(types: !335)
!335 = !{null, !21}
!336 = !{!337, !338, !339}
!337 = !DILocalVariable(name: "task", arg: 1, scope: !333, file: !16, line: 176, type: !21)
!338 = !DILocalVariable(name: "w", scope: !333, file: !16, line: 177, type: !113)
!339 = !DILocalVariable(name: "arg", scope: !333, file: !16, line: 178, type: !340)
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 32)
!341 = !DILocation(line: 0, scope: !333)
!342 = !DILocation(line: 177, column: 42, scope: !333)
!343 = !DILocation(line: 177, column: 42, scope: !333, atomGroup: 1, atomRank: 2)
!344 = !DILocation(line: 178, column: 45, scope: !333, atomGroup: 2, atomRank: 2)
!345 = !DILocation(line: 180, column: 26, scope: !333)
!346 = !DILocation(line: 180, column: 23, scope: !333)
!347 = !DILocation(line: 180, column: 34, scope: !333)
!348 = !DILocation(line: 180, column: 31, scope: !333)
!349 = !DILocation(line: 180, column: 5, scope: !333)
!350 = !DILocation(line: 181, column: 8, scope: !333)
!351 = !DILocation(line: 181, column: 14, scope: !333, atomGroup: 3, atomRank: 1)
!352 = !DILocation(line: 182, column: 5, scope: !333)
!353 = !DILocation(line: 182, column: 17, scope: !333)
!354 = !DILocation(line: 182, column: 27, scope: !333)
!355 = !DILocation(line: 182, column: 34, scope: !333, atomGroup: 4, atomRank: 1)
!356 = !DILocation(line: 183, column: 1, scope: !333, atomGroup: 5, atomRank: 1)
!357 = !DISubprogram(name: "EftEmit_TermState", scope: !16, file: !16, line: 92, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!358 = distinct !DISubprogram(name: "EftBodyFx_Update", scope: !16, file: !16, line: 186, type: !334, scopeLine: 186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !359, keyInstructions: true)
!359 = !{!360, !361, !362, !363, !364}
!360 = !DILocalVariable(name: "task", arg: 1, scope: !358, file: !16, line: 186, type: !21)
!361 = !DILocalVariable(name: "tip", scope: !358, file: !16, line: 187, type: !42)
!362 = !DILocalVariable(name: "w", scope: !358, file: !16, line: 188, type: !113)
!363 = !DILocalVariable(name: "arg", scope: !358, file: !16, line: 189, type: !340)
!364 = !DILocalVariable(name: "dir", scope: !358, file: !16, line: 190, type: !237)
!365 = distinct !DIAssignID()
!366 = !DILocation(line: 0, scope: !358)
!367 = !DILocation(line: 187, column: 5, scope: !358)
!368 = !DILocation(line: 188, column: 42, scope: !358)
!369 = !DILocation(line: 188, column: 42, scope: !358, atomGroup: 1, atomRank: 2)
!370 = !DILocation(line: 189, column: 45, scope: !358, atomGroup: 2, atomRank: 2)
!371 = !DILocation(line: 192, column: 40, scope: !372)
!372 = distinct !DILexicalBlock(scope: !358, file: !16, line: 192, column: 9)
!373 = !DILocation(line: 192, column: 10, scope: !372)
!374 = !DILocation(line: 192, column: 10, scope: !372, atomGroup: 4, atomRank: 2)
!375 = !DILocation(line: 192, column: 9, scope: !372, atomGroup: 4, atomRank: 1)
!376 = !DILocation(line: 208, column: 12, scope: !377)
!377 = distinct !DILexicalBlock(scope: !358, file: !16, line: 208, column: 9)
!378 = !DILocation(line: 190, column: 40, scope: !358, atomGroup: 3, atomRank: 2)
!379 = !DILocation(line: 193, column: 36, scope: !380)
!380 = distinct !DILexicalBlock(scope: !372, file: !16, line: 192, column: 51)
!381 = !DILocation(line: 193, column: 46, scope: !380)
!382 = !DILocation(line: 193, column: 9, scope: !380)
!383 = !DILocation(line: 194, column: 36, scope: !380)
!384 = !DILocation(line: 194, column: 46, scope: !380)
!385 = !DILocation(line: 194, column: 9, scope: !380)
!386 = !DILocation(line: 195, column: 36, scope: !380)
!387 = !DILocation(line: 195, column: 9, scope: !380)
!388 = !DILocation(line: 196, column: 9, scope: !380)
!389 = !DILocation(line: 197, column: 16, scope: !380)
!390 = !DILocation(line: 197, column: 18, scope: !380, atomGroup: 5, atomRank: 1)
!391 = !DILocation(line: 198, column: 9, scope: !380)
!392 = !DILocation(line: 199, column: 40, scope: !380)
!393 = !DILocation(line: 199, column: 51, scope: !380)
!394 = !DILocation(line: 199, column: 47, scope: !380)
!395 = !DILocation(line: 199, column: 9, scope: !380)
!396 = !DILocation(line: 200, column: 36, scope: !380)
!397 = !DILocation(line: 200, column: 52, scope: !380)
!398 = !DILocation(line: 200, column: 49, scope: !380)
!399 = !DILocation(line: 200, column: 9, scope: !380)
!400 = !DILocation(line: 201, column: 16, scope: !401)
!401 = distinct !DILexicalBlock(scope: !380, file: !16, line: 201, column: 13)
!402 = !DILocation(line: 201, column: 22, scope: !401)
!403 = !DILocation(line: 201, column: 22, scope: !401, atomGroup: 6, atomRank: 2)
!404 = !DILocation(line: 201, column: 22, scope: !401, atomGroup: 6, atomRank: 1)
!405 = !DILocation(line: 202, column: 16, scope: !406)
!406 = distinct !DILexicalBlock(scope: !401, file: !16, line: 201, column: 27)
!407 = !DILocation(line: 202, column: 24, scope: !406)
!408 = !DILocation(line: 202, column: 24, scope: !406, atomGroup: 7, atomRank: 2)
!409 = !DILocation(line: 202, column: 24, scope: !406, atomGroup: 7, atomRank: 1)
!410 = !DILocation(line: 203, column: 20, scope: !411)
!411 = distinct !DILexicalBlock(scope: !406, file: !16, line: 203, column: 17)
!412 = !DILocation(line: 203, column: 28, scope: !411, atomGroup: 8, atomRank: 2)
!413 = !DILocation(line: 203, column: 28, scope: !411, atomGroup: 8, atomRank: 1)
!414 = !DILocation(line: 204, column: 26, scope: !415, atomGroup: 9, atomRank: 2)
!415 = distinct !DILexicalBlock(scope: !411, file: !16, line: 203, column: 43)
!416 = !DILocation(line: 204, column: 26, scope: !415, atomGroup: 9, atomRank: 1)
!417 = !DILocation(line: 205, column: 13, scope: !415)
!418 = !DILocation(line: 208, column: 18, scope: !377)
!419 = !DILocation(line: 208, column: 18, scope: !377, atomGroup: 10, atomRank: 2)
!420 = !DILocation(line: 208, column: 18, scope: !377, atomGroup: 10, atomRank: 1)
!421 = !DILocation(line: 209, column: 9, scope: !422)
!422 = distinct !DILexicalBlock(scope: !377, file: !16, line: 208, column: 23)
!423 = !DILocation(line: 210, column: 5, scope: !422)
!424 = !DILocation(line: 211, column: 1, scope: !358)
!425 = !DILocation(line: 211, column: 1, scope: !358, atomGroup: 11, atomRank: 1)
!426 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !16, file: !16, line: 73, type: !427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubroutineType(types: !428)
!428 = !{!19, !19, !19}
!429 = !DISubprogram(name: "EftEmit_RefreshFixedNodes", scope: !16, file: !16, line: 100, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubroutineType(types: !431)
!431 = !{null, !19, !226}
!432 = !DISubprogram(name: "BtlTask_SetDead", scope: !16, file: !16, line: 76, type: !334, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = distinct !DISubprogram(name: "EftBodyFx_Reset", scope: !16, file: !16, line: 214, type: !334, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !434, keyInstructions: true)
!434 = !{!435, !436}
!435 = !DILocalVariable(name: "task", arg: 1, scope: !433, file: !16, line: 214, type: !21)
!436 = !DILocalVariable(name: "w", scope: !433, file: !16, line: 215, type: !113)
!437 = !DILocation(line: 0, scope: !433)
!438 = !DILocation(line: 215, column: 42, scope: !433)
!439 = !DILocation(line: 215, column: 42, scope: !433, atomGroup: 1, atomRank: 2)
!440 = !DILocation(line: 217, column: 14, scope: !441)
!441 = distinct !DILexicalBlock(scope: !433, file: !16, line: 217, column: 9)
!442 = !DILocation(line: 217, column: 20, scope: !441)
!443 = !DILocation(line: 217, column: 20, scope: !441, atomGroup: 2, atomRank: 2)
!444 = !DILocation(line: 217, column: 9, scope: !441, atomGroup: 2, atomRank: 1)
!445 = !DILocation(line: 218, column: 18, scope: !446, atomGroup: 3, atomRank: 2)
!446 = distinct !DILexicalBlock(scope: !441, file: !16, line: 217, column: 29)
!447 = !DILocation(line: 218, column: 18, scope: !446, atomGroup: 3, atomRank: 1)
!448 = !DILocation(line: 219, column: 28, scope: !446)
!449 = !DILocation(line: 219, column: 25, scope: !446)
!450 = !DILocation(line: 219, column: 36, scope: !446)
!451 = !DILocation(line: 219, column: 33, scope: !446)
!452 = !DILocation(line: 219, column: 9, scope: !446)
!453 = !DILocation(line: 220, column: 5, scope: !446)
!454 = !DILocation(line: 221, column: 5, scope: !433)
!455 = !DILocation(line: 222, column: 1, scope: !433, atomGroup: 4, atomRank: 1)
!456 = !DISubprogram(name: "EftEmit_KillAll", scope: !16, file: !16, line: 97, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!457 = distinct !DISubprogram(name: "EftBodyFx_PostUpdate", scope: !16, file: !16, line: 225, type: !334, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !458, keyInstructions: true)
!458 = !{!459, !460}
!459 = !DILocalVariable(name: "task", arg: 1, scope: !457, file: !16, line: 225, type: !21)
!460 = !DILocalVariable(name: "w", scope: !457, file: !16, line: 226, type: !113)
!461 = !DILocation(line: 0, scope: !457)
!462 = !DILocation(line: 226, column: 42, scope: !457)
!463 = !DILocation(line: 226, column: 42, scope: !457, atomGroup: 1, atomRank: 2)
!464 = !DILocation(line: 228, column: 12, scope: !465)
!465 = distinct !DILexicalBlock(scope: !457, file: !16, line: 228, column: 9)
!466 = !DILocation(line: 228, column: 18, scope: !465)
!467 = !DILocation(line: 228, column: 18, scope: !465, atomGroup: 2, atomRank: 2)
!468 = !DILocation(line: 228, column: 18, scope: !465, atomGroup: 2, atomRank: 1)
!469 = !DILocation(line: 229, column: 37, scope: !470)
!470 = distinct !DILexicalBlock(scope: !471, file: !16, line: 229, column: 13)
!471 = distinct !DILexicalBlock(scope: !465, file: !16, line: 228, column: 26)
!472 = !DILocation(line: 229, column: 34, scope: !470)
!473 = !DILocation(line: 229, column: 45, scope: !470)
!474 = !DILocation(line: 229, column: 42, scope: !470)
!475 = !DILocation(line: 229, column: 14, scope: !470)
!476 = !DILocation(line: 229, column: 14, scope: !470, atomGroup: 3, atomRank: 2)
!477 = !DILocation(line: 0, scope: !470)
!478 = !DILocation(line: 229, column: 13, scope: !470, atomGroup: 3, atomRank: 1)
!479 = !DILocation(line: 234, column: 12, scope: !471)
!480 = !DILocation(line: 234, column: 18, scope: !471, atomGroup: 6, atomRank: 1)
!481 = !DILocation(line: 235, column: 5, scope: !471)
!482 = !DILocation(line: 236, column: 14, scope: !457)
!483 = !DILocation(line: 236, column: 14, scope: !457, atomGroup: 7, atomRank: 2)
!484 = !DILocation(line: 236, column: 14, scope: !457, atomGroup: 7, atomRank: 1)
!485 = !DILocation(line: 237, column: 1, scope: !457, atomGroup: 8, atomRank: 1)
!486 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !16, file: !16, line: 98, type: !487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubroutineType(types: !488)
!488 = !{!19, !63, !222}
!489 = distinct !DISubprogram(name: "EftBodyFx_Draw", scope: !16, file: !16, line: 240, type: !334, scopeLine: 240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !490, keyInstructions: true)
!490 = !{!491}
!491 = !DILocalVariable(name: "task", arg: 1, scope: !489, file: !16, line: 240, type: !21)
!492 = !DILocation(line: 0, scope: !489)
!493 = !DILocation(line: 241, column: 1, scope: !489, atomGroup: 1, atomRank: 1)
!494 = distinct !DISubprogram(name: "EftBodyFxMgr_Init", scope: !16, file: !16, line: 244, type: !334, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !495, keyInstructions: true)
!495 = !{!496, !497, !501, !502, !505}
!496 = !DILocalVariable(name: "task", arg: 1, scope: !494, file: !16, line: 244, type: !21)
!497 = !DILocalVariable(name: "id", scope: !494, file: !16, line: 245, type: !498)
!498 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 32, elements: !499)
!499 = !{!500}
!500 = !DISubrange(count: 1)
!501 = !DILocalVariable(name: "i", scope: !494, file: !16, line: 246, type: !19)
!502 = !DILocalVariable(name: "__r2l1", scope: !503, file: !16, line: 248, type: !504)
!503 = distinct !DILexicalBlock(scope: !494, file: !16, line: 248, column: 19)
!504 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!505 = !DILocalVariable(name: "__r2l2", scope: !503, file: !16, line: 248, type: !222)
!506 = !DILocation(line: 0, scope: !494)
!507 = !DILocation(line: 0, scope: !503)
!508 = !DILocation(line: 248, column: 88, scope: !503, atomGroup: 3, atomRank: 2)
!509 = !DILocation(line: 248, column: 111, scope: !503, atomGroup: 1, atomRank: 2)
!510 = !DILocation(line: 248, column: 18, scope: !494, atomGroup: 1, atomRank: 2)
!511 = !DILocation(line: 248, column: 16, scope: !494, atomGroup: 1, atomRank: 1)
!512 = !DILocation(line: 249, column: 5, scope: !494)
!513 = !DILocation(line: 250, column: 22, scope: !494, atomGroup: 4, atomRank: 3)
!514 = !DILocation(line: 250, column: 22, scope: !494, atomGroup: 4, atomRank: 2)
!515 = !DILocation(line: 250, column: 20, scope: !494, atomGroup: 4, atomRank: 1)
!516 = !DILocation(line: 253, column: 29, scope: !517)
!517 = distinct !DILexicalBlock(scope: !518, file: !16, line: 252, column: 29)
!518 = distinct !DILexicalBlock(scope: !494, file: !16, line: 252, column: 5)
!519 = !DILocation(line: 253, column: 28, scope: !517)
!520 = !DILocation(line: 253, column: 9, scope: !517)
!521 = !DILocation(line: 255, column: 1, scope: !494, atomGroup: 11, atomRank: 1)
!522 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !16, file: !16, line: 68, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!523 = !DISubroutineType(types: !524)
!524 = !{!222}
!525 = !DISubprogram(name: "BtlPool_Alloc", scope: !16, file: !16, line: 69, type: !526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!526 = !DISubroutineType(types: !527)
!527 = !{!222, !222, !19}
!528 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !16, file: !16, line: 74, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{!222, !21, !19, !19}
!531 = !DISubprogram(name: "EftEmit_LoadSet", scope: !16, file: !16, line: 87, type: !532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!532 = !DISubroutineType(types: !533)
!533 = !{null, !222, !63, !222, !534, !19, !19}
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!535 = distinct !DISubprogram(name: "EftBodyFxMgr_Term", scope: !16, file: !16, line: 258, type: !536, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !538, keyInstructions: true)
!536 = !DISubroutineType(types: !537)
!537 = !{null}
!538 = !{!539, !540, !551}
!539 = !DILocalVariable(name: "i", scope: !535, file: !16, line: 259, type: !19)
!540 = !DILocalVariable(name: "__r2l3", scope: !541, file: !16, line: 264, type: !542)
!541 = distinct !DILexicalBlock(scope: !535, file: !16, line: 264, column: 6)
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !543, size: 32)
!543 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBodyFxMgr", file: !23, line: 420, baseType: !544)
!544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBodyFxMgr", file: !23, line: 413, size: 6784, elements: !545)
!545 = !{!546, !548}
!546 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !544, file: !23, line: 414, baseType: !547, size: 6400)
!547 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 6400, elements: !499)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !544, file: !23, line: 416, baseType: !549, size: 384, offset: 6400)
!549 = !DICompositeType(tag: DW_TAG_array_type, baseType: !550, size: 384, elements: !59)
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!551 = !DILocalVariable(name: "__r2l4", scope: !541, file: !16, line: 264, type: !222)
!552 = !DILocation(line: 0, scope: !535)
!553 = !DILocation(line: 262, column: 26, scope: !554)
!554 = distinct !DILexicalBlock(scope: !555, file: !16, line: 261, column: 29)
!555 = distinct !DILexicalBlock(scope: !535, file: !16, line: 261, column: 5)
!556 = !DILocation(line: 262, column: 25, scope: !554)
!557 = !DILocation(line: 262, column: 9, scope: !554)
!558 = !DILocation(line: 264, column: 30, scope: !541, atomGroup: 6, atomRank: 2)
!559 = !DILocation(line: 0, scope: !541)
!560 = !DILocation(line: 264, column: 65, scope: !541, atomGroup: 7, atomRank: 2)
!561 = !DILocation(line: 264, column: 109, scope: !541)
!562 = !DILocation(line: 264, column: 88, scope: !541)
!563 = !DILocation(line: 265, column: 16, scope: !535, atomGroup: 8, atomRank: 1)
!564 = !DILocation(line: 266, column: 1, scope: !535, atomGroup: 9, atomRank: 1)
!565 = !DISubprogram(name: "EftEmit_FreeSet", scope: !16, file: !16, line: 88, type: !566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = !DISubroutineType(types: !567)
!567 = !{null, !63}
!568 = !DISubprogram(name: "BtlPool_Free", scope: !16, file: !16, line: 70, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!569 = distinct !DISubprogram(name: "EftBodyFxMgr_Update", scope: !16, file: !16, line: 269, type: !536, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !570, keyInstructions: true)
!570 = !{!571}
!571 = !DILocalVariable(name: "i", scope: !569, file: !16, line: 270, type: !19)
!572 = !DILocation(line: 0, scope: !569)
!573 = !DILocation(line: 273, column: 29, scope: !574)
!574 = distinct !DILexicalBlock(scope: !575, file: !16, line: 272, column: 29)
!575 = distinct !DILexicalBlock(scope: !569, file: !16, line: 272, column: 5)
!576 = !DILocation(line: 273, column: 28, scope: !574)
!577 = !DILocation(line: 273, column: 9, scope: !574)
!578 = !DILocation(line: 275, column: 1, scope: !569, atomGroup: 6, atomRank: 1)
!579 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !16, file: !16, line: 89, type: !566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!580 = distinct !DISubprogram(name: "EftBodyFx_Start", scope: !16, file: !16, line: 278, type: !581, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !583, keyInstructions: true)
!581 = !DISubroutineType(types: !582)
!582 = !{!19, !127}
!583 = !{!584}
!584 = !DILocalVariable(name: "arg", arg: 1, scope: !580, file: !16, line: 278, type: !127)
!585 = !DILocation(line: 0, scope: !580)
!586 = !DILocation(line: 279, column: 9, scope: !587)
!587 = distinct !DILexicalBlock(scope: !580, file: !16, line: 279, column: 9)
!588 = !DILocation(line: 279, column: 21, scope: !587)
!589 = !DILocation(line: 279, column: 30, scope: !587)
!590 = !DILocation(line: 279, column: 37, scope: !587, atomGroup: 1, atomRank: 2)
!591 = !DILocation(line: 279, column: 37, scope: !587, atomGroup: 1, atomRank: 1)
!592 = !DILocation(line: 282, column: 55, scope: !580)
!593 = !DILocation(line: 282, column: 35, scope: !580, atomGroup: 3, atomRank: 3)
!594 = !DILocation(line: 282, column: 35, scope: !580, atomGroup: 3, atomRank: 2)
!595 = !DILocation(line: 282, column: 5, scope: !580)
!596 = !DILocation(line: 282, column: 17, scope: !580)
!597 = !DILocation(line: 282, column: 26, scope: !580)
!598 = !DILocation(line: 282, column: 33, scope: !580, atomGroup: 3, atomRank: 1)
!599 = !DILocation(line: 283, column: 12, scope: !580)
!600 = !DILocation(line: 283, column: 24, scope: !580)
!601 = !DILocation(line: 283, column: 33, scope: !580)
!602 = !DILocation(line: 283, column: 40, scope: !580, atomGroup: 4, atomRank: 3)
!603 = !DILocation(line: 283, column: 40, scope: !580, atomGroup: 4, atomRank: 2)
!604 = !DILocation(line: 283, column: 5, scope: !580, atomGroup: 4, atomRank: 1)
!605 = !DILocation(line: 284, column: 1, scope: !580, atomGroup: 5, atomRank: 1)
!606 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !16, file: !16, line: 75, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubroutineType(types: !608)
!608 = !{!21, !222, !222, !222}
!609 = distinct !DISubprogram(name: "EftBodyFx_Stop", scope: !16, file: !16, line: 287, type: !610, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !612, keyInstructions: true)
!610 = !DISubroutineType(types: !611)
!611 = !{!19, !19}
!612 = !{!613, !614, !615}
!613 = !DILocalVariable(name: "objId", arg: 1, scope: !609, file: !16, line: 287, type: !19)
!614 = !DILocalVariable(name: "t", scope: !609, file: !16, line: 288, type: !550)
!615 = !DILocalVariable(name: "w", scope: !609, file: !16, line: 289, type: !113)
!616 = !DILocation(line: 0, scope: !609)
!617 = !DILocation(line: 288, column: 35, scope: !609)
!618 = !DILocation(line: 288, column: 47, scope: !609)
!619 = !DILocation(line: 288, column: 35, scope: !609, atomGroup: 1, atomRank: 2)
!620 = !DILocation(line: 291, column: 11, scope: !621, atomGroup: 2, atomRank: 2)
!621 = distinct !DILexicalBlock(scope: !609, file: !16, line: 291, column: 9)
!622 = !DILocation(line: 291, column: 11, scope: !621, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 294, column: 12, scope: !609)
!624 = !DILocation(line: 294, column: 12, scope: !609, atomGroup: 4, atomRank: 2)
!625 = !DILocation(line: 295, column: 14, scope: !626)
!626 = distinct !DILexicalBlock(scope: !609, file: !16, line: 295, column: 9)
!627 = !DILocation(line: 295, column: 20, scope: !626)
!628 = !DILocation(line: 295, column: 20, scope: !626, atomGroup: 5, atomRank: 2)
!629 = !DILocation(line: 295, column: 9, scope: !626, atomGroup: 5, atomRank: 1)
!630 = !DILocation(line: 298, column: 14, scope: !609, atomGroup: 7, atomRank: 2)
!631 = !DILocation(line: 298, column: 14, scope: !609, atomGroup: 7, atomRank: 1)
!632 = !DILocation(line: 299, column: 5, scope: !609, atomGroup: 8, atomRank: 1)
!633 = !DILocation(line: 300, column: 1, scope: !609, atomGroup: 9, atomRank: 1)
!634 = distinct !DISubprogram(name: "EftDiscMgr_Init", scope: !16, file: !16, line: 314, type: !334, scopeLine: 314, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !635, keyInstructions: true)
!635 = !{!636, !637, !639, !640, !642}
!636 = !DILocalVariable(name: "task", arg: 1, scope: !634, file: !16, line: 314, type: !21)
!637 = !DILocalVariable(name: "__r2l5", scope: !638, file: !16, line: 315, type: !504)
!638 = distinct !DILexicalBlock(scope: !634, file: !16, line: 315, column: 17)
!639 = !DILocalVariable(name: "__r2l6", scope: !638, file: !16, line: 315, type: !222)
!640 = !DILocalVariable(name: "__r2l7", scope: !641, file: !16, line: 317, type: !20)
!641 = distinct !DILexicalBlock(scope: !634, file: !16, line: 317, column: 22)
!642 = !DILocalVariable(name: "__r2l8", scope: !641, file: !16, line: 317, type: !222)
!643 = !DILocation(line: 0, scope: !634)
!644 = !DILocation(line: 0, scope: !638)
!645 = !DILocation(line: 315, column: 85, scope: !638, atomGroup: 3, atomRank: 2)
!646 = !DILocation(line: 315, column: 108, scope: !638, atomGroup: 1, atomRank: 2)
!647 = !DILocation(line: 315, column: 16, scope: !634, atomGroup: 1, atomRank: 2)
!648 = !DILocation(line: 315, column: 14, scope: !634, atomGroup: 1, atomRank: 1)
!649 = !DILocation(line: 316, column: 19, scope: !634, atomGroup: 4, atomRank: 1)
!650 = !DILocation(line: 0, scope: !641)
!651 = !DILocation(line: 317, column: 91, scope: !641, atomGroup: 7, atomRank: 2)
!652 = !DILocation(line: 317, column: 114, scope: !641, atomGroup: 5, atomRank: 2)
!653 = !DILocation(line: 317, column: 21, scope: !634, atomGroup: 5, atomRank: 2)
!654 = !DILocation(line: 317, column: 5, scope: !634)
!655 = !DILocation(line: 317, column: 19, scope: !634, atomGroup: 5, atomRank: 1)
!656 = !DILocation(line: 318, column: 31, scope: !634, atomGroup: 8, atomRank: 3)
!657 = !DILocation(line: 318, column: 31, scope: !634, atomGroup: 8, atomRank: 2)
!658 = !DILocation(line: 318, column: 5, scope: !634)
!659 = !DILocation(line: 318, column: 15, scope: !634)
!660 = !DILocation(line: 318, column: 20, scope: !634)
!661 = !DILocation(line: 318, column: 29, scope: !634, atomGroup: 8, atomRank: 1)
!662 = !DILocation(line: 319, column: 31, scope: !634, atomGroup: 9, atomRank: 3)
!663 = !DILocation(line: 319, column: 31, scope: !634, atomGroup: 9, atomRank: 2)
!664 = !DILocation(line: 319, column: 5, scope: !634)
!665 = !DILocation(line: 319, column: 15, scope: !634)
!666 = !DILocation(line: 319, column: 20, scope: !634)
!667 = !DILocation(line: 319, column: 29, scope: !634, atomGroup: 9, atomRank: 1)
!668 = !DILocation(line: 320, column: 33, scope: !634, atomGroup: 10, atomRank: 3)
!669 = !DILocation(line: 320, column: 33, scope: !634, atomGroup: 10, atomRank: 2)
!670 = !DILocation(line: 320, column: 5, scope: !634)
!671 = !DILocation(line: 320, column: 15, scope: !634)
!672 = !DILocation(line: 320, column: 20, scope: !634)
!673 = !DILocation(line: 320, column: 31, scope: !634, atomGroup: 10, atomRank: 1)
!674 = !DILocation(line: 321, column: 33, scope: !634, atomGroup: 11, atomRank: 3)
!675 = !DILocation(line: 321, column: 33, scope: !634, atomGroup: 11, atomRank: 2)
!676 = !DILocation(line: 321, column: 5, scope: !634)
!677 = !DILocation(line: 321, column: 15, scope: !634)
!678 = !DILocation(line: 321, column: 20, scope: !634)
!679 = !DILocation(line: 321, column: 31, scope: !634, atomGroup: 11, atomRank: 1)
!680 = !DILocation(line: 322, column: 23, scope: !634)
!681 = !DILocation(line: 322, column: 33, scope: !634)
!682 = !DILocation(line: 322, column: 22, scope: !634)
!683 = !DILocation(line: 322, column: 59, scope: !634)
!684 = !DILocation(line: 322, column: 44, scope: !634)
!685 = !DILocation(line: 322, column: 5, scope: !634)
!686 = !DILocation(line: 323, column: 23, scope: !634)
!687 = !DILocation(line: 323, column: 33, scope: !634)
!688 = !DILocation(line: 323, column: 38, scope: !634)
!689 = !DILocation(line: 323, column: 22, scope: !634)
!690 = !DILocation(line: 323, column: 59, scope: !634)
!691 = !DILocation(line: 323, column: 44, scope: !634)
!692 = !DILocation(line: 323, column: 5, scope: !634)
!693 = !DILocation(line: 324, column: 18, scope: !634)
!694 = !DILocation(line: 324, column: 28, scope: !634)
!695 = !DILocation(line: 324, column: 33, scope: !634)
!696 = !DILocation(line: 324, column: 56, scope: !634)
!697 = !DILocation(line: 324, column: 41, scope: !634)
!698 = !DILocation(line: 324, column: 5, scope: !634)
!699 = !DILocation(line: 325, column: 18, scope: !634)
!700 = !DILocation(line: 325, column: 28, scope: !634)
!701 = !DILocation(line: 325, column: 33, scope: !634)
!702 = !DILocation(line: 325, column: 56, scope: !634)
!703 = !DILocation(line: 325, column: 41, scope: !634)
!704 = !DILocation(line: 325, column: 5, scope: !634)
!705 = !DILocation(line: 326, column: 20, scope: !634)
!706 = !DILocation(line: 326, column: 30, scope: !634)
!707 = !DILocation(line: 326, column: 35, scope: !634)
!708 = !DILocation(line: 326, column: 43, scope: !634)
!709 = !DILocation(line: 326, column: 5, scope: !634)
!710 = !DILocation(line: 327, column: 20, scope: !634)
!711 = !DILocation(line: 327, column: 30, scope: !634)
!712 = !DILocation(line: 327, column: 35, scope: !634)
!713 = !DILocation(line: 327, column: 59, scope: !634)
!714 = !DILocation(line: 327, column: 43, scope: !634)
!715 = !DILocation(line: 327, column: 5, scope: !634)
!716 = !DILocation(line: 328, column: 24, scope: !634)
!717 = !DILocation(line: 328, column: 34, scope: !634)
!718 = !DILocation(line: 328, column: 39, scope: !634)
!719 = !DILocation(line: 328, column: 5, scope: !634)
!720 = !DILocation(line: 329, column: 24, scope: !634)
!721 = !DILocation(line: 329, column: 34, scope: !634)
!722 = !DILocation(line: 329, column: 39, scope: !634)
!723 = !DILocation(line: 329, column: 5, scope: !634)
!724 = !DILocation(line: 330, column: 5, scope: !634)
!725 = !DILocation(line: 330, column: 15, scope: !634)
!726 = !DILocation(line: 330, column: 20, scope: !634)
!727 = !DILocation(line: 330, column: 27, scope: !634, atomGroup: 12, atomRank: 1)
!728 = !DILocation(line: 331, column: 27, scope: !634, atomGroup: 13, atomRank: 3)
!729 = !DILocation(line: 331, column: 27, scope: !634, atomGroup: 13, atomRank: 2)
!730 = !DILocation(line: 331, column: 5, scope: !634)
!731 = !DILocation(line: 331, column: 15, scope: !634)
!732 = !DILocation(line: 331, column: 20, scope: !634)
!733 = !DILocation(line: 331, column: 25, scope: !634, atomGroup: 13, atomRank: 1)
!734 = !DILocation(line: 332, column: 1, scope: !634, atomGroup: 14, atomRank: 1)
!735 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !16, file: !16, line: 71, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubroutineType(types: !737)
!737 = !{!534, !19}
!738 = !DISubprogram(name: "EftTexSet_Load32", scope: !16, file: !16, line: 78, type: !739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = !DISubroutineType(types: !740)
!740 = !{null, !222, !534}
!741 = !DISubprogram(name: "EftMesh_Init", scope: !16, file: !16, line: 103, type: !739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubprogram(name: "EftMesh_SetTex", scope: !16, file: !16, line: 104, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DISubprogram(name: "EftMesh_SetTexBase", scope: !16, file: !16, line: 107, type: !744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!744 = !DISubroutineType(types: !745)
!745 = !{null, !222, !19}
!746 = distinct !DISubprogram(name: "EftDiscMgr_Update", scope: !16, file: !16, line: 335, type: !536, scopeLine: 335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!747 = !DILocation(line: 336, column: 5, scope: !746)
!748 = !DILocation(line: 336, column: 15, scope: !746)
!749 = !DILocation(line: 336, column: 25, scope: !746)
!750 = !DILocation(line: 336, column: 32, scope: !746, atomGroup: 1, atomRank: 1)
!751 = !DILocation(line: 337, column: 5, scope: !746)
!752 = !DILocation(line: 337, column: 15, scope: !746)
!753 = !DILocation(line: 337, column: 25, scope: !746)
!754 = !DILocation(line: 337, column: 32, scope: !746, atomGroup: 2, atomRank: 1)
!755 = !DILocation(line: 338, column: 1, scope: !746, atomGroup: 3, atomRank: 1)
!756 = distinct !DISubprogram(name: "EftDiscMgr_Reset", scope: !16, file: !16, line: 341, type: !536, scopeLine: 341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!757 = !DILocation(line: 342, column: 1, scope: !756, atomGroup: 1, atomRank: 1)
!758 = distinct !DISubprogram(name: "EftDiscMgr_Term", scope: !16, file: !16, line: 345, type: !536, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !759, keyInstructions: true)
!759 = !{!760, !796, !797, !804}
!760 = !DILocalVariable(name: "__r2l9", scope: !761, file: !16, line: 349, type: !762)
!761 = distinct !DILexicalBlock(scope: !758, file: !16, line: 349, column: 6)
!762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !763, size: 32)
!763 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODiscRes", file: !23, line: 454, baseType: !764)
!764 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODiscRes", file: !23, line: 442, size: 10944, elements: !765)
!765 = !{!766, !782, !783, !784, !785, !789, !790, !792, !793, !794, !795}
!766 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !764, file: !23, line: 443, baseType: !767, size: 4160)
!767 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTexSet", file: !23, line: 61, baseType: !768)
!768 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTexSet", file: !23, line: 57, size: 4160, elements: !769)
!769 = !{!770, !780, !781}
!770 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !768, file: !23, line: 58, baseType: !771, size: 4096)
!771 = !DICompositeType(tag: DW_TAG_array_type, baseType: !772, size: 4096, elements: !778)
!772 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOTexEntry", file: !23, line: 55, baseType: !773)
!773 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOTexEntry", file: !23, line: 52, size: 128, elements: !774)
!774 = !{!775, !777}
!775 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !773, file: !23, line: 53, baseType: !776, size: 64)
!776 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !504)
!777 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !773, file: !23, line: 54, baseType: !776, size: 64, offset: 64)
!778 = !{!779}
!779 = !DISubrange(count: 32)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !768, file: !23, line: 59, baseType: !19, size: 32, offset: 4096)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !768, file: !23, line: 60, baseType: !19, size: 32, offset: 4128)
!782 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !764, file: !23, line: 444, baseType: !767, size: 4160, offset: 4160)
!783 = !DIDerivedType(tag: DW_TAG_member, name: "unk410", scope: !764, file: !23, line: 445, baseType: !19, size: 32, offset: 8320)
!784 = !DIDerivedType(tag: DW_TAG_member, name: "unk414", scope: !764, file: !23, line: 446, baseType: !58, size: 96, offset: 8352)
!785 = !DIDerivedType(tag: DW_TAG_member, name: "modelA", scope: !764, file: !23, line: 447, baseType: !786, size: 1152, offset: 8448)
!786 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 1152, elements: !787)
!787 = !{!788}
!788 = !DISubrange(count: 144)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "modelB", scope: !764, file: !23, line: 448, baseType: !786, size: 1152, offset: 9600)
!790 = !DIDerivedType(tag: DW_TAG_member, name: "packTexA", scope: !764, file: !23, line: 449, baseType: !791, size: 32, offset: 10752)
!791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!792 = !DIDerivedType(tag: DW_TAG_member, name: "packTexB", scope: !764, file: !23, line: 450, baseType: !791, size: 32, offset: 10784)
!793 = !DIDerivedType(tag: DW_TAG_member, name: "packModelA", scope: !764, file: !23, line: 451, baseType: !791, size: 32, offset: 10816)
!794 = !DIDerivedType(tag: DW_TAG_member, name: "packModelB", scope: !764, file: !23, line: 452, baseType: !791, size: 32, offset: 10848)
!795 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !764, file: !23, line: 453, baseType: !56, size: 32, offset: 10880)
!796 = !DILocalVariable(name: "__r2l10", scope: !761, file: !16, line: 349, type: !222)
!797 = !DILocalVariable(name: "__r2l11", scope: !798, file: !16, line: 350, type: !799)
!798 = distinct !DILexicalBlock(scope: !758, file: !16, line: 350, column: 6)
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !800, size: 32)
!800 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODiscMgr", file: !23, line: 458, baseType: !801)
!801 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODiscMgr", file: !23, line: 456, size: 32, elements: !802)
!802 = !{!803}
!803 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !801, file: !23, line: 457, baseType: !762, size: 32)
!804 = !DILocalVariable(name: "__r2l12", scope: !798, file: !16, line: 350, type: !222)
!805 = !DILocation(line: 347, column: 46, scope: !758)
!806 = !DILocation(line: 349, column: 30, scope: !761)
!807 = !DILocation(line: 349, column: 40, scope: !761, atomGroup: 1, atomRank: 2)
!808 = !DILocation(line: 0, scope: !761)
!809 = !DILocation(line: 349, column: 69, scope: !761, atomGroup: 2, atomRank: 2)
!810 = !DILocation(line: 349, column: 114, scope: !761)
!811 = !DILocation(line: 349, column: 92, scope: !761)
!812 = !DILocation(line: 350, column: 31, scope: !798, atomGroup: 3, atomRank: 2)
!813 = !DILocation(line: 0, scope: !798)
!814 = !DILocation(line: 350, column: 65, scope: !798, atomGroup: 4, atomRank: 2)
!815 = !DILocation(line: 350, column: 110, scope: !798)
!816 = !DILocation(line: 350, column: 88, scope: !798)
!817 = !DILocation(line: 351, column: 14, scope: !758, atomGroup: 5, atomRank: 1)
!818 = !DILocation(line: 352, column: 1, scope: !758, atomGroup: 6, atomRank: 1)
!819 = !DISubprogram(name: "Port_StoryNativeDiscReset", scope: !16, file: !16, line: 347, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!820 = distinct !DISubprogram(name: "EftDisc_Init", scope: !16, file: !16, line: 355, type: !821, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !878, keyInstructions: true)
!821 = !DISubroutineType(types: !822)
!822 = !{null, !21, !823}
!823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !824, size: 64)
!824 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODiscArg", file: !23, line: 483, baseType: !825)
!825 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODiscArg", file: !23, line: 461, size: 768, elements: !826)
!826 = !{!827, !857, !858, !861, !862, !863, !864, !865, !866, !867, !868, !869, !870, !871, !872, !873, !874, !875, !876, !877}
!827 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !825, file: !23, line: 462, baseType: !828, size: 32)
!828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !829, size: 32)
!829 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftOSrc", file: !23, line: 257, baseType: !830)
!830 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftOSrc", file: !23, line: 253, size: 320, elements: !831)
!831 = !{!832, !833, !835}
!832 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !830, file: !23, line: 254, baseType: !19, size: 32)
!833 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !830, file: !23, line: 255, baseType: !834, size: 256, offset: 32)
!834 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 256, elements: !778)
!835 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !830, file: !23, line: 256, baseType: !836, size: 32, offset: 288)
!836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !837, size: 32)
!837 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODef", file: !23, line: 250, baseType: !838)
!838 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODef", file: !23, line: 242, size: 512, elements: !839)
!839 = !{!840, !843, !844, !848, !851, !855, !856}
!840 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !838, file: !23, line: 243, baseType: !841, size: 16)
!841 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !5, line: 15, baseType: !842)
!842 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!843 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !838, file: !23, line: 244, baseType: !841, size: 16, offset: 16)
!844 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !838, file: !23, line: 245, baseType: !845, size: 32, offset: 32)
!845 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 32, elements: !846)
!846 = !{!847}
!847 = !DISubrange(count: 4)
!848 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !838, file: !23, line: 246, baseType: !849, size: 8, offset: 64)
!849 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !5, line: 13, baseType: !850)
!850 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !838, file: !23, line: 247, baseType: !852, size: 376, offset: 72)
!852 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 376, elements: !853)
!853 = !{!854}
!854 = !DISubrange(count: 47)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "homing", scope: !838, file: !23, line: 248, baseType: !4, size: 32, offset: 448)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !838, file: !23, line: 249, baseType: !19, size: 32, offset: 480)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !825, file: !23, line: 463, baseType: !134, size: 32, offset: 32)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !825, file: !23, line: 464, baseType: !859, size: 64, offset: 64)
!859 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !860)
!860 = !{!158}
!861 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !825, file: !23, line: 465, baseType: !118, size: 128, align: 128, offset: 128)
!862 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !825, file: !23, line: 466, baseType: !118, size: 128, align: 128, offset: 256)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !825, file: !23, line: 467, baseType: !4, size: 32, offset: 384)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !825, file: !23, line: 468, baseType: !4, size: 32, offset: 416)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !825, file: !23, line: 469, baseType: !4, size: 32, offset: 448)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !825, file: !23, line: 470, baseType: !4, size: 32, offset: 480)
!867 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !825, file: !23, line: 471, baseType: !4, size: 32, offset: 512)
!868 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !825, file: !23, line: 472, baseType: !4, size: 32, offset: 544)
!869 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !825, file: !23, line: 473, baseType: !4, size: 32, offset: 576)
!870 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !825, file: !23, line: 474, baseType: !4, size: 32, offset: 608)
!871 = !DIDerivedType(tag: DW_TAG_member, name: "rollTime", scope: !825, file: !23, line: 475, baseType: !4, size: 32, offset: 640)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !825, file: !23, line: 476, baseType: !27, size: 8, offset: 672)
!873 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !825, file: !23, line: 477, baseType: !27, size: 8, offset: 680)
!874 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !825, file: !23, line: 478, baseType: !27, size: 8, offset: 688)
!875 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !825, file: !23, line: 479, baseType: !27, size: 8, offset: 696)
!876 = !DIDerivedType(tag: DW_TAG_member, name: "lastHit", scope: !825, file: !23, line: 481, baseType: !19, size: 32, offset: 704)
!877 = !DIDerivedType(tag: DW_TAG_member, name: "hand", scope: !825, file: !23, line: 482, baseType: !19, size: 32, offset: 736)
!878 = !{!879, !880, !881, !928, !929, !930}
!879 = !DILocalVariable(name: "task", arg: 1, scope: !820, file: !16, line: 355, type: !21)
!880 = !DILocalVariable(name: "arg", arg: 2, scope: !820, file: !16, line: 355, type: !823)
!881 = !DILocalVariable(name: "w", scope: !820, file: !16, line: 356, type: !882)
!882 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !883, size: 32)
!883 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftODisc", file: !23, line: 529, baseType: !884)
!884 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftODisc", file: !23, line: 499, size: 9728, elements: !885)
!885 = !{!886, !890, !891, !895, !896, !897, !901, !902, !906, !908, !909, !910, !911, !912, !913, !914, !915, !916, !917, !918, !919, !920, !921, !922, !923, !924, !925, !926, !927}
!886 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !884, file: !23, line: 500, baseType: !887, size: 384)
!887 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 384, elements: !888)
!888 = !{!889}
!889 = !DISubrange(count: 48)
!890 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !884, file: !23, line: 501, baseType: !824, size: 768, offset: 384)
!891 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !884, file: !23, line: 502, baseType: !892, size: 640, offset: 1152)
!892 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 640, elements: !893)
!893 = !{!894}
!894 = !DISubrange(count: 80)
!895 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !884, file: !23, line: 503, baseType: !136, size: 5728, offset: 1792)
!896 = !DIDerivedType(tag: DW_TAG_member, name: "unk3AC", scope: !884, file: !23, line: 504, baseType: !19, size: 32, offset: 7520)
!897 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !884, file: !23, line: 505, baseType: !898, size: 576, offset: 7552)
!898 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 576, elements: !899)
!899 = !{!900}
!900 = !DISubrange(count: 72)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !884, file: !23, line: 506, baseType: !56, size: 32, offset: 8128)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "unk3FC", scope: !884, file: !23, line: 507, baseType: !903, size: 544, offset: 8160)
!903 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 544, elements: !904)
!904 = !{!905}
!905 = !DISubrange(count: 68)
!906 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !884, file: !23, line: 508, baseType: !907, size: 96, offset: 8704)
!907 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !31)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !884, file: !23, line: 509, baseType: !4, size: 32, offset: 8800)
!909 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !884, file: !23, line: 510, baseType: !118, size: 128, align: 128, offset: 8832)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !884, file: !23, line: 511, baseType: !118, size: 128, align: 128, offset: 8960)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "prev2", scope: !884, file: !23, line: 512, baseType: !118, size: 128, align: 128, offset: 9088)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !884, file: !23, line: 513, baseType: !4, size: 32, offset: 9216)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !884, file: !23, line: 514, baseType: !4, size: 32, offset: 9248)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "rotY", scope: !884, file: !23, line: 515, baseType: !4, size: 32, offset: 9280)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "bankAngle", scope: !884, file: !23, line: 516, baseType: !4, size: 32, offset: 9312)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "rollAngle", scope: !884, file: !23, line: 517, baseType: !4, size: 32, offset: 9344)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "rollLeft", scope: !884, file: !23, line: 518, baseType: !4, size: 32, offset: 9376)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "rollTime", scope: !884, file: !23, line: 519, baseType: !4, size: 32, offset: 9408)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "grown", scope: !884, file: !23, line: 520, baseType: !4, size: 32, offset: 9440)
!920 = !DIDerivedType(tag: DW_TAG_member, name: "growTime", scope: !884, file: !23, line: 521, baseType: !4, size: 32, offset: 9472)
!921 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !884, file: !23, line: 522, baseType: !4, size: 32, offset: 9504)
!922 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLeft", scope: !884, file: !23, line: 523, baseType: !4, size: 32, offset: 9536)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !884, file: !23, line: 524, baseType: !4, size: 32, offset: 9568)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !884, file: !23, line: 525, baseType: !4, size: 32, offset: 9600)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !884, file: !23, line: 526, baseType: !4, size: 32, offset: 9632)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !884, file: !23, line: 527, baseType: !4, size: 32, offset: 9664)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !884, file: !23, line: 528, baseType: !19, size: 32, offset: 9696)
!928 = !DILocalVariable(name: "model", scope: !820, file: !16, line: 357, type: !56)
!929 = !DILocalVariable(name: "life", scope: !820, file: !16, line: 358, type: !4)
!930 = !DILocalVariable(name: "roll", scope: !820, file: !16, line: 359, type: !4)
!931 = !DILocation(line: 0, scope: !820)
!932 = !DILocation(line: 356, column: 41, scope: !820)
!933 = !DILocation(line: 356, column: 41, scope: !820, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 361, column: 12, scope: !820)
!935 = !DILocation(line: 361, column: 5, scope: !820)
!936 = !DILocation(line: 362, column: 8, scope: !820)
!937 = !DILocation(line: 362, column: 14, scope: !820, atomGroup: 2, atomRank: 1)
!938 = !DILocation(line: 363, column: 32, scope: !820)
!939 = !DILocation(line: 363, column: 27, scope: !820)
!940 = !DILocation(line: 363, column: 44, scope: !820)
!941 = !DILocation(line: 363, column: 39, scope: !820)
!942 = !DILocation(line: 363, column: 70, scope: !820)
!943 = !DILocation(line: 363, column: 5, scope: !820)
!944 = !DILocation(line: 364, column: 32, scope: !820)
!945 = !DILocation(line: 364, column: 27, scope: !820)
!946 = !DILocation(line: 364, column: 49, scope: !820)
!947 = !DILocation(line: 364, column: 45, scope: !820)
!948 = !DILocation(line: 364, column: 5, scope: !820)
!949 = !DILocation(line: 365, column: 19, scope: !820)
!950 = !DILocation(line: 365, column: 15, scope: !820)
!951 = !DILocation(line: 365, column: 5, scope: !820)
!952 = !DILocation(line: 366, column: 19, scope: !820)
!953 = !DILocation(line: 366, column: 15, scope: !820)
!954 = !DILocation(line: 366, column: 30, scope: !820)
!955 = !DILocation(line: 366, column: 5, scope: !820)
!956 = !DILocation(line: 367, column: 17, scope: !820)
!957 = !DILocation(line: 367, column: 14, scope: !820)
!958 = !DILocation(line: 367, column: 5, scope: !820)
!959 = !DILocation(line: 368, column: 43, scope: !820)
!960 = !DILocation(line: 368, column: 48, scope: !820)
!961 = !DILocation(line: 368, column: 20, scope: !820, atomGroup: 3, atomRank: 2)
!962 = !DILocation(line: 368, column: 8, scope: !820)
!963 = !DILocation(line: 368, column: 18, scope: !820, atomGroup: 3, atomRank: 1)
!964 = !DILocation(line: 369, column: 38, scope: !820)
!965 = !DILocation(line: 369, column: 47, scope: !820, atomGroup: 4, atomRank: 2)
!966 = !DILocation(line: 369, column: 22, scope: !820)
!967 = !DILocation(line: 369, column: 31, scope: !820, atomGroup: 5, atomRank: 1)
!968 = !DILocation(line: 369, column: 8, scope: !820)
!969 = !DILocation(line: 369, column: 17, scope: !820, atomGroup: 4, atomRank: 1)
!970 = !DILocation(line: 370, column: 14, scope: !971)
!971 = distinct !DILexicalBlock(scope: !820, file: !16, line: 370, column: 9)
!972 = !DILocation(line: 370, column: 23, scope: !971, atomGroup: 6, atomRank: 2)
!973 = !DILocation(line: 370, column: 23, scope: !971, atomGroup: 6, atomRank: 1)
!974 = !DILocation(line: 371, column: 21, scope: !975, atomGroup: 7, atomRank: 1)
!975 = distinct !DILexicalBlock(scope: !971, file: !16, line: 370, column: 33)
!976 = !DILocation(line: 372, column: 21, scope: !975, atomGroup: 8, atomRank: 1)
!977 = !DILocation(line: 373, column: 5, scope: !975)
!978 = !DILocation(line: 374, column: 41, scope: !820)
!979 = !DILocation(line: 374, column: 36, scope: !820)
!980 = !DILocation(line: 374, column: 15, scope: !820)
!981 = !DILocation(line: 374, column: 48, scope: !820, atomGroup: 9, atomRank: 2)
!982 = !DILocation(line: 374, column: 8, scope: !820)
!983 = !DILocation(line: 374, column: 13, scope: !820, atomGroup: 9, atomRank: 1)
!984 = !DILocation(line: 375, column: 17, scope: !820)
!985 = !DILocation(line: 375, column: 22, scope: !820, atomGroup: 10, atomRank: 2)
!986 = !DILocation(line: 376, column: 8, scope: !820)
!987 = !DILocation(line: 376, column: 12, scope: !820, atomGroup: 11, atomRank: 1)
!988 = !DILocation(line: 377, column: 8, scope: !820)
!989 = !DILocation(line: 377, column: 13, scope: !820, atomGroup: 12, atomRank: 1)
!990 = !DILocation(line: 378, column: 24, scope: !820)
!991 = !DILocation(line: 378, column: 29, scope: !820, atomGroup: 13, atomRank: 2)
!992 = !DILocation(line: 378, column: 8, scope: !820)
!993 = !DILocation(line: 378, column: 17, scope: !820, atomGroup: 13, atomRank: 1)
!994 = !DILocation(line: 379, column: 62, scope: !820)
!995 = !DILocation(line: 379, column: 55, scope: !820)
!996 = !DILocation(line: 379, column: 38, scope: !820, atomGroup: 14, atomRank: 2)
!997 = !DILocation(line: 379, column: 22, scope: !820)
!998 = !DILocation(line: 379, column: 31, scope: !820, atomGroup: 15, atomRank: 1)
!999 = !DILocation(line: 379, column: 8, scope: !820)
!1000 = !DILocation(line: 379, column: 17, scope: !820, atomGroup: 14, atomRank: 1)
!1001 = !DILocation(line: 380, column: 18, scope: !820)
!1002 = !DILocation(line: 380, column: 18, scope: !820, atomGroup: 16, atomRank: 3)
!1003 = !DILocation(line: 380, column: 5, scope: !820, atomGroup: 16, atomRank: 1)
!1004 = !DILocation(line: 383, column: 19, scope: !1005, atomGroup: 17, atomRank: 2)
!1005 = distinct !DILexicalBlock(scope: !820, file: !16, line: 380, column: 24)
!1006 = !DILocation(line: 384, column: 18, scope: !1007)
!1007 = distinct !DILexicalBlock(scope: !1005, file: !16, line: 384, column: 13)
!1008 = !DILocation(line: 384, column: 23, scope: !1007, atomGroup: 18, atomRank: 2)
!1009 = !DILocation(line: 384, column: 23, scope: !1007, atomGroup: 18, atomRank: 1)
!1010 = !DILocation(line: 387, column: 22, scope: !1005, atomGroup: 20, atomRank: 1)
!1011 = !DILocation(line: 388, column: 25, scope: !1005)
!1012 = !DILocation(line: 388, column: 20, scope: !1005)
!1013 = !DILocation(line: 388, column: 37, scope: !1005)
!1014 = !DILocation(line: 388, column: 51, scope: !1005)
!1015 = !DILocation(line: 388, column: 67, scope: !1005)
!1016 = !DILocation(line: 388, column: 84, scope: !1005, atomGroup: 21, atomRank: 2)
!1017 = !DILocation(line: 388, column: 12, scope: !1005)
!1018 = !DILocation(line: 388, column: 17, scope: !1005, atomGroup: 21, atomRank: 1)
!1019 = !DILocation(line: 389, column: 20, scope: !1005)
!1020 = !DILocation(line: 390, column: 22, scope: !1005)
!1021 = !DILocation(line: 390, column: 29, scope: !1005)
!1022 = !DILocation(line: 390, column: 39, scope: !1005)
!1023 = !DILocation(line: 390, column: 44, scope: !1005)
!1024 = !DILocation(line: 390, column: 9, scope: !1005)
!1025 = !DILocation(line: 391, column: 45, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !1005, file: !16, line: 391, column: 13)
!1027 = !DILocation(line: 391, column: 40, scope: !1026)
!1028 = !DILocation(line: 391, column: 57, scope: !1026)
!1029 = !DILocation(line: 391, column: 52, scope: !1026)
!1030 = !DILocation(line: 391, column: 14, scope: !1026)
!1031 = !DILocation(line: 391, column: 14, scope: !1026, atomGroup: 23, atomRank: 2)
!1032 = !DILocation(line: 391, column: 13, scope: !1026, atomGroup: 23, atomRank: 1)
!1033 = !DILocation(line: 392, column: 16, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !1026, file: !16, line: 391, column: 64)
!1035 = !DILocation(line: 392, column: 22, scope: !1034)
!1036 = !DILocation(line: 392, column: 22, scope: !1034, atomGroup: 24, atomRank: 2)
!1037 = !DILocation(line: 392, column: 22, scope: !1034, atomGroup: 24, atomRank: 1)
!1038 = !DILocation(line: 393, column: 9, scope: !1034)
!1039 = !DILocation(line: 394, column: 18, scope: !1040)
!1040 = distinct !DILexicalBlock(scope: !1005, file: !16, line: 394, column: 13)
!1041 = !DILocation(line: 394, column: 23, scope: !1040, atomGroup: 25, atomRank: 2)
!1042 = !DILocation(line: 0, scope: !1005)
!1043 = !DILocation(line: 394, column: 23, scope: !1040, atomGroup: 25, atomRank: 1)
!1044 = !DILocation(line: 397, column: 12, scope: !1005)
!1045 = !DILocation(line: 397, column: 18, scope: !1005, atomGroup: 27, atomRank: 2)
!1046 = !DILocation(line: 397, column: 18, scope: !1005, atomGroup: 27, atomRank: 1)
!1047 = !DILocation(line: 398, column: 17, scope: !1005)
!1048 = !DILocation(line: 398, column: 17, scope: !1005, atomGroup: 28, atomRank: 2)
!1049 = !DILocation(line: 398, column: 17, scope: !1005, atomGroup: 28, atomRank: 1)
!1050 = !DILocation(line: 399, column: 9, scope: !1005, atomGroup: 29, atomRank: 1)
!1051 = !DILocation(line: 401, column: 19, scope: !1005, atomGroup: 30, atomRank: 2)
!1052 = !DILocation(line: 402, column: 18, scope: !1053)
!1053 = distinct !DILexicalBlock(scope: !1005, file: !16, line: 402, column: 13)
!1054 = !DILocation(line: 402, column: 23, scope: !1053, atomGroup: 31, atomRank: 2)
!1055 = !DILocation(line: 402, column: 23, scope: !1053, atomGroup: 31, atomRank: 1)
!1056 = !DILocation(line: 405, column: 22, scope: !1005, atomGroup: 33, atomRank: 1)
!1057 = !DILocation(line: 406, column: 25, scope: !1005)
!1058 = !DILocation(line: 406, column: 20, scope: !1005)
!1059 = !DILocation(line: 406, column: 37, scope: !1005)
!1060 = !DILocation(line: 406, column: 51, scope: !1005)
!1061 = !DILocation(line: 406, column: 67, scope: !1005)
!1062 = !DILocation(line: 406, column: 84, scope: !1005, atomGroup: 34, atomRank: 2)
!1063 = !DILocation(line: 406, column: 12, scope: !1005)
!1064 = !DILocation(line: 406, column: 17, scope: !1005, atomGroup: 34, atomRank: 1)
!1065 = !DILocation(line: 407, column: 20, scope: !1005)
!1066 = !DILocation(line: 408, column: 32, scope: !1005)
!1067 = !DILocation(line: 408, column: 27, scope: !1005)
!1068 = !DILocation(line: 408, column: 40, scope: !1005)
!1069 = !DILocation(line: 408, column: 37, scope: !1005)
!1070 = !DILocation(line: 408, column: 9, scope: !1005)
!1071 = !DILocation(line: 409, column: 22, scope: !1005)
!1072 = !DILocation(line: 409, column: 29, scope: !1005)
!1073 = !DILocation(line: 409, column: 39, scope: !1005)
!1074 = !DILocation(line: 409, column: 44, scope: !1005)
!1075 = !DILocation(line: 409, column: 9, scope: !1005)
!1076 = !DILocation(line: 410, column: 12, scope: !1005)
!1077 = !DILocation(line: 410, column: 18, scope: !1005)
!1078 = !DILocation(line: 410, column: 18, scope: !1005, atomGroup: 36, atomRank: 2)
!1079 = !DILocation(line: 410, column: 18, scope: !1005, atomGroup: 36, atomRank: 1)
!1080 = !DILocation(line: 411, column: 9, scope: !1005, atomGroup: 37, atomRank: 1)
!1081 = !DILocation(line: 413, column: 12, scope: !1005)
!1082 = !DILocation(line: 413, column: 17, scope: !1005, atomGroup: 38, atomRank: 1)
!1083 = !DILocation(line: 414, column: 20, scope: !1005)
!1084 = !DILocation(line: 415, column: 12, scope: !1005)
!1085 = !DILocation(line: 415, column: 18, scope: !1005, atomGroup: 40, atomRank: 1)
!1086 = !DILocation(line: 416, column: 22, scope: !1005)
!1087 = !DILocation(line: 416, column: 29, scope: !1005)
!1088 = !DILocation(line: 416, column: 39, scope: !1005)
!1089 = !DILocation(line: 416, column: 44, scope: !1005)
!1090 = !DILocation(line: 416, column: 9, scope: !1005)
!1091 = !DILocation(line: 417, column: 12, scope: !1005)
!1092 = !DILocation(line: 417, column: 18, scope: !1005)
!1093 = !DILocation(line: 417, column: 18, scope: !1005, atomGroup: 41, atomRank: 2)
!1094 = !DILocation(line: 417, column: 18, scope: !1005, atomGroup: 41, atomRank: 1)
!1095 = !DILocation(line: 418, column: 9, scope: !1005, atomGroup: 42, atomRank: 1)
!1096 = !DILocation(line: 420, column: 12, scope: !1005)
!1097 = !DILocation(line: 420, column: 17, scope: !1005, atomGroup: 43, atomRank: 1)
!1098 = !DILocation(line: 421, column: 12, scope: !1005)
!1099 = !DILocation(line: 421, column: 18, scope: !1005, atomGroup: 44, atomRank: 1)
!1100 = !DILocation(line: 422, column: 20, scope: !1005)
!1101 = !DILocation(line: 423, column: 32, scope: !1005)
!1102 = !DILocation(line: 423, column: 27, scope: !1005)
!1103 = !DILocation(line: 423, column: 40, scope: !1005)
!1104 = !DILocation(line: 423, column: 37, scope: !1005)
!1105 = !DILocation(line: 423, column: 9, scope: !1005)
!1106 = !DILocation(line: 424, column: 22, scope: !1005)
!1107 = !DILocation(line: 424, column: 29, scope: !1005)
!1108 = !DILocation(line: 424, column: 39, scope: !1005)
!1109 = !DILocation(line: 424, column: 44, scope: !1005)
!1110 = !DILocation(line: 424, column: 9, scope: !1005)
!1111 = !DILocation(line: 425, column: 12, scope: !1005)
!1112 = !DILocation(line: 425, column: 18, scope: !1005)
!1113 = !DILocation(line: 425, column: 18, scope: !1005, atomGroup: 46, atomRank: 2)
!1114 = !DILocation(line: 425, column: 18, scope: !1005, atomGroup: 46, atomRank: 1)
!1115 = !DILocation(line: 426, column: 9, scope: !1005, atomGroup: 47, atomRank: 1)
!1116 = !DILocation(line: 428, column: 20, scope: !1005)
!1117 = !DILocation(line: 431, column: 14, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !820, file: !16, line: 431, column: 9)
!1119 = !DILocation(line: 429, column: 9, scope: !1005, atomGroup: 49, atomRank: 1)
!1120 = !DILocation(line: 0, scope: !1118)
!1121 = !DILocation(line: 436, column: 26, scope: !820)
!1122 = !DILocation(line: 436, column: 23, scope: !820)
!1123 = !DILocation(line: 436, column: 36, scope: !820)
!1124 = !DILocation(line: 436, column: 31, scope: !820)
!1125 = !DILocation(line: 436, column: 47, scope: !820)
!1126 = !DILocation(line: 436, column: 42, scope: !820)
!1127 = !DILocation(line: 436, column: 5, scope: !820)
!1128 = !DILocation(line: 437, column: 14, scope: !820)
!1129 = !DILocation(line: 437, column: 14, scope: !820, atomGroup: 51, atomRank: 2)
!1130 = !DILocation(line: 437, column: 14, scope: !820, atomGroup: 51, atomRank: 1)
!1131 = !DILocation(line: 438, column: 38, scope: !820)
!1132 = !DILocation(line: 438, column: 32, scope: !820)
!1133 = !DILocation(line: 438, column: 44, scope: !820, atomGroup: 52, atomRank: 2)
!1134 = !DILocation(line: 438, column: 32, scope: !820, atomGroup: 52, atomRank: 1)
!1135 = !DILocation(line: 438, column: 84, scope: !820, atomGroup: 53, atomRank: 2)
!1136 = !DILocation(line: 438, column: 59, scope: !820, atomGroup: 53, atomRank: 1)
!1137 = !DILocation(line: 438, column: 118, scope: !820)
!1138 = !DILocation(line: 438, column: 59, scope: !820)
!1139 = !DILocation(line: 438, column: 5, scope: !820)
!1140 = !DILocation(line: 439, column: 1, scope: !820, atomGroup: 54, atomRank: 1)
!1141 = !DISubprogram(name: "Vec4_Copy", scope: !16, file: !16, line: 50, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1142 = !DISubprogram(name: "Vec4_Set", scope: !16, file: !16, line: 51, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1143 = !DISubroutineType(types: !1144)
!1144 = !{null, !222, !4, !4, !4, !4}
!1145 = !DISubprogram(name: "EftMath_WrapAngle", scope: !16, file: !16, line: 57, type: !1146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!4, !4}
!1148 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !16, file: !16, line: 81, type: !310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1149 = !DISubprogram(name: "Port_Rand", scope: !16, file: !16, line: 45, type: !1150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!19}
!1152 = !DISubprogram(name: "EftMesh_Copy", scope: !16, file: !16, line: 106, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1153 = !DISubprogram(name: "EftDiscMgr_PushHeld", scope: !16, file: !16, line: 120, type: !1154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1154 = !DISubroutineType(types: !1155)
!1155 = !{!19, !21, !19, !19}
!1156 = !DISubprogram(name: "EftMesh_SetOwner", scope: !16, file: !16, line: 108, type: !1157, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1157 = !DISubroutineType(types: !1158)
!1158 = !{null, !222, !19, !19}
!1159 = !DISubprogram(name: "EftDisc_SetTex", scope: !16, file: !16, line: 112, type: !1160, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{null, !1162, !222, !19, !19}
!1162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !883, size: 64)
!1163 = distinct !DISubprogram(name: "EftDisc_Update", scope: !16, file: !16, line: 446, type: !334, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1164, keyInstructions: true)
!1164 = !{!1165, !1166, !1168, !1169, !1176, !1177, !1178, !1179, !1181, !1182, !1183, !1184, !1185, !1193, !1196, !1199, !1200}
!1165 = !DILocalVariable(name: "task", arg: 1, scope: !1163, file: !16, line: 446, type: !21)
!1166 = !DILocalVariable(name: "v", scope: !1163, file: !16, line: 450, type: !1167)
!1167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 256, elements: !860)
!1168 = !DILocalVariable(name: "c", scope: !1163, file: !16, line: 451, type: !42)
!1169 = !DILocalVariable(name: "mtx", scope: !1163, file: !16, line: 452, type: !1170)
!1170 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !43, line: 27, baseType: !1171)
!1171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !43, line: 25, size: 512, elements: !1172)
!1172 = !{!1173}
!1173 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1171, file: !43, line: 26, baseType: !1174, size: 512)
!1174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 512, elements: !1175)
!1175 = !{!847, !847}
!1176 = !DILocalVariable(name: "hold", scope: !1163, file: !16, line: 453, type: !19)
!1177 = !DILocalVariable(name: "pitch", scope: !1163, file: !16, line: 454, type: !4)
!1178 = !DILocalVariable(name: "w", scope: !1163, file: !16, line: 455, type: !882)
!1179 = !DILocalVariable(name: "arg", scope: !1163, file: !16, line: 456, type: !1180)
!1180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !824, size: 32)
!1181 = !DILocalVariable(name: "stopped", scope: !1163, file: !16, line: 457, type: !19)
!1182 = !DILocalVariable(name: "yaw", scope: !1163, file: !16, line: 458, type: !4)
!1183 = !DILocalVariable(name: "r", scope: !1163, file: !16, line: 459, type: !4)
!1184 = !DILocalVariable(name: "t", scope: !1163, file: !16, line: 460, type: !4)
!1185 = !DILocalVariable(name: "k", scope: !1186, file: !16, line: 542, type: !4)
!1186 = distinct !DILexicalBlock(scope: !1187, file: !16, line: 541, column: 17)
!1187 = distinct !DILexicalBlock(scope: !1188, file: !16, line: 540, column: 32)
!1188 = distinct !DILexicalBlock(scope: !1189, file: !16, line: 540, column: 17)
!1189 = distinct !DILexicalBlock(scope: !1190, file: !16, line: 512, column: 32)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 512, column: 13)
!1191 = distinct !DILexicalBlock(scope: !1192, file: !16, line: 474, column: 28)
!1192 = distinct !DILexicalBlock(scope: !1163, file: !16, line: 474, column: 9)
!1193 = !DILocalVariable(name: "side", scope: !1194, file: !16, line: 554, type: !4)
!1194 = distinct !DILexicalBlock(scope: !1195, file: !16, line: 553, column: 56)
!1195 = distinct !DILexicalBlock(scope: !1187, file: !16, line: 553, column: 21)
!1196 = !DILocalVariable(name: "__r2l13", scope: !1197, file: !16, line: 556, type: !1198)
!1197 = distinct !DILexicalBlock(scope: !1194, file: !16, line: 556, column: 22)
!1198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!1199 = !DILocalVariable(name: "__r2l14", scope: !1197, file: !16, line: 556, type: !19)
!1200 = !DILocalVariable(name: "bank", scope: !1201, file: !16, line: 561, type: !4)
!1201 = distinct !DILexicalBlock(scope: !1202, file: !16, line: 560, column: 61)
!1202 = distinct !DILexicalBlock(scope: !1194, file: !16, line: 560, column: 25)
!1203 = distinct !DIAssignID()
!1204 = !DILocation(line: 0, scope: !1163)
!1205 = distinct !DIAssignID()
!1206 = distinct !DIAssignID()
!1207 = !DILocation(line: 448, column: 53, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1163, file: !16, line: 448, column: 53)
!1209 = !DILocation(line: 448, column: 53, scope: !1208, atomGroup: 1, atomRank: 2)
!1210 = !DILocation(line: 448, column: 53, scope: !1208, atomGroup: 1, atomRank: 1)
!1211 = !DILocation(line: 450, column: 5, scope: !1163)
!1212 = !DILocation(line: 451, column: 5, scope: !1163)
!1213 = !DILocation(line: 452, column: 5, scope: !1163)
!1214 = !DILocation(line: 455, column: 41, scope: !1163)
!1215 = !DILocation(line: 455, column: 41, scope: !1163, atomGroup: 5, atomRank: 2)
!1216 = !DILocation(line: 462, column: 14, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1163, file: !16, line: 462, column: 9)
!1218 = !DILocation(line: 462, column: 20, scope: !1217)
!1219 = !DILocation(line: 462, column: 20, scope: !1217, atomGroup: 7, atomRank: 2)
!1220 = !DILocation(line: 462, column: 9, scope: !1217, atomGroup: 7, atomRank: 1)
!1221 = !DILocation(line: 463, column: 49, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1217, file: !16, line: 462, column: 31)
!1223 = !DILocation(line: 463, column: 44, scope: !1222)
!1224 = !DILocation(line: 463, column: 19, scope: !1222, atomGroup: 8, atomRank: 2)
!1225 = !DILocation(line: 464, column: 40, scope: !1226)
!1226 = distinct !DILexicalBlock(scope: !1222, file: !16, line: 464, column: 13)
!1227 = !DILocation(line: 464, column: 35, scope: !1226)
!1228 = !DILocation(line: 464, column: 13, scope: !1226)
!1229 = !DILocation(line: 464, column: 13, scope: !1226, atomGroup: 9, atomRank: 2)
!1230 = !DILocation(line: 464, column: 13, scope: !1226, atomGroup: 9, atomRank: 1)
!1231 = !DILocation(line: 465, column: 22, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1226, file: !16, line: 464, column: 48)
!1233 = !DILocation(line: 465, column: 22, scope: !1232, atomGroup: 10, atomRank: 2)
!1234 = !DILocation(line: 465, column: 22, scope: !1232, atomGroup: 10, atomRank: 1)
!1235 = !DILocation(line: 466, column: 9, scope: !1232)
!1236 = !DILocation(line: 467, column: 18, scope: !1237)
!1237 = distinct !DILexicalBlock(scope: !1222, file: !16, line: 467, column: 13)
!1238 = !DILocation(line: 467, column: 23, scope: !1237, atomGroup: 11, atomRank: 2)
!1239 = !DILocation(line: 467, column: 28, scope: !1237, atomGroup: 11, atomRank: 1)
!1240 = !DILocation(line: 467, column: 35, scope: !1237)
!1241 = !DILocation(line: 467, column: 41, scope: !1237)
!1242 = !DILocation(line: 467, column: 41, scope: !1237, atomGroup: 12, atomRank: 2)
!1243 = !DILocation(line: 467, column: 51, scope: !1237, atomGroup: 12, atomRank: 1)
!1244 = !DILocation(line: 467, column: 89, scope: !1237)
!1245 = !DILocation(line: 467, column: 84, scope: !1237)
!1246 = !DILocation(line: 467, column: 55, scope: !1237)
!1247 = !DILocation(line: 467, column: 55, scope: !1237, atomGroup: 13, atomRank: 2)
!1248 = !DILocation(line: 467, column: 51, scope: !1237, atomGroup: 13, atomRank: 1)
!1249 = !DILocation(line: 468, column: 22, scope: !1250)
!1250 = distinct !DILexicalBlock(scope: !1237, file: !16, line: 467, column: 97)
!1251 = !DILocation(line: 468, column: 22, scope: !1250, atomGroup: 14, atomRank: 2)
!1252 = !DILocation(line: 468, column: 22, scope: !1250, atomGroup: 14, atomRank: 1)
!1253 = !DILocation(line: 469, column: 9, scope: !1250)
!1254 = !DILocation(line: 456, column: 44, scope: !1163, atomGroup: 6, atomRank: 2)
!1255 = !DILocation(line: 471, column: 49, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1217, file: !16, line: 470, column: 12)
!1257 = !DILocation(line: 471, column: 44, scope: !1256)
!1258 = !DILocation(line: 471, column: 19, scope: !1256, atomGroup: 15, atomRank: 2)
!1259 = !DILocation(line: 472, column: 22, scope: !1256)
!1260 = !DILocation(line: 472, column: 27, scope: !1256)
!1261 = !DILocation(line: 472, column: 32, scope: !1256)
!1262 = !DILocation(line: 0, scope: !1217)
!1263 = !DILocation(line: 474, column: 10, scope: !1192, atomGroup: 17, atomRank: 2)
!1264 = !DILocation(line: 474, column: 18, scope: !1192, atomGroup: 17, atomRank: 1)
!1265 = !DILocation(line: 475, column: 9, scope: !1191)
!1266 = !DILocation(line: 476, column: 9, scope: !1191)
!1267 = !DILocation(line: 477, column: 16, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 477, column: 13)
!1269 = !DILocation(line: 477, column: 22, scope: !1268)
!1270 = !DILocation(line: 477, column: 22, scope: !1268, atomGroup: 19, atomRank: 2)
!1271 = !DILocation(line: 477, column: 22, scope: !1268, atomGroup: 19, atomRank: 1)
!1272 = !DILocation(line: 478, column: 22, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1274, file: !16, line: 478, column: 17)
!1274 = distinct !DILexicalBlock(scope: !1268, file: !16, line: 477, column: 32)
!1275 = !DILocation(line: 478, column: 27, scope: !1273, atomGroup: 20, atomRank: 2)
!1276 = !DILocation(line: 478, column: 27, scope: !1273, atomGroup: 20, atomRank: 1)
!1277 = !DILocation(line: 479, column: 24, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1279, file: !16, line: 479, column: 21)
!1279 = distinct !DILexicalBlock(scope: !1273, file: !16, line: 478, column: 32)
!1280 = !DILocation(line: 479, column: 35, scope: !1278)
!1281 = !DILocation(line: 479, column: 30, scope: !1278, atomGroup: 21, atomRank: 2)
!1282 = !DILocation(line: 479, column: 30, scope: !1278, atomGroup: 21, atomRank: 1)
!1283 = !DILocation(line: 480, column: 34, scope: !1284, atomGroup: 22, atomRank: 2)
!1284 = distinct !DILexicalBlock(scope: !1278, file: !16, line: 479, column: 45)
!1285 = !DILocation(line: 481, column: 30, scope: !1284, atomGroup: 24, atomRank: 2)
!1286 = !DILocation(line: 481, column: 26, scope: !1284, atomGroup: 24, atomRank: 1)
!1287 = !DILocation(line: 483, column: 34, scope: !1284, atomGroup: 27, atomRank: 2)
!1288 = !DILocation(line: 484, column: 17, scope: !1284)
!1289 = !DILocation(line: 487, column: 30, scope: !1290, atomGroup: 30, atomRank: 2)
!1290 = distinct !DILexicalBlock(scope: !1278, file: !16, line: 484, column: 24)
!1291 = !DILocation(line: 487, column: 30, scope: !1290, atomGroup: 30, atomRank: 1)
!1292 = !DILocation(line: 0, scope: !1278)
!1293 = !DILocation(line: 489, column: 26, scope: !1294)
!1294 = distinct !DILexicalBlock(scope: !1279, file: !16, line: 489, column: 21)
!1295 = !DILocation(line: 489, column: 31, scope: !1294, atomGroup: 31, atomRank: 2)
!1296 = !DILocation(line: 0, scope: !1294)
!1297 = !DILocation(line: 496, column: 31, scope: !1279)
!1298 = !DILocation(line: 496, column: 17, scope: !1279)
!1299 = !DILocation(line: 497, column: 17, scope: !1279)
!1300 = !DILocation(line: 498, column: 39, scope: !1279)
!1301 = !DILocation(line: 498, column: 44, scope: !1279)
!1302 = !DILocation(line: 498, column: 17, scope: !1279)
!1303 = !DILocation(line: 499, column: 32, scope: !1279)
!1304 = !DILocation(line: 499, column: 26, scope: !1279)
!1305 = !DILocation(line: 499, column: 17, scope: !1279)
!1306 = !DILocation(line: 500, column: 62, scope: !1279)
!1307 = !DILocation(line: 500, column: 68, scope: !1279)
!1308 = !DILocation(line: 500, column: 84, scope: !1279)
!1309 = !DILocation(line: 500, column: 41, scope: !1279)
!1310 = !DILocation(line: 500, column: 31, scope: !1279)
!1311 = !DILocation(line: 500, column: 26, scope: !1279)
!1312 = !DILocation(line: 500, column: 28, scope: !1279)
!1313 = !DILocation(line: 500, column: 28, scope: !1279, atomGroup: 32, atomRank: 2)
!1314 = !DILocation(line: 500, column: 28, scope: !1279, atomGroup: 32, atomRank: 1)
!1315 = !DILocation(line: 502, column: 20, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1274, file: !16, line: 502, column: 17)
!1317 = !DILocation(line: 501, column: 13, scope: !1279)
!1318 = !DILocation(line: 502, column: 26, scope: !1316, atomGroup: 33, atomRank: 1)
!1319 = !DILocation(line: 504, column: 30, scope: !1320, atomGroup: 35, atomRank: 2)
!1320 = distinct !DILexicalBlock(scope: !1321, file: !16, line: 503, column: 40)
!1321 = distinct !DILexicalBlock(scope: !1322, file: !16, line: 503, column: 21)
!1322 = distinct !DILexicalBlock(scope: !1316, file: !16, line: 502, column: 36)
!1323 = !DILocation(line: 505, column: 30, scope: !1320, atomGroup: 36, atomRank: 2)
!1324 = !DILocation(line: 505, column: 30, scope: !1320, atomGroup: 36, atomRank: 1)
!1325 = !DILocation(line: 506, column: 17, scope: !1320)
!1326 = !DILocation(line: 509, column: 9, scope: !1191)
!1327 = !DILocation(line: 510, column: 17, scope: !1191)
!1328 = !DILocation(line: 510, column: 9, scope: !1191)
!1329 = !DILocation(line: 511, column: 9, scope: !1191)
!1330 = !DILocation(line: 512, column: 16, scope: !1190)
!1331 = !DILocation(line: 512, column: 22, scope: !1190)
!1332 = !DILocation(line: 512, column: 22, scope: !1190, atomGroup: 37, atomRank: 2)
!1333 = !DILocation(line: 512, column: 22, scope: !1190, atomGroup: 37, atomRank: 1)
!1334 = !DILocation(line: 513, column: 32, scope: !1189)
!1335 = !DILocation(line: 513, column: 26, scope: !1189)
!1336 = !DILocation(line: 513, column: 43, scope: !1189)
!1337 = !DILocation(line: 513, column: 37, scope: !1189)
!1338 = !DILocation(line: 513, column: 64, scope: !1189)
!1339 = !DILocation(line: 513, column: 59, scope: !1189)
!1340 = !DILocation(line: 513, column: 76, scope: !1189)
!1341 = !DILocation(line: 513, column: 88, scope: !1189)
!1342 = !DILocation(line: 513, column: 99, scope: !1189)
!1343 = !DILocation(line: 513, column: 13, scope: !1189)
!1344 = !DILocation(line: 514, column: 27, scope: !1189)
!1345 = !DILocation(line: 514, column: 23, scope: !1189)
!1346 = !DILocation(line: 514, column: 13, scope: !1189)
!1347 = !DILocation(line: 515, column: 44, scope: !1189)
!1348 = !DILocation(line: 515, column: 13, scope: !1189)
!1349 = !DILocation(line: 516, column: 20, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1189, file: !16, line: 516, column: 17)
!1351 = !DILocation(line: 516, column: 26, scope: !1350)
!1352 = !DILocation(line: 516, column: 26, scope: !1350, atomGroup: 38, atomRank: 2)
!1353 = !DILocation(line: 0, scope: !1350)
!1354 = !DILocation(line: 516, column: 26, scope: !1350, atomGroup: 38, atomRank: 1)
!1355 = !DILocation(line: 517, column: 31, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1350, file: !16, line: 516, column: 36)
!1357 = !DILocation(line: 517, column: 27, scope: !1356)
!1358 = !DILocation(line: 517, column: 17, scope: !1356)
!1359 = !DILocation(line: 518, column: 17, scope: !1356)
!1360 = !DILocation(line: 519, column: 13, scope: !1356)
!1361 = !DILocation(line: 520, column: 44, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1350, file: !16, line: 519, column: 20)
!1363 = !DILocation(line: 520, column: 39, scope: !1362)
!1364 = !DILocation(line: 520, column: 17, scope: !1362)
!1365 = !DILocation(line: 521, column: 31, scope: !1362)
!1366 = !DILocation(line: 521, column: 27, scope: !1362)
!1367 = !DILocation(line: 521, column: 17, scope: !1362)
!1368 = !DILocation(line: 523, column: 13, scope: !1189)
!1369 = !DILocation(line: 524, column: 60, scope: !1189)
!1370 = !DILocation(line: 524, column: 50, scope: !1189)
!1371 = !DILocation(line: 524, column: 39, scope: !1189)
!1372 = !DILocation(line: 524, column: 21, scope: !1189, atomGroup: 39, atomRank: 2)
!1373 = !DILocation(line: 525, column: 24, scope: !1374)
!1374 = distinct !DILexicalBlock(scope: !1189, file: !16, line: 525, column: 17)
!1375 = !DILocation(line: 525, column: 29, scope: !1374, atomGroup: 40, atomRank: 2)
!1376 = !DILocation(line: 525, column: 17, scope: !1374, atomGroup: 40, atomRank: 1)
!1377 = !DILocation(line: 526, column: 24, scope: !1378)
!1378 = distinct !DILexicalBlock(scope: !1379, file: !16, line: 526, column: 21)
!1379 = distinct !DILexicalBlock(scope: !1374, file: !16, line: 525, column: 35)
!1380 = !DILocation(line: 526, column: 35, scope: !1378)
!1381 = !DILocation(line: 526, column: 30, scope: !1378, atomGroup: 41, atomRank: 2)
!1382 = !DILocation(line: 526, column: 30, scope: !1378, atomGroup: 41, atomRank: 1)
!1383 = !DILocation(line: 527, column: 34, scope: !1384, atomGroup: 42, atomRank: 2)
!1384 = distinct !DILexicalBlock(scope: !1378, file: !16, line: 526, column: 45)
!1385 = !DILocation(line: 528, column: 30, scope: !1384, atomGroup: 44, atomRank: 2)
!1386 = !DILocation(line: 528, column: 26, scope: !1384, atomGroup: 44, atomRank: 1)
!1387 = !DILocation(line: 529, column: 34, scope: !1384, atomGroup: 46, atomRank: 2)
!1388 = !DILocation(line: 530, column: 17, scope: !1384)
!1389 = !DILocation(line: 0, scope: !1378)
!1390 = !DILocation(line: 534, column: 20, scope: !1391)
!1391 = distinct !DILexicalBlock(scope: !1189, file: !16, line: 534, column: 17)
!1392 = !DILocation(line: 534, column: 30, scope: !1391)
!1393 = !DILocation(line: 534, column: 25, scope: !1391)
!1394 = !DILocation(line: 534, column: 45, scope: !1391)
!1395 = !DILocation(line: 534, column: 39, scope: !1391, atomGroup: 48, atomRank: 2)
!1396 = !DILocation(line: 534, column: 49, scope: !1391, atomGroup: 48, atomRank: 1)
!1397 = !DILocation(line: 534, column: 56, scope: !1391)
!1398 = !DILocation(line: 534, column: 62, scope: !1391)
!1399 = !DILocation(line: 534, column: 62, scope: !1391, atomGroup: 49, atomRank: 2)
!1400 = !DILocation(line: 534, column: 49, scope: !1391, atomGroup: 49, atomRank: 1)
!1401 = !DILocation(line: 535, column: 24, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1391, file: !16, line: 534, column: 73)
!1403 = !DILocation(line: 535, column: 33, scope: !1402, atomGroup: 50, atomRank: 2)
!1404 = !DILocation(line: 536, column: 26, scope: !1402, atomGroup: 52, atomRank: 2)
!1405 = !DILocation(line: 536, column: 22, scope: !1402, atomGroup: 52, atomRank: 1)
!1406 = !DILocation(line: 537, column: 30, scope: !1402, atomGroup: 54, atomRank: 2)
!1407 = !DILocation(line: 537, column: 20, scope: !1402)
!1408 = !DILocation(line: 537, column: 26, scope: !1402, atomGroup: 54, atomRank: 1)
!1409 = !DILocation(line: 538, column: 29, scope: !1402, atomGroup: 55, atomRank: 2)
!1410 = !DILocation(line: 538, column: 29, scope: !1402, atomGroup: 55, atomRank: 1)
!1411 = !DILocation(line: 539, column: 13, scope: !1402)
!1412 = !DILocation(line: 540, column: 27, scope: !1188, atomGroup: 56, atomRank: 1)
!1413 = !DILocation(line: 0, scope: !1186)
!1414 = !DILocation(line: 544, column: 32, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1186, file: !16, line: 544, column: 25)
!1416 = !DILocation(line: 544, column: 27, scope: !1415, atomGroup: 58, atomRank: 2)
!1417 = !DILocation(line: 544, column: 27, scope: !1415, atomGroup: 58, atomRank: 1)
!1418 = !DILocation(line: 545, column: 46, scope: !1419)
!1419 = distinct !DILexicalBlock(scope: !1415, file: !16, line: 544, column: 42)
!1420 = !DILocation(line: 545, column: 41, scope: !1419, atomGroup: 59, atomRank: 2)
!1421 = !DILocation(line: 546, column: 33, scope: !1422, atomGroup: 60, atomRank: 2)
!1422 = distinct !DILexicalBlock(scope: !1419, file: !16, line: 546, column: 29)
!1423 = !DILocation(line: 546, column: 29, scope: !1422, atomGroup: 60, atomRank: 1)
!1424 = !DILocation(line: 549, column: 43, scope: !1419)
!1425 = !DILocation(line: 549, column: 53, scope: !1419, atomGroup: 63, atomRank: 2)
!1426 = !DILocation(line: 549, column: 38, scope: !1419, atomGroup: 63, atomRank: 1)
!1427 = !DILocation(line: 550, column: 37, scope: !1419, atomGroup: 64, atomRank: 2)
!1428 = !DILocation(line: 550, column: 37, scope: !1419, atomGroup: 64, atomRank: 1)
!1429 = !DILocation(line: 551, column: 21, scope: !1419)
!1430 = !DILocation(line: 553, column: 48, scope: !1195)
!1431 = !DILocation(line: 553, column: 43, scope: !1195)
!1432 = !DILocation(line: 553, column: 21, scope: !1195)
!1433 = !DILocation(line: 553, column: 21, scope: !1195, atomGroup: 65, atomRank: 2)
!1434 = !DILocation(line: 553, column: 21, scope: !1195, atomGroup: 65, atomRank: 1)
!1435 = !DILocation(line: 0, scope: !1197)
!1436 = !DILocation(line: 556, column: 111, scope: !1197)
!1437 = !DILocation(line: 556, column: 106, scope: !1197)
!1438 = !DILocation(line: 556, column: 78, scope: !1197, atomGroup: 67, atomRank: 2)
!1439 = !DILocation(line: 556, column: 120, scope: !1197)
!1440 = !DILocation(line: 557, column: 21, scope: !1194)
!1441 = !DILocation(line: 558, column: 21, scope: !1194)
!1442 = !DILocation(line: 559, column: 35, scope: !1194)
!1443 = !DILocation(line: 559, column: 44, scope: !1194)
!1444 = !DILocation(line: 559, column: 55, scope: !1194)
!1445 = !DILocation(line: 559, column: 64, scope: !1194)
!1446 = !DILocation(line: 0, scope: !1194)
!1447 = !DILocation(line: 560, column: 35, scope: !1202)
!1448 = !DILocation(line: 560, column: 32, scope: !1202, atomGroup: 69, atomRank: 2)
!1449 = !DILocation(line: 560, column: 32, scope: !1202, atomGroup: 69, atomRank: 1)
!1450 = !DILocation(line: 559, column: 37, scope: !1194)
!1451 = !DILocation(line: 559, column: 57, scope: !1194)
!1452 = !DILocation(line: 559, column: 46, scope: !1194, atomGroup: 68, atomRank: 2)
!1453 = !DILocation(line: 561, column: 41, scope: !1201)
!1454 = !DILocation(line: 561, column: 57, scope: !1201, atomGroup: 70, atomRank: 2)
!1455 = !DILocation(line: 0, scope: !1201)
!1456 = !DILocation(line: 563, column: 34, scope: !1457, atomGroup: 71, atomRank: 2)
!1457 = distinct !DILexicalBlock(scope: !1201, file: !16, line: 563, column: 29)
!1458 = !DILocation(line: 563, column: 34, scope: !1457, atomGroup: 71, atomRank: 1)
!1459 = !DILocation(line: 564, column: 32, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1457, file: !16, line: 563, column: 54)
!1461 = !DILocation(line: 564, column: 42, scope: !1460, atomGroup: 72, atomRank: 1)
!1462 = !DILocation(line: 565, column: 25, scope: !1460)
!1463 = !DILocation(line: 565, column: 50, scope: !1464, atomGroup: 73, atomRank: 2)
!1464 = distinct !DILexicalBlock(scope: !1457, file: !16, line: 565, column: 36)
!1465 = !DILocation(line: 0, scope: !1464)
!1466 = !DILocation(line: 565, column: 50, scope: !1464, atomGroup: 73, atomRank: 1)
!1467 = !DILocation(line: 566, column: 42, scope: !1468, atomGroup: 74, atomRank: 1)
!1468 = distinct !DILexicalBlock(scope: !1464, file: !16, line: 565, column: 58)
!1469 = !DILocation(line: 567, column: 25, scope: !1468)
!1470 = !DILocation(line: 568, column: 42, scope: !1471, atomGroup: 75, atomRank: 1)
!1471 = distinct !DILexicalBlock(scope: !1464, file: !16, line: 567, column: 32)
!1472 = !DILocation(line: 573, column: 20, scope: !1189)
!1473 = !DILocation(line: 573, column: 20, scope: !1189, atomGroup: 76, atomRank: 2)
!1474 = !DILocation(line: 573, column: 20, scope: !1189, atomGroup: 76, atomRank: 1)
!1475 = !DILocation(line: 574, column: 20, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1189, file: !16, line: 574, column: 17)
!1477 = !DILocation(line: 574, column: 25, scope: !1476, atomGroup: 77, atomRank: 2)
!1478 = !DILocation(line: 577, column: 22, scope: !1189)
!1479 = !DILocation(line: 577, column: 22, scope: !1189, atomGroup: 79, atomRank: 2)
!1480 = !DILocation(line: 578, column: 9, scope: !1189)
!1481 = !DILocation(line: 579, column: 16, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 579, column: 13)
!1483 = !DILocation(line: 579, column: 22, scope: !1482, atomGroup: 80, atomRank: 2)
!1484 = !DILocation(line: 579, column: 32, scope: !1482, atomGroup: 80, atomRank: 1)
!1485 = !DILocation(line: 579, column: 38, scope: !1482)
!1486 = !DILocation(line: 579, column: 44, scope: !1482, atomGroup: 81, atomRank: 2)
!1487 = !DILocation(line: 579, column: 32, scope: !1482, atomGroup: 81, atomRank: 1)
!1488 = !DILocation(line: 580, column: 22, scope: !1489, atomGroup: 82, atomRank: 2)
!1489 = distinct !DILexicalBlock(scope: !1482, file: !16, line: 579, column: 55)
!1490 = !DILocation(line: 581, column: 9, scope: !1489)
!1491 = !DILocation(line: 582, column: 22, scope: !1492, atomGroup: 83, atomRank: 2)
!1492 = distinct !DILexicalBlock(scope: !1482, file: !16, line: 581, column: 16)
!1493 = !DILocation(line: 0, scope: !1482)
!1494 = !DILocation(line: 584, column: 18, scope: !1495)
!1495 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 584, column: 13)
!1496 = !DILocation(line: 584, column: 23, scope: !1495, atomGroup: 84, atomRank: 2)
!1497 = !DILocation(line: 584, column: 23, scope: !1495, atomGroup: 84, atomRank: 1)
!1498 = !DILocation(line: 585, column: 27, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1495, file: !16, line: 584, column: 28)
!1500 = !DILocation(line: 585, column: 16, scope: !1499)
!1501 = !DILocation(line: 585, column: 21, scope: !1499)
!1502 = !DILocation(line: 585, column: 21, scope: !1499, atomGroup: 85, atomRank: 2)
!1503 = !DILocation(line: 585, column: 21, scope: !1499, atomGroup: 85, atomRank: 1)
!1504 = !DILocation(line: 586, column: 41, scope: !1499)
!1505 = !DILocation(line: 586, column: 23, scope: !1499, atomGroup: 86, atomRank: 2)
!1506 = !DILocation(line: 586, column: 21, scope: !1499, atomGroup: 86, atomRank: 1)
!1507 = !DILocation(line: 588, column: 20, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 588, column: 13)
!1509 = !DILocation(line: 588, column: 25, scope: !1508, atomGroup: 87, atomRank: 2)
!1510 = !DILocation(line: 588, column: 13, scope: !1508, atomGroup: 87, atomRank: 1)
!1511 = !DILocation(line: 589, column: 27, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1508, file: !16, line: 588, column: 31)
!1513 = !DILocation(line: 589, column: 16, scope: !1512)
!1514 = !DILocation(line: 589, column: 21, scope: !1512)
!1515 = !DILocation(line: 589, column: 21, scope: !1512, atomGroup: 88, atomRank: 2)
!1516 = !DILocation(line: 589, column: 21, scope: !1512, atomGroup: 88, atomRank: 1)
!1517 = !DILocation(line: 590, column: 23, scope: !1512, atomGroup: 89, atomRank: 2)
!1518 = !DILocation(line: 590, column: 21, scope: !1512, atomGroup: 89, atomRank: 1)
!1519 = !DILocation(line: 591, column: 9, scope: !1512)
!1520 = !DILocation(line: 592, column: 50, scope: !1191)
!1521 = !DILocation(line: 592, column: 54, scope: !1191)
!1522 = !DILocation(line: 592, column: 66, scope: !1191)
!1523 = !DILocation(line: 592, column: 33, scope: !1191)
!1524 = !DILocation(line: 592, column: 15, scope: !1191, atomGroup: 90, atomRank: 2)
!1525 = !DILocation(line: 593, column: 9, scope: !1191)
!1526 = !DILocation(line: 594, column: 9, scope: !1191)
!1527 = !DILocation(line: 595, column: 38, scope: !1191)
!1528 = !DILocation(line: 595, column: 49, scope: !1191)
!1529 = !DILocation(line: 595, column: 44, scope: !1191)
!1530 = !DILocation(line: 595, column: 59, scope: !1191)
!1531 = !DILocation(line: 595, column: 54, scope: !1191)
!1532 = !DILocation(line: 595, column: 9, scope: !1191)
!1533 = !DILocation(line: 596, column: 27, scope: !1191)
!1534 = !DILocation(line: 596, column: 9, scope: !1191)
!1535 = !DILocation(line: 597, column: 27, scope: !1191)
!1536 = !DILocation(line: 597, column: 9, scope: !1191)
!1537 = !DILocation(line: 598, column: 45, scope: !1191)
!1538 = !DILocation(line: 598, column: 60, scope: !1191)
!1539 = !DILocation(line: 598, column: 55, scope: !1191)
!1540 = !DILocation(line: 598, column: 24, scope: !1191)
!1541 = !DILocation(line: 598, column: 9, scope: !1191)
!1542 = !DILocation(line: 599, column: 9, scope: !1191)
!1543 = !DILocation(line: 600, column: 9, scope: !1191)
!1544 = !DILocation(line: 601, column: 32, scope: !1191)
!1545 = !DILocation(line: 601, column: 26, scope: !1191)
!1546 = !DILocation(line: 601, column: 9, scope: !1191)
!1547 = !DILocation(line: 602, column: 9, scope: !1191)
!1548 = !DILocation(line: 603, column: 27, scope: !1191)
!1549 = !DILocation(line: 603, column: 24, scope: !1191)
!1550 = !DILocation(line: 603, column: 9, scope: !1191)
!1551 = !DILocation(line: 604, column: 9, scope: !1191)
!1552 = !DILocation(line: 605, column: 16, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 605, column: 13)
!1554 = !DILocation(line: 605, column: 22, scope: !1553, atomGroup: 91, atomRank: 1)
!1555 = !DILocation(line: 607, column: 26, scope: !1556, atomGroup: 93, atomRank: 2)
!1556 = distinct !DILexicalBlock(scope: !1557, file: !16, line: 606, column: 39)
!1557 = distinct !DILexicalBlock(scope: !1558, file: !16, line: 606, column: 17)
!1558 = distinct !DILexicalBlock(scope: !1553, file: !16, line: 605, column: 32)
!1559 = !DILocation(line: 607, column: 26, scope: !1556, atomGroup: 93, atomRank: 1)
!1560 = !DILocation(line: 608, column: 13, scope: !1556)
!1561 = !DILocation(line: 610, column: 16, scope: !1562)
!1562 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 610, column: 13)
!1563 = !DILocation(line: 610, column: 22, scope: !1562)
!1564 = !DILocation(line: 610, column: 22, scope: !1562, atomGroup: 94, atomRank: 2)
!1565 = !DILocation(line: 610, column: 22, scope: !1562, atomGroup: 94, atomRank: 1)
!1566 = !DILocation(line: 611, column: 13, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1562, file: !16, line: 610, column: 32)
!1568 = !DILocation(line: 612, column: 43, scope: !1567)
!1569 = !DILocation(line: 612, column: 38, scope: !1567)
!1570 = !DILocation(line: 612, column: 51, scope: !1567)
!1571 = !DILocation(line: 612, column: 48, scope: !1567)
!1572 = !DILocation(line: 612, column: 13, scope: !1567)
!1573 = !DILocation(line: 614, column: 16, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 614, column: 13)
!1575 = !DILocation(line: 613, column: 9, scope: !1567)
!1576 = !DILocation(line: 614, column: 22, scope: !1574, atomGroup: 95, atomRank: 1)
!1577 = !DILocation(line: 616, column: 17, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1579, file: !16, line: 615, column: 50)
!1579 = distinct !DILexicalBlock(scope: !1580, file: !16, line: 615, column: 17)
!1580 = distinct !DILexicalBlock(scope: !1574, file: !16, line: 614, column: 32)
!1581 = !DILocation(line: 619, column: 16, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1191, file: !16, line: 619, column: 13)
!1583 = !DILocation(line: 617, column: 13, scope: !1578)
!1584 = !DILocation(line: 619, column: 22, scope: !1582)
!1585 = !DILocation(line: 619, column: 22, scope: !1582, atomGroup: 97, atomRank: 2)
!1586 = !DILocation(line: 619, column: 22, scope: !1582, atomGroup: 97, atomRank: 1)
!1587 = !DILocation(line: 620, column: 22, scope: !1588, atomGroup: 98, atomRank: 2)
!1588 = distinct !DILexicalBlock(scope: !1582, file: !16, line: 619, column: 32)
!1589 = !DILocation(line: 620, column: 22, scope: !1588, atomGroup: 98, atomRank: 1)
!1590 = !DILocation(line: 621, column: 13, scope: !1588)
!1591 = !DILocation(line: 622, column: 9, scope: !1588)
!1592 = !DILocation(line: 623, column: 12, scope: !1191)
!1593 = !DILocation(line: 623, column: 18, scope: !1191)
!1594 = !DILocation(line: 623, column: 18, scope: !1191, atomGroup: 99, atomRank: 2)
!1595 = !DILocation(line: 623, column: 18, scope: !1191, atomGroup: 99, atomRank: 1)
!1596 = !DILocation(line: 624, column: 5, scope: !1191)
!1597 = !DILocation(line: 625, column: 14, scope: !1598)
!1598 = distinct !DILexicalBlock(scope: !1163, file: !16, line: 625, column: 9)
!1599 = !DILocation(line: 625, column: 20, scope: !1598)
!1600 = !DILocation(line: 625, column: 20, scope: !1598, atomGroup: 100, atomRank: 2)
!1601 = !DILocation(line: 625, column: 9, scope: !1598, atomGroup: 100, atomRank: 1)
!1602 = !DILocation(line: 626, column: 25, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1598, file: !16, line: 625, column: 31)
!1604 = !DILocation(line: 626, column: 9, scope: !1603)
!1605 = !DILocation(line: 627, column: 5, scope: !1603)
!1606 = !DILocation(line: 628, column: 1, scope: !1163)
!1607 = !DILocation(line: 628, column: 1, scope: !1163, atomGroup: 101, atomRank: 1)
!1608 = !DISubprogram(name: "Port_StoryNativeDiscUpdate", scope: !16, file: !16, line: 448, type: !1609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1609 = !DISubroutineType(types: !1610)
!1610 = !{!20, !222}
!1611 = !DISubprogram(name: "BtlCharApi_IsChanging", scope: !16, file: !16, line: 85, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1612 = !DISubprogram(name: "BtlCharApi_IsChargingKiBlast", scope: !16, file: !16, line: 84, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1613 = !DISubprogram(name: "Vec3_Scale", scope: !16, file: !16, line: 54, type: !1614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1614 = !DISubroutineType(types: !1615)
!1615 = !{null, !222, !222, !4}
!1616 = !DISubprogram(name: "Vec3_Add", scope: !16, file: !16, line: 52, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1617 = !DISubprogram(name: "Port_cosf", scope: !16, file: !16, line: 47, type: !1618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1618 = !DISubroutineType(types: !1619)
!1619 = !{!6, !4}
!1620 = !DISubprogram(name: "EftDisc_Home", scope: !16, file: !16, line: 114, type: !1621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1621 = !DISubroutineType(types: !1622)
!1622 = !{null, !222, !222, !222, !19, !4, !4, !4}
!1623 = !DISubprogram(name: "Mathf_Asin", scope: !16, file: !16, line: 48, type: !1146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1624 = !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !16, file: !16, line: 83, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1625 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !16, file: !16, line: 82, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1626 = !DISubprogram(name: "Vec3_Dot", scope: !16, file: !16, line: 56, type: !1627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1627 = !DISubroutineType(types: !1628)
!1628 = !{!4, !222, !222}
!1629 = !DISubprogram(name: "Port_atan2f", scope: !16, file: !16, line: 46, type: !1630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1630 = !DISubroutineType(types: !1631)
!1631 = !{!6, !4, !4}
!1632 = !DISubprogram(name: "Vu0Cur_Push", scope: !16, file: !16, line: 59, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1633 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !16, file: !16, line: 58, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubprogram(name: "Vu0Cur_ScaleDiagUniform", scope: !16, file: !16, line: 66, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = !DISubroutineType(types: !1636)
!1636 = !{null, !4}
!1637 = !DISubprogram(name: "Vu0Cur_RotateY", scope: !16, file: !16, line: 65, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1638 = !DISubprogram(name: "Vu0Cur_RotateX", scope: !16, file: !16, line: 64, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1639 = !DISubprogram(name: "Vu0Cur_RotateZ", scope: !16, file: !16, line: 63, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1640 = !DISubprogram(name: "Vu0Cur_Translate", scope: !16, file: !16, line: 62, type: !1641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1641 = !DISubroutineType(types: !1642)
!1642 = !{null, !222}
!1643 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !16, file: !16, line: 61, type: !1644, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1644 = !DISubroutineType(types: !1645)
!1645 = !{null, !1646}
!1646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1170, size: 64)
!1647 = !DISubprogram(name: "EftMesh_SetMtx", scope: !16, file: !16, line: 105, type: !1648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubroutineType(types: !1649)
!1649 = !{null, !222, !1646}
!1650 = !DISubprogram(name: "Vu0Cur_Pop", scope: !16, file: !16, line: 60, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubprogram(name: "EftDisc_SpawnParts", scope: !16, file: !16, line: 110, type: !331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1652 = !DISubprogram(name: "EftEmit_UpdateTrailWidth", scope: !16, file: !16, line: 101, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1653 = !DISubprogram(name: "EftDisc_AddHit", scope: !16, file: !16, line: 111, type: !334, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubprogram(name: "EftDisc_StepTex", scope: !16, file: !16, line: 119, type: !1655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1655 = !DISubroutineType(types: !1656)
!1656 = !{null, !1162}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
