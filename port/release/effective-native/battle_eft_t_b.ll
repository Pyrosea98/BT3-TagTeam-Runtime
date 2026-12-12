; ModuleID = '/src/port/build/gen/src/src/battle/eft_t_b.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_t_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftTVec = type { float, float, float, float }
%struct.EftTTex = type { i64, i64 }
%struct.EftStreak = type { %struct.EftTVec, float, float, float, float, float, float, float, float, i32, i32, [2 x i32] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftTIVec = type { i32, i32, i32, i32 }
%struct.EftTClipVtx = type { %struct.EftTVec, %struct.EftTVec, %struct.EftTVec }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftStreakArg = type { i32, i32, float, i32, i32, i32, float }

@gEftStreak = external local_unnamed_addr global i32, align 4
@__const.EftStreak_Draw.dir = private unnamed_addr constant %struct.EftTVec { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, align 16
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gEftStreakClass = external global [6 x i32], align 16
@gOtZ = external local_unnamed_addr global i32, align 4
@switch.table.EftStreak_Init = private unnamed_addr constant [4 x i32] [i32 512, i32 512, i32 256, i32 256], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreakMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !118 {
    #dbg_assign(i1 poison, !160, !DIExpression(), !210, ptr poison, !DIExpression(), !211)
    #dbg_value(ptr %0, !152, !DIExpression(), !212)
    #dbg_value(i32 0, !153, !DIExpression(), !212)
    #dbg_value(i64 4, !154, !DIExpression(), !213)
  %2 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !214
    #dbg_value(i32 %2, !156, !DIExpression(), !213)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 4) #9, !dbg !215
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !216
  store ptr addrspace(271) %4, ptr @gEftStreak, align 4, !dbg !217
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !218
    #dbg_value(i64 23248, !157, !DIExpression(), !219)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !220
    #dbg_value(i32 %5, !159, !DIExpression(), !219)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 23248) #9, !dbg !221
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !222
  %8 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !223
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !224
  %9 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !225
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !226
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !225
  %12 = tail call ptr @memset(ptr noundef %11, i32 noundef 0, i32 noundef 23248) #9, !dbg !227
    #dbg_assign(i1 poison, !160, !DIExpression(), !228, ptr poison, !DIExpression(), !211)
    #dbg_value(i64 0, !153, !DIExpression(), !212)
  %13 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 591) #9, !dbg !229
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !231
  %15 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !233
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 140, !dbg !234
  store ptr addrspace(271) %14, ptr addrspace(271) %17, align 4, !dbg !235
    #dbg_value(i64 1, !153, !DIExpression(), !212)
  %18 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 592) #9, !dbg !236
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !237
  %20 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !233
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 144, !dbg !232
  store ptr addrspace(271) %19, ptr addrspace(271) %22, align 4, !dbg !238
    #dbg_value(i64 2, !153, !DIExpression(), !212)
  %23 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 593) #9, !dbg !239
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !240
  %25 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !233
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 148, !dbg !232
  store ptr addrspace(271) %24, ptr addrspace(271) %27, align 4, !dbg !241
    #dbg_value(i64 3, !153, !DIExpression(), !212)
  %28 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 594) #9, !dbg !242
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !243
  %30 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !233
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 152, !dbg !232
  store ptr addrspace(271) %29, ptr addrspace(271) %32, align 4, !dbg !244
    #dbg_value(i64 4, !153, !DIExpression(), !212)
  %33 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 595) #9, !dbg !245
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !246
  %35 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !233
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 156, !dbg !232
  store ptr addrspace(271) %34, ptr addrspace(271) %37, align 4, !dbg !247
    #dbg_value(i64 5, !153, !DIExpression(), !212)
  %38 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 596) #9, !dbg !248
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !249
  %40 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !233
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 160, !dbg !232
  store ptr addrspace(271) %39, ptr addrspace(271) %42, align 4, !dbg !250
    #dbg_value(i64 6, !153, !DIExpression(), !212)
  %43 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 597) #9, !dbg !251
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !252
  %45 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !233
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 164, !dbg !232
  store ptr addrspace(271) %44, ptr addrspace(271) %47, align 4, !dbg !253
    #dbg_value(i64 7, !153, !DIExpression(), !212)
  %48 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 598) #9, !dbg !254
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !255
  %50 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !233
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 168, !dbg !232
  store ptr addrspace(271) %49, ptr addrspace(271) %52, align 4, !dbg !256
    #dbg_value(i64 8, !153, !DIExpression(), !212)
  %53 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 599) #9, !dbg !257
  %54 = addrspacecast ptr %53 to ptr addrspace(271), !dbg !258
  %55 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !233
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 172, !dbg !232
  store ptr addrspace(271) %54, ptr addrspace(271) %57, align 4, !dbg !259
    #dbg_value(i64 9, !153, !DIExpression(), !212)
  %58 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 600) #9, !dbg !260
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !261
  %60 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !232
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !233
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 176, !dbg !232
  store ptr addrspace(271) %59, ptr addrspace(271) %62, align 4, !dbg !262
    #dbg_value(i64 10, !153, !DIExpression(), !212)
  %63 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 590) #9, !dbg !263
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !264
  %65 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !265
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !266
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 180, !dbg !267
  store ptr addrspace(271) %64, ptr addrspace(271) %67, align 4, !dbg !268
  %68 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 589) #9, !dbg !269
    #dbg_value(ptr %68, !165, !DIExpression(), !270)
  %69 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !271
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !272
    #dbg_value(ptr addrspace(271) %70, !168, !DIExpression(), !270)
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !273
  tail call void @EftTexSet_Load8(ptr noundef %71, ptr noundef %68) #9, !dbg !274
  %72 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 3, i32 noundef 128) #9, !dbg !275
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !276
  %74 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !277
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !278
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 136, !dbg !279
  store ptr addrspace(271) %73, ptr addrspace(271) %76, align 8, !dbg !280
  ret void, !dbg !281
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !282 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !289 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !292 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !295 dso_local void @EftTexSet_Load8(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStreakMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !301 {
    #dbg_value(ptr %0, !303, !DIExpression(), !304)
  %2 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !305
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !306
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !307
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !308
  ret void, !dbg !309
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStreakMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !310 {
    #dbg_value(ptr %0, !312, !DIExpression(), !313)
  ret void, !dbg !314
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreakMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !315 {
    #dbg_value(ptr %0, !317, !DIExpression(), !329)
  %2 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !330
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !331
    #dbg_value(ptr addrspace(271) %3, !318, !DIExpression(), !332)
  %4 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !333
    #dbg_value(i32 %4, !320, !DIExpression(), !332)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !334
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #9, !dbg !335
  %6 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !336
    #dbg_value(ptr addrspace(271) %6, !321, !DIExpression(), !337)
  %7 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !338
    #dbg_value(i32 %7, !328, !DIExpression(), !337)
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !339
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #9, !dbg !340
  store ptr addrspace(271) null, ptr @gEftStreak, align 4, !dbg !341
  ret void, !dbg !342
}

; Function Attrs: noimplicitfloat
declare !dbg !343 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !346 {
    #dbg_value(ptr %0, !361, !DIExpression(), !393)
    #dbg_value(ptr %1, !362, !DIExpression(), !393)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !394
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !395
    #dbg_value(ptr addrspace(271) %4, !363, !DIExpression(), !393)
  %5 = load ptr addrspace(271), ptr %1, align 4, !dbg !396
    #dbg_value(ptr addrspace(271) %5, !391, !DIExpression(), !393)
  %6 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !397
  %7 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 128) #9, !dbg !398
  %8 = load ptr addrspace(271), ptr %1, align 4, !dbg !399
  store ptr addrspace(271) %8, ptr addrspace(271) %4, align 16, !dbg !400
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !401
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !402
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !403
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !404
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !405
  %13 = load i32, ptr %12, align 4, !dbg !406
  %14 = trunc i32 %13 to i8, !dbg !407
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 106, !dbg !408
  store i8 %14, ptr addrspace(271) %15, align 2, !dbg !409
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !410
  %17 = load i32, ptr %16, align 4, !dbg !411
  %18 = trunc i32 %17 to i8, !dbg !412
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 107, !dbg !413
  store i8 %18, ptr addrspace(271) %19, align 1, !dbg !414
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 105, !dbg !415
  store i8 2, ptr addrspace(271) %20, align 1, !dbg !416
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !417
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !418
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !419
  store float %22, ptr addrspace(271) %23, align 4, !dbg !420
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !421
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !422
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !423
  store float %25, ptr addrspace(271) %26, align 16, !dbg !424
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !425
  store float 1.000000e+00, ptr addrspace(271) %27, align 4, !dbg !426
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !427
  %29 = load float, ptr %28, align 4, !dbg !428
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !429
  store float %29, ptr addrspace(271) %30, align 16, !dbg !430
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !431
  store float 1.000000e+00, ptr addrspace(271) %31, align 4, !dbg !432
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !433
  %33 = load float, ptr %32, align 4, !dbg !433
  %34 = fmul float %33, 3.000000e+01, !dbg !434
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !435
  store float %34, ptr addrspace(271) %35, align 8, !dbg !436
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !437
  store ptr addrspace(271) null, ptr addrspace(271) %36, align 16, !dbg !438
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !439
  store ptr addrspace(271) null, ptr addrspace(271) %37, align 4, !dbg !440
  %38 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !441
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !442
    #dbg_value(ptr addrspace(271) %39, !392, !DIExpression(), !393)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !443
  %p32fix.1 = addrspacecast ptr addrspace(271) %40 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %39 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.1, ptr noundef align 16 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !444
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !445
  %42 = and i32 %13, 255, !dbg !446
  %43 = getelementptr inbounds nuw %struct.EftTTex, ptr addrspace(271) %39, i32 %42, !dbg !446
  %p32fix.3 = addrspacecast ptr addrspace(271) %41 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %43 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.3, ptr noundef align 8 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !447
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !448
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !449
  %46 = icmp ult i32 %45, 4, !dbg !450
  br i1 %46, label %47, label %55, !dbg !450

47:                                               ; preds = %2
  %48 = zext nneg i32 %45 to i64, !dbg !450
  %49 = getelementptr inbounds nuw i32, ptr @switch.table.EftStreak_Init, i64 %48, !dbg !450
  %50 = load i32, ptr %49, align 4, !dbg !450
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !451
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !451
  %53 = or i32 %52, %50, !dbg !451
  store i32 %53, ptr addrspace(271) %51, align 4, !dbg !451
  %54 = load i32, ptr addrspace(271) %44, align 4, !dbg !453
  br label %55, !dbg !453

55:                                               ; preds = %2, %47
  %56 = phi i32 [ %54, %47 ], [ %45, %2 ], !dbg !453
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !393
  switch i32 %56, label %61 [
    i32 1, label %59
    i32 3, label %59
  ], !dbg !454

59:                                               ; preds = %55, %55
  %60 = or i32 %58, 1024, !dbg !455
  br label %61, !dbg !457

61:                                               ; preds = %55, %59
  %62 = phi i32 [ %60, %59 ], [ %58, %55 ], !dbg !458
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !459
  %64 = or i32 %62, 2, !dbg !460
  store i32 %64, ptr addrspace(271) %63, align 4, !dbg !461
  ret void, !dbg !462
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Update(ptr noundef %0) #0 !dbg !463 {
    #dbg_value(ptr %0, !465, !DIExpression(), !479)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !480
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !481
    #dbg_value(ptr addrspace(271) %3, !466, !DIExpression(), !479)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !482
    #dbg_value(ptr addrspace(271) %4, !467, !DIExpression(), !479)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 107, !dbg !483
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !483
  %7 = zext i8 %6 to i32, !dbg !484
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 105, !dbg !485
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !485
  %10 = zext i8 %9 to i32, !dbg !486
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef %10) #9, !dbg !487
  %12 = icmp eq i32 %11, 0, !dbg !488
  br i1 %12, label %13, label %90, !dbg !489

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !490
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !490
  %16 = fcmp ult float %15, 0.000000e+00, !dbg !491
  br i1 %16, label %19, label %17, !dbg !492

17:                                               ; preds = %13
  %18 = fadd float %15, -1.000000e+00, !dbg !493
  store float %18, ptr addrspace(271) %14, align 4, !dbg !495
  br label %83, !dbg !496

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !497
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !498
  switch i32 %21, label %46 [
    i32 1, label %22
    i32 2, label %39
  ], !dbg !499

22:                                               ; preds = %19
  %23 = load i8, ptr addrspace(271) %5, align 1, !dbg !500
  %24 = zext i8 %23 to i32, !dbg !501
  %25 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %24) #9, !dbg !502
  %26 = icmp ne i32 %25, 0, !dbg !503
    #dbg_value(i1 %26, !468, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !504)
  %27 = load i8, ptr addrspace(271) %5, align 1, !dbg !505
  %28 = zext i8 %27 to i32, !dbg !507
  %29 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %28) #9, !dbg !508
  %30 = icmp sgt i32 %29, -1, !dbg !509
  br i1 %30, label %31, label %38, !dbg !510

31:                                               ; preds = %22
  %32 = load i8, ptr addrspace(271) %5, align 1, !dbg !511
  %33 = zext i8 %32 to i32, !dbg !514
  %34 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %33) #9, !dbg !515
  %35 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %34) #9, !dbg !516
  %36 = icmp ne i32 %35, 0, !dbg !517
  %37 = select i1 %36, i1 true, i1 %26, !dbg !518
    #dbg_value(i1 %37, !468, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !504)
  br i1 %37, label %42, label %46, !dbg !519

38:                                               ; preds = %22
    #dbg_value(i1 %26, !468, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !504)
  br i1 %26, label %42, label %46, !dbg !521

39:                                               ; preds = %19
  %40 = tail call i32 @EftCam_IsActive() #9, !dbg !522
  %41 = icmp eq i32 %40, 0, !dbg !524
  br i1 %41, label %46, label %42, !dbg !525

42:                                               ; preds = %39, %38, %31
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !526
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !526
  %45 = or i32 %44, 8, !dbg !526
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !526
  br label %46, !dbg !527

46:                                               ; preds = %42, %31, %38, %39, %19
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !527
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !527
  %49 = and i32 %48, 4, !dbg !529
  %50 = icmp eq i32 %49, 0, !dbg !530
  br i1 %50, label %51, label %56, !dbg !531

51:                                               ; preds = %46
  %52 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !532
  tail call void @EftStreak_SpawnAll(ptr noundef %52) #10, !dbg !534
  %53 = load i32, ptr addrspace(271) %47, align 4, !dbg !535
  %54 = and i32 %53, 4, !dbg !536
  %55 = icmp eq i32 %54, 0, !dbg !537
  br i1 %55, label %72, label %56, !dbg !538

56:                                               ; preds = %46, %51
  %57 = phi i32 [ %53, %51 ], [ %48, %46 ]
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !539
  %59 = load float, ptr addrspace(271) %58, align 16, !dbg !539
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !540
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !540
  %62 = fdiv float %59, %61, !dbg !541
    #dbg_value(float %62, !475, !DIExpression(), !542)
  %63 = fcmp olt float %62, 0.000000e+00, !dbg !543
  %64 = fcmp ogt float %62, 1.000000e+00, !dbg !545
  %65 = select i1 %64, float 1.000000e+00, float %62, !dbg !545
  %66 = select i1 %63, float 0.000000e+00, float %65, !dbg !545
    #dbg_value(float %66, !478, !DIExpression(), !542)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !546
  store float %66, ptr addrspace(271) %67, align 4, !dbg !547
  %68 = fadd float %59, -1.000000e+00, !dbg !548
  store float %68, ptr addrspace(271) %58, align 16, !dbg !549
  %69 = fcmp olt float %68, 0.000000e+00, !dbg !550
  br i1 %69, label %70, label %72, !dbg !552

70:                                               ; preds = %56
  %71 = or i32 %57, 8, !dbg !553
  store i32 %71, ptr addrspace(271) %47, align 4, !dbg !555
  br label %72, !dbg !556

72:                                               ; preds = %56, %70, %51
  %73 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !557
  tail call void @EftStreak_Step(ptr noundef %73) #10, !dbg !558
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !559
  %75 = load float, ptr addrspace(271) %74, align 8, !dbg !559
  %76 = fcmp ogt float %75, 0.000000e+00, !dbg !561
  br i1 %76, label %77, label %83, !dbg !562

77:                                               ; preds = %72
  %78 = fadd float %75, -1.000000e+00, !dbg !563
  store float %78, ptr addrspace(271) %74, align 8, !dbg !565
  %79 = fcmp olt float %78, 0.000000e+00, !dbg !566
  br i1 %79, label %80, label %83, !dbg !568

80:                                               ; preds = %77
  %81 = load i32, ptr addrspace(271) %47, align 4, !dbg !569
  %82 = or i32 %81, 4, !dbg !571
  store i32 %82, ptr addrspace(271) %47, align 4, !dbg !572
  br label %83, !dbg !573

83:                                               ; preds = %72, %80, %77, %17
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !574
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !574
  %86 = and i32 %85, 8, !dbg !576
  %87 = icmp eq i32 %86, 0, !dbg !577
  br i1 %87, label %90, label %88, !dbg !578

88:                                               ; preds = %83
  %89 = and i32 %85, -3, !dbg !579
  store i32 %89, ptr addrspace(271) %84, align 4, !dbg !581
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !582
  br label %90, !dbg !583

90:                                               ; preds = %83, %88, %1
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !584
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !584
  %93 = and i32 %92, 8, !dbg !586
  %94 = icmp eq i32 %93, 0, !dbg !587
  br i1 %94, label %95, label %112, !dbg !588

95:                                               ; preds = %90
    #dbg_value(ptr poison, !589, !DIExpression(), !599)
  %96 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !602
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !603
    #dbg_value(ptr addrspace(271) %97, !595, !DIExpression(), !599)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 132, !dbg !604
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !604
  %100 = and i32 %99, 1, !dbg !605
  %101 = icmp eq i32 %100, 0, !dbg !606
  br i1 %101, label %102, label %112, !dbg !607

102:                                              ; preds = %95
  %103 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !608
    #dbg_value(ptr %103, !589, !DIExpression(), !599)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 8, !dbg !609
  %105 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %104, i32 noundef 1, i32 noundef 0) #9, !dbg !610
    #dbg_value(i64 %105, !596, !DIExpression(), !611)
  %106 = getelementptr inbounds nuw i8, ptr %103, i64 24, !dbg !612
  %107 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %106) #9, !dbg !613
  %108 = shl i64 %107, 37, !dbg !614
  %109 = or i64 %108, %105, !dbg !615
    #dbg_value(i64 %109, !596, !DIExpression(), !611)
  store i64 %109, ptr addrspace(271) %97, align 16, !dbg !616
  %110 = load i32, ptr addrspace(271) %98, align 4, !dbg !617
  %111 = or i32 %110, 1, !dbg !618
  store i32 %111, ptr addrspace(271) %98, align 4, !dbg !619
  br label %112, !dbg !620

112:                                              ; preds = %102, %95, %90
  ret void, !dbg !621
}

; Function Attrs: noimplicitfloat
declare !dbg !622 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !625 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !629 dso_local i32 @EftCam_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_SpawnAll(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !630 {
    #dbg_value(ptr %0, !632, !DIExpression(), !639)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !640
    #dbg_value(ptr addrspace(271) %2, !633, !DIExpression(), !639)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !641
  %4 = load float, ptr addrspace(271) %3, align 4, !dbg !641
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 73, !dbg !642
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !642
  %7 = uitofp i8 %6 to float, !dbg !643
  %8 = fdiv float %4, %7, !dbg !644
    #dbg_value(float %8, !634, !DIExpression(), !639)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !645
  %10 = load i8, ptr %9, align 8, !dbg !645
  %11 = icmp ult i8 %10, %6, !dbg !646
  br i1 %11, label %12, label %68, !dbg !647

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 112
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 116
  br label %15, !dbg !648

15:                                               ; preds = %12, %63
  %16 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !649
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !660
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 23232, !dbg !661
  %19 = load i32, ptr addrspace(271) %18, align 16, !dbg !661
  %20 = icmp ugt i32 %19, 359, !dbg !662
  br i1 %20, label %21, label %26, !dbg !663

21:                                               ; preds = %15
  store i32 0, ptr addrspace(271) %18, align 16, !dbg !664
  %22 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !666
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !667
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 23232
  %25 = load i32, ptr addrspace(271) %24, align 16, !dbg !668
  br label %26, !dbg !669

26:                                               ; preds = %21, %15
  %27 = phi i32 [ %25, %21 ], [ %19, %15 ], !dbg !668
  %28 = phi ptr addrspace(271) [ %23, %21 ], [ %17, %15 ], !dbg !667
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 23232, !dbg !670
    #dbg_value(i32 %27, !656, !DIExpression(), !671)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 192
  br label %31, !dbg !672

31:                                               ; preds = %42, %26
  %32 = phi i32 [ %27, %26 ], [ %36, %42 ], !dbg !671
    #dbg_value(i32 %32, !656, !DIExpression(), !671)
  %33 = getelementptr inbounds nuw %struct.EftStreak, ptr addrspace(271) %30, i32 %32, !dbg !673
    #dbg_value(ptr addrspace(271) %33, !657, !DIExpression(), !674)
  %34 = add i32 %32, 1, !dbg !675
    #dbg_value(i32 %34, !656, !DIExpression(), !671)
  %35 = icmp ugt i32 %34, 359, !dbg !676
  %36 = select i1 %35, i32 0, i32 %34, !dbg !678
    #dbg_value(i32 %36, !656, !DIExpression(), !671)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !679
  %38 = load i32, ptr addrspace(271) %37, align 16, !dbg !679
  %39 = icmp eq i32 %38, 0, !dbg !681
  br i1 %39, label %40, label %42, !dbg !682

40:                                               ; preds = %31
  store i32 %36, ptr addrspace(271) %29, align 16, !dbg !683
  %41 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !685
  br label %44

42:                                               ; preds = %31
  %43 = icmp eq i32 %36, %27, !dbg !686
  br i1 %43, label %44, label %31, !dbg !687, !llvm.loop !688

44:                                               ; preds = %42, %40
  %45 = phi ptr [ %41, %40 ], [ null, %42 ], !dbg !671
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !690
    #dbg_value(ptr addrspace(271) %46, !635, !DIExpression(), !691)
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !692
  br i1 %47, label %68, label %48, !dbg !694

48:                                               ; preds = %44
  %49 = load float, ptr addrspace(271) %3, align 4, !dbg !695
  %50 = fmul float %49, 5.000000e-01, !dbg !696
  %51 = load i8, ptr %9, align 8, !dbg !697
  %52 = uitofp i8 %51 to float, !dbg !698
  %53 = fmul float %8, %52, !dbg !699
  %54 = fsub float %50, %53, !dbg !700
  tail call void @EftStreak_Roll(ptr noundef %45, ptr noundef nonnull %0, float noundef %54) #10, !dbg !701
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 52, !dbg !702
  store ptr addrspace(271) null, ptr addrspace(271) %55, align 4, !dbg !703
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 48, !dbg !704
  store i32 2, ptr addrspace(271) %56, align 16, !dbg !705
  %57 = load ptr addrspace(271), ptr %13, align 16, !dbg !706
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !708
  br i1 %58, label %59, label %60, !dbg !709

59:                                               ; preds = %48
  store ptr addrspace(271) %46, ptr %13, align 16, !dbg !710
  br label %63, !dbg !712

60:                                               ; preds = %48
  %61 = load ptr addrspace(271), ptr %14, align 4, !dbg !713
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 52, !dbg !715
  store ptr addrspace(271) %46, ptr addrspace(271) %62, align 4, !dbg !716
  br label %63

63:                                               ; preds = %59, %60
  store ptr addrspace(271) %46, ptr %14, align 4, !dbg !717
  %64 = load i8, ptr %9, align 8, !dbg !718
  %65 = add i8 %64, 1, !dbg !719
  store i8 %65, ptr %9, align 8, !dbg !720
  %66 = load i8, ptr addrspace(271) %5, align 1, !dbg !721
  %67 = icmp ult i8 %65, %66, !dbg !722
  br i1 %67, label %15, label %68, !dbg !723, !llvm.loop !724

68:                                               ; preds = %44, %63, %1
  ret void, !dbg !726
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Step(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !727 {
    #dbg_value(ptr %0, !729, !DIExpression(), !748)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !749
    #dbg_value(ptr addrspace(271) %2, !730, !DIExpression(), !748)
    #dbg_value(float 0.000000e+00, !733, !DIExpression(), !748)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !750
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !751
    #dbg_value(ptr addrspace(271) %4, !731, !DIExpression(), !748)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !752
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !752
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !753
  %8 = load float, ptr %7, align 4, !dbg !753
  %9 = fmul float %6, %8, !dbg !754
    #dbg_value(float %9, !736, !DIExpression(), !748)
    #dbg_value(float 1.000000e+00, !734, !DIExpression(), !748)
    #dbg_value(float 0x3FD9999980000000, !735, !DIExpression(), !748)
  %10 = fcmp olt float %9, 0.000000e+00, !dbg !755
  %11 = fcmp ogt float %9, 1.000000e+00, !dbg !757
  %12 = select i1 %11, float 1.000000e+00, float %9, !dbg !757
  %13 = select i1 %10, float 0.000000e+00, float %12, !dbg !757
    #dbg_value(float %13, !737, !DIExpression(), !748)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !758
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !758
  %16 = fmul float %15, %13, !dbg !759
  %17 = fmul float %16, 5.000000e-01, !dbg !760
    #dbg_value(float %17, !733, !DIExpression(), !748)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !761
  %19 = load ptr addrspace(271), ptr %18, align 16, !dbg !762
    #dbg_value(ptr addrspace(271) %19, !732, !DIExpression(), !748)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !763
  br i1 %20, label %102, label %21, !dbg !764

21:                                               ; preds = %1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 106
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 100
  %24 = fneg float %17
  br label %25, !dbg !764

25:                                               ; preds = %21, %97
  %26 = phi ptr addrspace(271) [ %19, %21 ], [ %100, %97 ]
  %27 = phi float [ 1.000000e+00, %21 ], [ %98, %97 ]
    #dbg_value(ptr addrspace(271) %26, !732, !DIExpression(), !748)
    #dbg_value(float %27, !734, !DIExpression(), !748)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 44, !dbg !765
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !765
  %30 = fcmp ogt float %29, 0.000000e+00, !dbg !767
  br i1 %30, label %31, label %33, !dbg !768

31:                                               ; preds = %25
  %32 = fadd float %29, -1.000000e+00, !dbg !769
  store float %32, ptr addrspace(271) %28, align 4, !dbg !771
  br label %97, !dbg !772

33:                                               ; preds = %25
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 28, !dbg !773
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !773
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !774
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !775
  %38 = fadd float %35, %37, !dbg !776
  store float %38, ptr addrspace(271) %36, align 8, !dbg !777
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !778
  %40 = load float, ptr addrspace(271) %39, align 8, !dbg !778
  %41 = fcmp ogt float %40, 0.000000e+00, !dbg !779
  br i1 %41, label %42, label %69, !dbg !780

42:                                               ; preds = %33
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 36, !dbg !781
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !781
  %45 = fdiv float %44, %40, !dbg !782
    #dbg_value(float %45, !738, !DIExpression(), !783)
  %46 = fcmp olt float %45, 0x3FD9999980000000, !dbg !784
  br i1 %46, label %47, label %53, !dbg !785

47:                                               ; preds = %42
  %48 = fdiv float %45, 0x3FD9999980000000, !dbg !786
    #dbg_value(float %48, !743, !DIExpression(), !787)
  %49 = fcmp olt float %48, 0.000000e+00, !dbg !788
  br i1 %49, label %61, label %50, !dbg !790

50:                                               ; preds = %47
    #dbg_value(float %48, !734, !DIExpression(), !748)
  %51 = fcmp ogt float %48, 1.000000e+00, !dbg !791
  br i1 %51, label %52, label %61, !dbg !794

52:                                               ; preds = %50
    #dbg_value(float 1.000000e+00, !734, !DIExpression(), !748)
  br label %61, !dbg !795

53:                                               ; preds = %42
  %54 = fadd float %45, 0xBFD9999980000000, !dbg !797
  %55 = fdiv float %54, 0x3FE3333340000000, !dbg !798
  %56 = fsub float 1.000000e+00, %55, !dbg !799
    #dbg_value(float %56, !746, !DIExpression(), !800)
  %57 = fcmp olt float %56, 0.000000e+00, !dbg !801
  br i1 %57, label %61, label %58, !dbg !803

58:                                               ; preds = %53
    #dbg_value(float 1.000000e+00, !734, !DIExpression(), !748)
  %59 = fcmp ogt float %56, 1.000000e+00, !dbg !804
  br i1 %59, label %61, label %60, !dbg !807

60:                                               ; preds = %58
    #dbg_value(float %56, !734, !DIExpression(), !748)
  br label %61, !dbg !808

61:                                               ; preds = %60, %58, %53, %52, %50, %47
  %62 = phi float [ 0.000000e+00, %47 ], [ %48, %50 ], [ 1.000000e+00, %52 ], [ %56, %60 ], [ 1.000000e+00, %58 ], [ 0.000000e+00, %53 ], !dbg !810
    #dbg_value(float %62, !734, !DIExpression(), !748)
  %63 = fadd float %44, 1.000000e+00, !dbg !811
  store float %63, ptr addrspace(271) %43, align 4, !dbg !812
  %64 = fcmp ugt float %40, %63, !dbg !813
  br i1 %64, label %69, label %65, !dbg !815

65:                                               ; preds = %61
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !816
  %67 = load i32, ptr addrspace(271) %66, align 16, !dbg !818
  %68 = or i32 %67, 128, !dbg !819
  store i32 %68, ptr addrspace(271) %66, align 16, !dbg !820
  br label %69, !dbg !821

69:                                               ; preds = %61, %65, %33
  %70 = phi float [ %27, %33 ], [ %62, %65 ], [ %62, %61 ], !dbg !748
    #dbg_value(float %70, !734, !DIExpression(), !748)
  %71 = load i8, ptr %22, align 2, !dbg !822
  %72 = zext i8 %71 to i32, !dbg !823
  %73 = getelementptr inbounds nuw %struct.EftTVec, ptr addrspace(271) %4, i32 %72, !dbg !823
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !824
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !824
  %76 = load float, ptr %23, align 4, !dbg !825
  %77 = fmul float %75, %76, !dbg !826
  %78 = fmul float %70, %77, !dbg !827
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !828
  store float %78, ptr addrspace(271) %79, align 4, !dbg !829
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 32, !dbg !830
  %81 = load float, ptr addrspace(271) %80, align 16, !dbg !830
  %82 = fcmp uge float %81, %17, !dbg !832
  %83 = fcmp ule float %81, %24
  %84 = or i1 %82, %83, !dbg !833
  %85 = fcmp ugt float %78, 0.000000e+00
  %86 = select i1 %84, i1 %85, i1 false, !dbg !833
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !834
  %88 = load i32, ptr addrspace(271) %87, align 16, !dbg !834
  %89 = and i32 %88, -17, !dbg !833
  %90 = select i1 %86, i32 16, i32 0, !dbg !833
  %91 = or disjoint i32 %89, %90, !dbg !833
  store i32 %91, ptr addrspace(271) %87, align 16, !dbg !834
  %92 = and i32 %88, 128, !dbg !835
  %93 = icmp eq i32 %92, 0, !dbg !837
  br i1 %93, label %97, label %94, !dbg !838

94:                                               ; preds = %69
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !839
  %96 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !840
  tail call void @EftStreak_Roll(ptr noundef %96, ptr noundef nonnull %0, float noundef %81) #10, !dbg !842
  store i32 2, ptr addrspace(271) %95, align 16, !dbg !843
  br label %97, !dbg !844

97:                                               ; preds = %69, %94, %31
  %98 = phi float [ %27, %31 ], [ %70, %94 ], [ %70, %69 ], !dbg !748
    #dbg_value(float %98, !734, !DIExpression(), !748)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 52, !dbg !845
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !846
    #dbg_value(ptr addrspace(271) %100, !732, !DIExpression(), !748)
  %101 = icmp eq ptr addrspace(271) %100, null, !dbg !847
  br i1 %101, label %102, label %25, !dbg !848, !llvm.loop !849

102:                                              ; preds = %97, %1
  ret void, !dbg !852
}

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_StepTexture(ptr noundef %0) local_unnamed_addr #0 !dbg !590 {
    #dbg_value(ptr %0, !589, !DIExpression(), !854)
  %2 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !855
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !856
    #dbg_value(ptr addrspace(271) %3, !595, !DIExpression(), !854)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !857
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !857
  %6 = and i32 %5, 1, !dbg !858
  %7 = icmp eq i32 %6, 0, !dbg !859
  br i1 %7, label %8, label %17, !dbg !860

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !861
  %10 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %9, i32 noundef 1, i32 noundef 0) #9, !dbg !862
    #dbg_value(i64 %10, !596, !DIExpression(), !863)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !864
  %12 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %11) #9, !dbg !865
  %13 = shl i64 %12, 37, !dbg !866
  %14 = or i64 %13, %10, !dbg !867
    #dbg_value(i64 %14, !596, !DIExpression(), !863)
  store i64 %14, ptr addrspace(271) %3, align 16, !dbg !868
  %15 = load i32, ptr addrspace(271) %4, align 4, !dbg !869
  %16 = or i32 %15, 1, !dbg !870
  store i32 %16, ptr addrspace(271) %4, align 4, !dbg !871
  br label %17, !dbg !872

17:                                               ; preds = %8, %1
  ret void, !dbg !873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStreak_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #5 !dbg !874 {
    #dbg_value(ptr %0, !876, !DIExpression(), !877)
  ret void, !dbg !878
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !879 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !924
    #dbg_assign(i1 poison, !885, !DIExpression(), !924, ptr %2, !DIExpression(), !925)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !926
    #dbg_assign(i1 poison, !892, !DIExpression(), !926, ptr %3, !DIExpression(), !925)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !927
    #dbg_assign(i1 poison, !893, !DIExpression(), !927, ptr %4, !DIExpression(), !925)
  %5 = alloca %struct.EftTVec, align 16, !DIAssignID !928
    #dbg_assign(i1 poison, !894, !DIExpression(), !928, ptr %5, !DIExpression(), !925)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !929
    #dbg_assign(i1 poison, !895, !DIExpression(), !929, ptr %6, !DIExpression(), !925)
  %7 = alloca %struct.EftTIVec, align 4, !DIAssignID !930
    #dbg_assign(i1 poison, !896, !DIExpression(), !930, ptr %7, !DIExpression(), !925)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !931
    #dbg_assign(i1 poison, !904, !DIExpression(), !931, ptr %8, !DIExpression(), !925)
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !932
    #dbg_assign(i1 poison, !906, !DIExpression(), !932, ptr %9, !DIExpression(), !933)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !934
    #dbg_assign(i1 poison, !909, !DIExpression(), !934, ptr %10, !DIExpression(), !933)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !935
    #dbg_assign(i1 poison, !910, !DIExpression(), !935, ptr %11, !DIExpression(), !933)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !936
    #dbg_assign(i1 poison, !911, !DIExpression(), !936, ptr %12, !DIExpression(), !933)
  %13 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !937
    #dbg_assign(i1 poison, !912, !DIExpression(), !937, ptr %13, !DIExpression(), !933)
  %14 = alloca %struct.Mtx44, align 4, !DIAssignID !938
    #dbg_assign(i1 poison, !914, !DIExpression(), !938, ptr %14, !DIExpression(), !933)
  %15 = alloca %struct.EftTVec, align 16
  %16 = alloca %struct.EftTVec, align 16
  %17 = alloca %struct.EftTVec, align 16
  %18 = alloca %struct.EftTVec, align 16
    #dbg_value(ptr %0, !881, !DIExpression(), !925)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !939
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !940
    #dbg_value(ptr addrspace(271) %20, !882, !DIExpression(), !925)
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 16, !dbg !941
    #dbg_value(ptr addrspace(271) %21, !883, !DIExpression(), !925)
  %22 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !942
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !943
    #dbg_value(ptr addrspace(271) %23, !884, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !944
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %2, i8 0, i64 64, i1 false), !dbg !945, !DIAssignID !946
    #dbg_assign(i8 0, !885, !DIExpression(), !946, ptr %2, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !947
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, i8 0, i64 16, i1 false), !dbg !948, !DIAssignID !949
    #dbg_assign(i8 0, !892, !DIExpression(), !949, ptr %3, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !950
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %4, i8 0, i64 64, i1 false), !dbg !951, !DIAssignID !952
    #dbg_assign(i8 0, !893, !DIExpression(), !952, ptr %4, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !953
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftStreak_Draw.dir, i64 16, i1 false), !dbg !954, !DIAssignID !955
    #dbg_assign(i1 poison, !894, !DIExpression(), !955, ptr %5, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !956
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %6, i8 0, i64 16, i1 false), !dbg !957, !DIAssignID !958
    #dbg_assign(i8 0, !895, !DIExpression(), !958, ptr %6, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !959
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %7, i8 0, i64 16, i1 false), !dbg !960, !DIAssignID !961
    #dbg_assign(i8 0, !896, !DIExpression(), !961, ptr %7, !DIExpression(), !925)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !962
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %8, i8 0, i64 16, i1 false), !dbg !963, !DIAssignID !964
    #dbg_assign(i8 0, !904, !DIExpression(), !964, ptr %8, !DIExpression(), !925)
    #dbg_value(float 0.000000e+00, !905, !DIExpression(), !925)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !965
  %24 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !966
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !967
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !968
  call void @Mtx_InverseRT(ptr noundef nonnull %4, ptr noundef %26) #9, !dbg !969
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !970
  call void @Vec4_Set(ptr noundef nonnull %27, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !971
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !972
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !973
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 108, !dbg !974
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !974
  %30 = and i32 %29, 2048, !dbg !976
  %31 = icmp eq i32 %30, 0, !dbg !977
  br i1 %31, label %32, label %53, !dbg !978

32:                                               ; preds = %1
  %33 = and i32 %29, 1024, !dbg !979
  %34 = icmp eq i32 %33, 0, !dbg !982
  br i1 %34, label %48, label %35, !dbg !983

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 107, !dbg !984
  %37 = load i8, ptr addrspace(271) %36, align 1, !dbg !984
  %38 = zext i8 %37 to i32, !dbg !986
  call void @BtlCharApi_GetNodePos(i32 noundef %38, i32 noundef 3, ptr noundef nonnull %3) #9, !dbg !987
  %39 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !988
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 544, !dbg !989
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !990
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef nonnull %3, ptr noundef %41) #9, !dbg !991
  %42 = call float @Vec3_Length(ptr noundef nonnull %8) #9, !dbg !992
    #dbg_value(float %42, !905, !DIExpression(), !925)
  %43 = load i8, ptr addrspace(271) %36, align 1, !dbg !993
  %44 = zext i8 %43 to i32, !dbg !994
  %45 = call float @BtlCharApi_GetHeight(i32 noundef %44) #9, !dbg !995
  %46 = fmul float %45, 5.000000e-01, !dbg !996
  %47 = fadd float %42, %46, !dbg !997
    #dbg_value(float %47, !905, !DIExpression(), !925)
  br label %48, !dbg !998

