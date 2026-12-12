; ModuleID = '/src/src/battle/eft_ad.c'
source_filename = "/src/src/battle/eft_ad.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.EftZapNode = type { %struct.Vec4, [16 x i8], i32, i32, i32, i32 }
%struct.EftAdTex = type { i64, i64 }
%struct.EftAdAnimPartArg = type { i32, i32, float, i32, %struct.EftAdVec, %struct.EftAdVec, float, i32, i32, i32 }
%struct.EftAdVec = type { float, float, float, float }

@gEftZapMgr = external local_unnamed_addr global i32, align 4
@gEftZapClass = external global [6 x i32], align 16
@gEftShockClass = external global [6 x i32], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_LoadKey(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !58 {
    #dbg_value(ptr %0, !174, !DIExpression(), !177)
    #dbg_value(i32 %1, !175, !DIExpression(), !177)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !178
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !179
    #dbg_value(ptr addrspace(271) %4, !176, !DIExpression(), !177)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !180
  %6 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %4, i32 %1, !dbg !181
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !182
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %7) #8, !dbg !183
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !184
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !185
  %10 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %9, i32 %1, !dbg !186
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !187
  tail call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %11) #8, !dbg !188
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !189
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !190
  %14 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %13, i32 %1, !dbg !191
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !192
  tail call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef %15) #8, !dbg !193
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !194
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !195
  %18 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %17, i32 %1, !dbg !196
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !197
  tail call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef %19) #8, !dbg !198
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !199
  %21 = getelementptr inbounds [2 x float], ptr addrspace(271) %20, i32 %1, !dbg !200
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !201
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !202
  store float %22, ptr %23, align 8, !dbg !203
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !204
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !205
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !206
  store float %25, ptr %26, align 4, !dbg !207
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !208
  %28 = getelementptr inbounds [2 x float], ptr addrspace(271) %27, i32 %1, !dbg !209
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !210
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !211
  store float %29, ptr %30, align 8, !dbg !212
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !213
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !214
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !215
  store float %32, ptr %33, align 4, !dbg !216
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !217
  %35 = getelementptr inbounds [2 x float], ptr addrspace(271) %34, i32 %1, !dbg !218
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !219
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !220
  store float %36, ptr %37, align 8, !dbg !221
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !222
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !223
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !224
  store float %39, ptr %40, align 4, !dbg !225
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !226
  %42 = getelementptr inbounds float, ptr addrspace(271) %41, i32 %1, !dbg !227
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !228
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !229
  store float %43, ptr %44, align 8, !dbg !230
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !231
  %46 = getelementptr inbounds float, ptr addrspace(271) %45, i32 %1, !dbg !232
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !233
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !234
  store float %47, ptr %48, align 8, !dbg !235
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !236
  %50 = getelementptr inbounds float, ptr addrspace(271) %49, i32 %1, !dbg !237
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !238
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !239
  store float %51, ptr %52, align 8, !dbg !240
  ret void, !dbg !241
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftZap_AddNode(ptr noundef %0) local_unnamed_addr #0 !dbg !246 {
    #dbg_value(ptr %0, !276, !DIExpression(), !279)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !280
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 7841, !dbg !282
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !282
  %5 = icmp ugt i8 %4, 34, !dbg !283
  br i1 %5, label %6, label %10, !dbg !284

6:                                                ; preds = %1
  store i8 0, ptr addrspace(271) %3, align 1, !dbg !285
  %7 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !287
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7841
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !288
  br label %10, !dbg !289

10:                                               ; preds = %6, %1
  %11 = phi i8 [ %9, %6 ], [ %4, %1 ], !dbg !288
  %12 = phi ptr addrspace(271) [ %7, %6 ], [ %2, %1 ], !dbg !287
    #dbg_value(i8 %11, !277, !DIExpression(), !279)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 6096
  br label %14, !dbg !290

14:                                               ; preds = %44, %10
  %15 = phi i8 [ %11, %10 ], [ %20, %44 ], !dbg !279
    #dbg_value(i8 %15, !277, !DIExpression(), !279)
  %16 = zext i8 %15 to i32, !dbg !291
  %17 = getelementptr inbounds nuw %struct.EftZapNode, ptr addrspace(271) %13, i32 %16, !dbg !291
    #dbg_value(ptr addrspace(271) %17, !278, !DIExpression(), !279)
  %18 = add i8 %15, 1, !dbg !293
    #dbg_value(i8 %18, !277, !DIExpression(), !279)
  %19 = icmp ugt i8 %18, 34, !dbg !294
  %20 = select i1 %19, i8 0, i8 %18, !dbg !296
    #dbg_value(i8 %20, !277, !DIExpression(), !279)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !297
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !297
  %23 = icmp eq i32 %22, 0, !dbg !299
  br i1 %23, label %24, label %44, !dbg !300

24:                                               ; preds = %14
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32
  %26 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !301
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !303
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef nonnull %27) #8, !dbg !304
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !305
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !306
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !307
  store ptr addrspace(271) null, ptr addrspace(271) %29, align 4, !dbg !308
  %30 = load i32, ptr addrspace(271) %25, align 4, !dbg !309
  %31 = or i32 %30, 1, !dbg !310
  store i32 %31, ptr addrspace(271) %25, align 4, !dbg !311
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !312
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !312
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !314
  br i1 %34, label %35, label %37, !dbg !315

35:                                               ; preds = %24
  store ptr addrspace(271) %17, ptr %32, align 4, !dbg !316
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !318
  store ptr addrspace(271) %17, ptr %36, align 4, !dbg !319
  br label %41, !dbg !320

37:                                               ; preds = %24
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !321
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !323
  store ptr addrspace(271) %39, ptr addrspace(271) %29, align 4, !dbg !324
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 36, !dbg !325
  store ptr addrspace(271) %17, ptr addrspace(271) %40, align 4, !dbg !326
  store ptr addrspace(271) %17, ptr %38, align 4, !dbg !327
  br label %41

41:                                               ; preds = %37, %35
  %42 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !328
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 7841, !dbg !329
  store i8 %20, ptr addrspace(271) %43, align 1, !dbg !330
  br label %46, !dbg !331

44:                                               ; preds = %14
  %45 = icmp eq i8 %20, %11, !dbg !332
  br i1 %45, label %46, label %14, !dbg !333, !llvm.loop !334

46:                                               ; preds = %44, %41
  %47 = phi i32 [ 1, %41 ], [ 0, %44 ], !dbg !279
  ret i32 %47, !dbg !336
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftZap_SetTexPair(ptr noundef writeonly captures(none) initializes((8, 40), (376, 377)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 !dbg !337 {
    #dbg_value(ptr %0, !342, !DIExpression(), !346)
    #dbg_value(ptr %1, !343, !DIExpression(), !346)
    #dbg_value(i32 %2, !344, !DIExpression(), !346)
    #dbg_value(i32 %3, !345, !DIExpression(), !346)
  %5 = icmp eq i32 %2, %3, !dbg !347
  %6 = select i1 %5, i32 0, i32 %3, !dbg !349
  %7 = add nsw i32 %2, %6, !dbg !349
  %8 = trunc i32 %7 to i8, !dbg !350
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !350
  store i8 %8, ptr %9, align 8, !dbg !350
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !351
  %11 = sext i32 %2 to i64, !dbg !352
  %12 = getelementptr inbounds %struct.EftAdTex, ptr %1, i64 %11, !dbg !352
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, ptr noundef nonnull align 8 dereferenceable(16) %12, i64 16, i1 false), !dbg !353
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !354
  %14 = sext i32 %3 to i64, !dbg !355
  %15 = getelementptr inbounds %struct.EftAdTex, ptr %1, i64 %14, !dbg !355
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %13, ptr noundef nonnull align 8 dereferenceable(16) %15, i64 16, i1 false), !dbg !356
  ret void, !dbg !357
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_LoadTex(ptr noundef %0) local_unnamed_addr #0 !dbg !358 {
    #dbg_value(ptr %0, !362, !DIExpression(), !369)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !370
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !371
    #dbg_value(ptr addrspace(271) %3, !363, !DIExpression(), !369)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !372
  br i1 %4, label %29, label %5, !dbg !373

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 260, !dbg !374
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !374
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !375
  %9 = load i8, ptr %8, align 8, !dbg !375
  %10 = zext nneg i8 %9 to i32, !dbg !376
  %11 = shl nuw i32 1, %10, !dbg !377
  %12 = and i32 %11, %7, !dbg !378
  %13 = icmp eq i32 %12, 0, !dbg !379
  br i1 %13, label %14, label %29, !dbg !380

14:                                               ; preds = %5
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !381
  %16 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %15, i32 noundef 1, i32 noundef 0) #8, !dbg !382
    #dbg_value(i64 %16, !364, !DIExpression(), !383)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !384
  %18 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %17) #8, !dbg !385
  %19 = shl i64 %18, 37, !dbg !386
  %20 = or i64 %19, %16, !dbg !387
    #dbg_value(i64 %20, !364, !DIExpression(), !383)
  %21 = load i8, ptr %8, align 8, !dbg !388
  %22 = zext i8 %21 to i32, !dbg !389
  %23 = getelementptr inbounds nuw %struct.EftAdTex, ptr addrspace(271) %3, i32 %22, !dbg !389
  store i64 %20, ptr addrspace(271) %23, align 8, !dbg !390
  %24 = load i8, ptr %8, align 8, !dbg !391
  %25 = zext nneg i8 %24 to i32, !dbg !392
  %26 = shl nuw i32 1, %25, !dbg !393
  %27 = load i32, ptr addrspace(271) %6, align 4, !dbg !394
  %28 = or i32 %26, %27, !dbg !395
  store i32 %28, ptr addrspace(271) %6, align 4, !dbg !396
  br label %29, !dbg !397

29:                                               ; preds = %5, %14, %1
  ret void, !dbg !398
}

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !402 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftZap_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !405 {
    #dbg_value(ptr %0, !411, !DIExpression(), !412)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !413
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !415
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !416
  br i1 %5, label %12, label %6, !dbg !416

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !417
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !418
  br i1 %8, label %12, label %9, !dbg !419

9:                                                ; preds = %6
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !420
  %11 = tail call ptr @BtlTaskList_AddTail(ptr noundef %10, ptr noundef nonnull @gEftZapClass, ptr noundef nonnull %0) #8, !dbg !421
  br label %12, !dbg !422

12:                                               ; preds = %1, %6, %9
  %13 = phi ptr [ %11, %9 ], [ null, %6 ], [ null, %1 ], !dbg !412
  ret ptr %13, !dbg !423
}

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !428 {
    #dbg_value(ptr %0, !444, !DIExpression(), !447)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !448
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !450
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !451
  br i1 %5, label %6, label %22, !dbg !451

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !452
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !452
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !453
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !454
  br i1 %10, label %11, label %22, !dbg !455

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !456
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !458
    #dbg_value(ptr addrspace(271) %13, !445, !DIExpression(), !447)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !459
  br i1 %14, label %22, label %15, !dbg !461

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 380, !dbg !462
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !462
  %18 = and i32 %17, 1, !dbg !465
  %19 = icmp eq i32 %18, 0, !dbg !466
  br i1 %19, label %22, label %20, !dbg !467

20:                                               ; preds = %15
  %21 = or i32 %17, 64, !dbg !468
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !470
  br label %22, !dbg !471

22:                                               ; preds = %11, %20, %15, %6, %1
  ret void, !dbg !472
}

