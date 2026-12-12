; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftUUpA = type { float, float, float, float }
%struct.EftShotFxSeg = type { i32, i32, float, float, float, i32 }
%struct.EftUUpB = type { float, float, float, float }
%struct.EftShotFxRow = type { float, float, float, float, float, i32 }
%struct.EftUUpC = type { float, float, float, float }
%struct.EftShotFxReq = type { i32, i32, i32, i32 }
%struct.EftUMtx = type { [4 x [4 x float]] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftShotFxTex = type { i64, i64 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftUIVec = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%union.EftUVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }

@gEftShotFx = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gPortRandNext = external local_unnamed_addr global i64, align 8
@gGsFrame = external local_unnamed_addr global i32, align 4
@__const.EftShotFx_BuildQuad.up = private unnamed_addr constant %struct.EftUUpA { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftShotFxSegs = external local_unnamed_addr global [23 x %struct.EftShotFxSeg], align 16
@__const.EftShotFx_SpawnVanishColumn.up = private unnamed_addr constant %struct.EftUUpB { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@gEftShotFxRows = external local_unnamed_addr global [6 x %struct.EftShotFxRow], align 16
@__const.EftShotFx_SpawnAppearColumn.up = private unnamed_addr constant %struct.EftUUpC { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftShotFx_FindFree() local_unnamed_addr #0 !dbg !144 {
  %1 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !160
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !161
    #dbg_value(i32 0, !159, !DIExpression(), !162)
    #dbg_value(ptr addrspace(271) %2, !157, !DIExpression(), !162)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !163
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !163
  %5 = icmp eq i32 %4, 0, !dbg !167
  br i1 %5, label %6, label %9, !dbg !168

6:                                                ; preds = %9, %0
  %7 = phi ptr addrspace(271) [ %2, %0 ], [ %10, %9 ]
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !169
  br label %14, !dbg !171

9:                                                ; preds = %0
    #dbg_value(i32 1, !159, !DIExpression(), !162)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !172
    #dbg_value(ptr addrspace(271) %10, !157, !DIExpression(), !162)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !163
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !163
  %13 = icmp eq i32 %12, 0, !dbg !173
  br i1 %13, label %6, label %14, !dbg !174

14:                                               ; preds = %9, %6
  %15 = phi ptr [ %8, %6 ], [ null, %9 ], !dbg !162
  ret ptr %15, !dbg !175
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftShotFx_Start(i32 noundef %0, i8 noundef %1) local_unnamed_addr #2 !dbg !176 {
    #dbg_value(i32 %0, !180, !DIExpression(), !182)
    #dbg_value(i8 %1, !181, !DIExpression(), !182)
    #dbg_value(i32 %0, !183, !DIExpression(), !191)
    #dbg_value(i8 %1, !188, !DIExpression(), !191)
    #dbg_value(i32 0, !189, !DIExpression(), !191)
  %3 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !193
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !195
  br i1 %4, label %50, label %5, !dbg !196

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !197
    #dbg_value(i32 0, !159, !DIExpression(), !199)
    #dbg_value(ptr addrspace(271) %6, !157, !DIExpression(), !199)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !200
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !200
  %9 = icmp eq i32 %8, 0, !dbg !201
  br i1 %9, label %10, label %13, !dbg !202

10:                                               ; preds = %13, %5
  %11 = phi ptr addrspace(271) [ %6, %5 ], [ %14, %13 ]
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !203
  br label %18, !dbg !204

13:                                               ; preds = %5
    #dbg_value(i32 1, !159, !DIExpression(), !199)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !205
    #dbg_value(ptr addrspace(271) %14, !157, !DIExpression(), !199)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !200
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !200
  %17 = icmp eq i32 %16, 0, !dbg !206
  br i1 %17, label %10, label %18, !dbg !207

18:                                               ; preds = %13, %10
  %19 = phi ptr [ %12, %10 ], [ null, %13 ], !dbg !199
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !208
    #dbg_value(ptr addrspace(271) %20, !190, !DIExpression(), !191)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !209
  br i1 %21, label %50, label %22, !dbg !211

22:                                               ; preds = %18
  switch i8 %1, label %23 [
    i8 0, label %26
    i8 2, label %31
    i8 1, label %36
    i8 3, label %41
    i8 4, label %46
  ], !dbg !212

23:                                               ; preds = %22
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !213
  br label %47, !dbg !212

26:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !214
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !216
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !217
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !218
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !219
  %30 = or i32 %29, 33, !dbg !220
  br label %47, !dbg !221

31:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !222
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !223
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !224
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !225
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !226
  %35 = or i32 %34, 161, !dbg !227
  br label %47, !dbg !228

36:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !229
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !230
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !231
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !232
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !233
  %40 = or i32 %39, 18, !dbg !234
  br label %47, !dbg !235

41:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !236
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !237
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !238
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !239
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !240
  %45 = or i32 %44, 146, !dbg !241
  br label %47, !dbg !242

46:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !243
  br label %47, !dbg !244

47:                                               ; preds = %46, %41, %36, %31, %26, %23
  %48 = phi i32 [ %25, %23 ], [ 0, %46 ], [ %45, %41 ], [ %40, %36 ], [ %35, %31 ], [ %30, %26 ], !dbg !213
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !245
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !246
  br label %50, !dbg !247

50:                                               ; preds = %2, %18, %47
  %51 = phi i32 [ 1, %47 ], [ 0, %2 ], [ 0, %18 ], !dbg !191
  ret i32 %51, !dbg !248
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_EftShotFx_StartCinematic(i32 noundef %0, i8 noundef %1) local_unnamed_addr #2 !dbg !249 {
    #dbg_value(i32 %0, !251, !DIExpression(), !253)
    #dbg_value(i8 %1, !252, !DIExpression(), !253)
    #dbg_value(i32 %0, !183, !DIExpression(), !254)
    #dbg_value(i8 %1, !188, !DIExpression(), !254)
    #dbg_value(i32 512, !189, !DIExpression(), !254)
  %3 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !256
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !257
  br i1 %4, label %51, label %5, !dbg !258

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !259
    #dbg_value(i32 0, !159, !DIExpression(), !261)
    #dbg_value(ptr addrspace(271) %6, !157, !DIExpression(), !261)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !262
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !262
  %9 = icmp eq i32 %8, 0, !dbg !263
  br i1 %9, label %10, label %13, !dbg !264

10:                                               ; preds = %13, %5
  %11 = phi ptr addrspace(271) [ %6, %5 ], [ %14, %13 ]
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !265
  br label %18, !dbg !266

13:                                               ; preds = %5
    #dbg_value(i32 1, !159, !DIExpression(), !261)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !267
    #dbg_value(ptr addrspace(271) %14, !157, !DIExpression(), !261)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !262
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !262
  %17 = icmp eq i32 %16, 0, !dbg !268
  br i1 %17, label %10, label %18, !dbg !269

18:                                               ; preds = %13, %10
  %19 = phi ptr [ %12, %10 ], [ null, %13 ], !dbg !261
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !270
    #dbg_value(ptr addrspace(271) %20, !190, !DIExpression(), !254)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !271
  br i1 %21, label %51, label %22, !dbg !272

22:                                               ; preds = %18
  switch i8 %1, label %23 [
    i8 0, label %26
    i8 2, label %31
    i8 1, label %36
    i8 3, label %41
    i8 4, label %46
  ], !dbg !273

23:                                               ; preds = %22
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !274
  br label %47, !dbg !273

26:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !275
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !276
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !277
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !278
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !279
  %30 = or i32 %29, 33, !dbg !280
  br label %47, !dbg !281

31:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !282
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !283
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !284
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !285
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !286
  %35 = or i32 %34, 161, !dbg !287
  br label %47, !dbg !288

36:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !289
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !290
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !291
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !292
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !293
  %40 = or i32 %39, 18, !dbg !294
  br label %47, !dbg !295

41:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !296
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !297
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !298
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !299
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !300
  %45 = or i32 %44, 146, !dbg !301
  br label %47, !dbg !302

46:                                               ; preds = %22
  store i32 %0, ptr addrspace(271) %20, align 4, !dbg !303
  br label %47, !dbg !304

47:                                               ; preds = %46, %41, %36, %31, %26, %23
  %48 = phi i32 [ %25, %23 ], [ 0, %46 ], [ %45, %41 ], [ %40, %36 ], [ %35, %31 ], [ %30, %26 ], !dbg !274
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !305
  %50 = or i32 %48, 512, !dbg !306
  store i32 %50, ptr addrspace(271) %49, align 4, !dbg !307
  br label %51, !dbg !308

51:                                               ; preds = %2, %18, %47
  %52 = phi i32 [ 1, %47 ], [ 0, %2 ], [ 0, %18 ], !dbg !254
  ret i32 %52, !dbg !309
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFxMgr_Init(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !310 {
    #dbg_value(ptr %0, !343, !DIExpression(), !387)
  %2 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !388
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !389
  br i1 %3, label %4, label %10, !dbg !390

4:                                                ; preds = %1
    #dbg_value(i64 96, !367, !DIExpression(), !391)
  %5 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !392
    #dbg_value(i32 %5, !369, !DIExpression(), !391)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 96) #8, !dbg !393
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !394
    #dbg_value(ptr addrspace(271) %7, !351, !DIExpression(), !395)
  store ptr addrspace(271) %7, ptr @gEftShotFx, align 4, !dbg !396
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 96) #8, !dbg !397
  %9 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !398
  br label %10, !dbg !399

10:                                               ; preds = %4, %1
  %11 = phi ptr addrspace(271) [ %9, %4 ], [ %2, %1 ], !dbg !398
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !400
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !401
  br i1 %13, label %14, label %24, !dbg !402

14:                                               ; preds = %10
    #dbg_value(i64 32, !370, !DIExpression(), !403)
  %15 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !404
    #dbg_value(i32 %15, !374, !DIExpression(), !403)
  %16 = tail call ptr @BtlPool_Alloc(i32 noundef %15, i32 noundef 32) #8, !dbg !405
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !406
  %18 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !407
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 4, !dbg !408
  %19 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !409
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !410
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !409
  %22 = tail call ptr @memset(ptr noundef %21, i32 noundef 0, i32 noundef 32) #8, !dbg !411
  %23 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !412
  br label %24, !dbg !413

24:                                               ; preds = %14, %10
  %25 = phi ptr addrspace(271) [ %23, %14 ], [ %11, %10 ], !dbg !412
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !414
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !414
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !415
  br i1 %28, label %29, label %41, !dbg !416

29:                                               ; preds = %24
  %30 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !417
    #dbg_value(i32 %30, !375, !DIExpression(), !418)
  %31 = tail call ptr @BtlPool_Alloc(i32 noundef %30, i32 noundef 19200) #8, !dbg !419
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !420
  %33 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !421
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !422
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !423
  %35 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !424
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !425
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !425
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !424
  %39 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 19200) #8, !dbg !426
  %40 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !427
  br label %41, !dbg !428

41:                                               ; preds = %29, %24
  %42 = phi ptr addrspace(271) [ %40, %29 ], [ %25, %24 ], !dbg !427
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !429
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !429
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !430
  br i1 %45, label %46, label %60, !dbg !431

46:                                               ; preds = %41
  %47 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !432
    #dbg_value(i32 %47, !379, !DIExpression(), !433)
  %48 = tail call ptr @BtlPool_Alloc(i32 noundef %47, i32 noundef 72) #8, !dbg !434
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !435
  %50 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !436
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 80, !dbg !437
  store ptr addrspace(271) %49, ptr addrspace(271) %51, align 4, !dbg !438
  %52 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !439
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 80, !dbg !440
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !440
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !439
  %56 = tail call ptr @memset(ptr noundef %55, i32 noundef 0, i32 noundef 72) #8, !dbg !441
  %57 = load ptr addrspace(271), ptr @gEftShotFx, align 4, !dbg !442
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !443
  br label %60, !dbg !444

60:                                               ; preds = %46, %41
  %61 = phi ptr addrspace(271) [ %59, %46 ], [ %44, %41 ], !dbg !443
    #dbg_value(ptr addrspace(271) %61, !344, !DIExpression(), !387)
  %62 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 567) #8, !dbg !445
    #dbg_value(ptr %62, !383, !DIExpression(), !446)
    #dbg_value(ptr addrspace(271) %61, !386, !DIExpression(), !446)
  %63 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !447
  tail call void @EftTexSet_Load4(ptr noundef %63, ptr noundef %62) #8, !dbg !448
  ret void, !dbg !449
}

; Function Attrs: noimplicitfloat
declare !dbg !450 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !453 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !460 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local void @EftTexSet_Load4(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_Term() local_unnamed_addr #3 !dbg !467 {
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !491
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !492
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !492
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !493
  br i1 %4, label %11, label %5, !dbg !494

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !471, !DIExpression(), !495)
  %6 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !496
    #dbg_value(i32 %6, !475, !DIExpression(), !495)
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !497
  tail call void @BtlPool_Free(i32 noundef %6, ptr noundef %7) #8, !dbg !498
  %8 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !499
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !500
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !501
  %10 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !502
  br label %11, !dbg !503

11:                                               ; preds = %5, %0
  %12 = phi ptr addrspace(271) [ %10, %5 ], [ %1, %0 ], !dbg !502
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !504
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !505
  br i1 %14, label %20, label %15, !dbg !506

15:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %13, !476, !DIExpression(), !507)
  %16 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !508
    #dbg_value(i32 %16, !480, !DIExpression(), !507)
  %17 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !509
  tail call void @BtlPool_Free(i32 noundef %16, ptr noundef %17) #8, !dbg !510
  %18 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !511
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 4, !dbg !512
  %19 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !513
  br label %20, !dbg !514

20:                                               ; preds = %15, %11
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %12, %11 ], !dbg !513
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !515
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !515
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !516
  br i1 %24, label %31, label %25, !dbg !517

25:                                               ; preds = %20
    #dbg_value(ptr addrspace(271) %23, !481, !DIExpression(), !518)
  %26 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !519
    #dbg_value(i32 %26, !485, !DIExpression(), !518)
  %27 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !520
  tail call void @BtlPool_Free(i32 noundef %26, ptr noundef %27) #8, !dbg !521
  %28 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !522
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !523
  store ptr addrspace(271) null, ptr addrspace(271) %29, align 4, !dbg !524
  %30 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !525
  br label %31, !dbg !526

31:                                               ; preds = %25, %20
  %32 = phi ptr addrspace(271) [ %30, %25 ], [ %21, %20 ], !dbg !525
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !527
  br i1 %33, label %37, label %34, !dbg !528

34:                                               ; preds = %31
    #dbg_value(ptr addrspace(271) %32, !486, !DIExpression(), !529)
  %35 = tail call i32 @BtlPool_GetCurrent() #8, !dbg !530
    #dbg_value(i32 %35, !490, !DIExpression(), !529)
  %36 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !531
  tail call void @BtlPool_Free(i32 noundef %35, ptr noundef %36) #8, !dbg !532
  store ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !533
  br label %37, !dbg !534

37:                                               ; preds = %34, %31
  ret void, !dbg !535
}

; Function Attrs: noimplicitfloat
declare !dbg !536 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_Update() local_unnamed_addr #3 !dbg !539 {
  tail call void @EftShotFx_UpdateReqs() #9, !dbg !540
  %1 = tail call ptr @Battle_GetWork() #8, !dbg !541
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !549
  %3 = load i64, ptr %2, align 8, !dbg !549
  %4 = and i64 %3, 256, !dbg !550
  %5 = icmp eq i64 %4, 0, !dbg !551
  br i1 %5, label %6, label %41, !dbg !552

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !553
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !555
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !556
    #dbg_value(ptr addrspace(271) %9, !545, !DIExpression(), !557)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !558
  br i1 %10, label %41, label %11, !dbg !559

11:                                               ; preds = %6, %39
  %12 = phi ptr addrspace(271) [ %16, %39 ], [ %9, %6 ]
    #dbg_value(ptr addrspace(271) %12, !545, !DIExpression(), !557)
    #dbg_value(ptr addrspace(271) %12, !546, !DIExpression(), !557)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !560
  %14 = tail call i32 @EftShotFx_Step(ptr noundef %13) #9, !dbg !562
    #dbg_value(i32 %14, !547, !DIExpression(), !557)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !563
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !564
    #dbg_value(ptr addrspace(271) %16, !545, !DIExpression(), !557)
  %17 = icmp eq i32 %14, 0, !dbg !565
  br i1 %17, label %39, label %18, !dbg !567

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !568
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !570
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !571
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !571
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !573
  %23 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !574
  %24 = select i1 %22, ptr addrspace(271) %23, ptr addrspace(271) %21, !dbg !574
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 84, !dbg !575
  store ptr addrspace(271) %16, ptr addrspace(271) %25, align 4, !dbg !575
  %26 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !576
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !578
  %28 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !579
  br i1 %27, label %29, label %32, !dbg !580

29:                                               ; preds = %18
  %30 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !581
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 88, !dbg !583
  store ptr addrspace(271) %28, ptr addrspace(271) %31, align 4, !dbg !584
  br label %34, !dbg !585

32:                                               ; preds = %18
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 80, !dbg !586
  store ptr addrspace(271) %28, ptr addrspace(271) %33, align 4, !dbg !588
  br label %34

34:                                               ; preds = %32, %29
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !589
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !590
  %35 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !591
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !592
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !593
  %38 = add nsw i32 %37, -1, !dbg !594
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !595
  br label %39, !dbg !596

39:                                               ; preds = %34, %11
    #dbg_value(ptr addrspace(271) %16, !545, !DIExpression(), !557)
  %40 = icmp eq ptr addrspace(271) %16, null, !dbg !597
  br i1 %40, label %41, label %11, !dbg !598, !llvm.loop !599

41:                                               ; preds = %39, %0, %6
  ret void, !dbg !602
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_UpdateReqs() local_unnamed_addr #3 !dbg !603 {
  %1 = tail call ptr @Battle_GetWork() #8, !dbg !616
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !617
  %3 = load i64, ptr %2, align 8, !dbg !617
  %4 = and i64 %3, 256, !dbg !618
  %5 = icmp eq i64 %4, 0, !dbg !619
  br i1 %5, label %6, label %123, !dbg !620

6:                                                ; preds = %0, %122
  %7 = phi i1 [ false, %122 ], [ true, %0 ]
  %8 = phi i32 [ 1, %122 ], [ 0, %0 ]
    #dbg_value(i32 %8, !606, !DIExpression(), !621)
  %9 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !622
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !623
  %11 = getelementptr inbounds nuw %struct.EftShotFxReq, ptr addrspace(271) %10, i32 %8, !dbg !624
    #dbg_value(ptr addrspace(271) %11, !605, !DIExpression(), !621)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !625
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !625
  %14 = icmp ne i32 %13, 0, !dbg !627
  %15 = and i32 %13, 4
  %16 = icmp eq i32 %15, 0
  %17 = and i1 %14, %16, !dbg !628
  br i1 %17, label %18, label %122, !dbg !628

18:                                               ; preds = %6
  %19 = and i32 %13, 512, !dbg !629
  %20 = icmp eq i32 %19, 0, !dbg !630
    #dbg_value(i1 %20, !608, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !631)
  %21 = load i64, ptr @gPortRandNext, align 8, !dbg !632
    #dbg_value(i64 %21, !614, !DIExpression(), !631)
  br i1 %20, label %31, label %22, !dbg !633

22:                                               ; preds = %18
  %23 = load i32, ptr @gGsFrame, align 4, !dbg !635
  %24 = zext i32 %23 to i64, !dbg !636
  %25 = shl nuw i64 %24, 32, !dbg !637
  %26 = load i32, ptr addrspace(271) %11, align 4, !dbg !638
  %27 = zext i32 %26 to i64, !dbg !639
  %28 = or disjoint i64 %25, %27, !dbg !640
  %29 = xor i64 %28, 23345, !dbg !641
  store i64 %29, ptr @gPortRandNext, align 8, !dbg !642
  %30 = load i32, ptr addrspace(271) %12, align 4, !dbg !643
  br label %31, !dbg !645

31:                                               ; preds = %22, %18
  %32 = phi i32 [ %30, %22 ], [ %13, %18 ], !dbg !643
  %33 = and i32 %32, 96, !dbg !646
  %34 = icmp eq i32 %33, 0, !dbg !647
  br i1 %34, label %51, label %35, !dbg !648

35:                                               ; preds = %31
  %36 = and i32 %32, 128, !dbg !649
  %37 = icmp eq i32 %36, 0, !dbg !652
  br i1 %37, label %48, label %38, !dbg !653

38:                                               ; preds = %35
  %39 = and i32 %32, 256, !dbg !654
  %40 = icmp eq i32 %39, 0, !dbg !657
  br i1 %40, label %41, label %51, !dbg !658

41:                                               ; preds = %38
    #dbg_value(i32 0, !607, !DIExpression(), !621)
  %42 = load i32, ptr addrspace(271) %11, align 4, !dbg !659
  tail call void @EftShotFx_SpawnBodyLines(i32 noundef %42, float noundef 0x3FB9999980000000, i32 noundef 0) #9, !dbg !663
    #dbg_value(i32 1, !607, !DIExpression(), !621)
  %43 = load i32, ptr addrspace(271) %11, align 4, !dbg !659
  tail call void @EftShotFx_SpawnBodyLines(i32 noundef %43, float noundef 0x3FB9999980000000, i32 noundef 1) #9, !dbg !663
    #dbg_value(i32 2, !607, !DIExpression(), !621)
  %44 = load i32, ptr addrspace(271) %11, align 4, !dbg !659
  tail call void @EftShotFx_SpawnBodyLines(i32 noundef %44, float noundef 0x3FB9999980000000, i32 noundef 2) #9, !dbg !663
    #dbg_value(i32 3, !607, !DIExpression(), !621)
  %45 = load i32, ptr addrspace(271) %11, align 4, !dbg !659
  tail call void @EftShotFx_SpawnBodyLines(i32 noundef %45, float noundef 0x3FB9999980000000, i32 noundef 3) #9, !dbg !663
    #dbg_value(i32 4, !607, !DIExpression(), !621)
  %46 = load i32, ptr addrspace(271) %12, align 4, !dbg !664
  %47 = or i32 %46, 256, !dbg !665
  store i32 %47, ptr addrspace(271) %12, align 4, !dbg !666
  br label %51, !dbg !667

48:                                               ; preds = %35
  %49 = load i32, ptr addrspace(271) %11, align 4, !dbg !668
  tail call void @EftShotFx_SpawnBodyLines(i32 noundef %49, float noundef 0x3FB9999980000000, i32 noundef 0) #9, !dbg !670
  %50 = load i32, ptr addrspace(271) %12, align 4, !dbg !671
  br label %51

51:                                               ; preds = %48, %41, %38, %31
  %52 = phi i32 [ %50, %48 ], [ %47, %41 ], [ %32, %38 ], [ %32, %31 ], !dbg !671
  %53 = and i32 %52, 1, !dbg !673
  %54 = icmp eq i32 %53, 0, !dbg !674
  br i1 %54, label %86, label %55, !dbg !675

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !676
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !676
  switch i32 %57, label %67 [
    i32 1, label %58
    i32 4, label %60
  ], !dbg !679

58:                                               ; preds = %55
  %59 = or i32 %52, 8, !dbg !680
  br label %65, !dbg !682

60:                                               ; preds = %55
  %61 = and i32 %52, -2, !dbg !684
  %62 = and i32 %52, 2, !dbg !686
  %63 = icmp eq i32 %62, 0, !dbg !688
  %64 = select i1 %63, i32 0, i32 %61, !dbg !689
  br label %65, !dbg !689

65:                                               ; preds = %60, %58
  %66 = phi i32 [ %59, %58 ], [ %64, %60 ]
  store i32 %66, ptr addrspace(271) %12, align 4, !dbg !690
  br label %67, !dbg !691

67:                                               ; preds = %65, %55
  %68 = phi i32 [ %52, %55 ], [ %66, %65 ], !dbg !693
  %69 = and i32 %68, 8, !dbg !691
  %70 = icmp eq i32 %69, 0, !dbg !694
  br i1 %70, label %82, label %71, !dbg !695

71:                                               ; preds = %67
  %72 = and i32 %68, 128, !dbg !696
  %73 = icmp eq i32 %72, 0, !dbg !699
  br i1 %73, label %74, label %78, !dbg !700

74:                                               ; preds = %71
  %75 = load i32, ptr addrspace(271) %11, align 4, !dbg !701
  tail call void @EftShotFx_SpawnVanishColumn(i32 noundef %75, float noundef 0x3FBEB851E0000000) #9, !dbg !703
  %76 = load i32, ptr addrspace(271) %12, align 4, !dbg !704
  %77 = load i32, ptr addrspace(271) %56, align 4, !dbg !705
  br label %78, !dbg !706

78:                                               ; preds = %74, %71
  %79 = phi i32 [ %77, %74 ], [ %57, %71 ], !dbg !705
  %80 = phi i32 [ %76, %74 ], [ %68, %71 ], !dbg !704
  %81 = and i32 %80, -41, !dbg !707
  store i32 %81, ptr addrspace(271) %12, align 4, !dbg !708
  br label %82, !dbg !709

82:                                               ; preds = %78, %67
  %83 = phi i32 [ %81, %78 ], [ %68, %67 ]
  %84 = phi i32 [ %79, %78 ], [ %57, %67 ], !dbg !705
  %85 = add nsw i32 %84, 1, !dbg !710
  store i32 %85, ptr addrspace(271) %56, align 4, !dbg !711
  br label %86, !dbg !712

86:                                               ; preds = %82, %51
  %87 = phi i32 [ %83, %82 ], [ %52, %51 ], !dbg !713
  %88 = and i32 %87, 2, !dbg !715
  %89 = icmp eq i32 %88, 0, !dbg !716
  br i1 %89, label %120, label %90, !dbg !717

90:                                               ; preds = %86
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !718
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !718
  switch i32 %92, label %102 [
    i32 1, label %93
    i32 4, label %95
  ], !dbg !721

93:                                               ; preds = %90
  %94 = or i32 %87, 64, !dbg !722
  br label %100, !dbg !724

95:                                               ; preds = %90
  %96 = and i32 %87, -67, !dbg !726
  %97 = and i32 %87, 1, !dbg !728
  %98 = icmp eq i32 %97, 0, !dbg !730
  %99 = select i1 %98, i32 0, i32 %96, !dbg !731
  br label %100, !dbg !731

100:                                              ; preds = %95, %93
  %101 = phi i32 [ %94, %93 ], [ %99, %95 ]
  store i32 %101, ptr addrspace(271) %12, align 4, !dbg !732
  br label %102, !dbg !733

102:                                              ; preds = %100, %90
  %103 = phi i32 [ %87, %90 ], [ %101, %100 ], !dbg !735
  %104 = and i32 %103, 16, !dbg !733
  %105 = icmp eq i32 %104, 0, !dbg !736
  br i1 %105, label %117, label %106, !dbg !737

106:                                              ; preds = %102
  %107 = and i32 %103, 128, !dbg !738
  %108 = icmp eq i32 %107, 0, !dbg !741
  br i1 %108, label %109, label %113, !dbg !742

109:                                              ; preds = %106
  %110 = load i32, ptr addrspace(271) %11, align 4, !dbg !743
  tail call void @EftShotFx_SpawnAppearColumn(i32 noundef %110, float noundef 0x3FB9999980000000) #9, !dbg !745
  %111 = load i32, ptr addrspace(271) %12, align 4, !dbg !746
  %112 = load i32, ptr addrspace(271) %91, align 4, !dbg !747
  br label %113, !dbg !748

113:                                              ; preds = %109, %106
  %114 = phi i32 [ %112, %109 ], [ %92, %106 ], !dbg !747
  %115 = phi i32 [ %111, %109 ], [ %103, %106 ], !dbg !746
  %116 = and i32 %115, -81, !dbg !749
  store i32 %116, ptr addrspace(271) %12, align 4, !dbg !750
  br label %117, !dbg !751

117:                                              ; preds = %113, %102
  %118 = phi i32 [ %114, %113 ], [ %92, %102 ], !dbg !747
  %119 = add nsw i32 %118, 1, !dbg !752
  store i32 %119, ptr addrspace(271) %91, align 4, !dbg !753
  br label %120, !dbg !754

120:                                              ; preds = %117, %86
  br i1 %20, label %122, label %121, !dbg !755

121:                                              ; preds = %120
  store i64 %21, ptr @gPortRandNext, align 8, !dbg !757
  br label %122, !dbg !758

122:                                              ; preds = %120, %121, %6
    #dbg_value(i32 %8, !606, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !621)
  br i1 %7, label %6, label %123, !dbg !759, !llvm.loop !760

123:                                              ; preds = %122, %0
  ret void, !dbg !763
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_UpdateLines() local_unnamed_addr #3 !dbg !543 {
  %1 = tail call ptr @Battle_GetWork() #8, !dbg !764
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !765
  %3 = load i64, ptr %2, align 8, !dbg !765
  %4 = and i64 %3, 256, !dbg !766
  %5 = icmp eq i64 %4, 0, !dbg !767
  br i1 %5, label %6, label %41, !dbg !768

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !769
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !770
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !771
    #dbg_value(ptr addrspace(271) %9, !545, !DIExpression(), !772)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !773
  br i1 %10, label %41, label %11, !dbg !774

11:                                               ; preds = %6, %39
  %12 = phi ptr addrspace(271) [ %16, %39 ], [ %9, %6 ]
    #dbg_value(ptr addrspace(271) %12, !545, !DIExpression(), !772)
    #dbg_value(ptr addrspace(271) %12, !546, !DIExpression(), !772)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !775
  %14 = tail call i32 @EftShotFx_Step(ptr noundef %13) #9, !dbg !776
    #dbg_value(i32 %14, !547, !DIExpression(), !772)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !777
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !778
    #dbg_value(ptr addrspace(271) %16, !545, !DIExpression(), !772)
  %17 = icmp eq i32 %14, 0, !dbg !779
  br i1 %17, label %39, label %18, !dbg !780

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !781
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !782
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !783
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !783
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !784
  %23 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !785
  %24 = select i1 %22, ptr addrspace(271) %23, ptr addrspace(271) %21, !dbg !785
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 84, !dbg !786
  store ptr addrspace(271) %16, ptr addrspace(271) %25, align 4, !dbg !786
  %26 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !787
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !788
  %28 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !789
  br i1 %27, label %29, label %32, !dbg !790

29:                                               ; preds = %18
  %30 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !791
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 88, !dbg !792
  store ptr addrspace(271) %28, ptr addrspace(271) %31, align 4, !dbg !793
  br label %34, !dbg !794

32:                                               ; preds = %18
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 80, !dbg !795
  store ptr addrspace(271) %28, ptr addrspace(271) %33, align 4, !dbg !796
  br label %34

34:                                               ; preds = %32, %29
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !797
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !798
  %35 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !799
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !800
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !801
  %38 = add nsw i32 %37, -1, !dbg !802
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !803
  br label %39, !dbg !804

39:                                               ; preds = %34, %11
    #dbg_value(ptr addrspace(271) %16, !545, !DIExpression(), !772)
  %40 = icmp eq ptr addrspace(271) %16, null, !dbg !805
  br i1 %40, label %41, label %11, !dbg !806, !llvm.loop !807

41:                                               ; preds = %39, %6, %0
  ret void, !dbg !810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_PostUpdate() local_unnamed_addr #3 !dbg !811 {
    #dbg_value(i32 1, !812, !DIExpression(), !818)
    #dbg_value(i32 0, !817, !DIExpression(), !818)
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !820
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !822
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !822
  %4 = icmp eq i32 %3, 0, !dbg !823
  br i1 %4, label %9, label %5, !dbg !824

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !825
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !825
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !827
  tail call void @EftTexSet_Keep4(ptr noundef %8, i32 noundef 1, i32 noundef 0) #8, !dbg !828
  br label %9, !dbg !829

9:                                                ; preds = %0, %5
  ret void, !dbg !830
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_UpdateTexture(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !813 {
    #dbg_value(i32 %0, !812, !DIExpression(), !831)
    #dbg_value(i32 %1, !817, !DIExpression(), !831)
  %3 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !832
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !833
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !833
  %6 = icmp eq i32 %5, 0, !dbg !834
  br i1 %6, label %11, label %7, !dbg !835

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !836
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !836
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !837
  tail call void @EftTexSet_Keep4(ptr noundef %10, i32 noundef %0, i32 noundef %1) #8, !dbg !838
  br label %11, !dbg !839

11:                                               ; preds = %7, %2
  ret void, !dbg !840
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_Draw() local_unnamed_addr #3 !dbg !841 {
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !842
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !843
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !844
  %4 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !845
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !846
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !847
  tail call void @Mtx_InverseRT(ptr noundef %3, ptr noundef %6) #8, !dbg !848
  %7 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !849
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !850
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !851
  %9 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !852
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !853
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !854
  %11 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !855
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !856
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !857
  tail call void @Vu0Cur_Push() #8, !dbg !858
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !859
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 320, !dbg !860
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !861
  tail call void @Vu0Cur_LoadMtx(ptr noundef %15) #8, !dbg !862
  tail call void @EftShotFx_DrawLines() #9, !dbg !863
  tail call void @Vu0Cur_Pop() #8, !dbg !864
  ret void, !dbg !865
}

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local void @Vu0Cur_Push() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_DrawLines() local_unnamed_addr #3 !dbg !874 {
  %1 = alloca %struct.EftUMtx, align 16, !DIAssignID !885
    #dbg_assign(i1 poison, !876, !DIExpression(), !885, ptr %1, !DIExpression(), !886)
  %2 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !887
    #dbg_assign(i1 poison, !882, !DIExpression(), !887, ptr %2, !DIExpression(), !886)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !888
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !889
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !890
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !891
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !892
  call void @Mtx_Copy(ptr noundef nonnull %1, ptr noundef %5) #8, !dbg !893
  %6 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !894
    #dbg_value(ptr addrspace(271) poison, !884, !DIExpression(), !886)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !895
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !896
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !897
  br i1 %9, label %36, label %10, !dbg !899

10:                                               ; preds = %0, %32
  %11 = phi ptr addrspace(271) [ %34, %32 ], [ %8, %0 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !900
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !900
  %14 = and i32 %13, 2, !dbg !903
  %15 = icmp eq i32 %14, 0, !dbg !904
  br i1 %15, label %32, label %16, !dbg !905

16:                                               ; preds = %10
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !906
  call void @EftShotFx_BuildQuad(ptr noundef nonnull %2, ptr noundef %17) #9, !dbg !908
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !909
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !909
  %20 = fptoui float %19 to i32, !dbg !910
  %21 = trunc i32 %20 to i8, !dbg !910
  %22 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !911
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 80, !dbg !912
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !912
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 68, !dbg !913
  %26 = load i8, ptr addrspace(271) %25, align 4, !dbg !913
  %27 = zext i8 %26 to i32, !dbg !914
  %28 = getelementptr inbounds nuw %struct.EftShotFxTex, ptr addrspace(271) %24, i32 %27, !dbg !914
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !915
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 69, !dbg !916
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !916
  call void @EftShotFx_DrawQuad(ptr noundef nonnull %2, ptr dead_on_return nonnull poison, i8 noundef 0, i8 noundef 0, i8 noundef 0, i8 noundef %21, ptr noundef %29, i8 noundef %31) #9, !dbg !917
  br label %32, !dbg !918

32:                                               ; preds = %10, %16
    #dbg_value(ptr addrspace(271) poison, !884, !DIExpression(), !886)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 84, !dbg !895
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !919
    #dbg_value(ptr addrspace(271) %34, !884, !DIExpression(), !886)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !920
  br i1 %35, label %36, label %10, !dbg !921, !llvm.loop !922

36:                                               ; preds = %32, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !925
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !925
  ret void, !dbg !926
}

; Function Attrs: noimplicitfloat
declare !dbg !927 dso_local void @Vu0Cur_Pop() local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftShotFx_Alloc() local_unnamed_addr #3 !dbg !928 {
  %1 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !935
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !936
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !937
    #dbg_value(ptr addrspace(271) %3, !933, !DIExpression(), !938)
    #dbg_value(i32 0, !934, !DIExpression(), !938)
  br label %4, !dbg !939

4:                                                ; preds = %38, %0
  %5 = phi i32 [ 0, %0 ], [ %39, %38 ]
  %6 = phi ptr addrspace(271) [ %3, %0 ], [ %40, %38 ]
    #dbg_value(i32 %5, !934, !DIExpression(), !938)
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(), !938)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !940
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !940
  %9 = icmp eq i32 %8, 0, !dbg !944
  br i1 %9, label %18, label %22, !dbg !945

10:                                               ; preds = %34
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 384
  br label %18, !dbg !946

12:                                               ; preds = %30
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288
  br label %18, !dbg !946

14:                                               ; preds = %26
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192
  br label %18, !dbg !946

16:                                               ; preds = %22
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  br label %18, !dbg !946

18:                                               ; preds = %4, %16, %14, %12, %10
  %19 = phi ptr addrspace(271) [ %17, %16 ], [ %15, %14 ], [ %13, %12 ], [ %11, %10 ], [ %6, %4 ]
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !946
  %21 = tail call ptr @memset(ptr noundef %20, i32 noundef 0, i32 noundef 96) #8, !dbg !948
  br label %42, !dbg !949

22:                                               ; preds = %4
    #dbg_value(i32 %5, !934, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !938)
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !938)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 168, !dbg !940
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !940
  %25 = icmp eq i32 %24, 0, !dbg !950
  br i1 %25, label %16, label %26, !dbg !951

26:                                               ; preds = %22
    #dbg_value(i32 %5, !934, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !938)
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !938)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !940
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !940
  %29 = icmp eq i32 %28, 0, !dbg !952
  br i1 %29, label %14, label %30, !dbg !953

30:                                               ; preds = %26
    #dbg_value(i32 %5, !934, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !938)
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !938)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 360, !dbg !940
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !940
  %33 = icmp eq i32 %32, 0, !dbg !954
  br i1 %33, label %12, label %34, !dbg !955

34:                                               ; preds = %30
    #dbg_value(i32 %5, !934, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !938)
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(DW_OP_plus_uconst, 384, DW_OP_stack_value), !938)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 456, !dbg !940
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !940
  %37 = icmp eq i32 %36, 0, !dbg !956
  br i1 %37, label %10, label %38, !dbg !957

38:                                               ; preds = %34
  %39 = add nuw nsw i32 %5, 5, !dbg !958
    #dbg_value(i32 %39, !934, !DIExpression(), !938)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 480, !dbg !959
    #dbg_value(ptr addrspace(271) %40, !933, !DIExpression(), !938)
  %41 = icmp eq i32 %39, 200, !dbg !960
  br i1 %41, label %42, label %4, !dbg !961, !llvm.loop !962

42:                                               ; preds = %38, %18
  %43 = phi ptr [ %20, %18 ], [ null, %38 ], !dbg !938
  ret ptr %43, !dbg !965
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_Add(ptr dead_on_return noundef %0, ptr dead_on_return noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i8 noundef %9, i8 noundef %10, i32 noundef %11, i32 noundef %12) local_unnamed_addr #3 !dbg !966 {
    #dbg_value(ptr %0, !982, !DIExpression(DW_OP_deref), !1001)
    #dbg_value(ptr %1, !983, !DIExpression(DW_OP_deref), !1001)
    #dbg_value(float %2, !984, !DIExpression(), !1001)
    #dbg_value(float %3, !985, !DIExpression(), !1001)
    #dbg_value(float %4, !986, !DIExpression(), !1001)
    #dbg_value(float %5, !987, !DIExpression(), !1001)
    #dbg_value(float %6, !988, !DIExpression(), !1001)
    #dbg_value(float %7, !989, !DIExpression(), !1001)
    #dbg_value(float %8, !990, !DIExpression(), !1001)
    #dbg_value(i8 %9, !991, !DIExpression(), !1001)
    #dbg_value(i8 %10, !992, !DIExpression(), !1001)
    #dbg_value(i32 %11, !993, !DIExpression(), !1001)
    #dbg_value(i32 %12, !994, !DIExpression(), !1001)
  %14 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1002
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1004
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1005
    #dbg_value(ptr addrspace(271) %16, !933, !DIExpression(), !1006)
    #dbg_value(i32 0, !934, !DIExpression(), !1006)
  br label %17, !dbg !1007