48:                                               ; preds = %32, %35
  %49 = phi float [ %47, %35 ], [ 3.000000e+01, %32 ], !dbg !999
    #dbg_value(float %49, !905, !DIExpression(), !925)
  %50 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1000
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 544, !dbg !1001
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1002
  call void @Vec3_ScaleAdd(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef %52, float noundef %49) #9, !dbg !1003
  br label %56, !dbg !1004

53:                                               ; preds = %1
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !1005
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1007
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %55) #9, !dbg !1008
  br label %56

56:                                               ; preds = %53, %48
  %57 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1009
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 320, !dbg !1010
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1011
  %60 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %7, ptr noundef %59, ptr noundef nonnull %6) #9, !dbg !1012
  %61 = load i32, ptr addrspace(271) %28, align 4, !dbg !1013
  %62 = and i32 %61, 512, !dbg !1015
  %63 = icmp eq i32 %62, 0, !dbg !1016
  br i1 %63, label %66, label %64, !dbg !1017

64:                                               ; preds = %56
  call void @Mtx_Mul(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !1018
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1020
  call void @Vec4_Copy(ptr noundef nonnull %65, ptr noundef nonnull %6) #9, !dbg !1021
  br label %84, !dbg !1022

66:                                               ; preds = %56
  %67 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1023
  %68 = load i32, ptr %67, align 4, !dbg !1023
  %69 = icmp slt i32 %68, 0, !dbg !1026
  br i1 %69, label %194, label %70, !dbg !1027

70:                                               ; preds = %66
  %71 = load i32, ptr %7, align 4, !dbg !1028
  %72 = add nsw i32 %71, -28672, !dbg !1029
  %73 = ashr i32 %72, 4, !dbg !1030
  %74 = sitofp i32 %73 to float, !dbg !1031
  %75 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1032
  store float %74, ptr %75, align 4, !dbg !1033, !DIAssignID !1034
    #dbg_assign(float %74, !885, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1034, ptr %75, !DIExpression(), !925)
  %76 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1035
  %77 = load i32, ptr %76, align 4, !dbg !1035
  %78 = add nsw i32 %77, -29184, !dbg !1036
  %79 = ashr i32 %78, 4, !dbg !1037
  %80 = sitofp i32 %79 to float, !dbg !1038
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1039
  store float %80, ptr %81, align 4, !dbg !1040, !DIAssignID !1041
    #dbg_assign(float %80, !885, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1041, ptr %81, !DIExpression(), !925)
  %82 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !1042
  store float 0.000000e+00, ptr %82, align 4, !dbg !1043, !DIAssignID !1044
    #dbg_assign(float 0.000000e+00, !885, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1044, ptr %82, !DIExpression(), !925)
  %83 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !1045
  store float 1.000000e+00, ptr %83, align 4, !dbg !1046, !DIAssignID !1047
    #dbg_assign(float 1.000000e+00, !885, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1047, ptr %83, !DIExpression(), !925)
  br label %84

84:                                               ; preds = %70, %64
  call void @Vu0Cur_Push() #9, !dbg !1048
  %85 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1049
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 320, !dbg !1050
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1051
  call void @Vu0Cur_LoadMtx(ptr noundef %87) #9, !dbg !1052
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1053
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %9, i8 0, i64 64, i1 false), !dbg !1054, !DIAssignID !1055
    #dbg_assign(i8 0, !906, !DIExpression(), !1055, ptr %9, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1056
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %10, i8 0, i64 64, i1 false), !dbg !1057, !DIAssignID !1058
    #dbg_assign(i8 0, !909, !DIExpression(), !1058, ptr %10, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1059
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %11, i8 0, i64 16, i1 false), !dbg !1060, !DIAssignID !1061
    #dbg_assign(i8 0, !910, !DIExpression(), !1061, ptr %11, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1062
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %12, i8 0, i64 16, i1 false), !dbg !1063, !DIAssignID !1064
    #dbg_assign(i8 0, !911, !DIExpression(), !1064, ptr %12, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !1065
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %13, i8 0, i64 32, i1 false), !dbg !1066, !DIAssignID !1067
    #dbg_assign(i8 0, !912, !DIExpression(), !1067, ptr %13, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !1068
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %14, i8 0, i64 64, i1 false), !dbg !1069, !DIAssignID !1070
    #dbg_assign(i8 0, !914, !DIExpression(), !1070, ptr %14, !DIExpression(), !933)
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef -5.000000e-01, float noundef -5.000000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1071
  %88 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1072
  call void @Vec4_Set(ptr noundef nonnull %88, float noundef -5.000000e-01, float noundef 5.000000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1073
  %89 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1074
  call void @Vec4_Set(ptr noundef nonnull %89, float noundef 5.000000e-01, float noundef -5.000000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1075
  %90 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1076
  call void @Vec4_Set(ptr noundef nonnull %90, float noundef 5.000000e-01, float noundef 5.000000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1077
  call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1078
  %91 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1079
  call void @Vec4_Set(ptr noundef nonnull %91, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1080
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 112, !dbg !1081
    #dbg_value(ptr addrspace(271) poison, !915, !DIExpression(), !933)
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !1082
  %94 = icmp eq ptr addrspace(271) %93, null, !dbg !1083
  br i1 %94, label %193, label %95, !dbg !1084

95:                                               ; preds = %84
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64
  %97 = addrspacecast ptr addrspace(271) %96 to ptr
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 80
  %99 = addrspacecast ptr %13 to ptr addrspace(271)
  %100 = addrspacecast ptr %91 to ptr addrspace(271)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 72
  %102 = addrspacecast ptr addrspace(271) %23 to ptr
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %104 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %105 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %106 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %107 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %108 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %109 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %110 = getelementptr inbounds nuw i8, ptr %9, i64 20
  %111 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %112 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %113 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %114 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %115 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %116 = getelementptr inbounds nuw i8, ptr %9, i64 36
  %117 = getelementptr inbounds nuw i8, ptr %10, i64 36
  %118 = getelementptr inbounds nuw i8, ptr %9, i64 40
  %119 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %120 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %121 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %122 = getelementptr inbounds nuw i8, ptr %9, i64 52
  %123 = getelementptr inbounds nuw i8, ptr %10, i64 52
  %124 = getelementptr inbounds nuw i8, ptr %9, i64 56
  %125 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %126 = getelementptr inbounds nuw i8, ptr %10, i64 60
  br label %127, !dbg !1084

127:                                              ; preds = %95, %189
  %128 = phi ptr addrspace(271) [ %93, %95 ], [ %191, %189 ]
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 48, !dbg !1085
  %130 = load i32, ptr addrspace(271) %129, align 16, !dbg !1085
  %131 = and i32 %130, 16, !dbg !1086
  %132 = icmp eq i32 %131, 0, !dbg !1087
  br i1 %132, label %189, label %133, !dbg !1088

133:                                              ; preds = %127
  call void @Mtx_StoreIdentity(ptr noundef nonnull %14) #9, !dbg !1089
  call void @Vec4_Set(ptr noundef %97, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1090
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 24, !dbg !1091
  %135 = load float, ptr addrspace(271) %134, align 8, !dbg !1091
  call void @Vec3_Scale(ptr noundef nonnull %11, ptr noundef %97, float noundef %135) #9, !dbg !1092
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 32, !dbg !1093
  %137 = load float, ptr addrspace(271) %136, align 16, !dbg !1093
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef %137, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !1094
  call void @Mtx_Translate(ptr noundef nonnull %14, ptr noundef nonnull %14, ptr noundef nonnull %12) #9, !dbg !1095
  call void @Mtx_Translate(ptr noundef nonnull %14, ptr noundef nonnull %14, ptr noundef nonnull %11) #9, !dbg !1096
  %138 = load float, ptr addrspace(271) %98, align 16, !dbg !1097
  call void @Mtx_RotateZ(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef %138) #9, !dbg !1098
    #dbg_value(i32 0, !916, !DIExpression(), !933)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 20
    #dbg_value(i64 0, !916, !DIExpression(), !933)
  %141 = load float, ptr %9, align 16, !dbg !1099
  %142 = load float, ptr addrspace(271) %139, align 16, !dbg !1102
  %143 = fmul float %141, %142, !dbg !1103
  store float %143, ptr %10, align 16, !dbg !1104
  %144 = load float, ptr %104, align 4, !dbg !1105
  %145 = load float, ptr addrspace(271) %140, align 4, !dbg !1106
  %146 = fmul float %144, %145, !dbg !1107
  store float %146, ptr %105, align 4, !dbg !1108
  %147 = load float, ptr %106, align 8, !dbg !1109
  store float %147, ptr %107, align 8, !dbg !1110
  store float 1.000000e+00, ptr %108, align 4, !dbg !1111
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %14, ptr noundef nonnull %10) #9, !dbg !1112
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %2, ptr noundef nonnull %10) #9, !dbg !1113
    #dbg_value(i64 1, !916, !DIExpression(), !933)
  %148 = load float, ptr %88, align 16, !dbg !1099
  %149 = load float, ptr addrspace(271) %139, align 16, !dbg !1102
  %150 = fmul float %148, %149, !dbg !1114
  store float %150, ptr %109, align 16, !dbg !1115
  %151 = load float, ptr %110, align 4, !dbg !1105
  %152 = load float, ptr addrspace(271) %140, align 4, !dbg !1106
  %153 = fmul float %151, %152, !dbg !1116
  store float %153, ptr %111, align 4, !dbg !1117
  %154 = load float, ptr %112, align 8, !dbg !1118
  store float %154, ptr %113, align 8, !dbg !1119
  store float 1.000000e+00, ptr %114, align 4, !dbg !1120
  call void @Mtx_MulVec4(ptr noundef nonnull %109, ptr noundef nonnull %14, ptr noundef nonnull %109) #9, !dbg !1112
  call void @Mtx_MulVec4(ptr noundef nonnull %109, ptr noundef nonnull %2, ptr noundef nonnull %109) #9, !dbg !1113
    #dbg_value(i64 2, !916, !DIExpression(), !933)
  %155 = load float, ptr %89, align 16, !dbg !1099
  %156 = load float, ptr addrspace(271) %139, align 16, !dbg !1102
  %157 = fmul float %155, %156, !dbg !1121
  store float %157, ptr %115, align 16, !dbg !1122
  %158 = load float, ptr %116, align 4, !dbg !1105
  %159 = load float, ptr addrspace(271) %140, align 4, !dbg !1106
  %160 = fmul float %158, %159, !dbg !1123
  store float %160, ptr %117, align 4, !dbg !1124
  %161 = load float, ptr %118, align 8, !dbg !1125
  store float %161, ptr %119, align 8, !dbg !1126
  store float 1.000000e+00, ptr %120, align 4, !dbg !1127
  call void @Mtx_MulVec4(ptr noundef nonnull %115, ptr noundef nonnull %14, ptr noundef nonnull %115) #9, !dbg !1112
  call void @Mtx_MulVec4(ptr noundef nonnull %115, ptr noundef nonnull %2, ptr noundef nonnull %115) #9, !dbg !1113
    #dbg_value(i64 3, !916, !DIExpression(), !933)
  %162 = load float, ptr %90, align 16, !dbg !1099
  %163 = load float, ptr addrspace(271) %139, align 16, !dbg !1102
  %164 = fmul float %162, %163, !dbg !1128
  store float %164, ptr %121, align 16, !dbg !1129
  %165 = load float, ptr %122, align 4, !dbg !1105
  %166 = load float, ptr addrspace(271) %140, align 4, !dbg !1106
  %167 = fmul float %165, %166, !dbg !1130
  store float %167, ptr %123, align 4, !dbg !1131
  %168 = load float, ptr %124, align 8, !dbg !1132
  store float %168, ptr %125, align 8, !dbg !1133
  store float 1.000000e+00, ptr %126, align 4, !dbg !1134
  call void @Mtx_MulVec4(ptr noundef nonnull %121, ptr noundef nonnull %14, ptr noundef nonnull %121) #9, !dbg !1112
  call void @Mtx_MulVec4(ptr noundef nonnull %121, ptr noundef nonnull %2, ptr noundef nonnull %121) #9, !dbg !1113
    #dbg_value(i64 4, !916, !DIExpression(), !933)
  %169 = load i32, ptr addrspace(271) %28, align 4, !dbg !1135
  %170 = and i32 %169, 512, !dbg !1136
  %171 = icmp eq i32 %170, 0, !dbg !1137
  br i1 %171, label %181, label %172, !dbg !1138

172:                                              ; preds = %133
    #dbg_value(i32 %169, !917, !DIExpression(DW_OP_constu, 1024, DW_OP_and, DW_OP_stack_value), !1139)
  %173 = lshr i32 %169, 10, !dbg !1140
  %174 = and i32 %173, 1, !dbg !1140
  %175 = xor i32 %174, 1, !dbg !1140
    #dbg_value(i32 %175, !917, !DIExpression(), !1139)
  %176 = and i32 %169, 2048, !dbg !1141
  %177 = icmp eq i32 %176, 0, !dbg !1143
  %178 = select i1 %177, i32 %175, i32 0, !dbg !1144
    #dbg_value(i32 %178, !917, !DIExpression(), !1139)
  %179 = load i8, ptr addrspace(271) %101, align 4, !dbg !1145
  %180 = zext i8 %179 to i32, !dbg !1146
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !1147
  %p32fix.5 = addrspacecast ptr addrspace(271) %99 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !1147
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !1147
  %p32fix.6 = addrspacecast ptr addrspace(271) %100 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !1147
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #11, !dbg !1147
  %p32fix.7 = addrspacecast ptr addrspace(271) %128 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !1147
  call void @EftStreak_DrawWorld(ptr noundef nonnull %10, ptr dead_on_return noundef nonnull %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17, i32 noundef %180, i32 noundef 0, i32 noundef %178, ptr noundef %102) #10, !dbg !1147
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !1147
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !1147
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #11, !dbg !1147
  br label %189, !dbg !1148

181:                                              ; preds = %133
  %182 = load i8, ptr addrspace(271) %101, align 4, !dbg !1149
  %183 = zext i8 %182 to i32, !dbg !1151
  %184 = and i32 %169, 1024, !dbg !1152
  %185 = icmp eq i32 %184, 0, !dbg !1153
  %186 = load i32, ptr %103, align 4, !dbg !1154
  %187 = select i1 %185, i32 16777215, i32 %186, !dbg !1154
  %188 = load i64, ptr addrspace(271) %23, align 16, !dbg !1155
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #11, !dbg !1156
  %p32fix.8 = addrspacecast ptr addrspace(271) %128 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %18, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, i64 16, i1 false), !dbg !1156
  call void @EftStreak_DrawScreen(ptr noundef nonnull %10, ptr dead_on_return noundef nonnull %18, i32 noundef %183, i32 noundef 4, i32 noundef %187, i64 noundef %188) #10, !dbg !1156
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #11, !dbg !1156
  br label %189

189:                                              ; preds = %127, %181, %172
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 52, !dbg !1157
    #dbg_value(ptr addrspace(271) poison, !915, !DIExpression(), !933)
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !1158
    #dbg_value(ptr addrspace(271) %191, !915, !DIExpression(), !933)
  %192 = icmp eq ptr addrspace(271) %191, null, !dbg !1159
  br i1 %192, label %193, label %127, !dbg !1160, !llvm.loop !1161

193:                                              ; preds = %189, %84
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1164
  call void @Vu0Cur_Pop() #9, !dbg !1165
  br label %194, !dbg !1166

194:                                              ; preds = %66, %193
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1166
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1166
  ret void, !dbg !1167
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1168 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1172 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1175 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1179 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1182 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1185 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1188 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1191 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1197 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1200 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local i32 @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1212 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_DrawWorld(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef readonly captures(none) %7) local_unnamed_addr #0 !dbg !1221 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1246
    #dbg_assign(i1 poison, !1234, !DIExpression(), !1246, ptr %9, !DIExpression(), !1247)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1248
    #dbg_assign(i1 poison, !1235, !DIExpression(), !1248, ptr %10, !DIExpression(), !1247)
  %11 = alloca [9 x %struct.EftTClipVtx], align 16, !DIAssignID !1249
    #dbg_assign(i1 poison, !1236, !DIExpression(), !1249, ptr %11, !DIExpression(), !1247)
    #dbg_value(ptr %0, !1226, !DIExpression(), !1247)
    #dbg_value(ptr %1, !1227, !DIExpression(DW_OP_deref), !1247)
    #dbg_value(ptr %2, !1228, !DIExpression(DW_OP_deref), !1247)
    #dbg_value(ptr %3, !1229, !DIExpression(DW_OP_deref), !1247)
    #dbg_value(i32 %4, !1230, !DIExpression(), !1247)
    #dbg_value(i32 %5, !1231, !DIExpression(), !1247)
    #dbg_value(i32 %6, !1232, !DIExpression(), !1247)
    #dbg_value(ptr %7, !1233, !DIExpression(), !1247)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1250
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1251
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1252
  %12 = load float, ptr %1, align 16, !dbg !1253
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1254
  %14 = load float, ptr %13, align 4, !dbg !1254
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %12, float noundef %14, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1255
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1256
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1257
  %17 = load float, ptr %16, align 8, !dbg !1257
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1258
  %19 = load float, ptr %18, align 4, !dbg !1258
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %17, float noundef %19, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1259
  %20 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1260
  %21 = load float, ptr %2, align 16, !dbg !1261
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1262
  %23 = load float, ptr %22, align 4, !dbg !1262
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %21, float noundef %23, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1263
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1264
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1265
  %26 = load float, ptr %25, align 8, !dbg !1265
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1266
  %28 = load float, ptr %27, align 4, !dbg !1266
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %26, float noundef %28, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1267
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %0) #9, !dbg !1268
  %29 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1269
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1270
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %30) #9, !dbg !1271
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1272
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1273
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %32) #9, !dbg !1274
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1275
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1276
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef nonnull %34) #9, !dbg !1277
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef %3) #9, !dbg !1278
  %35 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1279
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #9, !dbg !1280
  %36 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !1281
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #9, !dbg !1282
  %37 = sext i32 %5 to i64, !dbg !1283
  %38 = getelementptr inbounds %struct.EftTTex, ptr %7, i64 %37, !dbg !1283
  %39 = load i64, ptr %38, align 16, !dbg !1284
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %39, float noundef 2.000000e+00) #9, !dbg !1285
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #9, !dbg !1286
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #9, !dbg !1287
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %33, ptr noundef nonnull %24, ptr noundef %3) #9, !dbg !1288
  %40 = load i64, ptr %38, align 16, !dbg !1289
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %40, float noundef 2.000000e+00) #9, !dbg !1290
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1291
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1291
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1291
  ret void, !dbg !1292
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_DrawScreen(ptr noundef %0, ptr dead_on_return noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i64 noundef %5) local_unnamed_addr #0 !dbg !1293 {
  %7 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !1318
    #dbg_assign(i1 poison, !1303, !DIExpression(), !1318, ptr %7, !DIExpression(), !1319)
  %8 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1320
    #dbg_assign(i1 poison, !1304, !DIExpression(), !1320, ptr %8, !DIExpression(), !1319)
  %9 = alloca [4 x %struct.EftTIVec], align 16, !DIAssignID !1321
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1321, ptr %9, !DIExpression(), !1319)
  %10 = alloca %struct.EftTIVec, align 4, !DIAssignID !1322
    #dbg_assign(i1 poison, !1307, !DIExpression(), !1322, ptr %10, !DIExpression(), !1319)
    #dbg_value(ptr %0, !1297, !DIExpression(), !1319)
    #dbg_value(ptr %1, !1298, !DIExpression(DW_OP_deref), !1319)
    #dbg_value(i32 %2, !1299, !DIExpression(), !1319)
    #dbg_value(i32 %3, !1300, !DIExpression(), !1319)
    #dbg_value(i32 %4, !1301, !DIExpression(), !1319)
    #dbg_value(i64 %5, !1302, !DIExpression(), !1319)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1323
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %7, i8 0, i64 32, i1 false), !dbg !1324, !DIAssignID !1325
    #dbg_assign(i8 0, !1303, !DIExpression(), !1325, ptr %7, !DIExpression(), !1319)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1326
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %8, i8 0, i64 64, i1 false), !dbg !1327, !DIAssignID !1328
    #dbg_assign(i8 0, !1304, !DIExpression(), !1328, ptr %8, !DIExpression(), !1319)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1329
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %9, i8 0, i64 64, i1 false), !dbg !1330, !DIAssignID !1331
    #dbg_assign(i8 0, !1305, !DIExpression(), !1331, ptr %9, !DIExpression(), !1319)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1332
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %10, i8 0, i64 16, i1 false), !dbg !1333, !DIAssignID !1334
    #dbg_assign(i8 0, !1307, !DIExpression(), !1334, ptr %10, !DIExpression(), !1319)
    #dbg_value(float 0.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
    #dbg_value(float 0.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(float 0.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1319)
    #dbg_value(float 1.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1319)
    #dbg_value(float 1.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1319)
    #dbg_value(float 0.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1319)
    #dbg_value(float 1.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1319)
    #dbg_value(float 1.000000e+00, !1308, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1319)
    #dbg_value(float 0.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
    #dbg_value(float 0.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(float 0.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1319)
    #dbg_value(float 0.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1319)
    #dbg_value(float 0.000000e+00, !1310, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
    #dbg_value(float 0.000000e+00, !1310, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
  %11 = sitofp i32 %3 to float, !dbg !1335
    #dbg_value(float %11, !1312, !DIExpression(), !1319)
    #dbg_value(i32 0, !1313, !DIExpression(), !1319)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1336
    #dbg_value(ptr addrspace(271) poison, !1317, !DIExpression(), !1319)
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef %0, ptr noundef nonnull %12) #9, !dbg !1337
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1338
    #dbg_value(ptr addrspace(271) poison, !1316, !DIExpression(), !1319)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1339
    #dbg_value(ptr %14, !1297, !DIExpression(), !1319)
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1340
  call void @Vec3_Sub(ptr noundef nonnull %15, ptr noundef nonnull %13, ptr noundef nonnull %14) #9, !dbg !1341
  call void @Vec3_Div(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %11) #9, !dbg !1342
  call void @Vec3_Div(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %11) #9, !dbg !1343
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !1344
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %12) #9, !dbg !1345
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !1346
  call void @Vec4_Copy(ptr noundef nonnull %17, ptr noundef nonnull %14) #9, !dbg !1347
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 60, !dbg !1348
  store float 1.000000e+00, ptr %18, align 4, !dbg !1349, !DIAssignID !1350
    #dbg_assign(float 1.000000e+00, !1304, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1350, ptr %18, !DIExpression(), !1319)
  %19 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !1351
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 44, !dbg !1352
  store float 1.000000e+00, ptr %20, align 4, !dbg !1353, !DIAssignID !1354
    #dbg_assign(float 1.000000e+00, !1304, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1354, ptr %20, !DIExpression(), !1319)
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !1355
  store float 1.000000e+00, ptr %21, align 4, !dbg !1356, !DIAssignID !1357
    #dbg_assign(float 1.000000e+00, !1304, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1357, ptr %21, !DIExpression(), !1319)
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1358
  store float 1.000000e+00, ptr %22, align 4, !dbg !1359, !DIAssignID !1360
    #dbg_assign(float 1.000000e+00, !1304, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1360, ptr %22, !DIExpression(), !1319)
  call void @Vec4_ToInt(ptr noundef nonnull %10, ptr noundef %1) #9, !dbg !1361
    #dbg_value(float 1.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(float 1.000000e+00, !1309, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1319)
  %23 = fdiv float -1.000000e+00, %11, !dbg !1362
    #dbg_value(float %23, !1310, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
    #dbg_value(float %23, !1310, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
  %24 = icmp eq i32 %4, 16777215, !dbg !1363
  %25 = ashr i32 %4, 8, !dbg !1365
  %26 = select i1 %24, i32 0, i32 %25, !dbg !1365
    #dbg_value(i64 poison, !1315, !DIExpression(), !1319)
    #dbg_value(i32 %26, !1313, !DIExpression(), !1319)
  %27 = icmp sgt i32 %3, 0, !dbg !1366
  br i1 %27, label %28, label %201, !dbg !1368