; Function Attrs: noimplicitfloat
declare dso_local void @EftZap_Update(ptr noundef) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !473 {
    #dbg_value(ptr %0, !475, !DIExpression(), !478)
    #dbg_value(i32 1, !477, !DIExpression(), !478)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !479
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !481
  %4 = icmp ne ptr %0, null
  %5 = and i1 %4, %3, !dbg !482
  br i1 %5, label %6, label %40, !dbg !482

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !483
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !483
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !486
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !487
  br i1 %10, label %11, label %40, !dbg !488

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !489
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !491
    #dbg_value(ptr addrspace(271) %13, !476, !DIExpression(), !478)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !492
  br i1 %14, label %40, label %15, !dbg !494

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 380, !dbg !495
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !495
  %18 = and i32 %17, 1, !dbg !498
  %19 = icmp eq i32 %18, 0, !dbg !499
  br i1 %19, label %40, label %20, !dbg !500

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 364, !dbg !501
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !501
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !504
  br i1 %23, label %24, label %29, !dbg !505

24:                                               ; preds = %20
  %25 = or i32 %17, 16, !dbg !506
  store i32 %25, ptr addrspace(271) %16, align 4, !dbg !508
    #dbg_value(i32 poison, !477, !DIExpression(), !478)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 356, !dbg !509
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !509
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !511
  br i1 %28, label %33, label %40, !dbg !512

29:                                               ; preds = %20
    #dbg_value(i32 poison, !477, !DIExpression(), !478)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 356, !dbg !509
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !509
  %32 = fcmp ogt float %31, 0.000000e+00, !dbg !513
  br i1 %32, label %33, label %36, !dbg !514

33:                                               ; preds = %29, %24
  %34 = phi i32 [ %17, %29 ], [ %25, %24 ]
  %35 = or i32 %34, 4, !dbg !515
    #dbg_value(i32 0, !477, !DIExpression(), !478)
  br label %38, !dbg !517

36:                                               ; preds = %29
  %37 = or i32 %17, 40, !dbg !519
  br label %38, !dbg !521

38:                                               ; preds = %36, %33
  %39 = phi i32 [ %35, %33 ], [ %37, %36 ]
  store i32 %39, ptr addrspace(271) %16, align 4, !dbg !522
  br label %40, !dbg !523

40:                                               ; preds = %38, %24, %6, %15, %11, %1
  ret void, !dbg !523
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !524 {
    #dbg_value(ptr %0, !535, !DIExpression(), !538)
    #dbg_value(ptr %1, !536, !DIExpression(DW_OP_deref), !538)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !539
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !541
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !542
  br i1 %6, label %7, label %24, !dbg !542

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !543
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !543
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !544
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !545
  br i1 %11, label %12, label %24, !dbg !546

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !547
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !549
    #dbg_value(ptr addrspace(271) %14, !537, !DIExpression(), !538)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !550
  br i1 %15, label %24, label %16, !dbg !552

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !553
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !553
  %19 = and i32 %18, 1, !dbg !556
  %20 = icmp eq i32 %19, 0, !dbg !557
  br i1 %20, label %24, label %21, !dbg !558

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !559
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !561
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #8, !dbg !562
  br label %24, !dbg !563

24:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !564
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_WarpPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !565 {
    #dbg_value(ptr %0, !567, !DIExpression(), !570)
    #dbg_value(ptr %1, !568, !DIExpression(DW_OP_deref), !570)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !571
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !573
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !574
  br i1 %6, label %7, label %24, !dbg !574

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !575
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !575
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !576
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !577
  br i1 %11, label %12, label %24, !dbg !578

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !579
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !581
    #dbg_value(ptr addrspace(271) %14, !569, !DIExpression(), !570)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !582
  br i1 %15, label %24, label %16, !dbg !584

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !585
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !585
  %19 = and i32 %18, 1, !dbg !588
  %20 = icmp eq i32 %19, 0, !dbg !589
  br i1 %20, label %24, label %21, !dbg !590

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !591
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !593
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #8, !dbg !594
  br label %24, !dbg !595

24:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !596
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !597 {
    #dbg_value(ptr %0, !599, !DIExpression(), !602)
    #dbg_value(ptr %1, !600, !DIExpression(DW_OP_deref), !602)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !603
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !605
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !606
  br i1 %6, label %7, label %24, !dbg !606

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !607
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !607
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !608
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !609
  br i1 %11, label %12, label %24, !dbg !610

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !611
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !613
    #dbg_value(ptr addrspace(271) %14, !601, !DIExpression(), !602)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !614
  br i1 %15, label %24, label %16, !dbg !616

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !617
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !617
  %19 = and i32 %18, 1, !dbg !620
  %20 = icmp eq i32 %19, 0, !dbg !621
  br i1 %20, label %24, label %21, !dbg !622

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !623
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !625
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #8, !dbg !626
  br label %24, !dbg !627

24:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !628
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !629 {
    #dbg_value(ptr %0, !633, !DIExpression(), !636)
    #dbg_value(float %1, !634, !DIExpression(), !636)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !637
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !639
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !640
  br i1 %6, label %7, label %23, !dbg !640

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !641
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !641
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !642
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !643
  br i1 %11, label %12, label %23, !dbg !644

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !645
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !647
    #dbg_value(ptr addrspace(271) %14, !635, !DIExpression(), !636)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !648
  br i1 %15, label %23, label %16, !dbg !650

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !651
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !651
  %19 = and i32 %18, 1, !dbg !654
  %20 = icmp eq i32 %19, 0, !dbg !655
  br i1 %20, label %23, label %21, !dbg !656

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !657
  store float %1, ptr addrspace(271) %22, align 8, !dbg !659
  br label %23, !dbg !660

23:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !661
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_SetRate(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #5 !dbg !662 {
    #dbg_value(ptr %0, !664, !DIExpression(), !667)
    #dbg_value(float %1, !665, !DIExpression(), !667)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !668
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !670
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !671
  br i1 %6, label %7, label %25, !dbg !671

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !672
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !672
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !673
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !674
  br i1 %11, label %12, label %25, !dbg !675

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !676
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !678
    #dbg_value(ptr addrspace(271) %14, !666, !DIExpression(), !667)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !679
  br i1 %15, label %25, label %16, !dbg !681

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !682
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !682
  %19 = and i32 %18, 1, !dbg !685
  %20 = icmp eq i32 %19, 0, !dbg !686
  br i1 %20, label %25, label %21, !dbg !687

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 100, !dbg !688
  store float %1, ptr addrspace(271) %22, align 4, !dbg !690
  %23 = fmul float %1, 3.000000e+01, !dbg !691
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 372, !dbg !692
  store float %23, ptr addrspace(271) %24, align 4, !dbg !693
  br label %25, !dbg !694

25:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !695
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftZap_SetTex(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !696 {
    #dbg_value(ptr %0, !701, !DIExpression(), !706)
    #dbg_value(ptr %1, !702, !DIExpression(), !706)
    #dbg_value(i32 %2, !703, !DIExpression(), !706)
    #dbg_value(i32 %3, !704, !DIExpression(), !706)
  %5 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !707
  %6 = icmp ne ptr addrspace(271) %5, null, !dbg !709
  %7 = icmp ne ptr %0, null
  %8 = and i1 %7, %6, !dbg !710
  br i1 %8, label %9, label %38, !dbg !710

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !711
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !711
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !712
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !713
  br i1 %13, label %14, label %38, !dbg !714

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !715
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !717
    #dbg_value(ptr addrspace(271) %16, !705, !DIExpression(), !706)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !718
  br i1 %17, label %38, label %18, !dbg !720

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 380, !dbg !721
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !721
  %21 = and i32 %20, 1, !dbg !724
  %22 = icmp eq i32 %21, 0, !dbg !725
  br i1 %22, label %38, label %23, !dbg !726

23:                                               ; preds = %18
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !727
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !729
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 8, !dbg !730
  %26 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !731
    #dbg_value(ptr %26, !342, !DIExpression(), !732)
    #dbg_value(ptr %1, !343, !DIExpression(), !732)
    #dbg_value(i32 %2, !344, !DIExpression(), !732)
    #dbg_value(i32 %3, !345, !DIExpression(), !732)
  %27 = icmp eq i32 %2, %3, !dbg !734
  %28 = select i1 %27, i32 0, i32 %3, !dbg !735
  %29 = add nsw i32 %28, %2, !dbg !735
  %30 = trunc i32 %29 to i8, !dbg !736
  %31 = getelementptr inbounds nuw i8, ptr %26, i64 376, !dbg !736
  store i8 %30, ptr %31, align 8, !dbg !736
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !737
  %33 = sext i32 %2 to i64, !dbg !738
  %34 = getelementptr inbounds %struct.EftAdTex, ptr %1, i64 %33, !dbg !738
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %32, ptr noundef nonnull readonly align 8 dereferenceable(16) %34, i64 16, i1 false), !dbg !739
  %35 = getelementptr inbounds nuw i8, ptr %26, i64 24, !dbg !740
  %36 = sext i32 %3 to i64, !dbg !741
  %37 = getelementptr inbounds %struct.EftAdTex, ptr %1, i64 %36, !dbg !741
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, ptr noundef nonnull readonly align 8 dereferenceable(16) %37, i64 16, i1 false), !dbg !742
  br label %38, !dbg !743

38:                                               ; preds = %14, %23, %18, %9, %4
  ret i32 undef, !dbg !744
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_SetDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !745 {
    #dbg_value(ptr %0, !749, !DIExpression(), !752)
    #dbg_value(i32 %1, !750, !DIExpression(), !752)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !753
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !755
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !756
  br i1 %6, label %7, label %24, !dbg !756

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !757
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !757
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !758
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !759
  br i1 %11, label %12, label %24, !dbg !760

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !761
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !763
    #dbg_value(ptr addrspace(271) %14, !751, !DIExpression(), !752)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !764
  br i1 %15, label %24, label %16, !dbg !766

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !767
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !767
  %19 = and i32 %18, 1, !dbg !770
  %20 = icmp eq i32 %19, 0, !dbg !771
  br i1 %20, label %24, label %21, !dbg !772

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !773
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 352, !dbg !775
  store float %22, ptr addrspace(271) %23, align 8, !dbg !776
  br label %24, !dbg !777

24:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !778
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_SetFadeDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !779 {
    #dbg_value(ptr %0, !781, !DIExpression(), !784)
    #dbg_value(i32 %1, !782, !DIExpression(), !784)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !785
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !787
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !788
  br i1 %6, label %7, label %24, !dbg !788

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !789
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !789
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !790
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !791
  br i1 %11, label %12, label %24, !dbg !792

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !793
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !795
    #dbg_value(ptr addrspace(271) %14, !783, !DIExpression(), !784)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !796
  br i1 %15, label %24, label %16, !dbg !798

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !799
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !799
  %19 = and i32 %18, 1, !dbg !802
  %20 = icmp eq i32 %19, 0, !dbg !803
  br i1 %20, label %24, label %21, !dbg !804

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !805
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 356, !dbg !807
  store float %22, ptr addrspace(271) %23, align 4, !dbg !808
  br label %24, !dbg !809

24:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !810
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_SetFadeTime(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !811 {
    #dbg_value(ptr %0, !813, !DIExpression(), !816)
    #dbg_value(i32 %1, !814, !DIExpression(), !816)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !817
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !819
  %5 = icmp ne ptr %0, null
  %6 = and i1 %5, %4, !dbg !820
  br i1 %6, label %7, label %25, !dbg !820

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !821
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !821
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !822
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !823
  br i1 %11, label %12, label %25, !dbg !824

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !825
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !827
    #dbg_value(ptr addrspace(271) %14, !815, !DIExpression(), !816)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !828
  br i1 %15, label %25, label %16, !dbg !830

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !831
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !831
  %19 = and i32 %18, 1, !dbg !834
  %20 = icmp eq i32 %19, 0, !dbg !835
  br i1 %20, label %25, label %21, !dbg !836

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !837
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 364, !dbg !839
  store float %22, ptr addrspace(271) %23, align 4, !dbg !840
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 360, !dbg !841
  store float %22, ptr addrspace(271) %24, align 8, !dbg !842
  br label %25, !dbg !843

25:                                               ; preds = %12, %21, %16, %7, %2
  ret void, !dbg !844
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftZap_SetFlag20000(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #5 !dbg !845 {
    #dbg_value(ptr %0, !849, !DIExpression(), !851)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !852
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !854
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !855
  br i1 %5, label %22, label %6, !dbg !855

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !856
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !856
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !858
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !859
  br i1 %10, label %11, label %22, !dbg !860

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !861
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !862
    #dbg_value(ptr addrspace(271) %13, !850, !DIExpression(), !851)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !863
  br i1 %14, label %22, label %15, !dbg !865

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 380, !dbg !866
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !866
  %18 = and i32 %17, 1, !dbg !868
  %19 = icmp eq i32 %18, 0, !dbg !869
  br i1 %19, label %22, label %20, !dbg !870

20:                                               ; preds = %15
  %21 = or i32 %17, 131072, !dbg !871
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !873
  br label %22, !dbg !874

22:                                               ; preds = %15, %11, %6, %1, %20
  %23 = phi i32 [ 0, %15 ], [ 0, %1 ], [ 0, %6 ], [ 1, %20 ], [ 0, %11 ], !dbg !851
  ret i32 %23, !dbg !875
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftZap_SetUnk40(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !876 {
    #dbg_value(ptr %0, !880, !DIExpression(), !883)
    #dbg_value(i32 %1, !881, !DIExpression(), !883)
  %3 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !884
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !886
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !887
  br i1 %6, label %24, label %7, !dbg !887

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !888
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !888
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !890
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !891
  br i1 %11, label %12, label %24, !dbg !892

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !893
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !894
    #dbg_value(ptr addrspace(271) %14, !882, !DIExpression(), !883)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !895
  br i1 %15, label %24, label %16, !dbg !897

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 380, !dbg !898
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !898
  %19 = and i32 %18, 1, !dbg !900
  %20 = icmp eq i32 %19, 0, !dbg !901
  br i1 %20, label %24, label %21, !dbg !902

21:                                               ; preds = %16
  %22 = trunc i32 %1 to i8, !dbg !903
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 112, !dbg !905
  store i8 %22, ptr addrspace(271) %23, align 8, !dbg !906
  br label %24, !dbg !907

24:                                               ; preds = %16, %12, %7, %2, %21
  %25 = phi i32 [ 0, %16 ], [ 0, %2 ], [ 0, %7 ], [ 1, %21 ], [ 0, %12 ], !dbg !883
  ret i32 %25, !dbg !908
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftZap_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #6 !dbg !909 {
    #dbg_value(ptr %0, !911, !DIExpression(), !913)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !914
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !916
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !917
  br i1 %5, label %19, label %6, !dbg !917

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !918
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !918
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !920
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftZap_Update to ptr addrspace(271)), !dbg !921
  br i1 %10, label %11, label %19, !dbg !922

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !923
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !924
    #dbg_value(ptr addrspace(271) %13, !912, !DIExpression(), !913)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !925
  br i1 %14, label %19, label %15, !dbg !927

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 380, !dbg !928
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !928
  %18 = and i32 %17, 1, !dbg !930
  br label %19, !dbg !913

19:                                               ; preds = %15, %11, %6, %1
  %20 = phi i32 [ 0, %11 ], [ 0, %1 ], [ 0, %6 ], [ %18, %15 ], !dbg !913
  ret i32 %20, !dbg !931
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShock_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !932 {
    #dbg_value(ptr %0, !937, !DIExpression(), !954)
    #dbg_value(ptr %1, !938, !DIExpression(), !954)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !955
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !956
    #dbg_value(ptr addrspace(271) %4, !939, !DIExpression(), !954)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !957
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 48) #8, !dbg !958
  %7 = load i32, ptr %1, align 4, !dbg !959
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !960
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !961
  %9 = icmp eq i32 %7, 0, !dbg !962
  br i1 %9, label %16, label %10, !dbg !963

10:                                               ; preds = %2
  %11 = add i32 %7, -2, !dbg !964
  %12 = icmp ult i32 %11, 14, !dbg !965
  br i1 %12, label %13, label %16, !dbg !966

13:                                               ; preds = %10
  %14 = shl nuw nsw i32 %7, 20, !dbg !967
  %15 = add nsw i32 %14, -1048576, !dbg !967
  br label %16, !dbg !968

16:                                               ; preds = %13, %10, %2
  %17 = phi i32 [ 2048, %2 ], [ %15, %13 ], [ 4096, %10 ], !dbg !969
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %17) #8, !dbg !970
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 34, !dbg !971
  store i16 2, ptr addrspace(271) %18, align 2, !dbg !972
  ret void, !dbg !973
}

; Function Attrs: noimplicitfloat
declare !dbg !974 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !977 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShock_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !980 {
    #dbg_value(ptr %0, !982, !DIExpression(), !984)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !985
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !986
    #dbg_value(ptr addrspace(271) %3, !983, !DIExpression(), !984)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !987
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !989
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !990
  br i1 %6, label %10, label %7, !dbg !991

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !992
  %9 = tail call i32 @EftAnimPart_Kill(ptr noundef %8) #8, !dbg !994
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !995
  br label %10, !dbg !996

10:                                               ; preds = %7, %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !997
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !997
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !999
  br i1 %13, label %17, label %14, !dbg !1000

14:                                               ; preds = %10
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1001
  %16 = tail call i32 @EftAnimPart_Kill(ptr noundef %15) #8, !dbg !1003
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1004
  br label %17, !dbg !1005

17:                                               ; preds = %14, %10
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !1006
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1007
  ret void, !dbg !1008
}

; Function Attrs: noimplicitfloat
declare !dbg !1009 dso_local i32 @EftAnimPart_Kill(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShock_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1012 {
  %2 = alloca %struct.EftAdAnimPartArg, align 16, !DIAssignID !1040
    #dbg_assign(i1 poison, !1021, !DIExpression(), !1040, ptr %2, !DIExpression(), !1041)
    #dbg_value(ptr %0, !1014, !DIExpression(), !1042)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1043
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1044
    #dbg_value(ptr addrspace(271) %4, !1015, !DIExpression(), !1042)
  %5 = tail call ptr @BtlTask_GetParent(ptr noundef %0) #8, !dbg !1045
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !1046
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1046
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1047
    #dbg_value(ptr addrspace(271) %8, !1016, !DIExpression(), !1042)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1048
    #dbg_value(ptr addrspace(271) %9, !1017, !DIExpression(), !1042)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1049
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %10, i32 noundef 3) #8, !dbg !1050
  %12 = icmp eq i32 %11, 0, !dbg !1051
  br i1 %12, label %13, label %115, !dbg !1052

13:                                               ; preds = %1
  %14 = load i32, ptr addrspace(271) %9, align 4, !dbg !1053
  %15 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1054
  tail call void @BtlCharApi_GetNodePos(i32 noundef %14, i32 noundef 3, ptr noundef %15) #8, !dbg !1055
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1056
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1056
  %18 = and i32 %17, 4, !dbg !1058
  %19 = icmp eq i32 %18, 0, !dbg !1059
  br i1 %19, label %20, label %25, !dbg !1060

20:                                               ; preds = %13
  %21 = load i32, ptr addrspace(271) %9, align 4, !dbg !1061
  %22 = tail call i32 @ScrWarp_Spawn(i32 noundef %21, ptr noundef %15, float noundef 0x3FE9999980000000, float noundef 1.000000e+01, float noundef 5.000000e+01, float noundef 8.000000e+00, float noundef 0x3FD9999980000000) #8, !dbg !1063
  %23 = load i32, ptr addrspace(271) %16, align 4, !dbg !1064
  %24 = or i32 %23, 4, !dbg !1065
  store i32 %24, ptr addrspace(271) %16, align 4, !dbg !1066
  br label %25, !dbg !1067

25:                                               ; preds = %20, %13
  %26 = phi i32 [ %24, %20 ], [ %17, %13 ], !dbg !1068
  %27 = and i32 %26, 8, !dbg !1069
  %28 = icmp eq i32 %27, 0, !dbg !1070
  br i1 %28, label %29, label %79, !dbg !1071

29:                                               ; preds = %25
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1072
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1073
    #dbg_value(ptr addrspace(271) %30, !1039, !DIExpression(), !1041)
  %31 = load i32, ptr addrspace(271) %9, align 4, !dbg !1074
  store i32 %31, ptr %2, align 16, !dbg !1075, !DIAssignID !1076
    #dbg_assign(i32 %31, !1021, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1076, ptr %2, !DIExpression(), !1041)
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1077
  store i32 4, ptr %32, align 4, !dbg !1078, !DIAssignID !1079
    #dbg_assign(i32 4, !1021, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1079, ptr %32, !DIExpression(), !1041)
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1080
  store float 0x3FE9999980000000, ptr %33, align 8, !dbg !1081, !DIAssignID !1082
    #dbg_assign(float 0x3FE9999980000000, !1021, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1082, ptr %33, !DIExpression(), !1041)
  %34 = tail call float @BtlScene_GetCharScale(i32 noundef %31) #8, !dbg !1083
  %35 = fmul float %34, 2.000000e+00, !dbg !1084
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1085
  store float %35, ptr %36, align 16, !dbg !1086, !DIAssignID !1087
    #dbg_assign(float %35, !1021, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1087, ptr %36, !DIExpression(), !1041)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1088
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !1089
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1090
  store ptr addrspace(271) %38, ptr %39, align 4, !dbg !1091, !DIAssignID !1092
    #dbg_assign(ptr addrspace(271) %38, !1021, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1092, ptr %39, !DIExpression(), !1041)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1093
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !1094
  store ptr addrspace(271) %40, ptr %41, align 8, !dbg !1095, !DIAssignID !1096
    #dbg_assign(ptr addrspace(271) %40, !1021, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1096, ptr %41, !DIExpression(), !1041)
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1097
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef %15) #8, !dbg !1098
  %43 = load i32, ptr addrspace(271) %9, align 4, !dbg !1099
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1100
  call void @BtlCharApi_GetDir(i32 noundef %43, ptr noundef nonnull %44) #8, !dbg !1101
  %45 = call ptr @EftAnimPart_Create(ptr noundef nonnull %2) #8, !dbg !1102
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !1103
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1104
  %48 = load i16, ptr addrspace(271) %47, align 4, !dbg !1104
  %49 = sext i16 %48 to i32, !dbg !1105
  %50 = getelementptr ptr addrspace(271), ptr addrspace(271) %30, i32 %49, !dbg !1106
  %51 = getelementptr i8, ptr addrspace(271) %50, i32 16, !dbg !1106
  store ptr addrspace(271) %46, ptr addrspace(271) %51, align 4, !dbg !1107
  %52 = load i16, ptr addrspace(271) %47, align 4, !dbg !1108
  %53 = sext i16 %52 to i32, !dbg !1109
  %54 = getelementptr ptr addrspace(271), ptr addrspace(271) %30, i32 %53, !dbg !1110
  %55 = getelementptr i8, ptr addrspace(271) %54, i32 16, !dbg !1110
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1110
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1110
  %58 = call i32 @EftAnimPart_SetType(ptr noundef %57, i32 noundef 3) #8, !dbg !1111
  %59 = load i16, ptr addrspace(271) %47, align 4, !dbg !1112
  %60 = sext i16 %59 to i32, !dbg !1113
  %61 = getelementptr ptr addrspace(271), ptr addrspace(271) %30, i32 %60, !dbg !1114
  %62 = getelementptr i8, ptr addrspace(271) %61, i32 16, !dbg !1114
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !1114
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1114
  %65 = load i32, ptr addrspace(271) %9, align 4, !dbg !1115
  %66 = icmp eq i32 %65, 0, !dbg !1116
  br i1 %66, label %73, label %67, !dbg !1117

67:                                               ; preds = %29
  %68 = add i32 %65, -2, !dbg !1118
  %69 = icmp ult i32 %68, 14, !dbg !1119
  br i1 %69, label %70, label %73, !dbg !1120

70:                                               ; preds = %67
  %71 = shl nuw nsw i32 %65, 20, !dbg !1121
  %72 = add nsw i32 %71, -1048576, !dbg !1121
  br label %73, !dbg !1122

73:                                               ; preds = %70, %67, %29
  %74 = phi i32 [ 2048, %29 ], [ %72, %70 ], [ 4096, %67 ], !dbg !1123
  call void @BtlTask_SetOwnerTag(ptr noundef %64, i32 noundef %74) #8, !dbg !1124
  %75 = load i16, ptr addrspace(271) %47, align 4, !dbg !1125
  %76 = add i16 %75, 1, !dbg !1126
  store i16 %76, ptr addrspace(271) %47, align 4, !dbg !1127
  %77 = load i32, ptr addrspace(271) %16, align 4, !dbg !1128
  %78 = or i32 %77, 8, !dbg !1129
  store i32 %78, ptr addrspace(271) %16, align 4, !dbg !1130
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1131
  br label %79, !dbg !1132

79:                                               ; preds = %73, %25
  %80 = phi i32 [ %78, %73 ], [ %26, %25 ]
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 34, !dbg !1133
  %82 = load i16, ptr addrspace(271) %81, align 2, !dbg !1133
  %83 = icmp sgt i16 %82, 0, !dbg !1135
  br i1 %83, label %84, label %89, !dbg !1136

84:                                               ; preds = %79
  %85 = add nsw i16 %82, -1, !dbg !1137
  store i16 %85, ptr addrspace(271) %81, align 2, !dbg !1140
  %86 = icmp eq i16 %85, 0, !dbg !1141
  br i1 %86, label %87, label %89, !dbg !1142

87:                                               ; preds = %84
  %88 = and i32 %80, -9, !dbg !1143
  store i32 %88, ptr addrspace(271) %16, align 4, !dbg !1145
  br label %89, !dbg !1146

89:                                               ; preds = %84, %87, %79
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1147
  %91 = load i16, ptr addrspace(271) %90, align 4, !dbg !1147
  %92 = icmp eq i16 %91, 2, !dbg !1149
  br i1 %92, label %93, label %115, !dbg !1150

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20
    #dbg_value(i32 0, !1019, !DIExpression(), !1042)
    #dbg_value(i32 0, !1020, !DIExpression(), !1042)
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !1151
  %96 = icmp eq ptr addrspace(271) %95, null, !dbg !1156
  br i1 %96, label %101, label %97, !dbg !1157

97:                                               ; preds = %93
  %98 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1158
  %99 = call i32 @EftAnimPart_IsAlive(ptr noundef %98) #8, !dbg !1159
  %100 = icmp eq i32 %99, 0, !dbg !1160
  br label %101, !dbg !1161

101:                                              ; preds = %97, %93
  %102 = phi i1 [ true, %93 ], [ %100, %97 ], !dbg !1162
    #dbg_value(i32 poison, !1019, !DIExpression(), !1042)
    #dbg_value(i32 1, !1020, !DIExpression(), !1042)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1151
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1151
  %105 = icmp eq ptr addrspace(271) %104, null, !dbg !1163
  br i1 %105, label %111, label %106, !dbg !1164

106:                                              ; preds = %101
  %107 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1158
  %108 = call i32 @EftAnimPart_IsAlive(ptr noundef %107) #8, !dbg !1159
  %109 = icmp eq i32 %108, 0, !dbg !1165
    #dbg_value(i32 poison, !1019, !DIExpression(), !1042)
    #dbg_value(i32 2, !1020, !DIExpression(), !1042)
  %110 = select i1 %109, i1 %102, i1 false, !dbg !1166
  br i1 %110, label %112, label %115, !dbg !1166

111:                                              ; preds = %101
    #dbg_value(i32 poison, !1019, !DIExpression(), !1042)
    #dbg_value(i32 2, !1020, !DIExpression(), !1042)
  br i1 %102, label %112, label %115, !dbg !1167

112:                                              ; preds = %106, %111
  %113 = load i32, ptr addrspace(271) %16, align 4, !dbg !1169
  %114 = or i32 %113, 2, !dbg !1171
  store i32 %114, ptr addrspace(271) %16, align 4, !dbg !1172
  br label %115, !dbg !1173

115:                                              ; preds = %106, %89, %112, %111, %1
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1174
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1174
  %118 = and i32 %117, 2, !dbg !1176
  %119 = icmp eq i32 %118, 0, !dbg !1177
  br i1 %119, label %121, label %120, !dbg !1178

120:                                              ; preds = %115
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #8, !dbg !1179
  br label %121, !dbg !1181

121:                                              ; preds = %120, %115
  ret void, !dbg !1182
}

; Function Attrs: noimplicitfloat
declare !dbg !1183 dso_local ptr @BtlTask_GetParent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1186 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1189 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1192 dso_local i32 @ScrWarp_Spawn(i32 noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1195 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1198 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local ptr @EftAnimPart_Create(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local i32 @EftAnimPart_SetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local i32 @EftAnimPart_IsAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1209 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShock_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1210 {
    #dbg_value(ptr %0, !1212, !DIExpression(), !1213)
  tail call void @BtlTask_SetDead(ptr noundef %0) #8, !dbg !1214
  ret void, !dbg !1215
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShock_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !1216 {
    #dbg_value(ptr %0, !1218, !DIExpression(), !1219)
  ret void, !dbg !1220
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftShock_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !1221 {
    #dbg_value(ptr %0, !1223, !DIExpression(), !1224)
  ret void, !dbg !1225
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShockMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1226 {
    #dbg_value(ptr %0, !1228, !DIExpression(), !1236)
    #dbg_value(ptr %1, !1229, !DIExpression(), !1236)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1237
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1238
    #dbg_value(ptr addrspace(271) %4, !1230, !DIExpression(), !1236)
    #dbg_value(i64 536, !1233, !DIExpression(), !1239)
  %5 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !1240
    #dbg_value(i32 %5, !1235, !DIExpression(), !1239)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 536) #8, !dbg !1241
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1242
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !1243
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 536) #8, !dbg !1244
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1245
    #dbg_value(ptr addrspace(271) %9, !1231, !DIExpression(), !1236)
  %10 = load i32, ptr %1, align 4, !dbg !1246
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 6) #8, !dbg !1247
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1248
  store ptr addrspace(271) %12, ptr addrspace(271) %9, align 8, !dbg !1249
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1250
  br i1 %13, label %25, label %14, !dbg !1252

14:                                               ; preds = %2
  %15 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %11, i32 noundef 1) #8, !dbg !1253
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1255
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1256
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 4, !dbg !1257
  %18 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !1258
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1259
  %20 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %19, i32 noundef 2) #8, !dbg !1260
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !1261
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1262
  store ptr addrspace(271) %21, ptr addrspace(271) %22, align 8, !dbg !1263
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1264
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1265
  tail call void @EftTexSet_Load32(ptr noundef %24, ptr noundef %20) #8, !dbg !1266
  br label %25, !dbg !1267

25:                                               ; preds = %14, %2
  %26 = tail call ptr @BtlTask_CreateChildList(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 48) #8, !dbg !1268
    #dbg_value(ptr addrspace(271) poison, !1232, !DIExpression(), !1236)
  %27 = load i32, ptr %1, align 4, !dbg !1269
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1270
  %29 = load i32, ptr %28, align 4, !dbg !1270
  tail call void @EftChar_SetList(i32 noundef %27, i32 noundef %29, ptr noundef %26) #8, !dbg !1271
  ret void, !dbg !1272
}

; Function Attrs: noimplicitfloat
declare !dbg !1273 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1279 dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1280 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1287 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1290 dso_local void @EftChar_SetList(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShockMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1293 {
    #dbg_value(ptr %0, !1295, !DIExpression(), !1302)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1303
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1304
    #dbg_value(ptr addrspace(271) %3, !1296, !DIExpression(), !1302)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1305
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1306
  br i1 %5, label %9, label %6, !dbg !1307

6:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !1297, !DIExpression(), !1308)
  %7 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !1309
    #dbg_value(i32 %7, !1301, !DIExpression(), !1308)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1310
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #8, !dbg !1311
  br label %9, !dbg !1312

9:                                                ; preds = %6, %1
  ret void, !dbg !1313
}

; Function Attrs: noimplicitfloat
declare !dbg !1314 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftShockMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !1317 {
    #dbg_value(ptr %0, !1319, !DIExpression(), !1321)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1322
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1323
    #dbg_value(ptr addrspace(271) %3, !1320, !DIExpression(), !1321)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1324
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 532, !dbg !1325
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1326
  ret void, !dbg !1327
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftShock_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1328 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !1338
    #dbg_assign(i1 poison, !1333, !DIExpression(), !1338, ptr %2, !DIExpression(), !1339)
    #dbg_value(ptr %0, !1332, !DIExpression(), !1339)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !1340
  %3 = load i32, ptr %0, align 4, !dbg !1341
  store i32 %3, ptr %2, align 16, !dbg !1342, !DIAssignID !1343
    #dbg_assign(i32 %3, !1333, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1343, ptr %2, !DIExpression(), !1339)
  %4 = tail call ptr @EftChar_GetList(i32 noundef %3, i32 noundef 4) #8, !dbg !1344
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1345
    #dbg_value(ptr addrspace(271) %5, !1337, !DIExpression(), !1339)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1346
  br i1 %6, label %9, label %7, !dbg !1348

7:                                                ; preds = %1
  %8 = call ptr @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @gEftShockClass, ptr noundef nonnull %2) #8, !dbg !1349
  br label %9, !dbg !1350

9:                                                ; preds = %1, %7
  %10 = phi ptr [ %8, %7 ], [ null, %1 ], !dbg !1339
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !1351
  ret ptr %10, !dbg !1352
}

; Function Attrs: noimplicitfloat
declare !dbg !1353 dso_local ptr @EftChar_GetList(i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!50, !51, !52, !53, !54, !55, !56}
!llvm.ident = !{!57}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_ad.c", directory: "/src")
!2 = !{!3, !6, !7, !17, !18, !49}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !9, line: 13, baseType: !10)
!9 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !9, line: 8, size: 128, elements: !11)
!11 = !{!12, !14, !15, !16}
!12 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !10, file: !9, line: 9, baseType: !13, size: 32)
!13 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !10, file: !9, line: 10, baseType: !13, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !10, file: !9, line: 11, baseType: !13, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !10, file: !9, line: 12, baseType: !13, size: 32, offset: 96)
!17 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShockMgr", file: !20, line: 208, baseType: !21)
!20 = !DIFile(filename: "include/battle/eft_ad.h", directory: "/src")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShockMgr", file: !20, line: 206, size: 32, elements: !22)
!22 = !{!23}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !21, file: !20, line: 207, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShockRes", file: !20, line: 203, baseType: !26)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShockRes", file: !20, line: 197, size: 4288, elements: !27)
!27 = !{!28, !29, !30, !31, !34}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !26, file: !20, line: 198, baseType: !6, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !26, file: !20, line: 199, baseType: !6, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "texData", scope: !26, file: !20, line: 200, baseType: !6, size: 32, offset: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !26, file: !20, line: 201, baseType: !32, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !33)
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !26, file: !20, line: 202, baseType: !35, size: 4160, offset: 128)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdTexSet", file: !20, line: 47, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdTexSet", file: !20, line: 43, size: 4160, elements: !37)
!37 = !{!38, !47, !48}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !36, file: !20, line: 44, baseType: !39, size: 4096)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 4096, elements: !45)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdTex", file: !20, line: 35, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdTex", file: !20, line: 32, size: 128, elements: !42)
!42 = !{!43, !44}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !41, file: !20, line: 33, baseType: !3, size: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !41, file: !20, line: 34, baseType: !3, size: 64, offset: 64)
!45 = !{!46}
!46 = !DISubrange(count: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !36, file: !20, line: 45, baseType: !32, size: 32, offset: 4096)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !36, file: !20, line: 46, baseType: !32, size: 32, offset: 4128)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!50 = !{i32 7, !"Dwarf Version", i32 4}
!51 = !{i32 2, !"Debug Info Version", i32 3}
!52 = !{i32 1, !"wchar_size", i32 2}
!53 = !{i32 8, !"PIC Level", i32 2}
!54 = !{i32 7, !"uwtable", i32 2}
!55 = !{i32 1, !"MaxTLSAlign", i32 65536}
!56 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!57 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!58 = distinct !DISubprogram(name: "EftZap_LoadKey", scope: !59, file: !59, line: 64, type: !60, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !173, keyInstructions: true)
!59 = !DIFile(filename: "src/battle/eft_ad.c", directory: "/src")
!60 = !DISubroutineType(types: !61)
!61 = !{null, !62, !32}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZap", file: !20, line: 164, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZap", file: !20, line: 129, size: 3072, elements: !65)
!65 = !{!66, !72, !76, !77, !137, !139, !140, !141, !142, !143, !144, !145, !146, !147, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !163, !164, !165, !166, !167, !168, !169, !170, !172}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !64, file: !20, line: 130, baseType: !67, size: 64)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 64, elements: !70)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !69)
!69 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!70 = !{!71}
!71 = !DISubrange(count: 8)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "texPair", scope: !64, file: !20, line: 131, baseType: !73, size: 256, offset: 64)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 256, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 2)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !64, file: !20, line: 132, baseType: !67, size: 64, offset: 320)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !64, file: !20, line: 133, baseType: !78, size: 640, offset: 384)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapArg", file: !20, line: 126, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapArg", file: !20, line: 113, size: 640, elements: !80)
!80 = !{!81, !91, !113, !125, !126, !127, !128, !129, !130, !131, !132, !133}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "prm", scope: !79, file: !20, line: 114, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapPrm", file: !20, line: 96, baseType: !84)
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapPrm", file: !20, line: 93, size: 1472, elements: !85)
!85 = !{!86, !90}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !84, file: !20, line: 94, baseType: !87, size: 1440)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 1440, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 180)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !84, file: !20, line: 95, baseType: !32, size: 32, offset: 1440)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !79, file: !20, line: 115, baseType: !92, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapKeys", file: !20, line: 110, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapKeys", file: !20, line: 99, size: 2400, elements: !95)
!95 = !{!96, !100, !101, !102, !103, !107, !108, !109, !111, !112}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !94, file: !20, line: 100, baseType: !97, size: 384)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 384, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 3)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !94, file: !20, line: 101, baseType: !97, size: 384, offset: 384)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !94, file: !20, line: 102, baseType: !97, size: 384, offset: 768)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !94, file: !20, line: 103, baseType: !97, size: 384, offset: 1152)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !94, file: !20, line: 104, baseType: !104, size: 192, offset: 1536)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 192, elements: !106)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !13)
!106 = !{!99, !75}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !94, file: !20, line: 105, baseType: !104, size: 192, offset: 1728)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !94, file: !20, line: 106, baseType: !104, size: 192, offset: 1920)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !94, file: !20, line: 107, baseType: !110, size: 96, offset: 2112)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 96, elements: !98)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !94, file: !20, line: 108, baseType: !110, size: 96, offset: 2208)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "j", scope: !94, file: !20, line: 109, baseType: !110, size: 96, offset: 2304)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !79, file: !20, line: 116, baseType: !114, size: 32, offset: 64)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapTexObj", file: !20, line: 90, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapTexObj", file: !20, line: 86, size: 2112, elements: !117)
!117 = !{!118, !122, !123}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !116, file: !20, line: 87, baseType: !119, size: 2048)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 2048, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 16)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !116, file: !20, line: 88, baseType: !32, size: 32, offset: 2048)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !116, file: !20, line: 89, baseType: !124, size: 32, offset: 2080)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !17)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !79, file: !20, line: 117, baseType: !32, size: 32, offset: 96)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !79, file: !20, line: 118, baseType: !8, size: 128, offset: 128)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !79, file: !20, line: 119, baseType: !8, size: 128, offset: 256)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !79, file: !20, line: 120, baseType: !105, size: 32, offset: 384)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !79, file: !20, line: 121, baseType: !105, size: 32, offset: 416)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !79, file: !20, line: 122, baseType: !32, size: 32, offset: 448)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !79, file: !20, line: 123, baseType: !32, size: 32, offset: 480)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !79, file: !20, line: 124, baseType: !68, size: 8, offset: 512)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "pad41", scope: !79, file: !20, line: 125, baseType: !134, size: 120, offset: 520)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 120, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 15)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !64, file: !20, line: 134, baseType: !138, size: 128, offset: 1024)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 128, elements: !120)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "curA", scope: !64, file: !20, line: 135, baseType: !8, size: 128, offset: 1152)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !64, file: !20, line: 136, baseType: !8, size: 128, offset: 1280)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "curB", scope: !64, file: !20, line: 137, baseType: !8, size: 128, offset: 1408)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !64, file: !20, line: 138, baseType: !8, size: 128, offset: 1536)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "curC", scope: !64, file: !20, line: 139, baseType: !8, size: 128, offset: 1664)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !64, file: !20, line: 140, baseType: !8, size: 128, offset: 1792)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "curD", scope: !64, file: !20, line: 141, baseType: !8, size: 128, offset: 1920)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !64, file: !20, line: 142, baseType: !8, size: 128, offset: 2048)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "curE", scope: !64, file: !20, line: 143, baseType: !148, size: 64, offset: 2176)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 64, elements: !74)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk118", scope: !64, file: !20, line: 144, baseType: !148, size: 64, offset: 2240)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "curF", scope: !64, file: !20, line: 145, baseType: !148, size: 64, offset: 2304)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !64, file: !20, line: 146, baseType: !148, size: 64, offset: 2368)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "curG", scope: !64, file: !20, line: 147, baseType: !148, size: 64, offset: 2432)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !64, file: !20, line: 148, baseType: !148, size: 64, offset: 2496)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "curH", scope: !64, file: !20, line: 149, baseType: !105, size: 32, offset: 2560)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !64, file: !20, line: 150, baseType: !105, size: 32, offset: 2592)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "curI", scope: !64, file: !20, line: 151, baseType: !105, size: 32, offset: 2624)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk14C", scope: !64, file: !20, line: 152, baseType: !105, size: 32, offset: 2656)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "curJ", scope: !64, file: !20, line: 153, baseType: !105, size: 32, offset: 2688)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk154", scope: !64, file: !20, line: 154, baseType: !160, size: 96, offset: 2720)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 96, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 12)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !64, file: !20, line: 155, baseType: !105, size: 32, offset: 2816)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDelay", scope: !64, file: !20, line: 156, baseType: !105, size: 32, offset: 2848)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !64, file: !20, line: 157, baseType: !105, size: 32, offset: 2880)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !64, file: !20, line: 158, baseType: !105, size: 32, offset: 2912)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk170", scope: !64, file: !20, line: 159, baseType: !105, size: 32, offset: 2944)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "rateFrames", scope: !64, file: !20, line: 160, baseType: !105, size: 32, offset: 2976)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !64, file: !20, line: 161, baseType: !68, size: 8, offset: 3008)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "pad179", scope: !64, file: !20, line: 162, baseType: !171, size: 24, offset: 3016)
!171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 24, elements: !98)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !64, file: !20, line: 163, baseType: !32, size: 32, offset: 3040)
!173 = !{!174, !175, !176}
!174 = !DILocalVariable(name: "w", arg: 1, scope: !58, file: !59, line: 64, type: !62)
!175 = !DILocalVariable(name: "idx", arg: 2, scope: !58, file: !59, line: 64, type: !32)
!176 = !DILocalVariable(name: "keys", scope: !58, file: !59, line: 65, type: !92)
!177 = !DILocation(line: 0, scope: !58)
!178 = !DILocation(line: 65, column: 47, scope: !58)
!179 = !DILocation(line: 65, column: 47, scope: !58, atomGroup: 1, atomRank: 2)
!180 = !DILocation(line: 67, column: 19, scope: !58)
!181 = !DILocation(line: 67, column: 26, scope: !58)
!182 = !DILocation(line: 67, column: 25, scope: !58)
!183 = !DILocation(line: 67, column: 5, scope: !58)
!184 = !DILocation(line: 68, column: 19, scope: !58)
!185 = !DILocation(line: 68, column: 32, scope: !58)
!186 = !DILocation(line: 68, column: 26, scope: !58)
!187 = !DILocation(line: 68, column: 25, scope: !58)
!188 = !DILocation(line: 68, column: 5, scope: !58)
!189 = !DILocation(line: 69, column: 19, scope: !58)
!190 = !DILocation(line: 69, column: 32, scope: !58)
!191 = !DILocation(line: 69, column: 26, scope: !58)
!192 = !DILocation(line: 69, column: 25, scope: !58)
!193 = !DILocation(line: 69, column: 5, scope: !58)
!194 = !DILocation(line: 70, column: 19, scope: !58)
!195 = !DILocation(line: 70, column: 32, scope: !58)
!196 = !DILocation(line: 70, column: 26, scope: !58)
!197 = !DILocation(line: 70, column: 25, scope: !58)
!198 = !DILocation(line: 70, column: 5, scope: !58)
!199 = !DILocation(line: 71, column: 24, scope: !58)
!200 = !DILocation(line: 71, column: 18, scope: !58)
!201 = !DILocation(line: 71, column: 18, scope: !58, atomGroup: 2, atomRank: 2)
!202 = !DILocation(line: 71, column: 8, scope: !58)
!203 = !DILocation(line: 71, column: 16, scope: !58, atomGroup: 2, atomRank: 1)
!204 = !DILocation(line: 72, column: 18, scope: !58)
!205 = !DILocation(line: 72, column: 18, scope: !58, atomGroup: 3, atomRank: 2)
!206 = !DILocation(line: 72, column: 5, scope: !58)
!207 = !DILocation(line: 72, column: 16, scope: !58, atomGroup: 3, atomRank: 1)
!208 = !DILocation(line: 73, column: 24, scope: !58)
!209 = !DILocation(line: 73, column: 18, scope: !58)
!210 = !DILocation(line: 73, column: 18, scope: !58, atomGroup: 4, atomRank: 2)
!211 = !DILocation(line: 73, column: 8, scope: !58)
!212 = !DILocation(line: 73, column: 16, scope: !58, atomGroup: 4, atomRank: 1)
!213 = !DILocation(line: 74, column: 18, scope: !58)
!214 = !DILocation(line: 74, column: 18, scope: !58, atomGroup: 5, atomRank: 2)
!215 = !DILocation(line: 74, column: 5, scope: !58)
!216 = !DILocation(line: 74, column: 16, scope: !58, atomGroup: 5, atomRank: 1)
!217 = !DILocation(line: 75, column: 24, scope: !58)
!218 = !DILocation(line: 75, column: 18, scope: !58)
!219 = !DILocation(line: 75, column: 18, scope: !58, atomGroup: 6, atomRank: 2)
!220 = !DILocation(line: 75, column: 8, scope: !58)
!221 = !DILocation(line: 75, column: 16, scope: !58, atomGroup: 6, atomRank: 1)
!222 = !DILocation(line: 76, column: 18, scope: !58)
!223 = !DILocation(line: 76, column: 18, scope: !58, atomGroup: 7, atomRank: 2)
!224 = !DILocation(line: 76, column: 5, scope: !58)
!225 = !DILocation(line: 76, column: 16, scope: !58, atomGroup: 7, atomRank: 1)
!226 = !DILocation(line: 77, column: 21, scope: !58)
!227 = !DILocation(line: 77, column: 15, scope: !58)
!228 = !DILocation(line: 77, column: 15, scope: !58, atomGroup: 8, atomRank: 2)
!229 = !DILocation(line: 77, column: 8, scope: !58)
!230 = !DILocation(line: 77, column: 13, scope: !58, atomGroup: 8, atomRank: 1)
!231 = !DILocation(line: 78, column: 21, scope: !58)
!232 = !DILocation(line: 78, column: 15, scope: !58)
!233 = !DILocation(line: 78, column: 15, scope: !58, atomGroup: 9, atomRank: 2)
!234 = !DILocation(line: 78, column: 8, scope: !58)
!235 = !DILocation(line: 78, column: 13, scope: !58, atomGroup: 9, atomRank: 1)
!236 = !DILocation(line: 79, column: 21, scope: !58)
!237 = !DILocation(line: 79, column: 15, scope: !58)
!238 = !DILocation(line: 79, column: 15, scope: !58, atomGroup: 10, atomRank: 2)
!239 = !DILocation(line: 79, column: 8, scope: !58)
!240 = !DILocation(line: 79, column: 13, scope: !58, atomGroup: 10, atomRank: 1)
!241 = !DILocation(line: 80, column: 1, scope: !58, atomGroup: 11, atomRank: 1)
!242 = !DISubprogram(name: "Vec4_Copy", scope: !59, file: !59, line: 31, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = !DISubroutineType(types: !244)
!244 = !{null, !245, !245}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!246 = distinct !DISubprogram(name: "EftZap_AddNode", scope: !59, file: !59, line: 84, type: !247, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !275, keyInstructions: true)
!247 = !DISubroutineType(types: !248)
!248 = !{!32, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !250, size: 64)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapLine", file: !20, line: 74, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapLine", file: !20, line: 68, size: 2304, elements: !252)
!252 = !{!253, !257, !258, !262, !274}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !251, file: !20, line: 69, baseType: !254, size: 384)
!254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 384, elements: !255)
!255 = !{!256}
!256 = !DISubrange(count: 48)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !251, file: !20, line: 70, baseType: !8, size: 128, offset: 384)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !251, file: !20, line: 71, baseType: !259, size: 1728, offset: 512)
!259 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 1728, elements: !260)
!260 = !{!261}
!261 = !DISubrange(count: 216)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !251, file: !20, line: 72, baseType: !263, size: 32, offset: 2240)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!264 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapNode", file: !20, line: 63, baseType: !265)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapNode", file: !20, line: 56, size: 384, elements: !266)
!266 = !{!267, !268, !269, !270, !272, !273}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !265, file: !20, line: 57, baseType: !8, size: 128)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !265, file: !20, line: 58, baseType: !138, size: 128, offset: 128)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !265, file: !20, line: 59, baseType: !32, size: 32, offset: 256)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !265, file: !20, line: 60, baseType: !271, size: 32, offset: 288)
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !265, size: 32)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !265, file: !20, line: 61, baseType: !271, size: 32, offset: 320)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "pad2C", scope: !265, file: !20, line: 62, baseType: !32, size: 32, offset: 352)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !251, file: !20, line: 73, baseType: !263, size: 32, offset: 2272)
!275 = !{!276, !277, !278}
!276 = !DILocalVariable(name: "chain", arg: 1, scope: !246, file: !59, line: 84, type: !249)
!277 = !DILocalVariable(name: "i", scope: !246, file: !59, line: 85, type: !68)
!278 = !DILocalVariable(name: "node", scope: !246, file: !59, line: 86, type: !263)
!279 = !DILocation(line: 0, scope: !246)
!280 = !DILocation(line: 88, column: 9, scope: !281)
!281 = distinct !DILexicalBlock(scope: !246, file: !59, line: 88, column: 9)
!282 = !DILocation(line: 88, column: 21, scope: !281)
!283 = !DILocation(line: 88, column: 29, scope: !281, atomGroup: 1, atomRank: 2)
!284 = !DILocation(line: 88, column: 29, scope: !281, atomGroup: 1, atomRank: 1)
!285 = !DILocation(line: 89, column: 29, scope: !286, atomGroup: 2, atomRank: 1)
!286 = distinct !DILexicalBlock(scope: !281, file: !59, line: 88, column: 36)
!287 = !DILocation(line: 91, column: 9, scope: !246)
!288 = !DILocation(line: 91, column: 21, scope: !246, atomGroup: 3, atomRank: 2)
!289 = !DILocation(line: 90, column: 5, scope: !286)
!290 = !DILocation(line: 92, column: 5, scope: !246)
!291 = !DILocation(line: 93, column: 17, scope: !292, atomGroup: 4, atomRank: 2)
!292 = distinct !DILexicalBlock(scope: !246, file: !59, line: 92, column: 8)
!293 = !DILocation(line: 94, column: 10, scope: !292, atomGroup: 5, atomRank: 2)
!294 = !DILocation(line: 95, column: 15, scope: !295, atomGroup: 6, atomRank: 2)
!295 = distinct !DILexicalBlock(scope: !292, file: !59, line: 95, column: 13)
!296 = !DILocation(line: 95, column: 15, scope: !295, atomGroup: 6, atomRank: 1)
!297 = !DILocation(line: 98, column: 19, scope: !298)
!298 = distinct !DILexicalBlock(scope: !292, file: !59, line: 98, column: 13)
!299 = !DILocation(line: 98, column: 25, scope: !298, atomGroup: 8, atomRank: 2)
!300 = !DILocation(line: 98, column: 25, scope: !298, atomGroup: 8, atomRank: 1)
!301 = !DILocation(line: 99, column: 23, scope: !302)
!302 = distinct !DILexicalBlock(scope: !298, file: !59, line: 98, column: 31)
!303 = !DILocation(line: 99, column: 43, scope: !302)
!304 = !DILocation(line: 99, column: 13, scope: !302)
!305 = !DILocation(line: 100, column: 19, scope: !302)
!306 = !DILocation(line: 100, column: 24, scope: !302, atomGroup: 9, atomRank: 1)
!307 = !DILocation(line: 101, column: 19, scope: !302)
!308 = !DILocation(line: 101, column: 24, scope: !302, atomGroup: 10, atomRank: 1)
!309 = !DILocation(line: 102, column: 25, scope: !302)
!310 = !DILocation(line: 102, column: 25, scope: !302, atomGroup: 11, atomRank: 2)
!311 = !DILocation(line: 102, column: 25, scope: !302, atomGroup: 11, atomRank: 1)
!312 = !DILocation(line: 103, column: 24, scope: !313)
!313 = distinct !DILexicalBlock(scope: !302, file: !59, line: 103, column: 17)
!314 = !DILocation(line: 103, column: 29, scope: !313, atomGroup: 12, atomRank: 2)
!315 = !DILocation(line: 103, column: 29, scope: !313, atomGroup: 12, atomRank: 1)
!316 = !DILocation(line: 104, column: 29, scope: !317, atomGroup: 13, atomRank: 1)
!317 = distinct !DILexicalBlock(scope: !313, file: !59, line: 103, column: 35)
!318 = !DILocation(line: 105, column: 24, scope: !317)
!319 = !DILocation(line: 105, column: 29, scope: !317, atomGroup: 14, atomRank: 1)
!320 = !DILocation(line: 106, column: 13, scope: !317)
!321 = !DILocation(line: 107, column: 37, scope: !322)
!322 = distinct !DILexicalBlock(scope: !313, file: !59, line: 106, column: 20)
!323 = !DILocation(line: 107, column: 37, scope: !322, atomGroup: 15, atomRank: 2)
!324 = !DILocation(line: 107, column: 28, scope: !322, atomGroup: 15, atomRank: 1)
!325 = !DILocation(line: 108, column: 30, scope: !322)
!326 = !DILocation(line: 108, column: 35, scope: !322, atomGroup: 16, atomRank: 1)
!327 = !DILocation(line: 109, column: 29, scope: !322, atomGroup: 17, atomRank: 1)
!328 = !DILocation(line: 111, column: 13, scope: !302)
!329 = !DILocation(line: 111, column: 25, scope: !302)
!330 = !DILocation(line: 111, column: 33, scope: !302, atomGroup: 18, atomRank: 1)
!331 = !DILocation(line: 112, column: 13, scope: !302, atomGroup: 19, atomRank: 1)
!332 = !DILocation(line: 114, column: 16, scope: !246, atomGroup: 20, atomRank: 1)
!333 = !DILocation(line: 114, column: 5, scope: !292, atomGroup: 21, atomRank: 1)
!334 = distinct !{!334, !290, !335}
!335 = !DILocation(line: 114, column: 38, scope: !246)
!336 = !DILocation(line: 116, column: 1, scope: !246, atomGroup: 23, atomRank: 1)
!337 = distinct !DISubprogram(name: "EftZap_SetTexPair", scope: !59, file: !59, line: 119, type: !338, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !341, keyInstructions: true)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !62, !340, !32, !32}
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!341 = !{!342, !343, !344, !345}
!342 = !DILocalVariable(name: "w", arg: 1, scope: !337, file: !59, line: 119, type: !62)
!343 = !DILocalVariable(name: "tbl", arg: 2, scope: !337, file: !59, line: 119, type: !340)
!344 = !DILocalVariable(name: "a", arg: 3, scope: !337, file: !59, line: 119, type: !32)
!345 = !DILocalVariable(name: "b", arg: 4, scope: !337, file: !59, line: 119, type: !32)
!346 = !DILocation(line: 0, scope: !337)
!347 = !DILocation(line: 120, column: 11, scope: !348, atomGroup: 1, atomRank: 2)
!348 = distinct !DILexicalBlock(scope: !337, file: !59, line: 120, column: 9)
!349 = !DILocation(line: 120, column: 11, scope: !348, atomGroup: 1, atomRank: 1)
!350 = !DILocation(line: 0, scope: !348)
!351 = !DILocation(line: 125, column: 8, scope: !337)
!352 = !DILocation(line: 125, column: 21, scope: !337)
!353 = !DILocation(line: 125, column: 21, scope: !337, atomGroup: 4, atomRank: 1)
!354 = !DILocation(line: 126, column: 5, scope: !337)
!355 = !DILocation(line: 126, column: 21, scope: !337)
!356 = !DILocation(line: 126, column: 21, scope: !337, atomGroup: 5, atomRank: 1)
!357 = !DILocation(line: 127, column: 1, scope: !337, atomGroup: 6, atomRank: 1)
!358 = distinct !DISubprogram(name: "EftZap_LoadTex", scope: !59, file: !59, line: 130, type: !359, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !361, keyInstructions: true)
!359 = !DISubroutineType(types: !360)
!360 = !{null, !62}
!361 = !{!362, !363, !364}
!362 = !DILocalVariable(name: "w", arg: 1, scope: !358, file: !59, line: 130, type: !62)
!363 = !DILocalVariable(name: "tex", scope: !358, file: !59, line: 131, type: !114)
!364 = !DILocalVariable(name: "tex0", scope: !365, file: !59, line: 135, type: !3)
!365 = distinct !DILexicalBlock(scope: !366, file: !59, line: 134, column: 49)
!366 = distinct !DILexicalBlock(scope: !367, file: !59, line: 134, column: 13)
!367 = distinct !DILexicalBlock(scope: !368, file: !59, line: 133, column: 19)
!368 = distinct !DILexicalBlock(scope: !358, file: !59, line: 133, column: 9)
!369 = !DILocation(line: 0, scope: !358)
!370 = !DILocation(line: 131, column: 48, scope: !358)
!371 = !DILocation(line: 131, column: 48, scope: !358, atomGroup: 1, atomRank: 2)
!372 = !DILocation(line: 133, column: 13, scope: !368, atomGroup: 2, atomRank: 2)
!373 = !DILocation(line: 133, column: 13, scope: !368, atomGroup: 2, atomRank: 1)
!374 = !DILocation(line: 134, column: 20, scope: !366)
!375 = !DILocation(line: 134, column: 39, scope: !366)
!376 = !DILocation(line: 134, column: 36, scope: !366)
!377 = !DILocation(line: 134, column: 33, scope: !366)
!378 = !DILocation(line: 134, column: 27, scope: !366)
!379 = !DILocation(line: 134, column: 27, scope: !366, atomGroup: 3, atomRank: 2)
!380 = !DILocation(line: 134, column: 13, scope: !366, atomGroup: 3, atomRank: 1)
!381 = !DILocation(line: 135, column: 45, scope: !365)
!382 = !DILocation(line: 135, column: 24, scope: !365, atomGroup: 4, atomRank: 2)
!383 = !DILocation(line: 0, scope: !365)
!384 = !DILocation(line: 137, column: 43, scope: !365)
!385 = !DILocation(line: 137, column: 26, scope: !365)
!386 = !DILocation(line: 137, column: 58, scope: !365)
!387 = !DILocation(line: 137, column: 18, scope: !365, atomGroup: 5, atomRank: 2)
!388 = !DILocation(line: 138, column: 27, scope: !365)
!389 = !DILocation(line: 138, column: 13, scope: !365)
!390 = !DILocation(line: 138, column: 40, scope: !365, atomGroup: 6, atomRank: 1)
!391 = !DILocation(line: 139, column: 37, scope: !365)
!392 = !DILocation(line: 139, column: 34, scope: !365)
!393 = !DILocation(line: 139, column: 31, scope: !365)
!394 = !DILocation(line: 139, column: 25, scope: !365)
!395 = !DILocation(line: 139, column: 25, scope: !365, atomGroup: 7, atomRank: 2)
!396 = !DILocation(line: 139, column: 25, scope: !365, atomGroup: 7, atomRank: 1)
!397 = !DILocation(line: 140, column: 9, scope: !365)
!398 = !DILocation(line: 142, column: 1, scope: !358, atomGroup: 8, atomRank: 1)
!399 = !DISubprogram(name: "EftVram_AddImage", scope: !59, file: !59, line: 33, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = !DISubroutineType(types: !401)
!401 = !{!3, !340, !32, !32}
!402 = !DISubprogram(name: "EftVram_AddClut", scope: !59, file: !59, line: 34, type: !403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!403 = !DISubroutineType(types: !404)
!404 = !{!3, !340}
!405 = distinct !DISubprogram(name: "EftZap_Create", scope: !59, file: !59, line: 145, type: !406, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !410, keyInstructions: true)
!406 = !DISubroutineType(types: !407)
!407 = !{!408, !409}
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!409 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!410 = !{!411}
!411 = !DILocalVariable(name: "arg", arg: 1, scope: !405, file: !59, line: 145, type: !409)
!412 = !DILocation(line: 0, scope: !405)
!413 = !DILocation(line: 146, column: 9, scope: !414)
!414 = distinct !DILexicalBlock(scope: !405, file: !59, line: 146, column: 9)
!415 = !DILocation(line: 146, column: 20, scope: !414, atomGroup: 1, atomRank: 2)
!416 = !DILocation(line: 146, column: 25, scope: !414, atomGroup: 1, atomRank: 1)
!417 = !DILocation(line: 146, column: 52, scope: !414)
!418 = !DILocation(line: 146, column: 58, scope: !414, atomGroup: 3, atomRank: 2)
!419 = !DILocation(line: 146, column: 37, scope: !414, atomGroup: 3, atomRank: 1)
!420 = !DILocation(line: 149, column: 32, scope: !405)
!421 = !DILocation(line: 149, column: 12, scope: !405, atomGroup: 5, atomRank: 2)
!422 = !DILocation(line: 149, column: 5, scope: !405, atomGroup: 5, atomRank: 1)
!423 = !DILocation(line: 150, column: 1, scope: !405, atomGroup: 6, atomRank: 1)
!424 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !59, file: !59, line: 39, type: !425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubroutineType(types: !426)
!426 = !{!408, !408, !427, !408}
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!428 = distinct !DISubprogram(name: "EftZap_Kill", scope: !59, file: !59, line: 153, type: !429, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !443, keyInstructions: true)
!429 = !DISubroutineType(types: !430)
!430 = !{null, !431}
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !432, size: 64)
!432 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdTask", file: !20, line: 29, baseType: !433)
!433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdTask", file: !20, line: 23, size: 480, elements: !434)
!434 = !{!435, !436, !440, !441, !442}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !433, file: !20, line: 24, baseType: !68, size: 8)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !433, file: !20, line: 25, baseType: !437, size: 312, offset: 8)
!437 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 312, elements: !438)
!438 = !{!439}
!439 = !DISubrange(count: 39)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !433, file: !20, line: 26, baseType: !49, size: 32, offset: 320)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !433, file: !20, line: 27, baseType: !160, size: 96, offset: 352)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !433, file: !20, line: 28, baseType: !6, size: 32, offset: 448)
!443 = !{!444, !445}
!444 = !DILocalVariable(name: "task", arg: 1, scope: !428, file: !59, line: 153, type: !431)
!445 = !DILocalVariable(name: "w", scope: !428, file: !59, line: 154, type: !446)
!446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!447 = !DILocation(line: 0, scope: !428)
!448 = !DILocation(line: 156, column: 9, scope: !449)
!449 = distinct !DILexicalBlock(scope: !428, file: !59, line: 156, column: 9)
!450 = !DILocation(line: 156, column: 20, scope: !449, atomGroup: 1, atomRank: 2)
!451 = !DILocation(line: 156, column: 25, scope: !449, atomGroup: 1, atomRank: 1)
!452 = !DILocation(line: 156, column: 50, scope: !449)
!453 = !DILocation(line: 156, column: 42, scope: !449)
!454 = !DILocation(line: 156, column: 57, scope: !449, atomGroup: 3, atomRank: 2)
!455 = !DILocation(line: 156, column: 38, scope: !449, atomGroup: 3, atomRank: 1)
!456 = !DILocation(line: 157, column: 19, scope: !457)
!457 = distinct !DILexicalBlock(scope: !449, file: !59, line: 156, column: 100)
!458 = !DILocation(line: 157, column: 19, scope: !457, atomGroup: 4, atomRank: 2)
!459 = !DILocation(line: 158, column: 15, scope: !460, atomGroup: 5, atomRank: 2)
!460 = distinct !DILexicalBlock(scope: !457, file: !59, line: 158, column: 13)
!461 = !DILocation(line: 158, column: 15, scope: !460, atomGroup: 5, atomRank: 1)
!462 = !DILocation(line: 159, column: 20, scope: !463)
!463 = distinct !DILexicalBlock(scope: !464, file: !59, line: 159, column: 17)
!464 = distinct !DILexicalBlock(scope: !460, file: !59, line: 158, column: 21)
!465 = !DILocation(line: 159, column: 26, scope: !463)
!466 = !DILocation(line: 159, column: 26, scope: !463, atomGroup: 6, atomRank: 2)
!467 = !DILocation(line: 159, column: 26, scope: !463, atomGroup: 6, atomRank: 1)
!468 = !DILocation(line: 160, column: 26, scope: !469, atomGroup: 7, atomRank: 2)
!469 = distinct !DILexicalBlock(scope: !463, file: !59, line: 159, column: 37)
!470 = !DILocation(line: 160, column: 26, scope: !469, atomGroup: 7, atomRank: 1)
!471 = !DILocation(line: 161, column: 13, scope: !469)
!472 = !DILocation(line: 164, column: 1, scope: !428, atomGroup: 8, atomRank: 1)
!473 = distinct !DISubprogram(name: "EftZap_Stop", scope: !59, file: !59, line: 167, type: !429, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !474, keyInstructions: true)
!474 = !{!475, !476, !477}
!475 = !DILocalVariable(name: "task", arg: 1, scope: !473, file: !59, line: 167, type: !431)
!476 = !DILocalVariable(name: "w", scope: !473, file: !59, line: 168, type: !446)
!477 = !DILocalVariable(name: "now", scope: !473, file: !59, line: 169, type: !32)
!478 = !DILocation(line: 0, scope: !473)
!479 = !DILocation(line: 171, column: 9, scope: !480)
!480 = distinct !DILexicalBlock(scope: !473, file: !59, line: 171, column: 9)
!481 = !DILocation(line: 171, column: 20, scope: !480, atomGroup: 2, atomRank: 2)
!482 = !DILocation(line: 171, column: 20, scope: !480, atomGroup: 2, atomRank: 1)
!483 = !DILocation(line: 172, column: 35, scope: !484)
!484 = distinct !DILexicalBlock(scope: !485, file: !59, line: 172, column: 13)
!485 = distinct !DILexicalBlock(scope: !480, file: !59, line: 171, column: 26)
!486 = !DILocation(line: 172, column: 27, scope: !484)
!487 = !DILocation(line: 172, column: 42, scope: !484, atomGroup: 4, atomRank: 2)
!488 = !DILocation(line: 172, column: 23, scope: !484, atomGroup: 4, atomRank: 1)
!489 = !DILocation(line: 173, column: 23, scope: !490)
!490 = distinct !DILexicalBlock(scope: !484, file: !59, line: 172, column: 85)
!491 = !DILocation(line: 173, column: 23, scope: !490, atomGroup: 5, atomRank: 2)
!492 = !DILocation(line: 174, column: 19, scope: !493, atomGroup: 6, atomRank: 2)
!493 = distinct !DILexicalBlock(scope: !490, file: !59, line: 174, column: 17)
!494 = !DILocation(line: 174, column: 19, scope: !493, atomGroup: 6, atomRank: 1)
!495 = !DILocation(line: 175, column: 24, scope: !496)
!496 = distinct !DILexicalBlock(scope: !497, file: !59, line: 175, column: 21)
!497 = distinct !DILexicalBlock(scope: !493, file: !59, line: 174, column: 25)
!498 = !DILocation(line: 175, column: 30, scope: !496)
!499 = !DILocation(line: 175, column: 30, scope: !496, atomGroup: 7, atomRank: 2)
!500 = !DILocation(line: 175, column: 30, scope: !496, atomGroup: 7, atomRank: 1)
!501 = !DILocation(line: 176, column: 28, scope: !502)
!502 = distinct !DILexicalBlock(scope: !503, file: !59, line: 176, column: 25)
!503 = distinct !DILexicalBlock(scope: !496, file: !59, line: 175, column: 41)
!504 = !DILocation(line: 176, column: 33, scope: !502, atomGroup: 8, atomRank: 2)
!505 = !DILocation(line: 176, column: 33, scope: !502, atomGroup: 8, atomRank: 1)
!506 = !DILocation(line: 177, column: 34, scope: !507, atomGroup: 9, atomRank: 2)
!507 = distinct !DILexicalBlock(scope: !502, file: !59, line: 176, column: 43)
!508 = !DILocation(line: 177, column: 34, scope: !507, atomGroup: 9, atomRank: 1)
!509 = !DILocation(line: 180, column: 28, scope: !510)
!510 = distinct !DILexicalBlock(scope: !503, file: !59, line: 180, column: 25)
!511 = !DILocation(line: 180, column: 38, scope: !510, atomGroup: 11, atomRank: 2)
!512 = !DILocation(line: 180, column: 38, scope: !510, atomGroup: 11, atomRank: 1)
!513 = !DILocation(line: 180, column: 38, scope: !510, atomGroup: 39, atomRank: 2)
!514 = !DILocation(line: 180, column: 38, scope: !510, atomGroup: 39, atomRank: 1)
!515 = !DILocation(line: 181, column: 34, scope: !516, atomGroup: 12, atomRank: 2)
!516 = distinct !DILexicalBlock(scope: !510, file: !59, line: 180, column: 48)
!517 = !DILocation(line: 184, column: 25, scope: !518, atomGroup: 38, atomRank: 1)
!518 = distinct !DILexicalBlock(scope: !503, file: !59, line: 184, column: 25)
!519 = !DILocation(line: 188, column: 34, scope: !520, atomGroup: 17, atomRank: 2)
!520 = distinct !DILexicalBlock(scope: !518, file: !59, line: 184, column: 30)
!521 = !DILocation(line: 189, column: 21, scope: !520)
!522 = !DILocation(line: 0, scope: !503)
!523 = !DILocation(line: 194, column: 1, scope: !473, atomGroup: 18, atomRank: 1)
!524 = distinct !DISubprogram(name: "EftZap_SetPos", scope: !59, file: !59, line: 197, type: !525, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !534, keyInstructions: true)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !431, !527}
!527 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdVec", file: !20, line: 20, baseType: !528)
!528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdVec", file: !20, line: 18, size: 128, align: 128, elements: !529)
!529 = !{!530, !531, !532, !533}
!530 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !528, file: !20, line: 19, baseType: !105, size: 32)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !528, file: !20, line: 19, baseType: !105, size: 32, offset: 32)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !528, file: !20, line: 19, baseType: !105, size: 32, offset: 64)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !528, file: !20, line: 19, baseType: !105, size: 32, offset: 96)
!534 = !{!535, !536, !537}
!535 = !DILocalVariable(name: "task", arg: 1, scope: !524, file: !59, line: 197, type: !431)
!536 = !DILocalVariable(name: "pos", arg: 2, scope: !524, file: !59, line: 197, type: !527)
!537 = !DILocalVariable(name: "w", scope: !524, file: !59, line: 198, type: !446)
!538 = !DILocation(line: 0, scope: !524)
!539 = !DILocation(line: 200, column: 9, scope: !540)
!540 = distinct !DILexicalBlock(scope: !524, file: !59, line: 200, column: 9)
!541 = !DILocation(line: 200, column: 20, scope: !540, atomGroup: 1, atomRank: 2)
!542 = !DILocation(line: 200, column: 25, scope: !540, atomGroup: 1, atomRank: 1)
!543 = !DILocation(line: 200, column: 50, scope: !540)
!544 = !DILocation(line: 200, column: 42, scope: !540)
!545 = !DILocation(line: 200, column: 57, scope: !540, atomGroup: 3, atomRank: 2)
!546 = !DILocation(line: 200, column: 38, scope: !540, atomGroup: 3, atomRank: 1)
!547 = !DILocation(line: 201, column: 19, scope: !548)
!548 = distinct !DILexicalBlock(scope: !540, file: !59, line: 200, column: 100)
!549 = !DILocation(line: 201, column: 19, scope: !548, atomGroup: 4, atomRank: 2)
!550 = !DILocation(line: 202, column: 15, scope: !551, atomGroup: 5, atomRank: 2)
!551 = distinct !DILexicalBlock(scope: !548, file: !59, line: 202, column: 13)
!552 = !DILocation(line: 202, column: 15, scope: !551, atomGroup: 5, atomRank: 1)
!553 = !DILocation(line: 203, column: 20, scope: !554)
!554 = distinct !DILexicalBlock(scope: !555, file: !59, line: 203, column: 17)
!555 = distinct !DILexicalBlock(scope: !551, file: !59, line: 202, column: 21)
!556 = !DILocation(line: 203, column: 26, scope: !554)
!557 = !DILocation(line: 203, column: 26, scope: !554, atomGroup: 6, atomRank: 2)
!558 = !DILocation(line: 203, column: 26, scope: !554, atomGroup: 6, atomRank: 1)
!559 = !DILocation(line: 204, column: 35, scope: !560)
!560 = distinct !DILexicalBlock(scope: !554, file: !59, line: 203, column: 37)
!561 = !DILocation(line: 204, column: 27, scope: !560)
!562 = !DILocation(line: 204, column: 17, scope: !560)
!563 = !DILocation(line: 205, column: 13, scope: !560)
!564 = !DILocation(line: 208, column: 1, scope: !524, atomGroup: 7, atomRank: 1)
!565 = distinct !DISubprogram(name: "EftZap_WarpPos", scope: !59, file: !59, line: 211, type: !525, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !566, keyInstructions: true)
!566 = !{!567, !568, !569}
!567 = !DILocalVariable(name: "task", arg: 1, scope: !565, file: !59, line: 211, type: !431)
!568 = !DILocalVariable(name: "pos", arg: 2, scope: !565, file: !59, line: 211, type: !527)
!569 = !DILocalVariable(name: "w", scope: !565, file: !59, line: 212, type: !446)
!570 = !DILocation(line: 0, scope: !565)
!571 = !DILocation(line: 214, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !565, file: !59, line: 214, column: 9)
!573 = !DILocation(line: 214, column: 20, scope: !572, atomGroup: 1, atomRank: 2)
!574 = !DILocation(line: 214, column: 25, scope: !572, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 214, column: 50, scope: !572)
!576 = !DILocation(line: 214, column: 42, scope: !572)
!577 = !DILocation(line: 214, column: 57, scope: !572, atomGroup: 3, atomRank: 2)
!578 = !DILocation(line: 214, column: 38, scope: !572, atomGroup: 3, atomRank: 1)
!579 = !DILocation(line: 215, column: 19, scope: !580)
!580 = distinct !DILexicalBlock(scope: !572, file: !59, line: 214, column: 100)
!581 = !DILocation(line: 215, column: 19, scope: !580, atomGroup: 4, atomRank: 2)
!582 = !DILocation(line: 216, column: 15, scope: !583, atomGroup: 5, atomRank: 2)
!583 = distinct !DILexicalBlock(scope: !580, file: !59, line: 216, column: 13)
!584 = !DILocation(line: 216, column: 15, scope: !583, atomGroup: 5, atomRank: 1)
!585 = !DILocation(line: 217, column: 20, scope: !586)
!586 = distinct !DILexicalBlock(scope: !587, file: !59, line: 217, column: 17)
!587 = distinct !DILexicalBlock(scope: !583, file: !59, line: 216, column: 21)
!588 = !DILocation(line: 217, column: 26, scope: !586)
!589 = !DILocation(line: 217, column: 26, scope: !586, atomGroup: 6, atomRank: 2)
!590 = !DILocation(line: 217, column: 26, scope: !586, atomGroup: 6, atomRank: 1)
!591 = !DILocation(line: 218, column: 35, scope: !592)
!592 = distinct !DILexicalBlock(scope: !586, file: !59, line: 217, column: 37)
!593 = !DILocation(line: 218, column: 27, scope: !592)
!594 = !DILocation(line: 218, column: 17, scope: !592)
!595 = !DILocation(line: 219, column: 13, scope: !592)
!596 = !DILocation(line: 222, column: 1, scope: !565, atomGroup: 7, atomRank: 1)
!597 = distinct !DISubprogram(name: "EftZap_SetDir", scope: !59, file: !59, line: 225, type: !525, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !598, keyInstructions: true)
!598 = !{!599, !600, !601}
!599 = !DILocalVariable(name: "task", arg: 1, scope: !597, file: !59, line: 225, type: !431)
!600 = !DILocalVariable(name: "dir", arg: 2, scope: !597, file: !59, line: 225, type: !527)
!601 = !DILocalVariable(name: "w", scope: !597, file: !59, line: 226, type: !446)
!602 = !DILocation(line: 0, scope: !597)
!603 = !DILocation(line: 228, column: 9, scope: !604)
!604 = distinct !DILexicalBlock(scope: !597, file: !59, line: 228, column: 9)
!605 = !DILocation(line: 228, column: 20, scope: !604, atomGroup: 1, atomRank: 2)
!606 = !DILocation(line: 228, column: 25, scope: !604, atomGroup: 1, atomRank: 1)
!607 = !DILocation(line: 228, column: 50, scope: !604)
!608 = !DILocation(line: 228, column: 42, scope: !604)
!609 = !DILocation(line: 228, column: 57, scope: !604, atomGroup: 3, atomRank: 2)
!610 = !DILocation(line: 228, column: 38, scope: !604, atomGroup: 3, atomRank: 1)
!611 = !DILocation(line: 229, column: 19, scope: !612)
!612 = distinct !DILexicalBlock(scope: !604, file: !59, line: 228, column: 100)
!613 = !DILocation(line: 229, column: 19, scope: !612, atomGroup: 4, atomRank: 2)
!614 = !DILocation(line: 230, column: 15, scope: !615, atomGroup: 5, atomRank: 2)
!615 = distinct !DILexicalBlock(scope: !612, file: !59, line: 230, column: 13)
!616 = !DILocation(line: 230, column: 15, scope: !615, atomGroup: 5, atomRank: 1)
!617 = !DILocation(line: 231, column: 20, scope: !618)
!618 = distinct !DILexicalBlock(scope: !619, file: !59, line: 231, column: 17)
!619 = distinct !DILexicalBlock(scope: !615, file: !59, line: 230, column: 21)
!620 = !DILocation(line: 231, column: 26, scope: !618)
!621 = !DILocation(line: 231, column: 26, scope: !618, atomGroup: 6, atomRank: 2)
!622 = !DILocation(line: 231, column: 26, scope: !618, atomGroup: 6, atomRank: 1)
!623 = !DILocation(line: 232, column: 35, scope: !624)
!624 = distinct !DILexicalBlock(scope: !618, file: !59, line: 231, column: 37)
!625 = !DILocation(line: 232, column: 27, scope: !624)
!626 = !DILocation(line: 232, column: 17, scope: !624)
!627 = !DILocation(line: 233, column: 13, scope: !624)
!628 = !DILocation(line: 236, column: 1, scope: !597, atomGroup: 7, atomRank: 1)
!629 = distinct !DISubprogram(name: "EftZap_SetSize", scope: !59, file: !59, line: 239, type: !630, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !632, keyInstructions: true)
!630 = !DISubroutineType(types: !631)
!631 = !{null, !431, !105}
!632 = !{!633, !634, !635}
!633 = !DILocalVariable(name: "task", arg: 1, scope: !629, file: !59, line: 239, type: !431)
!634 = !DILocalVariable(name: "size", arg: 2, scope: !629, file: !59, line: 239, type: !105)
!635 = !DILocalVariable(name: "w", scope: !629, file: !59, line: 240, type: !446)
!636 = !DILocation(line: 0, scope: !629)
!637 = !DILocation(line: 242, column: 9, scope: !638)
!638 = distinct !DILexicalBlock(scope: !629, file: !59, line: 242, column: 9)
!639 = !DILocation(line: 242, column: 20, scope: !638, atomGroup: 1, atomRank: 2)
!640 = !DILocation(line: 242, column: 25, scope: !638, atomGroup: 1, atomRank: 1)
!641 = !DILocation(line: 242, column: 50, scope: !638)
!642 = !DILocation(line: 242, column: 42, scope: !638)
!643 = !DILocation(line: 242, column: 57, scope: !638, atomGroup: 3, atomRank: 2)
!644 = !DILocation(line: 242, column: 38, scope: !638, atomGroup: 3, atomRank: 1)
!645 = !DILocation(line: 243, column: 19, scope: !646)
!646 = distinct !DILexicalBlock(scope: !638, file: !59, line: 242, column: 100)
!647 = !DILocation(line: 243, column: 19, scope: !646, atomGroup: 4, atomRank: 2)
!648 = !DILocation(line: 244, column: 15, scope: !649, atomGroup: 5, atomRank: 2)
!649 = distinct !DILexicalBlock(scope: !646, file: !59, line: 244, column: 13)
!650 = !DILocation(line: 244, column: 15, scope: !649, atomGroup: 5, atomRank: 1)
!651 = !DILocation(line: 245, column: 20, scope: !652)
!652 = distinct !DILexicalBlock(scope: !653, file: !59, line: 245, column: 17)
!653 = distinct !DILexicalBlock(scope: !649, file: !59, line: 244, column: 21)
!654 = !DILocation(line: 245, column: 26, scope: !652)
!655 = !DILocation(line: 245, column: 26, scope: !652, atomGroup: 6, atomRank: 2)
!656 = !DILocation(line: 245, column: 26, scope: !652, atomGroup: 6, atomRank: 1)
!657 = !DILocation(line: 246, column: 24, scope: !658)
!658 = distinct !DILexicalBlock(scope: !652, file: !59, line: 245, column: 37)
!659 = !DILocation(line: 246, column: 29, scope: !658, atomGroup: 7, atomRank: 1)
!660 = !DILocation(line: 247, column: 13, scope: !658)
!661 = !DILocation(line: 250, column: 1, scope: !629, atomGroup: 8, atomRank: 1)
!662 = distinct !DISubprogram(name: "EftZap_SetRate", scope: !59, file: !59, line: 253, type: !630, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !663, keyInstructions: true)
!663 = !{!664, !665, !666}
!664 = !DILocalVariable(name: "task", arg: 1, scope: !662, file: !59, line: 253, type: !431)
!665 = !DILocalVariable(name: "rate", arg: 2, scope: !662, file: !59, line: 253, type: !105)
!666 = !DILocalVariable(name: "w", scope: !662, file: !59, line: 254, type: !446)
!667 = !DILocation(line: 0, scope: !662)
!668 = !DILocation(line: 256, column: 9, scope: !669)
!669 = distinct !DILexicalBlock(scope: !662, file: !59, line: 256, column: 9)
!670 = !DILocation(line: 256, column: 20, scope: !669, atomGroup: 1, atomRank: 2)
!671 = !DILocation(line: 256, column: 25, scope: !669, atomGroup: 1, atomRank: 1)
!672 = !DILocation(line: 256, column: 50, scope: !669)
!673 = !DILocation(line: 256, column: 42, scope: !669)
!674 = !DILocation(line: 256, column: 57, scope: !669, atomGroup: 3, atomRank: 2)
!675 = !DILocation(line: 256, column: 38, scope: !669, atomGroup: 3, atomRank: 1)
!676 = !DILocation(line: 257, column: 19, scope: !677)
!677 = distinct !DILexicalBlock(scope: !669, file: !59, line: 256, column: 100)
!678 = !DILocation(line: 257, column: 19, scope: !677, atomGroup: 4, atomRank: 2)
!679 = !DILocation(line: 258, column: 15, scope: !680, atomGroup: 5, atomRank: 2)
!680 = distinct !DILexicalBlock(scope: !677, file: !59, line: 258, column: 13)
!681 = !DILocation(line: 258, column: 15, scope: !680, atomGroup: 5, atomRank: 1)
!682 = !DILocation(line: 259, column: 20, scope: !683)
!683 = distinct !DILexicalBlock(scope: !684, file: !59, line: 259, column: 17)
!684 = distinct !DILexicalBlock(scope: !680, file: !59, line: 258, column: 21)
!685 = !DILocation(line: 259, column: 26, scope: !683)
!686 = !DILocation(line: 259, column: 26, scope: !683, atomGroup: 6, atomRank: 2)
!687 = !DILocation(line: 259, column: 26, scope: !683, atomGroup: 6, atomRank: 1)
!688 = !DILocation(line: 260, column: 24, scope: !689)
!689 = distinct !DILexicalBlock(scope: !683, file: !59, line: 259, column: 37)
!690 = !DILocation(line: 260, column: 29, scope: !689, atomGroup: 7, atomRank: 1)
!691 = !DILocation(line: 261, column: 38, scope: !689, atomGroup: 8, atomRank: 2)
!692 = !DILocation(line: 261, column: 20, scope: !689)
!693 = !DILocation(line: 261, column: 31, scope: !689, atomGroup: 8, atomRank: 1)
!694 = !DILocation(line: 262, column: 13, scope: !689)
!695 = !DILocation(line: 265, column: 1, scope: !662, atomGroup: 9, atomRank: 1)
!696 = distinct !DISubprogram(name: "EftZap_SetTex", scope: !59, file: !59, line: 268, type: !697, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !700, keyInstructions: true)
!697 = !DISubroutineType(types: !698)
!698 = !{!32, !431, !699, !32, !32}
!699 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!700 = !{!701, !702, !703, !704, !705}
!701 = !DILocalVariable(name: "task", arg: 1, scope: !696, file: !59, line: 268, type: !431)
!702 = !DILocalVariable(name: "tex", arg: 2, scope: !696, file: !59, line: 268, type: !699)
!703 = !DILocalVariable(name: "a", arg: 3, scope: !696, file: !59, line: 268, type: !32)
!704 = !DILocalVariable(name: "b", arg: 4, scope: !696, file: !59, line: 268, type: !32)
!705 = !DILocalVariable(name: "w", scope: !696, file: !59, line: 269, type: !446)
!706 = !DILocation(line: 0, scope: !696)
!707 = !DILocation(line: 271, column: 9, scope: !708)
!708 = distinct !DILexicalBlock(scope: !696, file: !59, line: 271, column: 9)
!709 = !DILocation(line: 271, column: 20, scope: !708, atomGroup: 1, atomRank: 2)
!710 = !DILocation(line: 271, column: 25, scope: !708, atomGroup: 1, atomRank: 1)
!711 = !DILocation(line: 271, column: 50, scope: !708)
!712 = !DILocation(line: 271, column: 42, scope: !708)
!713 = !DILocation(line: 271, column: 57, scope: !708, atomGroup: 3, atomRank: 2)
!714 = !DILocation(line: 271, column: 38, scope: !708, atomGroup: 3, atomRank: 1)
!715 = !DILocation(line: 272, column: 19, scope: !716)
!716 = distinct !DILexicalBlock(scope: !708, file: !59, line: 271, column: 100)
!717 = !DILocation(line: 272, column: 19, scope: !716, atomGroup: 4, atomRank: 2)
!718 = !DILocation(line: 273, column: 15, scope: !719, atomGroup: 5, atomRank: 2)
!719 = distinct !DILexicalBlock(scope: !716, file: !59, line: 273, column: 13)
!720 = !DILocation(line: 273, column: 15, scope: !719, atomGroup: 5, atomRank: 1)
!721 = !DILocation(line: 274, column: 20, scope: !722)
!722 = distinct !DILexicalBlock(scope: !723, file: !59, line: 274, column: 17)
!723 = distinct !DILexicalBlock(scope: !719, file: !59, line: 273, column: 21)
!724 = !DILocation(line: 274, column: 26, scope: !722)
!725 = !DILocation(line: 274, column: 26, scope: !722, atomGroup: 6, atomRank: 2)
!726 = !DILocation(line: 274, column: 26, scope: !722, atomGroup: 6, atomRank: 1)
!727 = !DILocation(line: 275, column: 30, scope: !728, atomGroup: 7, atomRank: 2)
!728 = distinct !DILexicalBlock(scope: !722, file: !59, line: 274, column: 37)
!729 = !DILocation(line: 275, column: 24, scope: !728)
!730 = !DILocation(line: 275, column: 28, scope: !728, atomGroup: 7, atomRank: 1)
!731 = !DILocation(line: 276, column: 35, scope: !728)
!732 = !DILocation(line: 0, scope: !337, inlinedAt: !733)
!733 = distinct !DILocation(line: 276, column: 17, scope: !728)
!734 = !DILocation(line: 120, column: 11, scope: !348, inlinedAt: !733, atomGroup: 1, atomRank: 2)
!735 = !DILocation(line: 120, column: 11, scope: !348, inlinedAt: !733, atomGroup: 1, atomRank: 1)
!736 = !DILocation(line: 0, scope: !348, inlinedAt: !733)
!737 = !DILocation(line: 125, column: 8, scope: !337, inlinedAt: !733)
!738 = !DILocation(line: 125, column: 21, scope: !337, inlinedAt: !733)
!739 = !DILocation(line: 125, column: 21, scope: !337, inlinedAt: !733, atomGroup: 4, atomRank: 1)
!740 = !DILocation(line: 126, column: 5, scope: !337, inlinedAt: !733)
!741 = !DILocation(line: 126, column: 21, scope: !337, inlinedAt: !733)
!742 = !DILocation(line: 126, column: 21, scope: !337, inlinedAt: !733, atomGroup: 5, atomRank: 1)
!743 = !DILocation(line: 277, column: 13, scope: !728)
!744 = !DILocation(line: 280, column: 1, scope: !696, atomGroup: 8, atomRank: 1)
!745 = distinct !DISubprogram(name: "EftZap_SetDelay", scope: !59, file: !59, line: 283, type: !746, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !748, keyInstructions: true)
!746 = !DISubroutineType(types: !747)
!747 = !{null, !431, !32}
!748 = !{!749, !750, !751}
!749 = !DILocalVariable(name: "task", arg: 1, scope: !745, file: !59, line: 283, type: !431)
!750 = !DILocalVariable(name: "frames", arg: 2, scope: !745, file: !59, line: 283, type: !32)
!751 = !DILocalVariable(name: "w", scope: !745, file: !59, line: 284, type: !446)
!752 = !DILocation(line: 0, scope: !745)
!753 = !DILocation(line: 286, column: 9, scope: !754)
!754 = distinct !DILexicalBlock(scope: !745, file: !59, line: 286, column: 9)
!755 = !DILocation(line: 286, column: 20, scope: !754, atomGroup: 1, atomRank: 2)
!756 = !DILocation(line: 286, column: 25, scope: !754, atomGroup: 1, atomRank: 1)
!757 = !DILocation(line: 286, column: 50, scope: !754)
!758 = !DILocation(line: 286, column: 42, scope: !754)
!759 = !DILocation(line: 286, column: 57, scope: !754, atomGroup: 3, atomRank: 2)
!760 = !DILocation(line: 286, column: 38, scope: !754, atomGroup: 3, atomRank: 1)
!761 = !DILocation(line: 287, column: 19, scope: !762)
!762 = distinct !DILexicalBlock(scope: !754, file: !59, line: 286, column: 100)
!763 = !DILocation(line: 287, column: 19, scope: !762, atomGroup: 4, atomRank: 2)
!764 = !DILocation(line: 288, column: 15, scope: !765, atomGroup: 5, atomRank: 2)
!765 = distinct !DILexicalBlock(scope: !762, file: !59, line: 288, column: 13)
!766 = !DILocation(line: 288, column: 15, scope: !765, atomGroup: 5, atomRank: 1)
!767 = !DILocation(line: 289, column: 20, scope: !768)
!768 = distinct !DILexicalBlock(scope: !769, file: !59, line: 289, column: 17)
!769 = distinct !DILexicalBlock(scope: !765, file: !59, line: 288, column: 21)
!770 = !DILocation(line: 289, column: 26, scope: !768)
!771 = !DILocation(line: 289, column: 26, scope: !768, atomGroup: 6, atomRank: 2)
!772 = !DILocation(line: 289, column: 26, scope: !768, atomGroup: 6, atomRank: 1)
!773 = !DILocation(line: 290, column: 28, scope: !774, atomGroup: 7, atomRank: 2)
!774 = distinct !DILexicalBlock(scope: !768, file: !59, line: 289, column: 37)
!775 = !DILocation(line: 290, column: 20, scope: !774)
!776 = !DILocation(line: 290, column: 26, scope: !774, atomGroup: 7, atomRank: 1)
!777 = !DILocation(line: 291, column: 13, scope: !774)
!778 = !DILocation(line: 294, column: 1, scope: !745, atomGroup: 8, atomRank: 1)
!779 = distinct !DISubprogram(name: "EftZap_SetFadeDelay", scope: !59, file: !59, line: 297, type: !746, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !780, keyInstructions: true)
!780 = !{!781, !782, !783}
!781 = !DILocalVariable(name: "task", arg: 1, scope: !779, file: !59, line: 297, type: !431)
!782 = !DILocalVariable(name: "frames", arg: 2, scope: !779, file: !59, line: 297, type: !32)
!783 = !DILocalVariable(name: "w", scope: !779, file: !59, line: 298, type: !446)
!784 = !DILocation(line: 0, scope: !779)
!785 = !DILocation(line: 300, column: 9, scope: !786)
!786 = distinct !DILexicalBlock(scope: !779, file: !59, line: 300, column: 9)
!787 = !DILocation(line: 300, column: 20, scope: !786, atomGroup: 1, atomRank: 2)
!788 = !DILocation(line: 300, column: 25, scope: !786, atomGroup: 1, atomRank: 1)
!789 = !DILocation(line: 300, column: 50, scope: !786)
!790 = !DILocation(line: 300, column: 42, scope: !786)
!791 = !DILocation(line: 300, column: 57, scope: !786, atomGroup: 3, atomRank: 2)
!792 = !DILocation(line: 300, column: 38, scope: !786, atomGroup: 3, atomRank: 1)
!793 = !DILocation(line: 301, column: 19, scope: !794)
!794 = distinct !DILexicalBlock(scope: !786, file: !59, line: 300, column: 100)
!795 = !DILocation(line: 301, column: 19, scope: !794, atomGroup: 4, atomRank: 2)
!796 = !DILocation(line: 302, column: 15, scope: !797, atomGroup: 5, atomRank: 2)
!797 = distinct !DILexicalBlock(scope: !794, file: !59, line: 302, column: 13)
!798 = !DILocation(line: 302, column: 15, scope: !797, atomGroup: 5, atomRank: 1)
!799 = !DILocation(line: 303, column: 20, scope: !800)
!800 = distinct !DILexicalBlock(scope: !801, file: !59, line: 303, column: 17)
!801 = distinct !DILexicalBlock(scope: !797, file: !59, line: 302, column: 21)
!802 = !DILocation(line: 303, column: 26, scope: !800)
!803 = !DILocation(line: 303, column: 26, scope: !800, atomGroup: 6, atomRank: 2)
!804 = !DILocation(line: 303, column: 26, scope: !800, atomGroup: 6, atomRank: 1)
!805 = !DILocation(line: 304, column: 32, scope: !806, atomGroup: 7, atomRank: 2)
!806 = distinct !DILexicalBlock(scope: !800, file: !59, line: 303, column: 37)
!807 = !DILocation(line: 304, column: 20, scope: !806)
!808 = !DILocation(line: 304, column: 30, scope: !806, atomGroup: 7, atomRank: 1)
!809 = !DILocation(line: 305, column: 13, scope: !806)
!810 = !DILocation(line: 308, column: 1, scope: !779, atomGroup: 8, atomRank: 1)
!811 = distinct !DISubprogram(name: "EftZap_SetFadeTime", scope: !59, file: !59, line: 311, type: !746, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !812, keyInstructions: true)
!812 = !{!813, !814, !815}
!813 = !DILocalVariable(name: "task", arg: 1, scope: !811, file: !59, line: 311, type: !431)
!814 = !DILocalVariable(name: "frames", arg: 2, scope: !811, file: !59, line: 311, type: !32)
!815 = !DILocalVariable(name: "w", scope: !811, file: !59, line: 312, type: !446)
!816 = !DILocation(line: 0, scope: !811)
!817 = !DILocation(line: 314, column: 9, scope: !818)
!818 = distinct !DILexicalBlock(scope: !811, file: !59, line: 314, column: 9)
!819 = !DILocation(line: 314, column: 20, scope: !818, atomGroup: 1, atomRank: 2)
!820 = !DILocation(line: 314, column: 25, scope: !818, atomGroup: 1, atomRank: 1)
!821 = !DILocation(line: 314, column: 50, scope: !818)
!822 = !DILocation(line: 314, column: 42, scope: !818)
!823 = !DILocation(line: 314, column: 57, scope: !818, atomGroup: 3, atomRank: 2)
!824 = !DILocation(line: 314, column: 38, scope: !818, atomGroup: 3, atomRank: 1)
!825 = !DILocation(line: 315, column: 19, scope: !826)
!826 = distinct !DILexicalBlock(scope: !818, file: !59, line: 314, column: 100)
!827 = !DILocation(line: 315, column: 19, scope: !826, atomGroup: 4, atomRank: 2)
!828 = !DILocation(line: 316, column: 15, scope: !829, atomGroup: 5, atomRank: 2)
!829 = distinct !DILexicalBlock(scope: !826, file: !59, line: 316, column: 13)
!830 = !DILocation(line: 316, column: 15, scope: !829, atomGroup: 5, atomRank: 1)
!831 = !DILocation(line: 317, column: 20, scope: !832)
!832 = distinct !DILexicalBlock(scope: !833, file: !59, line: 317, column: 17)
!833 = distinct !DILexicalBlock(scope: !829, file: !59, line: 316, column: 21)
!834 = !DILocation(line: 317, column: 26, scope: !832)
!835 = !DILocation(line: 317, column: 26, scope: !832, atomGroup: 6, atomRank: 2)
!836 = !DILocation(line: 317, column: 26, scope: !832, atomGroup: 6, atomRank: 1)
!837 = !DILocation(line: 318, column: 27, scope: !838, atomGroup: 7, atomRank: 2)
!838 = distinct !DILexicalBlock(scope: !832, file: !59, line: 317, column: 37)
!839 = !DILocation(line: 318, column: 20, scope: !838)
!840 = !DILocation(line: 318, column: 25, scope: !838, atomGroup: 7, atomRank: 1)
!841 = !DILocation(line: 319, column: 20, scope: !838)
!842 = !DILocation(line: 319, column: 29, scope: !838, atomGroup: 8, atomRank: 1)
!843 = !DILocation(line: 320, column: 13, scope: !838)
!844 = !DILocation(line: 323, column: 1, scope: !811, atomGroup: 9, atomRank: 1)
!845 = distinct !DISubprogram(name: "EftZap_SetFlag20000", scope: !59, file: !59, line: 326, type: !846, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !848, keyInstructions: true)
!846 = !DISubroutineType(types: !847)
!847 = !{!32, !431}
!848 = !{!849, !850}
!849 = !DILocalVariable(name: "task", arg: 1, scope: !845, file: !59, line: 326, type: !431)
!850 = !DILocalVariable(name: "w", scope: !845, file: !59, line: 327, type: !446)
!851 = !DILocation(line: 0, scope: !845)
!852 = !DILocation(line: 329, column: 9, scope: !853)
!853 = distinct !DILexicalBlock(scope: !845, file: !59, line: 329, column: 9)
!854 = !DILocation(line: 329, column: 20, scope: !853, atomGroup: 1, atomRank: 2)
!855 = !DILocation(line: 329, column: 20, scope: !853, atomGroup: 1, atomRank: 1)
!856 = !DILocation(line: 335, column: 19, scope: !857)
!857 = distinct !DILexicalBlock(scope: !845, file: !59, line: 335, column: 9)
!858 = !DILocation(line: 335, column: 11, scope: !857)
!859 = !DILocation(line: 335, column: 26, scope: !857, atomGroup: 5, atomRank: 2)
!860 = !DILocation(line: 335, column: 9, scope: !857, atomGroup: 5, atomRank: 1)
!861 = !DILocation(line: 338, column: 15, scope: !845)
!862 = !DILocation(line: 338, column: 15, scope: !845, atomGroup: 7, atomRank: 2)
!863 = !DILocation(line: 339, column: 11, scope: !864, atomGroup: 8, atomRank: 2)
!864 = distinct !DILexicalBlock(scope: !845, file: !59, line: 339, column: 9)
!865 = !DILocation(line: 339, column: 11, scope: !864, atomGroup: 8, atomRank: 1)
!866 = !DILocation(line: 342, column: 12, scope: !867)
!867 = distinct !DILexicalBlock(scope: !845, file: !59, line: 342, column: 9)
!868 = !DILocation(line: 342, column: 18, scope: !867)
!869 = !DILocation(line: 342, column: 18, scope: !867, atomGroup: 10, atomRank: 2)
!870 = !DILocation(line: 342, column: 18, scope: !867, atomGroup: 10, atomRank: 1)
!871 = !DILocation(line: 343, column: 18, scope: !872, atomGroup: 11, atomRank: 2)
!872 = distinct !DILexicalBlock(scope: !867, file: !59, line: 342, column: 29)
!873 = !DILocation(line: 343, column: 18, scope: !872, atomGroup: 11, atomRank: 1)
!874 = !DILocation(line: 344, column: 9, scope: !872, atomGroup: 12, atomRank: 1)
!875 = !DILocation(line: 347, column: 1, scope: !845, atomGroup: 14, atomRank: 1)
!876 = distinct !DISubprogram(name: "EftZap_SetUnk40", scope: !59, file: !59, line: 350, type: !877, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !879, keyInstructions: true)
!877 = !DISubroutineType(types: !878)
!878 = !{!32, !431, !32}
!879 = !{!880, !881, !882}
!880 = !DILocalVariable(name: "task", arg: 1, scope: !876, file: !59, line: 350, type: !431)
!881 = !DILocalVariable(name: "value", arg: 2, scope: !876, file: !59, line: 350, type: !32)
!882 = !DILocalVariable(name: "w", scope: !876, file: !59, line: 351, type: !446)
!883 = !DILocation(line: 0, scope: !876)
!884 = !DILocation(line: 353, column: 9, scope: !885)
!885 = distinct !DILexicalBlock(scope: !876, file: !59, line: 353, column: 9)
!886 = !DILocation(line: 353, column: 20, scope: !885, atomGroup: 1, atomRank: 2)
!887 = !DILocation(line: 353, column: 20, scope: !885, atomGroup: 1, atomRank: 1)
!888 = !DILocation(line: 359, column: 19, scope: !889)
!889 = distinct !DILexicalBlock(scope: !876, file: !59, line: 359, column: 9)
!890 = !DILocation(line: 359, column: 11, scope: !889)
!891 = !DILocation(line: 359, column: 26, scope: !889, atomGroup: 5, atomRank: 2)
!892 = !DILocation(line: 359, column: 9, scope: !889, atomGroup: 5, atomRank: 1)
!893 = !DILocation(line: 362, column: 15, scope: !876)
!894 = !DILocation(line: 362, column: 15, scope: !876, atomGroup: 7, atomRank: 2)
!895 = !DILocation(line: 363, column: 11, scope: !896, atomGroup: 8, atomRank: 2)
!896 = distinct !DILexicalBlock(scope: !876, file: !59, line: 363, column: 9)
!897 = !DILocation(line: 363, column: 11, scope: !896, atomGroup: 8, atomRank: 1)
!898 = !DILocation(line: 366, column: 12, scope: !899)
!899 = distinct !DILexicalBlock(scope: !876, file: !59, line: 366, column: 9)
!900 = !DILocation(line: 366, column: 18, scope: !899)
!901 = !DILocation(line: 366, column: 18, scope: !899, atomGroup: 10, atomRank: 2)
!902 = !DILocation(line: 366, column: 18, scope: !899, atomGroup: 10, atomRank: 1)
!903 = !DILocation(line: 367, column: 24, scope: !904, atomGroup: 11, atomRank: 2)
!904 = distinct !DILexicalBlock(scope: !899, file: !59, line: 366, column: 29)
!905 = !DILocation(line: 367, column: 16, scope: !904)
!906 = !DILocation(line: 367, column: 22, scope: !904, atomGroup: 11, atomRank: 1)
!907 = !DILocation(line: 368, column: 9, scope: !904, atomGroup: 12, atomRank: 1)
!908 = !DILocation(line: 371, column: 1, scope: !876, atomGroup: 14, atomRank: 1)
!909 = distinct !DISubprogram(name: "EftZap_IsAlive", scope: !59, file: !59, line: 374, type: !846, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !910, keyInstructions: true)
!910 = !{!911, !912}
!911 = !DILocalVariable(name: "task", arg: 1, scope: !909, file: !59, line: 374, type: !431)
!912 = !DILocalVariable(name: "w", scope: !909, file: !59, line: 375, type: !446)
!913 = !DILocation(line: 0, scope: !909)
!914 = !DILocation(line: 377, column: 9, scope: !915)
!915 = distinct !DILexicalBlock(scope: !909, file: !59, line: 377, column: 9)
!916 = !DILocation(line: 377, column: 20, scope: !915, atomGroup: 1, atomRank: 2)
!917 = !DILocation(line: 377, column: 20, scope: !915, atomGroup: 1, atomRank: 1)
!918 = !DILocation(line: 383, column: 19, scope: !919)
!919 = distinct !DILexicalBlock(scope: !909, file: !59, line: 383, column: 9)
!920 = !DILocation(line: 383, column: 11, scope: !919)
!921 = !DILocation(line: 383, column: 26, scope: !919, atomGroup: 5, atomRank: 2)
!922 = !DILocation(line: 383, column: 9, scope: !919, atomGroup: 5, atomRank: 1)
!923 = !DILocation(line: 386, column: 15, scope: !909)
!924 = !DILocation(line: 386, column: 15, scope: !909, atomGroup: 7, atomRank: 2)
!925 = !DILocation(line: 387, column: 11, scope: !926, atomGroup: 8, atomRank: 2)
!926 = distinct !DILexicalBlock(scope: !909, file: !59, line: 387, column: 9)
!927 = !DILocation(line: 387, column: 11, scope: !926, atomGroup: 8, atomRank: 1)
!928 = !DILocation(line: 390, column: 12, scope: !929)
!929 = distinct !DILexicalBlock(scope: !909, file: !59, line: 390, column: 9)
!930 = !DILocation(line: 390, column: 18, scope: !929)
!931 = !DILocation(line: 394, column: 1, scope: !909, atomGroup: 13, atomRank: 1)
!932 = distinct !DISubprogram(name: "EftShock_Init", scope: !59, file: !59, line: 399, type: !933, scopeLine: 399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !936, keyInstructions: true)
!933 = !DISubroutineType(types: !934)
!934 = !{null, !431, !935}
!935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!936 = !{!937, !938, !939}
!937 = !DILocalVariable(name: "task", arg: 1, scope: !932, file: !59, line: 399, type: !431)
!938 = !DILocalVariable(name: "arg", arg: 2, scope: !932, file: !59, line: 399, type: !935)
!939 = !DILocalVariable(name: "w", scope: !932, file: !59, line: 400, type: !940)
!940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !941, size: 32)
!941 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShock", file: !20, line: 219, baseType: !942)
!942 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShock", file: !20, line: 211, size: 384, elements: !943)
!943 = !{!944, !945, !946, !948, !949, !952, !953}
!944 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !942, file: !20, line: 212, baseType: !8, size: 128)
!945 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !942, file: !20, line: 213, baseType: !32, size: 32, offset: 128)
!946 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !942, file: !20, line: 214, baseType: !947, size: 64, offset: 160)
!947 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !74)
!948 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !942, file: !20, line: 215, baseType: !32, size: 32, offset: 224)
!949 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !942, file: !20, line: 216, baseType: !950, size: 16, offset: 256)
!950 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !951)
!951 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !942, file: !20, line: 217, baseType: !950, size: 16, offset: 272)
!953 = !DIDerivedType(tag: DW_TAG_member, name: "pad24", scope: !942, file: !20, line: 218, baseType: !160, size: 96, offset: 288)
!954 = !DILocation(line: 0, scope: !932)
!955 = !DILocation(line: 400, column: 41, scope: !932)
!956 = !DILocation(line: 400, column: 41, scope: !932, atomGroup: 1, atomRank: 2)
!957 = !DILocation(line: 402, column: 12, scope: !932)
!958 = !DILocation(line: 402, column: 5, scope: !932)
!959 = !DILocation(line: 403, column: 16, scope: !932, atomGroup: 2, atomRank: 2)
!960 = !DILocation(line: 403, column: 8, scope: !932)
!961 = !DILocation(line: 403, column: 14, scope: !932, atomGroup: 2, atomRank: 1)
!962 = !DILocation(line: 404, column: 40, scope: !932, atomGroup: 3, atomRank: 2)
!963 = !DILocation(line: 404, column: 32, scope: !932, atomGroup: 3, atomRank: 1)
!964 = !DILocation(line: 404, column: 74, scope: !932)
!965 = !DILocation(line: 404, column: 76, scope: !932, atomGroup: 4, atomRank: 2)
!966 = !DILocation(line: 404, column: 55, scope: !932, atomGroup: 4, atomRank: 1)
!967 = !DILocation(line: 404, column: 106, scope: !932)
!968 = !DILocation(line: 404, column: 55, scope: !932)
!969 = !DILocation(line: 404, column: 32, scope: !932)
!970 = !DILocation(line: 404, column: 5, scope: !932)
!971 = !DILocation(line: 405, column: 8, scope: !932)
!972 = !DILocation(line: 405, column: 14, scope: !932, atomGroup: 5, atomRank: 1)
!973 = !DILocation(line: 406, column: 1, scope: !932, atomGroup: 6, atomRank: 1)
!974 = !DISubprogram(name: "memset", scope: !59, file: !59, line: 30, type: !975, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!975 = !DISubroutineType(types: !976)
!976 = !{!408, !408, !32, !124}
!977 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !59, file: !59, line: 35, type: !978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!978 = !DISubroutineType(types: !979)
!979 = !{null, !408, !32}
!980 = distinct !DISubprogram(name: "EftShock_Term", scope: !59, file: !59, line: 409, type: !429, scopeLine: 409, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !981, keyInstructions: true)
!981 = !{!982, !983}
!982 = !DILocalVariable(name: "task", arg: 1, scope: !980, file: !59, line: 409, type: !431)
!983 = !DILocalVariable(name: "w", scope: !980, file: !59, line: 410, type: !940)
!984 = !DILocation(line: 0, scope: !980)
!985 = !DILocation(line: 410, column: 41, scope: !980)
!986 = !DILocation(line: 410, column: 41, scope: !980, atomGroup: 1, atomRank: 2)
!987 = !DILocation(line: 412, column: 12, scope: !988)
!988 = distinct !DILexicalBlock(scope: !980, file: !59, line: 412, column: 9)
!989 = !DILocation(line: 412, column: 9, scope: !988)
!990 = !DILocation(line: 412, column: 20, scope: !988, atomGroup: 2, atomRank: 2)
!991 = !DILocation(line: 412, column: 20, scope: !988, atomGroup: 2, atomRank: 1)
!992 = !DILocation(line: 413, column: 26, scope: !993)
!993 = distinct !DILexicalBlock(scope: !988, file: !59, line: 412, column: 26)
!994 = !DILocation(line: 413, column: 9, scope: !993)
!995 = !DILocation(line: 414, column: 20, scope: !993, atomGroup: 3, atomRank: 1)
!996 = !DILocation(line: 415, column: 5, scope: !993)
!997 = !DILocation(line: 416, column: 9, scope: !998)
!998 = distinct !DILexicalBlock(scope: !980, file: !59, line: 416, column: 9)
!999 = !DILocation(line: 416, column: 20, scope: !998, atomGroup: 4, atomRank: 2)
!1000 = !DILocation(line: 416, column: 20, scope: !998, atomGroup: 4, atomRank: 1)
!1001 = !DILocation(line: 417, column: 26, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !998, file: !59, line: 416, column: 26)
!1003 = !DILocation(line: 417, column: 9, scope: !1002)
!1004 = !DILocation(line: 418, column: 20, scope: !1002, atomGroup: 5, atomRank: 1)
!1005 = !DILocation(line: 419, column: 5, scope: !1002)
!1006 = !DILocation(line: 420, column: 8, scope: !980)
!1007 = !DILocation(line: 420, column: 14, scope: !980, atomGroup: 6, atomRank: 1)
!1008 = !DILocation(line: 421, column: 1, scope: !980, atomGroup: 7, atomRank: 1)
!1009 = !DISubprogram(name: "EftAnimPart_Kill", scope: !59, file: !59, line: 52, type: !1010, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1010 = !DISubroutineType(types: !1011)
!1011 = !{!32, !408}
!1012 = distinct !DISubprogram(name: "EftShock_Update", scope: !59, file: !59, line: 425, type: !429, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1013, keyInstructions: true)
!1013 = !{!1014, !1015, !1016, !1017, !1019, !1020, !1021, !1039}
!1014 = !DILocalVariable(name: "task", arg: 1, scope: !1012, file: !59, line: 425, type: !431)
!1015 = !DILocalVariable(name: "w", scope: !1012, file: !59, line: 426, type: !940)
!1016 = !DILocalVariable(name: "res", scope: !1012, file: !59, line: 427, type: !24)
!1017 = !DILocalVariable(name: "objId", scope: !1012, file: !59, line: 428, type: !1018)
!1018 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!1019 = !DILocalVariable(name: "alive", scope: !1012, file: !59, line: 429, type: !32)
!1020 = !DILocalVariable(name: "i", scope: !1012, file: !59, line: 430, type: !32)
!1021 = !DILocalVariable(name: "arg", scope: !1022, file: !59, line: 439, type: !1026)
!1022 = distinct !DILexicalBlock(scope: !1023, file: !59, line: 438, column: 30)
!1023 = distinct !DILexicalBlock(scope: !1024, file: !59, line: 438, column: 13)
!1024 = distinct !DILexicalBlock(scope: !1025, file: !59, line: 432, column: 47)
!1025 = distinct !DILexicalBlock(scope: !1012, file: !59, line: 432, column: 9)
!1026 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAdAnimPartArg", file: !59, line: 24, baseType: !1027)
!1027 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAdAnimPartArg", file: !59, line: 13, size: 512, elements: !1028)
!1028 = !{!1029, !1030, !1031, !1032, !1033, !1034, !1035, !1036, !1037, !1038}
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !1027, file: !59, line: 14, baseType: !32, size: 32)
!1030 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1027, file: !59, line: 15, baseType: !32, size: 32, offset: 32)
!1031 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1027, file: !59, line: 16, baseType: !105, size: 32, offset: 64)
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !1027, file: !59, line: 17, baseType: !32, size: 32, offset: 96)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1027, file: !59, line: 18, baseType: !527, size: 128, align: 128, offset: 128)
!1034 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1027, file: !59, line: 19, baseType: !527, size: 128, align: 128, offset: 256)
!1035 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1027, file: !59, line: 20, baseType: !105, size: 32, offset: 384)
!1036 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !1027, file: !59, line: 21, baseType: !6, size: 32, offset: 416)
!1037 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !1027, file: !59, line: 22, baseType: !6, size: 32, offset: 448)
!1038 = !DIDerivedType(tag: DW_TAG_member, name: "pad3C", scope: !1027, file: !59, line: 23, baseType: !32, size: 32, offset: 480)
!1039 = !DILocalVariable(name: "part", scope: !1022, file: !59, line: 440, type: !49)
!1040 = distinct !DIAssignID()
!1041 = !DILocation(line: 0, scope: !1022)
!1042 = !DILocation(line: 0, scope: !1012)
!1043 = !DILocation(line: 426, column: 41, scope: !1012)
!1044 = !DILocation(line: 426, column: 41, scope: !1012, atomGroup: 1, atomRank: 2)
!1045 = !DILocation(line: 427, column: 72, scope: !1012)
!1046 = !DILocation(line: 427, column: 97, scope: !1012)
!1047 = !DILocation(line: 427, column: 104, scope: !1012, atomGroup: 2, atomRank: 2)
!1048 = !DILocation(line: 428, column: 38, scope: !1012, atomGroup: 3, atomRank: 2)
!1049 = !DILocation(line: 432, column: 35, scope: !1025)
!1050 = !DILocation(line: 432, column: 10, scope: !1025)
!1051 = !DILocation(line: 432, column: 10, scope: !1025, atomGroup: 4, atomRank: 2)
!1052 = !DILocation(line: 432, column: 9, scope: !1025, atomGroup: 4, atomRank: 1)
!1053 = !DILocation(line: 433, column: 31, scope: !1024)
!1054 = !DILocation(line: 433, column: 42, scope: !1024)
!1055 = !DILocation(line: 433, column: 9, scope: !1024)
!1056 = !DILocation(line: 434, column: 18, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1024, file: !59, line: 434, column: 13)
!1058 = !DILocation(line: 434, column: 24, scope: !1057)
!1059 = !DILocation(line: 434, column: 24, scope: !1057, atomGroup: 5, atomRank: 2)
!1060 = !DILocation(line: 434, column: 13, scope: !1057, atomGroup: 5, atomRank: 1)
!1061 = !DILocation(line: 435, column: 27, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1057, file: !59, line: 434, column: 30)
!1063 = !DILocation(line: 435, column: 13, scope: !1062)
!1064 = !DILocation(line: 436, column: 22, scope: !1062)
!1065 = !DILocation(line: 436, column: 22, scope: !1062, atomGroup: 6, atomRank: 2)
!1066 = !DILocation(line: 436, column: 22, scope: !1062, atomGroup: 6, atomRank: 1)
!1067 = !DILocation(line: 437, column: 9, scope: !1062)
!1068 = !DILocation(line: 438, column: 18, scope: !1023)
!1069 = !DILocation(line: 438, column: 24, scope: !1023)
!1070 = !DILocation(line: 438, column: 24, scope: !1023, atomGroup: 7, atomRank: 2)
!1071 = !DILocation(line: 438, column: 13, scope: !1023, atomGroup: 7, atomRank: 1)
!1072 = !DILocation(line: 439, column: 13, scope: !1022)
!1073 = !DILocation(line: 440, column: 111, scope: !1022, atomGroup: 8, atomRank: 2)
!1074 = !DILocation(line: 442, column: 23, scope: !1022, atomGroup: 9, atomRank: 2)
!1075 = !DILocation(line: 442, column: 21, scope: !1022, atomGroup: 9, atomRank: 1)
!1076 = distinct !DIAssignID()
!1077 = !DILocation(line: 443, column: 17, scope: !1022)
!1078 = !DILocation(line: 443, column: 22, scope: !1022, atomGroup: 10, atomRank: 1)
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 444, column: 17, scope: !1022)
!1081 = !DILocation(line: 444, column: 22, scope: !1022, atomGroup: 11, atomRank: 1)
!1082 = distinct !DIAssignID()
!1083 = !DILocation(line: 445, column: 24, scope: !1022)
!1084 = !DILocation(line: 445, column: 54, scope: !1022, atomGroup: 12, atomRank: 2)
!1085 = !DILocation(line: 445, column: 17, scope: !1022)
!1086 = !DILocation(line: 445, column: 22, scope: !1022, atomGroup: 12, atomRank: 1)
!1087 = distinct !DIAssignID()
!1088 = !DILocation(line: 446, column: 28, scope: !1022)
!1089 = !DILocation(line: 446, column: 28, scope: !1022, atomGroup: 13, atomRank: 2)
!1090 = !DILocation(line: 446, column: 17, scope: !1022)
!1091 = !DILocation(line: 446, column: 21, scope: !1022, atomGroup: 13, atomRank: 1)
!1092 = distinct !DIAssignID()
!1093 = !DILocation(line: 447, column: 29, scope: !1022, atomGroup: 14, atomRank: 2)
!1094 = !DILocation(line: 447, column: 17, scope: !1022)
!1095 = !DILocation(line: 447, column: 21, scope: !1022, atomGroup: 14, atomRank: 1)
!1096 = distinct !DIAssignID()
!1097 = !DILocation(line: 448, column: 52, scope: !1022)
!1098 = !DILocation(line: 448, column: 13, scope: !1022)
!1099 = !DILocation(line: 449, column: 31, scope: !1022)
!1100 = !DILocation(line: 449, column: 68, scope: !1022)
!1101 = !DILocation(line: 449, column: 13, scope: !1022)
!1102 = !DILocation(line: 450, column: 34, scope: !1022, atomGroup: 15, atomRank: 3)
!1103 = !DILocation(line: 450, column: 34, scope: !1022, atomGroup: 15, atomRank: 2)
!1104 = !DILocation(line: 450, column: 21, scope: !1022)
!1105 = !DILocation(line: 450, column: 18, scope: !1022)
!1106 = !DILocation(line: 450, column: 13, scope: !1022)
!1107 = !DILocation(line: 450, column: 32, scope: !1022, atomGroup: 15, atomRank: 1)
!1108 = !DILocation(line: 451, column: 41, scope: !1022)
!1109 = !DILocation(line: 451, column: 38, scope: !1022)
!1110 = !DILocation(line: 451, column: 33, scope: !1022)
!1111 = !DILocation(line: 451, column: 13, scope: !1022)
!1112 = !DILocation(line: 452, column: 41, scope: !1022)
!1113 = !DILocation(line: 452, column: 38, scope: !1022)
!1114 = !DILocation(line: 452, column: 33, scope: !1022)
!1115 = !DILocation(line: 452, column: 55, scope: !1022)
!1116 = !DILocation(line: 452, column: 62, scope: !1022, atomGroup: 16, atomRank: 2)
!1117 = !DILocation(line: 452, column: 54, scope: !1022, atomGroup: 16, atomRank: 1)
!1118 = !DILocation(line: 452, column: 96, scope: !1022)
!1119 = !DILocation(line: 452, column: 98, scope: !1022, atomGroup: 17, atomRank: 2)
!1120 = !DILocation(line: 452, column: 77, scope: !1022, atomGroup: 17, atomRank: 1)
!1121 = !DILocation(line: 452, column: 128, scope: !1022)
!1122 = !DILocation(line: 452, column: 77, scope: !1022)
!1123 = !DILocation(line: 452, column: 54, scope: !1022)
!1124 = !DILocation(line: 452, column: 13, scope: !1022)
!1125 = !DILocation(line: 453, column: 21, scope: !1022)
!1126 = !DILocation(line: 453, column: 21, scope: !1022, atomGroup: 18, atomRank: 2)
!1127 = !DILocation(line: 453, column: 21, scope: !1022, atomGroup: 18, atomRank: 1)
!1128 = !DILocation(line: 454, column: 22, scope: !1022)
!1129 = !DILocation(line: 454, column: 22, scope: !1022, atomGroup: 19, atomRank: 2)
!1130 = !DILocation(line: 454, column: 22, scope: !1022, atomGroup: 19, atomRank: 1)
!1131 = !DILocation(line: 455, column: 9, scope: !1023)
!1132 = !DILocation(line: 455, column: 9, scope: !1022)
!1133 = !DILocation(line: 456, column: 16, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1024, file: !59, line: 456, column: 13)
!1135 = !DILocation(line: 456, column: 22, scope: !1134, atomGroup: 20, atomRank: 2)
!1136 = !DILocation(line: 456, column: 22, scope: !1134, atomGroup: 20, atomRank: 1)
!1137 = !DILocation(line: 457, column: 17, scope: !1138, atomGroup: 21, atomRank: 2)
!1138 = distinct !DILexicalBlock(scope: !1139, file: !59, line: 457, column: 17)
!1139 = distinct !DILexicalBlock(scope: !1134, file: !59, line: 456, column: 27)
!1140 = !DILocation(line: 457, column: 17, scope: !1138, atomGroup: 21, atomRank: 1)
!1141 = !DILocation(line: 457, column: 28, scope: !1138, atomGroup: 22, atomRank: 2)
!1142 = !DILocation(line: 457, column: 28, scope: !1138, atomGroup: 22, atomRank: 1)
!1143 = !DILocation(line: 458, column: 26, scope: !1144, atomGroup: 23, atomRank: 2)
!1144 = distinct !DILexicalBlock(scope: !1138, file: !59, line: 457, column: 34)
!1145 = !DILocation(line: 458, column: 26, scope: !1144, atomGroup: 23, atomRank: 1)
!1146 = !DILocation(line: 459, column: 13, scope: !1144)
!1147 = !DILocation(line: 461, column: 16, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1024, file: !59, line: 461, column: 13)
!1149 = !DILocation(line: 461, column: 22, scope: !1148, atomGroup: 24, atomRank: 2)
!1150 = !DILocation(line: 461, column: 22, scope: !1148, atomGroup: 24, atomRank: 1)
!1151 = !DILocation(line: 464, column: 21, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !59, line: 464, column: 21)
!1153 = distinct !DILexicalBlock(scope: !1154, file: !59, line: 463, column: 37)
!1154 = distinct !DILexicalBlock(scope: !1155, file: !59, line: 463, column: 13)
!1155 = distinct !DILexicalBlock(scope: !1148, file: !59, line: 461, column: 28)
!1156 = !DILocation(line: 464, column: 32, scope: !1152, atomGroup: 29, atomRank: 2)
!1157 = !DILocation(line: 464, column: 37, scope: !1152, atomGroup: 29, atomRank: 1)
!1158 = !DILocation(line: 464, column: 60, scope: !1152)
!1159 = !DILocation(line: 464, column: 40, scope: !1152)
!1160 = !DILocation(line: 464, column: 40, scope: !1152, atomGroup: 30, atomRank: 2)
!1161 = !DILocation(line: 464, column: 37, scope: !1152, atomGroup: 30, atomRank: 1)
!1162 = !DILocation(line: 0, scope: !1155)
!1163 = !DILocation(line: 464, column: 32, scope: !1152, atomGroup: 42, atomRank: 2)
!1164 = !DILocation(line: 464, column: 37, scope: !1152, atomGroup: 42, atomRank: 1)
!1165 = !DILocation(line: 464, column: 40, scope: !1152, atomGroup: 43, atomRank: 2)
!1166 = !DILocation(line: 464, column: 37, scope: !1152, atomGroup: 43, atomRank: 1)
!1167 = !DILocation(line: 468, column: 17, scope: !1168, atomGroup: 34, atomRank: 1)
!1168 = distinct !DILexicalBlock(scope: !1155, file: !59, line: 468, column: 17)
!1169 = !DILocation(line: 469, column: 26, scope: !1170)
!1170 = distinct !DILexicalBlock(scope: !1168, file: !59, line: 468, column: 25)
!1171 = !DILocation(line: 469, column: 26, scope: !1170, atomGroup: 35, atomRank: 2)
!1172 = !DILocation(line: 469, column: 26, scope: !1170, atomGroup: 35, atomRank: 1)
!1173 = !DILocation(line: 470, column: 13, scope: !1170)
!1174 = !DILocation(line: 473, column: 12, scope: !1175)
!1175 = distinct !DILexicalBlock(scope: !1012, file: !59, line: 473, column: 9)
!1176 = !DILocation(line: 473, column: 18, scope: !1175)
!1177 = !DILocation(line: 473, column: 18, scope: !1175, atomGroup: 36, atomRank: 2)
!1178 = !DILocation(line: 473, column: 18, scope: !1175, atomGroup: 36, atomRank: 1)
!1179 = !DILocation(line: 474, column: 9, scope: !1180)
!1180 = distinct !DILexicalBlock(scope: !1175, file: !59, line: 473, column: 23)
!1181 = !DILocation(line: 475, column: 5, scope: !1180)
!1182 = !DILocation(line: 476, column: 1, scope: !1012, atomGroup: 37, atomRank: 1)
!1183 = !DISubprogram(name: "BtlTask_GetParent", scope: !59, file: !59, line: 36, type: !1184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1184 = !DISubroutineType(types: !1185)
!1185 = !{!431, !431}
!1186 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !59, file: !59, line: 44, type: !1187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1187 = !DISubroutineType(types: !1188)
!1188 = !{!32, !32, !32}
!1189 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !59, file: !59, line: 48, type: !1190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1190 = !DISubroutineType(types: !1191)
!1191 = !{null, !32, !32, !245}
!1192 = !DISubprogram(name: "ScrWarp_Spawn", scope: !59, file: !59, line: 50, type: !1193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1193 = !DISubroutineType(types: !1194)
!1194 = !{!32, !32, !245, !105, !105, !105, !105, !105}
!1195 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !59, file: !59, line: 45, type: !1196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!105, !32}
!1198 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !59, file: !59, line: 49, type: !1199, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1199 = !DISubroutineType(types: !1200)
!1200 = !{null, !32, !245}
!1201 = !DISubprogram(name: "EftAnimPart_Create", scope: !59, file: !59, line: 51, type: !1202, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{!408, !1204}
!1204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1026, size: 64)
!1205 = !DISubprogram(name: "EftAnimPart_SetType", scope: !59, file: !59, line: 53, type: !1206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{!32, !408, !32}
!1208 = !DISubprogram(name: "EftAnimPart_IsAlive", scope: !59, file: !59, line: 54, type: !1010, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubprogram(name: "BtlTask_SetDead", scope: !59, file: !59, line: 37, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1210 = distinct !DISubprogram(name: "EftShock_Reset", scope: !59, file: !59, line: 479, type: !429, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1211, keyInstructions: true)
!1211 = !{!1212}
!1212 = !DILocalVariable(name: "task", arg: 1, scope: !1210, file: !59, line: 479, type: !431)
!1213 = !DILocation(line: 0, scope: !1210)
!1214 = !DILocation(line: 480, column: 5, scope: !1210)
!1215 = !DILocation(line: 481, column: 1, scope: !1210, atomGroup: 1, atomRank: 1)
!1216 = distinct !DISubprogram(name: "EftShock_PostUpdate", scope: !59, file: !59, line: 484, type: !429, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1217, keyInstructions: true)
!1217 = !{!1218}
!1218 = !DILocalVariable(name: "task", arg: 1, scope: !1216, file: !59, line: 484, type: !431)
!1219 = !DILocation(line: 0, scope: !1216)
!1220 = !DILocation(line: 485, column: 1, scope: !1216, atomGroup: 1, atomRank: 1)
!1221 = distinct !DISubprogram(name: "EftShock_Draw", scope: !59, file: !59, line: 488, type: !429, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1222, keyInstructions: true)
!1222 = !{!1223}
!1223 = !DILocalVariable(name: "task", arg: 1, scope: !1221, file: !59, line: 488, type: !431)
!1224 = !DILocation(line: 0, scope: !1221)
!1225 = !DILocation(line: 489, column: 1, scope: !1221, atomGroup: 1, atomRank: 1)
!1226 = distinct !DISubprogram(name: "EftShockMgr_Init", scope: !59, file: !59, line: 493, type: !933, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1227, keyInstructions: true)
!1227 = !{!1228, !1229, !1230, !1231, !1232, !1233, !1235}
!1228 = !DILocalVariable(name: "task", arg: 1, scope: !1226, file: !59, line: 493, type: !431)
!1229 = !DILocalVariable(name: "arg", arg: 2, scope: !1226, file: !59, line: 493, type: !935)
!1230 = !DILocalVariable(name: "mgr", scope: !1226, file: !59, line: 494, type: !18)
!1231 = !DILocalVariable(name: "res", scope: !1226, file: !59, line: 495, type: !24)
!1232 = !DILocalVariable(name: "list", scope: !1226, file: !59, line: 496, type: !6)
!1233 = !DILocalVariable(name: "__r2l1", scope: !1234, file: !59, line: 498, type: !5)
!1234 = distinct !DILexicalBlock(scope: !1226, file: !59, line: 498, column: 17)
!1235 = !DILocalVariable(name: "__r2l2", scope: !1234, file: !59, line: 498, type: !32)
!1236 = !DILocation(line: 0, scope: !1226)
!1237 = !DILocation(line: 494, column: 46, scope: !1226)
!1238 = !DILocation(line: 494, column: 46, scope: !1226, atomGroup: 1, atomRank: 2)
!1239 = !DILocation(line: 0, scope: !1234)
!1240 = !DILocation(line: 498, column: 85, scope: !1234, atomGroup: 4, atomRank: 2)
!1241 = !DILocation(line: 498, column: 108, scope: !1234, atomGroup: 2, atomRank: 2)
!1242 = !DILocation(line: 498, column: 16, scope: !1226, atomGroup: 2, atomRank: 2)
!1243 = !DILocation(line: 498, column: 14, scope: !1226, atomGroup: 2, atomRank: 1)
!1244 = !DILocation(line: 499, column: 5, scope: !1226)
!1245 = !DILocation(line: 500, column: 16, scope: !1226, atomGroup: 5, atomRank: 2)
!1246 = !DILocation(line: 501, column: 43, scope: !1226)
!1247 = !DILocation(line: 501, column: 17, scope: !1226, atomGroup: 6, atomRank: 3)
!1248 = !DILocation(line: 501, column: 17, scope: !1226, atomGroup: 6, atomRank: 2)
!1249 = !DILocation(line: 501, column: 15, scope: !1226, atomGroup: 6, atomRank: 1)
!1250 = !DILocation(line: 502, column: 19, scope: !1251, atomGroup: 7, atomRank: 2)
!1251 = distinct !DILexicalBlock(scope: !1226, file: !59, line: 502, column: 9)
!1252 = !DILocation(line: 502, column: 19, scope: !1251, atomGroup: 7, atomRank: 1)
!1253 = !DILocation(line: 503, column: 21, scope: !1254, atomGroup: 8, atomRank: 3)
!1254 = distinct !DILexicalBlock(scope: !1251, file: !59, line: 502, column: 25)
!1255 = !DILocation(line: 503, column: 21, scope: !1254, atomGroup: 8, atomRank: 2)
!1256 = !DILocation(line: 503, column: 14, scope: !1254)
!1257 = !DILocation(line: 503, column: 19, scope: !1254, atomGroup: 8, atomRank: 1)
!1258 = !DILocation(line: 504, column: 51, scope: !1254)
!1259 = !DILocation(line: 504, column: 46, scope: !1254)
!1260 = !DILocation(line: 504, column: 24, scope: !1254, atomGroup: 9, atomRank: 3)
!1261 = !DILocation(line: 504, column: 24, scope: !1254, atomGroup: 9, atomRank: 2)
!1262 = !DILocation(line: 504, column: 14, scope: !1254)
!1263 = !DILocation(line: 504, column: 22, scope: !1254, atomGroup: 9, atomRank: 1)
!1264 = !DILocation(line: 505, column: 32, scope: !1254)
!1265 = !DILocation(line: 505, column: 26, scope: !1254)
!1266 = !DILocation(line: 505, column: 9, scope: !1254)
!1267 = !DILocation(line: 506, column: 5, scope: !1254)
!1268 = !DILocation(line: 507, column: 12, scope: !1226, atomGroup: 10, atomRank: 3)
!1269 = !DILocation(line: 508, column: 21, scope: !1226)
!1270 = !DILocation(line: 508, column: 29, scope: !1226)
!1271 = !DILocation(line: 508, column: 5, scope: !1226)
!1272 = !DILocation(line: 509, column: 1, scope: !1226, atomGroup: 11, atomRank: 1)
!1273 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !59, file: !59, line: 41, type: !1274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{!32}
!1276 = !DISubprogram(name: "BtlPool_Alloc", scope: !59, file: !59, line: 42, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubroutineType(types: !1278)
!1278 = !{!408, !32, !32}
!1279 = !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !59, file: !59, line: 46, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1280 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !59, file: !59, line: 47, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1281 = !DISubroutineType(types: !1282)
!1282 = !{!408, !408, !32}
!1283 = !DISubprogram(name: "EftTexSet_Load32", scope: !59, file: !59, line: 38, type: !1284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = !DISubroutineType(types: !1285)
!1285 = !{null, !1286, !408}
!1286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!1287 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !59, file: !59, line: 40, type: !1288, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1288 = !DISubroutineType(types: !1289)
!1289 = !{!408, !431, !32, !32}
!1290 = !DISubprogram(name: "EftChar_SetList", scope: !59, file: !59, line: 55, type: !1291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1291 = !DISubroutineType(types: !1292)
!1292 = !{null, !32, !32, !408}
!1293 = distinct !DISubprogram(name: "EftShockMgr_Term", scope: !59, file: !59, line: 512, type: !429, scopeLine: 512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1294, keyInstructions: true)
!1294 = !{!1295, !1296, !1297, !1301}
!1295 = !DILocalVariable(name: "task", arg: 1, scope: !1293, file: !59, line: 512, type: !431)
!1296 = !DILocalVariable(name: "mgr", scope: !1293, file: !59, line: 513, type: !18)
!1297 = !DILocalVariable(name: "__r2l3", scope: !1298, file: !59, line: 516, type: !24)
!1298 = distinct !DILexicalBlock(scope: !1299, file: !59, line: 516, column: 10)
!1299 = distinct !DILexicalBlock(scope: !1300, file: !59, line: 515, column: 24)
!1300 = distinct !DILexicalBlock(scope: !1293, file: !59, line: 515, column: 9)
!1301 = !DILocalVariable(name: "__r2l4", scope: !1298, file: !59, line: 516, type: !32)
!1302 = !DILocation(line: 0, scope: !1293)
!1303 = !DILocation(line: 513, column: 46, scope: !1293)
!1304 = !DILocation(line: 513, column: 46, scope: !1293, atomGroup: 1, atomRank: 2)
!1305 = !DILocation(line: 515, column: 14, scope: !1300)
!1306 = !DILocation(line: 515, column: 18, scope: !1300, atomGroup: 2, atomRank: 2)
!1307 = !DILocation(line: 515, column: 18, scope: !1300, atomGroup: 2, atomRank: 1)
!1308 = !DILocation(line: 0, scope: !1298)
!1309 = !DILocation(line: 516, column: 67, scope: !1298, atomGroup: 4, atomRank: 2)
!1310 = !DILocation(line: 516, column: 111, scope: !1298)
!1311 = !DILocation(line: 516, column: 90, scope: !1298)
!1312 = !DILocation(line: 517, column: 5, scope: !1299)
!1313 = !DILocation(line: 518, column: 1, scope: !1293, atomGroup: 5, atomRank: 1)
!1314 = !DISubprogram(name: "BtlPool_Free", scope: !59, file: !59, line: 43, type: !1315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1315 = !DISubroutineType(types: !1316)
!1316 = !{null, !32, !408}
!1317 = distinct !DISubprogram(name: "EftShockMgr_Update", scope: !59, file: !59, line: 521, type: !429, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1318, keyInstructions: true)
!1318 = !{!1319, !1320}
!1319 = !DILocalVariable(name: "task", arg: 1, scope: !1317, file: !59, line: 521, type: !431)
!1320 = !DILocalVariable(name: "mgr", scope: !1317, file: !59, line: 522, type: !18)
!1321 = !DILocation(line: 0, scope: !1317)
!1322 = !DILocation(line: 522, column: 46, scope: !1317)
!1323 = !DILocation(line: 522, column: 46, scope: !1317, atomGroup: 1, atomRank: 2)
!1324 = !DILocation(line: 524, column: 10, scope: !1317)
!1325 = !DILocation(line: 524, column: 19, scope: !1317)
!1326 = !DILocation(line: 524, column: 26, scope: !1317, atomGroup: 2, atomRank: 1)
!1327 = !DILocation(line: 525, column: 1, scope: !1317, atomGroup: 3, atomRank: 1)
!1328 = distinct !DISubprogram(name: "EftShock_Start", scope: !59, file: !59, line: 529, type: !1329, scopeLine: 529, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1331, keyInstructions: true)
!1329 = !DISubroutineType(types: !1330)
!1330 = !{!408, !935}
!1331 = !{!1332, !1333, !1337}
!1332 = !DILocalVariable(name: "arg", arg: 1, scope: !1328, file: !59, line: 529, type: !935)
!1333 = !DILocalVariable(name: "init", scope: !1328, file: !59, line: 530, type: !1334)
!1334 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !1335)
!1335 = !{!1336}
!1336 = !DISubrange(count: 4)
!1337 = !DILocalVariable(name: "list", scope: !1328, file: !59, line: 531, type: !6)
!1338 = distinct !DIAssignID()
!1339 = !DILocation(line: 0, scope: !1328)
!1340 = !DILocation(line: 530, column: 5, scope: !1328)
!1341 = !DILocation(line: 533, column: 15, scope: !1328, atomGroup: 1, atomRank: 2)
!1342 = !DILocation(line: 533, column: 13, scope: !1328, atomGroup: 1, atomRank: 1)
!1343 = distinct !DIAssignID()
!1344 = !DILocation(line: 534, column: 12, scope: !1328, atomGroup: 2, atomRank: 3)
!1345 = !DILocation(line: 534, column: 12, scope: !1328, atomGroup: 2, atomRank: 2)
!1346 = !DILocation(line: 535, column: 14, scope: !1347, atomGroup: 3, atomRank: 2)
!1347 = distinct !DILexicalBlock(scope: !1328, file: !59, line: 535, column: 9)
!1348 = !DILocation(line: 535, column: 14, scope: !1347, atomGroup: 3, atomRank: 1)
!1349 = !DILocation(line: 538, column: 12, scope: !1328, atomGroup: 5, atomRank: 2)
!1350 = !DILocation(line: 538, column: 5, scope: !1328, atomGroup: 5, atomRank: 1)
!1351 = !DILocation(line: 539, column: 1, scope: !1328)
!1352 = !DILocation(line: 539, column: 1, scope: !1328, atomGroup: 6, atomRank: 1)
!1353 = !DISubprogram(name: "EftChar_GetList", scope: !59, file: !59, line: 56, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