17:                                               ; preds = %51, %13
  %18 = phi i32 [ 0, %13 ], [ %52, %51 ]
  %19 = phi ptr addrspace(271) [ %16, %13 ], [ %53, %51 ]
    #dbg_value(i32 %18, !934, !DIExpression(), !1006)
    #dbg_value(ptr addrspace(271) %19, !933, !DIExpression(), !1006)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 72, !dbg !1008
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1008
  %22 = icmp eq i32 %21, 0, !dbg !1009
  br i1 %22, label %31, label %35, !dbg !1010

23:                                               ; preds = %47
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 384
  br label %31, !dbg !1011

25:                                               ; preds = %43
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 288
  br label %31, !dbg !1011

27:                                               ; preds = %39
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 192
  br label %31, !dbg !1011

29:                                               ; preds = %35
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96
  br label %31, !dbg !1011

31:                                               ; preds = %17, %29, %27, %25, %23
  %32 = phi ptr addrspace(271) [ %30, %29 ], [ %28, %27 ], [ %26, %25 ], [ %24, %23 ], [ %19, %17 ]
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1011
  %34 = tail call ptr @memset(ptr noundef %33, i32 noundef 0, i32 noundef 96) #8, !dbg !1012
  br label %55, !dbg !1013

35:                                               ; preds = %17
    #dbg_value(i32 %18, !934, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1006)
    #dbg_value(ptr addrspace(271) %19, !933, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1006)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 168, !dbg !1008
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1008
  %38 = icmp eq i32 %37, 0, !dbg !1014
  br i1 %38, label %29, label %39, !dbg !1015

39:                                               ; preds = %35
    #dbg_value(i32 %18, !934, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1006)
    #dbg_value(ptr addrspace(271) %19, !933, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !1006)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 264, !dbg !1008
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1008
  %42 = icmp eq i32 %41, 0, !dbg !1016
  br i1 %42, label %27, label %43, !dbg !1017

43:                                               ; preds = %39
    #dbg_value(i32 %18, !934, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1006)
    #dbg_value(ptr addrspace(271) %19, !933, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !1006)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 360, !dbg !1008
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1008
  %46 = icmp eq i32 %45, 0, !dbg !1018
  br i1 %46, label %25, label %47, !dbg !1019

47:                                               ; preds = %43
    #dbg_value(i32 %18, !934, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1006)
    #dbg_value(ptr addrspace(271) %19, !933, !DIExpression(DW_OP_plus_uconst, 384, DW_OP_stack_value), !1006)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 456, !dbg !1008
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1008
  %50 = icmp eq i32 %49, 0, !dbg !1020
  br i1 %50, label %23, label %51, !dbg !1021

51:                                               ; preds = %47
  %52 = add nuw nsw i32 %18, 5, !dbg !1022
    #dbg_value(i32 %52, !934, !DIExpression(), !1006)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 480, !dbg !1023
    #dbg_value(ptr addrspace(271) %53, !933, !DIExpression(), !1006)
  %54 = icmp eq i32 %52, 200, !dbg !1024
  br i1 %54, label %55, label %17, !dbg !1025, !llvm.loop !1026

55:                                               ; preds = %51, %31
  %56 = phi ptr [ %33, %31 ], [ null, %51 ], !dbg !1006
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !1029
    #dbg_value(ptr addrspace(271) %57, !995, !DIExpression(), !1001)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !1030
  br i1 %58, label %115, label %59, !dbg !1031

59:                                               ; preds = %55
  %60 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1032
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 84, !dbg !1033
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1033
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !1034
  br i1 %63, label %64, label %65, !dbg !1035

64:                                               ; preds = %59
  store ptr addrspace(271) %57, ptr addrspace(271) %61, align 4, !dbg !1036
  br label %68, !dbg !1038

65:                                               ; preds = %59
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 88, !dbg !1039
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1040
    #dbg_value(ptr addrspace(271) %67, !996, !DIExpression(), !1041)
  br label %68

68:                                               ; preds = %65, %64
  %69 = phi ptr addrspace(271) [ null, %64 ], [ %67, %65 ], !dbg !1042
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80, !dbg !1042
  store ptr addrspace(271) %69, ptr addrspace(271) %70, align 4, !dbg !1042
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 84, !dbg !1042
  store ptr addrspace(271) null, ptr addrspace(271) %71, align 4, !dbg !1042
  %72 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1043
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 88, !dbg !1045
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1045
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !1046
  br i1 %75, label %79, label %76, !dbg !1047

76:                                               ; preds = %68
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 84, !dbg !1048
  store ptr addrspace(271) %57, ptr addrspace(271) %77, align 4, !dbg !1050
  %78 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1051
  br label %79, !dbg !1052

79:                                               ; preds = %76, %68
  %80 = phi ptr addrspace(271) [ %78, %76 ], [ %72, %68 ], !dbg !1051
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 88, !dbg !1053
  store ptr addrspace(271) %57, ptr addrspace(271) %81, align 4, !dbg !1054
  tail call void @Vec4_Copy(ptr noundef %56, ptr noundef %0) #8, !dbg !1055
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !1056
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1057
  tail call void @Vec4_Copy(ptr noundef %83, ptr noundef %1) #8, !dbg !1058
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32, !dbg !1059
  store float %2, ptr addrspace(271) %84, align 4, !dbg !1060
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 36, !dbg !1061
  store float %3, ptr addrspace(271) %85, align 4, !dbg !1062
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 40, !dbg !1063
  store float %4, ptr addrspace(271) %86, align 4, !dbg !1064
  %87 = fcmp une float %5, 0.000000e+00, !dbg !1065
  %88 = fdiv float 1.000000e+00, %5, !dbg !1066
  %89 = select i1 %87, float %88, float 0.000000e+00, !dbg !1066
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 44, !dbg !1067
  store float %89, ptr addrspace(271) %90, align 4, !dbg !1068
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !1069
  store float %6, ptr addrspace(271) %91, align 4, !dbg !1070
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 68, !dbg !1071
  store i8 %9, ptr addrspace(271) %92, align 4, !dbg !1072
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 69, !dbg !1073
  store i8 %10, ptr addrspace(271) %93, align 1, !dbg !1074
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 76, !dbg !1075
  store i32 %12, ptr addrspace(271) %94, align 4, !dbg !1076
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 72, !dbg !1077
  store i32 %11, ptr addrspace(271) %95, align 4, !dbg !1078
  %96 = fmul float %8, 3.000000e+01, !dbg !1079
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 64, !dbg !1080
  store float %96, ptr addrspace(271) %97, align 4, !dbg !1081
  %98 = and i32 %11, 16, !dbg !1082
  %99 = icmp eq i32 %98, 0, !dbg !1084
  br i1 %99, label %100, label %103, !dbg !1085

100:                                              ; preds = %79
  %101 = and i32 %11, 32, !dbg !1086
  %102 = icmp eq i32 %101, 0, !dbg !1088
  br i1 %102, label %110, label %103, !dbg !1089

103:                                              ; preds = %100, %79
  %104 = phi float [ %7, %79 ], [ 0.000000e+00, %100 ]
  %105 = phi float [ 0.000000e+00, %79 ], [ %7, %100 ]
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 60, !dbg !1090
  store float %104, ptr addrspace(271) %106, align 4, !dbg !1090
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 52, !dbg !1090
  store float %105, ptr addrspace(271) %107, align 4, !dbg !1090
  %108 = fdiv float %7, %96, !dbg !1090
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !1090
  store float %108, ptr addrspace(271) %109, align 4, !dbg !1090
  br label %110, !dbg !1091

110:                                              ; preds = %103, %100
  %111 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1091
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 8, !dbg !1092
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1093
  %114 = add nsw i32 %113, 1, !dbg !1094
  store i32 %114, ptr addrspace(271) %112, align 4, !dbg !1095
  br label %115, !dbg !1096

115:                                              ; preds = %110, %55
  ret void, !dbg !1097
}

; Function Attrs: noimplicitfloat
declare !dbg !1098 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1102 dso_local ptr @Battle_GetWork() local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @EftShotFx_Step(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !1114 {
    #dbg_value(ptr %0, !1118, !DIExpression(), !1119)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1120
  %3 = load i32, ptr %2, align 4, !dbg !1120
  %4 = and i32 %3, 4, !dbg !1122
  %5 = icmp eq i32 %4, 0, !dbg !1123
  br i1 %5, label %14, label %6, !dbg !1124

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1125
  %8 = load i32, ptr %7, align 4, !dbg !1128
  %9 = add nsw i32 %8, -1, !dbg !1129
  store i32 %9, ptr %7, align 4, !dbg !1130
  %10 = icmp slt i32 %8, 2, !dbg !1131
  br i1 %10, label %11, label %14, !dbg !1132

11:                                               ; preds = %6
  %12 = and i32 %3, -7, !dbg !1133
  %13 = or disjoint i32 %12, 2, !dbg !1135
  store i32 %13, ptr %2, align 4, !dbg !1136
  br label %14, !dbg !1137

14:                                               ; preds = %6, %11, %1
  %15 = phi i32 [ %3, %6 ], [ %13, %11 ], [ %3, %1 ], !dbg !1138
  %16 = and i32 %15, 2, !dbg !1140
  %17 = icmp eq i32 %16, 0, !dbg !1141
  br i1 %17, label %81, label %18, !dbg !1142

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1143
  %20 = load float, ptr %19, align 4, !dbg !1145
  %21 = fadd float %20, -1.000000e+00, !dbg !1146
  store float %21, ptr %19, align 4, !dbg !1147
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !1148
  br i1 %22, label %25, label %23, !dbg !1150

23:                                               ; preds = %18
  %24 = or i32 %15, 8, !dbg !1151
  store i32 %24, ptr %2, align 4, !dbg !1153
  br label %25, !dbg !1154

25:                                               ; preds = %23, %18
  %26 = phi i32 [ %24, %23 ], [ %15, %18 ], !dbg !1155
  %27 = and i32 %26, 64, !dbg !1157
  %28 = icmp eq i32 %27, 0, !dbg !1158
  br i1 %28, label %39, label %29, !dbg !1159

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1160
  %31 = load float, ptr %30, align 4, !dbg !1160
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1162
  %33 = load float, ptr %32, align 4, !dbg !1163
  %34 = fadd float %31, %33, !dbg !1164
  store float %34, ptr %32, align 4, !dbg !1165
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1166
  %36 = load float, ptr %35, align 4, !dbg !1166
  %37 = fmul float %31, %36, !dbg !1167
  %38 = fadd float %31, %37, !dbg !1168
  store float %38, ptr %30, align 4, !dbg !1169
  br label %52, !dbg !1170

39:                                               ; preds = %25
  %40 = and i32 %26, 128, !dbg !1171
  %41 = icmp eq i32 %40, 0, !dbg !1173
  br i1 %41, label %52, label %42, !dbg !1174

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1175
  %44 = load float, ptr %43, align 4, !dbg !1175
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1177
  %46 = load float, ptr %45, align 4, !dbg !1178
  %47 = fsub float %46, %44, !dbg !1179
  store float %47, ptr %45, align 4, !dbg !1180
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1181
  %49 = load float, ptr %48, align 4, !dbg !1181
  %50 = fmul float %44, %49, !dbg !1182
  %51 = fadd float %44, %50, !dbg !1183
  store float %51, ptr %43, align 4, !dbg !1184
  br label %52, !dbg !1185

52:                                               ; preds = %39, %42, %29
  %53 = and i32 %26, 16, !dbg !1186
  %54 = icmp eq i32 %53, 0, !dbg !1188
  br i1 %54, label %65, label %55, !dbg !1189

55:                                               ; preds = %52
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1190
  %57 = load float, ptr %56, align 4, !dbg !1190
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1192
  %59 = load float, ptr %58, align 4, !dbg !1193
  %60 = fadd float %57, %59, !dbg !1194
  store float %60, ptr %58, align 4, !dbg !1195
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1196
  %62 = load float, ptr %61, align 4, !dbg !1196
  %63 = fcmp ult float %60, %62, !dbg !1198
  br i1 %63, label %81, label %64, !dbg !1199

64:                                               ; preds = %55
  store float %62, ptr %58, align 4, !dbg !1200
  br label %78, !dbg !1202

65:                                               ; preds = %52
  %66 = and i32 %26, 32, !dbg !1203
  %67 = icmp eq i32 %66, 0, !dbg !1205
  br i1 %67, label %81, label %68, !dbg !1206

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1207
  %70 = load float, ptr %69, align 4, !dbg !1207
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1209
  %72 = load float, ptr %71, align 4, !dbg !1210
  %73 = fsub float %72, %70, !dbg !1211
  store float %73, ptr %71, align 4, !dbg !1212
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1213
  %75 = load float, ptr %74, align 4, !dbg !1213
  %76 = fcmp ugt float %73, %75, !dbg !1215
  br i1 %76, label %81, label %77, !dbg !1216

77:                                               ; preds = %68
  store float %75, ptr %71, align 4, !dbg !1217
  br label %78, !dbg !1219

78:                                               ; preds = %77, %64
  %79 = phi i32 [ -17, %64 ], [ -49, %77 ]
  %80 = and i32 %26, %79, !dbg !1220
  store i32 %80, ptr %2, align 4, !dbg !1220
  br label %81, !dbg !1119

81:                                               ; preds = %78, %55, %68, %65, %14
  %82 = phi i32 [ %26, %65 ], [ %26, %55 ], [ %26, %68 ], [ %15, %14 ], [ %80, %78 ], !dbg !1221
  %83 = lshr i32 %82, 3, !dbg !1119
  %84 = and i32 %83, 1, !dbg !1119
  ret i32 %84, !dbg !1223
}

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_BuildQuad(ptr noundef %0, ptr noundef %1) local_unnamed_addr #3 !dbg !1225 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1249
    #dbg_assign(i1 poison, !1231, !DIExpression(), !1249, ptr %3, !DIExpression(), !1250)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1251
    #dbg_assign(i1 poison, !1232, !DIExpression(), !1251, ptr %4, !DIExpression(), !1250)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1252
    #dbg_assign(i1 poison, !1233, !DIExpression(), !1252, ptr %5, !DIExpression(), !1250)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1253
    #dbg_assign(i1 poison, !1234, !DIExpression(), !1253, ptr %6, !DIExpression(), !1250)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1254
    #dbg_assign(i1 poison, !1235, !DIExpression(), !1254, ptr %7, !DIExpression(), !1250)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1255
    #dbg_assign(i1 poison, !1236, !DIExpression(), !1255, ptr %8, !DIExpression(), !1250)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1256
    #dbg_assign(i1 poison, !1237, !DIExpression(), !1256, ptr %9, !DIExpression(), !1250)
  %10 = alloca %struct.EftUUpA, align 16, !DIAssignID !1257
    #dbg_assign(i1 poison, !1238, !DIExpression(), !1257, ptr %10, !DIExpression(), !1250)
  %11 = alloca %struct.Mtx44, align 4, !DIAssignID !1258
    #dbg_assign(i1 poison, !1246, !DIExpression(), !1258, ptr %11, !DIExpression(), !1250)
    #dbg_value(ptr %0, !1229, !DIExpression(), !1250)
    #dbg_value(ptr %1, !1230, !DIExpression(), !1250)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1259
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1260
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1261
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1262
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1263
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1264
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1265
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1266
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftShotFx_BuildQuad.up, i64 16, i1 false), !dbg !1267, !DIAssignID !1268
    #dbg_assign(i1 poison, !1238, !DIExpression(), !1268, ptr %10, !DIExpression(), !1250)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1269
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1270
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1271
    #dbg_value(ptr addrspace(271) %13, !1247, !DIExpression(), !1250)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1272
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1273
    #dbg_value(ptr addrspace(271) %15, !1248, !DIExpression(), !1250)
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1274
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !1275
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1276
  call void @Mtx_InverseRT(ptr noundef nonnull %11, ptr noundef %18) #8, !dbg !1277
  %19 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1278
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %19, ptr noundef %1) #8, !dbg !1279
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #8, !dbg !1280
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1281
  %21 = load float, ptr %20, align 4, !dbg !1281
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %21) #8, !dbg !1282
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef %1) #8, !dbg !1283
  %22 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftShotFx to ptr addrspace(271)), align 4, !dbg !1284
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !1285
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1286
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1287
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef %24, ptr noundef nonnull %25) #8, !dbg !1288
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #8, !dbg !1289
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1290
  %27 = load float, ptr %26, align 4, !dbg !1290
  %28 = fmul float %27, 5.000000e-01, !dbg !1291
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %10, float noundef %28) #8, !dbg !1292
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %7) #8, !dbg !1293
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %4, ptr noundef nonnull %7) #8, !dbg !1294
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %19) #8, !dbg !1295
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %8) #8, !dbg !1296
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #8, !dbg !1297
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %10, ptr noundef nonnull %6) #8, !dbg !1298
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #8, !dbg !1299
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1300
  %30 = load float, ptr %29, align 4, !dbg !1300
  %31 = fmul float %30, 5.000000e-01, !dbg !1301
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %31) #8, !dbg !1302
  call void @Vec4_Add(ptr noundef %0, ptr noundef nonnull %8, ptr noundef nonnull %7) #8, !dbg !1303
  call void @Vec4_Sub(ptr noundef nonnull %14, ptr noundef nonnull %8, ptr noundef nonnull %7) #8, !dbg !1304
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !1305
  store float 1.000000e+00, ptr addrspace(271) %32, align 4, !dbg !1306
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1307
  store float 1.000000e+00, ptr %33, align 4, !dbg !1308
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %9) #8, !dbg !1309
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #8, !dbg !1310
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %10, ptr noundef nonnull %6) #8, !dbg !1311
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #8, !dbg !1312
  %34 = load float, ptr %29, align 4, !dbg !1313
  %35 = fmul float %34, 5.000000e-01, !dbg !1314
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %35) #8, !dbg !1315
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1316
  call void @Vec4_Add(ptr noundef nonnull %36, ptr noundef nonnull %9, ptr noundef nonnull %7) #8, !dbg !1317
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef nonnull %9, ptr noundef nonnull %7) #8, !dbg !1318
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !1319
  store float 1.000000e+00, ptr addrspace(271) %37, align 4, !dbg !1320
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1321
  store float 1.000000e+00, ptr %38, align 4, !dbg !1322
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1323
  ret void, !dbg !1324
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_DrawQuad(ptr noundef %0, ptr dead_on_return readnone captures(none) %1, i8 noundef %2, i8 noundef %3, i8 noundef %4, i8 noundef %5, ptr noundef readonly captures(none) %6, i8 noundef %7) local_unnamed_addr #3 !dbg !1325 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1360
    #dbg_assign(i1 poison, !1338, !DIExpression(), !1360, ptr %9, !DIExpression(), !1361)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1362
    #dbg_assign(i1 poison, !1339, !DIExpression(), !1362, ptr %10, !DIExpression(), !1361)
  %11 = alloca [4 x %struct.EftUIVec], align 16, !DIAssignID !1363
    #dbg_assign(i1 poison, !1340, !DIExpression(), !1363, ptr %11, !DIExpression(), !1361)
    #dbg_value(ptr %0, !1330, !DIExpression(), !1361)
    #dbg_value(ptr poison, !1331, !DIExpression(DW_OP_deref), !1361)
    #dbg_value(i8 %2, !1332, !DIExpression(), !1361)
    #dbg_value(i8 %3, !1333, !DIExpression(), !1361)
    #dbg_value(i8 %4, !1334, !DIExpression(), !1361)
    #dbg_value(i8 %5, !1335, !DIExpression(), !1361)
    #dbg_value(ptr %6, !1336, !DIExpression(), !1361)
    #dbg_value(i8 %7, !1337, !DIExpression(), !1361)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1364
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1365
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1366
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #8, !dbg !1367
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1368
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #8, !dbg !1369
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1370
  call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #8, !dbg !1371
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1372
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #8, !dbg !1373
  call void @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef %0, ptr noundef nonnull %10, i32 noundef 4) #8, !dbg !1374
    #dbg_value(i64 0, !1359, !DIExpression(), !1361)
    #dbg_value(ptr %11, !1375, !DIExpression(), !1382)
    #dbg_value(i32 4, !1381, !DIExpression(), !1382)
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !1387
  %16 = load i32, ptr %15, align 8, !dbg !1387
  %17 = icmp slt i32 %16, 1, !dbg !1387
  br i1 %17, label %243, label %64, !dbg !1389

18:                                               ; preds = %68
    #dbg_value(i64 1, !1359, !DIExpression(), !1361)
  %19 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1391
    #dbg_value(ptr %19, !1375, !DIExpression(), !1382)
    #dbg_value(i32 4, !1381, !DIExpression(), !1382)
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !1387
  %21 = load i32, ptr %20, align 8, !dbg !1387
  %22 = icmp slt i32 %21, 1, !dbg !1387
  br i1 %22, label %243, label %23, !dbg !1392

23:                                               ; preds = %18
  %24 = load i32, ptr %19, align 16, !dbg !1393
  %25 = add i32 %24, -65520, !dbg !1395
  %26 = icmp ult i32 %25, -65519, !dbg !1395
  br i1 %26, label %243, label %27, !dbg !1395

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !1396
  %29 = load i32, ptr %28, align 4, !dbg !1396
  %30 = add i32 %29, -65520, !dbg !1398
  %31 = icmp ult i32 %30, -65519, !dbg !1398
    #dbg_value(i64 1, !1359, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1361)
  br i1 %31, label %243, label %32, !dbg !1398

32:                                               ; preds = %27
    #dbg_value(i64 2, !1359, !DIExpression(), !1361)
  %33 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1391
    #dbg_value(ptr %33, !1375, !DIExpression(), !1382)
    #dbg_value(i32 4, !1381, !DIExpression(), !1382)
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !1387
  %35 = load i32, ptr %34, align 8, !dbg !1387
  %36 = icmp slt i32 %35, 1, !dbg !1387
  br i1 %36, label %243, label %37, !dbg !1399

37:                                               ; preds = %32
  %38 = load i32, ptr %33, align 16, !dbg !1393
  %39 = add i32 %38, -65520, !dbg !1400
  %40 = icmp ult i32 %39, -65519, !dbg !1400
  br i1 %40, label %243, label %41, !dbg !1400

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !1396
  %43 = load i32, ptr %42, align 4, !dbg !1396
  %44 = add i32 %43, -65520, !dbg !1401
  %45 = icmp ult i32 %44, -65519, !dbg !1401
    #dbg_value(i64 2, !1359, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1361)
  br i1 %45, label %243, label %46, !dbg !1401

46:                                               ; preds = %41
    #dbg_value(i64 3, !1359, !DIExpression(), !1361)
  %47 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1391
    #dbg_value(ptr %47, !1375, !DIExpression(), !1382)
    #dbg_value(i32 4, !1381, !DIExpression(), !1382)
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !1387
  %49 = load i32, ptr %48, align 8, !dbg !1387
  %50 = icmp slt i32 %49, 1, !dbg !1387
  br i1 %50, label %243, label %51, !dbg !1402

51:                                               ; preds = %46
  %52 = load i32, ptr %47, align 16, !dbg !1393
  %53 = add i32 %52, -65520, !dbg !1403
  %54 = icmp ult i32 %53, -65519, !dbg !1403
  br i1 %54, label %243, label %55, !dbg !1403

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !1396
  %57 = load i32, ptr %56, align 4, !dbg !1396
  %58 = add i32 %57, -65520, !dbg !1404
  %59 = icmp ult i32 %58, -65519, !dbg !1404
    #dbg_value(i64 3, !1359, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1361)
  br i1 %59, label %243, label %60, !dbg !1404

60:                                               ; preds = %55
    #dbg_value(i64 4, !1359, !DIExpression(), !1361)
  %61 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1405
    #dbg_value(ptr addrspace(271) %61, !1349, !DIExpression(), !1361)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 144, !dbg !1406
  store ptr addrspace(271) %62, ptr @gOtCur, align 4, !dbg !1407
  %63 = icmp eq ptr addrspace(271) %61, null, !dbg !1408
  br i1 %63, label %243, label %73, !dbg !1410

64:                                               ; preds = %8
  %65 = load i32, ptr %11, align 16, !dbg !1393
  %66 = add i32 %65, -65520, !dbg !1411
  %67 = icmp ult i32 %66, -65519, !dbg !1411
  br i1 %67, label %243, label %68, !dbg !1411

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1396
  %70 = load i32, ptr %69, align 4, !dbg !1396
  %71 = add i32 %70, -65520, !dbg !1412
  %72 = icmp ult i32 %71, -65519, !dbg !1412
    #dbg_value(i64 0, !1359, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1361)
  br i1 %72, label %243, label %18, !dbg !1412

73:                                               ; preds = %60
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 32, !dbg !1413
  store i64 92, ptr addrspace(271) %74, align 8, !dbg !1414
  store i32 536870920, ptr addrspace(271) %61, align 8, !dbg !1415
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !1416
  store i32 268435456, ptr addrspace(271) %75, align 8, !dbg !1417
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 12, !dbg !1418
  store i32 1342177288, ptr addrspace(271) %76, align 4, !dbg !1419
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !1420
  store i64 -2017612633061949439, ptr addrspace(271) %77, align 8, !dbg !1421
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 24, !dbg !1422
  store i64 18599481537995104, ptr addrspace(271) %78, align 8, !dbg !1423
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !1424
  store i32 0, ptr addrspace(271) %79, align 4, !dbg !1425
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 48, !dbg !1426
  store i8 %2, ptr addrspace(271) %80, align 8, !dbg !1427
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 49, !dbg !1428
  store i8 %3, ptr addrspace(271) %81, align 1, !dbg !1429
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 50, !dbg !1430
  store i8 %4, ptr addrspace(271) %82, align 2, !dbg !1431
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 51, !dbg !1432
  store i8 %5, ptr addrspace(271) %83, align 1, !dbg !1433
  %84 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1434
  %85 = load float, ptr %84, align 8, !dbg !1435
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 52, !dbg !1436
  store float %85, ptr addrspace(271) %86, align 4, !dbg !1437
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 72, !dbg !1438
  store i8 %2, ptr addrspace(271) %87, align 8, !dbg !1439
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 73, !dbg !1440
  store i8 %3, ptr addrspace(271) %88, align 1, !dbg !1441
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 74, !dbg !1442
  store i8 %4, ptr addrspace(271) %89, align 2, !dbg !1443
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 75, !dbg !1444
  store i8 %5, ptr addrspace(271) %90, align 1, !dbg !1445
  %91 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1446
  %92 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !1447
  %93 = load float, ptr %92, align 8, !dbg !1448
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 76, !dbg !1449
  store float %93, ptr addrspace(271) %94, align 4, !dbg !1450
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 96, !dbg !1451
  store i8 %2, ptr addrspace(271) %95, align 8, !dbg !1452
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 97, !dbg !1453
  store i8 %3, ptr addrspace(271) %96, align 1, !dbg !1454
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 98, !dbg !1455
  store i8 %4, ptr addrspace(271) %97, align 2, !dbg !1456
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 99, !dbg !1457
  store i8 %5, ptr addrspace(271) %98, align 1, !dbg !1458
  %99 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1459
  %100 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !1460
  %101 = load float, ptr %100, align 8, !dbg !1461
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 100, !dbg !1462
  store float %101, ptr addrspace(271) %102, align 4, !dbg !1463
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 120, !dbg !1464
  store i8 %2, ptr addrspace(271) %103, align 8, !dbg !1465
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 121, !dbg !1466
  store i8 %3, ptr addrspace(271) %104, align 1, !dbg !1467
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 122, !dbg !1468
  store i8 %4, ptr addrspace(271) %105, align 2, !dbg !1469
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 123, !dbg !1470
  store i8 %5, ptr addrspace(271) %106, align 1, !dbg !1471
  %107 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1472
  %108 = getelementptr inbounds nuw i8, ptr %9, i64 56, !dbg !1473
  %109 = load float, ptr %108, align 8, !dbg !1474
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 124, !dbg !1475
  store float %109, ptr addrspace(271) %110, align 4, !dbg !1476
  %111 = load float, ptr %9, align 16, !dbg !1477
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 56, !dbg !1478
  store float %111, ptr addrspace(271) %112, align 8, !dbg !1479
  %113 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1480
  %114 = load float, ptr %113, align 4, !dbg !1481
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 60, !dbg !1482
  store float %114, ptr addrspace(271) %115, align 4, !dbg !1483
  %116 = load float, ptr %91, align 16, !dbg !1484
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 80, !dbg !1485
  store float %116, ptr addrspace(271) %117, align 8, !dbg !1486
  %118 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1487
  %119 = load float, ptr %118, align 4, !dbg !1488
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 84, !dbg !1489
  store float %119, ptr addrspace(271) %120, align 4, !dbg !1490
  %121 = load float, ptr %99, align 16, !dbg !1491
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 104, !dbg !1492
  store float %121, ptr addrspace(271) %122, align 8, !dbg !1493
  %123 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !1494
  %124 = load float, ptr %123, align 4, !dbg !1495
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 108, !dbg !1496
  store float %124, ptr addrspace(271) %125, align 4, !dbg !1497
  %126 = load float, ptr %107, align 16, !dbg !1498
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 128, !dbg !1499
  store float %126, ptr addrspace(271) %127, align 8, !dbg !1500
  %128 = getelementptr inbounds nuw i8, ptr %9, i64 52, !dbg !1501
  %129 = load float, ptr %128, align 4, !dbg !1502
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 132, !dbg !1503
  store float %129, ptr addrspace(271) %130, align 4, !dbg !1504
  %131 = load i32, ptr %11, align 16, !dbg !1505
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 64, !dbg !1506
  %133 = load i64, ptr addrspace(271) %132, align 8, !dbg !1507
  %134 = and i32 %131, 65535, !dbg !1507
  %135 = zext nneg i32 %134 to i64, !dbg !1507
  %136 = and i64 %133, -65536, !dbg !1507
  %137 = or disjoint i64 %136, %135, !dbg !1508
  store i64 %137, ptr addrspace(271) %132, align 8, !dbg !1509
  %138 = load i32, ptr %69, align 4, !dbg !1510
  %139 = shl i32 %138, 16, !dbg !1511
  %140 = zext i32 %139 to i64, !dbg !1511
  %141 = and i64 %137, -4294901761, !dbg !1511
  %142 = or disjoint i64 %141, %140, !dbg !1512
  store i64 %142, ptr addrspace(271) %132, align 8, !dbg !1513
  %143 = load i32, ptr %15, align 8, !dbg !1514
  %144 = and i32 %143, 16777215, !dbg !1515
  %145 = zext nneg i32 %144 to i64, !dbg !1515
  %146 = shl nuw nsw i64 %145, 32, !dbg !1515
  %147 = and i64 %142, 4294967295, !dbg !1515
  %148 = or disjoint i64 %146, %147, !dbg !1516
  %149 = or disjoint i64 %148, -72057594037927936, !dbg !1517
  store i64 %149, ptr addrspace(271) %132, align 8, !dbg !1518
  %150 = load i32, ptr %19, align 16, !dbg !1519
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 88, !dbg !1520
  %152 = load i64, ptr addrspace(271) %151, align 8, !dbg !1521
  %153 = and i32 %150, 65535, !dbg !1521
  %154 = zext nneg i32 %153 to i64, !dbg !1521
  %155 = and i64 %152, -65536, !dbg !1521
  %156 = or disjoint i64 %155, %154, !dbg !1522
  store i64 %156, ptr addrspace(271) %151, align 8, !dbg !1523
  %157 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !1524
  %158 = load i32, ptr %157, align 4, !dbg !1524
  %159 = shl i32 %158, 16, !dbg !1525
  %160 = zext i32 %159 to i64, !dbg !1525
  %161 = and i64 %156, -4294901761, !dbg !1525
  %162 = or disjoint i64 %161, %160, !dbg !1526
  store i64 %162, ptr addrspace(271) %151, align 8, !dbg !1527
  %163 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !1528
  %164 = load i32, ptr %163, align 8, !dbg !1528
  %165 = and i32 %164, 16777215, !dbg !1529
  %166 = zext nneg i32 %165 to i64, !dbg !1529
  %167 = shl nuw nsw i64 %166, 32, !dbg !1529
  %168 = and i64 %162, 4294967295, !dbg !1529
  %169 = or disjoint i64 %167, %168, !dbg !1530
  %170 = or disjoint i64 %169, -72057594037927936, !dbg !1531
  store i64 %170, ptr addrspace(271) %151, align 8, !dbg !1532
  %171 = load i32, ptr %33, align 16, !dbg !1533
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 112, !dbg !1534
  %173 = load i64, ptr addrspace(271) %172, align 8, !dbg !1535
  %174 = and i32 %171, 65535, !dbg !1535
  %175 = zext nneg i32 %174 to i64, !dbg !1535
  %176 = and i64 %173, -65536, !dbg !1535
  %177 = or disjoint i64 %176, %175, !dbg !1536
  store i64 %177, ptr addrspace(271) %172, align 8, !dbg !1537
  %178 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !1538
  %179 = load i32, ptr %178, align 4, !dbg !1538
  %180 = shl i32 %179, 16, !dbg !1539
  %181 = zext i32 %180 to i64, !dbg !1539
  %182 = and i64 %177, -4294901761, !dbg !1539
  %183 = or disjoint i64 %182, %181, !dbg !1540
  store i64 %183, ptr addrspace(271) %172, align 8, !dbg !1541
  %184 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !1542
  %185 = load i32, ptr %184, align 8, !dbg !1542
  %186 = and i32 %185, 16777215, !dbg !1543
  %187 = zext nneg i32 %186 to i64, !dbg !1543
  %188 = shl nuw nsw i64 %187, 32, !dbg !1543
  %189 = and i64 %183, 4294967295, !dbg !1543
  %190 = or disjoint i64 %188, %189, !dbg !1544
  %191 = or disjoint i64 %190, -72057594037927936, !dbg !1545
  store i64 %191, ptr addrspace(271) %172, align 8, !dbg !1546
  %192 = load i32, ptr %47, align 16, !dbg !1547
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 136, !dbg !1548
  %194 = load i64, ptr addrspace(271) %193, align 8, !dbg !1549
  %195 = and i32 %192, 65535, !dbg !1549
  %196 = zext nneg i32 %195 to i64, !dbg !1549
  %197 = and i64 %194, -65536, !dbg !1549
  %198 = or disjoint i64 %197, %196, !dbg !1550
  store i64 %198, ptr addrspace(271) %193, align 8, !dbg !1551
  %199 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !1552
  %200 = load i32, ptr %199, align 4, !dbg !1552
  %201 = shl i32 %200, 16, !dbg !1553
  %202 = zext i32 %201 to i64, !dbg !1553
  %203 = and i64 %198, -4294901761, !dbg !1553
  %204 = or disjoint i64 %203, %202, !dbg !1554
  store i64 %204, ptr addrspace(271) %193, align 8, !dbg !1555
  %205 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !1556
  %206 = load i32, ptr %205, align 8, !dbg !1556
  %207 = and i32 %206, 16777215, !dbg !1557
  %208 = zext nneg i32 %207 to i64, !dbg !1557
  %209 = shl nuw nsw i64 %208, 32, !dbg !1557
  %210 = and i64 %204, 4294967295, !dbg !1557
  %211 = or disjoint i64 %209, %210, !dbg !1558
  %212 = or disjoint i64 %211, -72057594037927936, !dbg !1559
  store i64 %212, ptr addrspace(271) %193, align 8, !dbg !1560
  %213 = load i32, ptr %15, align 8, !dbg !1561
  %214 = load i32, ptr %163, align 8, !dbg !1562
  %215 = add nsw i32 %214, %213, !dbg !1563
  %216 = load i32, ptr %184, align 8, !dbg !1564
  %217 = add nsw i32 %215, %216, !dbg !1565
  %218 = load i32, ptr %205, align 8, !dbg !1566
  %219 = add nsw i32 %217, %218, !dbg !1567
  %220 = ashr i32 %219, 10, !dbg !1568
    #dbg_value(i32 %220, !1358, !DIExpression(), !1361)
  %221 = load i64, ptr %6, align 8, !dbg !1569
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 40, !dbg !1570
  store i64 %221, ptr addrspace(271) %222, align 8, !dbg !1571
  %223 = zext i8 %7 to i32, !dbg !1572
    #dbg_value(i32 %223, !1357, !DIExpression(), !1361)
  %224 = icmp ugt i8 %7, 1, !dbg !1573
  %225 = add nsw i32 %223, -2
  %226 = select i1 %224, i32 %225, i32 %223, !dbg !1575
    #dbg_value(i32 %226, !1357, !DIExpression(), !1361)
  %227 = icmp slt i32 %220, 0, !dbg !1576
  br i1 %227, label %228, label %230, !dbg !1578

228:                                              ; preds = %73
  %229 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1579
    #dbg_value(ptr addrspace(271) %239, !1350, !DIExpression(), !1361)
  br label %237, !dbg !1581

230:                                              ; preds = %73
  %231 = icmp samesign ugt i32 %220, 4095, !dbg !1582
  %232 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1584
    #dbg_value(ptr addrspace(271) %239, !1350, !DIExpression(), !1361)
    #dbg_value(ptr addrspace(271) %239, !1350, !DIExpression(), !1361)
  br i1 %231, label %233, label %235, !dbg !1585

233:                                              ; preds = %230
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 65520, !dbg !1586
  br label %237, !dbg !1588

235:                                              ; preds = %230
  %236 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %232, i32 %220, !dbg !1589
  br label %237

237:                                              ; preds = %233, %235, %228
  %238 = phi ptr addrspace(271) [ %234, %233 ], [ %236, %235 ], [ %229, %228 ]
  %239 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %238, i32 %226, !dbg !1591
    #dbg_value(ptr addrspace(271) %239, !1350, !DIExpression(), !1361)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 4, !dbg !1592
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !1592
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 4, !dbg !1593
  store ptr addrspace(271) %61, ptr addrspace(271) %242, align 4, !dbg !1594
  store ptr addrspace(271) %61, ptr addrspace(271) %240, align 4, !dbg !1595
  br label %243, !dbg !1596