28:                                               ; preds = %6
  %29 = and i32 %4, 16776960, !dbg !1365
  %30 = zext nneg i32 %29 to i64, !dbg !1365
  %31 = shl nuw nsw i64 %30, 32, !dbg !1365
  %32 = select i1 %24, i64 72057589742960640, i64 %31, !dbg !1365
    #dbg_value(i64 %32, !1315, !DIExpression(), !1319)
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %34 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 48
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %37 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %38 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %39 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 20
  %41 = getelementptr inbounds nuw i8, ptr %9, i64 36
  %42 = getelementptr inbounds nuw i8, ptr %9, i64 52
  %43 = icmp slt i32 %26, 0
  %44 = icmp samesign ugt i32 %26, 4095
  %45 = icmp sgt i32 %2, 1
  %46 = add nsw i32 %2, -2
  %47 = select i1 %45, i32 %46, i32 %2
  %48 = or disjoint i64 %32, -72057594037927936, !dbg !1369
  %49 = or disjoint i64 %32, -72057594037927936, !dbg !1369
  %50 = or disjoint i64 %32, -72057594037927936, !dbg !1369
  %51 = or disjoint i64 %32, -72057594037927936, !dbg !1369
  br label %52, !dbg !1369

52:                                               ; preds = %28, %193
  %53 = phi float [ %57, %193 ], [ 1.000000e+00, %28 ], !dbg !1319
  %54 = phi float [ %56, %193 ], [ 1.000000e+00, %28 ], !dbg !1319
  %55 = phi i32 [ %199, %193 ], [ %3, %28 ]
    #dbg_value(i32 %55, !1300, !DIExpression(), !1319)
    #dbg_value(float %54, !1309, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(float %53, !1309, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1319)
  call void @Vec3_Add(ptr noundef nonnull %8, ptr noundef nonnull %16, ptr noundef nonnull %7) #9, !dbg !1370
  call void @Vec3_Add(ptr noundef nonnull %19, ptr noundef nonnull %17, ptr noundef nonnull %15) #9, !dbg !1372
  %56 = fadd float %23, %54, !dbg !1373
    #dbg_value(float %56, !1309, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
  %57 = fadd float %23, %53, !dbg !1374
    #dbg_value(float %57, !1309, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1319)
  call void @Vec4_ToInt(ptr noundef nonnull %9, ptr noundef nonnull %8) #9, !dbg !1375
  call void @Vec4_ToInt(ptr noundef nonnull %33, ptr noundef nonnull %16) #9, !dbg !1376
  call void @Vec4_ToInt(ptr noundef nonnull %34, ptr noundef nonnull %19) #9, !dbg !1377
  call void @Vec4_ToInt(ptr noundef nonnull %35, ptr noundef nonnull %17) #9, !dbg !1378
  %58 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1379
    #dbg_value(ptr addrspace(271) %58, !1314, !DIExpression(), !1319)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 144, !dbg !1380
  store ptr addrspace(271) %59, ptr @gOtCur, align 4, !dbg !1381
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 32, !dbg !1382
  store i64 92, ptr addrspace(271) %60, align 8, !dbg !1383
  store i32 536870920, ptr addrspace(271) %58, align 8, !dbg !1384
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !1385
  store i32 268435456, ptr addrspace(271) %61, align 8, !dbg !1386
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !1387
  store i32 1342177288, ptr addrspace(271) %62, align 4, !dbg !1388
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !1389
  store i64 -2017612633061949439, ptr addrspace(271) %63, align 8, !dbg !1390
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 24, !dbg !1391
  store i64 18599481537995104, ptr addrspace(271) %64, align 8, !dbg !1392
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1393
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !1394
  %66 = load i32, ptr %10, align 4, !dbg !1395
  %67 = trunc i32 %66 to i8, !dbg !1396
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 48, !dbg !1397
  store i8 %67, ptr addrspace(271) %68, align 8, !dbg !1398
  %69 = load i32, ptr %36, align 4, !dbg !1399
  %70 = trunc i32 %69 to i8, !dbg !1400
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 49, !dbg !1401
  store i8 %70, ptr addrspace(271) %71, align 1, !dbg !1402
  %72 = load i32, ptr %37, align 4, !dbg !1403
  %73 = trunc i32 %72 to i8, !dbg !1404
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 50, !dbg !1405
  store i8 %73, ptr addrspace(271) %74, align 2, !dbg !1406
  %75 = load i32, ptr %38, align 4, !dbg !1407
  %76 = trunc i32 %75 to i8, !dbg !1408
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 51, !dbg !1409
  store i8 %76, ptr addrspace(271) %77, align 1, !dbg !1410
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 52, !dbg !1411
  store float 1.000000e+00, ptr addrspace(271) %78, align 4, !dbg !1412
  %79 = load i32, ptr %10, align 4, !dbg !1413
  %80 = trunc i32 %79 to i8, !dbg !1414
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 72, !dbg !1415
  store i8 %80, ptr addrspace(271) %81, align 8, !dbg !1416
  %82 = load i32, ptr %36, align 4, !dbg !1417
  %83 = trunc i32 %82 to i8, !dbg !1418
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 73, !dbg !1419
  store i8 %83, ptr addrspace(271) %84, align 1, !dbg !1420
  %85 = load i32, ptr %37, align 4, !dbg !1421
  %86 = trunc i32 %85 to i8, !dbg !1422
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 74, !dbg !1423
  store i8 %86, ptr addrspace(271) %87, align 2, !dbg !1424
  %88 = load i32, ptr %38, align 4, !dbg !1425
  %89 = trunc i32 %88 to i8, !dbg !1426
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 75, !dbg !1427
  store i8 %89, ptr addrspace(271) %90, align 1, !dbg !1428
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 76, !dbg !1429
  store float 1.000000e+00, ptr addrspace(271) %91, align 4, !dbg !1430
  %92 = load i32, ptr %10, align 4, !dbg !1431
  %93 = trunc i32 %92 to i8, !dbg !1432
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 96, !dbg !1433
  store i8 %93, ptr addrspace(271) %94, align 8, !dbg !1434
  %95 = load i32, ptr %36, align 4, !dbg !1435
  %96 = trunc i32 %95 to i8, !dbg !1436
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 97, !dbg !1437
  store i8 %96, ptr addrspace(271) %97, align 1, !dbg !1438
  %98 = load i32, ptr %37, align 4, !dbg !1439
  %99 = trunc i32 %98 to i8, !dbg !1440
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 98, !dbg !1441
  store i8 %99, ptr addrspace(271) %100, align 2, !dbg !1442
  %101 = load i32, ptr %38, align 4, !dbg !1443
  %102 = trunc i32 %101 to i8, !dbg !1444
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 99, !dbg !1445
  store i8 %102, ptr addrspace(271) %103, align 1, !dbg !1446
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 100, !dbg !1447
  store float 1.000000e+00, ptr addrspace(271) %104, align 4, !dbg !1448
  %105 = load i32, ptr %10, align 4, !dbg !1449
  %106 = trunc i32 %105 to i8, !dbg !1450
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 120, !dbg !1451
  store i8 %106, ptr addrspace(271) %107, align 8, !dbg !1452
  %108 = load i32, ptr %36, align 4, !dbg !1453
  %109 = trunc i32 %108 to i8, !dbg !1454
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 121, !dbg !1455
  store i8 %109, ptr addrspace(271) %110, align 1, !dbg !1456
  %111 = load i32, ptr %37, align 4, !dbg !1457
  %112 = trunc i32 %111 to i8, !dbg !1458
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 122, !dbg !1459
  store i8 %112, ptr addrspace(271) %113, align 2, !dbg !1460
  %114 = load i32, ptr %38, align 4, !dbg !1461
  %115 = trunc i32 %114 to i8, !dbg !1462
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 123, !dbg !1463
  store i8 %115, ptr addrspace(271) %116, align 1, !dbg !1464
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 124, !dbg !1465
  store float 1.000000e+00, ptr addrspace(271) %117, align 4, !dbg !1466
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 56, !dbg !1467
  store float 0.000000e+00, ptr addrspace(271) %118, align 8, !dbg !1468
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 60, !dbg !1469
  store float %56, ptr addrspace(271) %119, align 4, !dbg !1470
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 80, !dbg !1471
  store float 0.000000e+00, ptr addrspace(271) %120, align 8, !dbg !1472
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 84, !dbg !1473
  store float %54, ptr addrspace(271) %121, align 4, !dbg !1474
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 104, !dbg !1475
  store float 1.000000e+00, ptr addrspace(271) %122, align 8, !dbg !1476
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 108, !dbg !1477
  store float %57, ptr addrspace(271) %123, align 4, !dbg !1478
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 128, !dbg !1479
  store float 1.000000e+00, ptr addrspace(271) %124, align 8, !dbg !1480
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 132, !dbg !1481
  store float %53, ptr addrspace(271) %125, align 4, !dbg !1482
  %126 = load i32, ptr %9, align 16, !dbg !1483
  %127 = shl i32 %126, 4, !dbg !1484
  %128 = add i32 %127, 28672, !dbg !1485
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 64, !dbg !1486
  %130 = load i64, ptr addrspace(271) %129, align 8, !dbg !1487
  %131 = and i32 %128, 65520, !dbg !1487
  %132 = zext nneg i32 %131 to i64, !dbg !1487
  %133 = and i64 %130, -65536, !dbg !1487
  %134 = or disjoint i64 %133, %132, !dbg !1488
  store i64 %134, ptr addrspace(271) %129, align 8, !dbg !1489
  %135 = load i32, ptr %39, align 4, !dbg !1490
  %136 = shl i32 %135, 20, !dbg !1491
  %137 = add i32 %136, 1912602624, !dbg !1492
  %138 = or disjoint i32 %137, %131, !dbg !1493
  %139 = zext i32 %138 to i64, !dbg !1493
  %140 = or disjoint i64 %139, %48
  store i64 %140, ptr addrspace(271) %129, align 8, !dbg !1494
  %141 = load i32, ptr %33, align 16, !dbg !1495
  %142 = shl i32 %141, 4, !dbg !1496
  %143 = add i32 %142, 28672, !dbg !1497
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 88, !dbg !1498
  %145 = load i64, ptr addrspace(271) %144, align 8, !dbg !1499
  %146 = and i32 %143, 65520, !dbg !1499
  %147 = zext nneg i32 %146 to i64, !dbg !1499
  %148 = and i64 %145, -65536, !dbg !1499
  %149 = or disjoint i64 %148, %147, !dbg !1500
  store i64 %149, ptr addrspace(271) %144, align 8, !dbg !1501
  %150 = load i32, ptr %40, align 4, !dbg !1502
  %151 = shl i32 %150, 20, !dbg !1503
  %152 = add i32 %151, 1912602624, !dbg !1504
  %153 = or disjoint i32 %152, %146, !dbg !1505
  %154 = zext i32 %153 to i64, !dbg !1505
  %155 = or disjoint i64 %154, %49
  store i64 %155, ptr addrspace(271) %144, align 8, !dbg !1506
  %156 = load i32, ptr %34, align 16, !dbg !1507
  %157 = shl i32 %156, 4, !dbg !1508
  %158 = add i32 %157, 28672, !dbg !1509
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 112, !dbg !1510
  %160 = load i64, ptr addrspace(271) %159, align 8, !dbg !1511
  %161 = and i32 %158, 65520, !dbg !1511
  %162 = zext nneg i32 %161 to i64, !dbg !1511
  %163 = and i64 %160, -65536, !dbg !1511
  %164 = or disjoint i64 %163, %162, !dbg !1512
  store i64 %164, ptr addrspace(271) %159, align 8, !dbg !1513
  %165 = load i32, ptr %41, align 4, !dbg !1514
  %166 = shl i32 %165, 20, !dbg !1515
  %167 = add i32 %166, 1912602624, !dbg !1516
  %168 = or disjoint i32 %167, %161, !dbg !1517
  %169 = zext i32 %168 to i64, !dbg !1517
  %170 = or disjoint i64 %169, %50
  store i64 %170, ptr addrspace(271) %159, align 8, !dbg !1518
  %171 = load i32, ptr %35, align 16, !dbg !1519
  %172 = shl i32 %171, 4, !dbg !1520
  %173 = add i32 %172, 28672, !dbg !1521
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 136, !dbg !1522
  %175 = load i64, ptr addrspace(271) %174, align 8, !dbg !1523
  %176 = and i32 %173, 65520, !dbg !1523
  %177 = zext nneg i32 %176 to i64, !dbg !1523
  %178 = and i64 %175, -65536, !dbg !1523
  %179 = or disjoint i64 %178, %177, !dbg !1524
  store i64 %179, ptr addrspace(271) %174, align 8, !dbg !1525
  %180 = load i32, ptr %42, align 4, !dbg !1526
  %181 = shl i32 %180, 20, !dbg !1527
  %182 = add i32 %181, 1912602624, !dbg !1528
  %183 = or disjoint i32 %176, %182, !dbg !1529
  %184 = zext i32 %183 to i64, !dbg !1529
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 40, !dbg !1530
  store i64 %5, ptr addrspace(271) %185, align 8, !dbg !1531
  %186 = or disjoint i64 %184, %51
  store i64 %186, ptr addrspace(271) %174, align 8, !dbg !1532
    #dbg_value(ptr poison, !1533, !DIExpression(), !1548)
    #dbg_value(i32 %26, !1539, !DIExpression(), !1548)
    #dbg_value(i32 poison, !1540, !DIExpression(), !1548)
  %187 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1550
    #dbg_value(ptr addrspace(271) %195, !1541, !DIExpression(), !1548)
    #dbg_value(ptr addrspace(271) %195, !1541, !DIExpression(), !1548)
  br i1 %43, label %193, label %188, !dbg !1552

188:                                              ; preds = %52
  br i1 %44, label %189, label %191, !dbg !1553

189:                                              ; preds = %188
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 65520, !dbg !1555
  br label %193, !dbg !1557

191:                                              ; preds = %188
  %192 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %187, i32 %26, !dbg !1558
  br label %193

193:                                              ; preds = %52, %189, %191
  %194 = phi ptr addrspace(271) [ %190, %189 ], [ %192, %191 ], [ %187, %52 ]
    #dbg_value(i32 %47, !1540, !DIExpression(), !1548)
  %195 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %194, i32 %47, !dbg !1550
    #dbg_value(ptr addrspace(271) %195, !1541, !DIExpression(), !1548)
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 4, !dbg !1560
  %197 = load ptr addrspace(271), ptr addrspace(271) %196, align 4, !dbg !1560
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4, !dbg !1561
  store ptr addrspace(271) %58, ptr addrspace(271) %198, align 4, !dbg !1562
  store ptr addrspace(271) %58, ptr addrspace(271) %196, align 4, !dbg !1563
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %8) #9, !dbg !1564
  call void @Vec4_Copy(ptr noundef nonnull %17, ptr noundef nonnull %19) #9, !dbg !1565
    #dbg_value(float %56, !1309, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(float %57, !1309, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1319)
  %199 = add nsw i32 %55, -1, !dbg !1566
    #dbg_value(i32 %199, !1300, !DIExpression(), !1319)
  %200 = icmp eq i32 %199, 0, !dbg !1567
  br i1 %200, label %201, label %52, !dbg !1568, !llvm.loop !1569

201:                                              ; preds = %193, %6
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1571
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1571
  ret void, !dbg !1572
}

; Function Attrs: noimplicitfloat
declare !dbg !1573 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1574 {
    #dbg_value(ptr %0, !1576, !DIExpression(), !1578)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1579
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1580
    #dbg_value(ptr addrspace(271) %3, !1577, !DIExpression(), !1578)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !1581
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1582
  %6 = and i32 %5, -3, !dbg !1583
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !1584
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !1585
  ret void, !dbg !1586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1587 {
    #dbg_value(ptr %0, !1589, !DIExpression(), !1592)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1593
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1594
    #dbg_value(ptr addrspace(271) %3, !1590, !DIExpression(), !1592)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1595
    #dbg_value(ptr addrspace(271) poison, !1591, !DIExpression(), !1592)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1596
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1597
  br i1 %6, label %13, label %7, !dbg !1599

7:                                                ; preds = %1, %7
  %8 = phi ptr addrspace(271) [ %11, %7 ], [ %5, %1 ]
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1600
  store i32 0, ptr addrspace(271) %9, align 16, !dbg !1602
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !1603
    #dbg_value(ptr addrspace(271) poison, !1591, !DIExpression(), !1592)
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1604
    #dbg_value(ptr addrspace(271) %11, !1591, !DIExpression(), !1592)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1605
  br i1 %12, label %13, label %7, !dbg !1606, !llvm.loop !1607

13:                                               ; preds = %7, %1
  %14 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1610
  %15 = tail call ptr @memset(ptr noundef %14, i32 noundef 0, i32 noundef 128) #9, !dbg !1611
  ret void, !dbg !1612
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftStreak_Alloc() local_unnamed_addr #7 !dbg !651 {
  %1 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1613
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1614
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 23232, !dbg !1615
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !1615
  %5 = icmp ugt i32 %4, 359, !dbg !1616
  br i1 %5, label %6, label %11, !dbg !1617

6:                                                ; preds = %0
  store i32 0, ptr addrspace(271) %3, align 16, !dbg !1618
  %7 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1619
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1620
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 23232
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !1621
  br label %11, !dbg !1622

11:                                               ; preds = %6, %0
  %12 = phi i32 [ %10, %6 ], [ %4, %0 ], !dbg !1621
  %13 = phi ptr addrspace(271) [ %8, %6 ], [ %2, %0 ], !dbg !1620
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 23232, !dbg !1623
    #dbg_value(i32 %12, !656, !DIExpression(), !1624)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 192
  br label %16, !dbg !1625

16:                                               ; preds = %27, %11
  %17 = phi i32 [ %12, %11 ], [ %21, %27 ], !dbg !1624
    #dbg_value(i32 %17, !656, !DIExpression(), !1624)
  %18 = getelementptr inbounds nuw %struct.EftStreak, ptr addrspace(271) %15, i32 %17, !dbg !1626
    #dbg_value(ptr addrspace(271) %18, !657, !DIExpression(), !1627)
  %19 = add i32 %17, 1, !dbg !1628
    #dbg_value(i32 %19, !656, !DIExpression(), !1624)
  %20 = icmp ugt i32 %19, 359, !dbg !1629
  %21 = select i1 %20, i32 0, i32 %19, !dbg !1630
    #dbg_value(i32 %21, !656, !DIExpression(), !1624)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !1631
  %23 = load i32, ptr addrspace(271) %22, align 16, !dbg !1631
  %24 = icmp eq i32 %23, 0, !dbg !1632
  br i1 %24, label %25, label %27, !dbg !1633

25:                                               ; preds = %16
  store i32 %21, ptr addrspace(271) %14, align 16, !dbg !1634
  %26 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1635
  br label %29

27:                                               ; preds = %16
  %28 = icmp eq i32 %21, %12, !dbg !1636
  br i1 %28, label %29, label %16, !dbg !1637, !llvm.loop !1638

29:                                               ; preds = %27, %25
  %30 = phi ptr [ %26, %25 ], [ null, %27 ], !dbg !1624
  ret ptr %30, !dbg !1640
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_Roll(ptr noundef %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !1641 {
    #dbg_value(ptr %0, !1645, !DIExpression(), !1649)
    #dbg_value(ptr %1, !1646, !DIExpression(), !1649)
    #dbg_value(float %2, !1647, !DIExpression(), !1649)
  %4 = load ptr addrspace(271), ptr %1, align 16, !dbg !1650
    #dbg_value(ptr addrspace(271) %4, !1648, !DIExpression(), !1649)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1651
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1651
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 106, !dbg !1652
  %8 = load i8, ptr %7, align 2, !dbg !1652
  %9 = zext i8 %8 to i32, !dbg !1653
  %10 = getelementptr inbounds nuw %struct.EftTVec, ptr addrspace(271) %6, i32 %9, !dbg !1653
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1654
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %11) #9, !dbg !1655
  %12 = load float, ptr addrspace(271) %4, align 4, !dbg !1656
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1657
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !1657
  %15 = fadd float %12, %14, !dbg !1658
  %16 = tail call float @Rand_FloatRange(float noundef %12, float noundef %15) #9, !dbg !1659
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1660
  store float %16, ptr %17, align 16, !dbg !1661
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1662
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1662
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1663
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1663
  %22 = fadd float %19, %21, !dbg !1664
  %23 = tail call float @Rand_FloatRange(float noundef %19, float noundef %22) #9, !dbg !1665
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1666
  store float %23, ptr %24, align 4, !dbg !1667
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !1668
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1668
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !1669
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1669
  %29 = fadd float %26, %28, !dbg !1670
  %30 = tail call float @Rand_FloatRange(float noundef %26, float noundef %29) #9, !dbg !1671
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1672
  store float %30, ptr %31, align 8, !dbg !1673
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1674
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !1674
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !1675
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1675
  %36 = fadd float %33, %35, !dbg !1676
  %37 = tail call float @Rand_FloatRange(float noundef %33, float noundef %36) #9, !dbg !1677
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1678
  store float %37, ptr %38, align 4, !dbg !1679
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1680
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !1680
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1681
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1681
  %43 = fadd float %40, %42, !dbg !1682
  %44 = tail call float @Rand_FloatRange(float noundef %40, float noundef %43) #9, !dbg !1683
  %45 = fmul float %44, 3.000000e+01, !dbg !1684
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1685
  store float %45, ptr %46, align 8, !dbg !1686
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1687
  store float 0.000000e+00, ptr %47, align 4, !dbg !1688
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1689
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !1689
  %50 = tail call float @Rand_FloatRange(float noundef 0.000000e+00, float noundef %49) #9, !dbg !1690
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1691
  store float %50, ptr %51, align 4, !dbg !1692
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1693
  store float %2, ptr %52, align 16, !dbg !1694
  ret void, !dbg !1695
}

; Function Attrs: noimplicitfloat
declare !dbg !1696 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1699 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1703 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1706 dso_local void @Vec3_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1707 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1710 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1711 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1715 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftStreak_Start(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1718 {
  %5 = alloca %struct.EftStreakArg, align 4, !DIAssignID !1727
    #dbg_assign(i1 poison, !1726, !DIExpression(), !1727, ptr %5, !DIExpression(), !1728)
    #dbg_value(i32 %0, !1722, !DIExpression(), !1728)
    #dbg_value(i32 %1, !1723, !DIExpression(), !1728)
    #dbg_value(i32 %2, !1724, !DIExpression(), !1728)
    #dbg_value(float %3, !1725, !DIExpression(), !1728)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1729
  %6 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1730
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1732
  br i1 %7, label %36, label %8, !dbg !1733

8:                                                ; preds = %4
  %9 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1734
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1736
  br i1 %10, label %36, label %11, !dbg !1737

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 136, !dbg !1738
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !1738
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1740
  %15 = icmp sgt i32 %1, 9
  %16 = or i1 %15, %14, !dbg !1741
  br i1 %16, label %36, label %17, !dbg !1741

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 140, !dbg !1742
  %19 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %18, i32 %1, !dbg !1743
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1744
  store ptr addrspace(271) %20, ptr %5, align 4, !dbg !1745, !DIAssignID !1746
    #dbg_assign(ptr addrspace(271) %20, !1726, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1746, ptr %5, !DIExpression(), !1728)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 180, !dbg !1747
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1748
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1749
  store ptr addrspace(271) %22, ptr %23, align 4, !dbg !1750, !DIAssignID !1751
    #dbg_assign(ptr addrspace(271) %22, !1726, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1751, ptr %23, !DIExpression(), !1728)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !1752
  store i32 %0, ptr %24, align 4, !dbg !1753, !DIAssignID !1754
    #dbg_assign(i32 %0, !1726, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1754, ptr %24, !DIExpression(), !1728)
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1755
  store i32 %1, ptr %25, align 4, !dbg !1756, !DIAssignID !1757
    #dbg_assign(i32 %1, !1726, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1757, ptr %25, !DIExpression(), !1728)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1758
  store float %3, ptr %26, align 4, !dbg !1759, !DIAssignID !1760
    #dbg_assign(float %3, !1726, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1760, ptr %26, !DIExpression(), !1728)
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !1761
  store float 0.000000e+00, ptr %27, align 4, !dbg !1762, !DIAssignID !1763
    #dbg_assign(float 0.000000e+00, !1726, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1763, ptr %27, !DIExpression(), !1728)
  %28 = icmp slt i32 %2, 7, !dbg !1764
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !1766
  %30 = icmp eq i32 %2, 7, !dbg !1767
  %31 = select i1 %30, i32 1, i32 2, !dbg !1767
  %32 = and i32 %2, 255, !dbg !1767
  %33 = select i1 %28, i32 %32, i32 %31, !dbg !1767
  store i32 %33, ptr %29, align 4, !dbg !1766, !DIAssignID !1768
  %34 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1769
  %35 = call ptr @BtlTaskList_AddTail(ptr noundef %34, ptr noundef nonnull @gEftStreakClass, ptr noundef nonnull %5) #9, !dbg !1770
  br label %36, !dbg !1771

36:                                               ; preds = %11, %8, %4, %17
  %37 = phi ptr [ %35, %17 ], [ null, %4 ], [ null, %8 ], [ null, %11 ], !dbg !1728
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1772
  ret ptr %37, !dbg !1773
}

; Function Attrs: noimplicitfloat
declare !dbg !1774 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStreak_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #4 !dbg !1777 {
    #dbg_value(ptr %0, !1779, !DIExpression(), !1781)
  %2 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1782
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1784
  br i1 %3, label %25, label %4, !dbg !1785

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1786
  %6 = icmp ne ptr addrspace(271) %5, null, !dbg !1787
  %7 = icmp ne ptr %0, null
  %8 = and i1 %7, %6, !dbg !1788
  br i1 %8, label %9, label %25, !dbg !1788

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1789
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1789
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1792
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftStreak_Update to ptr addrspace(271)), !dbg !1793
  br i1 %13, label %14, label %25, !dbg !1794

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1795
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !1797
    #dbg_value(ptr addrspace(271) %16, !1780, !DIExpression(), !1781)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1798
  br i1 %17, label %25, label %18, !dbg !1800

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 108, !dbg !1801
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1801
  %21 = and i32 %20, 2, !dbg !1804
  %22 = icmp eq i32 %21, 0, !dbg !1805
  br i1 %22, label %25, label %23, !dbg !1806

23:                                               ; preds = %18
  %24 = or i32 %20, 4, !dbg !1807
  store i32 %24, ptr addrspace(271) %19, align 4, !dbg !1809
  br label %25, !dbg !1810

25:                                               ; preds = %9, %18, %23, %14, %4, %1
  ret void, !dbg !1811
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStreak_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !1812 {
    #dbg_value(ptr %0, !1816, !DIExpression(), !1819)
    #dbg_value(ptr %1, !1817, !DIExpression(DW_OP_deref), !1819)
  %3 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1820
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1822
  br i1 %4, label %29, label %5, !dbg !1823

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1824
  %7 = icmp ne ptr addrspace(271) %6, null, !dbg !1825
  %8 = icmp ne ptr %0, null
  %9 = and i1 %8, %7, !dbg !1826
  br i1 %9, label %10, label %29, !dbg !1826

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1827
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1827
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1830
  %14 = icmp eq ptr addrspace(271) %13, addrspacecast (ptr @EftStreak_Update to ptr addrspace(271)), !dbg !1831
  br i1 %14, label %15, label %29, !dbg !1832

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1833
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1835
    #dbg_value(ptr addrspace(271) %17, !1818, !DIExpression(), !1819)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1836
  br i1 %18, label %29, label %19, !dbg !1838

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 108, !dbg !1839
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1839
  %22 = and i32 %21, 2, !dbg !1842
  %23 = icmp eq i32 %22, 0, !dbg !1843
  br i1 %23, label %29, label %24, !dbg !1844

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !1845
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1847
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef %1) #9, !dbg !1848
  %27 = load i32, ptr addrspace(271) %20, align 4, !dbg !1849
  %28 = or i32 %27, 2048, !dbg !1850
  store i32 %28, ptr addrspace(271) %20, align 4, !dbg !1851
  br label %29, !dbg !1852

29:                                               ; preds = %10, %19, %24, %15, %5, %2
  ret void, !dbg !1853
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftStreak_SetCover(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #4 !dbg !1854 {
    #dbg_value(ptr %0, !1858, !DIExpression(), !1861)
    #dbg_value(float %1, !1859, !DIExpression(), !1861)
  %3 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1862
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1864
  br i1 %4, label %26, label %5, !dbg !1865

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1866
  %7 = icmp ne ptr addrspace(271) %6, null, !dbg !1867
  %8 = icmp ne ptr %0, null
  %9 = and i1 %8, %7, !dbg !1868
  br i1 %9, label %10, label %26, !dbg !1868

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1869
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1869
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1872
  %14 = icmp eq ptr addrspace(271) %13, addrspacecast (ptr @EftStreak_Update to ptr addrspace(271)), !dbg !1873
  br i1 %14, label %15, label %26, !dbg !1874

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1875
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1877
    #dbg_value(ptr addrspace(271) %17, !1860, !DIExpression(), !1861)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1878
  br i1 %18, label %26, label %19, !dbg !1880

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 108, !dbg !1881
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1881
  %22 = and i32 %21, 2, !dbg !1884
  %23 = icmp eq i32 %22, 0, !dbg !1885
  br i1 %23, label %26, label %24, !dbg !1886

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 84, !dbg !1887
  store float %1, ptr addrspace(271) %25, align 4, !dbg !1889
  br label %26, !dbg !1890

26:                                               ; preds = %10, %19, %24, %15, %5, %2
  ret void, !dbg !1891
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftStreak_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !1892 {
    #dbg_value(ptr %0, !1896, !DIExpression(), !1898)
  %2 = load ptr addrspace(271), ptr @gEftStreak, align 4, !dbg !1899
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1901
  br i1 %3, label %23, label %4, !dbg !1902

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1903
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1905
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !1906
  br i1 %8, label %23, label %9, !dbg !1906

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1907
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1907
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1909
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftStreak_Update to ptr addrspace(271)), !dbg !1910
  br i1 %13, label %14, label %23, !dbg !1911

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1912
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !1913
    #dbg_value(ptr addrspace(271) %16, !1897, !DIExpression(), !1898)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1914
  br i1 %17, label %23, label %18, !dbg !1916

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 108, !dbg !1917
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1917
  %21 = lshr i32 %20, 1, !dbg !1898
  %22 = and i32 %21, 1, !dbg !1898
  br label %23, !dbg !1898

23:                                               ; preds = %18, %14, %9, %4, %1
  %24 = phi i32 [ 0, %14 ], [ 0, %1 ], [ 0, %4 ], [ 0, %9 ], [ %22, %18 ], !dbg !1898
  ret i32 %24, !dbg !1919
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStreak_NopA() local_unnamed_addr #5 !dbg !1920 {
  ret void, !dbg !1921
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftStreak_NopB() local_unnamed_addr #5 !dbg !1922 {
  ret void, !dbg !1923
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!110, !111, !112, !113, !114, !115, !116}
!llvm.ident = !{!117}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_t_b.c", directory: "/src")
!2 = !{!3, !38, !46, !54, !9, !63, !94, !95, !97, !51}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreakDef", file: !5, line: 281, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_t.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreakDef", file: !5, line: 259, size: 608, elements: !7)
!7 = !{!8, !12, !13, !14, !15, !16, !17, !18, !24, !25, !26, !27, !28, !29, !30, !31, !32, !35, !36, !37}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "widthMin", scope: !6, file: !5, line: 260, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "widthRange", scope: !6, file: !5, line: 261, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "lengthMin", scope: !6, file: !5, line: 262, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "lengthRange", scope: !6, file: !5, line: 263, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMin", scope: !6, file: !5, line: 264, baseType: !9, size: 32, offset: 128)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !6, file: !5, line: 265, baseType: !9, size: 32, offset: 160)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "delayMax", scope: !6, file: !5, line: 266, baseType: !9, size: 32, offset: 192)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !6, file: !5, line: 267, baseType: !19, size: 32, offset: 224)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 32, elements: !22)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 4)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "startDelay", scope: !6, file: !5, line: 268, baseType: !9, size: 32, offset: 256)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFrames", scope: !6, file: !5, line: 269, baseType: !9, size: 32, offset: 288)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "posMin", scope: !6, file: !5, line: 270, baseType: !9, size: 32, offset: 320)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "posRange", scope: !6, file: !5, line: 271, baseType: !9, size: 32, offset: 352)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "speedMin", scope: !6, file: !5, line: 272, baseType: !9, size: 32, offset: 384)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "speedRange", scope: !6, file: !5, line: 273, baseType: !9, size: 32, offset: 416)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "spread", scope: !6, file: !5, line: 274, baseType: !9, size: 32, offset: 448)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "hole", scope: !6, file: !5, line: 275, baseType: !9, size: 32, offset: 480)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "endMode", scope: !6, file: !5, line: 276, baseType: !33, size: 32, offset: 512)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !34)
!34 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "space", scope: !6, file: !5, line: 277, baseType: !33, size: 32, offset: 544)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !6, file: !5, line: 279, baseType: !20, size: 8, offset: 576)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !6, file: !5, line: 280, baseType: !20, size: 8, offset: 584)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTVec", file: !5, line: 30, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTVec", file: !5, line: 25, size: 128, align: 128, elements: !41)
!41 = !{!42, !43, !44, !45}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !40, file: !5, line: 26, baseType: !9, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !40, file: !5, line: 27, baseType: !9, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !40, file: !5, line: 28, baseType: !9, size: 32, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !40, file: !5, line: 29, baseType: !9, size: 32, offset: 96)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTex", file: !5, line: 75, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTex", file: !5, line: 72, size: 128, elements: !49)
!49 = !{!50, !53}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !48, file: !5, line: 73, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !52)
!52 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !48, file: !5, line: 74, baseType: !51, size: 64, offset: 64)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !56, line: 13, baseType: !57)
!56 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !56, line: 8, size: 128, elements: !58)
!58 = !{!59, !60, !61, !62}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !57, file: !56, line: 9, baseType: !11, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !57, file: !56, line: 10, baseType: !11, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !57, file: !56, line: 11, baseType: !11, size: 32, offset: 64)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !57, file: !56, line: 12, baseType: !11, size: 32, offset: 96)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTQuadPkt", file: !5, line: 254, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTQuadPkt", file: !5, line: 244, size: 1152, elements: !66)
!66 = !{!67, !70, !71, !72, !73, !74, !75, !76, !77}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !65, file: !5, line: 245, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !69)
!69 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !65, file: !5, line: 246, baseType: !68, size: 32, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !65, file: !5, line: 247, baseType: !68, size: 32, offset: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !65, file: !5, line: 248, baseType: !68, size: 32, offset: 96)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !65, file: !5, line: 249, baseType: !51, size: 64, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !65, file: !5, line: 250, baseType: !51, size: 64, offset: 192)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !65, file: !5, line: 251, baseType: !51, size: 64, offset: 256)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !65, file: !5, line: 252, baseType: !51, size: 64, offset: 320)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !65, file: !5, line: 253, baseType: !78, size: 768, offset: 384)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 768, elements: !22)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTGsVtx", file: !5, line: 241, baseType: !80)
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTGsVtx", file: !5, line: 235, size: 192, elements: !81)
!81 = !{!82, !83, !84, !85, !86}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !80, file: !5, line: 236, baseType: !19, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !80, file: !5, line: 237, baseType: !9, size: 32, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !80, file: !5, line: 238, baseType: !9, size: 32, offset: 64)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !80, file: !5, line: 239, baseType: !9, size: 32, offset: 96)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !80, file: !5, line: 240, baseType: !87, size: 64, offset: 128)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTXyzf", file: !5, line: 233, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTXyzf", file: !5, line: 228, size: 64, elements: !89)
!89 = !{!90, !91, !92, !93}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !88, file: !5, line: 229, baseType: !51, size: 16, flags: DIFlagBitField, extraData: i64 0)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !88, file: !5, line: 230, baseType: !51, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !88, file: !5, line: 231, baseType: !51, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !88, file: !5, line: 232, baseType: !51, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !96)
!96 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !99, line: 24, baseType: !100)
!99 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !99, line: 19, size: 128, elements: !101)
!101 = !{!102, !103, !104, !106}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !100, file: !99, line: 20, baseType: !95, size: 16)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !100, file: !99, line: 21, baseType: !95, size: 16, offset: 16)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !100, file: !99, line: 22, baseType: !105, size: 32, offset: 32)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !100, file: !99, line: 23, baseType: !107, size: 64, offset: 64)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 64, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 2)
!110 = !{i32 7, !"Dwarf Version", i32 4}
!111 = !{i32 2, !"Debug Info Version", i32 3}
!112 = !{i32 1, !"wchar_size", i32 2}
!113 = !{i32 8, !"PIC Level", i32 2}
!114 = !{i32 7, !"uwtable", i32 2}
!115 = !{i32 1, !"MaxTLSAlign", i32 65536}
!116 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!117 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!118 = distinct !DISubprogram(name: "EftStreakMgr_Init", scope: !119, file: !119, line: 83, type: !120, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !151, keyInstructions: true)
!119 = !DIFile(filename: "port/build/gen/src/src/battle/eft_t_b.c", directory: "/src")
!120 = !DISubroutineType(types: !121)
!121 = !{null, !122}
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTask", file: !5, line: 45, baseType: !124)
!124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTask", file: !5, line: 35, size: 512, elements: !125)
!125 = !{!126, !127, !131, !135, !139, !145, !148, !149, !150}
!126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !124, file: !5, line: 36, baseType: !20, size: 8)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !124, file: !5, line: 37, baseType: !128, size: 56, offset: 8)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 56, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 7)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !124, file: !5, line: 38, baseType: !132, size: 128, offset: 64)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 16)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !124, file: !5, line: 39, baseType: !136, size: 96, offset: 192)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 12)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !124, file: !5, line: 40, baseType: !140, size: 32, offset: 288)
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTaskList", file: !5, line: 48, size: 64, elements: !142)
!142 = !{!143, !144}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !141, file: !5, line: 49, baseType: !33, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !141, file: !5, line: 50, baseType: !33, size: 32, offset: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !124, file: !5, line: 41, baseType: !146, size: 32, offset: 320)
!146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 32)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !124, file: !5, line: 42, baseType: !136, size: 96, offset: 352)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !124, file: !5, line: 43, baseType: !147, size: 32, offset: 448)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !124, file: !5, line: 44, baseType: !33, size: 32, offset: 480)
!151 = !{!152, !153, !154, !156, !157, !159, !160, !165, !168}
!152 = !DILocalVariable(name: "task", arg: 1, scope: !118, file: !119, line: 83, type: !122)
!153 = !DILocalVariable(name: "i", scope: !118, file: !119, line: 84, type: !33)
!154 = !DILocalVariable(name: "__r2l1", scope: !155, file: !119, line: 86, type: !52)
!155 = distinct !DILexicalBlock(scope: !118, file: !119, line: 86, column: 19)
!156 = !DILocalVariable(name: "__r2l2", scope: !155, file: !119, line: 86, type: !33)
!157 = !DILocalVariable(name: "__r2l3", scope: !158, file: !119, line: 88, type: !52)
!158 = distinct !DILexicalBlock(scope: !118, file: !119, line: 88, column: 24)
!159 = !DILocalVariable(name: "__r2l4", scope: !158, file: !119, line: 88, type: !33)
!160 = !DILocalVariable(name: "ids", scope: !161, file: !119, line: 91, type: !162)
!161 = distinct !DILexicalBlock(scope: !118, file: !119, line: 90, column: 5)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 320, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 10)
!165 = !DILocalVariable(name: "__r2l5", scope: !166, file: !119, line: 99, type: !167)
!166 = distinct !DILexicalBlock(scope: !118, file: !119, line: 99, column: 6)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!168 = !DILocalVariable(name: "__r2l6", scope: !166, file: !119, line: 99, type: !169)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 32)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreakMgr", file: !5, line: 363, baseType: !171)
!171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreakMgr", file: !5, line: 351, size: 185984, elements: !172)
!172 = !{!173, !177, !178, !179, !180, !182, !183, !185, !205, !206}
!173 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !171, file: !5, line: 352, baseType: !174, size: 1024)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 1024, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 8)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !171, file: !5, line: 354, baseType: !33, size: 32, offset: 1024)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !171, file: !5, line: 355, baseType: !33, size: 32, offset: 1056)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !171, file: !5, line: 356, baseType: !147, size: 32, offset: 1088)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !171, file: !5, line: 357, baseType: !181, size: 320, offset: 1120)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 320, elements: !163)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "colors", scope: !171, file: !5, line: 358, baseType: !38, size: 32, offset: 1440)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8", scope: !171, file: !5, line: 359, baseType: !184, size: 64, offset: 1472)
!184 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !108)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !171, file: !5, line: 360, baseType: !186, size: 184320, offset: 1536)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 184320, elements: !203)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreak", file: !5, line: 296, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreak", file: !5, line: 283, size: 512, elements: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !202}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !188, file: !5, line: 284, baseType: !39, size: 128, align: 128)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !188, file: !5, line: 285, baseType: !9, size: 32, offset: 128)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !188, file: !5, line: 286, baseType: !9, size: 32, offset: 160)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !188, file: !5, line: 287, baseType: !9, size: 32, offset: 192)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !188, file: !5, line: 288, baseType: !9, size: 32, offset: 224)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !188, file: !5, line: 289, baseType: !9, size: 32, offset: 256)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !188, file: !5, line: 290, baseType: !9, size: 32, offset: 288)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !188, file: !5, line: 291, baseType: !9, size: 32, offset: 320)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !188, file: !5, line: 292, baseType: !9, size: 32, offset: 352)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !188, file: !5, line: 293, baseType: !33, size: 32, offset: 384)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !188, file: !5, line: 294, baseType: !201, size: 32, offset: 416)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !188, file: !5, line: 295, baseType: !184, size: 64, offset: 448)
!203 = !{!204}
!204 = !DISubrange(count: 360)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !171, file: !5, line: 361, baseType: !68, size: 32, offset: 185856)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk5AC4", scope: !171, file: !5, line: 362, baseType: !207, size: 96, offset: 185888)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 3)
!210 = distinct !DIAssignID()
!211 = !DILocation(line: 0, scope: !161)
!212 = !DILocation(line: 0, scope: !118)
!213 = !DILocation(line: 0, scope: !155)
!214 = !DILocation(line: 86, column: 89, scope: !155, atomGroup: 4, atomRank: 2)
!215 = !DILocation(line: 86, column: 112, scope: !155, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 86, column: 18, scope: !118, atomGroup: 2, atomRank: 2)
!217 = !DILocation(line: 86, column: 16, scope: !118, atomGroup: 2, atomRank: 1)
!218 = !DILocation(line: 87, column: 21, scope: !118, atomGroup: 5, atomRank: 1)
!219 = !DILocation(line: 0, scope: !158)
!220 = !DILocation(line: 88, column: 93, scope: !158, atomGroup: 8, atomRank: 2)
!221 = !DILocation(line: 88, column: 116, scope: !158, atomGroup: 6, atomRank: 2)
!222 = !DILocation(line: 88, column: 23, scope: !118, atomGroup: 6, atomRank: 2)
!223 = !DILocation(line: 88, column: 5, scope: !118)
!224 = !DILocation(line: 88, column: 21, scope: !118, atomGroup: 6, atomRank: 1)
!225 = !DILocation(line: 89, column: 12, scope: !118)
!226 = !DILocation(line: 89, column: 24, scope: !118)
!227 = !DILocation(line: 89, column: 5, scope: !118)
!228 = distinct !DIAssignID()
!229 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 10, atomRank: 3)
!230 = distinct !DILexicalBlock(scope: !161, file: !119, line: 93, column: 12)
!231 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 10, atomRank: 2)
!232 = !DILocation(line: 94, column: 13, scope: !230)
!233 = !DILocation(line: 94, column: 25, scope: !230)
!234 = !DILocation(line: 94, column: 30, scope: !230)
!235 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 10, atomRank: 1)
!236 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 88, atomRank: 3)
!237 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 88, atomRank: 2)
!238 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 88, atomRank: 1)
!239 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 92, atomRank: 3)
!240 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 92, atomRank: 2)
!241 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 92, atomRank: 1)
!242 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 96, atomRank: 3)
!243 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 96, atomRank: 2)
!244 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 96, atomRank: 1)
!245 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 100, atomRank: 3)
!246 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 100, atomRank: 2)
!247 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 100, atomRank: 1)
!248 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 104, atomRank: 3)
!249 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 104, atomRank: 2)
!250 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 104, atomRank: 1)
!251 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 108, atomRank: 3)
!252 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 108, atomRank: 2)
!253 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 108, atomRank: 1)
!254 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 112, atomRank: 3)
!255 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 112, atomRank: 2)
!256 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 112, atomRank: 1)
!257 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 116, atomRank: 3)
!258 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 116, atomRank: 2)
!259 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 116, atomRank: 1)
!260 = !DILocation(line: 94, column: 71, scope: !230, atomGroup: 120, atomRank: 3)
!261 = !DILocation(line: 94, column: 39, scope: !230, atomGroup: 120, atomRank: 2)
!262 = !DILocation(line: 94, column: 37, scope: !230, atomGroup: 120, atomRank: 1)
!263 = !DILocation(line: 98, column: 58, scope: !118, atomGroup: 14, atomRank: 3)
!264 = !DILocation(line: 98, column: 31, scope: !118, atomGroup: 14, atomRank: 2)
!265 = !DILocation(line: 98, column: 5, scope: !118)
!266 = !DILocation(line: 98, column: 17, scope: !118)
!267 = !DILocation(line: 98, column: 22, scope: !118)
!268 = !DILocation(line: 98, column: 29, scope: !118, atomGroup: 14, atomRank: 1)
!269 = !DILocation(line: 99, column: 30, scope: !166, atomGroup: 15, atomRank: 2)
!270 = !DILocation(line: 0, scope: !166)
!271 = !DILocation(line: 99, column: 85, scope: !166)
!272 = !DILocation(line: 99, column: 97, scope: !166, atomGroup: 16, atomRank: 2)
!273 = !DILocation(line: 99, column: 119, scope: !166)
!274 = !DILocation(line: 99, column: 103, scope: !166)
!275 = !DILocation(line: 100, column: 29, scope: !118, atomGroup: 17, atomRank: 3)
!276 = !DILocation(line: 100, column: 29, scope: !118, atomGroup: 17, atomRank: 2)
!277 = !DILocation(line: 100, column: 5, scope: !118)
!278 = !DILocation(line: 100, column: 17, scope: !118)
!279 = !DILocation(line: 100, column: 22, scope: !118)
!280 = !DILocation(line: 100, column: 27, scope: !118, atomGroup: 17, atomRank: 1)
!281 = !DILocation(line: 101, column: 1, scope: !118, atomGroup: 18, atomRank: 1)
!282 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !119, file: !119, line: 47, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!283 = !DISubroutineType(types: !284)
!284 = !{!33}
!285 = !DISubprogram(name: "BtlPool_Alloc", scope: !119, file: !119, line: 48, type: !286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = !DISubroutineType(types: !287)
!287 = !{!288, !33, !33}
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!289 = !DISubprogram(name: "memset", scope: !119, file: !119, line: 22, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!290 = !DISubroutineType(types: !291)
!291 = !{!288, !288, !33, !68}
!292 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !119, file: !119, line: 50, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!293 = !DISubroutineType(types: !294)
!294 = !{!167, !33}
!295 = !DISubprogram(name: "EftTexSet_Load8", scope: !119, file: !119, line: 57, type: !296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!296 = !DISubroutineType(types: !297)
!297 = !{null, !288, !167}
!298 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !119, file: !119, line: 52, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubroutineType(types: !300)
!300 = !{!288, !122, !33, !33}
!301 = distinct !DISubprogram(name: "EftStreakMgr_Update", scope: !119, file: !119, line: 104, type: !120, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !302, keyInstructions: true)
!302 = !{!303}
!303 = !DILocalVariable(name: "task", arg: 1, scope: !301, file: !119, line: 104, type: !122)
!304 = !DILocation(line: 0, scope: !301)
!305 = !DILocation(line: 105, column: 5, scope: !301)
!306 = !DILocation(line: 105, column: 17, scope: !301)
!307 = !DILocation(line: 105, column: 22, scope: !301)
!308 = !DILocation(line: 105, column: 28, scope: !301, atomGroup: 1, atomRank: 1)
!309 = !DILocation(line: 106, column: 1, scope: !301, atomGroup: 2, atomRank: 1)
!310 = distinct !DISubprogram(name: "EftStreakMgr_Reset", scope: !119, file: !119, line: 109, type: !120, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !311, keyInstructions: true)
!311 = !{!312}
!312 = !DILocalVariable(name: "task", arg: 1, scope: !310, file: !119, line: 109, type: !122)
!313 = !DILocation(line: 0, scope: !310)
!314 = !DILocation(line: 110, column: 1, scope: !310, atomGroup: 1, atomRank: 1)
!315 = distinct !DISubprogram(name: "EftStreakMgr_Term", scope: !119, file: !119, line: 113, type: !120, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !316, keyInstructions: true)
!316 = !{!317, !318, !320, !321, !328}
!317 = !DILocalVariable(name: "task", arg: 1, scope: !315, file: !119, line: 113, type: !122)
!318 = !DILocalVariable(name: "__r2l7", scope: !319, file: !119, line: 114, type: !169)
!319 = distinct !DILexicalBlock(scope: !315, file: !119, line: 114, column: 6)
!320 = !DILocalVariable(name: "__r2l8", scope: !319, file: !119, line: 114, type: !33)
!321 = !DILocalVariable(name: "__r2l9", scope: !322, file: !119, line: 115, type: !323)
!322 = distinct !DILexicalBlock(scope: !315, file: !119, line: 115, column: 6)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 32)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreakRoot", file: !5, line: 368, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreakRoot", file: !5, line: 366, size: 32, elements: !326)
!326 = !{!327}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "mgr", scope: !325, file: !5, line: 367, baseType: !169, size: 32)
!328 = !DILocalVariable(name: "__r2l10", scope: !322, file: !119, line: 115, type: !33)
!329 = !DILocation(line: 0, scope: !315)
!330 = !DILocation(line: 114, column: 30, scope: !319)
!331 = !DILocation(line: 114, column: 42, scope: !319, atomGroup: 1, atomRank: 2)
!332 = !DILocation(line: 0, scope: !319)
!333 = !DILocation(line: 114, column: 70, scope: !319, atomGroup: 2, atomRank: 2)
!334 = !DILocation(line: 114, column: 114, scope: !319)
!335 = !DILocation(line: 114, column: 93, scope: !319)
!336 = !DILocation(line: 115, column: 30, scope: !322, atomGroup: 3, atomRank: 2)
!337 = !DILocation(line: 0, scope: !322)
!338 = !DILocation(line: 115, column: 66, scope: !322, atomGroup: 4, atomRank: 2)
!339 = !DILocation(line: 115, column: 111, scope: !322)
!340 = !DILocation(line: 115, column: 89, scope: !322)
!341 = !DILocation(line: 116, column: 16, scope: !315, atomGroup: 5, atomRank: 1)
!342 = !DILocation(line: 117, column: 1, scope: !315, atomGroup: 6, atomRank: 1)
!343 = !DISubprogram(name: "BtlPool_Free", scope: !119, file: !119, line: 49, type: !344, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!344 = !DISubroutineType(types: !345)
!345 = !{null, !33, !288}
!346 = distinct !DISubprogram(name: "EftStreak_Init", scope: !119, file: !119, line: 120, type: !347, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !360, keyInstructions: true)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !122, !349}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !350, size: 64)
!350 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreakArg", file: !5, line: 323, baseType: !351)
!351 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreakArg", file: !5, line: 315, size: 224, elements: !352)
!352 = !{!353, !354, !355, !356, !357, !358, !359}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !351, file: !5, line: 316, baseType: !3, size: 32)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "colors", scope: !351, file: !5, line: 317, baseType: !38, size: 32, offset: 32)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !351, file: !5, line: 318, baseType: !9, size: 32, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !351, file: !5, line: 319, baseType: !33, size: 32, offset: 96)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !351, file: !5, line: 320, baseType: !33, size: 32, offset: 128)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !351, file: !5, line: 321, baseType: !33, size: 32, offset: 160)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !351, file: !5, line: 322, baseType: !9, size: 32, offset: 192)
!360 = !{!361, !362, !363, !391, !392}
!361 = !DILocalVariable(name: "task", arg: 1, scope: !346, file: !119, line: 120, type: !122)
!362 = !DILocalVariable(name: "arg", arg: 2, scope: !346, file: !119, line: 120, type: !349)
!363 = !DILocalVariable(name: "w", scope: !346, file: !119, line: 121, type: !364)
!364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !365, size: 32)
!365 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStreakWork", file: !5, line: 348, baseType: !366)
!366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStreakWork", file: !5, line: 326, size: 1024, elements: !367)
!367 = !{!368, !369, !370, !371, !372, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !389, !390}
!368 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !366, file: !5, line: 327, baseType: !3, size: 32)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "colors", scope: !366, file: !5, line: 328, baseType: !38, size: 32, offset: 32)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !366, file: !5, line: 329, baseType: !47, size: 128, offset: 64)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "tex2", scope: !366, file: !5, line: 330, baseType: !47, size: 128, offset: 192)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !366, file: !5, line: 331, baseType: !373, size: 64, offset: 320)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !175)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !366, file: !5, line: 332, baseType: !39, size: 128, align: 128, offset: 384)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !366, file: !5, line: 333, baseType: !39, size: 128, align: 128, offset: 512)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !366, file: !5, line: 334, baseType: !9, size: 32, offset: 640)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "cover", scope: !366, file: !5, line: 335, baseType: !9, size: 32, offset: 672)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !366, file: !5, line: 336, baseType: !9, size: 32, offset: 704)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "startDelay", scope: !366, file: !5, line: 337, baseType: !9, size: 32, offset: 736)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !366, file: !5, line: 338, baseType: !9, size: 32, offset: 768)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !366, file: !5, line: 339, baseType: !9, size: 32, offset: 800)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "spawned", scope: !366, file: !5, line: 340, baseType: !20, size: 8, offset: 832)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !366, file: !5, line: 341, baseType: !20, size: 8, offset: 840)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !366, file: !5, line: 342, baseType: !20, size: 8, offset: 848)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !366, file: !5, line: 343, baseType: !20, size: 8, offset: 856)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !366, file: !5, line: 344, baseType: !33, size: 32, offset: 864)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !366, file: !5, line: 345, baseType: !388, size: 32, offset: 896)
!388 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !366, file: !5, line: 346, baseType: !388, size: 32, offset: 928)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !366, file: !5, line: 347, baseType: !184, size: 64, offset: 960)
!391 = !DILocalVariable(name: "def", scope: !346, file: !119, line: 122, type: !3)
!392 = !DILocalVariable(name: "mgr", scope: !346, file: !119, line: 123, type: !169)
!393 = !DILocation(line: 0, scope: !346)
!394 = !DILocation(line: 121, column: 46, scope: !346)
!395 = !DILocation(line: 121, column: 46, scope: !346, atomGroup: 1, atomRank: 2)
!396 = !DILocation(line: 122, column: 46, scope: !346, atomGroup: 2, atomRank: 2)
!397 = !DILocation(line: 125, column: 12, scope: !346)
!398 = !DILocation(line: 125, column: 5, scope: !346)
!399 = !DILocation(line: 126, column: 19, scope: !346, atomGroup: 3, atomRank: 2)
!400 = !DILocation(line: 126, column: 12, scope: !346, atomGroup: 3, atomRank: 1)
!401 = !DILocation(line: 127, column: 22, scope: !346)
!402 = !DILocation(line: 127, column: 22, scope: !346, atomGroup: 4, atomRank: 2)
!403 = !DILocation(line: 127, column: 8, scope: !346)
!404 = !DILocation(line: 127, column: 15, scope: !346, atomGroup: 4, atomRank: 1)
!405 = !DILocation(line: 128, column: 21, scope: !346)
!406 = !DILocation(line: 128, column: 21, scope: !346, atomGroup: 5, atomRank: 3)
!407 = !DILocation(line: 128, column: 16, scope: !346, atomGroup: 5, atomRank: 2)
!408 = !DILocation(line: 128, column: 8, scope: !346)
!409 = !DILocation(line: 128, column: 14, scope: !346, atomGroup: 5, atomRank: 1)
!410 = !DILocation(line: 129, column: 21, scope: !346)
!411 = !DILocation(line: 129, column: 21, scope: !346, atomGroup: 6, atomRank: 3)
!412 = !DILocation(line: 129, column: 16, scope: !346, atomGroup: 6, atomRank: 2)
!413 = !DILocation(line: 129, column: 8, scope: !346)
!414 = !DILocation(line: 129, column: 14, scope: !346, atomGroup: 6, atomRank: 1)
!415 = !DILocation(line: 130, column: 8, scope: !346)
!416 = !DILocation(line: 130, column: 13, scope: !346, atomGroup: 7, atomRank: 1)
!417 = !DILocation(line: 131, column: 26, scope: !346)
!418 = !DILocation(line: 131, column: 26, scope: !346, atomGroup: 8, atomRank: 2)
!419 = !DILocation(line: 131, column: 8, scope: !346)
!420 = !DILocation(line: 131, column: 19, scope: !346, atomGroup: 8, atomRank: 1)
!421 = !DILocation(line: 132, column: 20, scope: !346)
!422 = !DILocation(line: 132, column: 20, scope: !346, atomGroup: 9, atomRank: 2)
!423 = !DILocation(line: 132, column: 8, scope: !346)
!424 = !DILocation(line: 132, column: 13, scope: !346, atomGroup: 9, atomRank: 1)
!425 = !DILocation(line: 133, column: 8, scope: !346)
!426 = !DILocation(line: 133, column: 14, scope: !346, atomGroup: 10, atomRank: 1)
!427 = !DILocation(line: 134, column: 21, scope: !346)
!428 = !DILocation(line: 134, column: 21, scope: !346, atomGroup: 11, atomRank: 2)
!429 = !DILocation(line: 134, column: 8, scope: !346)
!430 = !DILocation(line: 134, column: 14, scope: !346, atomGroup: 11, atomRank: 1)
!431 = !DILocation(line: 135, column: 8, scope: !346)
!432 = !DILocation(line: 135, column: 14, scope: !346, atomGroup: 12, atomRank: 1)
!433 = !DILocation(line: 136, column: 21, scope: !346)
!434 = !DILocation(line: 136, column: 29, scope: !346, atomGroup: 13, atomRank: 2)
!435 = !DILocation(line: 136, column: 8, scope: !346)
!436 = !DILocation(line: 136, column: 14, scope: !346, atomGroup: 13, atomRank: 1)
!437 = !DILocation(line: 137, column: 8, scope: !346)
!438 = !DILocation(line: 137, column: 13, scope: !346, atomGroup: 14, atomRank: 1)
!439 = !DILocation(line: 138, column: 8, scope: !346)
!440 = !DILocation(line: 138, column: 13, scope: !346, atomGroup: 15, atomRank: 1)
!441 = !DILocation(line: 139, column: 11, scope: !346)
!442 = !DILocation(line: 139, column: 23, scope: !346, atomGroup: 16, atomRank: 2)
!443 = !DILocation(line: 140, column: 8, scope: !346)
!444 = !DILocation(line: 140, column: 14, scope: !346, atomGroup: 17, atomRank: 1)
!445 = !DILocation(line: 141, column: 8, scope: !346)
!446 = !DILocation(line: 141, column: 15, scope: !346)
!447 = !DILocation(line: 141, column: 15, scope: !346, atomGroup: 18, atomRank: 1)
!448 = !DILocation(line: 142, column: 18, scope: !346)
!449 = !DILocation(line: 142, column: 18, scope: !346, atomGroup: 19, atomRank: 2)
!450 = !DILocation(line: 142, column: 5, scope: !346, atomGroup: 19, atomRank: 1)
!451 = !DILocation(line: 0, scope: !452)
!452 = distinct !DILexicalBlock(scope: !346, file: !119, line: 142, column: 25)
!453 = !DILocation(line: 152, column: 18, scope: !346, atomGroup: 24, atomRank: 2)
!454 = !DILocation(line: 152, column: 5, scope: !346, atomGroup: 24, atomRank: 1)
!455 = !DILocation(line: 155, column: 22, scope: !456, atomGroup: 25, atomRank: 2)
!456 = distinct !DILexicalBlock(scope: !346, file: !119, line: 152, column: 25)
!457 = !DILocation(line: 156, column: 13, scope: !456, atomGroup: 26, atomRank: 1)
!458 = !DILocation(line: 158, column: 14, scope: !346)
!459 = !DILocation(line: 158, column: 8, scope: !346)
!460 = !DILocation(line: 158, column: 14, scope: !346, atomGroup: 27, atomRank: 2)
!461 = !DILocation(line: 158, column: 14, scope: !346, atomGroup: 27, atomRank: 1)
!462 = !DILocation(line: 159, column: 1, scope: !346, atomGroup: 28, atomRank: 1)
!463 = distinct !DISubprogram(name: "EftStreak_Update", scope: !119, file: !119, line: 163, type: !120, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !464, keyInstructions: true)
!464 = !{!465, !466, !467, !468, !475, !478}
!465 = !DILocalVariable(name: "task", arg: 1, scope: !463, file: !119, line: 163, type: !122)
!466 = !DILocalVariable(name: "w", scope: !463, file: !119, line: 164, type: !364)
!467 = !DILocalVariable(name: "def", scope: !463, file: !119, line: 165, type: !3)
!468 = !DILocalVariable(name: "hit", scope: !469, file: !119, line: 173, type: !33)
!469 = distinct !DILexicalBlock(scope: !470, file: !119, line: 172, column: 25)
!470 = distinct !DILexicalBlock(scope: !471, file: !119, line: 171, column: 35)
!471 = distinct !DILexicalBlock(scope: !472, file: !119, line: 170, column: 16)
!472 = distinct !DILexicalBlock(scope: !473, file: !119, line: 168, column: 13)
!473 = distinct !DILexicalBlock(scope: !474, file: !119, line: 167, column: 55)
!474 = distinct !DILexicalBlock(scope: !463, file: !119, line: 167, column: 9)
!475 = !DILocalVariable(name: "t", scope: !476, file: !119, line: 195, type: !9)
!476 = distinct !DILexicalBlock(scope: !477, file: !119, line: 194, column: 35)
!477 = distinct !DILexicalBlock(scope: !471, file: !119, line: 194, column: 17)
!478 = !DILocalVariable(name: "a", scope: !476, file: !119, line: 197, type: !9)
!479 = !DILocation(line: 0, scope: !463)
!480 = !DILocation(line: 164, column: 46, scope: !463)
!481 = !DILocation(line: 164, column: 46, scope: !463, atomGroup: 1, atomRank: 2)
!482 = !DILocation(line: 165, column: 44, scope: !463, atomGroup: 2, atomRank: 2)
!483 = !DILocation(line: 167, column: 38, scope: !474)
!484 = !DILocation(line: 167, column: 35, scope: !474)
!485 = !DILocation(line: 167, column: 48, scope: !474)
!486 = !DILocation(line: 167, column: 45, scope: !474)
!487 = !DILocation(line: 167, column: 10, scope: !474)
!488 = !DILocation(line: 167, column: 10, scope: !474, atomGroup: 3, atomRank: 2)
!489 = !DILocation(line: 167, column: 9, scope: !474, atomGroup: 3, atomRank: 1)
!490 = !DILocation(line: 168, column: 26, scope: !472)
!491 = !DILocation(line: 168, column: 20, scope: !472, atomGroup: 4, atomRank: 2)
!492 = !DILocation(line: 168, column: 20, scope: !472, atomGroup: 4, atomRank: 1)
!493 = !DILocation(line: 169, column: 27, scope: !494, atomGroup: 5, atomRank: 2)
!494 = distinct !DILexicalBlock(scope: !472, file: !119, line: 168, column: 38)
!495 = !DILocation(line: 169, column: 27, scope: !494, atomGroup: 5, atomRank: 1)
!496 = !DILocation(line: 170, column: 9, scope: !494)
!497 = !DILocation(line: 171, column: 26, scope: !471)
!498 = !DILocation(line: 171, column: 26, scope: !471, atomGroup: 6, atomRank: 2)
!499 = !DILocation(line: 171, column: 13, scope: !471, atomGroup: 6, atomRank: 1)
!500 = !DILocation(line: 173, column: 59, scope: !469)
!501 = !DILocation(line: 173, column: 56, scope: !469)
!502 = !DILocation(line: 173, column: 31, scope: !469)
!503 = !DILocation(line: 173, column: 66, scope: !469, atomGroup: 7, atomRank: 3)
!504 = !DILocation(line: 0, scope: !469)
!505 = !DILocation(line: 175, column: 56, scope: !506)
!506 = distinct !DILexicalBlock(scope: !469, file: !119, line: 175, column: 25)
!507 = !DILocation(line: 175, column: 53, scope: !506)
!508 = !DILocation(line: 175, column: 25, scope: !506)
!509 = !DILocation(line: 175, column: 63, scope: !506, atomGroup: 8, atomRank: 2)
!510 = !DILocation(line: 175, column: 63, scope: !506, atomGroup: 8, atomRank: 1)
!511 = !DILocation(line: 176, column: 85, scope: !512)
!512 = distinct !DILexicalBlock(scope: !513, file: !119, line: 176, column: 29)
!513 = distinct !DILexicalBlock(scope: !506, file: !119, line: 175, column: 69)
!514 = !DILocation(line: 176, column: 82, scope: !512)
!515 = !DILocation(line: 176, column: 54, scope: !512)
!516 = !DILocation(line: 176, column: 29, scope: !512)
!517 = !DILocation(line: 176, column: 29, scope: !512, atomGroup: 9, atomRank: 2)
!518 = !DILocation(line: 176, column: 29, scope: !512, atomGroup: 9, atomRank: 1)
!519 = !DILocation(line: 180, column: 25, scope: !520, atomGroup: 126, atomRank: 1)
!520 = distinct !DILexicalBlock(scope: !469, file: !119, line: 180, column: 25)
!521 = !DILocation(line: 180, column: 25, scope: !520, atomGroup: 11, atomRank: 1)
!522 = !DILocation(line: 186, column: 25, scope: !523)
!523 = distinct !DILexicalBlock(scope: !470, file: !119, line: 186, column: 25)
!524 = !DILocation(line: 186, column: 25, scope: !523, atomGroup: 14, atomRank: 2)
!525 = !DILocation(line: 186, column: 25, scope: !523, atomGroup: 14, atomRank: 1)
!526 = !DILocation(line: 0, scope: !470)
!527 = !DILocation(line: 191, column: 22, scope: !528)
!528 = distinct !DILexicalBlock(scope: !471, file: !119, line: 191, column: 17)
!529 = !DILocation(line: 191, column: 28, scope: !528)
!530 = !DILocation(line: 191, column: 28, scope: !528, atomGroup: 17, atomRank: 2)
!531 = !DILocation(line: 191, column: 17, scope: !528, atomGroup: 17, atomRank: 1)
!532 = !DILocation(line: 192, column: 36, scope: !533)
!533 = distinct !DILexicalBlock(scope: !528, file: !119, line: 191, column: 38)
!534 = !DILocation(line: 192, column: 17, scope: !533)
!535 = !DILocation(line: 194, column: 20, scope: !477)
!536 = !DILocation(line: 194, column: 26, scope: !477)
!537 = !DILocation(line: 194, column: 26, scope: !477, atomGroup: 18, atomRank: 2)
!538 = !DILocation(line: 194, column: 26, scope: !477, atomGroup: 18, atomRank: 1)
!539 = !DILocation(line: 195, column: 28, scope: !476)
!540 = !DILocation(line: 195, column: 40, scope: !476)
!541 = !DILocation(line: 195, column: 33, scope: !476, atomGroup: 19, atomRank: 2)
!542 = !DILocation(line: 0, scope: !476)
!543 = !DILocation(line: 199, column: 23, scope: !544, atomGroup: 20, atomRank: 2)
!544 = distinct !DILexicalBlock(scope: !476, file: !119, line: 199, column: 21)
!545 = !DILocation(line: 199, column: 23, scope: !544, atomGroup: 20, atomRank: 1)
!546 = !DILocation(line: 206, column: 20, scope: !476)
!547 = !DILocation(line: 206, column: 26, scope: !476, atomGroup: 25, atomRank: 1)
!548 = !DILocation(line: 207, column: 25, scope: !476, atomGroup: 26, atomRank: 2)
!549 = !DILocation(line: 207, column: 25, scope: !476, atomGroup: 26, atomRank: 1)
!550 = !DILocation(line: 208, column: 29, scope: !551, atomGroup: 27, atomRank: 2)
!551 = distinct !DILexicalBlock(scope: !476, file: !119, line: 208, column: 21)
!552 = !DILocation(line: 208, column: 29, scope: !551, atomGroup: 27, atomRank: 1)
!553 = !DILocation(line: 209, column: 30, scope: !554, atomGroup: 28, atomRank: 2)
!554 = distinct !DILexicalBlock(scope: !551, file: !119, line: 208, column: 39)
!555 = !DILocation(line: 209, column: 30, scope: !554, atomGroup: 28, atomRank: 1)
!556 = !DILocation(line: 210, column: 17, scope: !554)
!557 = !DILocation(line: 212, column: 28, scope: !471)
!558 = !DILocation(line: 212, column: 13, scope: !471)
!559 = !DILocation(line: 213, column: 29, scope: !560)
!560 = distinct !DILexicalBlock(scope: !471, file: !119, line: 213, column: 17)
!561 = !DILocation(line: 213, column: 24, scope: !560, atomGroup: 29, atomRank: 2)
!562 = !DILocation(line: 213, column: 24, scope: !560, atomGroup: 29, atomRank: 1)
!563 = !DILocation(line: 214, column: 26, scope: !564, atomGroup: 30, atomRank: 2)
!564 = distinct !DILexicalBlock(scope: !560, file: !119, line: 213, column: 36)
!565 = !DILocation(line: 214, column: 26, scope: !564, atomGroup: 30, atomRank: 1)
!566 = !DILocation(line: 215, column: 30, scope: !567, atomGroup: 31, atomRank: 2)
!567 = distinct !DILexicalBlock(scope: !564, file: !119, line: 215, column: 21)
!568 = !DILocation(line: 215, column: 30, scope: !567, atomGroup: 31, atomRank: 1)
!569 = !DILocation(line: 216, column: 30, scope: !570)
!570 = distinct !DILexicalBlock(scope: !567, file: !119, line: 215, column: 40)
!571 = !DILocation(line: 216, column: 30, scope: !570, atomGroup: 32, atomRank: 2)
!572 = !DILocation(line: 216, column: 30, scope: !570, atomGroup: 32, atomRank: 1)
!573 = !DILocation(line: 217, column: 17, scope: !570)
!574 = !DILocation(line: 220, column: 16, scope: !575)
!575 = distinct !DILexicalBlock(scope: !473, file: !119, line: 220, column: 13)
!576 = !DILocation(line: 220, column: 22, scope: !575)
!577 = !DILocation(line: 220, column: 22, scope: !575, atomGroup: 33, atomRank: 2)
!578 = !DILocation(line: 220, column: 22, scope: !575, atomGroup: 33, atomRank: 1)
!579 = !DILocation(line: 221, column: 22, scope: !580, atomGroup: 34, atomRank: 2)
!580 = distinct !DILexicalBlock(scope: !575, file: !119, line: 220, column: 31)
!581 = !DILocation(line: 221, column: 22, scope: !580, atomGroup: 34, atomRank: 1)
!582 = !DILocation(line: 222, column: 13, scope: !580)
!583 = !DILocation(line: 223, column: 9, scope: !580)
!584 = !DILocation(line: 225, column: 14, scope: !585)
!585 = distinct !DILexicalBlock(scope: !463, file: !119, line: 225, column: 9)
!586 = !DILocation(line: 225, column: 20, scope: !585)
!587 = !DILocation(line: 225, column: 20, scope: !585, atomGroup: 35, atomRank: 2)
!588 = !DILocation(line: 225, column: 9, scope: !585, atomGroup: 35, atomRank: 1)
!589 = !DILocalVariable(name: "w", arg: 1, scope: !590, file: !119, line: 700, type: !593)
!590 = distinct !DISubprogram(name: "EftStreak_StepTexture", scope: !119, file: !119, line: 700, type: !591, scopeLine: 700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !594, keyInstructions: true)
!591 = !DISubroutineType(types: !592)
!592 = !{null, !593}
!593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !365, size: 64)
!594 = !{!589, !595, !596}
!595 = !DILocalVariable(name: "mgr", scope: !590, file: !119, line: 701, type: !169)
!596 = !DILocalVariable(name: "tex0", scope: !597, file: !119, line: 704, type: !51)
!597 = distinct !DILexicalBlock(scope: !598, file: !119, line: 703, column: 28)
!598 = distinct !DILexicalBlock(scope: !590, file: !119, line: 703, column: 9)
!599 = !DILocation(line: 0, scope: !590, inlinedAt: !600)
!600 = distinct !DILocation(line: 226, column: 9, scope: !601)
!601 = distinct !DILexicalBlock(scope: !585, file: !119, line: 225, column: 30)
!602 = !DILocation(line: 701, column: 41, scope: !590, inlinedAt: !600)
!603 = !DILocation(line: 701, column: 53, scope: !590, inlinedAt: !600, atomGroup: 1, atomRank: 2)
!604 = !DILocation(line: 703, column: 16, scope: !598, inlinedAt: !600)
!605 = !DILocation(line: 703, column: 22, scope: !598, inlinedAt: !600)
!606 = !DILocation(line: 703, column: 22, scope: !598, inlinedAt: !600, atomGroup: 2, atomRank: 2)
!607 = !DILocation(line: 703, column: 9, scope: !598, inlinedAt: !600, atomGroup: 2, atomRank: 1)
!608 = !DILocation(line: 226, column: 31, scope: !601)
!609 = !DILocation(line: 704, column: 41, scope: !597, inlinedAt: !600)
!610 = !DILocation(line: 704, column: 20, scope: !597, inlinedAt: !600, atomGroup: 3, atomRank: 2)
!611 = !DILocation(line: 0, scope: !597, inlinedAt: !600)
!612 = !DILocation(line: 706, column: 42, scope: !597, inlinedAt: !600)
!613 = !DILocation(line: 706, column: 22, scope: !597, inlinedAt: !600)
!614 = !DILocation(line: 706, column: 48, scope: !597, inlinedAt: !600)
!615 = !DILocation(line: 706, column: 14, scope: !597, inlinedAt: !600, atomGroup: 4, atomRank: 2)
!616 = !DILocation(line: 707, column: 26, scope: !597, inlinedAt: !600, atomGroup: 5, atomRank: 1)
!617 = !DILocation(line: 708, column: 20, scope: !597, inlinedAt: !600)
!618 = !DILocation(line: 708, column: 20, scope: !597, inlinedAt: !600, atomGroup: 6, atomRank: 2)
!619 = !DILocation(line: 708, column: 20, scope: !597, inlinedAt: !600, atomGroup: 6, atomRank: 1)
!620 = !DILocation(line: 709, column: 5, scope: !597, inlinedAt: !600)
!621 = !DILocation(line: 228, column: 1, scope: !463, atomGroup: 36, atomRank: 1)
!622 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !119, file: !119, line: 51, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!623 = !DISubroutineType(types: !624)
!624 = !{!33, !33, !33}
!625 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !119, file: !119, line: 65, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubroutineType(types: !627)
!627 = !{!33, !33}
!628 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !119, file: !119, line: 63, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubprogram(name: "EftCam_IsActive", scope: !119, file: !119, line: 59, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!630 = distinct !DISubprogram(name: "EftStreak_SpawnAll", scope: !119, file: !119, line: 379, type: !591, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !631, keyInstructions: true)
!631 = !{!632, !633, !634, !635}
!632 = !DILocalVariable(name: "w", arg: 1, scope: !630, file: !119, line: 379, type: !593)
!633 = !DILocalVariable(name: "def", scope: !630, file: !119, line: 380, type: !3)
!634 = !DILocalVariable(name: "gap", scope: !630, file: !119, line: 381, type: !9)
!635 = !DILocalVariable(name: "s", scope: !636, file: !119, line: 385, type: !388)
!636 = distinct !DILexicalBlock(scope: !637, file: !119, line: 384, column: 12)
!637 = distinct !DILexicalBlock(scope: !638, file: !119, line: 383, column: 34)
!638 = distinct !DILexicalBlock(scope: !630, file: !119, line: 383, column: 9)
!639 = !DILocation(line: 0, scope: !630)
!640 = !DILocation(line: 380, column: 44, scope: !630, atomGroup: 1, atomRank: 2)
!641 = !DILocation(line: 381, column: 20, scope: !630)
!642 = !DILocation(line: 381, column: 39, scope: !630)
!643 = !DILocation(line: 381, column: 29, scope: !630)
!644 = !DILocation(line: 381, column: 27, scope: !630, atomGroup: 2, atomRank: 2)
!645 = !DILocation(line: 383, column: 12, scope: !638)
!646 = !DILocation(line: 383, column: 20, scope: !638, atomGroup: 3, atomRank: 2)
!647 = !DILocation(line: 383, column: 20, scope: !638, atomGroup: 3, atomRank: 1)
!648 = !DILocation(line: 384, column: 9, scope: !637)
!649 = !DILocation(line: 409, column: 9, scope: !650, inlinedAt: !659)
!650 = distinct !DILexicalBlock(scope: !651, file: !119, line: 409, column: 9)
!651 = distinct !DISubprogram(name: "EftStreak_Alloc", scope: !119, file: !119, line: 406, type: !652, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !655, keyInstructions: true)
!652 = !DISubroutineType(types: !653)
!653 = !{!654}
!654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!655 = !{!656, !657}
!656 = !DILocalVariable(name: "i", scope: !651, file: !119, line: 407, type: !68)
!657 = !DILocalVariable(name: "s", scope: !658, file: !119, line: 414, type: !388)
!658 = distinct !DILexicalBlock(scope: !651, file: !119, line: 413, column: 8)
!659 = distinct !DILocation(line: 385, column: 44, scope: !636)
!660 = !DILocation(line: 409, column: 21, scope: !650, inlinedAt: !659)
!661 = !DILocation(line: 409, column: 26, scope: !650, inlinedAt: !659)
!662 = !DILocation(line: 409, column: 31, scope: !650, inlinedAt: !659, atomGroup: 1, atomRank: 2)
!663 = !DILocation(line: 409, column: 31, scope: !650, inlinedAt: !659, atomGroup: 1, atomRank: 1)
!664 = !DILocation(line: 410, column: 31, scope: !665, inlinedAt: !659, atomGroup: 2, atomRank: 1)
!665 = distinct !DILexicalBlock(scope: !650, file: !119, line: 409, column: 39)
!666 = !DILocation(line: 412, column: 9, scope: !651, inlinedAt: !659)
!667 = !DILocation(line: 412, column: 21, scope: !651, inlinedAt: !659)
!668 = !DILocation(line: 412, column: 26, scope: !651, inlinedAt: !659, atomGroup: 3, atomRank: 2)
!669 = !DILocation(line: 411, column: 5, scope: !665, inlinedAt: !659)
!670 = !DILocation(line: 412, column: 26, scope: !651, inlinedAt: !659)
!671 = !DILocation(line: 0, scope: !651, inlinedAt: !659)
!672 = !DILocation(line: 413, column: 5, scope: !651, inlinedAt: !659)
!673 = !DILocation(line: 414, column: 41, scope: !658, inlinedAt: !659, atomGroup: 4, atomRank: 2)
!674 = !DILocation(line: 0, scope: !658, inlinedAt: !659)
!675 = !DILocation(line: 416, column: 10, scope: !658, inlinedAt: !659, atomGroup: 5, atomRank: 2)
!676 = !DILocation(line: 417, column: 15, scope: !677, inlinedAt: !659, atomGroup: 6, atomRank: 2)
!677 = distinct !DILexicalBlock(scope: !658, file: !119, line: 417, column: 13)
!678 = !DILocation(line: 417, column: 15, scope: !677, inlinedAt: !659, atomGroup: 6, atomRank: 1)
!679 = !DILocation(line: 420, column: 16, scope: !680, inlinedAt: !659)
!680 = distinct !DILexicalBlock(scope: !658, file: !119, line: 420, column: 13)
!681 = !DILocation(line: 420, column: 22, scope: !680, inlinedAt: !659, atomGroup: 8, atomRank: 2)
!682 = !DILocation(line: 420, column: 22, scope: !680, inlinedAt: !659, atomGroup: 8, atomRank: 1)
!683 = !DILocation(line: 421, column: 35, scope: !684, inlinedAt: !659, atomGroup: 9, atomRank: 1)
!684 = distinct !DILexicalBlock(scope: !680, file: !119, line: 420, column: 28)
!685 = !DILocation(line: 422, column: 20, scope: !684, inlinedAt: !659, atomGroup: 10, atomRank: 2)
!686 = !DILocation(line: 424, column: 16, scope: !651, inlinedAt: !659, atomGroup: 11, atomRank: 1)
!687 = !DILocation(line: 424, column: 5, scope: !658, inlinedAt: !659, atomGroup: 12, atomRank: 1)
!688 = distinct !{!688, !672, !689}
!689 = !DILocation(line: 424, column: 40, scope: !651, inlinedAt: !659)
!690 = !DILocation(line: 385, column: 44, scope: !636, atomGroup: 4, atomRank: 2)
!691 = !DILocation(line: 0, scope: !636)
!692 = !DILocation(line: 387, column: 19, scope: !693, atomGroup: 5, atomRank: 2)
!693 = distinct !DILexicalBlock(scope: !636, file: !119, line: 387, column: 17)
!694 = !DILocation(line: 387, column: 19, scope: !693, atomGroup: 5, atomRank: 1)
!695 = !DILocation(line: 390, column: 39, scope: !636)
!696 = !DILocation(line: 390, column: 46, scope: !636)
!697 = !DILocation(line: 390, column: 78, scope: !636)
!698 = !DILocation(line: 390, column: 70, scope: !636)
!699 = !DILocation(line: 390, column: 68, scope: !636)
!700 = !DILocation(line: 390, column: 62, scope: !636)
!701 = !DILocation(line: 390, column: 13, scope: !636)
!702 = !DILocation(line: 391, column: 16, scope: !636)
!703 = !DILocation(line: 391, column: 21, scope: !636, atomGroup: 7, atomRank: 1)
!704 = !DILocation(line: 392, column: 16, scope: !636)
!705 = !DILocation(line: 392, column: 22, scope: !636, atomGroup: 8, atomRank: 1)
!706 = !DILocation(line: 393, column: 20, scope: !707)
!707 = distinct !DILexicalBlock(scope: !636, file: !119, line: 393, column: 17)
!708 = !DILocation(line: 393, column: 25, scope: !707, atomGroup: 9, atomRank: 2)
!709 = !DILocation(line: 393, column: 25, scope: !707, atomGroup: 9, atomRank: 1)
!710 = !DILocation(line: 394, column: 25, scope: !711, atomGroup: 10, atomRank: 1)
!711 = distinct !DILexicalBlock(scope: !707, file: !119, line: 393, column: 31)
!712 = !DILocation(line: 396, column: 13, scope: !711)
!713 = !DILocation(line: 397, column: 20, scope: !714)
!714 = distinct !DILexicalBlock(scope: !707, file: !119, line: 396, column: 20)
!715 = !DILocation(line: 397, column: 26, scope: !714)
!716 = !DILocation(line: 397, column: 31, scope: !714, atomGroup: 12, atomRank: 1)
!717 = !DILocation(line: 0, scope: !707)
!718 = !DILocation(line: 400, column: 23, scope: !636)
!719 = !DILocation(line: 400, column: 23, scope: !636, atomGroup: 14, atomRank: 2)
!720 = !DILocation(line: 400, column: 23, scope: !636, atomGroup: 14, atomRank: 1)
!721 = !DILocation(line: 401, column: 36, scope: !637)
!722 = !DILocation(line: 401, column: 29, scope: !637, atomGroup: 15, atomRank: 1)
!723 = !DILocation(line: 401, column: 9, scope: !636, atomGroup: 16, atomRank: 1)
!724 = distinct !{!724, !648, !725}
!725 = !DILocation(line: 401, column: 41, scope: !637)
!726 = !DILocation(line: 403, column: 1, scope: !630, atomGroup: 17, atomRank: 1)
!727 = distinct !DISubprogram(name: "EftStreak_Step", scope: !119, file: !119, line: 445, type: !591, scopeLine: 445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !728, keyInstructions: true)
!728 = !{!729, !730, !731, !732, !733, !734, !735, !736, !737, !738, !743, !746}
!729 = !DILocalVariable(name: "w", arg: 1, scope: !727, file: !119, line: 445, type: !593)
!730 = !DILocalVariable(name: "def", scope: !727, file: !119, line: 446, type: !3)
!731 = !DILocalVariable(name: "colors", scope: !727, file: !119, line: 447, type: !38)
!732 = !DILocalVariable(name: "s", scope: !727, file: !119, line: 448, type: !388)
!733 = !DILocalVariable(name: "half", scope: !727, file: !119, line: 449, type: !9)
!734 = !DILocalVariable(name: "a", scope: !727, file: !119, line: 450, type: !9)
!735 = !DILocalVariable(name: "in", scope: !727, file: !119, line: 451, type: !9)
!736 = !DILocalVariable(name: "hole", scope: !727, file: !119, line: 452, type: !9)
!737 = !DILocalVariable(name: "r", scope: !727, file: !119, line: 453, type: !9)
!738 = !DILocalVariable(name: "t", scope: !739, file: !119, line: 474, type: !9)
!739 = distinct !DILexicalBlock(scope: !740, file: !119, line: 473, column: 31)
!740 = distinct !DILexicalBlock(scope: !741, file: !119, line: 473, column: 13)
!741 = distinct !DILexicalBlock(scope: !742, file: !119, line: 467, column: 44)
!742 = distinct !DILexicalBlock(scope: !727, file: !119, line: 467, column: 5)
!743 = !DILocalVariable(name: "x", scope: !744, file: !119, line: 477, type: !9)
!744 = distinct !DILexicalBlock(scope: !745, file: !119, line: 476, column: 25)
!745 = distinct !DILexicalBlock(scope: !739, file: !119, line: 476, column: 17)
!746 = !DILocalVariable(name: "x", scope: !747, file: !119, line: 488, type: !9)
!747 = distinct !DILexicalBlock(scope: !745, file: !119, line: 487, column: 20)
!748 = !DILocation(line: 0, scope: !727)
!749 = !DILocation(line: 446, column: 44, scope: !727, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 455, column: 17, scope: !727)
!751 = !DILocation(line: 455, column: 17, scope: !727, atomGroup: 3, atomRank: 2)
!752 = !DILocation(line: 456, column: 17, scope: !727)
!753 = !DILocation(line: 456, column: 27, scope: !727)
!754 = !DILocation(line: 456, column: 22, scope: !727, atomGroup: 4, atomRank: 2)
!755 = !DILocation(line: 459, column: 14, scope: !756, atomGroup: 7, atomRank: 2)
!756 = distinct !DILexicalBlock(scope: !727, file: !119, line: 459, column: 9)
!757 = !DILocation(line: 459, column: 14, scope: !756, atomGroup: 7, atomRank: 1)
!758 = !DILocation(line: 466, column: 17, scope: !727)
!759 = !DILocation(line: 466, column: 24, scope: !727)
!760 = !DILocation(line: 466, column: 28, scope: !727, atomGroup: 12, atomRank: 2)
!761 = !DILocation(line: 467, column: 17, scope: !727)
!762 = !DILocation(line: 467, column: 17, scope: !727, atomGroup: 13, atomRank: 2)
!763 = !DILocation(line: 467, column: 25, scope: !742, atomGroup: 124, atomRank: 1)
!764 = !DILocation(line: 467, column: 5, scope: !727, atomGroup: 125, atomRank: 1)
!765 = !DILocation(line: 468, column: 25, scope: !766)
!766 = distinct !DILexicalBlock(scope: !741, file: !119, line: 468, column: 13)
!767 = !DILocation(line: 468, column: 20, scope: !766, atomGroup: 16, atomRank: 2)
!768 = !DILocation(line: 468, column: 20, scope: !766, atomGroup: 16, atomRank: 1)
!769 = !DILocation(line: 469, column: 22, scope: !770, atomGroup: 17, atomRank: 2)
!770 = distinct !DILexicalBlock(scope: !766, file: !119, line: 468, column: 32)
!771 = !DILocation(line: 469, column: 22, scope: !770, atomGroup: 17, atomRank: 1)
!772 = !DILocation(line: 470, column: 13, scope: !770, atomGroup: 18, atomRank: 1)
!773 = !DILocation(line: 472, column: 22, scope: !741)
!774 = !DILocation(line: 472, column: 12, scope: !741)
!775 = !DILocation(line: 472, column: 16, scope: !741)
!776 = !DILocation(line: 472, column: 16, scope: !741, atomGroup: 19, atomRank: 2)
!777 = !DILocation(line: 472, column: 16, scope: !741, atomGroup: 19, atomRank: 1)
!778 = !DILocation(line: 473, column: 25, scope: !740)
!779 = !DILocation(line: 473, column: 20, scope: !740, atomGroup: 20, atomRank: 2)
!780 = !DILocation(line: 473, column: 20, scope: !740, atomGroup: 20, atomRank: 1)
!781 = !DILocation(line: 474, column: 24, scope: !739)
!782 = !DILocation(line: 474, column: 29, scope: !739, atomGroup: 21, atomRank: 2)
!783 = !DILocation(line: 0, scope: !739)
!784 = !DILocation(line: 476, column: 19, scope: !745, atomGroup: 22, atomRank: 2)
!785 = !DILocation(line: 476, column: 19, scope: !745, atomGroup: 22, atomRank: 1)
!786 = !DILocation(line: 477, column: 27, scope: !744, atomGroup: 23, atomRank: 2)
!787 = !DILocation(line: 0, scope: !744)
!788 = !DILocation(line: 479, column: 23, scope: !789, atomGroup: 24, atomRank: 2)
!789 = distinct !DILexicalBlock(scope: !744, file: !119, line: 479, column: 21)
!790 = !DILocation(line: 479, column: 23, scope: !789, atomGroup: 24, atomRank: 1)
!791 = !DILocation(line: 483, column: 39, scope: !792, atomGroup: 27, atomRank: 2)
!792 = distinct !DILexicalBlock(scope: !793, file: !119, line: 483, column: 25)
!793 = distinct !DILexicalBlock(scope: !789, file: !119, line: 481, column: 24)
!794 = !DILocation(line: 483, column: 39, scope: !792, atomGroup: 27, atomRank: 1)
!795 = !DILocation(line: 485, column: 21, scope: !796)
!796 = distinct !DILexicalBlock(scope: !792, file: !119, line: 483, column: 44)
!797 = !DILocation(line: 488, column: 44, scope: !747)
!798 = !DILocation(line: 488, column: 50, scope: !747)
!799 = !DILocation(line: 488, column: 39, scope: !747, atomGroup: 29, atomRank: 2)
!800 = !DILocation(line: 0, scope: !747)
!801 = !DILocation(line: 491, column: 23, scope: !802, atomGroup: 30, atomRank: 2)
!802 = distinct !DILexicalBlock(scope: !747, file: !119, line: 491, column: 21)
!803 = !DILocation(line: 491, column: 23, scope: !802, atomGroup: 30, atomRank: 1)
!804 = !DILocation(line: 495, column: 29, scope: !805, atomGroup: 33, atomRank: 2)
!805 = distinct !DILexicalBlock(scope: !806, file: !119, line: 495, column: 25)
!806 = distinct !DILexicalBlock(scope: !802, file: !119, line: 493, column: 24)
!807 = !DILocation(line: 495, column: 25, scope: !805, atomGroup: 33, atomRank: 1)
!808 = !DILocation(line: 497, column: 21, scope: !809)
!809 = distinct !DILexicalBlock(scope: !805, file: !119, line: 495, column: 35)
!810 = !DILocation(line: 0, scope: !745)
!811 = !DILocation(line: 500, column: 21, scope: !739, atomGroup: 35, atomRank: 2)
!812 = !DILocation(line: 500, column: 21, scope: !739, atomGroup: 35, atomRank: 1)
!813 = !DILocation(line: 501, column: 25, scope: !814, atomGroup: 36, atomRank: 2)
!814 = distinct !DILexicalBlock(scope: !739, file: !119, line: 501, column: 17)
!815 = !DILocation(line: 501, column: 25, scope: !814, atomGroup: 36, atomRank: 1)
!816 = !DILocation(line: 502, column: 20, scope: !817)
!817 = distinct !DILexicalBlock(scope: !814, file: !119, line: 501, column: 37)
!818 = !DILocation(line: 502, column: 26, scope: !817)
!819 = !DILocation(line: 502, column: 26, scope: !817, atomGroup: 37, atomRank: 2)
!820 = !DILocation(line: 502, column: 26, scope: !817, atomGroup: 37, atomRank: 1)
!821 = !DILocation(line: 503, column: 13, scope: !817)
!822 = !DILocation(line: 505, column: 32, scope: !741)
!823 = !DILocation(line: 505, column: 22, scope: !741)
!824 = !DILocation(line: 505, column: 39, scope: !741)
!825 = !DILocation(line: 505, column: 46, scope: !741)
!826 = !DILocation(line: 505, column: 41, scope: !741)
!827 = !DILocation(line: 505, column: 52, scope: !741, atomGroup: 38, atomRank: 2)
!828 = !DILocation(line: 505, column: 18, scope: !741)
!829 = !DILocation(line: 505, column: 20, scope: !741, atomGroup: 38, atomRank: 1)
!830 = !DILocation(line: 506, column: 17, scope: !831)
!831 = distinct !DILexicalBlock(scope: !741, file: !119, line: 506, column: 13)
!832 = !DILocation(line: 506, column: 24, scope: !831, atomGroup: 39, atomRank: 2)
!833 = !DILocation(line: 506, column: 31, scope: !831, atomGroup: 39, atomRank: 1)
!834 = !DILocation(line: 0, scope: !831)
!835 = !DILocation(line: 511, column: 22, scope: !836)
!836 = distinct !DILexicalBlock(scope: !741, file: !119, line: 511, column: 13)
!837 = !DILocation(line: 511, column: 22, scope: !836, atomGroup: 44, atomRank: 2)
!838 = !DILocation(line: 511, column: 22, scope: !836, atomGroup: 44, atomRank: 1)
!839 = !DILocation(line: 511, column: 16, scope: !836)
!840 = !DILocation(line: 512, column: 28, scope: !841)
!841 = distinct !DILexicalBlock(scope: !836, file: !119, line: 511, column: 30)
!842 = !DILocation(line: 512, column: 13, scope: !841)
!843 = !DILocation(line: 513, column: 22, scope: !841, atomGroup: 45, atomRank: 1)
!844 = !DILocation(line: 514, column: 9, scope: !841)
!845 = !DILocation(line: 467, column: 38, scope: !742)
!846 = !DILocation(line: 467, column: 38, scope: !742, atomGroup: 46, atomRank: 2)
!847 = !DILocation(line: 467, column: 25, scope: !742, atomGroup: 14, atomRank: 1)
!848 = !DILocation(line: 467, column: 5, scope: !727, atomGroup: 15, atomRank: 1)
!849 = distinct !{!849, !850, !851}
!850 = !DILocation(line: 467, column: 5, scope: !727)
!851 = !DILocation(line: 515, column: 5, scope: !727)
!852 = !DILocation(line: 516, column: 1, scope: !727, atomGroup: 48, atomRank: 1)
!853 = !DISubprogram(name: "BtlTask_SetDead", scope: !119, file: !119, line: 54, type: !120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DILocation(line: 0, scope: !590)
!855 = !DILocation(line: 701, column: 41, scope: !590)
!856 = !DILocation(line: 701, column: 53, scope: !590, atomGroup: 1, atomRank: 2)
!857 = !DILocation(line: 703, column: 16, scope: !598)
!858 = !DILocation(line: 703, column: 22, scope: !598)
!859 = !DILocation(line: 703, column: 22, scope: !598, atomGroup: 2, atomRank: 2)
!860 = !DILocation(line: 703, column: 9, scope: !598, atomGroup: 2, atomRank: 1)
!861 = !DILocation(line: 704, column: 41, scope: !597)
!862 = !DILocation(line: 704, column: 20, scope: !597, atomGroup: 3, atomRank: 2)
!863 = !DILocation(line: 0, scope: !597)
!864 = !DILocation(line: 706, column: 42, scope: !597)
!865 = !DILocation(line: 706, column: 22, scope: !597)
!866 = !DILocation(line: 706, column: 48, scope: !597)
!867 = !DILocation(line: 706, column: 14, scope: !597, atomGroup: 4, atomRank: 2)
!868 = !DILocation(line: 707, column: 26, scope: !597, atomGroup: 5, atomRank: 1)
!869 = !DILocation(line: 708, column: 20, scope: !597)
!870 = !DILocation(line: 708, column: 20, scope: !597, atomGroup: 6, atomRank: 2)
!871 = !DILocation(line: 708, column: 20, scope: !597, atomGroup: 6, atomRank: 1)
!872 = !DILocation(line: 709, column: 5, scope: !597)
!873 = !DILocation(line: 710, column: 1, scope: !590, atomGroup: 7, atomRank: 1)
!874 = distinct !DISubprogram(name: "EftStreak_PostUpdate", scope: !119, file: !119, line: 231, type: !120, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !875, keyInstructions: true)
!875 = !{!876}
!876 = !DILocalVariable(name: "task", arg: 1, scope: !874, file: !119, line: 231, type: !122)
!877 = !DILocation(line: 0, scope: !874)
!878 = !DILocation(line: 232, column: 1, scope: !874, atomGroup: 1, atomRank: 1)
!879 = distinct !DISubprogram(name: "EftStreak_Draw", scope: !119, file: !119, line: 255, type: !120, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !880, keyInstructions: true)
!880 = !{!881, !882, !883, !884, !885, !892, !893, !894, !895, !896, !904, !905, !906, !909, !910, !911, !912, !914, !915, !916, !917}
!881 = !DILocalVariable(name: "task", arg: 1, scope: !879, file: !119, line: 255, type: !122)
!882 = !DILocalVariable(name: "w", scope: !879, file: !119, line: 256, type: !364)
!883 = !DILocalVariable(name: "def", scope: !879, file: !119, line: 257, type: !3)
!884 = !DILocalVariable(name: "mgr", scope: !879, file: !119, line: 258, type: !169)
!885 = !DILocalVariable(name: "frame", scope: !879, file: !119, line: 259, type: !886)
!886 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !56, line: 27, baseType: !887)
!887 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !56, line: 25, size: 512, elements: !888)
!888 = !{!889}
!889 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !887, file: !56, line: 26, baseType: !890, size: 512)
!890 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 512, elements: !891)
!891 = !{!23, !23}
!892 = !DILocalVariable(name: "node", scope: !879, file: !119, line: 260, type: !55)
!893 = !DILocalVariable(name: "camInv", scope: !879, file: !119, line: 261, type: !886)
!894 = !DILocalVariable(name: "dir", scope: !879, file: !119, line: 262, type: !39)
!895 = !DILocalVariable(name: "center", scope: !879, file: !119, line: 263, type: !55)
!896 = !DILocalVariable(name: "scr", scope: !879, file: !119, line: 264, type: !897)
!897 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTIVec", file: !5, line: 59, baseType: !898)
!898 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTIVec", file: !5, line: 54, size: 128, elements: !899)
!899 = !{!900, !901, !902, !903}
!900 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !898, file: !5, line: 55, baseType: !33, size: 32)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !898, file: !5, line: 56, baseType: !33, size: 32, offset: 32)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !898, file: !5, line: 57, baseType: !33, size: 32, offset: 64)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !898, file: !5, line: 58, baseType: !33, size: 32, offset: 96)
!904 = !DILocalVariable(name: "d", scope: !879, file: !119, line: 265, type: !55)
!905 = !DILocalVariable(name: "dist", scope: !879, file: !119, line: 266, type: !9)
!906 = !DILocalVariable(name: "base", scope: !907, file: !119, line: 302, type: !908)
!907 = distinct !DILexicalBlock(scope: !879, file: !119, line: 301, column: 5)
!908 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 512, elements: !22)
!909 = !DILocalVariable(name: "corner", scope: !907, file: !119, line: 303, type: !908)
!910 = !DILocalVariable(name: "along", scope: !907, file: !119, line: 304, type: !55)
!911 = !DILocalVariable(name: "across", scope: !907, file: !119, line: 305, type: !55)
!912 = !DILocalVariable(name: "uv", scope: !907, file: !119, line: 306, type: !913)
!913 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 256, elements: !108)
!914 = !DILocalVariable(name: "m", scope: !907, file: !119, line: 307, type: !886)
!915 = !DILocalVariable(name: "s", scope: !907, file: !119, line: 308, type: !388)
!916 = !DILocalVariable(name: "j", scope: !907, file: !119, line: 309, type: !33)
!917 = !DILocalVariable(name: "f", scope: !918, file: !119, line: 335, type: !33)
!918 = distinct !DILexicalBlock(scope: !919, file: !119, line: 334, column: 39)
!919 = distinct !DILexicalBlock(scope: !920, file: !119, line: 334, column: 21)
!920 = distinct !DILexicalBlock(scope: !921, file: !119, line: 318, column: 34)
!921 = distinct !DILexicalBlock(scope: !922, file: !119, line: 318, column: 17)
!922 = distinct !DILexicalBlock(scope: !923, file: !119, line: 317, column: 48)
!923 = distinct !DILexicalBlock(scope: !907, file: !119, line: 317, column: 9)
!924 = distinct !DIAssignID()
!925 = !DILocation(line: 0, scope: !879)
!926 = distinct !DIAssignID()
!927 = distinct !DIAssignID()
!928 = distinct !DIAssignID()
!929 = distinct !DIAssignID()
!930 = distinct !DIAssignID()
!931 = distinct !DIAssignID()
!932 = distinct !DIAssignID()
!933 = !DILocation(line: 0, scope: !907)
!934 = distinct !DIAssignID()
!935 = distinct !DIAssignID()
!936 = distinct !DIAssignID()
!937 = distinct !DIAssignID()
!938 = distinct !DIAssignID()
!939 = !DILocation(line: 256, column: 46, scope: !879)
!940 = !DILocation(line: 256, column: 46, scope: !879, atomGroup: 1, atomRank: 2)
!941 = !DILocation(line: 257, column: 44, scope: !879, atomGroup: 2, atomRank: 2)
!942 = !DILocation(line: 258, column: 41, scope: !879)
!943 = !DILocation(line: 258, column: 53, scope: !879, atomGroup: 3, atomRank: 2)
!944 = !DILocation(line: 259, column: 5, scope: !879)
!945 = !DILocation(line: 259, column: 11, scope: !879, atomGroup: 4, atomRank: 1)
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 260, column: 5, scope: !879)
!948 = !DILocation(line: 260, column: 10, scope: !879, atomGroup: 5, atomRank: 1)
!949 = distinct !DIAssignID()
!950 = !DILocation(line: 261, column: 5, scope: !879)
!951 = !DILocation(line: 261, column: 11, scope: !879, atomGroup: 6, atomRank: 1)
!952 = distinct !DIAssignID()
!953 = !DILocation(line: 262, column: 5, scope: !879)
!954 = !DILocation(line: 262, column: 13, scope: !879, atomGroup: 7, atomRank: 1)
!955 = distinct !DIAssignID()
!956 = !DILocation(line: 263, column: 5, scope: !879)
!957 = !DILocation(line: 263, column: 10, scope: !879, atomGroup: 8, atomRank: 1)
!958 = distinct !DIAssignID()
!959 = !DILocation(line: 264, column: 5, scope: !879)
!960 = !DILocation(line: 264, column: 14, scope: !879, atomGroup: 9, atomRank: 1)
!961 = distinct !DIAssignID()
!962 = !DILocation(line: 265, column: 5, scope: !879)
!963 = !DILocation(line: 265, column: 10, scope: !879, atomGroup: 10, atomRank: 1)
!964 = distinct !DIAssignID()
!965 = !DILocation(line: 268, column: 5, scope: !879)
!966 = !DILocation(line: 269, column: 29, scope: !879)
!967 = !DILocation(line: 269, column: 42, scope: !879)
!968 = !DILocation(line: 269, column: 28, scope: !879)
!969 = !DILocation(line: 269, column: 5, scope: !879)
!970 = !DILocation(line: 270, column: 38, scope: !879)
!971 = !DILocation(line: 270, column: 5, scope: !879)
!972 = !DILocation(line: 271, column: 5, scope: !879)
!973 = !DILocation(line: 272, column: 5, scope: !879)
!974 = !DILocation(line: 273, column: 14, scope: !975)
!975 = distinct !DILexicalBlock(scope: !879, file: !119, line: 273, column: 9)
!976 = !DILocation(line: 273, column: 20, scope: !975)
!977 = !DILocation(line: 273, column: 20, scope: !975, atomGroup: 12, atomRank: 2)
!978 = !DILocation(line: 273, column: 9, scope: !975, atomGroup: 12, atomRank: 1)
!979 = !DILocation(line: 274, column: 22, scope: !980)
!980 = distinct !DILexicalBlock(scope: !981, file: !119, line: 274, column: 13)
!981 = distinct !DILexicalBlock(scope: !975, file: !119, line: 273, column: 30)
!982 = !DILocation(line: 274, column: 22, scope: !980, atomGroup: 13, atomRank: 2)
!983 = !DILocation(line: 274, column: 22, scope: !980, atomGroup: 13, atomRank: 1)
!984 = !DILocation(line: 275, column: 38, scope: !985)
!985 = distinct !DILexicalBlock(scope: !980, file: !119, line: 274, column: 31)
!986 = !DILocation(line: 275, column: 35, scope: !985)
!987 = !DILocation(line: 275, column: 13, scope: !985)
!988 = !DILocation(line: 276, column: 34, scope: !985)
!989 = !DILocation(line: 276, column: 47, scope: !985)
!990 = !DILocation(line: 276, column: 33, scope: !985)
!991 = !DILocation(line: 276, column: 13, scope: !985)
!992 = !DILocation(line: 277, column: 20, scope: !985, atomGroup: 14, atomRank: 2)
!993 = !DILocation(line: 278, column: 45, scope: !985)
!994 = !DILocation(line: 278, column: 42, scope: !985)
!995 = !DILocation(line: 278, column: 21, scope: !985)
!996 = !DILocation(line: 278, column: 52, scope: !985)
!997 = !DILocation(line: 278, column: 18, scope: !985, atomGroup: 15, atomRank: 2)
!998 = !DILocation(line: 279, column: 9, scope: !985)
!999 = !DILocation(line: 0, scope: !980)
!1000 = !DILocation(line: 282, column: 63, scope: !981)
!1001 = !DILocation(line: 282, column: 76, scope: !981)
!1002 = !DILocation(line: 282, column: 62, scope: !981)
!1003 = !DILocation(line: 282, column: 9, scope: !981)
!1004 = !DILocation(line: 283, column: 5, scope: !981)
!1005 = !DILocation(line: 284, column: 56, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !975, file: !119, line: 283, column: 12)
!1007 = !DILocation(line: 284, column: 28, scope: !1006)
!1008 = !DILocation(line: 284, column: 9, scope: !1006)
!1009 = !DILocation(line: 286, column: 29, scope: !879)
!1010 = !DILocation(line: 286, column: 42, scope: !879)
!1011 = !DILocation(line: 286, column: 28, scope: !879)
!1012 = !DILocation(line: 286, column: 5, scope: !879)
!1013 = !DILocation(line: 287, column: 12, scope: !1014)
!1014 = distinct !DILexicalBlock(scope: !879, file: !119, line: 287, column: 9)
!1015 = !DILocation(line: 287, column: 18, scope: !1014)
!1016 = !DILocation(line: 287, column: 18, scope: !1014, atomGroup: 17, atomRank: 2)
!1017 = !DILocation(line: 287, column: 18, scope: !1014, atomGroup: 17, atomRank: 1)
!1018 = !DILocation(line: 288, column: 9, scope: !1019)
!1019 = distinct !DILexicalBlock(scope: !1014, file: !119, line: 287, column: 27)
!1020 = !DILocation(line: 289, column: 43, scope: !1019)
!1021 = !DILocation(line: 289, column: 9, scope: !1019)
!1022 = !DILocation(line: 290, column: 5, scope: !1019)
!1023 = !DILocation(line: 291, column: 17, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1025, file: !119, line: 291, column: 13)
!1025 = distinct !DILexicalBlock(scope: !1014, file: !119, line: 290, column: 12)
!1026 = !DILocation(line: 291, column: 19, scope: !1024, atomGroup: 18, atomRank: 2)
!1027 = !DILocation(line: 291, column: 19, scope: !1024, atomGroup: 18, atomRank: 1)
!1028 = !DILocation(line: 294, column: 30, scope: !1025)
!1029 = !DILocation(line: 294, column: 32, scope: !1025)
!1030 = !DILocation(line: 294, column: 42, scope: !1025, atomGroup: 20, atomRank: 3)
!1031 = !DILocation(line: 294, column: 25, scope: !1025, atomGroup: 20, atomRank: 2)
!1032 = !DILocation(line: 294, column: 9, scope: !1025)
!1033 = !DILocation(line: 294, column: 23, scope: !1025, atomGroup: 20, atomRank: 1)
!1034 = distinct !DIAssignID()
!1035 = !DILocation(line: 295, column: 30, scope: !1025)
!1036 = !DILocation(line: 295, column: 32, scope: !1025)
!1037 = !DILocation(line: 295, column: 42, scope: !1025, atomGroup: 21, atomRank: 3)
!1038 = !DILocation(line: 295, column: 25, scope: !1025, atomGroup: 21, atomRank: 2)
!1039 = !DILocation(line: 295, column: 9, scope: !1025)
!1040 = !DILocation(line: 295, column: 23, scope: !1025, atomGroup: 21, atomRank: 1)
!1041 = distinct !DIAssignID()
!1042 = !DILocation(line: 296, column: 9, scope: !1025)
!1043 = !DILocation(line: 296, column: 23, scope: !1025, atomGroup: 22, atomRank: 1)
!1044 = distinct !DIAssignID()
!1045 = !DILocation(line: 297, column: 9, scope: !1025)
!1046 = !DILocation(line: 297, column: 23, scope: !1025, atomGroup: 23, atomRank: 1)
!1047 = distinct !DIAssignID()
!1048 = !DILocation(line: 299, column: 5, scope: !879)
!1049 = !DILocation(line: 300, column: 21, scope: !879)
!1050 = !DILocation(line: 300, column: 34, scope: !879)
!1051 = !DILocation(line: 300, column: 20, scope: !879)
!1052 = !DILocation(line: 300, column: 5, scope: !879)
!1053 = !DILocation(line: 302, column: 9, scope: !907)
!1054 = !DILocation(line: 302, column: 14, scope: !907, atomGroup: 24, atomRank: 1)
!1055 = distinct !DIAssignID()
!1056 = !DILocation(line: 303, column: 9, scope: !907)
!1057 = !DILocation(line: 303, column: 14, scope: !907, atomGroup: 25, atomRank: 1)
!1058 = distinct !DIAssignID()
!1059 = !DILocation(line: 304, column: 9, scope: !907)
!1060 = !DILocation(line: 304, column: 14, scope: !907, atomGroup: 26, atomRank: 1)
!1061 = distinct !DIAssignID()
!1062 = !DILocation(line: 305, column: 9, scope: !907)
!1063 = !DILocation(line: 305, column: 14, scope: !907, atomGroup: 27, atomRank: 1)
!1064 = distinct !DIAssignID()
!1065 = !DILocation(line: 306, column: 9, scope: !907)
!1066 = !DILocation(line: 306, column: 14, scope: !907, atomGroup: 28, atomRank: 1)
!1067 = distinct !DIAssignID()
!1068 = !DILocation(line: 307, column: 9, scope: !907)
!1069 = !DILocation(line: 307, column: 15, scope: !907, atomGroup: 29, atomRank: 1)
!1070 = distinct !DIAssignID()
!1071 = !DILocation(line: 311, column: 9, scope: !907)
!1072 = !DILocation(line: 312, column: 19, scope: !907)
!1073 = !DILocation(line: 312, column: 9, scope: !907)
!1074 = !DILocation(line: 313, column: 19, scope: !907)
!1075 = !DILocation(line: 313, column: 9, scope: !907)
!1076 = !DILocation(line: 314, column: 19, scope: !907)
!1077 = !DILocation(line: 314, column: 9, scope: !907)
!1078 = !DILocation(line: 315, column: 9, scope: !907)
!1079 = !DILocation(line: 316, column: 19, scope: !907)
!1080 = !DILocation(line: 316, column: 9, scope: !907)
!1081 = !DILocation(line: 317, column: 21, scope: !907)
!1082 = !DILocation(line: 317, scope: !907, atomGroup: 129, atomRank: 2)
!1083 = !DILocation(line: 317, column: 29, scope: !923, atomGroup: 130, atomRank: 1)
!1084 = !DILocation(line: 317, column: 9, scope: !907, atomGroup: 131, atomRank: 1)
!1085 = !DILocation(line: 318, column: 20, scope: !921)
!1086 = !DILocation(line: 318, column: 26, scope: !921)
!1087 = !DILocation(line: 318, column: 26, scope: !921, atomGroup: 33, atomRank: 2)
!1088 = !DILocation(line: 318, column: 26, scope: !921, atomGroup: 33, atomRank: 1)
!1089 = !DILocation(line: 319, column: 17, scope: !920)
!1090 = !DILocation(line: 320, column: 17, scope: !920)
!1091 = !DILocation(line: 321, column: 73, scope: !920)
!1092 = !DILocation(line: 321, column: 17, scope: !920)
!1093 = !DILocation(line: 322, column: 46, scope: !920)
!1094 = !DILocation(line: 322, column: 17, scope: !920)
!1095 = !DILocation(line: 323, column: 17, scope: !920)
!1096 = !DILocation(line: 324, column: 17, scope: !920)
!1097 = !DILocation(line: 325, column: 40, scope: !920)
!1098 = !DILocation(line: 325, column: 17, scope: !920)
!1099 = !DILocation(line: 327, column: 43, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1101, file: !119, line: 326, column: 41)
!1101 = distinct !DILexicalBlock(scope: !920, file: !119, line: 326, column: 17)
!1102 = !DILocation(line: 327, column: 50, scope: !1100)
!1103 = !DILocation(line: 327, column: 45, scope: !1100, atomGroup: 37, atomRank: 2)
!1104 = !DILocation(line: 327, column: 33, scope: !1100, atomGroup: 37, atomRank: 1)
!1105 = !DILocation(line: 328, column: 43, scope: !1100)
!1106 = !DILocation(line: 328, column: 50, scope: !1100)
!1107 = !DILocation(line: 328, column: 45, scope: !1100, atomGroup: 38, atomRank: 2)
!1108 = !DILocation(line: 328, column: 33, scope: !1100, atomGroup: 38, atomRank: 1)
!1109 = !DILocation(line: 329, column: 43, scope: !1100, atomGroup: 39, atomRank: 2)
!1110 = !DILocation(line: 329, column: 33, scope: !1100, atomGroup: 39, atomRank: 1)
!1111 = !DILocation(line: 330, column: 33, scope: !1100, atomGroup: 40, atomRank: 1)
!1112 = !DILocation(line: 331, column: 21, scope: !1100)
!1113 = !DILocation(line: 332, column: 21, scope: !1100)
!1114 = !DILocation(line: 327, column: 45, scope: !1100, atomGroup: 132, atomRank: 2)
!1115 = !DILocation(line: 327, column: 33, scope: !1100, atomGroup: 132, atomRank: 1)
!1116 = !DILocation(line: 328, column: 45, scope: !1100, atomGroup: 133, atomRank: 2)
!1117 = !DILocation(line: 328, column: 33, scope: !1100, atomGroup: 133, atomRank: 1)
!1118 = !DILocation(line: 329, column: 43, scope: !1100, atomGroup: 134, atomRank: 2)
!1119 = !DILocation(line: 329, column: 33, scope: !1100, atomGroup: 134, atomRank: 1)
!1120 = !DILocation(line: 330, column: 33, scope: !1100, atomGroup: 135, atomRank: 1)
!1121 = !DILocation(line: 327, column: 45, scope: !1100, atomGroup: 139, atomRank: 2)
!1122 = !DILocation(line: 327, column: 33, scope: !1100, atomGroup: 139, atomRank: 1)
!1123 = !DILocation(line: 328, column: 45, scope: !1100, atomGroup: 140, atomRank: 2)
!1124 = !DILocation(line: 328, column: 33, scope: !1100, atomGroup: 140, atomRank: 1)
!1125 = !DILocation(line: 329, column: 43, scope: !1100, atomGroup: 141, atomRank: 2)
!1126 = !DILocation(line: 329, column: 33, scope: !1100, atomGroup: 141, atomRank: 1)
!1127 = !DILocation(line: 330, column: 33, scope: !1100, atomGroup: 142, atomRank: 1)
!1128 = !DILocation(line: 327, column: 45, scope: !1100, atomGroup: 146, atomRank: 2)
!1129 = !DILocation(line: 327, column: 33, scope: !1100, atomGroup: 146, atomRank: 1)
!1130 = !DILocation(line: 328, column: 45, scope: !1100, atomGroup: 147, atomRank: 2)
!1131 = !DILocation(line: 328, column: 33, scope: !1100, atomGroup: 147, atomRank: 1)
!1132 = !DILocation(line: 329, column: 43, scope: !1100, atomGroup: 148, atomRank: 2)
!1133 = !DILocation(line: 329, column: 33, scope: !1100, atomGroup: 148, atomRank: 1)
!1134 = !DILocation(line: 330, column: 33, scope: !1100, atomGroup: 149, atomRank: 1)
!1135 = !DILocation(line: 334, column: 24, scope: !919)
!1136 = !DILocation(line: 334, column: 30, scope: !919)
!1137 = !DILocation(line: 334, column: 30, scope: !919, atomGroup: 43, atomRank: 2)
!1138 = !DILocation(line: 334, column: 30, scope: !919, atomGroup: 43, atomRank: 1)
!1139 = !DILocation(line: 0, scope: !918)
!1140 = !DILocation(line: 337, column: 27, scope: !918, atomGroup: 45, atomRank: 2)
!1141 = !DILocation(line: 339, column: 34, scope: !1142)
!1142 = distinct !DILexicalBlock(scope: !918, file: !119, line: 339, column: 25)
!1143 = !DILocation(line: 339, column: 34, scope: !1142, atomGroup: 46, atomRank: 2)
!1144 = !DILocation(line: 339, column: 34, scope: !1142, atomGroup: 46, atomRank: 1)
!1145 = !DILocation(line: 342, column: 136, scope: !918)
!1146 = !DILocation(line: 342, column: 131, scope: !918)
!1147 = !DILocation(line: 342, column: 21, scope: !918)
!1148 = !DILocation(line: 344, column: 17, scope: !918)
!1149 = !DILocation(line: 345, column: 65, scope: !1150)
!1150 = distinct !DILexicalBlock(scope: !919, file: !119, line: 344, column: 24)
!1151 = !DILocation(line: 345, column: 60, scope: !1150)
!1152 = !DILocation(line: 346, column: 52, scope: !1150)
!1153 = !DILocation(line: 346, column: 52, scope: !1150, atomGroup: 48, atomRank: 2)
!1154 = !DILocation(line: 346, column: 42, scope: !1150, atomGroup: 48, atomRank: 1)
!1155 = !DILocation(line: 346, column: 93, scope: !1150)
!1156 = !DILocation(line: 345, column: 21, scope: !1150)
!1157 = !DILocation(line: 317, column: 42, scope: !923)
!1158 = !DILocation(line: 317, scope: !907, atomGroup: 30, atomRank: 2)
!1159 = !DILocation(line: 317, column: 29, scope: !923, atomGroup: 31, atomRank: 1)
!1160 = !DILocation(line: 317, column: 9, scope: !907, atomGroup: 32, atomRank: 1)
!1161 = distinct !{!1161, !1162, !1163}
!1162 = !DILocation(line: 317, column: 9, scope: !907)
!1163 = !DILocation(line: 349, column: 9, scope: !907)
!1164 = !DILocation(line: 350, column: 5, scope: !879)
!1165 = !DILocation(line: 351, column: 5, scope: !879)
!1166 = !DILocation(line: 352, column: 1, scope: !879)
!1167 = !DILocation(line: 352, column: 1, scope: !879, atomGroup: 51, atomRank: 1)
!1168 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !119, file: !119, line: 32, type: !1169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{null, !1171}
!1171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !886, size: 64)
!1172 = !DISubprogram(name: "Mtx_InverseRT", scope: !119, file: !119, line: 36, type: !1173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1173 = !DISubroutineType(types: !1174)
!1174 = !{null, !1171, !1171}
!1175 = !DISubprogram(name: "Vec4_Set", scope: !119, file: !119, line: 25, type: !1176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1176 = !DISubroutineType(types: !1177)
!1177 = !{null, !1178, !9, !9, !9, !9}
!1178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!1179 = !DISubprogram(name: "Mtx_MulVec4", scope: !119, file: !119, line: 33, type: !1180, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1180 = !DISubroutineType(types: !1181)
!1181 = !{null, !1178, !1171, !1178}
!1182 = !DISubprogram(name: "Vec3_Normalize", scope: !119, file: !119, line: 30, type: !1183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{null, !1178, !1178}
!1185 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !119, file: !119, line: 62, type: !1186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1186 = !DISubroutineType(types: !1187)
!1187 = !{null, !33, !33, !1178}
!1188 = !DISubprogram(name: "Vec3_Sub", scope: !119, file: !119, line: 28, type: !1189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1189 = !DISubroutineType(types: !1190)
!1190 = !{null, !1178, !1178, !1178}
!1191 = !DISubprogram(name: "Vec3_Length", scope: !119, file: !119, line: 31, type: !1192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{!9, !1178}
!1194 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !119, file: !119, line: 64, type: !1195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!9, !33}
!1197 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !119, file: !119, line: 45, type: !1198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{null, !1178, !1178, !1178, !9}
!1200 = !DISubprogram(name: "Vec4_Copy", scope: !119, file: !119, line: 26, type: !1183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1201 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !119, file: !119, line: 44, type: !1202, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{!33, !1204, !1171, !1178}
!1204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !897, size: 64)
!1205 = !DISubprogram(name: "Mtx_Mul", scope: !119, file: !119, line: 35, type: !1206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{null, !1171, !1171, !1171}
!1208 = !DISubprogram(name: "Vu0Cur_Push", scope: !119, file: !119, line: 38, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{null}
!1211 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !119, file: !119, line: 40, type: !1169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubprogram(name: "Vec3_Scale", scope: !119, file: !119, line: 29, type: !1213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{null, !1178, !1178, !9}
!1215 = !DISubprogram(name: "Mtx_Translate", scope: !119, file: !119, line: 34, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{null, !1171, !1171, !1178}
!1218 = !DISubprogram(name: "Mtx_RotateZ", scope: !119, file: !119, line: 37, type: !1219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{null, !1171, !1171, !9}
!1221 = distinct !DISubprogram(name: "EftStreak_DrawWorld", scope: !119, file: !119, line: 519, type: !1222, scopeLine: 520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1225, keyInstructions: true)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{null, !1178, !39, !39, !39, !33, !33, !33, !1224}
!1224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!1225 = !{!1226, !1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236}
!1226 = !DILocalVariable(name: "corner", arg: 1, scope: !1221, file: !119, line: 519, type: !1178)
!1227 = !DILocalVariable(name: "uv0", arg: 2, scope: !1221, file: !119, line: 519, type: !39)
!1228 = !DILocalVariable(name: "uv1", arg: 3, scope: !1221, file: !119, line: 519, type: !39)
!1229 = !DILocalVariable(name: "color", arg: 4, scope: !1221, file: !119, line: 519, type: !39)
!1230 = !DILocalVariable(name: "blend", arg: 5, scope: !1221, file: !119, line: 519, type: !33)
!1231 = !DILocalVariable(name: "tex", arg: 6, scope: !1221, file: !119, line: 519, type: !33)
!1232 = !DILocalVariable(name: "flag", arg: 7, scope: !1221, file: !119, line: 519, type: !33)
!1233 = !DILocalVariable(name: "mgr", arg: 8, scope: !1221, file: !119, line: 520, type: !1224)
!1234 = !DILocalVariable(name: "p", scope: !1221, file: !119, line: 521, type: !908)
!1235 = !DILocalVariable(name: "st", scope: !1221, file: !119, line: 522, type: !908)
!1236 = !DILocalVariable(name: "tri", scope: !1221, file: !119, line: 523, type: !1237)
!1237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1238, size: 3456, elements: !1244)
!1238 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTClipVtx", file: !5, line: 225, baseType: !1239)
!1239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTClipVtx", file: !5, line: 221, size: 384, elements: !1240)
!1240 = !{!1241, !1242, !1243}
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1239, file: !5, line: 222, baseType: !39, size: 128, align: 128)
!1242 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !1239, file: !5, line: 223, baseType: !39, size: 128, align: 128, offset: 128)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !1239, file: !5, line: 224, baseType: !39, size: 128, align: 128, offset: 256)
!1244 = !{!1245}
!1245 = !DISubrange(count: 9)
!1246 = distinct !DIAssignID()
!1247 = !DILocation(line: 0, scope: !1221)
!1248 = distinct !DIAssignID()
!1249 = distinct !DIAssignID()
!1250 = !DILocation(line: 521, column: 5, scope: !1221)
!1251 = !DILocation(line: 522, column: 5, scope: !1221)
!1252 = !DILocation(line: 523, column: 5, scope: !1221)
!1253 = !DILocation(line: 525, column: 26, scope: !1221)
!1254 = !DILocation(line: 525, column: 33, scope: !1221)
!1255 = !DILocation(line: 525, column: 5, scope: !1221)
!1256 = !DILocation(line: 526, column: 15, scope: !1221)
!1257 = !DILocation(line: 526, column: 26, scope: !1221)
!1258 = !DILocation(line: 526, column: 33, scope: !1221)
!1259 = !DILocation(line: 526, column: 5, scope: !1221)
!1260 = !DILocation(line: 527, column: 15, scope: !1221)
!1261 = !DILocation(line: 527, column: 26, scope: !1221)
!1262 = !DILocation(line: 527, column: 33, scope: !1221)
!1263 = !DILocation(line: 527, column: 5, scope: !1221)
!1264 = !DILocation(line: 528, column: 15, scope: !1221)
!1265 = !DILocation(line: 528, column: 26, scope: !1221)
!1266 = !DILocation(line: 528, column: 33, scope: !1221)
!1267 = !DILocation(line: 528, column: 5, scope: !1221)
!1268 = !DILocation(line: 529, column: 5, scope: !1221)
!1269 = !DILocation(line: 530, column: 16, scope: !1221)
!1270 = !DILocation(line: 530, column: 23, scope: !1221)
!1271 = !DILocation(line: 530, column: 5, scope: !1221)
!1272 = !DILocation(line: 531, column: 16, scope: !1221)
!1273 = !DILocation(line: 531, column: 23, scope: !1221)
!1274 = !DILocation(line: 531, column: 5, scope: !1221)
!1275 = !DILocation(line: 532, column: 16, scope: !1221)
!1276 = !DILocation(line: 532, column: 23, scope: !1221)
!1277 = !DILocation(line: 532, column: 5, scope: !1221)
!1278 = !DILocation(line: 533, column: 5, scope: !1221)
!1279 = !DILocation(line: 534, column: 18, scope: !1221)
!1280 = !DILocation(line: 534, column: 5, scope: !1221)
!1281 = !DILocation(line: 535, column: 18, scope: !1221)
!1282 = !DILocation(line: 535, column: 5, scope: !1221)
!1283 = !DILocation(line: 536, column: 55, scope: !1221)
!1284 = !DILocation(line: 536, column: 69, scope: !1221)
!1285 = !DILocation(line: 536, column: 5, scope: !1221)
!1286 = !DILocation(line: 537, column: 5, scope: !1221)
!1287 = !DILocation(line: 538, column: 5, scope: !1221)
!1288 = !DILocation(line: 539, column: 5, scope: !1221)
!1289 = !DILocation(line: 540, column: 69, scope: !1221)
!1290 = !DILocation(line: 540, column: 5, scope: !1221)
!1291 = !DILocation(line: 541, column: 1, scope: !1221)
!1292 = !DILocation(line: 541, column: 1, scope: !1221, atomGroup: 1, atomRank: 1)
!1293 = distinct !DISubprogram(name: "EftStreak_DrawScreen", scope: !119, file: !119, line: 585, type: !1294, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1296, keyInstructions: true)
!1294 = !DISubroutineType(types: !1295)
!1295 = !{null, !1178, !39, !33, !33, !33, !51}
!1296 = !{!1297, !1298, !1299, !1300, !1301, !1302, !1303, !1304, !1305, !1307, !1308, !1309, !1310, !1312, !1313, !1314, !1315, !1316, !1317}
!1297 = !DILocalVariable(name: "corner", arg: 1, scope: !1293, file: !119, line: 585, type: !1178)
!1298 = !DILocalVariable(name: "color", arg: 2, scope: !1293, file: !119, line: 585, type: !39)
!1299 = !DILocalVariable(name: "blend", arg: 3, scope: !1293, file: !119, line: 585, type: !33)
!1300 = !DILocalVariable(name: "segs", arg: 4, scope: !1293, file: !119, line: 585, type: !33)
!1301 = !DILocalVariable(name: "z", arg: 5, scope: !1293, file: !119, line: 585, type: !33)
!1302 = !DILocalVariable(name: "tex0", arg: 6, scope: !1293, file: !119, line: 585, type: !51)
!1303 = !DILocalVariable(name: "d", scope: !1293, file: !119, line: 586, type: !913)
!1304 = !DILocalVariable(name: "p", scope: !1293, file: !119, line: 587, type: !908)
!1305 = !DILocalVariable(name: "scr", scope: !1293, file: !119, line: 588, type: !1306)
!1306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !897, size: 512, elements: !22)
!1307 = !DILocalVariable(name: "col", scope: !1293, file: !119, line: 589, type: !897)
!1308 = !DILocalVariable(name: "uv", scope: !1293, file: !119, line: 590, type: !913)
!1309 = !DILocalVariable(name: "t", scope: !1293, file: !119, line: 591, type: !55)
!1310 = !DILocalVariable(name: "step", scope: !1293, file: !119, line: 592, type: !1311)
!1311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !108)
!1312 = !DILocalVariable(name: "fsegs", scope: !1293, file: !119, line: 593, type: !9)
!1313 = !DILocalVariable(name: "slot", scope: !1293, file: !119, line: 594, type: !33)
!1314 = !DILocalVariable(name: "q", scope: !1293, file: !119, line: 595, type: !63)
!1315 = !DILocalVariable(name: "zz", scope: !1293, file: !119, line: 596, type: !33)
!1316 = !DILocalVariable(name: "c3", scope: !1293, file: !119, line: 597, type: !54)
!1317 = !DILocalVariable(name: "c1", scope: !1293, file: !119, line: 598, type: !54)
!1318 = distinct !DIAssignID()
!1319 = !DILocation(line: 0, scope: !1293)
!1320 = distinct !DIAssignID()
!1321 = distinct !DIAssignID()
!1322 = distinct !DIAssignID()
!1323 = !DILocation(line: 586, column: 5, scope: !1293)
!1324 = !DILocation(line: 586, column: 10, scope: !1293, atomGroup: 1, atomRank: 1)
!1325 = distinct !DIAssignID()
!1326 = !DILocation(line: 587, column: 5, scope: !1293)
!1327 = !DILocation(line: 587, column: 10, scope: !1293, atomGroup: 2, atomRank: 1)
!1328 = distinct !DIAssignID()
!1329 = !DILocation(line: 588, column: 5, scope: !1293)
!1330 = !DILocation(line: 588, column: 14, scope: !1293, atomGroup: 3, atomRank: 1)
!1331 = distinct !DIAssignID()
!1332 = !DILocation(line: 589, column: 5, scope: !1293)
!1333 = !DILocation(line: 589, column: 14, scope: !1293, atomGroup: 4, atomRank: 1)
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 593, column: 17, scope: !1293, atomGroup: 8, atomRank: 2)
!1336 = !DILocation(line: 598, column: 39, scope: !1293, atomGroup: 10, atomRank: 3)
!1337 = !DILocation(line: 600, column: 5, scope: !1293)
!1338 = !DILocation(line: 601, column: 17, scope: !1293, atomGroup: 11, atomRank: 3)
!1339 = !DILocation(line: 602, column: 12, scope: !1293, atomGroup: 12, atomRank: 2)
!1340 = !DILocation(line: 603, column: 15, scope: !1293)
!1341 = !DILocation(line: 603, column: 5, scope: !1293)
!1342 = !DILocation(line: 604, column: 5, scope: !1293)
!1343 = !DILocation(line: 605, column: 5, scope: !1293)
!1344 = !DILocation(line: 606, column: 16, scope: !1293)
!1345 = !DILocation(line: 606, column: 5, scope: !1293)
!1346 = !DILocation(line: 607, column: 16, scope: !1293)
!1347 = !DILocation(line: 607, column: 5, scope: !1293)
!1348 = !DILocation(line: 608, column: 10, scope: !1293)
!1349 = !DILocation(line: 608, column: 12, scope: !1293, atomGroup: 13, atomRank: 1)
!1350 = distinct !DIAssignID()
!1351 = !DILocation(line: 609, column: 5, scope: !1293)
!1352 = !DILocation(line: 609, column: 10, scope: !1293)
!1353 = !DILocation(line: 609, column: 12, scope: !1293, atomGroup: 14, atomRank: 1)
!1354 = distinct !DIAssignID()
!1355 = !DILocation(line: 610, column: 10, scope: !1293)
!1356 = !DILocation(line: 610, column: 12, scope: !1293, atomGroup: 15, atomRank: 1)
!1357 = distinct !DIAssignID()
!1358 = !DILocation(line: 611, column: 10, scope: !1293)
!1359 = !DILocation(line: 611, column: 12, scope: !1293, atomGroup: 16, atomRank: 1)
!1360 = distinct !DIAssignID()
!1361 = !DILocation(line: 612, column: 5, scope: !1293)
!1362 = !DILocation(line: 615, column: 35, scope: !1293, atomGroup: 19, atomRank: 2)
!1363 = !DILocation(line: 617, column: 11, scope: !1364, atomGroup: 21, atomRank: 2)
!1364 = distinct !DILexicalBlock(scope: !1293, file: !119, line: 617, column: 9)
!1365 = !DILocation(line: 617, column: 11, scope: !1364, atomGroup: 21, atomRank: 1)
!1366 = !DILocation(line: 623, column: 14, scope: !1367, atomGroup: 25, atomRank: 2)
!1367 = distinct !DILexicalBlock(scope: !1293, file: !119, line: 623, column: 9)
!1368 = !DILocation(line: 623, column: 14, scope: !1367, atomGroup: 25, atomRank: 1)
!1369 = !DILocation(line: 623, column: 19, scope: !1367)
!1370 = !DILocation(line: 624, column: 9, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1367, file: !119, line: 623, column: 22)
!1372 = !DILocation(line: 625, column: 9, scope: !1371)
!1373 = !DILocation(line: 626, column: 19, scope: !1371, atomGroup: 26, atomRank: 2)
!1374 = !DILocation(line: 627, column: 19, scope: !1371, atomGroup: 27, atomRank: 2)
!1375 = !DILocation(line: 628, column: 9, scope: !1371)
!1376 = !DILocation(line: 629, column: 9, scope: !1371)
!1377 = !DILocation(line: 630, column: 9, scope: !1371)
!1378 = !DILocation(line: 631, column: 9, scope: !1371)
!1379 = !DILocation(line: 632, column: 44, scope: !1371, atomGroup: 28, atomRank: 2)
!1380 = !DILocation(line: 633, column: 44, scope: !1371, atomGroup: 29, atomRank: 2)
!1381 = !DILocation(line: 633, column: 16, scope: !1371, atomGroup: 29, atomRank: 1)
!1382 = !DILocation(line: 634, column: 12, scope: !1371)
!1383 = !DILocation(line: 634, column: 17, scope: !1371, atomGroup: 30, atomRank: 1)
!1384 = !DILocation(line: 635, column: 16, scope: !1371, atomGroup: 31, atomRank: 1)
!1385 = !DILocation(line: 636, column: 12, scope: !1371)
!1386 = !DILocation(line: 636, column: 17, scope: !1371, atomGroup: 32, atomRank: 1)
!1387 = !DILocation(line: 637, column: 12, scope: !1371)
!1388 = !DILocation(line: 637, column: 17, scope: !1371, atomGroup: 33, atomRank: 1)
!1389 = !DILocation(line: 638, column: 12, scope: !1371)
!1390 = !DILocation(line: 638, column: 17, scope: !1371, atomGroup: 34, atomRank: 1)
!1391 = !DILocation(line: 639, column: 12, scope: !1371)
!1392 = !DILocation(line: 639, column: 17, scope: !1371, atomGroup: 35, atomRank: 1)
!1393 = !DILocation(line: 640, column: 12, scope: !1371)
!1394 = !DILocation(line: 640, column: 17, scope: !1371, atomGroup: 36, atomRank: 1)
!1395 = !DILocation(line: 641, column: 31, scope: !1371, atomGroup: 37, atomRank: 3)
!1396 = !DILocation(line: 641, column: 27, scope: !1371, atomGroup: 37, atomRank: 2)
!1397 = !DILocation(line: 641, column: 12, scope: !1371)
!1398 = !DILocation(line: 641, column: 25, scope: !1371, atomGroup: 37, atomRank: 1)
!1399 = !DILocation(line: 642, column: 31, scope: !1371, atomGroup: 38, atomRank: 3)
!1400 = !DILocation(line: 642, column: 27, scope: !1371, atomGroup: 38, atomRank: 2)
!1401 = !DILocation(line: 642, column: 9, scope: !1371)
!1402 = !DILocation(line: 642, column: 25, scope: !1371, atomGroup: 38, atomRank: 1)
!1403 = !DILocation(line: 643, column: 31, scope: !1371, atomGroup: 39, atomRank: 3)
!1404 = !DILocation(line: 643, column: 27, scope: !1371, atomGroup: 39, atomRank: 2)
!1405 = !DILocation(line: 643, column: 9, scope: !1371)
!1406 = !DILocation(line: 643, column: 25, scope: !1371, atomGroup: 39, atomRank: 1)
!1407 = !DILocation(line: 644, column: 31, scope: !1371, atomGroup: 40, atomRank: 3)
!1408 = !DILocation(line: 644, column: 27, scope: !1371, atomGroup: 40, atomRank: 2)
!1409 = !DILocation(line: 644, column: 9, scope: !1371)
!1410 = !DILocation(line: 644, column: 25, scope: !1371, atomGroup: 40, atomRank: 1)
!1411 = !DILocation(line: 645, column: 17, scope: !1371)
!1412 = !DILocation(line: 645, column: 19, scope: !1371, atomGroup: 41, atomRank: 1)
!1413 = !DILocation(line: 646, column: 31, scope: !1371, atomGroup: 42, atomRank: 3)
!1414 = !DILocation(line: 646, column: 27, scope: !1371, atomGroup: 42, atomRank: 2)
!1415 = !DILocation(line: 646, column: 9, scope: !1371)
!1416 = !DILocation(line: 646, column: 25, scope: !1371, atomGroup: 42, atomRank: 1)
!1417 = !DILocation(line: 647, column: 31, scope: !1371, atomGroup: 43, atomRank: 3)
!1418 = !DILocation(line: 647, column: 27, scope: !1371, atomGroup: 43, atomRank: 2)
!1419 = !DILocation(line: 647, column: 9, scope: !1371)
!1420 = !DILocation(line: 647, column: 25, scope: !1371, atomGroup: 43, atomRank: 1)
!1421 = !DILocation(line: 648, column: 31, scope: !1371, atomGroup: 44, atomRank: 3)
!1422 = !DILocation(line: 648, column: 27, scope: !1371, atomGroup: 44, atomRank: 2)
!1423 = !DILocation(line: 648, column: 9, scope: !1371)
!1424 = !DILocation(line: 648, column: 25, scope: !1371, atomGroup: 44, atomRank: 1)
!1425 = !DILocation(line: 649, column: 31, scope: !1371, atomGroup: 45, atomRank: 3)
!1426 = !DILocation(line: 649, column: 27, scope: !1371, atomGroup: 45, atomRank: 2)
!1427 = !DILocation(line: 649, column: 9, scope: !1371)
!1428 = !DILocation(line: 649, column: 25, scope: !1371, atomGroup: 45, atomRank: 1)
!1429 = !DILocation(line: 650, column: 17, scope: !1371)
!1430 = !DILocation(line: 650, column: 19, scope: !1371, atomGroup: 46, atomRank: 1)
!1431 = !DILocation(line: 651, column: 31, scope: !1371, atomGroup: 47, atomRank: 3)
!1432 = !DILocation(line: 651, column: 27, scope: !1371, atomGroup: 47, atomRank: 2)
!1433 = !DILocation(line: 651, column: 9, scope: !1371)
!1434 = !DILocation(line: 651, column: 25, scope: !1371, atomGroup: 47, atomRank: 1)
!1435 = !DILocation(line: 652, column: 31, scope: !1371, atomGroup: 48, atomRank: 3)
!1436 = !DILocation(line: 652, column: 27, scope: !1371, atomGroup: 48, atomRank: 2)
!1437 = !DILocation(line: 652, column: 9, scope: !1371)
!1438 = !DILocation(line: 652, column: 25, scope: !1371, atomGroup: 48, atomRank: 1)
!1439 = !DILocation(line: 653, column: 31, scope: !1371, atomGroup: 49, atomRank: 3)
!1440 = !DILocation(line: 653, column: 27, scope: !1371, atomGroup: 49, atomRank: 2)
!1441 = !DILocation(line: 653, column: 9, scope: !1371)
!1442 = !DILocation(line: 653, column: 25, scope: !1371, atomGroup: 49, atomRank: 1)
!1443 = !DILocation(line: 654, column: 31, scope: !1371, atomGroup: 50, atomRank: 3)
!1444 = !DILocation(line: 654, column: 27, scope: !1371, atomGroup: 50, atomRank: 2)
!1445 = !DILocation(line: 654, column: 9, scope: !1371)
!1446 = !DILocation(line: 654, column: 25, scope: !1371, atomGroup: 50, atomRank: 1)
!1447 = !DILocation(line: 655, column: 17, scope: !1371)
!1448 = !DILocation(line: 655, column: 19, scope: !1371, atomGroup: 51, atomRank: 1)
!1449 = !DILocation(line: 656, column: 31, scope: !1371, atomGroup: 52, atomRank: 3)
!1450 = !DILocation(line: 656, column: 27, scope: !1371, atomGroup: 52, atomRank: 2)
!1451 = !DILocation(line: 656, column: 9, scope: !1371)
!1452 = !DILocation(line: 656, column: 25, scope: !1371, atomGroup: 52, atomRank: 1)
!1453 = !DILocation(line: 657, column: 31, scope: !1371, atomGroup: 53, atomRank: 3)
!1454 = !DILocation(line: 657, column: 27, scope: !1371, atomGroup: 53, atomRank: 2)
!1455 = !DILocation(line: 657, column: 9, scope: !1371)
!1456 = !DILocation(line: 657, column: 25, scope: !1371, atomGroup: 53, atomRank: 1)
!1457 = !DILocation(line: 658, column: 31, scope: !1371, atomGroup: 54, atomRank: 3)
!1458 = !DILocation(line: 658, column: 27, scope: !1371, atomGroup: 54, atomRank: 2)
!1459 = !DILocation(line: 658, column: 9, scope: !1371)
!1460 = !DILocation(line: 658, column: 25, scope: !1371, atomGroup: 54, atomRank: 1)
!1461 = !DILocation(line: 659, column: 31, scope: !1371, atomGroup: 55, atomRank: 3)
!1462 = !DILocation(line: 659, column: 27, scope: !1371, atomGroup: 55, atomRank: 2)
!1463 = !DILocation(line: 659, column: 9, scope: !1371)
!1464 = !DILocation(line: 659, column: 25, scope: !1371, atomGroup: 55, atomRank: 1)
!1465 = !DILocation(line: 660, column: 17, scope: !1371)
!1466 = !DILocation(line: 660, column: 19, scope: !1371, atomGroup: 56, atomRank: 1)
!1467 = !DILocation(line: 661, column: 17, scope: !1371)
!1468 = !DILocation(line: 661, column: 19, scope: !1371, atomGroup: 57, atomRank: 1)
!1469 = !DILocation(line: 662, column: 17, scope: !1371)
!1470 = !DILocation(line: 662, column: 19, scope: !1371, atomGroup: 58, atomRank: 1)
!1471 = !DILocation(line: 663, column: 17, scope: !1371)
!1472 = !DILocation(line: 663, column: 19, scope: !1371, atomGroup: 59, atomRank: 1)
!1473 = !DILocation(line: 664, column: 17, scope: !1371)
!1474 = !DILocation(line: 664, column: 19, scope: !1371, atomGroup: 60, atomRank: 1)
!1475 = !DILocation(line: 665, column: 17, scope: !1371)
!1476 = !DILocation(line: 665, column: 19, scope: !1371, atomGroup: 61, atomRank: 1)
!1477 = !DILocation(line: 666, column: 17, scope: !1371)
!1478 = !DILocation(line: 666, column: 19, scope: !1371, atomGroup: 62, atomRank: 1)
!1479 = !DILocation(line: 667, column: 17, scope: !1371)
!1480 = !DILocation(line: 667, column: 19, scope: !1371, atomGroup: 63, atomRank: 1)
!1481 = !DILocation(line: 668, column: 17, scope: !1371)
!1482 = !DILocation(line: 668, column: 19, scope: !1371, atomGroup: 64, atomRank: 1)
!1483 = !DILocation(line: 669, column: 37, scope: !1371)
!1484 = !DILocation(line: 669, column: 39, scope: !1371)
!1485 = !DILocation(line: 669, column: 44, scope: !1371)
!1486 = !DILocation(line: 669, column: 17, scope: !1371)
!1487 = !DILocation(line: 669, column: 23, scope: !1371)
!1488 = !DILocation(line: 669, column: 23, scope: !1371, atomGroup: 65, atomRank: 2)
!1489 = !DILocation(line: 669, column: 23, scope: !1371, atomGroup: 65, atomRank: 1)
!1490 = !DILocation(line: 670, column: 37, scope: !1371)
!1491 = !DILocation(line: 670, column: 39, scope: !1371)
!1492 = !DILocation(line: 670, column: 23, scope: !1371)
!1493 = !DILocation(line: 670, column: 23, scope: !1371, atomGroup: 66, atomRank: 2)
!1494 = !DILocation(line: 672, column: 23, scope: !1371, atomGroup: 68, atomRank: 1)
!1495 = !DILocation(line: 673, column: 37, scope: !1371)
!1496 = !DILocation(line: 673, column: 39, scope: !1371)
!1497 = !DILocation(line: 673, column: 44, scope: !1371)
!1498 = !DILocation(line: 673, column: 17, scope: !1371)
!1499 = !DILocation(line: 673, column: 23, scope: !1371)
!1500 = !DILocation(line: 673, column: 23, scope: !1371, atomGroup: 69, atomRank: 2)
!1501 = !DILocation(line: 673, column: 23, scope: !1371, atomGroup: 69, atomRank: 1)
!1502 = !DILocation(line: 674, column: 37, scope: !1371)
!1503 = !DILocation(line: 674, column: 39, scope: !1371)
!1504 = !DILocation(line: 674, column: 23, scope: !1371)
!1505 = !DILocation(line: 674, column: 23, scope: !1371, atomGroup: 70, atomRank: 2)
!1506 = !DILocation(line: 676, column: 23, scope: !1371, atomGroup: 72, atomRank: 1)
!1507 = !DILocation(line: 677, column: 37, scope: !1371)
!1508 = !DILocation(line: 677, column: 39, scope: !1371)
!1509 = !DILocation(line: 677, column: 44, scope: !1371)
!1510 = !DILocation(line: 677, column: 17, scope: !1371)
!1511 = !DILocation(line: 677, column: 23, scope: !1371)
!1512 = !DILocation(line: 677, column: 23, scope: !1371, atomGroup: 73, atomRank: 2)
!1513 = !DILocation(line: 677, column: 23, scope: !1371, atomGroup: 73, atomRank: 1)
!1514 = !DILocation(line: 678, column: 37, scope: !1371)
!1515 = !DILocation(line: 678, column: 39, scope: !1371)
!1516 = !DILocation(line: 678, column: 23, scope: !1371)
!1517 = !DILocation(line: 678, column: 23, scope: !1371, atomGroup: 74, atomRank: 2)
!1518 = !DILocation(line: 680, column: 23, scope: !1371, atomGroup: 76, atomRank: 1)
!1519 = !DILocation(line: 681, column: 37, scope: !1371)
!1520 = !DILocation(line: 681, column: 39, scope: !1371)
!1521 = !DILocation(line: 681, column: 44, scope: !1371)
!1522 = !DILocation(line: 681, column: 17, scope: !1371)
!1523 = !DILocation(line: 681, column: 23, scope: !1371)
!1524 = !DILocation(line: 681, column: 23, scope: !1371, atomGroup: 77, atomRank: 2)
!1525 = !DILocation(line: 681, column: 23, scope: !1371, atomGroup: 77, atomRank: 1)
!1526 = !DILocation(line: 682, column: 37, scope: !1371)
!1527 = !DILocation(line: 682, column: 39, scope: !1371)
!1528 = !DILocation(line: 682, column: 23, scope: !1371)
!1529 = !DILocation(line: 682, column: 23, scope: !1371, atomGroup: 78, atomRank: 2)
!1530 = !DILocation(line: 683, column: 12, scope: !1371)
!1531 = !DILocation(line: 683, column: 17, scope: !1371, atomGroup: 79, atomRank: 1)
!1532 = !DILocation(line: 685, column: 23, scope: !1371, atomGroup: 81, atomRank: 1)
!1533 = !DILocalVariable(name: "p", arg: 1, scope: !1534, file: !119, line: 544, type: !1537)
!1534 = distinct !DISubprogram(name: "EftTOt_Add", scope: !119, file: !119, line: 544, type: !1535, scopeLine: 544, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1538, keyInstructions: true)
!1535 = !DISubroutineType(types: !1536)
!1536 = !{null, !1537, !33, !33}
!1537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!1538 = !{!1533, !1539, !1540, !1541}
!1539 = !DILocalVariable(name: "z", arg: 2, scope: !1534, file: !119, line: 544, type: !33)
!1540 = !DILocalVariable(name: "layer", arg: 3, scope: !1534, file: !119, line: 544, type: !33)
!1541 = !DILocalVariable(name: "e", scope: !1534, file: !119, line: 545, type: !1542)
!1542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1543, size: 32)
!1543 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !99, line: 30, baseType: !1544)
!1544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !99, line: 27, size: 64, elements: !1545)
!1545 = !{!1546, !1547}
!1546 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1544, file: !99, line: 28, baseType: !97, size: 32)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1544, file: !99, line: 29, baseType: !97, size: 32, offset: 32)
!1548 = !DILocation(line: 0, scope: !1534, inlinedAt: !1549)
!1549 = distinct !DILocation(line: 686, column: 9, scope: !1371)
!1550 = !DILocation(line: 0, scope: !1551, inlinedAt: !1549)
!1551 = distinct !DILexicalBlock(scope: !1534, file: !119, line: 550, column: 9)
!1552 = !DILocation(line: 550, column: 11, scope: !1551, inlinedAt: !1549, atomGroup: 3, atomRank: 1)
!1553 = !DILocation(line: 552, column: 18, scope: !1554, inlinedAt: !1549, atomGroup: 5, atomRank: 1)
!1554 = distinct !DILexicalBlock(scope: !1551, file: !119, line: 552, column: 16)
!1555 = !DILocation(line: 553, column: 14, scope: !1556, inlinedAt: !1549)
!1556 = distinct !DILexicalBlock(scope: !1554, file: !119, line: 552, column: 29)
!1557 = !DILocation(line: 554, column: 5, scope: !1556, inlinedAt: !1549)
!1558 = !DILocation(line: 555, column: 14, scope: !1559, inlinedAt: !1549)
!1559 = distinct !DILexicalBlock(scope: !1554, file: !119, line: 554, column: 12)
!1560 = !DILocation(line: 557, column: 8, scope: !1534, inlinedAt: !1549)
!1561 = !DILocation(line: 557, column: 14, scope: !1534, inlinedAt: !1549)
!1562 = !DILocation(line: 557, column: 19, scope: !1534, inlinedAt: !1549, atomGroup: 8, atomRank: 1)
!1563 = !DILocation(line: 558, column: 13, scope: !1534, inlinedAt: !1549, atomGroup: 9, atomRank: 1)
!1564 = !DILocation(line: 687, column: 9, scope: !1371)
!1565 = !DILocation(line: 688, column: 9, scope: !1371)
!1566 = !DILocation(line: 691, column: 14, scope: !1367, atomGroup: 84, atomRank: 2)
!1567 = !DILocation(line: 691, column: 21, scope: !1367, atomGroup: 85, atomRank: 1)
!1568 = !DILocation(line: 691, column: 5, scope: !1371, atomGroup: 86, atomRank: 1)
!1569 = distinct !{!1569, !1369, !1570}
!1570 = !DILocation(line: 691, column: 25, scope: !1367)
!1571 = !DILocation(line: 692, column: 1, scope: !1293)
!1572 = !DILocation(line: 692, column: 1, scope: !1293, atomGroup: 87, atomRank: 1)
!1573 = !DISubprogram(name: "Vu0Cur_Pop", scope: !119, file: !119, line: 39, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1574 = distinct !DISubprogram(name: "EftStreak_Reset", scope: !119, file: !119, line: 360, type: !120, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1575, keyInstructions: true)
!1575 = !{!1576, !1577}
!1576 = !DILocalVariable(name: "task", arg: 1, scope: !1574, file: !119, line: 360, type: !122)
!1577 = !DILocalVariable(name: "w", scope: !1574, file: !119, line: 361, type: !364)
!1578 = !DILocation(line: 0, scope: !1574)
!1579 = !DILocation(line: 361, column: 46, scope: !1574)
!1580 = !DILocation(line: 361, column: 46, scope: !1574, atomGroup: 1, atomRank: 2)
!1581 = !DILocation(line: 363, column: 8, scope: !1574)
!1582 = !DILocation(line: 363, column: 14, scope: !1574)
!1583 = !DILocation(line: 363, column: 14, scope: !1574, atomGroup: 2, atomRank: 2)
!1584 = !DILocation(line: 363, column: 14, scope: !1574, atomGroup: 2, atomRank: 1)
!1585 = !DILocation(line: 364, column: 5, scope: !1574)
!1586 = !DILocation(line: 365, column: 1, scope: !1574, atomGroup: 3, atomRank: 1)
!1587 = distinct !DISubprogram(name: "EftStreak_Term", scope: !119, file: !119, line: 368, type: !120, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1588, keyInstructions: true)
!1588 = !{!1589, !1590, !1591}
!1589 = !DILocalVariable(name: "task", arg: 1, scope: !1587, file: !119, line: 368, type: !122)
!1590 = !DILocalVariable(name: "w", scope: !1587, file: !119, line: 369, type: !364)
!1591 = !DILocalVariable(name: "s", scope: !1587, file: !119, line: 370, type: !388)
!1592 = !DILocation(line: 0, scope: !1587)
!1593 = !DILocation(line: 369, column: 46, scope: !1587)
!1594 = !DILocation(line: 369, column: 46, scope: !1587, atomGroup: 1, atomRank: 2)
!1595 = !DILocation(line: 372, column: 17, scope: !1587)
!1596 = !DILocation(line: 372, scope: !1587, atomGroup: 153, atomRank: 2)
!1597 = !DILocation(line: 372, column: 25, scope: !1598, atomGroup: 154, atomRank: 1)
!1598 = distinct !DILexicalBlock(scope: !1587, file: !119, line: 372, column: 5)
!1599 = !DILocation(line: 372, column: 5, scope: !1587, atomGroup: 155, atomRank: 1)
!1600 = !DILocation(line: 373, column: 12, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1598, file: !119, line: 372, column: 44)
!1602 = !DILocation(line: 373, column: 18, scope: !1601, atomGroup: 5, atomRank: 1)
!1603 = !DILocation(line: 372, column: 38, scope: !1598)
!1604 = !DILocation(line: 372, scope: !1587, atomGroup: 2, atomRank: 2)
!1605 = !DILocation(line: 372, column: 25, scope: !1598, atomGroup: 3, atomRank: 1)
!1606 = !DILocation(line: 372, column: 5, scope: !1587, atomGroup: 4, atomRank: 1)
!1607 = distinct !{!1607, !1608, !1609}
!1608 = !DILocation(line: 372, column: 5, scope: !1587)
!1609 = !DILocation(line: 374, column: 5, scope: !1587)
!1610 = !DILocation(line: 375, column: 12, scope: !1587)
!1611 = !DILocation(line: 375, column: 5, scope: !1587)
!1612 = !DILocation(line: 376, column: 1, scope: !1587, atomGroup: 8, atomRank: 1)
!1613 = !DILocation(line: 409, column: 9, scope: !650)
!1614 = !DILocation(line: 409, column: 21, scope: !650)
!1615 = !DILocation(line: 409, column: 26, scope: !650)
!1616 = !DILocation(line: 409, column: 31, scope: !650, atomGroup: 1, atomRank: 2)
!1617 = !DILocation(line: 409, column: 31, scope: !650, atomGroup: 1, atomRank: 1)
!1618 = !DILocation(line: 410, column: 31, scope: !665, atomGroup: 2, atomRank: 1)
!1619 = !DILocation(line: 412, column: 9, scope: !651)
!1620 = !DILocation(line: 412, column: 21, scope: !651)
!1621 = !DILocation(line: 412, column: 26, scope: !651, atomGroup: 3, atomRank: 2)
!1622 = !DILocation(line: 411, column: 5, scope: !665)
!1623 = !DILocation(line: 412, column: 26, scope: !651)
!1624 = !DILocation(line: 0, scope: !651)
!1625 = !DILocation(line: 413, column: 5, scope: !651)
!1626 = !DILocation(line: 414, column: 41, scope: !658, atomGroup: 4, atomRank: 2)
!1627 = !DILocation(line: 0, scope: !658)
!1628 = !DILocation(line: 416, column: 10, scope: !658, atomGroup: 5, atomRank: 2)
!1629 = !DILocation(line: 417, column: 15, scope: !677, atomGroup: 6, atomRank: 2)
!1630 = !DILocation(line: 417, column: 15, scope: !677, atomGroup: 6, atomRank: 1)
!1631 = !DILocation(line: 420, column: 16, scope: !680)
!1632 = !DILocation(line: 420, column: 22, scope: !680, atomGroup: 8, atomRank: 2)
!1633 = !DILocation(line: 420, column: 22, scope: !680, atomGroup: 8, atomRank: 1)
!1634 = !DILocation(line: 421, column: 35, scope: !684, atomGroup: 9, atomRank: 1)
!1635 = !DILocation(line: 422, column: 20, scope: !684, atomGroup: 10, atomRank: 2)
!1636 = !DILocation(line: 424, column: 16, scope: !651, atomGroup: 11, atomRank: 1)
!1637 = !DILocation(line: 424, column: 5, scope: !658, atomGroup: 12, atomRank: 1)
!1638 = distinct !{!1638, !1625, !1639}
!1639 = !DILocation(line: 424, column: 40, scope: !651)
!1640 = !DILocation(line: 426, column: 1, scope: !651, atomGroup: 14, atomRank: 1)
!1641 = distinct !DISubprogram(name: "EftStreak_Roll", scope: !119, file: !119, line: 429, type: !1642, scopeLine: 429, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1644, keyInstructions: true)
!1642 = !DISubroutineType(types: !1643)
!1643 = !{null, !654, !593, !9}
!1644 = !{!1645, !1646, !1647, !1648}
!1645 = !DILocalVariable(name: "s", arg: 1, scope: !1641, file: !119, line: 429, type: !654)
!1646 = !DILocalVariable(name: "w", arg: 2, scope: !1641, file: !119, line: 429, type: !593)
!1647 = !DILocalVariable(name: "offset", arg: 3, scope: !1641, file: !119, line: 429, type: !9)
!1648 = !DILocalVariable(name: "def", scope: !1641, file: !119, line: 430, type: !3)
!1649 = !DILocation(line: 0, scope: !1641)
!1650 = !DILocation(line: 430, column: 44, scope: !1641, atomGroup: 1, atomRank: 2)
!1651 = !DILocation(line: 432, column: 78, scope: !1641)
!1652 = !DILocation(line: 432, column: 88, scope: !1641)
!1653 = !DILocation(line: 432, column: 75, scope: !1641)
!1654 = !DILocation(line: 432, column: 50, scope: !1641)
!1655 = !DILocation(line: 432, column: 5, scope: !1641)
!1656 = !DILocation(line: 433, column: 37, scope: !1641)
!1657 = !DILocation(line: 433, column: 68, scope: !1641)
!1658 = !DILocation(line: 433, column: 61, scope: !1641)
!1659 = !DILocation(line: 433, column: 16, scope: !1641, atomGroup: 2, atomRank: 2)
!1660 = !DILocation(line: 433, column: 8, scope: !1641)
!1661 = !DILocation(line: 433, column: 14, scope: !1641, atomGroup: 2, atomRank: 1)
!1662 = !DILocation(line: 434, column: 38, scope: !1641)
!1663 = !DILocation(line: 434, column: 71, scope: !1641)
!1664 = !DILocation(line: 434, column: 64, scope: !1641)
!1665 = !DILocation(line: 434, column: 17, scope: !1641, atomGroup: 3, atomRank: 2)
!1666 = !DILocation(line: 434, column: 8, scope: !1641)
!1667 = !DILocation(line: 434, column: 15, scope: !1641, atomGroup: 3, atomRank: 1)
!1668 = !DILocation(line: 435, column: 35, scope: !1641)
!1669 = !DILocation(line: 435, column: 62, scope: !1641)
!1670 = !DILocation(line: 435, column: 55, scope: !1641)
!1671 = !DILocation(line: 435, column: 14, scope: !1641, atomGroup: 4, atomRank: 2)
!1672 = !DILocation(line: 435, column: 8, scope: !1641)
!1673 = !DILocation(line: 435, column: 12, scope: !1641, atomGroup: 4, atomRank: 1)
!1674 = !DILocation(line: 436, column: 37, scope: !1641)
!1675 = !DILocation(line: 436, column: 68, scope: !1641)
!1676 = !DILocation(line: 436, column: 61, scope: !1641)
!1677 = !DILocation(line: 436, column: 16, scope: !1641, atomGroup: 5, atomRank: 2)
!1678 = !DILocation(line: 436, column: 8, scope: !1641)
!1679 = !DILocation(line: 436, column: 14, scope: !1641, atomGroup: 5, atomRank: 1)
!1680 = !DILocation(line: 437, column: 36, scope: !1641)
!1681 = !DILocation(line: 437, column: 65, scope: !1641)
!1682 = !DILocation(line: 437, column: 58, scope: !1641)
!1683 = !DILocation(line: 437, column: 15, scope: !1641)
!1684 = !DILocation(line: 437, column: 76, scope: !1641, atomGroup: 6, atomRank: 2)
!1685 = !DILocation(line: 437, column: 8, scope: !1641)
!1686 = !DILocation(line: 437, column: 13, scope: !1641, atomGroup: 6, atomRank: 1)
!1687 = !DILocation(line: 438, column: 8, scope: !1641)
!1688 = !DILocation(line: 438, column: 13, scope: !1641, atomGroup: 7, atomRank: 1)
!1689 = !DILocation(line: 439, column: 46, scope: !1641)
!1690 = !DILocation(line: 439, column: 16, scope: !1641, atomGroup: 8, atomRank: 2)
!1691 = !DILocation(line: 439, column: 8, scope: !1641)
!1692 = !DILocation(line: 439, column: 14, scope: !1641, atomGroup: 8, atomRank: 1)
!1693 = !DILocation(line: 440, column: 8, scope: !1641)
!1694 = !DILocation(line: 440, column: 15, scope: !1641, atomGroup: 9, atomRank: 1)
!1695 = !DILocation(line: 441, column: 1, scope: !1641, atomGroup: 10, atomRank: 1)
!1696 = !DISubprogram(name: "Rand_FloatRange", scope: !119, file: !119, line: 23, type: !1697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1697 = !DISubroutineType(types: !1698)
!1698 = !{!9, !9, !9}
!1699 = !DISubprogram(name: "ClipVtx_Set", scope: !119, file: !119, line: 41, type: !1700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1700 = !DISubroutineType(types: !1701)
!1701 = !{null, !1702, !1178, !1178, !1178}
!1702 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1238, size: 64)
!1703 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !119, file: !119, line: 60, type: !1704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1704 = !DISubroutineType(types: !1705)
!1705 = !{null, !1702, !33, !33, !33, !33, !33, !51, !9}
!1706 = !DISubprogram(name: "Vec3_Div", scope: !119, file: !119, line: 42, type: !1213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1707 = !DISubprogram(name: "Vec4_ToInt", scope: !119, file: !119, line: 43, type: !1708, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1708 = !DISubroutineType(types: !1709)
!1709 = !{null, !1204, !1178}
!1710 = !DISubprogram(name: "Vec3_Add", scope: !119, file: !119, line: 27, type: !1189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1711 = !DISubprogram(name: "EftVram_AddImage", scope: !119, file: !119, line: 55, type: !1712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1712 = !DISubroutineType(types: !1713)
!1713 = !{!51, !1714, !33, !33}
!1714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!1715 = !DISubprogram(name: "EftVram_AddClut", scope: !119, file: !119, line: 56, type: !1716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1716 = !DISubroutineType(types: !1717)
!1717 = !{!51, !1714}
!1718 = distinct !DISubprogram(name: "EftStreak_Start", scope: !119, file: !119, line: 714, type: !1719, scopeLine: 714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1721, keyInstructions: true)
!1719 = !DISubroutineType(types: !1720)
!1720 = !{!122, !33, !33, !33, !9}
!1721 = !{!1722, !1723, !1724, !1725, !1726}
!1722 = !DILocalVariable(name: "objId", arg: 1, scope: !1718, file: !119, line: 714, type: !33)
!1723 = !DILocalVariable(name: "kind", arg: 2, scope: !1718, file: !119, line: 714, type: !33)
!1724 = !DILocalVariable(name: "color", arg: 3, scope: !1718, file: !119, line: 714, type: !33)
!1725 = !DILocalVariable(name: "angle", arg: 4, scope: !1718, file: !119, line: 714, type: !9)
!1726 = !DILocalVariable(name: "arg", scope: !1718, file: !119, line: 715, type: !350)
!1727 = distinct !DIAssignID()
!1728 = !DILocation(line: 0, scope: !1718)
!1729 = !DILocation(line: 715, column: 5, scope: !1718)
!1730 = !DILocation(line: 717, column: 9, scope: !1731)
!1731 = distinct !DILexicalBlock(scope: !1718, file: !119, line: 717, column: 9)
!1732 = !DILocation(line: 717, column: 20, scope: !1731, atomGroup: 1, atomRank: 2)
!1733 = !DILocation(line: 717, column: 20, scope: !1731, atomGroup: 1, atomRank: 1)
!1734 = !DILocation(line: 720, column: 21, scope: !1735)
!1735 = distinct !DILexicalBlock(scope: !1718, file: !119, line: 720, column: 9)
!1736 = !DILocation(line: 720, column: 25, scope: !1735, atomGroup: 3, atomRank: 2)
!1737 = !DILocation(line: 720, column: 25, scope: !1735, atomGroup: 3, atomRank: 1)
!1738 = !DILocation(line: 723, column: 26, scope: !1739)
!1739 = distinct !DILexicalBlock(scope: !1718, file: !119, line: 723, column: 9)
!1740 = !DILocation(line: 723, column: 31, scope: !1739, atomGroup: 5, atomRank: 2)
!1741 = !DILocation(line: 723, column: 31, scope: !1739, atomGroup: 5, atomRank: 1)
!1742 = !DILocation(line: 729, column: 32, scope: !1718)
!1743 = !DILocation(line: 729, column: 15, scope: !1718)
!1744 = !DILocation(line: 729, column: 15, scope: !1718, atomGroup: 9, atomRank: 2)
!1745 = !DILocation(line: 729, column: 13, scope: !1718, atomGroup: 9, atomRank: 1)
!1746 = distinct !DIAssignID()
!1747 = !DILocation(line: 730, column: 35, scope: !1718)
!1748 = !DILocation(line: 730, column: 35, scope: !1718, atomGroup: 10, atomRank: 2)
!1749 = !DILocation(line: 730, column: 9, scope: !1718)
!1750 = !DILocation(line: 730, column: 16, scope: !1718, atomGroup: 10, atomRank: 1)
!1751 = distinct !DIAssignID()
!1752 = !DILocation(line: 731, column: 9, scope: !1718)
!1753 = !DILocation(line: 731, column: 15, scope: !1718, atomGroup: 11, atomRank: 1)
!1754 = distinct !DIAssignID()
!1755 = !DILocation(line: 732, column: 9, scope: !1718)
!1756 = !DILocation(line: 732, column: 14, scope: !1718, atomGroup: 12, atomRank: 1)
!1757 = distinct !DIAssignID()
!1758 = !DILocation(line: 733, column: 9, scope: !1718)
!1759 = !DILocation(line: 733, column: 15, scope: !1718, atomGroup: 13, atomRank: 1)
!1760 = distinct !DIAssignID()
!1761 = !DILocation(line: 734, column: 9, scope: !1718)
!1762 = !DILocation(line: 734, column: 17, scope: !1718, atomGroup: 14, atomRank: 1)
!1763 = distinct !DIAssignID()
!1764 = !DILocation(line: 735, column: 15, scope: !1765, atomGroup: 15, atomRank: 2)
!1765 = distinct !DILexicalBlock(scope: !1718, file: !119, line: 735, column: 9)
!1766 = !DILocation(line: 0, scope: !1765)
!1767 = !DILocation(line: 735, column: 15, scope: !1765, atomGroup: 15, atomRank: 1)
!1768 = distinct !DIAssignID()
!1769 = !DILocation(line: 742, column: 32, scope: !1718)
!1770 = !DILocation(line: 742, column: 12, scope: !1718, atomGroup: 20, atomRank: 2)
!1771 = !DILocation(line: 742, column: 5, scope: !1718, atomGroup: 20, atomRank: 1)
!1772 = !DILocation(line: 743, column: 1, scope: !1718)
!1773 = !DILocation(line: 743, column: 1, scope: !1718, atomGroup: 21, atomRank: 1)
!1774 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !119, file: !119, line: 53, type: !1775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1775 = !DISubroutineType(types: !1776)
!1776 = !{!122, !288, !288, !288}
!1777 = distinct !DISubprogram(name: "EftStreak_Stop", scope: !119, file: !119, line: 748, type: !120, scopeLine: 748, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1778, keyInstructions: true)
!1778 = !{!1779, !1780}
!1779 = !DILocalVariable(name: "task", arg: 1, scope: !1777, file: !119, line: 748, type: !122)
!1780 = !DILocalVariable(name: "w", scope: !1777, file: !119, line: 749, type: !364)
!1781 = !DILocation(line: 0, scope: !1777)
!1782 = !DILocation(line: 751, column: 9, scope: !1783)
!1783 = distinct !DILexicalBlock(scope: !1777, file: !119, line: 751, column: 9)
!1784 = !DILocation(line: 751, column: 20, scope: !1783, atomGroup: 1, atomRank: 2)
!1785 = !DILocation(line: 751, column: 25, scope: !1783, atomGroup: 1, atomRank: 1)
!1786 = !DILocation(line: 751, column: 40, scope: !1783)
!1787 = !DILocation(line: 751, column: 44, scope: !1783, atomGroup: 2, atomRank: 2)
!1788 = !DILocation(line: 751, column: 49, scope: !1783, atomGroup: 2, atomRank: 1)
!1789 = !DILocation(line: 752, column: 22, scope: !1790)
!1790 = distinct !DILexicalBlock(scope: !1791, file: !119, line: 752, column: 13)
!1791 = distinct !DILexicalBlock(scope: !1783, file: !119, line: 751, column: 63)
!1792 = !DILocation(line: 752, column: 14, scope: !1790)
!1793 = !DILocation(line: 752, column: 29, scope: !1790, atomGroup: 4, atomRank: 2)
!1794 = !DILocation(line: 752, column: 13, scope: !1790, atomGroup: 4, atomRank: 1)
!1795 = !DILocation(line: 753, column: 23, scope: !1796)
!1796 = distinct !DILexicalBlock(scope: !1790, file: !119, line: 752, column: 51)
!1797 = !DILocation(line: 753, column: 23, scope: !1796, atomGroup: 5, atomRank: 2)
!1798 = !DILocation(line: 754, column: 19, scope: !1799, atomGroup: 6, atomRank: 2)
!1799 = distinct !DILexicalBlock(scope: !1796, file: !119, line: 754, column: 17)
!1800 = !DILocation(line: 754, column: 19, scope: !1799, atomGroup: 6, atomRank: 1)
!1801 = !DILocation(line: 755, column: 24, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1803, file: !119, line: 755, column: 21)
!1803 = distinct !DILexicalBlock(scope: !1799, file: !119, line: 754, column: 25)
!1804 = !DILocation(line: 755, column: 30, scope: !1802)
!1805 = !DILocation(line: 755, column: 30, scope: !1802, atomGroup: 7, atomRank: 2)
!1806 = !DILocation(line: 755, column: 30, scope: !1802, atomGroup: 7, atomRank: 1)
!1807 = !DILocation(line: 756, column: 30, scope: !1808, atomGroup: 8, atomRank: 2)
!1808 = distinct !DILexicalBlock(scope: !1802, file: !119, line: 755, column: 39)
!1809 = !DILocation(line: 756, column: 30, scope: !1808, atomGroup: 8, atomRank: 1)
!1810 = !DILocation(line: 757, column: 17, scope: !1808)
!1811 = !DILocation(line: 761, column: 1, scope: !1777, atomGroup: 9, atomRank: 1)
!1812 = distinct !DISubprogram(name: "EftStreak_SetPos", scope: !119, file: !119, line: 764, type: !1813, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1815, keyInstructions: true)
!1813 = !DISubroutineType(types: !1814)
!1814 = !{null, !122, !39}
!1815 = !{!1816, !1817, !1818}
!1816 = !DILocalVariable(name: "task", arg: 1, scope: !1812, file: !119, line: 764, type: !122)
!1817 = !DILocalVariable(name: "pos", arg: 2, scope: !1812, file: !119, line: 764, type: !39)
!1818 = !DILocalVariable(name: "w", scope: !1812, file: !119, line: 765, type: !364)
!1819 = !DILocation(line: 0, scope: !1812)
!1820 = !DILocation(line: 767, column: 9, scope: !1821)
!1821 = distinct !DILexicalBlock(scope: !1812, file: !119, line: 767, column: 9)
!1822 = !DILocation(line: 767, column: 20, scope: !1821, atomGroup: 1, atomRank: 2)
!1823 = !DILocation(line: 767, column: 25, scope: !1821, atomGroup: 1, atomRank: 1)
!1824 = !DILocation(line: 767, column: 40, scope: !1821)
!1825 = !DILocation(line: 767, column: 44, scope: !1821, atomGroup: 2, atomRank: 2)
!1826 = !DILocation(line: 767, column: 49, scope: !1821, atomGroup: 2, atomRank: 1)
!1827 = !DILocation(line: 768, column: 22, scope: !1828)
!1828 = distinct !DILexicalBlock(scope: !1829, file: !119, line: 768, column: 13)
!1829 = distinct !DILexicalBlock(scope: !1821, file: !119, line: 767, column: 63)
!1830 = !DILocation(line: 768, column: 14, scope: !1828)
!1831 = !DILocation(line: 768, column: 29, scope: !1828, atomGroup: 4, atomRank: 2)
!1832 = !DILocation(line: 768, column: 13, scope: !1828, atomGroup: 4, atomRank: 1)
!1833 = !DILocation(line: 769, column: 23, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1828, file: !119, line: 768, column: 51)
!1835 = !DILocation(line: 769, column: 23, scope: !1834, atomGroup: 5, atomRank: 2)
!1836 = !DILocation(line: 770, column: 19, scope: !1837, atomGroup: 6, atomRank: 2)
!1837 = distinct !DILexicalBlock(scope: !1834, file: !119, line: 770, column: 17)
!1838 = !DILocation(line: 770, column: 19, scope: !1837, atomGroup: 6, atomRank: 1)
!1839 = !DILocation(line: 771, column: 24, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1841, file: !119, line: 771, column: 21)
!1841 = distinct !DILexicalBlock(scope: !1837, file: !119, line: 770, column: 25)
!1842 = !DILocation(line: 771, column: 30, scope: !1840)
!1843 = !DILocation(line: 771, column: 30, scope: !1840, atomGroup: 7, atomRank: 2)
!1844 = !DILocation(line: 771, column: 30, scope: !1840, atomGroup: 7, atomRank: 1)
!1845 = !DILocation(line: 772, column: 59, scope: !1846)
!1846 = distinct !DILexicalBlock(scope: !1840, file: !119, line: 771, column: 39)
!1847 = !DILocation(line: 772, column: 31, scope: !1846)
!1848 = !DILocation(line: 772, column: 21, scope: !1846)
!1849 = !DILocation(line: 773, column: 30, scope: !1846)
!1850 = !DILocation(line: 773, column: 30, scope: !1846, atomGroup: 8, atomRank: 2)
!1851 = !DILocation(line: 773, column: 30, scope: !1846, atomGroup: 8, atomRank: 1)
!1852 = !DILocation(line: 774, column: 17, scope: !1846)
!1853 = !DILocation(line: 778, column: 1, scope: !1812, atomGroup: 9, atomRank: 1)
!1854 = distinct !DISubprogram(name: "EftStreak_SetCover", scope: !119, file: !119, line: 781, type: !1855, scopeLine: 781, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1857, keyInstructions: true)
!1855 = !DISubroutineType(types: !1856)
!1856 = !{null, !122, !9}
!1857 = !{!1858, !1859, !1860}
!1858 = !DILocalVariable(name: "task", arg: 1, scope: !1854, file: !119, line: 781, type: !122)
!1859 = !DILocalVariable(name: "cover", arg: 2, scope: !1854, file: !119, line: 781, type: !9)
!1860 = !DILocalVariable(name: "w", scope: !1854, file: !119, line: 782, type: !364)
!1861 = !DILocation(line: 0, scope: !1854)
!1862 = !DILocation(line: 784, column: 9, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1854, file: !119, line: 784, column: 9)
!1864 = !DILocation(line: 784, column: 20, scope: !1863, atomGroup: 1, atomRank: 2)
!1865 = !DILocation(line: 784, column: 25, scope: !1863, atomGroup: 1, atomRank: 1)
!1866 = !DILocation(line: 784, column: 40, scope: !1863)
!1867 = !DILocation(line: 784, column: 44, scope: !1863, atomGroup: 2, atomRank: 2)
!1868 = !DILocation(line: 784, column: 49, scope: !1863, atomGroup: 2, atomRank: 1)
!1869 = !DILocation(line: 785, column: 22, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1871, file: !119, line: 785, column: 13)
!1871 = distinct !DILexicalBlock(scope: !1863, file: !119, line: 784, column: 63)
!1872 = !DILocation(line: 785, column: 14, scope: !1870)
!1873 = !DILocation(line: 785, column: 29, scope: !1870, atomGroup: 4, atomRank: 2)
!1874 = !DILocation(line: 785, column: 13, scope: !1870, atomGroup: 4, atomRank: 1)
!1875 = !DILocation(line: 786, column: 23, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1870, file: !119, line: 785, column: 51)
!1877 = !DILocation(line: 786, column: 23, scope: !1876, atomGroup: 5, atomRank: 2)
!1878 = !DILocation(line: 787, column: 19, scope: !1879, atomGroup: 6, atomRank: 2)
!1879 = distinct !DILexicalBlock(scope: !1876, file: !119, line: 787, column: 17)
!1880 = !DILocation(line: 787, column: 19, scope: !1879, atomGroup: 6, atomRank: 1)
!1881 = !DILocation(line: 788, column: 24, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1883, file: !119, line: 788, column: 21)
!1883 = distinct !DILexicalBlock(scope: !1879, file: !119, line: 787, column: 25)
!1884 = !DILocation(line: 788, column: 30, scope: !1882)
!1885 = !DILocation(line: 788, column: 30, scope: !1882, atomGroup: 7, atomRank: 2)
!1886 = !DILocation(line: 788, column: 30, scope: !1882, atomGroup: 7, atomRank: 1)
!1887 = !DILocation(line: 789, column: 24, scope: !1888)
!1888 = distinct !DILexicalBlock(scope: !1882, file: !119, line: 788, column: 39)
!1889 = !DILocation(line: 789, column: 30, scope: !1888, atomGroup: 8, atomRank: 1)
!1890 = !DILocation(line: 790, column: 17, scope: !1888)
!1891 = !DILocation(line: 794, column: 1, scope: !1854, atomGroup: 9, atomRank: 1)
!1892 = distinct !DISubprogram(name: "EftStreak_IsAlive", scope: !119, file: !119, line: 797, type: !1893, scopeLine: 797, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1895, keyInstructions: true)
!1893 = !DISubroutineType(types: !1894)
!1894 = !{!33, !122}
!1895 = !{!1896, !1897}
!1896 = !DILocalVariable(name: "task", arg: 1, scope: !1892, file: !119, line: 797, type: !122)
!1897 = !DILocalVariable(name: "w", scope: !1892, file: !119, line: 798, type: !364)
!1898 = !DILocation(line: 0, scope: !1892)
!1899 = !DILocation(line: 800, column: 9, scope: !1900)
!1900 = distinct !DILexicalBlock(scope: !1892, file: !119, line: 800, column: 9)
!1901 = !DILocation(line: 800, column: 20, scope: !1900, atomGroup: 1, atomRank: 2)
!1902 = !DILocation(line: 800, column: 20, scope: !1900, atomGroup: 1, atomRank: 1)
!1903 = !DILocation(line: 803, column: 21, scope: !1904)
!1904 = distinct !DILexicalBlock(scope: !1892, file: !119, line: 803, column: 9)
!1905 = !DILocation(line: 803, column: 25, scope: !1904, atomGroup: 3, atomRank: 2)
!1906 = !DILocation(line: 803, column: 25, scope: !1904, atomGroup: 3, atomRank: 1)
!1907 = !DILocation(line: 809, column: 19, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1892, file: !119, line: 809, column: 9)
!1909 = !DILocation(line: 809, column: 11, scope: !1908)
!1910 = !DILocation(line: 809, column: 26, scope: !1908, atomGroup: 7, atomRank: 2)
!1911 = !DILocation(line: 809, column: 9, scope: !1908, atomGroup: 7, atomRank: 1)
!1912 = !DILocation(line: 812, column: 15, scope: !1892)
!1913 = !DILocation(line: 812, column: 15, scope: !1892, atomGroup: 9, atomRank: 2)
!1914 = !DILocation(line: 813, column: 11, scope: !1915, atomGroup: 10, atomRank: 2)
!1915 = distinct !DILexicalBlock(scope: !1892, file: !119, line: 813, column: 9)
!1916 = !DILocation(line: 813, column: 11, scope: !1915, atomGroup: 10, atomRank: 1)
!1917 = !DILocation(line: 816, column: 12, scope: !1918)
!1918 = distinct !DILexicalBlock(scope: !1892, file: !119, line: 816, column: 9)
!1919 = !DILocation(line: 820, column: 1, scope: !1892, atomGroup: 15, atomRank: 1)
!1920 = distinct !DISubprogram(name: "EftStreak_NopA", scope: !119, file: !119, line: 823, type: !1209, scopeLine: 823, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1921 = !DILocation(line: 824, column: 1, scope: !1920, atomGroup: 1, atomRank: 1)
!1922 = distinct !DISubprogram(name: "EftStreak_NopB", scope: !119, file: !119, line: 826, type: !1209, scopeLine: 826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1923 = !DILocation(line: 827, column: 1, scope: !1922, atomGroup: 1, atomRank: 1)