243:                                              ; preds = %64, %8, %68, %18, %23, %27, %32, %37, %41, %46, %51, %55, %60, %237
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1596
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1596
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1596
  ret void, !dbg !1597
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_SpawnBodyLines(i32 noundef %0, float noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !1598 {
  %4 = alloca %union.EftUVec, align 16, !DIAssignID !1639
    #dbg_assign(i1 poison, !1605, !DIExpression(), !1639, ptr %4, !DIExpression(), !1640)
  %5 = alloca %union.EftUVec, align 16, !DIAssignID !1641
    #dbg_assign(i1 poison, !1606, !DIExpression(), !1641, ptr %5, !DIExpression(), !1640)
  %6 = alloca %union.EftUVec, align 16, !DIAssignID !1642
    #dbg_assign(i1 poison, !1607, !DIExpression(), !1642, ptr %6, !DIExpression(), !1640)
  %7 = alloca %union.EftUVec, align 16, !DIAssignID !1643
    #dbg_assign(i1 poison, !1608, !DIExpression(), !1643, ptr %7, !DIExpression(), !1640)
  %8 = alloca %union.EftUVec, align 16, !DIAssignID !1644
    #dbg_assign(i1 poison, !1609, !DIExpression(), !1644, ptr %8, !DIExpression(), !1640)
    #dbg_assign(i1 poison, !1637, !DIExpression(), !1645, ptr poison, !DIExpression(), !1646)
    #dbg_assign(i1 poison, !1638, !DIExpression(), !1647, ptr poison, !DIExpression(), !1646)
  %9 = alloca %union.EftUVec, align 16
  %10 = alloca %union.EftUVec, align 16
    #dbg_value(i32 %0, !1602, !DIExpression(), !1640)
    #dbg_value(float %1, !1603, !DIExpression(), !1640)
    #dbg_value(i32 %2, !1604, !DIExpression(), !1640)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1648
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1649
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1650
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1651
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1652
  %11 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1653
  %12 = fmul float %11, 0x3FA9999980000000, !dbg !1654
  %13 = fmul float %12, 5.000000e+00, !dbg !1655
    #dbg_value(float %13, !1610, !DIExpression(), !1640)
    #dbg_value(i32 0, !1617, !DIExpression(), !1640)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 12
  br label %23, !dbg !1656

23:                                               ; preds = %3, %113
  %24 = phi i64 [ 0, %3 ], [ %114, %113 ]
    #dbg_value(i64 %24, !1617, !DIExpression(), !1640)
  %25 = getelementptr inbounds nuw %struct.EftShotFxSeg, ptr @gEftShotFxSegs, i64 %24, !dbg !1657
  %26 = load i32, ptr %25, align 8, !dbg !1658
  %27 = icmp eq i32 %26, 4, !dbg !1659
  br i1 %27, label %116, label %28, !dbg !1660

28:                                               ; preds = %23
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %26, ptr noundef nonnull %4) #8, !dbg !1661
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %4) #8, !dbg !1662
  %29 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1663
  %30 = load i32, ptr %29, align 4, !dbg !1663
  %31 = icmp sgt i32 %30, -1, !dbg !1665
  br i1 %31, label %32, label %44, !dbg !1666

32:                                               ; preds = %28
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %30, ptr noundef nonnull %7) #8, !dbg !1667
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %4) #8, !dbg !1669
  %33 = call float @Vec3_Length(ptr noundef nonnull %7) #8, !dbg !1670
    #dbg_value(float %33, !1614, !DIExpression(), !1640)
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !1671
  %35 = load float, ptr %34, align 8, !dbg !1671
  %36 = fcmp ogt float %33, %35, !dbg !1673
  br i1 %36, label %37, label %44, !dbg !1674

37:                                               ; preds = %32
  %38 = fdiv float %33, %35, !dbg !1675
  %39 = fadd float %38, 1.000000e+00, !dbg !1677
  %40 = fptosi float %39 to i32, !dbg !1678
    #dbg_value(i32 %40, !1618, !DIExpression(), !1640)
  %41 = sitofp i32 %40 to float, !dbg !1679
  %42 = fdiv float 1.000000e+00, %41, !dbg !1680
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef nonnull %7, float noundef %42) #8, !dbg !1681
    #dbg_value(i32 0, !1619, !DIExpression(), !1640)
  %43 = icmp sgt i32 %40, 0, !dbg !1682
  br i1 %43, label %45, label %113, !dbg !1683

44:                                               ; preds = %28, %32
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #8, !dbg !1684
  br label %45

45:                                               ; preds = %44, %37
  %46 = phi i32 [ %40, %37 ], [ 1, %44 ]
  %47 = getelementptr inbounds nuw i8, ptr %25, i64 20
  %48 = getelementptr inbounds nuw i8, ptr %25, i64 12
  %49 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %50 = load i32, ptr %47, align 4, !dbg !1685
  br label %51, !dbg !1683

51:                                               ; preds = %45, %109
  %52 = phi i32 [ %50, %45 ], [ %110, %109 ], !dbg !1685
  %53 = phi i32 [ 0, %45 ], [ %111, %109 ]
    #dbg_value(i32 %53, !1619, !DIExpression(), !1640)
  %54 = sitofp i32 %52 to float, !dbg !1686
  %55 = fdiv float 0x401921FB40000000, %54, !dbg !1687
    #dbg_value(float %55, !1611, !DIExpression(), !1640)
  %56 = call i32 @Port_Rand() #8, !dbg !1688
  %57 = sitofp i32 %56 to float, !dbg !1689
  %58 = fdiv float %57, 0x41DFFFFFE0000000, !dbg !1690
  %59 = fmul float %58, 0x401921FB40000000, !dbg !1691
    #dbg_value(float %59, !1612, !DIExpression(), !1640)
  %60 = load float, ptr %5, align 16, !dbg !1692
  %61 = uitofp nneg i32 %53 to float, !dbg !1693
  %62 = load float, ptr %6, align 16, !dbg !1694
  %63 = fmul float %62, %61, !dbg !1695
  %64 = fadd float %60, %63, !dbg !1696
  store float %64, ptr %4, align 16, !dbg !1697, !DIAssignID !1698
    #dbg_assign(float %64, !1605, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1698, ptr %4, !DIExpression(), !1640)
  %65 = load float, ptr %14, align 4, !dbg !1699
  %66 = load float, ptr %15, align 4, !dbg !1700
  %67 = fmul float %66, %61, !dbg !1701
  %68 = fadd float %65, %67, !dbg !1702
  store float %68, ptr %16, align 4, !dbg !1703, !DIAssignID !1704
    #dbg_assign(float %68, !1605, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1704, ptr %16, !DIExpression(), !1640)
  %69 = load float, ptr %17, align 8, !dbg !1705
  %70 = load float, ptr %18, align 8, !dbg !1706
  %71 = fmul float %70, %61, !dbg !1707
  %72 = fadd float %69, %71, !dbg !1708
  store float %72, ptr %19, align 8, !dbg !1709, !DIAssignID !1710
    #dbg_assign(float %72, !1605, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1710, ptr %19, !DIExpression(), !1640)
    #dbg_value(i32 0, !1620, !DIExpression(), !1640)
  %73 = load i32, ptr %47, align 4, !dbg !1711
  %74 = icmp sgt i32 %73, 0, !dbg !1712
  br i1 %74, label %75, label %109, !dbg !1713

75:                                               ; preds = %51, %75
  %76 = phi i32 [ %106, %75 ], [ 0, %51 ]
    #dbg_value(i32 %76, !1620, !DIExpression(), !1640)
  %77 = call i32 @Port_Rand() #8, !dbg !1714
  %78 = sitofp i32 %77 to float, !dbg !1715
  %79 = fdiv float %78, 0x41DFFFFFE0000000, !dbg !1716
  %80 = load float, ptr %48, align 4, !dbg !1717
  %81 = fadd float %80, %79, !dbg !1718
  %82 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1719
  %83 = fmul float %82, 0x3FA9999980000000, !dbg !1720
  %84 = fmul float %81, %83, !dbg !1721
    #dbg_value(float %84, !1613, !DIExpression(), !1640)
  %85 = call i32 @Port_Rand() #8, !dbg !1722
  %86 = sitofp i32 %85 to float, !dbg !1723
  %87 = fdiv float %86, 0x41DFFFFFE0000000, !dbg !1724
  %88 = fmul float %87, 5.000000e-01, !dbg !1725
  %89 = load float, ptr %49, align 8, !dbg !1726
  %90 = fadd float %89, %88, !dbg !1727
  %91 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1728
  %92 = fmul float %91, 0x3FA9999980000000, !dbg !1729
  %93 = fmul float %92, %90, !dbg !1730
    #dbg_value(float %93, !1615, !DIExpression(), !1640)
  %94 = uitofp nneg i32 %76 to float, !dbg !1731
  %95 = fmul float %55, %94, !dbg !1732
  %96 = fadd float %59, %95, !dbg !1733
  %97 = call float @EftMath_WrapAngle(float noundef %96) #8, !dbg !1734
    #dbg_value(float %97, !1616, !DIExpression(), !1640)
  %98 = call float @Mathf_SinFast(float noundef %97) #8, !dbg !1735
  store float %98, ptr %8, align 16, !dbg !1736, !DIAssignID !1737
    #dbg_assign(float %98, !1609, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1737, ptr %8, !DIExpression(), !1640)
  %99 = call float @Mathf_CosFast(float noundef %97) #8, !dbg !1738
  store float %99, ptr %20, align 4, !dbg !1739, !DIAssignID !1740
    #dbg_assign(float %99, !1609, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1740, ptr %20, !DIExpression(), !1640)
  store float 0.000000e+00, ptr %21, align 8, !dbg !1741, !DIAssignID !1742
    #dbg_assign(float 0.000000e+00, !1609, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1742, ptr %21, !DIExpression(), !1640)
  store float 1.000000e+00, ptr %22, align 4, !dbg !1743, !DIAssignID !1744
    #dbg_assign(float 1.000000e+00, !1609, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1744, ptr %22, !DIExpression(), !1640)
  %100 = fmul float %93, 1.500000e+00, !dbg !1745
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %100) #8, !dbg !1746
    #dbg_value(i32 %2, !1621, !DIExpression(), !1646)
    #dbg_value(i32 36, !1629, !DIExpression(), !1646)
    #dbg_value(float %1, !1630, !DIExpression(), !1646)
  %101 = call i32 @Port_Rand() #8, !dbg !1747
  %102 = srem i32 %101, 16, !dbg !1748
  %103 = sub nsw i32 96, %102, !dbg !1749
    #dbg_value(i32 %103, !1631, !DIExpression(), !1646)
    #dbg_value(float 0x3FD3333320000000, !1632, !DIExpression(), !1646)
    #dbg_value(float 0.000000e+00, !1633, !DIExpression(), !1646)
    #dbg_value(float 0.000000e+00, !1634, !DIExpression(), !1646)
  %104 = fmul float %84, 2.000000e+00, !dbg !1750
    #dbg_value(float %104, !1635, !DIExpression(), !1646)
    #dbg_value(float %13, !1636, !DIExpression(), !1646)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1751
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %8, i64 16, i1 false), !dbg !1752, !DIAssignID !1753
    #dbg_assign(i1 poison, !1637, !DIExpression(), !1753, ptr poison, !DIExpression(), !1646)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1751
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false), !dbg !1754, !DIAssignID !1755
    #dbg_assign(i1 poison, !1638, !DIExpression(), !1755, ptr poison, !DIExpression(), !1646)
  %105 = uitofp nneg i32 %103 to float, !dbg !1756
  call void @EftShotFx_Add(ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10, float noundef %13, float noundef %104, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0x3FD3333320000000, float noundef %105, float noundef %1, i8 noundef 0, i8 noundef 0, i32 noundef 36, i32 noundef %2) #9, !dbg !1751
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1751
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1751
  %106 = add nuw nsw i32 %76, 1, !dbg !1757
    #dbg_value(i32 %106, !1620, !DIExpression(), !1640)
  %107 = load i32, ptr %47, align 4, !dbg !1711
  %108 = icmp slt i32 %106, %107, !dbg !1758
  br i1 %108, label %75, label %109, !dbg !1759, !llvm.loop !1760

109:                                              ; preds = %75, %51
  %110 = phi i32 [ %73, %51 ], [ %107, %75 ]
  %111 = add nuw nsw i32 %53, 1, !dbg !1763
    #dbg_value(i32 %111, !1619, !DIExpression(), !1640)
  %112 = icmp eq i32 %111, %46, !dbg !1764
  br i1 %112, label %113, label %51, !dbg !1765, !llvm.loop !1766

113:                                              ; preds = %109, %37
  %114 = add nuw nsw i64 %24, 1, !dbg !1769
    #dbg_value(i64 %114, !1617, !DIExpression(), !1640)
  %115 = icmp eq i64 %114, 23, !dbg !1770
  br i1 %115, label %116, label %23, !dbg !1771, !llvm.loop !1772

116:                                              ; preds = %113, %23
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1775
  ret void, !dbg !1776
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_SpawnVanishColumn(i32 noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !1777 {
  %3 = alloca %struct.EftUUpB, align 16, !DIAssignID !1830
    #dbg_assign(i1 poison, !1783, !DIExpression(), !1830, ptr %3, !DIExpression(), !1831)
  %4 = alloca %union.EftUVec, align 16, !DIAssignID !1832
    #dbg_assign(i1 poison, !1791, !DIExpression(), !1832, ptr %4, !DIExpression(), !1831)
  %5 = alloca %union.EftUVec, align 16, !DIAssignID !1833
    #dbg_assign(i1 poison, !1792, !DIExpression(), !1833, ptr %5, !DIExpression(), !1831)
  %6 = alloca %union.EftUVec, align 16, !DIAssignID !1834
    #dbg_assign(i1 poison, !1793, !DIExpression(), !1834, ptr %6, !DIExpression(), !1831)
  %7 = alloca %union.EftUVec, align 16, !DIAssignID !1835
    #dbg_assign(i1 poison, !1794, !DIExpression(), !1835, ptr %7, !DIExpression(), !1831)
  %8 = alloca %union.EftUVec, align 16, !DIAssignID !1836
    #dbg_assign(i1 poison, !1795, !DIExpression(), !1836, ptr %8, !DIExpression(), !1831)
  %9 = alloca %union.EftUVec, align 16, !DIAssignID !1837
    #dbg_assign(i1 poison, !1796, !DIExpression(), !1837, ptr %9, !DIExpression(), !1831)
  %10 = alloca %union.EftUVec, align 16, !DIAssignID !1838
    #dbg_assign(i1 poison, !1797, !DIExpression(), !1838, ptr %10, !DIExpression(), !1831)
  %11 = alloca %union.EftUVec, align 16, !DIAssignID !1839
    #dbg_assign(i1 poison, !1798, !DIExpression(), !1839, ptr %11, !DIExpression(), !1831)
  %12 = alloca %union.EftUVec, align 16, !DIAssignID !1840
    #dbg_assign(i1 poison, !1799, !DIExpression(), !1840, ptr %12, !DIExpression(), !1831)
    #dbg_assign(i1 poison, !1828, !DIExpression(), !1841, ptr poison, !DIExpression(), !1842)
    #dbg_assign(i1 poison, !1829, !DIExpression(), !1843, ptr poison, !DIExpression(), !1842)
  %13 = alloca %union.EftUVec, align 16
  %14 = alloca %union.EftUVec, align 16
    #dbg_value(i32 %0, !1781, !DIExpression(), !1831)
    #dbg_value(float %1, !1782, !DIExpression(), !1831)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1844
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftShotFx_SpawnVanishColumn.up, i64 16, i1 false), !dbg !1845, !DIAssignID !1846
    #dbg_assign(i1 poison, !1783, !DIExpression(), !1846, ptr %3, !DIExpression(), !1831)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1847
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1848
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1849
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1850
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1851
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1852
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1853
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1854
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1855
  %15 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1856
  %16 = fmul float %15, 5.000000e-01, !dbg !1857
    #dbg_value(float %16, !1800, !DIExpression(), !1831)
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 3, ptr noundef nonnull %6) #8, !dbg !1858
  %17 = fmul float %16, 5.000000e-01, !dbg !1859
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %3, float noundef %17) #8, !dbg !1860
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %6) #8, !dbg !1861
  %18 = fmul float %16, -5.000000e-01, !dbg !1862
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %3, float noundef %18) #8, !dbg !1863
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %6) #8, !dbg !1864
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %4) #8, !dbg !1865
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #8, !dbg !1866
  %19 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1867
  %20 = fmul float %19, 0x3FA9999980000000, !dbg !1868
  %21 = fmul float %20, 5.000000e+00, !dbg !1869
    #dbg_value(float %21, !1801, !DIExpression(), !1831)
  %22 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1870
  %23 = fmul float %22, 0x3FA9999980000000, !dbg !1871
  %24 = fmul float %23, 7.000000e+00, !dbg !1872
    #dbg_value(float %24, !1802, !DIExpression(), !1831)
    #dbg_value(i32 0, !1809, !DIExpression(), !1831)
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %26 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %27 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %28 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %32 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %12, i64 12
  br label %34, !dbg !1873

34:                                               ; preds = %2, %124
  %35 = phi i64 [ 0, %2 ], [ %125, %124 ]
    #dbg_value(i64 %35, !1809, !DIExpression(), !1831)
  %36 = getelementptr inbounds nuw %struct.EftShotFxRow, ptr @gEftShotFxRows, i64 %35, !dbg !1874
  %37 = load float, ptr %36, align 8, !dbg !1875
  %38 = fmul float %16, %37, !dbg !1876
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %7, float noundef %38) #8, !dbg !1877
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %8) #8, !dbg !1878
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %8) #8, !dbg !1879
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !1880
  %40 = load float, ptr %39, align 4, !dbg !1880
  %41 = fcmp ult float %40, 0.000000e+00, !dbg !1882
  br i1 %41, label %55, label %42, !dbg !1883

42:                                               ; preds = %34
  %43 = fmul float %16, %40, !dbg !1884
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %7, float noundef %43) #8, !dbg !1886
  call void @Vec4_Add(ptr noundef nonnull %11, ptr noundef nonnull %4, ptr noundef nonnull %11) #8, !dbg !1887
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %8) #8, !dbg !1888
  %44 = call float @Vec3_Length(ptr noundef nonnull %11) #8, !dbg !1889
    #dbg_value(float %44, !1806, !DIExpression(), !1831)
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !1890
  %46 = load float, ptr %45, align 8, !dbg !1890
  %47 = fcmp ogt float %44, %46, !dbg !1892
  br i1 %47, label %48, label %55, !dbg !1893

48:                                               ; preds = %42
  %49 = fdiv float %44, %46, !dbg !1894
  %50 = fadd float %49, 1.000000e+00, !dbg !1896
  %51 = fptosi float %50 to i32, !dbg !1897
    #dbg_value(i32 %51, !1810, !DIExpression(), !1831)
  %52 = sitofp i32 %51 to float, !dbg !1898
  %53 = fdiv float 1.000000e+00, %52, !dbg !1899
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef nonnull %11, float noundef %53) #8, !dbg !1900
    #dbg_value(i32 0, !1811, !DIExpression(), !1831)
  %54 = icmp sgt i32 %51, 0, !dbg !1901
  br i1 %54, label %56, label %124, !dbg !1902

55:                                               ; preds = %34, %42
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #8, !dbg !1903
  br label %56

56:                                               ; preds = %55, %48
  %57 = phi i32 [ %51, %48 ], [ 1, %55 ]
  %58 = getelementptr inbounds nuw i8, ptr %36, i64 20
  %59 = getelementptr inbounds nuw i8, ptr %36, i64 12
  %60 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %61 = load i32, ptr %58, align 4, !dbg !1904
  br label %62, !dbg !1902

62:                                               ; preds = %56, %120
  %63 = phi i32 [ %61, %56 ], [ %121, %120 ], !dbg !1904
  %64 = phi i32 [ 0, %56 ], [ %122, %120 ]
    #dbg_value(i32 %64, !1811, !DIExpression(), !1831)
  %65 = sitofp i32 %63 to float, !dbg !1905
  %66 = fdiv float 0x401921FB40000000, %65, !dbg !1906
    #dbg_value(float %66, !1803, !DIExpression(), !1831)
  %67 = call i32 @Port_Rand() #8, !dbg !1907
  %68 = sitofp i32 %67 to float, !dbg !1908
  %69 = fdiv float %68, 0x41DFFFFFE0000000, !dbg !1909
  %70 = fmul float %69, 0x401921FB40000000, !dbg !1910
    #dbg_value(float %70, !1804, !DIExpression(), !1831)
  %71 = load float, ptr %9, align 16, !dbg !1911
  %72 = uitofp nneg i32 %64 to float, !dbg !1912
  %73 = load float, ptr %10, align 16, !dbg !1913
  %74 = fmul float %73, %72, !dbg !1914
  %75 = fadd float %71, %74, !dbg !1915
  store float %75, ptr %8, align 16, !dbg !1916, !DIAssignID !1917
    #dbg_assign(float %75, !1795, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1917, ptr %8, !DIExpression(), !1831)
  %76 = load float, ptr %25, align 4, !dbg !1918
  %77 = load float, ptr %26, align 4, !dbg !1919
  %78 = fmul float %77, %72, !dbg !1920
  %79 = fadd float %76, %78, !dbg !1921
  store float %79, ptr %27, align 4, !dbg !1922, !DIAssignID !1923
    #dbg_assign(float %79, !1795, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1923, ptr %27, !DIExpression(), !1831)
  %80 = load float, ptr %28, align 8, !dbg !1924
  %81 = load float, ptr %29, align 8, !dbg !1925
  %82 = fmul float %81, %72, !dbg !1926
  %83 = fadd float %80, %82, !dbg !1927
  store float %83, ptr %30, align 8, !dbg !1928, !DIAssignID !1929
    #dbg_assign(float %83, !1795, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1929, ptr %30, !DIExpression(), !1831)
    #dbg_value(i32 0, !1812, !DIExpression(), !1831)
  %84 = load i32, ptr %58, align 4, !dbg !1930
  %85 = icmp sgt i32 %84, 0, !dbg !1931
  br i1 %85, label %86, label %120, !dbg !1932

86:                                               ; preds = %62, %86
  %87 = phi i32 [ %117, %86 ], [ 0, %62 ]
    #dbg_value(i32 %87, !1812, !DIExpression(), !1831)
  %88 = call i32 @Port_Rand() #8, !dbg !1933
  %89 = sitofp i32 %88 to float, !dbg !1934
  %90 = fdiv float %89, 0x41DFFFFFE0000000, !dbg !1935
  %91 = load float, ptr %59, align 4, !dbg !1936
  %92 = fadd float %91, %90, !dbg !1937
  %93 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1938
  %94 = fmul float %93, 0x3FA9999980000000, !dbg !1939
  %95 = fmul float %92, %94, !dbg !1940
    #dbg_value(float %95, !1805, !DIExpression(), !1831)
  %96 = call i32 @Port_Rand() #8, !dbg !1941
  %97 = sitofp i32 %96 to float, !dbg !1942
  %98 = fdiv float %97, 0x41DFFFFFE0000000, !dbg !1943
  %99 = fmul float %98, 5.000000e-01, !dbg !1944
  %100 = load float, ptr %60, align 8, !dbg !1945
  %101 = fadd float %100, %99, !dbg !1946
  %102 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !1947
  %103 = fmul float %102, 0x3FA9999980000000, !dbg !1948
  %104 = fmul float %103, %101, !dbg !1949
    #dbg_value(float %104, !1807, !DIExpression(), !1831)
  %105 = uitofp nneg i32 %87 to float, !dbg !1950
  %106 = fmul float %66, %105, !dbg !1951
  %107 = fadd float %70, %106, !dbg !1952
  %108 = call float @EftMath_WrapAngle(float noundef %107) #8, !dbg !1953
    #dbg_value(float %108, !1808, !DIExpression(), !1831)
  %109 = call float @Mathf_SinFast(float noundef %108) #8, !dbg !1954
  store float %109, ptr %12, align 16, !dbg !1955, !DIAssignID !1956
    #dbg_assign(float %109, !1799, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1956, ptr %12, !DIExpression(), !1831)
  %110 = call float @Mathf_CosFast(float noundef %108) #8, !dbg !1957
  store float %110, ptr %31, align 4, !dbg !1958, !DIAssignID !1959
    #dbg_assign(float %110, !1799, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1959, ptr %31, !DIExpression(), !1831)
  store float 0.000000e+00, ptr %32, align 8, !dbg !1960, !DIAssignID !1961
    #dbg_assign(float 0.000000e+00, !1799, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1961, ptr %32, !DIExpression(), !1831)
  store float 1.000000e+00, ptr %33, align 4, !dbg !1962, !DIAssignID !1963
    #dbg_assign(float 1.000000e+00, !1799, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1963, ptr %33, !DIExpression(), !1831)
  %111 = fmul float %104, 0x3FF3333320000000, !dbg !1964
  call void @Vec4_Scale(ptr noundef nonnull %12, ptr noundef nonnull %12, float noundef %111) #8, !dbg !1965
    #dbg_value(i32 98, !1813, !DIExpression(), !1842)
    #dbg_value(float %1, !1821, !DIExpression(), !1842)
  %112 = call i32 @Port_Rand() #8, !dbg !1966
  %113 = srem i32 %112, 16, !dbg !1967
  %114 = sub nsw i32 96, %113, !dbg !1968
    #dbg_value(i32 %114, !1822, !DIExpression(), !1842)
    #dbg_value(float 0x3FD3333320000000, !1823, !DIExpression(), !1842)
    #dbg_value(float -1.000000e+01, !1824, !DIExpression(), !1842)
    #dbg_value(float %24, !1825, !DIExpression(), !1842)
  %115 = fmul float %95, 2.000000e+00, !dbg !1969
    #dbg_value(float %115, !1826, !DIExpression(), !1842)
    #dbg_value(float %21, !1827, !DIExpression(), !1842)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1970
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !1971, !DIAssignID !1972
    #dbg_assign(i1 poison, !1828, !DIExpression(), !1972, ptr poison, !DIExpression(), !1842)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1970
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, ptr noundef nonnull align 16 dereferenceable(16) %8, i64 16, i1 false), !dbg !1973, !DIAssignID !1974
    #dbg_assign(i1 poison, !1829, !DIExpression(), !1974, ptr poison, !DIExpression(), !1842)
  %116 = uitofp nneg i32 %114 to float, !dbg !1975
  call void @EftShotFx_Add(ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14, float noundef %21, float noundef %115, float noundef %24, float noundef -1.000000e+01, float noundef 0x3FD3333320000000, float noundef %116, float noundef %1, i8 noundef 0, i8 noundef 0, i32 noundef 98, i32 noundef 0) #9, !dbg !1970
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1970
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1970
  %117 = add nuw nsw i32 %87, 1, !dbg !1976
    #dbg_value(i32 %117, !1812, !DIExpression(), !1831)
  %118 = load i32, ptr %58, align 4, !dbg !1930
  %119 = icmp slt i32 %117, %118, !dbg !1977
  br i1 %119, label %86, label %120, !dbg !1978, !llvm.loop !1979

120:                                              ; preds = %86, %62
  %121 = phi i32 [ %84, %62 ], [ %118, %86 ]
  %122 = add nuw nsw i32 %64, 1, !dbg !1982
    #dbg_value(i32 %122, !1811, !DIExpression(), !1831)
  %123 = icmp eq i32 %122, %57, !dbg !1983
  br i1 %123, label %124, label %62, !dbg !1984, !llvm.loop !1985

124:                                              ; preds = %120, %48
  %125 = add nuw nsw i64 %35, 1, !dbg !1988
    #dbg_value(i64 %125, !1809, !DIExpression(), !1831)
  %126 = icmp eq i64 %125, 6, !dbg !1989
  br i1 %126, label %127, label %34, !dbg !1990, !llvm.loop !1991

127:                                              ; preds = %124
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1994
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1994
  ret void, !dbg !1995
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftShotFx_SpawnAppearColumn(i32 noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !1996 {
  %3 = alloca %struct.EftUUpC, align 16, !DIAssignID !2047
    #dbg_assign(i1 poison, !2000, !DIExpression(), !2047, ptr %3, !DIExpression(), !2048)
  %4 = alloca %union.EftUVec, align 16, !DIAssignID !2049
    #dbg_assign(i1 poison, !2008, !DIExpression(), !2049, ptr %4, !DIExpression(), !2048)
  %5 = alloca %union.EftUVec, align 16, !DIAssignID !2050
    #dbg_assign(i1 poison, !2009, !DIExpression(), !2050, ptr %5, !DIExpression(), !2048)
  %6 = alloca %union.EftUVec, align 16, !DIAssignID !2051
    #dbg_assign(i1 poison, !2010, !DIExpression(), !2051, ptr %6, !DIExpression(), !2048)
  %7 = alloca %union.EftUVec, align 16, !DIAssignID !2052
    #dbg_assign(i1 poison, !2011, !DIExpression(), !2052, ptr %7, !DIExpression(), !2048)
  %8 = alloca %union.EftUVec, align 16, !DIAssignID !2053
    #dbg_assign(i1 poison, !2012, !DIExpression(), !2053, ptr %8, !DIExpression(), !2048)
  %9 = alloca %union.EftUVec, align 16, !DIAssignID !2054
    #dbg_assign(i1 poison, !2013, !DIExpression(), !2054, ptr %9, !DIExpression(), !2048)
  %10 = alloca %union.EftUVec, align 16, !DIAssignID !2055
    #dbg_assign(i1 poison, !2014, !DIExpression(), !2055, ptr %10, !DIExpression(), !2048)
  %11 = alloca %union.EftUVec, align 16, !DIAssignID !2056
    #dbg_assign(i1 poison, !2015, !DIExpression(), !2056, ptr %11, !DIExpression(), !2048)
  %12 = alloca %union.EftUVec, align 16, !DIAssignID !2057
    #dbg_assign(i1 poison, !2016, !DIExpression(), !2057, ptr %12, !DIExpression(), !2048)
    #dbg_assign(i1 poison, !2045, !DIExpression(), !2058, ptr poison, !DIExpression(), !2059)
    #dbg_assign(i1 poison, !2046, !DIExpression(), !2060, ptr poison, !DIExpression(), !2059)
  %13 = alloca %union.EftUVec, align 16
  %14 = alloca %union.EftUVec, align 16
    #dbg_value(i32 %0, !1998, !DIExpression(), !2048)
    #dbg_value(float %1, !1999, !DIExpression(), !2048)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2061
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftShotFx_SpawnAppearColumn.up, i64 16, i1 false), !dbg !2062, !DIAssignID !2063
    #dbg_assign(i1 poison, !2000, !DIExpression(), !2063, ptr %3, !DIExpression(), !2048)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2064
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2065
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2066
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2067
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2068
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !2069
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !2070
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !2071
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !2072
  %15 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !2073
  %16 = fmul float %15, 5.000000e-01, !dbg !2074
    #dbg_value(float %16, !2017, !DIExpression(), !2048)
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef 3, ptr noundef nonnull %6) #8, !dbg !2075
  %17 = fmul float %16, 5.000000e-01, !dbg !2076
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %3, float noundef %17) #8, !dbg !2077
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %6) #8, !dbg !2078
  %18 = fmul float %16, -5.000000e-01, !dbg !2079
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %3, float noundef %18) #8, !dbg !2080
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %6) #8, !dbg !2081
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %4) #8, !dbg !2082
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #8, !dbg !2083
  %19 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !2084
  %20 = fmul float %19, 0x3FA9999980000000, !dbg !2085
  %21 = fmul float %20, 5.000000e+00, !dbg !2086
    #dbg_value(float %21, !2018, !DIExpression(), !2048)
  %22 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !2087
  %23 = fmul float %22, 0x3FA9999980000000, !dbg !2088
  %24 = fmul float %23, 7.000000e+00, !dbg !2089
    #dbg_value(float %24, !2019, !DIExpression(), !2048)
    #dbg_value(i32 0, !2026, !DIExpression(), !2048)
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %26 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %27 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %28 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %32 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %12, i64 12
  br label %34, !dbg !2090

34:                                               ; preds = %2, %124
  %35 = phi i64 [ 0, %2 ], [ %125, %124 ]
    #dbg_value(i64 %35, !2026, !DIExpression(), !2048)
  %36 = getelementptr inbounds nuw %struct.EftShotFxRow, ptr @gEftShotFxRows, i64 %35, !dbg !2091
  %37 = load float, ptr %36, align 8, !dbg !2092
  %38 = fmul float %16, %37, !dbg !2093
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %7, float noundef %38) #8, !dbg !2094
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %8) #8, !dbg !2095
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %8) #8, !dbg !2096
  %39 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !2097
  %40 = load float, ptr %39, align 4, !dbg !2097
  %41 = fcmp ult float %40, 0.000000e+00, !dbg !2099
  br i1 %41, label %55, label %42, !dbg !2100

42:                                               ; preds = %34
  %43 = fmul float %16, %40, !dbg !2101
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %7, float noundef %43) #8, !dbg !2103
  call void @Vec4_Add(ptr noundef nonnull %11, ptr noundef nonnull %4, ptr noundef nonnull %11) #8, !dbg !2104
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %8) #8, !dbg !2105
  %44 = call float @Vec3_Length(ptr noundef nonnull %11) #8, !dbg !2106
    #dbg_value(float %44, !2023, !DIExpression(), !2048)
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !2107
  %46 = load float, ptr %45, align 8, !dbg !2107
  %47 = fcmp ogt float %44, %46, !dbg !2109
  br i1 %47, label %48, label %55, !dbg !2110

48:                                               ; preds = %42
  %49 = fdiv float %44, %46, !dbg !2111
  %50 = fadd float %49, 1.000000e+00, !dbg !2113
  %51 = fptosi float %50 to i32, !dbg !2114
    #dbg_value(i32 %51, !2027, !DIExpression(), !2048)
  %52 = sitofp i32 %51 to float, !dbg !2115
  %53 = fdiv float 1.000000e+00, %52, !dbg !2116
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef nonnull %11, float noundef %53) #8, !dbg !2117
    #dbg_value(i32 0, !2028, !DIExpression(), !2048)
  %54 = icmp sgt i32 %51, 0, !dbg !2118
  br i1 %54, label %56, label %124, !dbg !2119

55:                                               ; preds = %34, %42
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #8, !dbg !2120
  br label %56

56:                                               ; preds = %55, %48
  %57 = phi i32 [ %51, %48 ], [ 1, %55 ]
  %58 = getelementptr inbounds nuw i8, ptr %36, i64 20
  %59 = getelementptr inbounds nuw i8, ptr %36, i64 12
  %60 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %61 = load i32, ptr %58, align 4, !dbg !2121
  br label %62, !dbg !2119

62:                                               ; preds = %56, %120
  %63 = phi i32 [ %61, %56 ], [ %121, %120 ], !dbg !2121
  %64 = phi i32 [ 0, %56 ], [ %122, %120 ]
    #dbg_value(i32 %64, !2028, !DIExpression(), !2048)
  %65 = sitofp i32 %63 to float, !dbg !2122
  %66 = fdiv float 0x401921FB40000000, %65, !dbg !2123
    #dbg_value(float %66, !2020, !DIExpression(), !2048)
  %67 = call i32 @Port_Rand() #8, !dbg !2124
  %68 = sitofp i32 %67 to float, !dbg !2125
  %69 = fdiv float %68, 0x41DFFFFFE0000000, !dbg !2126
  %70 = fmul float %69, 0x401921FB40000000, !dbg !2127
    #dbg_value(float %70, !2021, !DIExpression(), !2048)
  %71 = load float, ptr %9, align 16, !dbg !2128
  %72 = uitofp nneg i32 %64 to float, !dbg !2129
  %73 = load float, ptr %10, align 16, !dbg !2130
  %74 = fmul float %73, %72, !dbg !2131
  %75 = fadd float %71, %74, !dbg !2132
  store float %75, ptr %8, align 16, !dbg !2133, !DIAssignID !2134
    #dbg_assign(float %75, !2012, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2134, ptr %8, !DIExpression(), !2048)
  %76 = load float, ptr %25, align 4, !dbg !2135
  %77 = load float, ptr %26, align 4, !dbg !2136
  %78 = fmul float %77, %72, !dbg !2137
  %79 = fadd float %76, %78, !dbg !2138
  store float %79, ptr %27, align 4, !dbg !2139, !DIAssignID !2140
    #dbg_assign(float %79, !2012, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2140, ptr %27, !DIExpression(), !2048)
  %80 = load float, ptr %28, align 8, !dbg !2141
  %81 = load float, ptr %29, align 8, !dbg !2142
  %82 = fmul float %81, %72, !dbg !2143
  %83 = fadd float %80, %82, !dbg !2144
  store float %83, ptr %30, align 8, !dbg !2145, !DIAssignID !2146
    #dbg_assign(float %83, !2012, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2146, ptr %30, !DIExpression(), !2048)
    #dbg_value(i32 0, !2029, !DIExpression(), !2048)
  %84 = load i32, ptr %58, align 4, !dbg !2147
  %85 = icmp sgt i32 %84, 0, !dbg !2148
  br i1 %85, label %86, label %120, !dbg !2149

86:                                               ; preds = %62, %86
  %87 = phi i32 [ %117, %86 ], [ 0, %62 ]
    #dbg_value(i32 %87, !2029, !DIExpression(), !2048)
  %88 = call i32 @Port_Rand() #8, !dbg !2150
  %89 = sitofp i32 %88 to float, !dbg !2151
  %90 = fdiv float %89, 0x41DFFFFFE0000000, !dbg !2152
  %91 = load float, ptr %59, align 4, !dbg !2153
  %92 = fadd float %91, %90, !dbg !2154
  %93 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !2155
  %94 = fmul float %93, 0x3FA9999980000000, !dbg !2156
  %95 = fmul float %92, %94, !dbg !2157
    #dbg_value(float %95, !2022, !DIExpression(), !2048)
  %96 = call i32 @Port_Rand() #8, !dbg !2158
  %97 = sitofp i32 %96 to float, !dbg !2159
  %98 = fdiv float %97, 0x41DFFFFFE0000000, !dbg !2160
  %99 = fmul float %98, 5.000000e-01, !dbg !2161
  %100 = load float, ptr %60, align 8, !dbg !2162
  %101 = fadd float %100, %99, !dbg !2163
  %102 = call float @BtlCharApi_GetHeight(i32 noundef %0) #8, !dbg !2164
  %103 = fmul float %102, 0x3FA9999980000000, !dbg !2165
  %104 = fmul float %103, %101, !dbg !2166
    #dbg_value(float %104, !2024, !DIExpression(), !2048)
  %105 = uitofp nneg i32 %87 to float, !dbg !2167
  %106 = fmul float %66, %105, !dbg !2168
  %107 = fadd float %70, %106, !dbg !2169
  %108 = call float @EftMath_WrapAngle(float noundef %107) #8, !dbg !2170
    #dbg_value(float %108, !2025, !DIExpression(), !2048)
  %109 = call float @Mathf_SinFast(float noundef %108) #8, !dbg !2171
  store float %109, ptr %12, align 16, !dbg !2172, !DIAssignID !2173
    #dbg_assign(float %109, !2016, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2173, ptr %12, !DIExpression(), !2048)
  %110 = call float @Mathf_CosFast(float noundef %108) #8, !dbg !2174
  store float %110, ptr %31, align 4, !dbg !2175, !DIAssignID !2176
    #dbg_assign(float %110, !2016, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2176, ptr %31, !DIExpression(), !2048)
  store float 0.000000e+00, ptr %32, align 8, !dbg !2177, !DIAssignID !2178
    #dbg_assign(float 0.000000e+00, !2016, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2178, ptr %32, !DIExpression(), !2048)
  store float 1.000000e+00, ptr %33, align 4, !dbg !2179, !DIAssignID !2180
    #dbg_assign(float 1.000000e+00, !2016, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2180, ptr %33, !DIExpression(), !2048)
  %111 = fmul float %104, 0x3FF3333320000000, !dbg !2181
  call void @Vec4_Scale(ptr noundef nonnull %12, ptr noundef nonnull %12, float noundef %111) #8, !dbg !2182
    #dbg_value(i32 146, !2030, !DIExpression(), !2059)
    #dbg_value(float %1, !2038, !DIExpression(), !2059)
  %112 = call i32 @Port_Rand() #8, !dbg !2183
  %113 = srem i32 %112, 16, !dbg !2184
  %114 = sub nsw i32 96, %113, !dbg !2185
    #dbg_value(i32 %114, !2039, !DIExpression(), !2059)
    #dbg_value(float 0x3FD3333320000000, !2040, !DIExpression(), !2059)
    #dbg_value(float -8.000000e+00, !2041, !DIExpression(), !2059)
    #dbg_value(float %24, !2042, !DIExpression(), !2059)
  %115 = fmul float %95, 1.000000e+01, !dbg !2186
    #dbg_value(float %115, !2043, !DIExpression(), !2059)
    #dbg_value(float %21, !2044, !DIExpression(), !2059)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !2187
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !2188, !DIAssignID !2189
    #dbg_assign(i1 poison, !2045, !DIExpression(), !2189, ptr poison, !DIExpression(), !2059)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !2187
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, ptr noundef nonnull align 16 dereferenceable(16) %8, i64 16, i1 false), !dbg !2190, !DIAssignID !2191
    #dbg_assign(i1 poison, !2046, !DIExpression(), !2191, ptr poison, !DIExpression(), !2059)
  %116 = uitofp nneg i32 %114 to float, !dbg !2192
  call void @EftShotFx_Add(ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14, float noundef %21, float noundef %115, float noundef %24, float noundef -8.000000e+00, float noundef 0x3FD3333320000000, float noundef %116, float noundef %1, i8 noundef 0, i8 noundef 0, i32 noundef 146, i32 noundef 0) #9, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !2187
  %117 = add nuw nsw i32 %87, 1, !dbg !2193
    #dbg_value(i32 %117, !2029, !DIExpression(), !2048)
  %118 = load i32, ptr %58, align 4, !dbg !2147
  %119 = icmp slt i32 %117, %118, !dbg !2194
  br i1 %119, label %86, label %120, !dbg !2195, !llvm.loop !2196

120:                                              ; preds = %86, %62
  %121 = phi i32 [ %84, %62 ], [ %118, %86 ]
  %122 = add nuw nsw i32 %64, 1, !dbg !2199
    #dbg_value(i32 %122, !2028, !DIExpression(), !2048)
  %123 = icmp eq i32 %122, %57, !dbg !2200
  br i1 %123, label %124, label %62, !dbg !2201, !llvm.loop !2202

124:                                              ; preds = %120, %48
  %125 = add nuw nsw i64 %35, 1, !dbg !2205
    #dbg_value(i64 %125, !2026, !DIExpression(), !2048)
  %126 = icmp eq i64 %125, 6, !dbg !2206
  br i1 %126, label %127, label %34, !dbg !2207, !llvm.loop !2208

127:                                              ; preds = %124
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2211
  ret void, !dbg !2212
}

; Function Attrs: noimplicitfloat
declare !dbg !2213 dso_local void @EftTexSet_Keep4(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2217 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2220 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2221 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2224 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2225 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2228 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2229 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2230 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2233 dso_local void @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftShotFx_IsOnScreen(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1376 {
    #dbg_value(ptr %0, !1375, !DIExpression(), !2236)
    #dbg_value(i32 %1, !1381, !DIExpression(), !2236)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2237
  %4 = load i32, ptr %3, align 4, !dbg !2237
  %5 = icmp slt i32 %4, 1, !dbg !2237
  switch i32 %1, label %46 [
    i32 0, label %6
    i32 1, label %16
    i32 2, label %26
    i32 3, label %36
  ], !dbg !2238

6:                                                ; preds = %2
  br i1 %5, label %57, label %7, !dbg !2239

7:                                                ; preds = %6
  %8 = load i32, ptr %0, align 4, !dbg !2241
  %9 = add i32 %8, -36864, !dbg !2243
  %10 = icmp ult i32 %9, -8191, !dbg !2243
  br i1 %10, label %57, label %11, !dbg !2243

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2244
  %13 = load i32, ptr %12, align 4, !dbg !2244
  %14 = add i32 %13, -36352, !dbg !2246
  %15 = icmp ult i32 %14, -7167, !dbg !2246
  br i1 %15, label %57, label %56, !dbg !2246

16:                                               ; preds = %2
  br i1 %5, label %57, label %17, !dbg !2247

17:                                               ; preds = %16
  %18 = load i32, ptr %0, align 4, !dbg !2249
  %19 = add i32 %18, -37888, !dbg !2251
  %20 = icmp ult i32 %19, -10239, !dbg !2251
  br i1 %20, label %57, label %21, !dbg !2251

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2252
  %23 = load i32, ptr %22, align 4, !dbg !2252
  %24 = add i32 %23, -37248, !dbg !2254
  %25 = icmp ult i32 %24, -8959, !dbg !2254
  br i1 %25, label %57, label %56, !dbg !2254

26:                                               ; preds = %2
  br i1 %5, label %57, label %27, !dbg !2255

27:                                               ; preds = %26
  %28 = load i32, ptr %0, align 4, !dbg !2257
  %29 = add i32 %28, -38912, !dbg !2259
  %30 = icmp ult i32 %29, -12287, !dbg !2259
  br i1 %30, label %57, label %31, !dbg !2259

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2260
  %33 = load i32, ptr %32, align 4, !dbg !2260
  %34 = add i32 %33, -38144, !dbg !2262
  %35 = icmp ult i32 %34, -10751, !dbg !2262
  br i1 %35, label %57, label %56, !dbg !2262

36:                                               ; preds = %2
  br i1 %5, label %57, label %37, !dbg !2263

37:                                               ; preds = %36
  %38 = load i32, ptr %0, align 4, !dbg !2265
  %39 = add i32 %38, -40960, !dbg !2267
  %40 = icmp ult i32 %39, -16383, !dbg !2267
  br i1 %40, label %57, label %41, !dbg !2267

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2268
  %43 = load i32, ptr %42, align 4, !dbg !2268
  %44 = add i32 %43, -39936, !dbg !2270
  %45 = icmp ult i32 %44, -14335, !dbg !2270
  br i1 %45, label %57, label %56, !dbg !2270

46:                                               ; preds = %2
  br i1 %5, label %57, label %47, !dbg !2271

47:                                               ; preds = %46
  %48 = load i32, ptr %0, align 4, !dbg !2272
  %49 = add i32 %48, -65520, !dbg !2273
  %50 = icmp ult i32 %49, -65519, !dbg !2273
  br i1 %50, label %57, label %51, !dbg !2273

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2274
  %53 = load i32, ptr %52, align 4, !dbg !2274
  %54 = add i32 %53, -65520, !dbg !2275
  %55 = icmp ult i32 %54, -65519, !dbg !2275
  br i1 %55, label %57, label %56, !dbg !2275

56:                                               ; preds = %51, %41, %31, %21, %11
  br label %57, !dbg !2276

57:                                               ; preds = %51, %47, %46, %41, %37, %36, %31, %27, %26, %21, %17, %16, %11, %7, %6, %56
  %58 = phi i32 [ 0, %27 ], [ 0, %46 ], [ 0, %47 ], [ 0, %26 ], [ 0, %51 ], [ 1, %56 ], [ 0, %41 ], [ 0, %6 ], [ 0, %7 ], [ 0, %36 ], [ 0, %11 ], [ 0, %31 ], [ 0, %16 ], [ 0, %17 ], [ 0, %37 ], [ 0, %21 ], !dbg !2236
  ret i32 %58, !dbg !2277
}

; Function Attrs: noimplicitfloat
declare !dbg !2278 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2281 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2284 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2287 dso_local i32 @Port_Rand() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2288 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2291 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2292 dso_local float @Mathf_CosFast(float noundef) local_unnamed_addr #4

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!136, !137, !138, !139, !140, !141, !142}
!llvm.ident = !{!143}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!2 = !{!3, !86, !87, !88, !81, !89, !90, !122, !123, !38}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotFxWork", file: !6, line: 115, baseType: !7)
!6 = !DIFile(filename: "include/battle/eft_u.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotFxWork", file: !6, line: 105, size: 768, elements: !8)
!8 = !{!9, !21, !64, !65, !66, !74, !83, !84, !85}
!9 = !DIDerivedType(tag: DW_TAG_member, name: "req", scope: !7, file: !6, line: 106, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotFxReq", file: !6, line: 87, baseType: !12)
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotFxReq", file: !6, line: 82, size: 128, elements: !13)
!13 = !{!14, !18, !19, !20}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !12, file: !6, line: 83, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !17)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "frameA", scope: !12, file: !6, line: 84, baseType: !15, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "frameB", scope: !12, file: !6, line: 85, baseType: !15, size: 32, offset: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !12, file: !6, line: 86, baseType: !15, size: 32, offset: 96)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "lines", scope: !7, file: !6, line: 107, baseType: !22, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotFxLine", file: !6, line: 69, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotFxLine", file: !6, line: 49, size: 768, elements: !25)
!25 = !{!26, !36, !37, !39, !40, !41, !42, !43, !44, !45, !46, !47, !50, !51, !55, !56, !57, !59, !60}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !24, file: !6, line: 50, baseType: !27, size: 128)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !28, line: 13, baseType: !29)
!28 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !28, line: 8, size: 128, elements: !30)
!30 = !{!31, !33, !34, !35}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !29, file: !28, line: 9, baseType: !32, size: 32)
!32 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !29, file: !28, line: 10, baseType: !32, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !29, file: !28, line: 11, baseType: !32, size: 32, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !29, file: !28, line: 12, baseType: !32, size: 32, offset: 96)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "off", scope: !24, file: !6, line: 51, baseType: !27, size: 128, offset: 128)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "toward", scope: !24, file: !6, line: 52, baseType: !38, size: 32, offset: 256)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !24, file: !6, line: 53, baseType: !38, size: 32, offset: 288)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "growth", scope: !24, file: !6, line: 54, baseType: !38, size: 32, offset: 320)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !24, file: !6, line: 55, baseType: !38, size: 32, offset: 352)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !24, file: !6, line: 56, baseType: !38, size: 32, offset: 384)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !24, file: !6, line: 57, baseType: !38, size: 32, offset: 416)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStep", scope: !24, file: !6, line: 58, baseType: !38, size: 32, offset: 448)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "alphaEnd", scope: !24, file: !6, line: 59, baseType: !38, size: 32, offset: 480)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !24, file: !6, line: 60, baseType: !38, size: 32, offset: 512)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !24, file: !6, line: 61, baseType: !48, size: 8, offset: 544)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !49)
!49 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !24, file: !6, line: 62, baseType: !48, size: 8, offset: 552)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !24, file: !6, line: 63, baseType: !52, size: 16, offset: 560)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 16, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 2)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !24, file: !6, line: 64, baseType: !15, size: 32, offset: 576)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !24, file: !6, line: 65, baseType: !15, size: 32, offset: 608)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !24, file: !6, line: 66, baseType: !58, size: 32, offset: 640)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !24, file: !6, line: 67, baseType: !58, size: 32, offset: 672)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !24, file: !6, line: 68, baseType: !61, size: 64, offset: 704)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 64, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 8)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !6, line: 108, baseType: !15, size: 32, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !7, file: !6, line: 109, baseType: !15, size: 32, offset: 96)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "camRot", scope: !7, file: !6, line: 110, baseType: !67, size: 512, offset: 128)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !28, line: 27, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !28, line: 25, size: 512, elements: !69)
!69 = !{!70}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !68, file: !28, line: 26, baseType: !71, size: 512)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 512, elements: !72)
!72 = !{!73, !73}
!73 = !DISubrange(count: 4)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !7, file: !6, line: 111, baseType: !75, size: 32, offset: 640)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftShotFxTex", file: !6, line: 102, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftShotFxTex", file: !6, line: 99, size: 128, elements: !78)
!78 = !{!79, !82}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !77, file: !6, line: 100, baseType: !80, size: 64)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !16, line: 20, baseType: !81)
!81 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !77, file: !6, line: 101, baseType: !80, size: 64, offset: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !7, file: !6, line: 112, baseType: !22, size: 32, offset: 672)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !7, file: !6, line: 113, baseType: !22, size: 32, offset: 704)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !7, file: !6, line: 114, baseType: !15, size: 32, offset: 736)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !89)
!89 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUQuadPkt", file: !92, line: 185, baseType: !93)
!92 = !DIFile(filename: "src/battle/eft_t_c.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!93 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUQuadPkt", file: !92, line: 175, size: 1152, elements: !94)
!94 = !{!95, !96, !97, !98, !99, !100, !101, !102, !103}
!95 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !93, file: !92, line: 176, baseType: !88, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !93, file: !92, line: 177, baseType: !88, size: 32, offset: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !93, file: !92, line: 178, baseType: !88, size: 32, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !93, file: !92, line: 179, baseType: !88, size: 32, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !93, file: !92, line: 180, baseType: !80, size: 64, offset: 128)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !93, file: !92, line: 181, baseType: !80, size: 64, offset: 192)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !93, file: !92, line: 182, baseType: !80, size: 64, offset: 256)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !93, file: !92, line: 183, baseType: !80, size: 64, offset: 320)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !93, file: !92, line: 184, baseType: !104, size: 768, offset: 384)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 768, elements: !110)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUGsVtx", file: !92, line: 172, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUGsVtx", file: !92, line: 166, size: 192, elements: !107)
!107 = !{!108, !111, !112, !113, !114}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !106, file: !92, line: 167, baseType: !109, size: 32)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 32, elements: !110)
!110 = !{!73}
!111 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !106, file: !92, line: 168, baseType: !38, size: 32, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !106, file: !92, line: 169, baseType: !38, size: 32, offset: 64)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !106, file: !92, line: 170, baseType: !38, size: 32, offset: 96)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !106, file: !92, line: 171, baseType: !115, size: 64, offset: 128)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUXyzf", file: !92, line: 164, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUXyzf", file: !92, line: 159, size: 64, elements: !117)
!117 = !{!118, !119, !120, !121}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !116, file: !92, line: 160, baseType: !80, size: 16, flags: DIFlagBitField, extraData: i64 0)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !116, file: !92, line: 161, baseType: !80, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !116, file: !92, line: 162, baseType: !80, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !116, file: !92, line: 163, baseType: !80, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !125, line: 24, baseType: !126)
!125 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !125, line: 19, size: 128, elements: !127)
!127 = !{!128, !131, !132, !134}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !126, file: !125, line: 20, baseType: !129, size: 16)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !16, line: 16, baseType: !130)
!130 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !126, file: !125, line: 21, baseType: !129, size: 16, offset: 16)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !126, file: !125, line: 22, baseType: !133, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !126, size: 32)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !126, file: !125, line: 23, baseType: !135, size: 64, offset: 64)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !88, size: 64, elements: !53)
!136 = !{i32 7, !"Dwarf Version", i32 4}
!137 = !{i32 2, !"Debug Info Version", i32 3}
!138 = !{i32 1, !"wchar_size", i32 2}
!139 = !{i32 8, !"PIC Level", i32 2}
!140 = !{i32 7, !"uwtable", i32 2}
!141 = !{i32 1, !"MaxTLSAlign", i32 65536}
!142 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!143 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!144 = distinct !DISubprogram(name: "EftShotFx_FindFree", scope: !92, file: !92, line: 32, type: !145, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !156, keyInstructions: true)
!145 = !DISubroutineType(types: !146)
!146 = !{!147}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 64)
!148 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTShotFxReq", file: !149, line: 377, baseType: !150)
!149 = !DIFile(filename: "include/battle/eft_t.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTShotFxReq", file: !149, line: 372, size: 128, elements: !151)
!151 = !{!152, !153, !154, !155}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !150, file: !149, line: 373, baseType: !15, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "frameA", scope: !150, file: !149, line: 374, baseType: !15, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "frameB", scope: !150, file: !149, line: 375, baseType: !15, size: 32, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !150, file: !149, line: 376, baseType: !15, size: 32, offset: 96)
!156 = !{!157, !159}
!157 = !DILocalVariable(name: "req", scope: !144, file: !92, line: 33, type: !158)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 32)
!159 = !DILocalVariable(name: "i", scope: !144, file: !92, line: 34, type: !15)
!160 = !DILocation(line: 33, column: 42, scope: !144)
!161 = !DILocation(line: 33, column: 54, scope: !144, atomGroup: 1, atomRank: 2)
!162 = !DILocation(line: 0, scope: !144)
!163 = !DILocation(line: 37, column: 18, scope: !164)
!164 = distinct !DILexicalBlock(scope: !165, file: !92, line: 37, column: 13)
!165 = distinct !DILexicalBlock(scope: !166, file: !92, line: 36, column: 36)
!166 = distinct !DILexicalBlock(scope: !144, file: !92, line: 36, column: 5)
!167 = !DILocation(line: 37, column: 24, scope: !164, atomGroup: 5, atomRank: 2)
!168 = !DILocation(line: 37, column: 24, scope: !164, atomGroup: 5, atomRank: 1)
!169 = !DILocation(line: 38, column: 20, scope: !170, atomGroup: 6, atomRank: 2)
!170 = distinct !DILexicalBlock(scope: !164, file: !92, line: 37, column: 30)
!171 = !DILocation(line: 38, column: 13, scope: !170, atomGroup: 6, atomRank: 1)
!172 = !DILocation(line: 36, column: 32, scope: !166, atomGroup: 8, atomRank: 2)
!173 = !DILocation(line: 37, column: 24, scope: !164, atomGroup: 78, atomRank: 2)
!174 = !DILocation(line: 37, column: 24, scope: !164, atomGroup: 78, atomRank: 1)
!175 = !DILocation(line: 42, column: 1, scope: !144, atomGroup: 11, atomRank: 1)
!176 = distinct !DISubprogram(name: "EftShotFx_Start", scope: !92, file: !92, line: 91, type: !177, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !179, keyInstructions: true)
!177 = !DISubroutineType(types: !178)
!178 = !{!15, !15, !48}
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "objId", arg: 1, scope: !176, file: !92, line: 91, type: !15)
!181 = !DILocalVariable(name: "kind", arg: 2, scope: !176, file: !92, line: 91, type: !48)
!182 = !DILocation(line: 0, scope: !176)
!183 = !DILocalVariable(name: "objId", arg: 1, scope: !184, file: !92, line: 51, type: !15)
!184 = distinct !DISubprogram(name: "eft_shot_fx_start", scope: !92, file: !92, line: 51, type: !185, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !187, keyInstructions: true)
!185 = !DISubroutineType(types: !186)
!186 = !{!15, !15, !48, !15}
!187 = !{!183, !188, !189, !190}
!188 = !DILocalVariable(name: "kind", arg: 2, scope: !184, file: !92, line: 51, type: !48)
!189 = !DILocalVariable(name: "extraFlags", arg: 3, scope: !184, file: !92, line: 51, type: !15)
!190 = !DILocalVariable(name: "req", scope: !184, file: !92, line: 52, type: !158)
!191 = !DILocation(line: 0, scope: !184, inlinedAt: !192)
!192 = distinct !DILocation(line: 92, column: 12, scope: !176)
!193 = !DILocation(line: 54, column: 9, scope: !194, inlinedAt: !192)
!194 = distinct !DILexicalBlock(scope: !184, file: !92, line: 54, column: 9)
!195 = !DILocation(line: 54, column: 20, scope: !194, inlinedAt: !192, atomGroup: 1, atomRank: 2)
!196 = !DILocation(line: 54, column: 20, scope: !194, inlinedAt: !192, atomGroup: 1, atomRank: 1)
!197 = !DILocation(line: 33, column: 54, scope: !144, inlinedAt: !198, atomGroup: 1, atomRank: 2)
!198 = distinct !DILocation(line: 57, column: 11, scope: !184, inlinedAt: !192)
!199 = !DILocation(line: 0, scope: !144, inlinedAt: !198)
!200 = !DILocation(line: 37, column: 18, scope: !164, inlinedAt: !198)
!201 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !198, atomGroup: 5, atomRank: 2)
!202 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !198, atomGroup: 5, atomRank: 1)
!203 = !DILocation(line: 38, column: 20, scope: !170, inlinedAt: !198, atomGroup: 6, atomRank: 2)
!204 = !DILocation(line: 38, column: 13, scope: !170, inlinedAt: !198, atomGroup: 6, atomRank: 1)
!205 = !DILocation(line: 36, column: 32, scope: !166, inlinedAt: !198, atomGroup: 8, atomRank: 2)
!206 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !198, atomGroup: 78, atomRank: 2)
!207 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !198, atomGroup: 78, atomRank: 1)
!208 = !DILocation(line: 57, column: 11, scope: !184, inlinedAt: !192, atomGroup: 3, atomRank: 2)
!209 = !DILocation(line: 58, column: 13, scope: !210, inlinedAt: !192, atomGroup: 4, atomRank: 2)
!210 = distinct !DILexicalBlock(scope: !184, file: !92, line: 58, column: 9)
!211 = !DILocation(line: 58, column: 13, scope: !210, inlinedAt: !192, atomGroup: 4, atomRank: 1)
!212 = !DILocation(line: 61, column: 5, scope: !184, inlinedAt: !192, atomGroup: 6, atomRank: 1)
!213 = !DILocation(line: 87, column: 16, scope: !184, inlinedAt: !192)
!214 = !DILocation(line: 63, column: 24, scope: !215, inlinedAt: !192, atomGroup: 7, atomRank: 1)
!215 = distinct !DILexicalBlock(scope: !184, file: !92, line: 61, column: 19)
!216 = !DILocation(line: 64, column: 18, scope: !215, inlinedAt: !192)
!217 = !DILocation(line: 64, column: 25, scope: !215, inlinedAt: !192, atomGroup: 8, atomRank: 1)
!218 = !DILocation(line: 65, column: 18, scope: !215, inlinedAt: !192)
!219 = !DILocation(line: 65, column: 24, scope: !215, inlinedAt: !192)
!220 = !DILocation(line: 65, column: 24, scope: !215, inlinedAt: !192, atomGroup: 9, atomRank: 2)
!221 = !DILocation(line: 66, column: 13, scope: !215, inlinedAt: !192, atomGroup: 10, atomRank: 1)
!222 = !DILocation(line: 68, column: 24, scope: !215, inlinedAt: !192, atomGroup: 11, atomRank: 1)
!223 = !DILocation(line: 69, column: 18, scope: !215, inlinedAt: !192)
!224 = !DILocation(line: 69, column: 25, scope: !215, inlinedAt: !192, atomGroup: 12, atomRank: 1)
!225 = !DILocation(line: 70, column: 18, scope: !215, inlinedAt: !192)
!226 = !DILocation(line: 70, column: 24, scope: !215, inlinedAt: !192)
!227 = !DILocation(line: 70, column: 24, scope: !215, inlinedAt: !192, atomGroup: 13, atomRank: 2)
!228 = !DILocation(line: 71, column: 13, scope: !215, inlinedAt: !192, atomGroup: 14, atomRank: 1)
!229 = !DILocation(line: 73, column: 24, scope: !215, inlinedAt: !192, atomGroup: 15, atomRank: 1)
!230 = !DILocation(line: 74, column: 18, scope: !215, inlinedAt: !192)
!231 = !DILocation(line: 74, column: 25, scope: !215, inlinedAt: !192, atomGroup: 16, atomRank: 1)
!232 = !DILocation(line: 75, column: 18, scope: !215, inlinedAt: !192)
!233 = !DILocation(line: 75, column: 24, scope: !215, inlinedAt: !192)
!234 = !DILocation(line: 75, column: 24, scope: !215, inlinedAt: !192, atomGroup: 17, atomRank: 2)
!235 = !DILocation(line: 76, column: 13, scope: !215, inlinedAt: !192, atomGroup: 18, atomRank: 1)
!236 = !DILocation(line: 78, column: 24, scope: !215, inlinedAt: !192, atomGroup: 19, atomRank: 1)
!237 = !DILocation(line: 79, column: 18, scope: !215, inlinedAt: !192)
!238 = !DILocation(line: 79, column: 25, scope: !215, inlinedAt: !192, atomGroup: 20, atomRank: 1)
!239 = !DILocation(line: 80, column: 18, scope: !215, inlinedAt: !192)
!240 = !DILocation(line: 80, column: 24, scope: !215, inlinedAt: !192)
!241 = !DILocation(line: 80, column: 24, scope: !215, inlinedAt: !192, atomGroup: 21, atomRank: 2)
!242 = !DILocation(line: 81, column: 13, scope: !215, inlinedAt: !192, atomGroup: 22, atomRank: 1)
!243 = !DILocation(line: 83, column: 24, scope: !215, inlinedAt: !192, atomGroup: 23, atomRank: 1)
!244 = !DILocation(line: 85, column: 13, scope: !215, inlinedAt: !192, atomGroup: 25, atomRank: 1)
!245 = !DILocation(line: 87, column: 10, scope: !184, inlinedAt: !192)
!246 = !DILocation(line: 87, column: 16, scope: !184, inlinedAt: !192, atomGroup: 26, atomRank: 1)
!247 = !DILocation(line: 88, column: 5, scope: !184, inlinedAt: !192, atomGroup: 27, atomRank: 1)
!248 = !DILocation(line: 92, column: 5, scope: !176, atomGroup: 1, atomRank: 1)
!249 = distinct !DISubprogram(name: "Port_EftShotFx_StartCinematic", scope: !92, file: !92, line: 96, type: !177, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !250, keyInstructions: true)
!250 = !{!251, !252}
!251 = !DILocalVariable(name: "objId", arg: 1, scope: !249, file: !92, line: 96, type: !15)
!252 = !DILocalVariable(name: "kind", arg: 2, scope: !249, file: !92, line: 96, type: !48)
!253 = !DILocation(line: 0, scope: !249)
!254 = !DILocation(line: 0, scope: !184, inlinedAt: !255)
!255 = distinct !DILocation(line: 97, column: 12, scope: !249)
!256 = !DILocation(line: 54, column: 9, scope: !194, inlinedAt: !255)
!257 = !DILocation(line: 54, column: 20, scope: !194, inlinedAt: !255, atomGroup: 1, atomRank: 2)
!258 = !DILocation(line: 54, column: 20, scope: !194, inlinedAt: !255, atomGroup: 1, atomRank: 1)
!259 = !DILocation(line: 33, column: 54, scope: !144, inlinedAt: !260, atomGroup: 1, atomRank: 2)
!260 = distinct !DILocation(line: 57, column: 11, scope: !184, inlinedAt: !255)
!261 = !DILocation(line: 0, scope: !144, inlinedAt: !260)
!262 = !DILocation(line: 37, column: 18, scope: !164, inlinedAt: !260)
!263 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !260, atomGroup: 5, atomRank: 2)
!264 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !260, atomGroup: 5, atomRank: 1)
!265 = !DILocation(line: 38, column: 20, scope: !170, inlinedAt: !260, atomGroup: 6, atomRank: 2)
!266 = !DILocation(line: 38, column: 13, scope: !170, inlinedAt: !260, atomGroup: 6, atomRank: 1)
!267 = !DILocation(line: 36, column: 32, scope: !166, inlinedAt: !260, atomGroup: 8, atomRank: 2)
!268 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !260, atomGroup: 78, atomRank: 2)
!269 = !DILocation(line: 37, column: 24, scope: !164, inlinedAt: !260, atomGroup: 78, atomRank: 1)
!270 = !DILocation(line: 57, column: 11, scope: !184, inlinedAt: !255, atomGroup: 3, atomRank: 2)
!271 = !DILocation(line: 58, column: 13, scope: !210, inlinedAt: !255, atomGroup: 4, atomRank: 2)
!272 = !DILocation(line: 58, column: 13, scope: !210, inlinedAt: !255, atomGroup: 4, atomRank: 1)
!273 = !DILocation(line: 61, column: 5, scope: !184, inlinedAt: !255, atomGroup: 6, atomRank: 1)
!274 = !DILocation(line: 87, column: 16, scope: !184, inlinedAt: !255)
!275 = !DILocation(line: 63, column: 24, scope: !215, inlinedAt: !255, atomGroup: 7, atomRank: 1)
!276 = !DILocation(line: 64, column: 18, scope: !215, inlinedAt: !255)
!277 = !DILocation(line: 64, column: 25, scope: !215, inlinedAt: !255, atomGroup: 8, atomRank: 1)
!278 = !DILocation(line: 65, column: 18, scope: !215, inlinedAt: !255)
!279 = !DILocation(line: 65, column: 24, scope: !215, inlinedAt: !255)
!280 = !DILocation(line: 65, column: 24, scope: !215, inlinedAt: !255, atomGroup: 9, atomRank: 2)
!281 = !DILocation(line: 66, column: 13, scope: !215, inlinedAt: !255, atomGroup: 10, atomRank: 1)
!282 = !DILocation(line: 68, column: 24, scope: !215, inlinedAt: !255, atomGroup: 11, atomRank: 1)
!283 = !DILocation(line: 69, column: 18, scope: !215, inlinedAt: !255)
!284 = !DILocation(line: 69, column: 25, scope: !215, inlinedAt: !255, atomGroup: 12, atomRank: 1)
!285 = !DILocation(line: 70, column: 18, scope: !215, inlinedAt: !255)
!286 = !DILocation(line: 70, column: 24, scope: !215, inlinedAt: !255)
!287 = !DILocation(line: 70, column: 24, scope: !215, inlinedAt: !255, atomGroup: 13, atomRank: 2)
!288 = !DILocation(line: 71, column: 13, scope: !215, inlinedAt: !255, atomGroup: 14, atomRank: 1)
!289 = !DILocation(line: 73, column: 24, scope: !215, inlinedAt: !255, atomGroup: 15, atomRank: 1)
!290 = !DILocation(line: 74, column: 18, scope: !215, inlinedAt: !255)
!291 = !DILocation(line: 74, column: 25, scope: !215, inlinedAt: !255, atomGroup: 16, atomRank: 1)
!292 = !DILocation(line: 75, column: 18, scope: !215, inlinedAt: !255)
!293 = !DILocation(line: 75, column: 24, scope: !215, inlinedAt: !255)
!294 = !DILocation(line: 75, column: 24, scope: !215, inlinedAt: !255, atomGroup: 17, atomRank: 2)
!295 = !DILocation(line: 76, column: 13, scope: !215, inlinedAt: !255, atomGroup: 18, atomRank: 1)
!296 = !DILocation(line: 78, column: 24, scope: !215, inlinedAt: !255, atomGroup: 19, atomRank: 1)
!297 = !DILocation(line: 79, column: 18, scope: !215, inlinedAt: !255)
!298 = !DILocation(line: 79, column: 25, scope: !215, inlinedAt: !255, atomGroup: 20, atomRank: 1)
!299 = !DILocation(line: 80, column: 18, scope: !215, inlinedAt: !255)
!300 = !DILocation(line: 80, column: 24, scope: !215, inlinedAt: !255)
!301 = !DILocation(line: 80, column: 24, scope: !215, inlinedAt: !255, atomGroup: 21, atomRank: 2)
!302 = !DILocation(line: 81, column: 13, scope: !215, inlinedAt: !255, atomGroup: 22, atomRank: 1)
!303 = !DILocation(line: 83, column: 24, scope: !215, inlinedAt: !255, atomGroup: 23, atomRank: 1)
!304 = !DILocation(line: 85, column: 13, scope: !215, inlinedAt: !255, atomGroup: 25, atomRank: 1)
!305 = !DILocation(line: 87, column: 10, scope: !184, inlinedAt: !255)
!306 = !DILocation(line: 87, column: 16, scope: !184, inlinedAt: !255, atomGroup: 26, atomRank: 2)
!307 = !DILocation(line: 87, column: 16, scope: !184, inlinedAt: !255, atomGroup: 26, atomRank: 1)
!308 = !DILocation(line: 88, column: 5, scope: !184, inlinedAt: !255, atomGroup: 27, atomRank: 1)
!309 = !DILocation(line: 97, column: 5, scope: !249, atomGroup: 1, atomRank: 1)
!310 = distinct !DISubprogram(name: "EftShotFxMgr_Init", scope: !92, file: !92, line: 103, type: !311, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !342, keyInstructions: true)
!311 = !DISubroutineType(types: !312)
!312 = !{null, !313}
!313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !314, size: 64)
!314 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTask", file: !149, line: 45, baseType: !315)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTask", file: !149, line: 35, size: 512, elements: !316)
!316 = !{!317, !318, !322, !326, !330, !336, !339, !340, !341}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !315, file: !149, line: 36, baseType: !48, size: 8)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !315, file: !149, line: 37, baseType: !319, size: 56, offset: 8)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 56, elements: !320)
!320 = !{!321}
!321 = !DISubrange(count: 7)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !315, file: !149, line: 38, baseType: !323, size: 128, offset: 64)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 128, elements: !324)
!324 = !{!325}
!325 = !DISubrange(count: 16)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !315, file: !149, line: 39, baseType: !327, size: 96, offset: 192)
!327 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 96, elements: !328)
!328 = !{!329}
!329 = !DISubrange(count: 12)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !315, file: !149, line: 40, baseType: !331, size: 32, offset: 288)
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 32)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTaskList", file: !149, line: 48, size: 64, elements: !333)
!333 = !{!334, !335}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !332, file: !149, line: 49, baseType: !15, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !332, file: !149, line: 50, baseType: !15, size: 32, offset: 32)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !315, file: !149, line: 41, baseType: !337, size: 32, offset: 320)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 32)
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !315, file: !149, line: 42, baseType: !327, size: 96, offset: 352)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !315, file: !149, line: 43, baseType: !338, size: 32, offset: 448)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !315, file: !149, line: 44, baseType: !15, size: 32, offset: 480)
!342 = !{!343, !344, !351, !367, !369, !370, !374, !375, !379, !383, !386}
!343 = !DILocalVariable(name: "task", arg: 1, scope: !310, file: !92, line: 103, type: !313)
!344 = !DILocalVariable(name: "tex", scope: !310, file: !92, line: 104, type: !345)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTex", file: !149, line: 75, baseType: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTex", file: !149, line: 72, size: 128, elements: !348)
!348 = !{!349, !350}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !347, file: !149, line: 73, baseType: !80, size: 64)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !347, file: !149, line: 74, baseType: !80, size: 64, offset: 64)
!351 = !DILocalVariable(name: "w", scope: !352, file: !92, line: 107, type: !354)
!352 = distinct !DILexicalBlock(scope: !353, file: !92, line: 106, column: 26)
!353 = distinct !DILexicalBlock(scope: !310, file: !92, line: 106, column: 9)
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !355, size: 32)
!355 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTShotFxMgr", file: !149, line: 386, baseType: !356)
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTShotFxMgr", file: !149, line: 380, size: 768, elements: !357)
!357 = !{!358, !359, !361, !365, !366}
!358 = !DIDerivedType(tag: DW_TAG_member, name: "req", scope: !356, file: !149, line: 381, baseType: !158, size: 32)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "lines", scope: !356, file: !149, line: 382, baseType: !360, size: 32, offset: 32)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !356, file: !149, line: 383, baseType: !362, size: 576, offset: 64)
!362 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 576, elements: !363)
!363 = !{!364}
!364 = !DISubrange(count: 72)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !356, file: !149, line: 384, baseType: !345, size: 32, offset: 640)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !356, file: !149, line: 385, baseType: !327, size: 96, offset: 672)
!367 = !DILocalVariable(name: "__r2l1", scope: !368, file: !92, line: 107, type: !81)
!368 = distinct !DILexicalBlock(scope: !352, file: !92, line: 107, column: 45)
!369 = !DILocalVariable(name: "__r2l2", scope: !368, file: !92, line: 107, type: !15)
!370 = !DILocalVariable(name: "__r2l3", scope: !371, file: !92, line: 113, type: !81)
!371 = distinct !DILexicalBlock(scope: !372, file: !92, line: 113, column: 28)
!372 = distinct !DILexicalBlock(scope: !373, file: !92, line: 112, column: 31)
!373 = distinct !DILexicalBlock(scope: !310, file: !92, line: 112, column: 9)
!374 = !DILocalVariable(name: "__r2l4", scope: !371, file: !92, line: 113, type: !15)
!375 = !DILocalVariable(name: "__r2l5", scope: !376, file: !92, line: 117, type: !15)
!376 = distinct !DILexicalBlock(scope: !377, file: !92, line: 117, column: 30)
!377 = distinct !DILexicalBlock(scope: !378, file: !92, line: 116, column: 33)
!378 = distinct !DILexicalBlock(scope: !310, file: !92, line: 116, column: 9)
!379 = !DILocalVariable(name: "__r2l6", scope: !380, file: !92, line: 121, type: !15)
!380 = distinct !DILexicalBlock(scope: !381, file: !92, line: 121, column: 28)
!381 = distinct !DILexicalBlock(scope: !382, file: !92, line: 120, column: 31)
!382 = distinct !DILexicalBlock(scope: !310, file: !92, line: 120, column: 9)
!383 = !DILocalVariable(name: "__r2l7", scope: !384, file: !92, line: 125, type: !385)
!384 = distinct !DILexicalBlock(scope: !310, file: !92, line: 125, column: 6)
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!386 = !DILocalVariable(name: "__r2l8", scope: !384, file: !92, line: 125, type: !345)
!387 = !DILocation(line: 0, scope: !310)
!388 = !DILocation(line: 106, column: 9, scope: !353)
!389 = !DILocation(line: 106, column: 20, scope: !353, atomGroup: 1, atomRank: 2)
!390 = !DILocation(line: 106, column: 20, scope: !353, atomGroup: 1, atomRank: 1)
!391 = !DILocation(line: 0, scope: !368)
!392 = !DILocation(line: 107, column: 115, scope: !368, atomGroup: 4, atomRank: 2)
!393 = !DILocation(line: 107, column: 138, scope: !368, atomGroup: 2, atomRank: 2)
!394 = !DILocation(line: 107, column: 44, scope: !352, atomGroup: 2, atomRank: 2)
!395 = !DILocation(line: 0, scope: !352)
!396 = !DILocation(line: 109, column: 20, scope: !352, atomGroup: 5, atomRank: 1)
!397 = !DILocation(line: 110, column: 9, scope: !352)
!398 = !DILocation(line: 112, column: 9, scope: !373)
!399 = !DILocation(line: 111, column: 5, scope: !352)
!400 = !DILocation(line: 112, column: 21, scope: !373)
!401 = !DILocation(line: 112, column: 25, scope: !373, atomGroup: 6, atomRank: 2)
!402 = !DILocation(line: 112, column: 25, scope: !373, atomGroup: 6, atomRank: 1)
!403 = !DILocation(line: 0, scope: !371)
!404 = !DILocation(line: 113, column: 102, scope: !371, atomGroup: 9, atomRank: 2)
!405 = !DILocation(line: 113, column: 125, scope: !371, atomGroup: 7, atomRank: 2)
!406 = !DILocation(line: 113, column: 27, scope: !372, atomGroup: 7, atomRank: 2)
!407 = !DILocation(line: 113, column: 9, scope: !372)
!408 = !DILocation(line: 113, column: 25, scope: !372, atomGroup: 7, atomRank: 1)
!409 = !DILocation(line: 114, column: 16, scope: !372)
!410 = !DILocation(line: 114, column: 28, scope: !372)
!411 = !DILocation(line: 114, column: 9, scope: !372)
!412 = !DILocation(line: 116, column: 9, scope: !378)
!413 = !DILocation(line: 115, column: 5, scope: !372)
!414 = !DILocation(line: 116, column: 21, scope: !378)
!415 = !DILocation(line: 116, column: 27, scope: !378, atomGroup: 10, atomRank: 2)
!416 = !DILocation(line: 116, column: 27, scope: !378, atomGroup: 10, atomRank: 1)
!417 = !DILocation(line: 117, column: 54, scope: !376, atomGroup: 12, atomRank: 2)
!418 = !DILocation(line: 0, scope: !376)
!419 = !DILocation(line: 117, column: 77, scope: !376, atomGroup: 11, atomRank: 2)
!420 = !DILocation(line: 117, column: 29, scope: !377, atomGroup: 11, atomRank: 2)
!421 = !DILocation(line: 117, column: 9, scope: !377)
!422 = !DILocation(line: 117, column: 21, scope: !377)
!423 = !DILocation(line: 117, column: 27, scope: !377, atomGroup: 11, atomRank: 1)
!424 = !DILocation(line: 118, column: 16, scope: !377)
!425 = !DILocation(line: 118, column: 28, scope: !377)
!426 = !DILocation(line: 118, column: 9, scope: !377)
!427 = !DILocation(line: 120, column: 9, scope: !382)
!428 = !DILocation(line: 119, column: 5, scope: !377)
!429 = !DILocation(line: 120, column: 21, scope: !382)
!430 = !DILocation(line: 120, column: 25, scope: !382, atomGroup: 13, atomRank: 2)
!431 = !DILocation(line: 120, column: 25, scope: !382, atomGroup: 13, atomRank: 1)
!432 = !DILocation(line: 121, column: 52, scope: !380, atomGroup: 15, atomRank: 2)
!433 = !DILocation(line: 0, scope: !380)
!434 = !DILocation(line: 121, column: 75, scope: !380, atomGroup: 14, atomRank: 2)
!435 = !DILocation(line: 121, column: 27, scope: !381, atomGroup: 14, atomRank: 2)
!436 = !DILocation(line: 121, column: 9, scope: !381)
!437 = !DILocation(line: 121, column: 21, scope: !381)
!438 = !DILocation(line: 121, column: 25, scope: !381, atomGroup: 14, atomRank: 1)
!439 = !DILocation(line: 122, column: 16, scope: !381)
!440 = !DILocation(line: 122, column: 28, scope: !381)
!441 = !DILocation(line: 122, column: 9, scope: !381)
!442 = !DILocation(line: 124, column: 11, scope: !310)
!443 = !DILocation(line: 124, column: 23, scope: !310, atomGroup: 16, atomRank: 2)
!444 = !DILocation(line: 123, column: 5, scope: !381)
!445 = !DILocation(line: 125, column: 30, scope: !384, atomGroup: 17, atomRank: 2)
!446 = !DILocation(line: 0, scope: !384)
!447 = !DILocation(line: 125, column: 107, scope: !384)
!448 = !DILocation(line: 125, column: 91, scope: !384)
!449 = !DILocation(line: 126, column: 1, scope: !310, atomGroup: 19, atomRank: 1)
!450 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !92, file: !92, line: 17, type: !451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!451 = !DISubroutineType(types: !452)
!452 = !{!15}
!453 = !DISubprogram(name: "BtlPool_Alloc", scope: !92, file: !92, line: 18, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!454 = !DISubroutineType(types: !455)
!455 = !{!456, !15, !15}
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!457 = !DISubprogram(name: "memset", scope: !92, file: !92, line: 15, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{!456, !456, !15, !88}
!460 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !92, file: !92, line: 19, type: !461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!461 = !DISubroutineType(types: !462)
!462 = !{!385, !15}
!463 = !DISubprogram(name: "EftTexSet_Load4", scope: !92, file: !92, line: 20, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubroutineType(types: !465)
!465 = !{null, !466, !385}
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 64)
!467 = distinct !DISubprogram(name: "EftShotFx_Term", scope: !92, file: !92, line: 240, type: !468, scopeLine: 240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !470, keyInstructions: true)
!468 = !DISubroutineType(types: !469)
!469 = !{null}
!470 = !{!471, !475, !476, !480, !481, !485, !486, !490}
!471 = !DILocalVariable(name: "__r2l9", scope: !472, file: !92, line: 242, type: !75)
!472 = distinct !DILexicalBlock(scope: !473, file: !92, line: 242, column: 10)
!473 = distinct !DILexicalBlock(scope: !474, file: !92, line: 241, column: 85)
!474 = distinct !DILexicalBlock(scope: !467, file: !92, line: 241, column: 9)
!475 = !DILocalVariable(name: "__r2l10", scope: !472, file: !92, line: 242, type: !15)
!476 = !DILocalVariable(name: "__r2l11", scope: !477, file: !92, line: 246, type: !10)
!477 = distinct !DILexicalBlock(scope: !478, file: !92, line: 246, column: 10)
!478 = distinct !DILexicalBlock(scope: !479, file: !92, line: 245, column: 85)
!479 = distinct !DILexicalBlock(scope: !467, file: !92, line: 245, column: 9)
!480 = !DILocalVariable(name: "__r2l12", scope: !477, file: !92, line: 246, type: !15)
!481 = !DILocalVariable(name: "__r2l13", scope: !482, file: !92, line: 250, type: !22)
!482 = distinct !DILexicalBlock(scope: !483, file: !92, line: 250, column: 10)
!483 = distinct !DILexicalBlock(scope: !484, file: !92, line: 249, column: 87)
!484 = distinct !DILexicalBlock(scope: !467, file: !92, line: 249, column: 9)
!485 = !DILocalVariable(name: "__r2l14", scope: !482, file: !92, line: 250, type: !15)
!486 = !DILocalVariable(name: "__r2l15", scope: !487, file: !92, line: 254, type: !4)
!487 = distinct !DILexicalBlock(scope: !488, file: !92, line: 254, column: 10)
!488 = distinct !DILexicalBlock(scope: !489, file: !92, line: 253, column: 80)
!489 = distinct !DILexicalBlock(scope: !467, file: !92, line: 253, column: 9)
!490 = !DILocalVariable(name: "__r2l16", scope: !487, file: !92, line: 254, type: !15)
!491 = !DILocation(line: 241, column: 10, scope: !474)
!492 = !DILocation(line: 241, column: 75, scope: !474)
!493 = !DILocation(line: 241, column: 79, scope: !474, atomGroup: 1, atomRank: 2)
!494 = !DILocation(line: 241, column: 79, scope: !474, atomGroup: 1, atomRank: 1)
!495 = !DILocation(line: 0, scope: !472)
!496 = !DILocation(line: 242, column: 129, scope: !472, atomGroup: 3, atomRank: 2)
!497 = !DILocation(line: 242, column: 174, scope: !472)
!498 = !DILocation(line: 242, column: 152, scope: !472)
!499 = !DILocation(line: 243, column: 10, scope: !473)
!500 = !DILocation(line: 243, column: 75, scope: !473)
!501 = !DILocation(line: 243, column: 79, scope: !473, atomGroup: 4, atomRank: 1)
!502 = !DILocation(line: 245, column: 10, scope: !479)
!503 = !DILocation(line: 244, column: 5, scope: !473)
!504 = !DILocation(line: 245, column: 75, scope: !479)
!505 = !DILocation(line: 245, column: 79, scope: !479, atomGroup: 5, atomRank: 2)
!506 = !DILocation(line: 245, column: 79, scope: !479, atomGroup: 5, atomRank: 1)
!507 = !DILocation(line: 0, scope: !477)
!508 = !DILocation(line: 246, column: 130, scope: !477, atomGroup: 7, atomRank: 2)
!509 = !DILocation(line: 246, column: 175, scope: !477)
!510 = !DILocation(line: 246, column: 153, scope: !477)
!511 = !DILocation(line: 247, column: 10, scope: !478)
!512 = !DILocation(line: 247, column: 79, scope: !478, atomGroup: 8, atomRank: 1)
!513 = !DILocation(line: 249, column: 10, scope: !484)
!514 = !DILocation(line: 248, column: 5, scope: !478)
!515 = !DILocation(line: 249, column: 75, scope: !484)
!516 = !DILocation(line: 249, column: 81, scope: !484, atomGroup: 9, atomRank: 2)
!517 = !DILocation(line: 249, column: 81, scope: !484, atomGroup: 9, atomRank: 1)
!518 = !DILocation(line: 0, scope: !482)
!519 = !DILocation(line: 250, column: 132, scope: !482, atomGroup: 11, atomRank: 2)
!520 = !DILocation(line: 250, column: 177, scope: !482)
!521 = !DILocation(line: 250, column: 155, scope: !482)
!522 = !DILocation(line: 251, column: 10, scope: !483)
!523 = !DILocation(line: 251, column: 75, scope: !483)
!524 = !DILocation(line: 251, column: 81, scope: !483, atomGroup: 12, atomRank: 1)
!525 = !DILocation(line: 253, column: 10, scope: !489)
!526 = !DILocation(line: 252, column: 5, scope: !483)
!527 = !DILocation(line: 253, column: 74, scope: !489, atomGroup: 13, atomRank: 2)
!528 = !DILocation(line: 253, column: 74, scope: !489, atomGroup: 13, atomRank: 1)
!529 = !DILocation(line: 0, scope: !487)
!530 = !DILocation(line: 254, column: 125, scope: !487, atomGroup: 15, atomRank: 2)
!531 = !DILocation(line: 254, column: 170, scope: !487)
!532 = !DILocation(line: 254, column: 148, scope: !487)
!533 = !DILocation(line: 255, column: 74, scope: !488, atomGroup: 16, atomRank: 1)
!534 = !DILocation(line: 256, column: 5, scope: !488)
!535 = !DILocation(line: 257, column: 1, scope: !467, atomGroup: 17, atomRank: 1)
!536 = !DISubprogram(name: "BtlPool_Free", scope: !92, file: !92, line: 235, type: !537, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!537 = !DISubroutineType(types: !538)
!538 = !{null, !15, !456}
!539 = distinct !DISubprogram(name: "EftShotFx_Update", scope: !92, file: !92, line: 260, type: !468, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!540 = !DILocation(line: 261, column: 5, scope: !539)
!541 = !DILocation(line: 345, column: 11, scope: !542, inlinedAt: !548)
!542 = distinct !DILexicalBlock(scope: !543, file: !92, line: 345, column: 9)
!543 = distinct !DISubprogram(name: "EftShotFx_UpdateLines", scope: !92, file: !92, line: 340, type: !468, scopeLine: 340, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !544, keyInstructions: true)
!544 = !{!545, !546, !547}
!545 = !DILocalVariable(name: "p", scope: !543, file: !92, line: 341, type: !22)
!546 = !DILocalVariable(name: "cur", scope: !543, file: !92, line: 342, type: !22)
!547 = !DILocalVariable(name: "done", scope: !543, file: !92, line: 343, type: !15)
!548 = distinct !DILocation(line: 262, column: 5, scope: !539)
!549 = !DILocation(line: 345, column: 29, scope: !542, inlinedAt: !548)
!550 = !DILocation(line: 345, column: 35, scope: !542, inlinedAt: !548)
!551 = !DILocation(line: 345, column: 35, scope: !542, inlinedAt: !548, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 345, column: 9, scope: !542, inlinedAt: !548, atomGroup: 1, atomRank: 1)
!553 = !DILocation(line: 346, column: 14, scope: !554, inlinedAt: !548)
!554 = distinct !DILexicalBlock(scope: !542, file: !92, line: 345, column: 45)
!555 = !DILocation(line: 346, column: 79, scope: !554, inlinedAt: !548)
!556 = !DILocation(line: 346, column: 79, scope: !554, inlinedAt: !548, atomGroup: 2, atomRank: 2)
!557 = !DILocation(line: 0, scope: !543, inlinedAt: !548)
!558 = !DILocation(line: 347, column: 18, scope: !554, inlinedAt: !548, atomGroup: 120, atomRank: 1)
!559 = !DILocation(line: 347, column: 9, scope: !554, inlinedAt: !548, atomGroup: 121, atomRank: 1)
!560 = !DILocation(line: 349, column: 35, scope: !561, inlinedAt: !548)
!561 = distinct !DILexicalBlock(scope: !554, file: !92, line: 347, column: 24)
!562 = !DILocation(line: 349, column: 20, scope: !561, inlinedAt: !548, atomGroup: 6, atomRank: 2)
!563 = !DILocation(line: 350, column: 20, scope: !561, inlinedAt: !548)
!564 = !DILocation(line: 350, column: 20, scope: !561, inlinedAt: !548, atomGroup: 7, atomRank: 2)
!565 = !DILocation(line: 351, column: 17, scope: !566, inlinedAt: !548, atomGroup: 8, atomRank: 2)
!566 = distinct !DILexicalBlock(scope: !561, file: !92, line: 351, column: 17)
!567 = !DILocation(line: 351, column: 17, scope: !566, inlinedAt: !548, atomGroup: 8, atomRank: 1)
!568 = !DILocation(line: 352, column: 22, scope: !569, inlinedAt: !548)
!569 = distinct !DILexicalBlock(scope: !566, file: !92, line: 351, column: 23)
!570 = !DILocation(line: 352, column: 28, scope: !569, inlinedAt: !548, atomGroup: 9, atomRank: 1)
!571 = !DILocation(line: 353, column: 26, scope: !572, inlinedAt: !548)
!572 = distinct !DILexicalBlock(scope: !569, file: !92, line: 353, column: 21)
!573 = !DILocation(line: 353, column: 31, scope: !572, inlinedAt: !548, atomGroup: 10, atomRank: 2)
!574 = !DILocation(line: 353, column: 31, scope: !572, inlinedAt: !548, atomGroup: 10, atomRank: 1)
!575 = !DILocation(line: 0, scope: !572, inlinedAt: !548)
!576 = !DILocation(line: 358, column: 26, scope: !577, inlinedAt: !548)
!577 = distinct !DILexicalBlock(scope: !569, file: !92, line: 358, column: 21)
!578 = !DILocation(line: 358, column: 31, scope: !577, inlinedAt: !548, atomGroup: 13, atomRank: 2)
!579 = !DILocation(line: 0, scope: !577, inlinedAt: !548)
!580 = !DILocation(line: 358, column: 31, scope: !577, inlinedAt: !548, atomGroup: 13, atomRank: 1)
!581 = !DILocation(line: 359, column: 22, scope: !582, inlinedAt: !548)
!582 = distinct !DILexicalBlock(scope: !577, file: !92, line: 358, column: 37)
!583 = !DILocation(line: 359, column: 87, scope: !582, inlinedAt: !548)
!584 = !DILocation(line: 359, column: 92, scope: !582, inlinedAt: !548, atomGroup: 14, atomRank: 1)
!585 = !DILocation(line: 360, column: 17, scope: !582, inlinedAt: !548)
!586 = !DILocation(line: 361, column: 32, scope: !587, inlinedAt: !548)
!587 = distinct !DILexicalBlock(scope: !577, file: !92, line: 360, column: 24)
!588 = !DILocation(line: 361, column: 37, scope: !587, inlinedAt: !548, atomGroup: 15, atomRank: 1)
!589 = !DILocation(line: 363, column: 27, scope: !569, inlinedAt: !548, atomGroup: 16, atomRank: 1)
!590 = !DILocation(line: 364, column: 27, scope: !569, inlinedAt: !548, atomGroup: 17, atomRank: 1)
!591 = !DILocation(line: 365, column: 18, scope: !569, inlinedAt: !548)
!592 = !DILocation(line: 365, column: 83, scope: !569, inlinedAt: !548)
!593 = !DILocation(line: 365, column: 88, scope: !569, inlinedAt: !548)
!594 = !DILocation(line: 365, column: 88, scope: !569, inlinedAt: !548, atomGroup: 18, atomRank: 2)
!595 = !DILocation(line: 365, column: 88, scope: !569, inlinedAt: !548, atomGroup: 18, atomRank: 1)
!596 = !DILocation(line: 366, column: 13, scope: !569, inlinedAt: !548)
!597 = !DILocation(line: 347, column: 18, scope: !554, inlinedAt: !548, atomGroup: 3, atomRank: 1)
!598 = !DILocation(line: 347, column: 9, scope: !554, inlinedAt: !548, atomGroup: 4, atomRank: 1)
!599 = distinct !{!599, !600, !601}
!600 = !DILocation(line: 347, column: 9, scope: !554, inlinedAt: !548)
!601 = !DILocation(line: 367, column: 9, scope: !554, inlinedAt: !548)
!602 = !DILocation(line: 263, column: 1, scope: !539, atomGroup: 1, atomRank: 1)
!603 = distinct !DISubprogram(name: "EftShotFx_UpdateReqs", scope: !92, file: !92, line: 430, type: !468, scopeLine: 430, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !604, keyInstructions: true)
!604 = !{!605, !606, !607, !608, !614}
!605 = !DILocalVariable(name: "r", scope: !603, file: !92, line: 431, type: !10)
!606 = !DILocalVariable(name: "i", scope: !603, file: !92, line: 432, type: !15)
!607 = !DILocalVariable(name: "j", scope: !603, file: !92, line: 433, type: !15)
!608 = !DILocalVariable(name: "visual", scope: !609, file: !92, line: 447, type: !613)
!609 = distinct !DILexicalBlock(scope: !610, file: !92, line: 436, column: 33)
!610 = distinct !DILexicalBlock(scope: !611, file: !92, line: 436, column: 9)
!611 = distinct !DILexicalBlock(scope: !612, file: !92, line: 435, column: 45)
!612 = distinct !DILexicalBlock(scope: !603, file: !92, line: 435, column: 9)
!613 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!614 = !DILocalVariable(name: "simulationRand", scope: !609, file: !92, line: 448, type: !615)
!615 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !81)
!616 = !DILocation(line: 435, column: 11, scope: !612)
!617 = !DILocation(line: 435, column: 29, scope: !612)
!618 = !DILocation(line: 435, column: 35, scope: !612)
!619 = !DILocation(line: 435, column: 35, scope: !612, atomGroup: 1, atomRank: 2)
!620 = !DILocation(line: 435, column: 9, scope: !612, atomGroup: 1, atomRank: 1)
!621 = !DILocation(line: 0, scope: !603)
!622 = !DILocation(line: 437, column: 19, scope: !609)
!623 = !DILocation(line: 437, column: 84, scope: !609)
!624 = !DILocation(line: 437, column: 18, scope: !609, atomGroup: 5, atomRank: 2)
!625 = !DILocation(line: 438, column: 20, scope: !626)
!626 = distinct !DILexicalBlock(scope: !609, file: !92, line: 438, column: 17)
!627 = !DILocation(line: 438, column: 26, scope: !626, atomGroup: 6, atomRank: 2)
!628 = !DILocation(line: 438, column: 26, scope: !626, atomGroup: 6, atomRank: 1)
!629 = !DILocation(line: 447, column: 42, scope: !609)
!630 = !DILocation(line: 447, column: 51, scope: !609, atomGroup: 10, atomRank: 3)
!631 = !DILocation(line: 0, scope: !609)
!632 = !DILocation(line: 448, column: 55, scope: !609, atomGroup: 11, atomRank: 2)
!633 = !DILocation(line: 449, column: 17, scope: !634, atomGroup: 12, atomRank: 1)
!634 = distinct !DILexicalBlock(scope: !609, file: !92, line: 449, column: 17)
!635 = !DILocation(line: 450, column: 54, scope: !634)
!636 = !DILocation(line: 450, column: 34, scope: !634)
!637 = !DILocation(line: 450, column: 63, scope: !634)
!638 = !DILocation(line: 450, column: 89, scope: !634)
!639 = !DILocation(line: 450, column: 72, scope: !634)
!640 = !DILocation(line: 450, column: 70, scope: !634)
!641 = !DILocation(line: 450, column: 95, scope: !634, atomGroup: 13, atomRank: 2)
!642 = !DILocation(line: 450, column: 31, scope: !634, atomGroup: 13, atomRank: 1)
!643 = !DILocation(line: 452, column: 20, scope: !644)
!644 = distinct !DILexicalBlock(scope: !609, file: !92, line: 452, column: 17)
!645 = !DILocation(line: 450, column: 17, scope: !634)
!646 = !DILocation(line: 452, column: 26, scope: !644)
!647 = !DILocation(line: 452, column: 26, scope: !644, atomGroup: 14, atomRank: 2)
!648 = !DILocation(line: 452, column: 26, scope: !644, atomGroup: 14, atomRank: 1)
!649 = !DILocation(line: 453, column: 30, scope: !650)
!650 = distinct !DILexicalBlock(scope: !651, file: !92, line: 453, column: 21)
!651 = distinct !DILexicalBlock(scope: !644, file: !92, line: 452, column: 45)
!652 = !DILocation(line: 453, column: 30, scope: !650, atomGroup: 15, atomRank: 2)
!653 = !DILocation(line: 453, column: 30, scope: !650, atomGroup: 15, atomRank: 1)
!654 = !DILocation(line: 454, column: 36, scope: !655)
!655 = distinct !DILexicalBlock(scope: !656, file: !92, line: 454, column: 25)
!656 = distinct !DILexicalBlock(scope: !650, file: !92, line: 453, column: 39)
!657 = !DILocation(line: 454, column: 36, scope: !655, atomGroup: 16, atomRank: 2)
!658 = !DILocation(line: 454, column: 25, scope: !655, atomGroup: 16, atomRank: 1)
!659 = !DILocation(line: 456, column: 57, scope: !660)
!660 = distinct !DILexicalBlock(scope: !661, file: !92, line: 455, column: 49)
!661 = distinct !DILexicalBlock(scope: !662, file: !92, line: 455, column: 25)
!662 = distinct !DILexicalBlock(scope: !655, file: !92, line: 454, column: 46)
!663 = !DILocation(line: 456, column: 29, scope: !660)
!664 = !DILocation(line: 458, column: 34, scope: !662)
!665 = !DILocation(line: 458, column: 34, scope: !662, atomGroup: 22, atomRank: 2)
!666 = !DILocation(line: 458, column: 34, scope: !662, atomGroup: 22, atomRank: 1)
!667 = !DILocation(line: 459, column: 21, scope: !662)
!668 = !DILocation(line: 461, column: 49, scope: !669)
!669 = distinct !DILexicalBlock(scope: !650, file: !92, line: 460, column: 24)
!670 = !DILocation(line: 461, column: 21, scope: !669)
!671 = !DILocation(line: 464, column: 20, scope: !672)
!672 = distinct !DILexicalBlock(scope: !609, file: !92, line: 464, column: 17)
!673 = !DILocation(line: 464, column: 26, scope: !672)
!674 = !DILocation(line: 464, column: 26, scope: !672, atomGroup: 23, atomRank: 2)
!675 = !DILocation(line: 464, column: 26, scope: !672, atomGroup: 23, atomRank: 1)
!676 = !DILocation(line: 465, column: 24, scope: !677)
!677 = distinct !DILexicalBlock(scope: !678, file: !92, line: 465, column: 21)
!678 = distinct !DILexicalBlock(scope: !672, file: !92, line: 464, column: 35)
!679 = !DILocation(line: 465, column: 31, scope: !677, atomGroup: 24, atomRank: 1)
!680 = !DILocation(line: 466, column: 30, scope: !681, atomGroup: 25, atomRank: 2)
!681 = distinct !DILexicalBlock(scope: !677, file: !92, line: 465, column: 37)
!682 = !DILocation(line: 468, column: 31, scope: !683, atomGroup: 105, atomRank: 1)
!683 = distinct !DILexicalBlock(scope: !678, file: !92, line: 468, column: 21)
!684 = !DILocation(line: 469, column: 30, scope: !685, atomGroup: 27, atomRank: 2)
!685 = distinct !DILexicalBlock(scope: !683, file: !92, line: 468, column: 37)
!686 = !DILocation(line: 470, column: 36, scope: !687)
!687 = distinct !DILexicalBlock(scope: !685, file: !92, line: 470, column: 25)
!688 = !DILocation(line: 470, column: 36, scope: !687, atomGroup: 28, atomRank: 2)
!689 = !DILocation(line: 470, column: 25, scope: !687, atomGroup: 28, atomRank: 1)
!690 = !DILocation(line: 0, scope: !678)
!691 = !DILocation(line: 474, column: 30, scope: !692)
!692 = distinct !DILexicalBlock(scope: !678, file: !92, line: 474, column: 21)
!693 = !DILocation(line: 474, column: 24, scope: !692)
!694 = !DILocation(line: 474, column: 30, scope: !692, atomGroup: 30, atomRank: 2)
!695 = !DILocation(line: 474, column: 30, scope: !692, atomGroup: 30, atomRank: 1)
!696 = !DILocation(line: 475, column: 36, scope: !697)
!697 = distinct !DILexicalBlock(scope: !698, file: !92, line: 475, column: 25)
!698 = distinct !DILexicalBlock(scope: !692, file: !92, line: 474, column: 39)
!699 = !DILocation(line: 475, column: 36, scope: !697, atomGroup: 31, atomRank: 2)
!700 = !DILocation(line: 475, column: 25, scope: !697, atomGroup: 31, atomRank: 1)
!701 = !DILocation(line: 476, column: 56, scope: !702)
!702 = distinct !DILexicalBlock(scope: !697, file: !92, line: 475, column: 46)
!703 = !DILocation(line: 476, column: 25, scope: !702)
!704 = !DILocation(line: 478, column: 30, scope: !698)
!705 = !DILocation(line: 481, column: 26, scope: !678)
!706 = !DILocation(line: 477, column: 21, scope: !702)
!707 = !DILocation(line: 479, column: 30, scope: !698, atomGroup: 33, atomRank: 2)
!708 = !DILocation(line: 479, column: 30, scope: !698, atomGroup: 33, atomRank: 1)
!709 = !DILocation(line: 480, column: 17, scope: !698)
!710 = !DILocation(line: 481, column: 26, scope: !678, atomGroup: 34, atomRank: 2)
!711 = !DILocation(line: 481, column: 26, scope: !678, atomGroup: 34, atomRank: 1)
!712 = !DILocation(line: 482, column: 13, scope: !678)
!713 = !DILocation(line: 483, column: 20, scope: !714)
!714 = distinct !DILexicalBlock(scope: !609, file: !92, line: 483, column: 17)
!715 = !DILocation(line: 483, column: 26, scope: !714)
!716 = !DILocation(line: 483, column: 26, scope: !714, atomGroup: 35, atomRank: 2)
!717 = !DILocation(line: 483, column: 26, scope: !714, atomGroup: 35, atomRank: 1)
!718 = !DILocation(line: 484, column: 24, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !92, line: 484, column: 21)
!720 = distinct !DILexicalBlock(scope: !714, file: !92, line: 483, column: 35)
!721 = !DILocation(line: 484, column: 31, scope: !719, atomGroup: 36, atomRank: 1)
!722 = !DILocation(line: 485, column: 30, scope: !723, atomGroup: 37, atomRank: 2)
!723 = distinct !DILexicalBlock(scope: !719, file: !92, line: 484, column: 37)
!724 = !DILocation(line: 487, column: 31, scope: !725, atomGroup: 106, atomRank: 1)
!725 = distinct !DILexicalBlock(scope: !720, file: !92, line: 487, column: 21)
!726 = !DILocation(line: 489, column: 30, scope: !727, atomGroup: 40, atomRank: 2)
!727 = distinct !DILexicalBlock(scope: !725, file: !92, line: 487, column: 37)
!728 = !DILocation(line: 490, column: 36, scope: !729)
!729 = distinct !DILexicalBlock(scope: !727, file: !92, line: 490, column: 25)
!730 = !DILocation(line: 490, column: 36, scope: !729, atomGroup: 41, atomRank: 2)
!731 = !DILocation(line: 490, column: 25, scope: !729, atomGroup: 41, atomRank: 1)
!732 = !DILocation(line: 0, scope: !720)
!733 = !DILocation(line: 494, column: 30, scope: !734)
!734 = distinct !DILexicalBlock(scope: !720, file: !92, line: 494, column: 21)
!735 = !DILocation(line: 494, column: 24, scope: !734)
!736 = !DILocation(line: 494, column: 30, scope: !734, atomGroup: 43, atomRank: 2)
!737 = !DILocation(line: 494, column: 30, scope: !734, atomGroup: 43, atomRank: 1)
!738 = !DILocation(line: 495, column: 36, scope: !739)
!739 = distinct !DILexicalBlock(scope: !740, file: !92, line: 495, column: 25)
!740 = distinct !DILexicalBlock(scope: !734, file: !92, line: 494, column: 39)
!741 = !DILocation(line: 495, column: 36, scope: !739, atomGroup: 44, atomRank: 2)
!742 = !DILocation(line: 495, column: 25, scope: !739, atomGroup: 44, atomRank: 1)
!743 = !DILocation(line: 496, column: 56, scope: !744)
!744 = distinct !DILexicalBlock(scope: !739, file: !92, line: 495, column: 46)
!745 = !DILocation(line: 496, column: 25, scope: !744)
!746 = !DILocation(line: 498, column: 30, scope: !740)
!747 = !DILocation(line: 501, column: 26, scope: !720)
!748 = !DILocation(line: 497, column: 21, scope: !744)
!749 = !DILocation(line: 499, column: 30, scope: !740, atomGroup: 46, atomRank: 2)
!750 = !DILocation(line: 499, column: 30, scope: !740, atomGroup: 46, atomRank: 1)
!751 = !DILocation(line: 500, column: 17, scope: !740)
!752 = !DILocation(line: 501, column: 26, scope: !720, atomGroup: 47, atomRank: 2)
!753 = !DILocation(line: 501, column: 26, scope: !720, atomGroup: 47, atomRank: 1)
!754 = !DILocation(line: 502, column: 13, scope: !720)
!755 = !DILocation(line: 504, column: 17, scope: !756, atomGroup: 48, atomRank: 1)
!756 = distinct !DILexicalBlock(scope: !609, file: !92, line: 504, column: 17)
!757 = !DILocation(line: 505, column: 31, scope: !756, atomGroup: 49, atomRank: 1)
!758 = !DILocation(line: 505, column: 17, scope: !756)
!759 = !DILocation(line: 436, column: 9, scope: !611, atomGroup: 4, atomRank: 1)
!760 = distinct !{!760, !761, !762}
!761 = !DILocation(line: 436, column: 9, scope: !611)
!762 = !DILocation(line: 507, column: 9, scope: !611)
!763 = !DILocation(line: 509, column: 1, scope: !603, atomGroup: 52, atomRank: 1)
!764 = !DILocation(line: 345, column: 11, scope: !542)
!765 = !DILocation(line: 345, column: 29, scope: !542)
!766 = !DILocation(line: 345, column: 35, scope: !542)
!767 = !DILocation(line: 345, column: 35, scope: !542, atomGroup: 1, atomRank: 2)
!768 = !DILocation(line: 345, column: 9, scope: !542, atomGroup: 1, atomRank: 1)
!769 = !DILocation(line: 346, column: 14, scope: !554)
!770 = !DILocation(line: 346, column: 79, scope: !554)
!771 = !DILocation(line: 346, column: 79, scope: !554, atomGroup: 2, atomRank: 2)
!772 = !DILocation(line: 0, scope: !543)
!773 = !DILocation(line: 347, column: 18, scope: !554, atomGroup: 120, atomRank: 1)
!774 = !DILocation(line: 347, column: 9, scope: !554, atomGroup: 121, atomRank: 1)
!775 = !DILocation(line: 349, column: 35, scope: !561)
!776 = !DILocation(line: 349, column: 20, scope: !561, atomGroup: 6, atomRank: 2)
!777 = !DILocation(line: 350, column: 20, scope: !561)
!778 = !DILocation(line: 350, column: 20, scope: !561, atomGroup: 7, atomRank: 2)
!779 = !DILocation(line: 351, column: 17, scope: !566, atomGroup: 8, atomRank: 2)
!780 = !DILocation(line: 351, column: 17, scope: !566, atomGroup: 8, atomRank: 1)
!781 = !DILocation(line: 352, column: 22, scope: !569)
!782 = !DILocation(line: 352, column: 28, scope: !569, atomGroup: 9, atomRank: 1)
!783 = !DILocation(line: 353, column: 26, scope: !572)
!784 = !DILocation(line: 353, column: 31, scope: !572, atomGroup: 10, atomRank: 2)
!785 = !DILocation(line: 353, column: 31, scope: !572, atomGroup: 10, atomRank: 1)
!786 = !DILocation(line: 0, scope: !572)
!787 = !DILocation(line: 358, column: 26, scope: !577)
!788 = !DILocation(line: 358, column: 31, scope: !577, atomGroup: 13, atomRank: 2)
!789 = !DILocation(line: 0, scope: !577)
!790 = !DILocation(line: 358, column: 31, scope: !577, atomGroup: 13, atomRank: 1)
!791 = !DILocation(line: 359, column: 22, scope: !582)
!792 = !DILocation(line: 359, column: 87, scope: !582)
!793 = !DILocation(line: 359, column: 92, scope: !582, atomGroup: 14, atomRank: 1)
!794 = !DILocation(line: 360, column: 17, scope: !582)
!795 = !DILocation(line: 361, column: 32, scope: !587)
!796 = !DILocation(line: 361, column: 37, scope: !587, atomGroup: 15, atomRank: 1)
!797 = !DILocation(line: 363, column: 27, scope: !569, atomGroup: 16, atomRank: 1)
!798 = !DILocation(line: 364, column: 27, scope: !569, atomGroup: 17, atomRank: 1)
!799 = !DILocation(line: 365, column: 18, scope: !569)
!800 = !DILocation(line: 365, column: 83, scope: !569)
!801 = !DILocation(line: 365, column: 88, scope: !569)
!802 = !DILocation(line: 365, column: 88, scope: !569, atomGroup: 18, atomRank: 2)
!803 = !DILocation(line: 365, column: 88, scope: !569, atomGroup: 18, atomRank: 1)
!804 = !DILocation(line: 366, column: 13, scope: !569)
!805 = !DILocation(line: 347, column: 18, scope: !554, atomGroup: 3, atomRank: 1)
!806 = !DILocation(line: 347, column: 9, scope: !554, atomGroup: 4, atomRank: 1)
!807 = distinct !{!807, !808, !809}
!808 = !DILocation(line: 347, column: 9, scope: !554)
!809 = !DILocation(line: 367, column: 9, scope: !554)
!810 = !DILocation(line: 369, column: 1, scope: !543, atomGroup: 19, atomRank: 1)
!811 = distinct !DISubprogram(name: "EftShotFx_PostUpdate", scope: !92, file: !92, line: 266, type: !468, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!812 = !DILocalVariable(name: "a", arg: 1, scope: !813, file: !92, line: 512, type: !15)
!813 = distinct !DISubprogram(name: "EftShotFx_UpdateTexture", scope: !92, file: !92, line: 512, type: !814, scopeLine: 512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !816, keyInstructions: true)
!814 = !DISubroutineType(types: !815)
!815 = !{null, !15, !15}
!816 = !{!812, !817}
!817 = !DILocalVariable(name: "b", arg: 2, scope: !813, file: !92, line: 512, type: !15)
!818 = !DILocation(line: 0, scope: !813, inlinedAt: !819)
!819 = distinct !DILocation(line: 267, column: 5, scope: !811)
!820 = !DILocation(line: 513, column: 10, scope: !821, inlinedAt: !819)
!821 = distinct !DILexicalBlock(scope: !813, file: !92, line: 513, column: 9)
!822 = !DILocation(line: 513, column: 75, scope: !821, inlinedAt: !819)
!823 = !DILocation(line: 513, column: 81, scope: !821, inlinedAt: !819, atomGroup: 1, atomRank: 2)
!824 = !DILocation(line: 513, column: 81, scope: !821, inlinedAt: !819, atomGroup: 1, atomRank: 1)
!825 = !DILocation(line: 514, column: 91, scope: !826, inlinedAt: !819)
!826 = distinct !DILexicalBlock(scope: !821, file: !92, line: 513, column: 87)
!827 = !DILocation(line: 514, column: 25, scope: !826, inlinedAt: !819)
!828 = !DILocation(line: 514, column: 9, scope: !826, inlinedAt: !819)
!829 = !DILocation(line: 515, column: 5, scope: !826, inlinedAt: !819)
!830 = !DILocation(line: 268, column: 1, scope: !811, atomGroup: 1, atomRank: 1)
!831 = !DILocation(line: 0, scope: !813)
!832 = !DILocation(line: 513, column: 10, scope: !821)
!833 = !DILocation(line: 513, column: 75, scope: !821)
!834 = !DILocation(line: 513, column: 81, scope: !821, atomGroup: 1, atomRank: 2)
!835 = !DILocation(line: 513, column: 81, scope: !821, atomGroup: 1, atomRank: 1)
!836 = !DILocation(line: 514, column: 91, scope: !826)
!837 = !DILocation(line: 514, column: 25, scope: !826)
!838 = !DILocation(line: 514, column: 9, scope: !826)
!839 = !DILocation(line: 515, column: 5, scope: !826)
!840 = !DILocation(line: 516, column: 1, scope: !813, atomGroup: 2, atomRank: 1)
!841 = distinct !DISubprogram(name: "EftShotFx_Draw", scope: !92, file: !92, line: 271, type: !468, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!842 = !DILocation(line: 272, column: 21, scope: !841)
!843 = !DILocation(line: 272, column: 86, scope: !841)
!844 = !DILocation(line: 272, column: 19, scope: !841)
!845 = !DILocation(line: 272, column: 95, scope: !841)
!846 = !DILocation(line: 272, column: 108, scope: !841)
!847 = !DILocation(line: 272, column: 94, scope: !841)
!848 = !DILocation(line: 272, column: 5, scope: !841)
!849 = !DILocation(line: 273, column: 172, scope: !841)
!850 = !DILocation(line: 273, column: 171, scope: !841)
!851 = !DILocation(line: 273, column: 252, scope: !841, atomGroup: 3, atomRank: 1)
!852 = !DILocation(line: 273, column: 89, scope: !841)
!853 = !DILocation(line: 273, column: 88, scope: !841)
!854 = !DILocation(line: 273, column: 169, scope: !841, atomGroup: 2, atomRank: 1)
!855 = !DILocation(line: 273, column: 6, scope: !841)
!856 = !DILocation(line: 273, column: 5, scope: !841)
!857 = !DILocation(line: 273, column: 86, scope: !841, atomGroup: 1, atomRank: 1)
!858 = !DILocation(line: 274, column: 5, scope: !841)
!859 = !DILocation(line: 275, column: 21, scope: !841)
!860 = !DILocation(line: 275, column: 34, scope: !841)
!861 = !DILocation(line: 275, column: 20, scope: !841)
!862 = !DILocation(line: 275, column: 5, scope: !841)
!863 = !DILocation(line: 276, column: 5, scope: !841)
!864 = !DILocation(line: 277, column: 5, scope: !841)
!865 = !DILocation(line: 278, column: 1, scope: !841, atomGroup: 4, atomRank: 1)
!866 = !DISubprogram(name: "Mtx_InverseRT", scope: !92, file: !92, line: 227, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubroutineType(types: !868)
!868 = !{null, !869, !869}
!869 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!870 = !DISubprogram(name: "Vu0Cur_Push", scope: !92, file: !92, line: 228, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !92, file: !92, line: 229, type: !872, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DISubroutineType(types: !873)
!873 = !{null, !869}
!874 = distinct !DISubprogram(name: "EftShotFx_DrawLines", scope: !92, file: !92, line: 412, type: !468, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !875, keyInstructions: true)
!875 = !{!876, !882, !884}
!876 = !DILocalVariable(name: "mtx", scope: !874, file: !92, line: 413, type: !877)
!877 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUMtx", file: !6, line: 36, baseType: !878)
!878 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUMtx", file: !6, line: 34, size: 512, align: 128, elements: !879)
!879 = !{!880}
!880 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !878, file: !6, line: 35, baseType: !881, size: 512)
!881 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 512, elements: !72)
!882 = !DILocalVariable(name: "quad", scope: !874, file: !92, line: 414, type: !883)
!883 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 512, elements: !110)
!884 = !DILocalVariable(name: "p", scope: !874, file: !92, line: 415, type: !22)
!885 = distinct !DIAssignID()
!886 = !DILocation(line: 0, scope: !874)
!887 = distinct !DIAssignID()
!888 = !DILocation(line: 413, column: 5, scope: !874)
!889 = !DILocation(line: 414, column: 5, scope: !874)
!890 = !DILocation(line: 417, column: 46, scope: !874)
!891 = !DILocation(line: 417, column: 59, scope: !874)
!892 = !DILocation(line: 417, column: 45, scope: !874)
!893 = !DILocation(line: 417, column: 5, scope: !874)
!894 = !DILocation(line: 418, column: 15, scope: !874)
!895 = !DILocation(line: 418, scope: !874)
!896 = !DILocation(line: 418, scope: !874, atomGroup: 143, atomRank: 2)
!897 = !DILocation(line: 418, column: 88, scope: !898, atomGroup: 144, atomRank: 1)
!898 = distinct !DILexicalBlock(scope: !874, file: !92, line: 418, column: 5)
!899 = !DILocation(line: 418, column: 5, scope: !874, atomGroup: 145, atomRank: 1)
!900 = !DILocation(line: 419, column: 16, scope: !901)
!901 = distinct !DILexicalBlock(scope: !902, file: !92, line: 419, column: 13)
!902 = distinct !DILexicalBlock(scope: !898, file: !92, line: 418, column: 107)
!903 = !DILocation(line: 419, column: 22, scope: !901)
!904 = !DILocation(line: 419, column: 22, scope: !901, atomGroup: 4, atomRank: 2)
!905 = !DILocation(line: 419, column: 22, scope: !901, atomGroup: 4, atomRank: 1)
!906 = !DILocation(line: 420, column: 39, scope: !907)
!907 = distinct !DILexicalBlock(scope: !901, file: !92, line: 419, column: 30)
!908 = !DILocation(line: 420, column: 13, scope: !907)
!909 = !DILocation(line: 421, column: 60, scope: !907)
!910 = !DILocation(line: 421, column: 52, scope: !907)
!911 = !DILocation(line: 421, column: 69, scope: !907)
!912 = !DILocation(line: 421, column: 134, scope: !907)
!913 = !DILocation(line: 421, column: 141, scope: !907)
!914 = !DILocation(line: 421, column: 68, scope: !907)
!915 = !DILocation(line: 421, column: 67, scope: !907)
!916 = !DILocation(line: 421, column: 155, scope: !907)
!917 = !DILocation(line: 421, column: 13, scope: !907)
!918 = !DILocation(line: 422, column: 9, scope: !907)
!919 = !DILocation(line: 418, scope: !874, atomGroup: 1, atomRank: 2)
!920 = !DILocation(line: 418, column: 88, scope: !898, atomGroup: 2, atomRank: 1)
!921 = !DILocation(line: 418, column: 5, scope: !874, atomGroup: 3, atomRank: 1)
!922 = distinct !{!922, !923, !924}
!923 = !DILocation(line: 418, column: 5, scope: !874)
!924 = !DILocation(line: 423, column: 5, scope: !874)
!925 = !DILocation(line: 424, column: 1, scope: !874)
!926 = !DILocation(line: 424, column: 1, scope: !874, atomGroup: 7, atomRank: 1)
!927 = !DISubprogram(name: "Vu0Cur_Pop", scope: !92, file: !92, line: 230, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!928 = distinct !DISubprogram(name: "EftShotFx_Alloc", scope: !92, file: !92, line: 281, type: !929, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !932, keyInstructions: true)
!929 = !DISubroutineType(types: !930)
!930 = !{!931}
!931 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!932 = !{!933, !934}
!933 = !DILocalVariable(name: "p", scope: !928, file: !92, line: 282, type: !22)
!934 = !DILocalVariable(name: "i", scope: !928, file: !92, line: 283, type: !15)
!935 = !DILocation(line: 282, column: 41, scope: !928)
!936 = !DILocation(line: 282, column: 106, scope: !928)
!937 = !DILocation(line: 282, column: 106, scope: !928, atomGroup: 1, atomRank: 2)
!938 = !DILocation(line: 0, scope: !928)
!939 = !DILocation(line: 285, column: 5, scope: !928, atomGroup: 84, atomRank: 1)
!940 = !DILocation(line: 286, column: 16, scope: !941)
!941 = distinct !DILexicalBlock(scope: !942, file: !92, line: 286, column: 13)
!942 = distinct !DILexicalBlock(scope: !943, file: !92, line: 285, column: 36)
!943 = distinct !DILexicalBlock(scope: !928, file: !92, line: 285, column: 5)
!944 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 5, atomRank: 2)
!945 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 5, atomRank: 1)
!946 = !DILocation(line: 287, column: 20, scope: !947)
!947 = distinct !DILexicalBlock(scope: !941, file: !92, line: 286, column: 28)
!948 = !DILocation(line: 287, column: 13, scope: !947)
!949 = !DILocation(line: 288, column: 13, scope: !947, atomGroup: 6, atomRank: 1)
!950 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 146, atomRank: 2)
!951 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 146, atomRank: 1)
!952 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 151, atomRank: 2)
!953 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 151, atomRank: 1)
!954 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 156, atomRank: 2)
!955 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 156, atomRank: 1)
!956 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 161, atomRank: 2)
!957 = !DILocation(line: 286, column: 22, scope: !941, atomGroup: 161, atomRank: 1)
!958 = !DILocation(line: 285, column: 27, scope: !943, atomGroup: 162, atomRank: 2)
!959 = !DILocation(line: 285, column: 32, scope: !943, atomGroup: 163, atomRank: 2)
!960 = !DILocation(line: 285, column: 19, scope: !943, atomGroup: 164, atomRank: 1)
!961 = !DILocation(line: 285, column: 5, scope: !928, atomGroup: 165, atomRank: 1)
!962 = distinct !{!962, !963, !964}
!963 = !DILocation(line: 285, column: 5, scope: !928)
!964 = !DILocation(line: 290, column: 5, scope: !928)
!965 = !DILocation(line: 292, column: 1, scope: !928, atomGroup: 11, atomRank: 1)
!966 = distinct !DISubprogram(name: "EftShotFx_Add", scope: !92, file: !92, line: 295, type: !967, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !981, keyInstructions: true)
!967 = !DISubroutineType(types: !968)
!968 = !{null, !969, !969, !38, !38, !38, !38, !38, !38, !38, !48, !48, !15, !15}
!969 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUVec", file: !6, line: 32, baseType: !970)
!970 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftUVec", file: !6, line: 24, size: 128, align: 128, elements: !971)
!971 = !{!972, !979}
!972 = !DIDerivedType(tag: DW_TAG_member, scope: !970, file: !6, line: 25, baseType: !973, size: 128)
!973 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !970, file: !6, line: 25, size: 128, elements: !974)
!974 = !{!975, !976, !977, !978}
!975 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !973, file: !6, line: 26, baseType: !38, size: 32)
!976 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !973, file: !6, line: 27, baseType: !38, size: 32, offset: 32)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !973, file: !6, line: 28, baseType: !38, size: 32, offset: 64)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !973, file: !6, line: 29, baseType: !38, size: 32, offset: 96)
!979 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !970, file: !6, line: 31, baseType: !980, size: 128)
!980 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 128, elements: !110)
!981 = !{!982, !983, !984, !985, !986, !987, !988, !989, !990, !991, !992, !993, !994, !995, !996}
!982 = !DILocalVariable(name: "pos", arg: 1, scope: !966, file: !92, line: 295, type: !969)
!983 = !DILocalVariable(name: "off", arg: 2, scope: !966, file: !92, line: 295, type: !969)
!984 = !DILocalVariable(name: "toward", arg: 3, scope: !966, file: !92, line: 295, type: !38)
!985 = !DILocalVariable(name: "len", arg: 4, scope: !966, file: !92, line: 295, type: !38)
!986 = !DILocalVariable(name: "growth", arg: 5, scope: !966, file: !92, line: 295, type: !38)
!987 = !DILocalVariable(name: "accelDiv", arg: 6, scope: !966, file: !92, line: 295, type: !38)
!988 = !DILocalVariable(name: "width", arg: 7, scope: !966, file: !92, line: 295, type: !38)
!989 = !DILocalVariable(name: "alpha", arg: 8, scope: !966, file: !92, line: 295, type: !38)
!990 = !DILocalVariable(name: "life", arg: 9, scope: !966, file: !92, line: 296, type: !38)
!991 = !DILocalVariable(name: "tex", arg: 10, scope: !966, file: !92, line: 296, type: !48)
!992 = !DILocalVariable(name: "blend", arg: 11, scope: !966, file: !92, line: 296, type: !48)
!993 = !DILocalVariable(name: "flags", arg: 12, scope: !966, file: !92, line: 296, type: !15)
!994 = !DILocalVariable(name: "delay", arg: 13, scope: !966, file: !92, line: 296, type: !15)
!995 = !DILocalVariable(name: "p", scope: !966, file: !92, line: 297, type: !22)
!996 = !DILocalVariable(name: "last", scope: !997, file: !92, line: 305, type: !22)
!997 = distinct !DILexicalBlock(scope: !998, file: !92, line: 304, column: 16)
!998 = distinct !DILexicalBlock(scope: !999, file: !92, line: 300, column: 13)
!999 = distinct !DILexicalBlock(scope: !1000, file: !92, line: 299, column: 17)
!1000 = distinct !DILexicalBlock(scope: !966, file: !92, line: 299, column: 9)
!1001 = !DILocation(line: 0, scope: !966)
!1002 = !DILocation(line: 282, column: 41, scope: !928, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 297, column: 40, scope: !966)
!1004 = !DILocation(line: 282, column: 106, scope: !928, inlinedAt: !1003)
!1005 = !DILocation(line: 282, column: 106, scope: !928, inlinedAt: !1003, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 0, scope: !928, inlinedAt: !1003)
!1007 = !DILocation(line: 285, column: 5, scope: !928, inlinedAt: !1003, atomGroup: 84, atomRank: 1)
!1008 = !DILocation(line: 286, column: 16, scope: !941, inlinedAt: !1003)
!1009 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 5, atomRank: 2)
!1010 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 5, atomRank: 1)
!1011 = !DILocation(line: 287, column: 20, scope: !947, inlinedAt: !1003)
!1012 = !DILocation(line: 287, column: 13, scope: !947, inlinedAt: !1003)
!1013 = !DILocation(line: 288, column: 13, scope: !947, inlinedAt: !1003, atomGroup: 6, atomRank: 1)
!1014 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 166, atomRank: 2)
!1015 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 166, atomRank: 1)
!1016 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 171, atomRank: 2)
!1017 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 171, atomRank: 1)
!1018 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 176, atomRank: 2)
!1019 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 176, atomRank: 1)
!1020 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 181, atomRank: 2)
!1021 = !DILocation(line: 286, column: 22, scope: !941, inlinedAt: !1003, atomGroup: 181, atomRank: 1)
!1022 = !DILocation(line: 285, column: 27, scope: !943, inlinedAt: !1003, atomGroup: 182, atomRank: 2)
!1023 = !DILocation(line: 285, column: 32, scope: !943, inlinedAt: !1003, atomGroup: 183, atomRank: 2)
!1024 = !DILocation(line: 285, column: 19, scope: !943, inlinedAt: !1003, atomGroup: 184, atomRank: 1)
!1025 = !DILocation(line: 285, column: 5, scope: !928, inlinedAt: !1003, atomGroup: 185, atomRank: 1)
!1026 = distinct !{!1026, !1027, !1028}
!1027 = !DILocation(line: 285, column: 5, scope: !928, inlinedAt: !1003)
!1028 = !DILocation(line: 290, column: 5, scope: !928, inlinedAt: !1003)
!1029 = !DILocation(line: 297, column: 40, scope: !966, atomGroup: 1, atomRank: 2)
!1030 = !DILocation(line: 299, column: 11, scope: !1000, atomGroup: 2, atomRank: 2)
!1031 = !DILocation(line: 299, column: 11, scope: !1000, atomGroup: 2, atomRank: 1)
!1032 = !DILocation(line: 300, column: 14, scope: !998)
!1033 = !DILocation(line: 300, column: 79, scope: !998)
!1034 = !DILocation(line: 300, column: 84, scope: !998, atomGroup: 3, atomRank: 2)
!1035 = !DILocation(line: 300, column: 84, scope: !998, atomGroup: 3, atomRank: 1)
!1036 = !DILocation(line: 301, column: 84, scope: !1037, atomGroup: 4, atomRank: 1)
!1037 = distinct !DILexicalBlock(scope: !998, file: !92, line: 300, column: 90)
!1038 = !DILocation(line: 304, column: 9, scope: !1037)
!1039 = !DILocation(line: 305, column: 117, scope: !997)
!1040 = !DILocation(line: 305, column: 117, scope: !997, atomGroup: 7, atomRank: 2)
!1041 = !DILocation(line: 0, scope: !997)
!1042 = !DILocation(line: 0, scope: !998)
!1043 = !DILocation(line: 310, column: 14, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !999, file: !92, line: 310, column: 13)
!1045 = !DILocation(line: 310, column: 79, scope: !1044)
!1046 = !DILocation(line: 310, column: 84, scope: !1044, atomGroup: 10, atomRank: 2)
!1047 = !DILocation(line: 310, column: 84, scope: !1044, atomGroup: 10, atomRank: 1)
!1048 = !DILocation(line: 311, column: 85, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1044, file: !92, line: 310, column: 90)
!1050 = !DILocation(line: 311, column: 90, scope: !1049, atomGroup: 11, atomRank: 1)
!1051 = !DILocation(line: 313, column: 10, scope: !999)
!1052 = !DILocation(line: 312, column: 9, scope: !1049)
!1053 = !DILocation(line: 313, column: 75, scope: !999)
!1054 = !DILocation(line: 313, column: 80, scope: !999, atomGroup: 12, atomRank: 1)
!1055 = !DILocation(line: 314, column: 9, scope: !999)
!1056 = !DILocation(line: 315, column: 23, scope: !999)
!1057 = !DILocation(line: 315, column: 19, scope: !999)
!1058 = !DILocation(line: 315, column: 9, scope: !999)
!1059 = !DILocation(line: 316, column: 12, scope: !999)
!1060 = !DILocation(line: 316, column: 19, scope: !999, atomGroup: 13, atomRank: 1)
!1061 = !DILocation(line: 317, column: 12, scope: !999)
!1062 = !DILocation(line: 317, column: 16, scope: !999, atomGroup: 14, atomRank: 1)
!1063 = !DILocation(line: 318, column: 12, scope: !999)
!1064 = !DILocation(line: 318, column: 19, scope: !999, atomGroup: 15, atomRank: 1)
!1065 = !DILocation(line: 319, column: 30, scope: !999, atomGroup: 17, atomRank: 2)
!1066 = !DILocation(line: 319, column: 20, scope: !999, atomGroup: 17, atomRank: 1)
!1067 = !DILocation(line: 319, column: 12, scope: !999)
!1068 = !DILocation(line: 319, column: 18, scope: !999, atomGroup: 16, atomRank: 1)
!1069 = !DILocation(line: 320, column: 12, scope: !999)
!1070 = !DILocation(line: 320, column: 18, scope: !999, atomGroup: 18, atomRank: 1)
!1071 = !DILocation(line: 321, column: 12, scope: !999)
!1072 = !DILocation(line: 321, column: 16, scope: !999, atomGroup: 19, atomRank: 1)
!1073 = !DILocation(line: 322, column: 12, scope: !999)
!1074 = !DILocation(line: 322, column: 18, scope: !999, atomGroup: 20, atomRank: 1)
!1075 = !DILocation(line: 323, column: 12, scope: !999)
!1076 = !DILocation(line: 323, column: 18, scope: !999, atomGroup: 21, atomRank: 1)
!1077 = !DILocation(line: 324, column: 12, scope: !999)
!1078 = !DILocation(line: 324, column: 18, scope: !999, atomGroup: 22, atomRank: 1)
!1079 = !DILocation(line: 325, column: 24, scope: !999, atomGroup: 23, atomRank: 2)
!1080 = !DILocation(line: 325, column: 12, scope: !999)
!1081 = !DILocation(line: 325, column: 17, scope: !999, atomGroup: 23, atomRank: 1)
!1082 = !DILocation(line: 326, column: 19, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !999, file: !92, line: 326, column: 13)
!1084 = !DILocation(line: 326, column: 19, scope: !1083, atomGroup: 24, atomRank: 2)
!1085 = !DILocation(line: 326, column: 19, scope: !1083, atomGroup: 24, atomRank: 1)
!1086 = !DILocation(line: 330, column: 26, scope: !1087)
!1087 = distinct !DILexicalBlock(scope: !1083, file: !92, line: 330, column: 20)
!1088 = !DILocation(line: 330, column: 26, scope: !1087, atomGroup: 28, atomRank: 2)
!1089 = !DILocation(line: 330, column: 26, scope: !1087, atomGroup: 28, atomRank: 1)
!1090 = !DILocation(line: 0, scope: !1083)
!1091 = !DILocation(line: 335, column: 10, scope: !999)
!1092 = !DILocation(line: 335, column: 75, scope: !999)
!1093 = !DILocation(line: 335, column: 80, scope: !999)
!1094 = !DILocation(line: 335, column: 80, scope: !999, atomGroup: 32, atomRank: 2)
!1095 = !DILocation(line: 335, column: 80, scope: !999, atomGroup: 32, atomRank: 1)
!1096 = !DILocation(line: 336, column: 5, scope: !999)
!1097 = !DILocation(line: 337, column: 1, scope: !966, atomGroup: 33, atomRank: 1)
!1098 = !DISubprogram(name: "Vec4_Copy", scope: !92, file: !92, line: 217, type: !1099, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{null, !1101, !1101}
!1101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!1102 = !DISubprogram(name: "Battle_GetWork", scope: !92, file: !92, line: 233, type: !1103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1103 = !DISubroutineType(types: !1104)
!1104 = !{!1105}
!1105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1106, size: 64)
!1106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUBattleWork", file: !92, line: 148, baseType: !1107)
!1107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUBattleWork", file: !92, line: 145, size: 53184, elements: !1108)
!1108 = !{!1109, !1113}
!1109 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1107, file: !92, line: 146, baseType: !1110, size: 53120)
!1110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 53120, elements: !1111)
!1111 = !{!1112}
!1112 = !DISubrange(count: 6640)
!1113 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1107, file: !92, line: 147, baseType: !80, size: 64, offset: 53120)
!1114 = distinct !DISubprogram(name: "EftShotFx_Step", scope: !92, file: !92, line: 372, type: !1115, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1117, keyInstructions: true)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!15, !931}
!1117 = !{!1118}
!1118 = !DILocalVariable(name: "p", arg: 1, scope: !1114, file: !92, line: 372, type: !931)
!1119 = !DILocation(line: 0, scope: !1114)
!1120 = !DILocation(line: 373, column: 12, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1114, file: !92, line: 373, column: 9)
!1122 = !DILocation(line: 373, column: 18, scope: !1121)
!1123 = !DILocation(line: 373, column: 18, scope: !1121, atomGroup: 1, atomRank: 2)
!1124 = !DILocation(line: 373, column: 18, scope: !1121, atomGroup: 1, atomRank: 1)
!1125 = !DILocation(line: 374, column: 18, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1127, file: !92, line: 374, column: 13)
!1127 = distinct !DILexicalBlock(scope: !1121, file: !92, line: 373, column: 26)
!1128 = !DILocation(line: 374, column: 13, scope: !1126)
!1129 = !DILocation(line: 374, column: 13, scope: !1126, atomGroup: 2, atomRank: 2)
!1130 = !DILocation(line: 374, column: 13, scope: !1126, atomGroup: 2, atomRank: 1)
!1131 = !DILocation(line: 374, column: 24, scope: !1126, atomGroup: 3, atomRank: 2)
!1132 = !DILocation(line: 374, column: 24, scope: !1126, atomGroup: 3, atomRank: 1)
!1133 = !DILocation(line: 375, column: 22, scope: !1134, atomGroup: 4, atomRank: 2)
!1134 = distinct !DILexicalBlock(scope: !1126, file: !92, line: 374, column: 30)
!1135 = !DILocation(line: 376, column: 22, scope: !1134, atomGroup: 5, atomRank: 2)
!1136 = !DILocation(line: 376, column: 22, scope: !1134, atomGroup: 5, atomRank: 1)
!1137 = !DILocation(line: 377, column: 9, scope: !1134)
!1138 = !DILocation(line: 379, column: 12, scope: !1139)
!1139 = distinct !DILexicalBlock(scope: !1114, file: !92, line: 379, column: 9)
!1140 = !DILocation(line: 379, column: 18, scope: !1139)
!1141 = !DILocation(line: 379, column: 18, scope: !1139, atomGroup: 6, atomRank: 2)
!1142 = !DILocation(line: 379, column: 18, scope: !1139, atomGroup: 6, atomRank: 1)
!1143 = !DILocation(line: 380, column: 12, scope: !1144)
!1144 = distinct !DILexicalBlock(scope: !1139, file: !92, line: 379, column: 26)
!1145 = !DILocation(line: 380, column: 17, scope: !1144)
!1146 = !DILocation(line: 380, column: 17, scope: !1144, atomGroup: 7, atomRank: 2)
!1147 = !DILocation(line: 380, column: 17, scope: !1144, atomGroup: 7, atomRank: 1)
!1148 = !DILocation(line: 381, column: 21, scope: !1149, atomGroup: 8, atomRank: 2)
!1149 = distinct !DILexicalBlock(scope: !1144, file: !92, line: 381, column: 13)
!1150 = !DILocation(line: 381, column: 21, scope: !1149, atomGroup: 8, atomRank: 1)
!1151 = !DILocation(line: 382, column: 22, scope: !1152, atomGroup: 9, atomRank: 2)
!1152 = distinct !DILexicalBlock(scope: !1149, file: !92, line: 381, column: 32)
!1153 = !DILocation(line: 382, column: 22, scope: !1152, atomGroup: 9, atomRank: 1)
!1154 = !DILocation(line: 383, column: 9, scope: !1152)
!1155 = !DILocation(line: 384, column: 16, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !1144, file: !92, line: 384, column: 13)
!1157 = !DILocation(line: 384, column: 22, scope: !1156)
!1158 = !DILocation(line: 384, column: 22, scope: !1156, atomGroup: 10, atomRank: 2)
!1159 = !DILocation(line: 384, column: 22, scope: !1156, atomGroup: 10, atomRank: 1)
!1160 = !DILocation(line: 385, column: 26, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1156, file: !92, line: 384, column: 30)
!1162 = !DILocation(line: 385, column: 16, scope: !1161)
!1163 = !DILocation(line: 385, column: 20, scope: !1161)
!1164 = !DILocation(line: 385, column: 20, scope: !1161, atomGroup: 11, atomRank: 2)
!1165 = !DILocation(line: 385, column: 20, scope: !1161, atomGroup: 11, atomRank: 1)
!1166 = !DILocation(line: 386, column: 41, scope: !1161)
!1167 = !DILocation(line: 386, column: 36, scope: !1161)
!1168 = !DILocation(line: 386, column: 23, scope: !1161, atomGroup: 12, atomRank: 2)
!1169 = !DILocation(line: 386, column: 23, scope: !1161, atomGroup: 12, atomRank: 1)
!1170 = !DILocation(line: 387, column: 9, scope: !1161)
!1171 = !DILocation(line: 387, column: 29, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1156, file: !92, line: 387, column: 20)
!1173 = !DILocation(line: 387, column: 29, scope: !1172, atomGroup: 13, atomRank: 2)
!1174 = !DILocation(line: 387, column: 29, scope: !1172, atomGroup: 13, atomRank: 1)
!1175 = !DILocation(line: 388, column: 26, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1172, file: !92, line: 387, column: 37)
!1177 = !DILocation(line: 388, column: 16, scope: !1176)
!1178 = !DILocation(line: 388, column: 20, scope: !1176)
!1179 = !DILocation(line: 388, column: 20, scope: !1176, atomGroup: 14, atomRank: 2)
!1180 = !DILocation(line: 388, column: 20, scope: !1176, atomGroup: 14, atomRank: 1)
!1181 = !DILocation(line: 389, column: 41, scope: !1176)
!1182 = !DILocation(line: 389, column: 36, scope: !1176)
!1183 = !DILocation(line: 389, column: 23, scope: !1176, atomGroup: 15, atomRank: 2)
!1184 = !DILocation(line: 389, column: 23, scope: !1176, atomGroup: 15, atomRank: 1)
!1185 = !DILocation(line: 390, column: 9, scope: !1176)
!1186 = !DILocation(line: 391, column: 22, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1144, file: !92, line: 391, column: 13)
!1188 = !DILocation(line: 391, column: 22, scope: !1187, atomGroup: 16, atomRank: 2)
!1189 = !DILocation(line: 391, column: 22, scope: !1187, atomGroup: 16, atomRank: 1)
!1190 = !DILocation(line: 392, column: 28, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1187, file: !92, line: 391, column: 30)
!1192 = !DILocation(line: 392, column: 16, scope: !1191)
!1193 = !DILocation(line: 392, column: 22, scope: !1191)
!1194 = !DILocation(line: 392, column: 22, scope: !1191, atomGroup: 17, atomRank: 2)
!1195 = !DILocation(line: 392, column: 22, scope: !1191, atomGroup: 17, atomRank: 1)
!1196 = !DILocation(line: 393, column: 32, scope: !1197)
!1197 = distinct !DILexicalBlock(scope: !1191, file: !92, line: 393, column: 17)
!1198 = !DILocation(line: 393, column: 26, scope: !1197, atomGroup: 18, atomRank: 2)
!1199 = !DILocation(line: 393, column: 26, scope: !1197, atomGroup: 18, atomRank: 1)
!1200 = !DILocation(line: 394, column: 26, scope: !1201, atomGroup: 19, atomRank: 1)
!1201 = distinct !DILexicalBlock(scope: !1197, file: !92, line: 393, column: 42)
!1202 = !DILocation(line: 396, column: 13, scope: !1201)
!1203 = !DILocation(line: 397, column: 29, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1187, file: !92, line: 397, column: 20)
!1205 = !DILocation(line: 397, column: 29, scope: !1204, atomGroup: 21, atomRank: 2)
!1206 = !DILocation(line: 397, column: 29, scope: !1204, atomGroup: 21, atomRank: 1)
!1207 = !DILocation(line: 398, column: 28, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1204, file: !92, line: 397, column: 37)
!1209 = !DILocation(line: 398, column: 16, scope: !1208)
!1210 = !DILocation(line: 398, column: 22, scope: !1208)
!1211 = !DILocation(line: 398, column: 22, scope: !1208, atomGroup: 22, atomRank: 2)
!1212 = !DILocation(line: 398, column: 22, scope: !1208, atomGroup: 22, atomRank: 1)
!1213 = !DILocation(line: 399, column: 32, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1208, file: !92, line: 399, column: 17)
!1215 = !DILocation(line: 399, column: 26, scope: !1214, atomGroup: 23, atomRank: 2)
!1216 = !DILocation(line: 399, column: 26, scope: !1214, atomGroup: 23, atomRank: 1)
!1217 = !DILocation(line: 400, column: 26, scope: !1218, atomGroup: 24, atomRank: 1)
!1218 = distinct !DILexicalBlock(scope: !1214, file: !92, line: 399, column: 42)
!1219 = !DILocation(line: 402, column: 13, scope: !1218)
!1220 = !DILocation(line: 0, scope: !1187)
!1221 = !DILocation(line: 405, column: 12, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1114, file: !92, line: 405, column: 9)
!1223 = !DILocation(line: 409, column: 1, scope: !1114, atomGroup: 29, atomRank: 1)
!1224 = !DISubprogram(name: "Mtx_Copy", scope: !92, file: !92, line: 226, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = distinct !DISubprogram(name: "EftShotFx_BuildQuad", scope: !92, file: !92, line: 520, type: !1226, scopeLine: 520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1228, keyInstructions: true)
!1226 = !DISubroutineType(types: !1227)
!1227 = !{null, !1101, !931}
!1228 = !{!1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1246, !1247, !1248}
!1229 = !DILocalVariable(name: "out", arg: 1, scope: !1225, file: !92, line: 520, type: !1101)
!1230 = !DILocalVariable(name: "p", arg: 2, scope: !1225, file: !92, line: 520, type: !931)
!1231 = !DILocalVariable(name: "eye", scope: !1225, file: !92, line: 521, type: !27)
!1232 = !DILocalVariable(name: "mid", scope: !1225, file: !92, line: 522, type: !27)
!1233 = !DILocalVariable(name: "off", scope: !1225, file: !92, line: 523, type: !27)
!1234 = !DILocalVariable(name: "toEye", scope: !1225, file: !92, line: 524, type: !27)
!1235 = !DILocalVariable(name: "side", scope: !1225, file: !92, line: 525, type: !27)
!1236 = !DILocalVariable(name: "top", scope: !1225, file: !92, line: 526, type: !27)
!1237 = !DILocalVariable(name: "bottom", scope: !1225, file: !92, line: 527, type: !27)
!1238 = !DILocalVariable(name: "up", scope: !1225, file: !92, line: 528, type: !1239)
!1239 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUUpA", file: !92, line: 194, baseType: !1240)
!1240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUUpA", file: !92, line: 192, size: 128, align: 128, elements: !1241)
!1241 = !{!1242, !1243, !1244, !1245}
!1242 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1240, file: !92, line: 193, baseType: !38, size: 32)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1240, file: !92, line: 193, baseType: !38, size: 32, offset: 32)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1240, file: !92, line: 193, baseType: !38, size: 32, offset: 64)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1240, file: !92, line: 193, baseType: !38, size: 32, offset: 96)
!1246 = !DILocalVariable(name: "inv", scope: !1225, file: !92, line: 529, type: !67)
!1247 = !DILocalVariable(name: "out3", scope: !1225, file: !92, line: 530, type: !86)
!1248 = !DILocalVariable(name: "out1", scope: !1225, file: !92, line: 531, type: !86)
!1249 = distinct !DIAssignID()
!1250 = !DILocation(line: 0, scope: !1225)
!1251 = distinct !DIAssignID()
!1252 = distinct !DIAssignID()
!1253 = distinct !DIAssignID()
!1254 = distinct !DIAssignID()
!1255 = distinct !DIAssignID()
!1256 = distinct !DIAssignID()
!1257 = distinct !DIAssignID()
!1258 = distinct !DIAssignID()
!1259 = !DILocation(line: 521, column: 5, scope: !1225)
!1260 = !DILocation(line: 522, column: 5, scope: !1225)
!1261 = !DILocation(line: 523, column: 5, scope: !1225)
!1262 = !DILocation(line: 524, column: 5, scope: !1225)
!1263 = !DILocation(line: 525, column: 5, scope: !1225)
!1264 = !DILocation(line: 526, column: 5, scope: !1225)
!1265 = !DILocation(line: 527, column: 5, scope: !1225)
!1266 = !DILocation(line: 528, column: 5, scope: !1225)
!1267 = !DILocation(line: 528, column: 13, scope: !1225, atomGroup: 1, atomRank: 1)
!1268 = distinct !DIAssignID()
!1269 = !DILocation(line: 529, column: 5, scope: !1225)
!1270 = !DILocation(line: 530, column: 35, scope: !1225, atomGroup: 2, atomRank: 3)
!1271 = !DILocation(line: 530, column: 34, scope: !1225, atomGroup: 2, atomRank: 2)
!1272 = !DILocation(line: 531, column: 35, scope: !1225, atomGroup: 3, atomRank: 3)
!1273 = !DILocation(line: 531, column: 34, scope: !1225, atomGroup: 3, atomRank: 2)
!1274 = !DILocation(line: 533, column: 26, scope: !1225)
!1275 = !DILocation(line: 533, column: 39, scope: !1225)
!1276 = !DILocation(line: 533, column: 25, scope: !1225)
!1277 = !DILocation(line: 533, column: 5, scope: !1225)
!1278 = !DILocation(line: 534, column: 44, scope: !1225)
!1279 = !DILocation(line: 534, column: 5, scope: !1225)
!1280 = !DILocation(line: 535, column: 5, scope: !1225)
!1281 = !DILocation(line: 536, column: 31, scope: !1225)
!1282 = !DILocation(line: 536, column: 5, scope: !1225)
!1283 = !DILocation(line: 537, column: 5, scope: !1225)
!1284 = !DILocation(line: 538, column: 25, scope: !1225)
!1285 = !DILocation(line: 538, column: 90, scope: !1225)
!1286 = !DILocation(line: 538, column: 23, scope: !1225)
!1287 = !DILocation(line: 538, column: 102, scope: !1225)
!1288 = !DILocation(line: 538, column: 5, scope: !1225)
!1289 = !DILocation(line: 539, column: 5, scope: !1225)
!1290 = !DILocation(line: 540, column: 59, scope: !1225)
!1291 = !DILocation(line: 540, column: 63, scope: !1225)
!1292 = !DILocation(line: 540, column: 5, scope: !1225)
!1293 = !DILocation(line: 541, column: 5, scope: !1225)
!1294 = !DILocation(line: 542, column: 5, scope: !1225)
!1295 = !DILocation(line: 543, column: 5, scope: !1225)
!1296 = !DILocation(line: 544, column: 5, scope: !1225)
!1297 = !DILocation(line: 545, column: 5, scope: !1225)
!1298 = !DILocation(line: 546, column: 5, scope: !1225)
!1299 = !DILocation(line: 547, column: 5, scope: !1225)
!1300 = !DILocation(line: 548, column: 33, scope: !1225)
!1301 = !DILocation(line: 548, column: 39, scope: !1225)
!1302 = !DILocation(line: 548, column: 5, scope: !1225)
!1303 = !DILocation(line: 549, column: 5, scope: !1225)
!1304 = !DILocation(line: 550, column: 5, scope: !1225)
!1305 = !DILocation(line: 551, column: 11, scope: !1225)
!1306 = !DILocation(line: 551, column: 13, scope: !1225, atomGroup: 4, atomRank: 1)
!1307 = !DILocation(line: 552, column: 10, scope: !1225)
!1308 = !DILocation(line: 552, column: 12, scope: !1225, atomGroup: 5, atomRank: 1)
!1309 = !DILocation(line: 553, column: 5, scope: !1225)
!1310 = !DILocation(line: 554, column: 5, scope: !1225)
!1311 = !DILocation(line: 555, column: 5, scope: !1225)
!1312 = !DILocation(line: 556, column: 5, scope: !1225)
!1313 = !DILocation(line: 557, column: 33, scope: !1225)
!1314 = !DILocation(line: 557, column: 39, scope: !1225)
!1315 = !DILocation(line: 557, column: 5, scope: !1225)
!1316 = !DILocation(line: 558, column: 15, scope: !1225)
!1317 = !DILocation(line: 558, column: 5, scope: !1225)
!1318 = !DILocation(line: 559, column: 5, scope: !1225)
!1319 = !DILocation(line: 560, column: 11, scope: !1225)
!1320 = !DILocation(line: 560, column: 13, scope: !1225, atomGroup: 6, atomRank: 1)
!1321 = !DILocation(line: 561, column: 12, scope: !1225)
!1322 = !DILocation(line: 561, column: 14, scope: !1225, atomGroup: 7, atomRank: 1)
!1323 = !DILocation(line: 562, column: 1, scope: !1225)
!1324 = !DILocation(line: 562, column: 1, scope: !1225, atomGroup: 8, atomRank: 1)
!1325 = distinct !DISubprogram(name: "EftShotFx_DrawQuad", scope: !92, file: !92, line: 566, type: !1326, scopeLine: 566, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1329, keyInstructions: true)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{null, !1101, !877, !48, !48, !48, !48, !1328, !48}
!1328 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!1329 = !{!1330, !1331, !1332, !1333, !1334, !1335, !1336, !1337, !1338, !1339, !1340, !1349, !1350, !1357, !1358, !1359}
!1330 = !DILocalVariable(name: "quad", arg: 1, scope: !1325, file: !92, line: 566, type: !1101)
!1331 = !DILocalVariable(name: "mtx", arg: 2, scope: !1325, file: !92, line: 566, type: !877)
!1332 = !DILocalVariable(name: "r", arg: 3, scope: !1325, file: !92, line: 566, type: !48)
!1333 = !DILocalVariable(name: "g", arg: 4, scope: !1325, file: !92, line: 566, type: !48)
!1334 = !DILocalVariable(name: "b", arg: 5, scope: !1325, file: !92, line: 566, type: !48)
!1335 = !DILocalVariable(name: "a", arg: 6, scope: !1325, file: !92, line: 566, type: !48)
!1336 = !DILocalVariable(name: "tex", arg: 7, scope: !1325, file: !92, line: 566, type: !1328)
!1337 = !DILocalVariable(name: "blend", arg: 8, scope: !1325, file: !92, line: 566, type: !48)
!1338 = !DILocalVariable(name: "stq", scope: !1325, file: !92, line: 567, type: !883)
!1339 = !DILocalVariable(name: "uv", scope: !1325, file: !92, line: 568, type: !883)
!1340 = !DILocalVariable(name: "scr", scope: !1325, file: !92, line: 569, type: !1341)
!1341 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1342, size: 512, elements: !110)
!1342 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUIVec", file: !6, line: 44, baseType: !1343)
!1343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUIVec", file: !6, line: 39, size: 128, elements: !1344)
!1344 = !{!1345, !1346, !1347, !1348}
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1343, file: !6, line: 40, baseType: !15, size: 32)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1343, file: !6, line: 41, baseType: !15, size: 32, offset: 32)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1343, file: !6, line: 42, baseType: !15, size: 32, offset: 64)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1343, file: !6, line: 43, baseType: !15, size: 32, offset: 96)
!1349 = !DILocalVariable(name: "p", scope: !1325, file: !92, line: 570, type: !90)
!1350 = !DILocalVariable(name: "e", scope: !1325, file: !92, line: 571, type: !1351)
!1351 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1352, size: 32)
!1352 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !125, line: 30, baseType: !1353)
!1353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !125, line: 27, size: 64, elements: !1354)
!1354 = !{!1355, !1356}
!1355 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1353, file: !125, line: 28, baseType: !123, size: 32)
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1353, file: !125, line: 29, baseType: !123, size: 32, offset: 32)
!1357 = !DILocalVariable(name: "layer", scope: !1325, file: !92, line: 572, type: !15)
!1358 = !DILocalVariable(name: "z", scope: !1325, file: !92, line: 573, type: !15)
!1359 = !DILocalVariable(name: "i", scope: !1325, file: !92, line: 574, type: !15)
!1360 = distinct !DIAssignID()
!1361 = !DILocation(line: 0, scope: !1325)
!1362 = distinct !DIAssignID()
!1363 = distinct !DIAssignID()
!1364 = !DILocation(line: 567, column: 5, scope: !1325)
!1365 = !DILocation(line: 568, column: 5, scope: !1325)
!1366 = !DILocation(line: 569, column: 5, scope: !1325)
!1367 = !DILocation(line: 576, column: 5, scope: !1325)
!1368 = !DILocation(line: 577, column: 15, scope: !1325)
!1369 = !DILocation(line: 577, column: 5, scope: !1325)
!1370 = !DILocation(line: 578, column: 15, scope: !1325)
!1371 = !DILocation(line: 578, column: 5, scope: !1325)
!1372 = !DILocation(line: 579, column: 15, scope: !1325)
!1373 = !DILocation(line: 579, column: 5, scope: !1325)
!1374 = !DILocation(line: 580, column: 5, scope: !1325)
!1375 = !DILocalVariable(name: "v", arg: 1, scope: !1376, file: !92, line: 880, type: !1379)
!1376 = distinct !DISubprogram(name: "EftShotFx_IsOnScreen", scope: !92, file: !92, line: 880, type: !1377, scopeLine: 880, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1380, keyInstructions: true)
!1377 = !DISubroutineType(types: !1378)
!1378 = !{!15, !1379, !15}
!1379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1342, size: 64)
!1380 = !{!1375, !1381}
!1381 = !DILocalVariable(name: "margin", arg: 2, scope: !1376, file: !92, line: 880, type: !15)
!1382 = !DILocation(line: 0, scope: !1376, inlinedAt: !1383)
!1383 = distinct !DILocation(line: 582, column: 14, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1385, file: !92, line: 582, column: 13)
!1385 = distinct !DILexicalBlock(scope: !1386, file: !92, line: 581, column: 29)
!1386 = distinct !DILexicalBlock(scope: !1325, file: !92, line: 581, column: 5)
!1387 = !DILocation(line: 0, scope: !1388, inlinedAt: !1383)
!1388 = distinct !DILexicalBlock(scope: !1376, file: !92, line: 881, column: 21)
!1389 = !DILocation(line: 951, column: 18, scope: !1390, inlinedAt: !1383, atomGroup: 46, atomRank: 1)
!1390 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 951, column: 13)
!1391 = !DILocation(line: 582, column: 36, scope: !1384)
!1392 = !DILocation(line: 951, column: 18, scope: !1390, inlinedAt: !1383, atomGroup: 125, atomRank: 1)
!1393 = !DILocation(line: 954, column: 16, scope: !1394, inlinedAt: !1383)
!1394 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 954, column: 13)
!1395 = !DILocation(line: 954, column: 18, scope: !1394, inlinedAt: !1383, atomGroup: 126, atomRank: 1)
!1396 = !DILocation(line: 960, column: 16, scope: !1397, inlinedAt: !1383)
!1397 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 960, column: 13)
!1398 = !DILocation(line: 960, column: 18, scope: !1397, inlinedAt: !1383, atomGroup: 127, atomRank: 1)
!1399 = !DILocation(line: 951, column: 18, scope: !1390, inlinedAt: !1383, atomGroup: 131, atomRank: 1)
!1400 = !DILocation(line: 954, column: 18, scope: !1394, inlinedAt: !1383, atomGroup: 132, atomRank: 1)
!1401 = !DILocation(line: 960, column: 18, scope: !1397, inlinedAt: !1383, atomGroup: 133, atomRank: 1)
!1402 = !DILocation(line: 951, column: 18, scope: !1390, inlinedAt: !1383, atomGroup: 137, atomRank: 1)
!1403 = !DILocation(line: 954, column: 18, scope: !1394, inlinedAt: !1383, atomGroup: 138, atomRank: 1)
!1404 = !DILocation(line: 960, column: 18, scope: !1397, inlinedAt: !1383, atomGroup: 139, atomRank: 1)
!1405 = !DILocation(line: 586, column: 40, scope: !1325, atomGroup: 8, atomRank: 2)
!1406 = !DILocation(line: 587, column: 40, scope: !1325, atomGroup: 9, atomRank: 2)
!1407 = !DILocation(line: 587, column: 12, scope: !1325, atomGroup: 9, atomRank: 1)
!1408 = !DILocation(line: 588, column: 11, scope: !1409, atomGroup: 10, atomRank: 2)
!1409 = distinct !DILexicalBlock(scope: !1325, file: !92, line: 588, column: 9)
!1410 = !DILocation(line: 588, column: 11, scope: !1409, atomGroup: 10, atomRank: 1)
!1411 = !DILocation(line: 954, column: 18, scope: !1394, inlinedAt: !1383, atomGroup: 48, atomRank: 1)
!1412 = !DILocation(line: 960, column: 18, scope: !1397, inlinedAt: !1383, atomGroup: 52, atomRank: 1)
!1413 = !DILocation(line: 591, column: 8, scope: !1325)
!1414 = !DILocation(line: 591, column: 13, scope: !1325, atomGroup: 12, atomRank: 1)
!1415 = !DILocation(line: 592, column: 12, scope: !1325, atomGroup: 13, atomRank: 1)
!1416 = !DILocation(line: 593, column: 8, scope: !1325)
!1417 = !DILocation(line: 593, column: 13, scope: !1325, atomGroup: 14, atomRank: 1)
!1418 = !DILocation(line: 594, column: 8, scope: !1325)
!1419 = !DILocation(line: 594, column: 13, scope: !1325, atomGroup: 15, atomRank: 1)
!1420 = !DILocation(line: 595, column: 8, scope: !1325)
!1421 = !DILocation(line: 595, column: 13, scope: !1325, atomGroup: 16, atomRank: 1)
!1422 = !DILocation(line: 596, column: 8, scope: !1325)
!1423 = !DILocation(line: 596, column: 13, scope: !1325, atomGroup: 17, atomRank: 1)
!1424 = !DILocation(line: 597, column: 8, scope: !1325)
!1425 = !DILocation(line: 597, column: 13, scope: !1325, atomGroup: 18, atomRank: 1)
!1426 = !DILocation(line: 598, column: 8, scope: !1325)
!1427 = !DILocation(line: 598, column: 21, scope: !1325, atomGroup: 19, atomRank: 1)
!1428 = !DILocation(line: 599, column: 5, scope: !1325)
!1429 = !DILocation(line: 599, column: 21, scope: !1325, atomGroup: 20, atomRank: 1)
!1430 = !DILocation(line: 600, column: 5, scope: !1325)
!1431 = !DILocation(line: 600, column: 21, scope: !1325, atomGroup: 21, atomRank: 1)
!1432 = !DILocation(line: 601, column: 5, scope: !1325)
!1433 = !DILocation(line: 601, column: 21, scope: !1325, atomGroup: 22, atomRank: 1)
!1434 = !DILocation(line: 602, column: 24, scope: !1325)
!1435 = !DILocation(line: 602, column: 24, scope: !1325, atomGroup: 23, atomRank: 2)
!1436 = !DILocation(line: 602, column: 13, scope: !1325)
!1437 = !DILocation(line: 602, column: 15, scope: !1325, atomGroup: 23, atomRank: 1)
!1438 = !DILocation(line: 603, column: 5, scope: !1325)
!1439 = !DILocation(line: 603, column: 21, scope: !1325, atomGroup: 24, atomRank: 1)
!1440 = !DILocation(line: 604, column: 5, scope: !1325)
!1441 = !DILocation(line: 604, column: 21, scope: !1325, atomGroup: 25, atomRank: 1)
!1442 = !DILocation(line: 605, column: 5, scope: !1325)
!1443 = !DILocation(line: 605, column: 21, scope: !1325, atomGroup: 26, atomRank: 1)
!1444 = !DILocation(line: 606, column: 5, scope: !1325)
!1445 = !DILocation(line: 606, column: 21, scope: !1325, atomGroup: 27, atomRank: 1)
!1446 = !DILocation(line: 607, column: 17, scope: !1325)
!1447 = !DILocation(line: 607, column: 24, scope: !1325)
!1448 = !DILocation(line: 607, column: 24, scope: !1325, atomGroup: 28, atomRank: 2)
!1449 = !DILocation(line: 607, column: 13, scope: !1325)
!1450 = !DILocation(line: 607, column: 15, scope: !1325, atomGroup: 28, atomRank: 1)
!1451 = !DILocation(line: 608, column: 5, scope: !1325)
!1452 = !DILocation(line: 608, column: 21, scope: !1325, atomGroup: 29, atomRank: 1)
!1453 = !DILocation(line: 609, column: 5, scope: !1325)
!1454 = !DILocation(line: 609, column: 21, scope: !1325, atomGroup: 30, atomRank: 1)
!1455 = !DILocation(line: 610, column: 5, scope: !1325)
!1456 = !DILocation(line: 610, column: 21, scope: !1325, atomGroup: 31, atomRank: 1)
!1457 = !DILocation(line: 611, column: 5, scope: !1325)
!1458 = !DILocation(line: 611, column: 21, scope: !1325, atomGroup: 32, atomRank: 1)
!1459 = !DILocation(line: 612, column: 17, scope: !1325)
!1460 = !DILocation(line: 612, column: 24, scope: !1325)
!1461 = !DILocation(line: 612, column: 24, scope: !1325, atomGroup: 33, atomRank: 2)
!1462 = !DILocation(line: 612, column: 13, scope: !1325)
!1463 = !DILocation(line: 612, column: 15, scope: !1325, atomGroup: 33, atomRank: 1)
!1464 = !DILocation(line: 613, column: 5, scope: !1325)
!1465 = !DILocation(line: 613, column: 21, scope: !1325, atomGroup: 34, atomRank: 1)
!1466 = !DILocation(line: 614, column: 5, scope: !1325)
!1467 = !DILocation(line: 614, column: 21, scope: !1325, atomGroup: 35, atomRank: 1)
!1468 = !DILocation(line: 615, column: 5, scope: !1325)
!1469 = !DILocation(line: 615, column: 21, scope: !1325, atomGroup: 36, atomRank: 1)
!1470 = !DILocation(line: 616, column: 5, scope: !1325)
!1471 = !DILocation(line: 616, column: 21, scope: !1325, atomGroup: 37, atomRank: 1)
!1472 = !DILocation(line: 617, column: 17, scope: !1325)
!1473 = !DILocation(line: 617, column: 24, scope: !1325)
!1474 = !DILocation(line: 617, column: 24, scope: !1325, atomGroup: 38, atomRank: 2)
!1475 = !DILocation(line: 617, column: 13, scope: !1325)
!1476 = !DILocation(line: 617, column: 15, scope: !1325, atomGroup: 38, atomRank: 1)
!1477 = !DILocation(line: 618, column: 24, scope: !1325, atomGroup: 39, atomRank: 2)
!1478 = !DILocation(line: 618, column: 13, scope: !1325)
!1479 = !DILocation(line: 618, column: 15, scope: !1325, atomGroup: 39, atomRank: 1)
!1480 = !DILocation(line: 619, column: 24, scope: !1325)
!1481 = !DILocation(line: 619, column: 24, scope: !1325, atomGroup: 40, atomRank: 2)
!1482 = !DILocation(line: 619, column: 13, scope: !1325)
!1483 = !DILocation(line: 619, column: 15, scope: !1325, atomGroup: 40, atomRank: 1)
!1484 = !DILocation(line: 620, column: 24, scope: !1325, atomGroup: 41, atomRank: 2)
!1485 = !DILocation(line: 620, column: 13, scope: !1325)
!1486 = !DILocation(line: 620, column: 15, scope: !1325, atomGroup: 41, atomRank: 1)
!1487 = !DILocation(line: 621, column: 24, scope: !1325)
!1488 = !DILocation(line: 621, column: 24, scope: !1325, atomGroup: 42, atomRank: 2)
!1489 = !DILocation(line: 621, column: 13, scope: !1325)
!1490 = !DILocation(line: 621, column: 15, scope: !1325, atomGroup: 42, atomRank: 1)
!1491 = !DILocation(line: 622, column: 24, scope: !1325, atomGroup: 43, atomRank: 2)
!1492 = !DILocation(line: 622, column: 13, scope: !1325)
!1493 = !DILocation(line: 622, column: 15, scope: !1325, atomGroup: 43, atomRank: 1)
!1494 = !DILocation(line: 623, column: 24, scope: !1325)
!1495 = !DILocation(line: 623, column: 24, scope: !1325, atomGroup: 44, atomRank: 2)
!1496 = !DILocation(line: 623, column: 13, scope: !1325)
!1497 = !DILocation(line: 623, column: 15, scope: !1325, atomGroup: 44, atomRank: 1)
!1498 = !DILocation(line: 624, column: 24, scope: !1325, atomGroup: 45, atomRank: 2)
!1499 = !DILocation(line: 624, column: 13, scope: !1325)
!1500 = !DILocation(line: 624, column: 15, scope: !1325, atomGroup: 45, atomRank: 1)
!1501 = !DILocation(line: 625, column: 24, scope: !1325)
!1502 = !DILocation(line: 625, column: 24, scope: !1325, atomGroup: 46, atomRank: 2)
!1503 = !DILocation(line: 625, column: 13, scope: !1325)
!1504 = !DILocation(line: 625, column: 15, scope: !1325, atomGroup: 46, atomRank: 1)
!1505 = !DILocation(line: 626, column: 28, scope: !1325)
!1506 = !DILocation(line: 626, column: 13, scope: !1325)
!1507 = !DILocation(line: 626, column: 19, scope: !1325)
!1508 = !DILocation(line: 626, column: 19, scope: !1325, atomGroup: 47, atomRank: 2)
!1509 = !DILocation(line: 626, column: 19, scope: !1325, atomGroup: 47, atomRank: 1)
!1510 = !DILocation(line: 627, column: 28, scope: !1325)
!1511 = !DILocation(line: 627, column: 19, scope: !1325)
!1512 = !DILocation(line: 627, column: 19, scope: !1325, atomGroup: 48, atomRank: 2)
!1513 = !DILocation(line: 627, column: 19, scope: !1325, atomGroup: 48, atomRank: 1)
!1514 = !DILocation(line: 628, column: 28, scope: !1325)
!1515 = !DILocation(line: 628, column: 19, scope: !1325)
!1516 = !DILocation(line: 628, column: 19, scope: !1325, atomGroup: 49, atomRank: 2)
!1517 = !DILocation(line: 629, column: 19, scope: !1325, atomGroup: 50, atomRank: 2)
!1518 = !DILocation(line: 629, column: 19, scope: !1325, atomGroup: 50, atomRank: 1)
!1519 = !DILocation(line: 630, column: 28, scope: !1325)
!1520 = !DILocation(line: 630, column: 13, scope: !1325)
!1521 = !DILocation(line: 630, column: 19, scope: !1325)
!1522 = !DILocation(line: 630, column: 19, scope: !1325, atomGroup: 51, atomRank: 2)
!1523 = !DILocation(line: 630, column: 19, scope: !1325, atomGroup: 51, atomRank: 1)
!1524 = !DILocation(line: 631, column: 28, scope: !1325)
!1525 = !DILocation(line: 631, column: 19, scope: !1325)
!1526 = !DILocation(line: 631, column: 19, scope: !1325, atomGroup: 52, atomRank: 2)
!1527 = !DILocation(line: 631, column: 19, scope: !1325, atomGroup: 52, atomRank: 1)
!1528 = !DILocation(line: 632, column: 28, scope: !1325)
!1529 = !DILocation(line: 632, column: 19, scope: !1325)
!1530 = !DILocation(line: 632, column: 19, scope: !1325, atomGroup: 53, atomRank: 2)
!1531 = !DILocation(line: 633, column: 19, scope: !1325, atomGroup: 54, atomRank: 2)
!1532 = !DILocation(line: 633, column: 19, scope: !1325, atomGroup: 54, atomRank: 1)
!1533 = !DILocation(line: 634, column: 28, scope: !1325)
!1534 = !DILocation(line: 634, column: 13, scope: !1325)
!1535 = !DILocation(line: 634, column: 19, scope: !1325)
!1536 = !DILocation(line: 634, column: 19, scope: !1325, atomGroup: 55, atomRank: 2)
!1537 = !DILocation(line: 634, column: 19, scope: !1325, atomGroup: 55, atomRank: 1)
!1538 = !DILocation(line: 635, column: 28, scope: !1325)
!1539 = !DILocation(line: 635, column: 19, scope: !1325)
!1540 = !DILocation(line: 635, column: 19, scope: !1325, atomGroup: 56, atomRank: 2)
!1541 = !DILocation(line: 635, column: 19, scope: !1325, atomGroup: 56, atomRank: 1)
!1542 = !DILocation(line: 636, column: 28, scope: !1325)
!1543 = !DILocation(line: 636, column: 19, scope: !1325)
!1544 = !DILocation(line: 636, column: 19, scope: !1325, atomGroup: 57, atomRank: 2)
!1545 = !DILocation(line: 637, column: 19, scope: !1325, atomGroup: 58, atomRank: 2)
!1546 = !DILocation(line: 637, column: 19, scope: !1325, atomGroup: 58, atomRank: 1)
!1547 = !DILocation(line: 638, column: 28, scope: !1325)
!1548 = !DILocation(line: 638, column: 13, scope: !1325)
!1549 = !DILocation(line: 638, column: 19, scope: !1325)
!1550 = !DILocation(line: 638, column: 19, scope: !1325, atomGroup: 59, atomRank: 2)
!1551 = !DILocation(line: 638, column: 19, scope: !1325, atomGroup: 59, atomRank: 1)
!1552 = !DILocation(line: 639, column: 28, scope: !1325)
!1553 = !DILocation(line: 639, column: 19, scope: !1325)
!1554 = !DILocation(line: 639, column: 19, scope: !1325, atomGroup: 60, atomRank: 2)
!1555 = !DILocation(line: 639, column: 19, scope: !1325, atomGroup: 60, atomRank: 1)
!1556 = !DILocation(line: 640, column: 28, scope: !1325)
!1557 = !DILocation(line: 640, column: 19, scope: !1325)
!1558 = !DILocation(line: 640, column: 19, scope: !1325, atomGroup: 61, atomRank: 2)
!1559 = !DILocation(line: 641, column: 19, scope: !1325, atomGroup: 62, atomRank: 2)
!1560 = !DILocation(line: 641, column: 19, scope: !1325, atomGroup: 62, atomRank: 1)
!1561 = !DILocation(line: 642, column: 17, scope: !1325)
!1562 = !DILocation(line: 642, column: 28, scope: !1325)
!1563 = !DILocation(line: 642, column: 19, scope: !1325)
!1564 = !DILocation(line: 642, column: 39, scope: !1325)
!1565 = !DILocation(line: 642, column: 30, scope: !1325)
!1566 = !DILocation(line: 642, column: 50, scope: !1325)
!1567 = !DILocation(line: 642, column: 41, scope: !1325)
!1568 = !DILocation(line: 642, column: 53, scope: !1325, atomGroup: 63, atomRank: 2)
!1569 = !DILocation(line: 643, column: 15, scope: !1325, atomGroup: 64, atomRank: 2)
!1570 = !DILocation(line: 643, column: 8, scope: !1325)
!1571 = !DILocation(line: 643, column: 13, scope: !1325, atomGroup: 64, atomRank: 1)
!1572 = !DILocation(line: 644, column: 13, scope: !1325, atomGroup: 65, atomRank: 2)
!1573 = !DILocation(line: 645, column: 15, scope: !1574, atomGroup: 66, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1325, file: !92, line: 645, column: 9)
!1575 = !DILocation(line: 645, column: 15, scope: !1574, atomGroup: 66, atomRank: 1)
!1576 = !DILocation(line: 648, column: 11, scope: !1577, atomGroup: 68, atomRank: 2)
!1577 = distinct !DILexicalBlock(scope: !1325, file: !92, line: 648, column: 9)
!1578 = !DILocation(line: 648, column: 11, scope: !1577, atomGroup: 68, atomRank: 1)
!1579 = !DILocation(line: 649, column: 14, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1577, file: !92, line: 648, column: 16)
!1581 = !DILocation(line: 650, column: 5, scope: !1580)
!1582 = !DILocation(line: 650, column: 18, scope: !1583, atomGroup: 70, atomRank: 2)
!1583 = distinct !DILexicalBlock(scope: !1577, file: !92, line: 650, column: 16)
!1584 = !DILocation(line: 0, scope: !1583)
!1585 = !DILocation(line: 650, column: 18, scope: !1583, atomGroup: 70, atomRank: 1)
!1586 = !DILocation(line: 651, column: 14, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1583, file: !92, line: 650, column: 29)
!1588 = !DILocation(line: 652, column: 5, scope: !1587)
!1589 = !DILocation(line: 653, column: 14, scope: !1590)
!1590 = distinct !DILexicalBlock(scope: !1583, file: !92, line: 652, column: 12)
!1591 = !DILocation(line: 0, scope: !1577)
!1592 = !DILocation(line: 655, column: 8, scope: !1325)
!1593 = !DILocation(line: 655, column: 14, scope: !1325)
!1594 = !DILocation(line: 655, column: 19, scope: !1325, atomGroup: 73, atomRank: 1)
!1595 = !DILocation(line: 656, column: 13, scope: !1325, atomGroup: 74, atomRank: 1)
!1596 = !DILocation(line: 657, column: 1, scope: !1325)
!1597 = !DILocation(line: 657, column: 1, scope: !1325, atomGroup: 75, atomRank: 1)
!1598 = distinct !DISubprogram(name: "EftShotFx_SpawnBodyLines", scope: !92, file: !92, line: 662, type: !1599, scopeLine: 662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1601, keyInstructions: true)
!1599 = !DISubroutineType(types: !1600)
!1600 = !{null, !15, !38, !15}
!1601 = !{!1602, !1603, !1604, !1605, !1606, !1607, !1608, !1609, !1610, !1611, !1612, !1613, !1614, !1615, !1616, !1617, !1618, !1619, !1620, !1621, !1629, !1630, !1631, !1632, !1633, !1634, !1635, !1636, !1637, !1638}
!1602 = !DILocalVariable(name: "objId", arg: 1, scope: !1598, file: !92, line: 662, type: !15)
!1603 = !DILocalVariable(name: "life", arg: 2, scope: !1598, file: !92, line: 662, type: !38)
!1604 = !DILocalVariable(name: "delay", arg: 3, scope: !1598, file: !92, line: 662, type: !15)
!1605 = !DILocalVariable(name: "pos", scope: !1598, file: !92, line: 663, type: !969)
!1606 = !DILocalVariable(name: "start", scope: !1598, file: !92, line: 664, type: !969)
!1607 = !DILocalVariable(name: "step", scope: !1598, file: !92, line: 665, type: !969)
!1608 = !DILocalVariable(name: "end", scope: !1598, file: !92, line: 666, type: !969)
!1609 = !DILocalVariable(name: "off", scope: !1598, file: !92, line: 667, type: !969)
!1610 = !DILocalVariable(name: "toward", scope: !1598, file: !92, line: 668, type: !38)
!1611 = !DILocalVariable(name: "angStep", scope: !1598, file: !92, line: 669, type: !38)
!1612 = !DILocalVariable(name: "angBase", scope: !1598, file: !92, line: 670, type: !38)
!1613 = !DILocalVariable(name: "len", scope: !1598, file: !92, line: 671, type: !38)
!1614 = !DILocalVariable(name: "dist", scope: !1598, file: !92, line: 672, type: !38)
!1615 = !DILocalVariable(name: "radius", scope: !1598, file: !92, line: 673, type: !38)
!1616 = !DILocalVariable(name: "ang", scope: !1598, file: !92, line: 674, type: !38)
!1617 = !DILocalVariable(name: "i", scope: !1598, file: !92, line: 675, type: !88)
!1618 = !DILocalVariable(name: "steps", scope: !1598, file: !92, line: 676, type: !15)
!1619 = !DILocalVariable(name: "j", scope: !1598, file: !92, line: 677, type: !15)
!1620 = !DILocalVariable(name: "k", scope: !1598, file: !92, line: 678, type: !15)
!1621 = !DILocalVariable(name: "__r2l17", scope: !1622, file: !92, line: 715, type: !15)
!1622 = distinct !DILexicalBlock(scope: !1623, file: !92, line: 715, column: 18)
!1623 = distinct !DILexicalBlock(scope: !1624, file: !92, line: 705, column: 59)
!1624 = distinct !DILexicalBlock(scope: !1625, file: !92, line: 705, column: 13)
!1625 = distinct !DILexicalBlock(scope: !1626, file: !92, line: 699, column: 37)
!1626 = distinct !DILexicalBlock(scope: !1627, file: !92, line: 699, column: 9)
!1627 = distinct !DILexicalBlock(scope: !1628, file: !92, line: 681, column: 61)
!1628 = distinct !DILexicalBlock(scope: !1598, file: !92, line: 681, column: 5)
!1629 = !DILocalVariable(name: "__r2l18", scope: !1622, file: !92, line: 715, type: !17)
!1630 = !DILocalVariable(name: "__r2l19", scope: !1622, file: !92, line: 715, type: !38)
!1631 = !DILocalVariable(name: "__r2l20", scope: !1622, file: !92, line: 715, type: !17)
!1632 = !DILocalVariable(name: "__r2l21", scope: !1622, file: !92, line: 715, type: !32)
!1633 = !DILocalVariable(name: "__r2l22", scope: !1622, file: !92, line: 715, type: !32)
!1634 = !DILocalVariable(name: "__r2l23", scope: !1622, file: !92, line: 715, type: !32)
!1635 = !DILocalVariable(name: "__r2l24", scope: !1622, file: !92, line: 715, type: !32)
!1636 = !DILocalVariable(name: "__r2l25", scope: !1622, file: !92, line: 715, type: !38)
!1637 = !DILocalVariable(name: "__r2l26", scope: !1622, file: !92, line: 715, type: !969)
!1638 = !DILocalVariable(name: "__r2l27", scope: !1622, file: !92, line: 715, type: !969)
!1639 = distinct !DIAssignID()
!1640 = !DILocation(line: 0, scope: !1598)
!1641 = distinct !DIAssignID()
!1642 = distinct !DIAssignID()
!1643 = distinct !DIAssignID()
!1644 = distinct !DIAssignID()
!1645 = distinct !DIAssignID()
!1646 = !DILocation(line: 0, scope: !1622)
!1647 = distinct !DIAssignID()
!1648 = !DILocation(line: 663, column: 5, scope: !1598)
!1649 = !DILocation(line: 664, column: 5, scope: !1598)
!1650 = !DILocation(line: 665, column: 5, scope: !1598)
!1651 = !DILocation(line: 666, column: 5, scope: !1598)
!1652 = !DILocation(line: 667, column: 5, scope: !1598)
!1653 = !DILocation(line: 680, column: 14, scope: !1598)
!1654 = !DILocation(line: 680, column: 42, scope: !1598)
!1655 = !DILocation(line: 680, column: 58, scope: !1598, atomGroup: 1, atomRank: 2)
!1656 = !DILocation(line: 681, column: 24, scope: !1628, atomGroup: 89, atomRank: 1)
!1657 = !DILocation(line: 681, column: 27, scope: !1628)
!1658 = !DILocation(line: 681, column: 45, scope: !1628)
!1659 = !DILocation(line: 681, column: 50, scope: !1628)
!1660 = !DILocation(line: 681, column: 5, scope: !1598, atomGroup: 4, atomRank: 1)
!1661 = !DILocation(line: 682, column: 9, scope: !1627)
!1662 = !DILocation(line: 683, column: 9, scope: !1627)
!1663 = !DILocation(line: 684, column: 31, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1627, file: !92, line: 684, column: 13)
!1665 = !DILocation(line: 684, column: 39, scope: !1664, atomGroup: 5, atomRank: 2)
!1666 = !DILocation(line: 684, column: 39, scope: !1664, atomGroup: 5, atomRank: 1)
!1667 = !DILocation(line: 685, column: 13, scope: !1668)
!1668 = distinct !DILexicalBlock(scope: !1664, file: !92, line: 684, column: 45)
!1669 = !DILocation(line: 686, column: 13, scope: !1668)
!1670 = !DILocation(line: 687, column: 20, scope: !1668, atomGroup: 6, atomRank: 2)
!1671 = !DILocation(line: 688, column: 42, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1668, file: !92, line: 688, column: 17)
!1673 = !DILocation(line: 688, column: 22, scope: !1672, atomGroup: 7, atomRank: 2)
!1674 = !DILocation(line: 688, column: 22, scope: !1672, atomGroup: 7, atomRank: 1)
!1675 = !DILocation(line: 689, column: 30, scope: !1676)
!1676 = distinct !DILexicalBlock(scope: !1672, file: !92, line: 688, column: 51)
!1677 = !DILocation(line: 689, column: 58, scope: !1676, atomGroup: 8, atomRank: 3)
!1678 = !DILocation(line: 689, column: 25, scope: !1676, atomGroup: 8, atomRank: 2)
!1679 = !DILocation(line: 690, column: 113, scope: !1676)
!1680 = !DILocation(line: 690, column: 111, scope: !1676)
!1681 = !DILocation(line: 690, column: 17, scope: !1676)
!1682 = !DILocation(line: 699, column: 23, scope: !1626, atomGroup: 87, atomRank: 1)
!1683 = !DILocation(line: 699, column: 9, scope: !1627, atomGroup: 88, atomRank: 1)
!1684 = !DILocation(line: 0, scope: !1664)
!1685 = !DILocation(line: 700, column: 57, scope: !1625)
!1686 = !DILocation(line: 700, column: 39, scope: !1625)
!1687 = !DILocation(line: 700, column: 37, scope: !1625, atomGroup: 14, atomRank: 2)
!1688 = !DILocation(line: 701, column: 28, scope: !1625)
!1689 = !DILocation(line: 701, column: 23, scope: !1625)
!1690 = !DILocation(line: 701, column: 40, scope: !1625)
!1691 = !DILocation(line: 701, column: 54, scope: !1625, atomGroup: 15, atomRank: 2)
!1692 = !DILocation(line: 702, column: 27, scope: !1625)
!1693 = !DILocation(line: 702, column: 31, scope: !1625)
!1694 = !DILocation(line: 702, column: 40, scope: !1625)
!1695 = !DILocation(line: 702, column: 33, scope: !1625)
!1696 = !DILocation(line: 702, column: 29, scope: !1625, atomGroup: 16, atomRank: 2)
!1697 = !DILocation(line: 702, column: 19, scope: !1625, atomGroup: 16, atomRank: 1)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 703, column: 27, scope: !1625)
!1700 = !DILocation(line: 703, column: 40, scope: !1625)
!1701 = !DILocation(line: 703, column: 33, scope: !1625)
!1702 = !DILocation(line: 703, column: 29, scope: !1625, atomGroup: 17, atomRank: 2)
!1703 = !DILocation(line: 703, column: 19, scope: !1625, atomGroup: 17, atomRank: 1)
!1704 = distinct !DIAssignID()
!1705 = !DILocation(line: 704, column: 27, scope: !1625)
!1706 = !DILocation(line: 704, column: 40, scope: !1625)
!1707 = !DILocation(line: 704, column: 33, scope: !1625)
!1708 = !DILocation(line: 704, column: 29, scope: !1625, atomGroup: 18, atomRank: 2)
!1709 = !DILocation(line: 704, column: 19, scope: !1625, atomGroup: 18, atomRank: 1)
!1710 = distinct !DIAssignID()
!1711 = !DILocation(line: 705, column: 47, scope: !1624)
!1712 = !DILocation(line: 705, column: 27, scope: !1624, atomGroup: 85, atomRank: 1)
!1713 = !DILocation(line: 705, column: 13, scope: !1625, atomGroup: 86, atomRank: 1)
!1714 = !DILocation(line: 706, column: 29, scope: !1623)
!1715 = !DILocation(line: 706, column: 24, scope: !1623)
!1716 = !DILocation(line: 706, column: 41, scope: !1623)
!1717 = !DILocation(line: 706, column: 75, scope: !1623)
!1718 = !DILocation(line: 706, column: 55, scope: !1623)
!1719 = !DILocation(line: 706, column: 87, scope: !1623)
!1720 = !DILocation(line: 706, column: 115, scope: !1623)
!1721 = !DILocation(line: 706, column: 84, scope: !1623, atomGroup: 22, atomRank: 2)
!1722 = !DILocation(line: 707, column: 32, scope: !1623)
!1723 = !DILocation(line: 707, column: 27, scope: !1623)
!1724 = !DILocation(line: 707, column: 44, scope: !1623)
!1725 = !DILocation(line: 707, column: 58, scope: !1623)
!1726 = !DILocation(line: 707, column: 94, scope: !1623)
!1727 = !DILocation(line: 707, column: 74, scope: !1623)
!1728 = !DILocation(line: 708, column: 27, scope: !1623)
!1729 = !DILocation(line: 708, column: 55, scope: !1623)
!1730 = !DILocation(line: 707, column: 106, scope: !1623, atomGroup: 23, atomRank: 2)
!1731 = !DILocation(line: 709, column: 61, scope: !1623)
!1732 = !DILocation(line: 709, column: 59, scope: !1623)
!1733 = !DILocation(line: 709, column: 49, scope: !1623)
!1734 = !DILocation(line: 709, column: 23, scope: !1623, atomGroup: 24, atomRank: 2)
!1735 = !DILocation(line: 710, column: 25, scope: !1623, atomGroup: 25, atomRank: 2)
!1736 = !DILocation(line: 710, column: 23, scope: !1623, atomGroup: 25, atomRank: 1)
!1737 = distinct !DIAssignID()
!1738 = !DILocation(line: 711, column: 25, scope: !1623, atomGroup: 26, atomRank: 2)
!1739 = !DILocation(line: 711, column: 23, scope: !1623, atomGroup: 26, atomRank: 1)
!1740 = distinct !DIAssignID()
!1741 = !DILocation(line: 712, column: 23, scope: !1623, atomGroup: 27, atomRank: 1)
!1742 = distinct !DIAssignID()
!1743 = !DILocation(line: 713, column: 23, scope: !1623, atomGroup: 28, atomRank: 1)
!1744 = distinct !DIAssignID()
!1745 = !DILocation(line: 714, column: 103, scope: !1623)
!1746 = !DILocation(line: 714, column: 17, scope: !1623)
!1747 = !DILocation(line: 715, column: 148, scope: !1622)
!1748 = !DILocation(line: 715, column: 160, scope: !1622)
!1749 = !DILocation(line: 715, column: 146, scope: !1622, atomGroup: 32, atomRank: 2)
!1750 = !DILocation(line: 715, column: 297, scope: !1622, atomGroup: 36, atomRank: 2)
!1751 = !DILocation(line: 715, column: 405, scope: !1622)
!1752 = !DILocation(line: 715, column: 370, scope: !1622, atomGroup: 38, atomRank: 1)
!1753 = distinct !DIAssignID()
!1754 = !DILocation(line: 715, column: 399, scope: !1622, atomGroup: 39, atomRank: 1)
!1755 = distinct !DIAssignID()
!1756 = !DILocation(line: 715, column: 482, scope: !1622)
!1757 = !DILocation(line: 705, column: 55, scope: !1624, atomGroup: 40, atomRank: 2)
!1758 = !DILocation(line: 705, column: 27, scope: !1624, atomGroup: 20, atomRank: 1)
!1759 = !DILocation(line: 705, column: 13, scope: !1625, atomGroup: 21, atomRank: 1)
!1760 = distinct !{!1760, !1761, !1762}
!1761 = !DILocation(line: 705, column: 13, scope: !1625)
!1762 = !DILocation(line: 716, column: 13, scope: !1625)
!1763 = !DILocation(line: 699, column: 33, scope: !1626, atomGroup: 42, atomRank: 2)
!1764 = !DILocation(line: 699, column: 23, scope: !1626, atomGroup: 12, atomRank: 1)
!1765 = !DILocation(line: 699, column: 9, scope: !1627, atomGroup: 13, atomRank: 1)
!1766 = distinct !{!1766, !1767, !1768}
!1767 = !DILocation(line: 699, column: 9, scope: !1627)
!1768 = !DILocation(line: 717, column: 9, scope: !1627)
!1769 = !DILocation(line: 681, column: 57, scope: !1628, atomGroup: 44, atomRank: 2)
!1770 = !DILocation(line: 681, column: 19, scope: !1628, atomGroup: 3, atomRank: 2)
!1771 = !DILocation(line: 681, column: 24, scope: !1628, atomGroup: 3, atomRank: 1)
!1772 = distinct !{!1772, !1773, !1774}
!1773 = !DILocation(line: 681, column: 5, scope: !1598)
!1774 = !DILocation(line: 718, column: 5, scope: !1598)
!1775 = !DILocation(line: 719, column: 1, scope: !1598)
!1776 = !DILocation(line: 719, column: 1, scope: !1598, atomGroup: 46, atomRank: 1)
!1777 = distinct !DISubprogram(name: "EftShotFx_SpawnVanishColumn", scope: !92, file: !92, line: 723, type: !1778, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1780, keyInstructions: true)
!1778 = !DISubroutineType(types: !1779)
!1779 = !{null, !15, !38}
!1780 = !{!1781, !1782, !1783, !1791, !1792, !1793, !1794, !1795, !1796, !1797, !1798, !1799, !1800, !1801, !1802, !1803, !1804, !1805, !1806, !1807, !1808, !1809, !1810, !1811, !1812, !1813, !1821, !1822, !1823, !1824, !1825, !1826, !1827, !1828, !1829}
!1781 = !DILocalVariable(name: "objId", arg: 1, scope: !1777, file: !92, line: 723, type: !15)
!1782 = !DILocalVariable(name: "life", arg: 2, scope: !1777, file: !92, line: 723, type: !38)
!1783 = !DILocalVariable(name: "up", scope: !1777, file: !92, line: 724, type: !1784)
!1784 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUUpB", file: !92, line: 197, baseType: !1785)
!1785 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUUpB", file: !92, line: 195, size: 128, align: 128, elements: !1786)
!1786 = !{!1787, !1788, !1789, !1790}
!1787 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1785, file: !92, line: 196, baseType: !38, size: 32)
!1788 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1785, file: !92, line: 196, baseType: !38, size: 32, offset: 32)
!1789 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1785, file: !92, line: 196, baseType: !38, size: 32, offset: 64)
!1790 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1785, file: !92, line: 196, baseType: !38, size: 32, offset: 96)
!1791 = !DILocalVariable(name: "top", scope: !1777, file: !92, line: 725, type: !969)
!1792 = !DILocalVariable(name: "bottom", scope: !1777, file: !92, line: 726, type: !969)
!1793 = !DILocalVariable(name: "base", scope: !1777, file: !92, line: 727, type: !969)
!1794 = !DILocalVariable(name: "axis", scope: !1777, file: !92, line: 728, type: !969)
!1795 = !DILocalVariable(name: "pos", scope: !1777, file: !92, line: 729, type: !969)
!1796 = !DILocalVariable(name: "start", scope: !1777, file: !92, line: 730, type: !969)
!1797 = !DILocalVariable(name: "step", scope: !1777, file: !92, line: 731, type: !969)
!1798 = !DILocalVariable(name: "end", scope: !1777, file: !92, line: 732, type: !969)
!1799 = !DILocalVariable(name: "off", scope: !1777, file: !92, line: 733, type: !969)
!1800 = !DILocalVariable(name: "height", scope: !1777, file: !92, line: 734, type: !38)
!1801 = !DILocalVariable(name: "toward", scope: !1777, file: !92, line: 735, type: !38)
!1802 = !DILocalVariable(name: "growth", scope: !1777, file: !92, line: 736, type: !38)
!1803 = !DILocalVariable(name: "angStep", scope: !1777, file: !92, line: 737, type: !38)
!1804 = !DILocalVariable(name: "angBase", scope: !1777, file: !92, line: 738, type: !38)
!1805 = !DILocalVariable(name: "len", scope: !1777, file: !92, line: 739, type: !38)
!1806 = !DILocalVariable(name: "dist", scope: !1777, file: !92, line: 740, type: !38)
!1807 = !DILocalVariable(name: "radius", scope: !1777, file: !92, line: 741, type: !38)
!1808 = !DILocalVariable(name: "ang", scope: !1777, file: !92, line: 742, type: !38)
!1809 = !DILocalVariable(name: "i", scope: !1777, file: !92, line: 743, type: !88)
!1810 = !DILocalVariable(name: "steps", scope: !1777, file: !92, line: 744, type: !15)
!1811 = !DILocalVariable(name: "j", scope: !1777, file: !92, line: 745, type: !15)
!1812 = !DILocalVariable(name: "k", scope: !1777, file: !92, line: 746, type: !15)
!1813 = !DILocalVariable(name: "__r2l28", scope: !1814, file: !92, line: 794, type: !17)
!1814 = distinct !DILexicalBlock(scope: !1815, file: !92, line: 794, column: 18)
!1815 = distinct !DILexicalBlock(scope: !1816, file: !92, line: 784, column: 59)
!1816 = distinct !DILexicalBlock(scope: !1817, file: !92, line: 784, column: 13)
!1817 = distinct !DILexicalBlock(scope: !1818, file: !92, line: 778, column: 37)
!1818 = distinct !DILexicalBlock(scope: !1819, file: !92, line: 778, column: 9)
!1819 = distinct !DILexicalBlock(scope: !1820, file: !92, line: 758, column: 29)
!1820 = distinct !DILexicalBlock(scope: !1777, file: !92, line: 758, column: 5)
!1821 = !DILocalVariable(name: "__r2l29", scope: !1814, file: !92, line: 794, type: !38)
!1822 = !DILocalVariable(name: "__r2l30", scope: !1814, file: !92, line: 794, type: !17)
!1823 = !DILocalVariable(name: "__r2l31", scope: !1814, file: !92, line: 794, type: !32)
!1824 = !DILocalVariable(name: "__r2l32", scope: !1814, file: !92, line: 794, type: !32)
!1825 = !DILocalVariable(name: "__r2l33", scope: !1814, file: !92, line: 794, type: !38)
!1826 = !DILocalVariable(name: "__r2l34", scope: !1814, file: !92, line: 794, type: !32)
!1827 = !DILocalVariable(name: "__r2l35", scope: !1814, file: !92, line: 794, type: !38)
!1828 = !DILocalVariable(name: "__r2l36", scope: !1814, file: !92, line: 794, type: !969)
!1829 = !DILocalVariable(name: "__r2l37", scope: !1814, file: !92, line: 794, type: !969)
!1830 = distinct !DIAssignID()
!1831 = !DILocation(line: 0, scope: !1777)
!1832 = distinct !DIAssignID()
!1833 = distinct !DIAssignID()
!1834 = distinct !DIAssignID()
!1835 = distinct !DIAssignID()
!1836 = distinct !DIAssignID()
!1837 = distinct !DIAssignID()
!1838 = distinct !DIAssignID()
!1839 = distinct !DIAssignID()
!1840 = distinct !DIAssignID()
!1841 = distinct !DIAssignID()
!1842 = !DILocation(line: 0, scope: !1814)
!1843 = distinct !DIAssignID()
!1844 = !DILocation(line: 724, column: 5, scope: !1777)
!1845 = !DILocation(line: 724, column: 13, scope: !1777, atomGroup: 1, atomRank: 1)
!1846 = distinct !DIAssignID()
!1847 = !DILocation(line: 725, column: 5, scope: !1777)
!1848 = !DILocation(line: 726, column: 5, scope: !1777)
!1849 = !DILocation(line: 727, column: 5, scope: !1777)
!1850 = !DILocation(line: 728, column: 5, scope: !1777)
!1851 = !DILocation(line: 729, column: 5, scope: !1777)
!1852 = !DILocation(line: 730, column: 5, scope: !1777)
!1853 = !DILocation(line: 731, column: 5, scope: !1777)
!1854 = !DILocation(line: 732, column: 5, scope: !1777)
!1855 = !DILocation(line: 733, column: 5, scope: !1777)
!1856 = !DILocation(line: 748, column: 14, scope: !1777)
!1857 = !DILocation(line: 748, column: 42, scope: !1777, atomGroup: 2, atomRank: 2)
!1858 = !DILocation(line: 749, column: 5, scope: !1777)
!1859 = !DILocation(line: 750, column: 90, scope: !1777)
!1860 = !DILocation(line: 750, column: 5, scope: !1777)
!1861 = !DILocation(line: 751, column: 5, scope: !1777)
!1862 = !DILocation(line: 752, column: 94, scope: !1777)
!1863 = !DILocation(line: 752, column: 5, scope: !1777)
!1864 = !DILocation(line: 753, column: 5, scope: !1777)
!1865 = !DILocation(line: 754, column: 5, scope: !1777)
!1866 = !DILocation(line: 755, column: 5, scope: !1777)
!1867 = !DILocation(line: 756, column: 14, scope: !1777)
!1868 = !DILocation(line: 756, column: 42, scope: !1777)
!1869 = !DILocation(line: 756, column: 58, scope: !1777, atomGroup: 3, atomRank: 2)
!1870 = !DILocation(line: 757, column: 14, scope: !1777)
!1871 = !DILocation(line: 757, column: 42, scope: !1777)
!1872 = !DILocation(line: 757, column: 58, scope: !1777, atomGroup: 4, atomRank: 2)
!1873 = !DILocation(line: 758, column: 5, scope: !1777, atomGroup: 96, atomRank: 1)
!1874 = !DILocation(line: 759, column: 98, scope: !1819)
!1875 = !DILocation(line: 759, column: 116, scope: !1819)
!1876 = !DILocation(line: 759, column: 96, scope: !1819)
!1877 = !DILocation(line: 759, column: 9, scope: !1819)
!1878 = !DILocation(line: 760, column: 9, scope: !1819)
!1879 = !DILocation(line: 761, column: 9, scope: !1819)
!1880 = !DILocation(line: 762, column: 31, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1819, file: !92, line: 762, column: 13)
!1882 = !DILocation(line: 762, column: 34, scope: !1881, atomGroup: 8, atomRank: 2)
!1883 = !DILocation(line: 762, column: 34, scope: !1881, atomGroup: 8, atomRank: 1)
!1884 = !DILocation(line: 763, column: 100, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1881, file: !92, line: 762, column: 45)
!1886 = !DILocation(line: 763, column: 13, scope: !1885)
!1887 = !DILocation(line: 764, column: 13, scope: !1885)
!1888 = !DILocation(line: 765, column: 13, scope: !1885)
!1889 = !DILocation(line: 766, column: 20, scope: !1885, atomGroup: 9, atomRank: 2)
!1890 = !DILocation(line: 767, column: 42, scope: !1891)
!1891 = distinct !DILexicalBlock(scope: !1885, file: !92, line: 767, column: 17)
!1892 = !DILocation(line: 767, column: 22, scope: !1891, atomGroup: 10, atomRank: 2)
!1893 = !DILocation(line: 767, column: 22, scope: !1891, atomGroup: 10, atomRank: 1)
!1894 = !DILocation(line: 768, column: 30, scope: !1895)
!1895 = distinct !DILexicalBlock(scope: !1891, file: !92, line: 767, column: 51)
!1896 = !DILocation(line: 768, column: 58, scope: !1895, atomGroup: 11, atomRank: 3)
!1897 = !DILocation(line: 768, column: 25, scope: !1895, atomGroup: 11, atomRank: 2)
!1898 = !DILocation(line: 769, column: 113, scope: !1895)
!1899 = !DILocation(line: 769, column: 111, scope: !1895)
!1900 = !DILocation(line: 769, column: 17, scope: !1895)
!1901 = !DILocation(line: 778, column: 23, scope: !1818, atomGroup: 93, atomRank: 1)
!1902 = !DILocation(line: 778, column: 9, scope: !1819, atomGroup: 94, atomRank: 1)
!1903 = !DILocation(line: 0, scope: !1881)
!1904 = !DILocation(line: 779, column: 57, scope: !1817)
!1905 = !DILocation(line: 779, column: 39, scope: !1817)
!1906 = !DILocation(line: 779, column: 37, scope: !1817, atomGroup: 17, atomRank: 2)
!1907 = !DILocation(line: 780, column: 28, scope: !1817)
!1908 = !DILocation(line: 780, column: 23, scope: !1817)
!1909 = !DILocation(line: 780, column: 40, scope: !1817)
!1910 = !DILocation(line: 780, column: 54, scope: !1817, atomGroup: 18, atomRank: 2)
!1911 = !DILocation(line: 781, column: 27, scope: !1817)
!1912 = !DILocation(line: 781, column: 31, scope: !1817)
!1913 = !DILocation(line: 781, column: 40, scope: !1817)
!1914 = !DILocation(line: 781, column: 33, scope: !1817)
!1915 = !DILocation(line: 781, column: 29, scope: !1817, atomGroup: 19, atomRank: 2)
!1916 = !DILocation(line: 781, column: 19, scope: !1817, atomGroup: 19, atomRank: 1)
!1917 = distinct !DIAssignID()
!1918 = !DILocation(line: 782, column: 27, scope: !1817)
!1919 = !DILocation(line: 782, column: 40, scope: !1817)
!1920 = !DILocation(line: 782, column: 33, scope: !1817)
!1921 = !DILocation(line: 782, column: 29, scope: !1817, atomGroup: 20, atomRank: 2)
!1922 = !DILocation(line: 782, column: 19, scope: !1817, atomGroup: 20, atomRank: 1)
!1923 = distinct !DIAssignID()
!1924 = !DILocation(line: 783, column: 27, scope: !1817)
!1925 = !DILocation(line: 783, column: 40, scope: !1817)
!1926 = !DILocation(line: 783, column: 33, scope: !1817)
!1927 = !DILocation(line: 783, column: 29, scope: !1817, atomGroup: 21, atomRank: 2)
!1928 = !DILocation(line: 783, column: 19, scope: !1817, atomGroup: 21, atomRank: 1)
!1929 = distinct !DIAssignID()
!1930 = !DILocation(line: 784, column: 47, scope: !1816)
!1931 = !DILocation(line: 784, column: 27, scope: !1816, atomGroup: 91, atomRank: 1)
!1932 = !DILocation(line: 784, column: 13, scope: !1817, atomGroup: 92, atomRank: 1)
!1933 = !DILocation(line: 785, column: 29, scope: !1815)
!1934 = !DILocation(line: 785, column: 24, scope: !1815)
!1935 = !DILocation(line: 785, column: 41, scope: !1815)
!1936 = !DILocation(line: 785, column: 75, scope: !1815)
!1937 = !DILocation(line: 785, column: 55, scope: !1815)
!1938 = !DILocation(line: 785, column: 87, scope: !1815)
!1939 = !DILocation(line: 785, column: 115, scope: !1815)
!1940 = !DILocation(line: 785, column: 84, scope: !1815, atomGroup: 25, atomRank: 2)
!1941 = !DILocation(line: 786, column: 32, scope: !1815)
!1942 = !DILocation(line: 786, column: 27, scope: !1815)
!1943 = !DILocation(line: 786, column: 44, scope: !1815)
!1944 = !DILocation(line: 786, column: 58, scope: !1815)
!1945 = !DILocation(line: 786, column: 94, scope: !1815)
!1946 = !DILocation(line: 786, column: 74, scope: !1815)
!1947 = !DILocation(line: 787, column: 27, scope: !1815)
!1948 = !DILocation(line: 787, column: 55, scope: !1815)
!1949 = !DILocation(line: 786, column: 106, scope: !1815, atomGroup: 26, atomRank: 2)
!1950 = !DILocation(line: 788, column: 61, scope: !1815)
!1951 = !DILocation(line: 788, column: 59, scope: !1815)
!1952 = !DILocation(line: 788, column: 49, scope: !1815)
!1953 = !DILocation(line: 788, column: 23, scope: !1815, atomGroup: 27, atomRank: 2)
!1954 = !DILocation(line: 789, column: 25, scope: !1815, atomGroup: 28, atomRank: 2)
!1955 = !DILocation(line: 789, column: 23, scope: !1815, atomGroup: 28, atomRank: 1)
!1956 = distinct !DIAssignID()
!1957 = !DILocation(line: 790, column: 25, scope: !1815, atomGroup: 29, atomRank: 2)
!1958 = !DILocation(line: 790, column: 23, scope: !1815, atomGroup: 29, atomRank: 1)
!1959 = distinct !DIAssignID()
!1960 = !DILocation(line: 791, column: 23, scope: !1815, atomGroup: 30, atomRank: 1)
!1961 = distinct !DIAssignID()
!1962 = !DILocation(line: 792, column: 23, scope: !1815, atomGroup: 31, atomRank: 1)
!1963 = distinct !DIAssignID()
!1964 = !DILocation(line: 793, column: 103, scope: !1815)
!1965 = !DILocation(line: 793, column: 17, scope: !1815)
!1966 = !DILocation(line: 794, column: 124, scope: !1814)
!1967 = !DILocation(line: 794, column: 136, scope: !1814)
!1968 = !DILocation(line: 794, column: 122, scope: !1814, atomGroup: 34, atomRank: 2)
!1969 = !DILocation(line: 794, column: 283, scope: !1814, atomGroup: 38, atomRank: 2)
!1970 = !DILocation(line: 794, column: 391, scope: !1814)
!1971 = !DILocation(line: 794, column: 356, scope: !1814, atomGroup: 40, atomRank: 1)
!1972 = distinct !DIAssignID()
!1973 = !DILocation(line: 794, column: 385, scope: !1814, atomGroup: 41, atomRank: 1)
!1974 = distinct !DIAssignID()
!1975 = !DILocation(line: 794, column: 468, scope: !1814)
!1976 = !DILocation(line: 784, column: 55, scope: !1816, atomGroup: 42, atomRank: 2)
!1977 = !DILocation(line: 784, column: 27, scope: !1816, atomGroup: 23, atomRank: 1)
!1978 = !DILocation(line: 784, column: 13, scope: !1817, atomGroup: 24, atomRank: 1)
!1979 = distinct !{!1979, !1980, !1981}
!1980 = !DILocation(line: 784, column: 13, scope: !1817)
!1981 = !DILocation(line: 795, column: 13, scope: !1817)
!1982 = !DILocation(line: 778, column: 33, scope: !1818, atomGroup: 44, atomRank: 2)
!1983 = !DILocation(line: 778, column: 23, scope: !1818, atomGroup: 15, atomRank: 1)
!1984 = !DILocation(line: 778, column: 9, scope: !1819, atomGroup: 16, atomRank: 1)
!1985 = distinct !{!1985, !1986, !1987}
!1986 = !DILocation(line: 778, column: 9, scope: !1819)
!1987 = !DILocation(line: 796, column: 9, scope: !1819)
!1988 = !DILocation(line: 758, column: 25, scope: !1820, atomGroup: 46, atomRank: 2)
!1989 = !DILocation(line: 758, column: 19, scope: !1820, atomGroup: 6, atomRank: 1)
!1990 = !DILocation(line: 758, column: 5, scope: !1777, atomGroup: 7, atomRank: 1)
!1991 = distinct !{!1991, !1992, !1993}
!1992 = !DILocation(line: 758, column: 5, scope: !1777)
!1993 = !DILocation(line: 797, column: 5, scope: !1777)
!1994 = !DILocation(line: 798, column: 1, scope: !1777)
!1995 = !DILocation(line: 798, column: 1, scope: !1777, atomGroup: 48, atomRank: 1)
!1996 = distinct !DISubprogram(name: "EftShotFx_SpawnAppearColumn", scope: !92, file: !92, line: 801, type: !1778, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1997, keyInstructions: true)
!1997 = !{!1998, !1999, !2000, !2008, !2009, !2010, !2011, !2012, !2013, !2014, !2015, !2016, !2017, !2018, !2019, !2020, !2021, !2022, !2023, !2024, !2025, !2026, !2027, !2028, !2029, !2030, !2038, !2039, !2040, !2041, !2042, !2043, !2044, !2045, !2046}
!1998 = !DILocalVariable(name: "objId", arg: 1, scope: !1996, file: !92, line: 801, type: !15)
!1999 = !DILocalVariable(name: "life", arg: 2, scope: !1996, file: !92, line: 801, type: !38)
!2000 = !DILocalVariable(name: "up", scope: !1996, file: !92, line: 802, type: !2001)
!2001 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftUUpC", file: !92, line: 200, baseType: !2002)
!2002 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftUUpC", file: !92, line: 198, size: 128, align: 128, elements: !2003)
!2003 = !{!2004, !2005, !2006, !2007}
!2004 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2002, file: !92, line: 199, baseType: !38, size: 32)
!2005 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2002, file: !92, line: 199, baseType: !38, size: 32, offset: 32)
!2006 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2002, file: !92, line: 199, baseType: !38, size: 32, offset: 64)
!2007 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2002, file: !92, line: 199, baseType: !38, size: 32, offset: 96)
!2008 = !DILocalVariable(name: "top", scope: !1996, file: !92, line: 803, type: !969)
!2009 = !DILocalVariable(name: "bottom", scope: !1996, file: !92, line: 804, type: !969)
!2010 = !DILocalVariable(name: "base", scope: !1996, file: !92, line: 805, type: !969)
!2011 = !DILocalVariable(name: "axis", scope: !1996, file: !92, line: 806, type: !969)
!2012 = !DILocalVariable(name: "pos", scope: !1996, file: !92, line: 807, type: !969)
!2013 = !DILocalVariable(name: "start", scope: !1996, file: !92, line: 808, type: !969)
!2014 = !DILocalVariable(name: "step", scope: !1996, file: !92, line: 809, type: !969)
!2015 = !DILocalVariable(name: "end", scope: !1996, file: !92, line: 810, type: !969)
!2016 = !DILocalVariable(name: "off", scope: !1996, file: !92, line: 811, type: !969)
!2017 = !DILocalVariable(name: "height", scope: !1996, file: !92, line: 812, type: !38)
!2018 = !DILocalVariable(name: "toward", scope: !1996, file: !92, line: 813, type: !38)
!2019 = !DILocalVariable(name: "growth", scope: !1996, file: !92, line: 814, type: !38)
!2020 = !DILocalVariable(name: "angStep", scope: !1996, file: !92, line: 815, type: !38)
!2021 = !DILocalVariable(name: "angBase", scope: !1996, file: !92, line: 816, type: !38)
!2022 = !DILocalVariable(name: "len", scope: !1996, file: !92, line: 817, type: !38)
!2023 = !DILocalVariable(name: "dist", scope: !1996, file: !92, line: 818, type: !38)
!2024 = !DILocalVariable(name: "radius", scope: !1996, file: !92, line: 819, type: !38)
!2025 = !DILocalVariable(name: "ang", scope: !1996, file: !92, line: 820, type: !38)
!2026 = !DILocalVariable(name: "i", scope: !1996, file: !92, line: 821, type: !88)
!2027 = !DILocalVariable(name: "steps", scope: !1996, file: !92, line: 822, type: !15)
!2028 = !DILocalVariable(name: "j", scope: !1996, file: !92, line: 823, type: !15)
!2029 = !DILocalVariable(name: "k", scope: !1996, file: !92, line: 824, type: !15)
!2030 = !DILocalVariable(name: "__r2l38", scope: !2031, file: !92, line: 872, type: !17)
!2031 = distinct !DILexicalBlock(scope: !2032, file: !92, line: 872, column: 18)
!2032 = distinct !DILexicalBlock(scope: !2033, file: !92, line: 862, column: 59)
!2033 = distinct !DILexicalBlock(scope: !2034, file: !92, line: 862, column: 13)
!2034 = distinct !DILexicalBlock(scope: !2035, file: !92, line: 856, column: 37)
!2035 = distinct !DILexicalBlock(scope: !2036, file: !92, line: 856, column: 9)
!2036 = distinct !DILexicalBlock(scope: !2037, file: !92, line: 836, column: 29)
!2037 = distinct !DILexicalBlock(scope: !1996, file: !92, line: 836, column: 5)
!2038 = !DILocalVariable(name: "__r2l39", scope: !2031, file: !92, line: 872, type: !38)
!2039 = !DILocalVariable(name: "__r2l40", scope: !2031, file: !92, line: 872, type: !17)
!2040 = !DILocalVariable(name: "__r2l41", scope: !2031, file: !92, line: 872, type: !32)
!2041 = !DILocalVariable(name: "__r2l42", scope: !2031, file: !92, line: 872, type: !32)
!2042 = !DILocalVariable(name: "__r2l43", scope: !2031, file: !92, line: 872, type: !38)
!2043 = !DILocalVariable(name: "__r2l44", scope: !2031, file: !92, line: 872, type: !32)
!2044 = !DILocalVariable(name: "__r2l45", scope: !2031, file: !92, line: 872, type: !38)
!2045 = !DILocalVariable(name: "__r2l46", scope: !2031, file: !92, line: 872, type: !969)
!2046 = !DILocalVariable(name: "__r2l47", scope: !2031, file: !92, line: 872, type: !969)
!2047 = distinct !DIAssignID()
!2048 = !DILocation(line: 0, scope: !1996)
!2049 = distinct !DIAssignID()
!2050 = distinct !DIAssignID()
!2051 = distinct !DIAssignID()
!2052 = distinct !DIAssignID()
!2053 = distinct !DIAssignID()
!2054 = distinct !DIAssignID()
!2055 = distinct !DIAssignID()
!2056 = distinct !DIAssignID()
!2057 = distinct !DIAssignID()
!2058 = distinct !DIAssignID()
!2059 = !DILocation(line: 0, scope: !2031)
!2060 = distinct !DIAssignID()
!2061 = !DILocation(line: 802, column: 5, scope: !1996)
!2062 = !DILocation(line: 802, column: 13, scope: !1996, atomGroup: 1, atomRank: 1)
!2063 = distinct !DIAssignID()
!2064 = !DILocation(line: 803, column: 5, scope: !1996)
!2065 = !DILocation(line: 804, column: 5, scope: !1996)
!2066 = !DILocation(line: 805, column: 5, scope: !1996)
!2067 = !DILocation(line: 806, column: 5, scope: !1996)
!2068 = !DILocation(line: 807, column: 5, scope: !1996)
!2069 = !DILocation(line: 808, column: 5, scope: !1996)
!2070 = !DILocation(line: 809, column: 5, scope: !1996)
!2071 = !DILocation(line: 810, column: 5, scope: !1996)
!2072 = !DILocation(line: 811, column: 5, scope: !1996)
!2073 = !DILocation(line: 826, column: 14, scope: !1996)
!2074 = !DILocation(line: 826, column: 42, scope: !1996, atomGroup: 2, atomRank: 2)
!2075 = !DILocation(line: 827, column: 5, scope: !1996)
!2076 = !DILocation(line: 828, column: 90, scope: !1996)
!2077 = !DILocation(line: 828, column: 5, scope: !1996)
!2078 = !DILocation(line: 829, column: 5, scope: !1996)
!2079 = !DILocation(line: 830, column: 94, scope: !1996)
!2080 = !DILocation(line: 830, column: 5, scope: !1996)
!2081 = !DILocation(line: 831, column: 5, scope: !1996)
!2082 = !DILocation(line: 832, column: 5, scope: !1996)
!2083 = !DILocation(line: 833, column: 5, scope: !1996)
!2084 = !DILocation(line: 834, column: 14, scope: !1996)
!2085 = !DILocation(line: 834, column: 42, scope: !1996)
!2086 = !DILocation(line: 834, column: 58, scope: !1996, atomGroup: 3, atomRank: 2)
!2087 = !DILocation(line: 835, column: 14, scope: !1996)
!2088 = !DILocation(line: 835, column: 42, scope: !1996)
!2089 = !DILocation(line: 835, column: 58, scope: !1996, atomGroup: 4, atomRank: 2)
!2090 = !DILocation(line: 836, column: 5, scope: !1996, atomGroup: 103, atomRank: 1)
!2091 = !DILocation(line: 837, column: 98, scope: !2036)
!2092 = !DILocation(line: 837, column: 116, scope: !2036)
!2093 = !DILocation(line: 837, column: 96, scope: !2036)
!2094 = !DILocation(line: 837, column: 9, scope: !2036)
!2095 = !DILocation(line: 838, column: 9, scope: !2036)
!2096 = !DILocation(line: 839, column: 9, scope: !2036)
!2097 = !DILocation(line: 840, column: 31, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2036, file: !92, line: 840, column: 13)
!2099 = !DILocation(line: 840, column: 34, scope: !2098, atomGroup: 8, atomRank: 2)
!2100 = !DILocation(line: 840, column: 34, scope: !2098, atomGroup: 8, atomRank: 1)
!2101 = !DILocation(line: 841, column: 100, scope: !2102)
!2102 = distinct !DILexicalBlock(scope: !2098, file: !92, line: 840, column: 45)
!2103 = !DILocation(line: 841, column: 13, scope: !2102)
!2104 = !DILocation(line: 842, column: 13, scope: !2102)
!2105 = !DILocation(line: 843, column: 13, scope: !2102)
!2106 = !DILocation(line: 844, column: 20, scope: !2102, atomGroup: 9, atomRank: 2)
!2107 = !DILocation(line: 845, column: 42, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !2102, file: !92, line: 845, column: 17)
!2109 = !DILocation(line: 845, column: 22, scope: !2108, atomGroup: 10, atomRank: 2)
!2110 = !DILocation(line: 845, column: 22, scope: !2108, atomGroup: 10, atomRank: 1)
!2111 = !DILocation(line: 846, column: 30, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2108, file: !92, line: 845, column: 51)
!2113 = !DILocation(line: 846, column: 58, scope: !2112, atomGroup: 11, atomRank: 3)
!2114 = !DILocation(line: 846, column: 25, scope: !2112, atomGroup: 11, atomRank: 2)
!2115 = !DILocation(line: 847, column: 113, scope: !2112)
!2116 = !DILocation(line: 847, column: 111, scope: !2112)
!2117 = !DILocation(line: 847, column: 17, scope: !2112)
!2118 = !DILocation(line: 856, column: 23, scope: !2035, atomGroup: 100, atomRank: 1)
!2119 = !DILocation(line: 856, column: 9, scope: !2036, atomGroup: 101, atomRank: 1)
!2120 = !DILocation(line: 0, scope: !2098)
!2121 = !DILocation(line: 857, column: 57, scope: !2034)
!2122 = !DILocation(line: 857, column: 39, scope: !2034)
!2123 = !DILocation(line: 857, column: 37, scope: !2034, atomGroup: 17, atomRank: 2)
!2124 = !DILocation(line: 858, column: 28, scope: !2034)
!2125 = !DILocation(line: 858, column: 23, scope: !2034)
!2126 = !DILocation(line: 858, column: 40, scope: !2034)
!2127 = !DILocation(line: 858, column: 54, scope: !2034, atomGroup: 18, atomRank: 2)
!2128 = !DILocation(line: 859, column: 27, scope: !2034)
!2129 = !DILocation(line: 859, column: 31, scope: !2034)
!2130 = !DILocation(line: 859, column: 40, scope: !2034)
!2131 = !DILocation(line: 859, column: 33, scope: !2034)
!2132 = !DILocation(line: 859, column: 29, scope: !2034, atomGroup: 19, atomRank: 2)
!2133 = !DILocation(line: 859, column: 19, scope: !2034, atomGroup: 19, atomRank: 1)
!2134 = distinct !DIAssignID()
!2135 = !DILocation(line: 860, column: 27, scope: !2034)
!2136 = !DILocation(line: 860, column: 40, scope: !2034)
!2137 = !DILocation(line: 860, column: 33, scope: !2034)
!2138 = !DILocation(line: 860, column: 29, scope: !2034, atomGroup: 20, atomRank: 2)
!2139 = !DILocation(line: 860, column: 19, scope: !2034, atomGroup: 20, atomRank: 1)
!2140 = distinct !DIAssignID()
!2141 = !DILocation(line: 861, column: 27, scope: !2034)
!2142 = !DILocation(line: 861, column: 40, scope: !2034)
!2143 = !DILocation(line: 861, column: 33, scope: !2034)
!2144 = !DILocation(line: 861, column: 29, scope: !2034, atomGroup: 21, atomRank: 2)
!2145 = !DILocation(line: 861, column: 19, scope: !2034, atomGroup: 21, atomRank: 1)
!2146 = distinct !DIAssignID()
!2147 = !DILocation(line: 862, column: 47, scope: !2033)
!2148 = !DILocation(line: 862, column: 27, scope: !2033, atomGroup: 98, atomRank: 1)
!2149 = !DILocation(line: 862, column: 13, scope: !2034, atomGroup: 99, atomRank: 1)
!2150 = !DILocation(line: 863, column: 29, scope: !2032)
!2151 = !DILocation(line: 863, column: 24, scope: !2032)
!2152 = !DILocation(line: 863, column: 41, scope: !2032)
!2153 = !DILocation(line: 863, column: 75, scope: !2032)
!2154 = !DILocation(line: 863, column: 55, scope: !2032)
!2155 = !DILocation(line: 863, column: 87, scope: !2032)
!2156 = !DILocation(line: 863, column: 115, scope: !2032)
!2157 = !DILocation(line: 863, column: 84, scope: !2032, atomGroup: 25, atomRank: 2)
!2158 = !DILocation(line: 864, column: 32, scope: !2032)
!2159 = !DILocation(line: 864, column: 27, scope: !2032)
!2160 = !DILocation(line: 864, column: 44, scope: !2032)
!2161 = !DILocation(line: 864, column: 58, scope: !2032)
!2162 = !DILocation(line: 864, column: 94, scope: !2032)
!2163 = !DILocation(line: 864, column: 74, scope: !2032)
!2164 = !DILocation(line: 865, column: 27, scope: !2032)
!2165 = !DILocation(line: 865, column: 55, scope: !2032)
!2166 = !DILocation(line: 864, column: 106, scope: !2032, atomGroup: 26, atomRank: 2)
!2167 = !DILocation(line: 866, column: 61, scope: !2032)
!2168 = !DILocation(line: 866, column: 59, scope: !2032)
!2169 = !DILocation(line: 866, column: 49, scope: !2032)
!2170 = !DILocation(line: 866, column: 23, scope: !2032, atomGroup: 27, atomRank: 2)
!2171 = !DILocation(line: 867, column: 25, scope: !2032, atomGroup: 28, atomRank: 2)
!2172 = !DILocation(line: 867, column: 23, scope: !2032, atomGroup: 28, atomRank: 1)
!2173 = distinct !DIAssignID()
!2174 = !DILocation(line: 868, column: 25, scope: !2032, atomGroup: 29, atomRank: 2)
!2175 = !DILocation(line: 868, column: 23, scope: !2032, atomGroup: 29, atomRank: 1)
!2176 = distinct !DIAssignID()
!2177 = !DILocation(line: 869, column: 23, scope: !2032, atomGroup: 30, atomRank: 1)
!2178 = distinct !DIAssignID()
!2179 = !DILocation(line: 870, column: 23, scope: !2032, atomGroup: 31, atomRank: 1)
!2180 = distinct !DIAssignID()
!2181 = !DILocation(line: 871, column: 103, scope: !2032)
!2182 = !DILocation(line: 871, column: 17, scope: !2032)
!2183 = !DILocation(line: 872, column: 124, scope: !2031)
!2184 = !DILocation(line: 872, column: 136, scope: !2031)
!2185 = !DILocation(line: 872, column: 122, scope: !2031, atomGroup: 34, atomRank: 2)
!2186 = !DILocation(line: 872, column: 283, scope: !2031, atomGroup: 38, atomRank: 2)
!2187 = !DILocation(line: 872, column: 391, scope: !2031)
!2188 = !DILocation(line: 872, column: 356, scope: !2031, atomGroup: 40, atomRank: 1)
!2189 = distinct !DIAssignID()
!2190 = !DILocation(line: 872, column: 385, scope: !2031, atomGroup: 41, atomRank: 1)
!2191 = distinct !DIAssignID()
!2192 = !DILocation(line: 872, column: 468, scope: !2031)
!2193 = !DILocation(line: 862, column: 55, scope: !2033, atomGroup: 42, atomRank: 2)
!2194 = !DILocation(line: 862, column: 27, scope: !2033, atomGroup: 23, atomRank: 1)
!2195 = !DILocation(line: 862, column: 13, scope: !2034, atomGroup: 24, atomRank: 1)
!2196 = distinct !{!2196, !2197, !2198}
!2197 = !DILocation(line: 862, column: 13, scope: !2034)
!2198 = !DILocation(line: 873, column: 13, scope: !2034)
!2199 = !DILocation(line: 856, column: 33, scope: !2035, atomGroup: 44, atomRank: 2)
!2200 = !DILocation(line: 856, column: 23, scope: !2035, atomGroup: 15, atomRank: 1)
!2201 = !DILocation(line: 856, column: 9, scope: !2036, atomGroup: 16, atomRank: 1)
!2202 = distinct !{!2202, !2203, !2204}
!2203 = !DILocation(line: 856, column: 9, scope: !2036)
!2204 = !DILocation(line: 874, column: 9, scope: !2036)
!2205 = !DILocation(line: 836, column: 25, scope: !2037, atomGroup: 46, atomRank: 2)
!2206 = !DILocation(line: 836, column: 19, scope: !2037, atomGroup: 6, atomRank: 1)
!2207 = !DILocation(line: 836, column: 5, scope: !1996, atomGroup: 7, atomRank: 1)
!2208 = distinct !{!2208, !2209, !2210}
!2209 = !DILocation(line: 836, column: 5, scope: !1996)
!2210 = !DILocation(line: 875, column: 5, scope: !1996)
!2211 = !DILocation(line: 876, column: 1, scope: !1996)
!2212 = !DILocation(line: 876, column: 1, scope: !1996, atomGroup: 48, atomRank: 1)
!2213 = !DISubprogram(name: "EftTexSet_Keep4", scope: !92, file: !92, line: 232, type: !2214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2214 = !DISubroutineType(types: !2215)
!2215 = !{null, !2216, !15, !15}
!2216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!2217 = !DISubprogram(name: "Vec4_Sub", scope: !92, file: !92, line: 219, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2218 = !DISubroutineType(types: !2219)
!2219 = !{null, !1101, !1101, !1101}
!2220 = !DISubprogram(name: "Vec3_Normalize", scope: !92, file: !92, line: 224, type: !1099, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2221 = !DISubprogram(name: "Vec4_Scale", scope: !92, file: !92, line: 220, type: !2222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2222 = !DISubroutineType(types: !2223)
!2223 = !{null, !1101, !1101, !38}
!2224 = !DISubprogram(name: "Vec4_Add", scope: !92, file: !92, line: 218, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2225 = !DISubprogram(name: "Mtx_MulVec4", scope: !92, file: !92, line: 225, type: !2226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2226 = !DISubroutineType(types: !2227)
!2227 = !{null, !1101, !869, !1101}
!2228 = !DISubprogram(name: "Vec3_Scale", scope: !92, file: !92, line: 221, type: !2222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2229 = !DISubprogram(name: "Vec3_Cross", scope: !92, file: !92, line: 223, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2230 = !DISubprogram(name: "Vec4_Set", scope: !92, file: !92, line: 216, type: !2231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2231 = !DISubroutineType(types: !2232)
!2232 = !{null, !1101, !38, !38, !38, !38}
!2233 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !92, file: !92, line: 231, type: !2234, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2234 = !DISubroutineType(types: !2235)
!2235 = !{null, !1379, !1101, !1101, !1101, !15}
!2236 = !DILocation(line: 0, scope: !1376)
!2237 = !DILocation(line: 0, scope: !1388)
!2238 = !DILocation(line: 881, column: 5, scope: !1376, atomGroup: 1, atomRank: 1)
!2239 = !DILocation(line: 883, column: 18, scope: !2240, atomGroup: 2, atomRank: 1)
!2240 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 883, column: 13)
!2241 = !DILocation(line: 886, column: 16, scope: !2242)
!2242 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 886, column: 13)
!2243 = !DILocation(line: 886, column: 18, scope: !2242, atomGroup: 4, atomRank: 1)
!2244 = !DILocation(line: 892, column: 16, scope: !2245)
!2245 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 892, column: 13)
!2246 = !DILocation(line: 892, column: 18, scope: !2245, atomGroup: 8, atomRank: 1)
!2247 = !DILocation(line: 900, column: 18, scope: !2248, atomGroup: 13, atomRank: 1)
!2248 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 900, column: 13)
!2249 = !DILocation(line: 903, column: 16, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 903, column: 13)
!2251 = !DILocation(line: 903, column: 18, scope: !2250, atomGroup: 15, atomRank: 1)
!2252 = !DILocation(line: 909, column: 16, scope: !2253)
!2253 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 909, column: 13)
!2254 = !DILocation(line: 909, column: 18, scope: !2253, atomGroup: 19, atomRank: 1)
!2255 = !DILocation(line: 917, column: 18, scope: !2256, atomGroup: 24, atomRank: 1)
!2256 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 917, column: 13)
!2257 = !DILocation(line: 920, column: 16, scope: !2258)
!2258 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 920, column: 13)
!2259 = !DILocation(line: 920, column: 18, scope: !2258, atomGroup: 26, atomRank: 1)
!2260 = !DILocation(line: 926, column: 16, scope: !2261)
!2261 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 926, column: 13)
!2262 = !DILocation(line: 926, column: 18, scope: !2261, atomGroup: 30, atomRank: 1)
!2263 = !DILocation(line: 934, column: 18, scope: !2264, atomGroup: 35, atomRank: 1)
!2264 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 934, column: 13)
!2265 = !DILocation(line: 937, column: 16, scope: !2266)
!2266 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 937, column: 13)
!2267 = !DILocation(line: 937, column: 18, scope: !2266, atomGroup: 37, atomRank: 1)
!2268 = !DILocation(line: 943, column: 16, scope: !2269)
!2269 = distinct !DILexicalBlock(scope: !1388, file: !92, line: 943, column: 13)
!2270 = !DILocation(line: 943, column: 18, scope: !2269, atomGroup: 41, atomRank: 1)
!2271 = !DILocation(line: 951, column: 18, scope: !1390, atomGroup: 46, atomRank: 1)
!2272 = !DILocation(line: 954, column: 16, scope: !1394)
!2273 = !DILocation(line: 954, column: 18, scope: !1394, atomGroup: 48, atomRank: 1)
!2274 = !DILocation(line: 960, column: 16, scope: !1397)
!2275 = !DILocation(line: 960, column: 18, scope: !1397, atomGroup: 52, atomRank: 1)
!2276 = !DILocation(line: 968, column: 5, scope: !1376, atomGroup: 57, atomRank: 1)
!2277 = !DILocation(line: 969, column: 1, scope: !1376, atomGroup: 58, atomRank: 1)
!2278 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !92, file: !92, line: 236, type: !2279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2279 = !DISubroutineType(types: !2280)
!2280 = !{!38, !15}
!2281 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !92, file: !92, line: 237, type: !2282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2282 = !DISubroutineType(types: !2283)
!2283 = !{null, !15, !15, !1101}
!2284 = !DISubprogram(name: "Vec3_Length", scope: !92, file: !92, line: 222, type: !2285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2285 = !DISubroutineType(types: !2286)
!2286 = !{!38, !1101}
!2287 = !DISubprogram(name: "Port_Rand", scope: !92, file: !92, line: 211, type: !451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2288 = !DISubprogram(name: "EftMath_WrapAngle", scope: !92, file: !92, line: 215, type: !2289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2289 = !DISubroutineType(types: !2290)
!2290 = !{!38, !38}
!2291 = !DISubprogram(name: "Mathf_SinFast", scope: !92, file: !92, line: 213, type: !2289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2292 = !DISubprogram(name: "Mathf_CosFast", scope: !92, file: !92, line: 214, type: !2289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
