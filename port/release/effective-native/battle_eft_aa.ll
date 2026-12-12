; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftGroundSeg = type { i32, i32, i32 }
%struct.EftAaVec = type { float, float, float, float }
%struct.EftAaVec8 = type { float, float, float, float }
%struct.Vec4 = type { float, float, float, float }
%struct.EftBladeDef = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, i32, [8 x i8] }
%struct.EftGroundTexEntry = type { i64, i64 }
%struct.EftAaScr = type { i32, i32, i32, i32 }
%struct.EftAaOtSlot = type { [2 x %struct.EftAaOtEntry] }
%struct.EftAaOtEntry = type { i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftDelaySeArg = type { i32, %struct.anon.0 }
%struct.anon.0 = type { %struct.EftDelaySeDef, i32 }
%struct.EftDelaySeDef = type { i32, i32 }
%struct.EftCharSlot = type { i32, i32 }
%struct.EftBladeTrail = type { [128 x %struct.EftAaVec], [128 x %struct.EftAaVec], [4 x %struct.EftAaVec], [4 x %struct.EftAaVec], [128 x i32], i32, i32, i32, i32, i32, i32, [8 x i8] }

@gEftGndDust = external local_unnamed_addr global i32, align 4
@__const.EftGndDust_SpawnBodyDust.seg = private unnamed_addr constant [10 x %struct.EftGroundSeg] [%struct.EftGroundSeg { i32 3, i32 -1, i32 0 }, %struct.EftGroundSeg { i32 11, i32 8, i32 0 }, %struct.EftGroundSeg { i32 15, i32 12, i32 0 }, %struct.EftGroundSeg { i32 21, i32 -1, i32 0 }, %struct.EftGroundSeg { i32 35, i32 -1, i32 0 }, %struct.EftGroundSeg { i32 18, i32 21, i32 1 }, %struct.EftGroundSeg { i32 32, i32 35, i32 1 }, %struct.EftGroundSeg { i32 8, i32 18, i32 1 }, %struct.EftGroundSeg { i32 12, i32 32, i32 1 }, %struct.EftGroundSeg { i32 48, i32 -1, i32 0 }], align 16
@__const.EftGndDust_SpawnBodyDust.dir = private unnamed_addr constant %struct.EftAaVec { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@__const.EftGndDust_SpawnChip.up = private unnamed_addr constant %struct.EftAaVec8 { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 8
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@D_002EC2C0 = external global %struct.Vec4, align 4
@gEftDelaySe = external local_unnamed_addr global i32, align 4
@gEftDelaySeClass = external global [24 x i8], align 16
@gEftCharSlot = external local_unnamed_addr global i32, align 4
@gEftBlade = external local_unnamed_addr global i32, align 4
@gEftBladeClass = external global [24 x i8], align 16
@gEftBladeDef = external global [8 x %struct.EftBladeDef], align 16
@gEftBladeColor = external global [32 x i8], align 16
@__const.EftBlade_Update.blade = private unnamed_addr constant [2 x %struct.EftAaVec] [%struct.EftAaVec { float 0.000000e+00, float 0.000000e+00, float -1.500000e+00, float 1.000000e+00 }, %struct.EftAaVec { float 0.000000e+00, float 0.000000e+00, float -1.050000e+01, float 1.000000e+00 }], align 16
@gEftBlind = external local_unnamed_addr global i32, align 4
@gOtLast = external local_unnamed_addr global i32, align 4
@gEftAnimPartList = external local_unnamed_addr global i32, align 4
@gEftAnimPartClass = external global [24 x i8], align 16
@gEftOrbTail = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGndDust_MoveNode(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !157 {
    #dbg_value(ptr %0, !181, !DIExpression(), !185)
    #dbg_value(ptr %1, !182, !DIExpression(), !185)
    #dbg_value(ptr %2, !183, !DIExpression(), !185)
    #dbg_value(ptr addrspace(271) null, !184, !DIExpression(), !185)
  %4 = icmp eq ptr %2, null, !dbg !186
  br i1 %4, label %9, label %5, !dbg !188

5:                                                ; preds = %3
  %6 = tail call ptr @List_GetNext(ptr noundef nonnull %2) #11, !dbg !189
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !191
    #dbg_value(ptr addrspace(271) %7, !184, !DIExpression(), !185)
  %8 = tail call ptr @List_Remove(ptr noundef %0, ptr noundef nonnull %2) #11, !dbg !192
  tail call void @List_PushBack(ptr noundef %1, ptr noundef nonnull %2) #11, !dbg !193
  br label %9, !dbg !194

9:                                                ; preds = %5, %3
  %10 = phi ptr addrspace(271) [ %7, %5 ], [ null, %3 ], !dbg !185
    #dbg_value(ptr addrspace(271) %10, !184, !DIExpression(), !185)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !195
  ret ptr %11, !dbg !196
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !197 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !200 dso_local ptr @List_Remove(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !203 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @EftGndDust_GetTex(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !206 {
    #dbg_value(ptr %0, !225, !DIExpression(), !228)
    #dbg_value(i32 %1, !226, !DIExpression(), !228)
  %3 = shl nuw i32 1, %1, !dbg !229
    #dbg_value(i32 %3, !227, !DIExpression(), !228)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !230
  %5 = load i32, ptr %4, align 4, !dbg !230
  %6 = and i32 %5, %3, !dbg !232
  %7 = icmp eq i32 %6, 0, !dbg !233
  %8 = sext i32 %1 to i64, !dbg !228
  br i1 %7, label %9, label %14, !dbg !234

9:                                                ; preds = %2
  %10 = getelementptr inbounds %struct.EftGroundTexEntry, ptr %0, i64 %8, !dbg !235
  %11 = tail call i64 @EftVram_AddTex(ptr noundef %10, i32 noundef 1, i32 noundef 0) #11, !dbg !237
  store i64 %11, ptr %10, align 8, !dbg !238
  %12 = load i32, ptr %4, align 4, !dbg !239
  %13 = or i32 %12, %3, !dbg !240
  store i32 %13, ptr %4, align 4, !dbg !241
  br label %14, !dbg !242

14:                                               ; preds = %2, %9
  %15 = getelementptr inbounds %struct.EftGroundTexEntry, ptr %0, i64 %8, !dbg !243
  %16 = load i64, ptr %15, align 8, !dbg !244
  ret i64 %16, !dbg !245
}

; Function Attrs: noimplicitfloat
declare !dbg !246 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_GetLightColors(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !250 {
    #dbg_value(ptr %0, !255, !DIExpression(), !258)
    #dbg_value(ptr %1, !256, !DIExpression(), !258)
  %3 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !259
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !261
  br i1 %4, label %44, label %5, !dbg !262

5:                                                ; preds = %2
  %6 = tail call ptr @BtlStage_GetLightColors() #11, !dbg !263
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !265
    #dbg_value(ptr addrspace(271) %7, !257, !DIExpression(), !258)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !266
  br i1 %8, label %30, label %9, !dbg !268

9:                                                ; preds = %5
  %10 = load i8, ptr addrspace(271) %7, align 1, !dbg !269
  store i8 %10, ptr %0, align 1, !dbg !271
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1, !dbg !272
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !273
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !274
  store i8 %12, ptr %13, align 1, !dbg !275
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !276
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !277
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !278
  store i8 %15, ptr %16, align 1, !dbg !279
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3, !dbg !280
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !281
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3, !dbg !282
  store i8 %18, ptr %19, align 1, !dbg !283
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !284
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !285
  store i8 %21, ptr %1, align 1, !dbg !286
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 5, !dbg !287
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !288
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !289
  store i8 %23, ptr %24, align 1, !dbg !290
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 6, !dbg !291
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !292
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !293
  store i8 %26, ptr %27, align 1, !dbg !294
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7, !dbg !295
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !296
  br label %36, !dbg !297

30:                                               ; preds = %5
  store i8 -128, ptr %0, align 1, !dbg !298
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !300
  store i8 -128, ptr %31, align 1, !dbg !301
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !302
  store i8 -128, ptr %32, align 1, !dbg !303
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3, !dbg !304
  store i8 -128, ptr %33, align 1, !dbg !305
  store i8 -128, ptr %1, align 1, !dbg !306
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !307
  store i8 -128, ptr %34, align 1, !dbg !308
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !309
  store i8 -128, ptr %35, align 1, !dbg !310
  br label %36

36:                                               ; preds = %30, %9
  %37 = phi i8 [ 0, %30 ], [ %29, %9 ], !dbg !311
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !311
  store i8 %37, ptr %38, align 1, !dbg !311
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3, !dbg !312
  %40 = load i8, ptr %39, align 1, !dbg !313
  %41 = add i8 %40, 8, !dbg !314
  store i8 %41, ptr %39, align 1, !dbg !315
  %42 = load i8, ptr %38, align 1, !dbg !316
  %43 = add i8 %42, 8, !dbg !317
  store i8 %43, ptr %38, align 1, !dbg !318
  br label %44, !dbg !319

44:                                               ; preds = %36, %2
  ret void, !dbg !320
}

; Function Attrs: noimplicitfloat
declare !dbg !321 dso_local ptr @BtlStage_GetLightColors() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGndDust_SpawnPiece(ptr noundef %0, ptr noundef %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !324 {
    #dbg_value(ptr %0, !411, !DIExpression(), !419)
    #dbg_value(ptr %1, !412, !DIExpression(), !419)
    #dbg_value(i32 %2, !413, !DIExpression(), !419)
    #dbg_value(float %3, !414, !DIExpression(), !419)
    #dbg_value(float %4, !415, !DIExpression(), !419)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !420
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !421
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !421
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !422
  %10 = tail call ptr @EftGndDust_AllocPart(ptr noundef nonnull %6, ptr noundef %9) #11, !dbg !423
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !424
    #dbg_value(ptr addrspace(271) %11, !416, !DIExpression(), !419)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !425
  br i1 %12, label %88, label %13, !dbg !427

13:                                               ; preds = %5
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !428
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !430
  tail call void @Vec4_Copy(ptr noundef %15, ptr noundef %1) #11, !dbg !431
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !432
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !433
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !434
  tail call void @Vec4_Copy(ptr noundef %17, ptr noundef nonnull %18) #11, !dbg !435
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !436
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !437
  tail call void @Vec4_Set(ptr noundef %20, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02) #11, !dbg !438
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 128, !dbg !439
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !440
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !441
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !442
  %25 = load float, ptr %24, align 4, !dbg !442
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !443
  %27 = load float, ptr %26, align 4, !dbg !443
  %28 = fmul float %25, %27, !dbg !444
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !445
  %30 = load float, ptr %29, align 4, !dbg !445
  %31 = fadd float %28, %30, !dbg !446
  tail call void @Vec3_Scale(ptr noundef %22, ptr noundef nonnull %23, float noundef %31) #11, !dbg !447
  tail call void @Vec3_Normalize(ptr noundef %17, ptr noundef %17) #11, !dbg !448
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 96, !dbg !449
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !450
  tail call void @Vec4_Set(ptr noundef %33, float noundef %3, float noundef %3, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !451
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 112, !dbg !452
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !453
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !454
  %37 = load float, ptr %36, align 4, !dbg !454
  tail call void @Vec4_Set(ptr noundef %35, float noundef %37, float noundef %37, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !455
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 144, !dbg !456
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !457
  %40 = load i32, ptr %39, align 4, !dbg !458
  store i32 %40, ptr addrspace(271) %38, align 4, !dbg !458
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 148, !dbg !459
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !460
  %43 = load i32, ptr %42, align 4, !dbg !461
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !461
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !462
  %45 = load float, ptr %44, align 4, !dbg !462
  %46 = load float, ptr %29, align 4, !dbg !463
  %47 = tail call float @Rand_Float01() #11, !dbg !464
  %48 = fmul float %46, %47, !dbg !465
  %49 = fadd float %45, %48, !dbg !466
  %50 = load float, ptr %26, align 4, !dbg !467
  %51 = fmul float %50, %49, !dbg !468
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 172, !dbg !469
  store float %51, ptr addrspace(271) %52, align 4, !dbg !470
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !471
  %54 = load float, ptr %53, align 4, !dbg !472
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !473
  store float %54, ptr addrspace(271) %55, align 4, !dbg !474
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 62, !dbg !475
  %57 = load i16, ptr %56, align 2, !dbg !476
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 152, !dbg !477
  store i16 %57, ptr addrspace(271) %58, align 4, !dbg !478
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 154, !dbg !479
  store i16 %57, ptr addrspace(271) %59, align 2, !dbg !480
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !481
  %61 = load i16, ptr %60, align 4, !dbg !482
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 158, !dbg !483
  store i16 %61, ptr addrspace(271) %62, align 2, !dbg !484
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 156, !dbg !485
  store i16 %61, ptr addrspace(271) %63, align 4, !dbg !486
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 180, !dbg !487
  store float 1.000000e+00, ptr addrspace(271) %64, align 4, !dbg !488
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 184, !dbg !489
  store float 1.000000e+00, ptr addrspace(271) %65, align 4, !dbg !490
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 164, !dbg !491
  store float %4, ptr addrspace(271) %66, align 4, !dbg !492
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !493
  %68 = load i16, ptr %67, align 4, !dbg !494
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 160, !dbg !495
  store i16 %68, ptr addrspace(271) %69, align 4, !dbg !496
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 66, !dbg !497
  %71 = load i16, ptr %70, align 2, !dbg !497
  %72 = sitofp i16 %71 to float, !dbg !498
  %73 = fmul float %72, 0x3FB9999980000000, !dbg !499
    #dbg_value(float %73, !418, !DIExpression(), !419)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 168, !dbg !500
  store float %73, ptr addrspace(271) %74, align 4, !dbg !501
  %75 = tail call float @Rand_Float01() #11, !dbg !502
  %76 = fcmp ogt float %75, 5.000000e-01, !dbg !503
  %77 = fneg float %73, !dbg !504
  %78 = select i1 %76, float %77, float %73, !dbg !504
  store float %78, ptr addrspace(271) %74, align 4, !dbg !505
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 80, !dbg !506
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !507
  %81 = load float, ptr addrspace(271) %52, align 4, !dbg !508
  tail call void @Vec3_Scale(ptr noundef %80, ptr noundef %17, float noundef %81) #11, !dbg !509
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 188, !dbg !510
  %83 = or i32 %2, 2
  store i32 %83, ptr addrspace(271) %82, align 4, !dbg !511
  %84 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !512
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 25268, !dbg !513
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !514
  %87 = add nsw i32 %86, 1, !dbg !515
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !516
  br label %88, !dbg !517

88:                                               ; preds = %5, %13
  ret ptr %10, !dbg !518
}

; Function Attrs: noimplicitfloat
declare !dbg !519 dso_local ptr @EftGndDust_AllocPart(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !522 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !526 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !529 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !532 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local float @Rand_Float01() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGndDust_SpawnPieceEx(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, i16 noundef %13, i16 noundef %14, i16 noundef %15, float noundef %16, float noundef %17, i32 noundef %18) local_unnamed_addr #0 !dbg !536 {
    #dbg_value(ptr %0, !541, !DIExpression(), !561)
    #dbg_value(ptr %1, !542, !DIExpression(), !561)
    #dbg_value(ptr %2, !543, !DIExpression(), !561)
    #dbg_value(ptr %3, !544, !DIExpression(), !561)
    #dbg_value(ptr %4, !545, !DIExpression(), !561)
    #dbg_value(float %5, !546, !DIExpression(), !561)
    #dbg_value(float %6, !547, !DIExpression(), !561)
    #dbg_value(float %7, !548, !DIExpression(), !561)
    #dbg_value(float %8, !549, !DIExpression(), !561)
    #dbg_value(float %9, !550, !DIExpression(), !561)
    #dbg_value(float %10, !551, !DIExpression(), !561)
    #dbg_value(float %11, !552, !DIExpression(), !561)
    #dbg_value(float %12, !553, !DIExpression(), !561)
    #dbg_value(i16 %13, !554, !DIExpression(), !561)
    #dbg_value(i16 %14, !555, !DIExpression(), !561)
    #dbg_value(i16 %15, !556, !DIExpression(), !561)
    #dbg_value(float %16, !557, !DIExpression(), !561)
    #dbg_value(float %17, !558, !DIExpression(), !561)
    #dbg_value(i32 %18, !559, !DIExpression(), !561)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !562
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !563
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !563
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !564
  %24 = tail call ptr @EftGndDust_AllocPart(ptr noundef nonnull %20, ptr noundef %23) #11, !dbg !565
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !566
    #dbg_value(ptr addrspace(271) %25, !560, !DIExpression(), !561)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !567
  br i1 %26, label %69, label %27, !dbg !569

27:                                               ; preds = %19
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !570
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !572
  tail call void @Vec4_Copy(ptr noundef %29, ptr noundef %1) #11, !dbg !573
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !574
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !575
  tail call void @Vec4_Copy(ptr noundef %31, ptr noundef %2) #11, !dbg !576
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !577
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !578
  tail call void @Vec4_Set(ptr noundef %33, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02) #11, !dbg !579
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !580
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !581
  %36 = fneg float %17, !dbg !582
  tail call void @Vec4_Set(ptr noundef %35, float noundef 0.000000e+00, float noundef %36, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !583
  tail call void @Vec3_Normalize(ptr noundef %31, ptr noundef %31) #11, !dbg !584
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 96, !dbg !585
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !586
  tail call void @Vec4_Set(ptr noundef %38, float noundef %5, float noundef %6, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !587
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 112, !dbg !588
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !589
  tail call void @Vec4_Set(ptr noundef %40, float noundef %7, float noundef %8, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !590
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 144, !dbg !591
  %42 = load i32, ptr %3, align 1, !dbg !592
  store i32 %42, ptr addrspace(271) %41, align 4, !dbg !592
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 148, !dbg !593
  %44 = load i32, ptr %4, align 1, !dbg !594
  store i32 %44, ptr addrspace(271) %43, align 4, !dbg !594
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 172, !dbg !595
  store float %9, ptr addrspace(271) %45, align 4, !dbg !596
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 176, !dbg !597
  store float %10, ptr addrspace(271) %46, align 4, !dbg !598
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 152, !dbg !599
  store i16 %13, ptr addrspace(271) %47, align 4, !dbg !600
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 158, !dbg !601
  store i16 %14, ptr addrspace(271) %48, align 2, !dbg !602
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 154, !dbg !603
  store i16 %13, ptr addrspace(271) %49, align 2, !dbg !604
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 156, !dbg !605
  store i16 %14, ptr addrspace(271) %50, align 4, !dbg !606
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 180, !dbg !607
  store float 1.000000e+00, ptr addrspace(271) %51, align 4, !dbg !608
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 184, !dbg !609
  store float %16, ptr addrspace(271) %52, align 4, !dbg !610
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 164, !dbg !611
  store float %11, ptr addrspace(271) %53, align 4, !dbg !612
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 160, !dbg !613
  store i16 %15, ptr addrspace(271) %54, align 4, !dbg !614
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 168, !dbg !615
  store float %12, ptr addrspace(271) %55, align 4, !dbg !616
  %56 = tail call float @Rand_Float01() #11, !dbg !617
  %57 = fcmp ogt float %56, 5.000000e-01, !dbg !618
  %58 = fneg float %12, !dbg !619
  %59 = select i1 %57, float %58, float %12, !dbg !619
  store float %59, ptr addrspace(271) %55, align 4, !dbg !620
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 80, !dbg !621
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !622
  %62 = load float, ptr addrspace(271) %45, align 4, !dbg !623
  tail call void @Vec3_Scale(ptr noundef %61, ptr noundef %31, float noundef %62) #11, !dbg !624
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 188, !dbg !625
  %64 = or i32 %18, 2
  store i32 %64, ptr addrspace(271) %63, align 4, !dbg !626
  %65 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !627
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 25268, !dbg !628
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !629
  %68 = add nsw i32 %67, 1, !dbg !630
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !631
  br label %69, !dbg !632

69:                                               ; preds = %19, %27
  ret ptr %24, !dbg !633
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnBodyDust(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !634 {
  %4 = alloca %struct.EftAaVec, align 16, !DIAssignID !683
    #dbg_assign(i1 poison, !651, !DIExpression(), !683, ptr %4, !DIExpression(), !684)
  %5 = alloca %struct.EftAaVec, align 16, !DIAssignID !685
    #dbg_assign(i1 poison, !652, !DIExpression(), !685, ptr %5, !DIExpression(), !684)
  %6 = alloca %struct.EftAaVec, align 16, !DIAssignID !686
    #dbg_assign(i1 poison, !653, !DIExpression(), !686, ptr %6, !DIExpression(), !684)
  %7 = alloca %struct.EftAaVec, align 16, !DIAssignID !687
    #dbg_assign(i1 poison, !654, !DIExpression(), !687, ptr %7, !DIExpression(), !684)
  %8 = alloca %struct.EftAaVec, align 16, !DIAssignID !688
    #dbg_assign(i1 poison, !655, !DIExpression(), !688, ptr %8, !DIExpression(), !684)
  %9 = alloca %struct.EftAaVec, align 16, !DIAssignID !689
    #dbg_assign(i1 poison, !656, !DIExpression(), !689, ptr %9, !DIExpression(), !684)
  %10 = alloca %struct.EftAaVec, align 16, !DIAssignID !690
    #dbg_assign(i1 poison, !657, !DIExpression(), !690, ptr %10, !DIExpression(), !684)
  %11 = alloca %struct.EftAaVec, align 16, !DIAssignID !691
    #dbg_assign(i1 poison, !658, !DIExpression(), !691, ptr %11, !DIExpression(), !684)
    #dbg_value(ptr %0, !638, !DIExpression(), !684)
    #dbg_value(ptr %1, !639, !DIExpression(), !684)
    #dbg_value(float %2, !640, !DIExpression(), !684)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !692
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !693
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !694
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !695
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !696
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftGndDust_SpawnBodyDust.dir, i64 16, i1 false), !dbg !697, !DIAssignID !698
    #dbg_assign(i1 poison, !655, !DIExpression(), !698, ptr %8, !DIExpression(), !684)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !699
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !700
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !701
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !702
  %13 = load i8, ptr %12, align 4, !dbg !702
  %14 = sext i8 %13 to i32, !dbg !703
  %15 = tail call float @BtlCharApi_GetHeight(i32 noundef %14) #11, !dbg !704
  %16 = fmul float %15, 2.500000e-01, !dbg !705
    #dbg_value(float %16, !659, !DIExpression(), !684)
  %17 = fcmp olt float %16, 6.000000e+00, !dbg !706
  %18 = select i1 %17, float 6.000000e+00, float %16, !dbg !708
    #dbg_value(float %18, !659, !DIExpression(), !684)
  %19 = load i8, ptr %12, align 4, !dbg !709
  %20 = sext i8 %19 to i32, !dbg !710
  call void @BtlCharApi_GetNodePos(i32 noundef %20, i32 noundef 3, ptr noundef nonnull %7) #11, !dbg !711
    #dbg_value(i32 0, !660, !DIExpression(), !684)
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %27 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 62
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 88
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 92
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 66
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 84
  br label %39, !dbg !712

39:                                               ; preds = %3, %113
  %40 = phi i64 [ 0, %3 ], [ %114, %113 ]
    #dbg_value(i64 %40, !660, !DIExpression(), !684)
  %41 = load i8, ptr %12, align 4, !dbg !713
  %42 = sext i8 %41 to i32, !dbg !714
  %43 = getelementptr inbounds nuw %struct.EftGroundSeg, ptr @__const.EftGndDust_SpawnBodyDust.seg, i64 %40, !dbg !715
  %44 = load i32, ptr %43, align 4, !dbg !716
  call void @BtlCharApi_GetNodePos(i32 noundef %42, i32 noundef %44, ptr noundef nonnull %4) #11, !dbg !717
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !718
  %45 = shl nuw nsw i64 1, %40, !dbg !719
  %46 = and i64 %45, 486, !dbg !719
  %47 = icmp eq i64 %46, 0, !dbg !719
  br i1 %47, label %66, label %48, !dbg !720

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr %43, i64 4, !dbg !721
  %50 = load i32, ptr %49, align 4, !dbg !721
  %51 = load i8, ptr %12, align 4, !dbg !722
  %52 = sext i8 %51 to i32, !dbg !723
  call void @BtlCharApi_GetNodePos(i32 noundef %52, i32 noundef %50, ptr noundef nonnull %9) #11, !dbg !724
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %4) #11, !dbg !725
  %53 = call float @Vec3_Length(ptr noundef nonnull %9) #11, !dbg !726
    #dbg_value(float %53, !663, !DIExpression(), !727)
  %54 = fcmp olt float %18, %53, !dbg !728
  br i1 %54, label %55, label %61, !dbg !730

55:                                               ; preds = %48
  %56 = fdiv float %53, %18, !dbg !731
  %57 = fadd float %56, 1.000000e+00, !dbg !733
  %58 = fptosi float %57 to i32, !dbg !734
    #dbg_value(i32 %58, !662, !DIExpression(), !684)
  %59 = sitofp i32 %58 to float, !dbg !735
  %60 = fdiv float 1.000000e+00, %59, !dbg !736
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef nonnull %9, float noundef %60) #11, !dbg !737
  br label %67, !dbg !738

61:                                               ; preds = %48
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !739
    #dbg_value(i32 1, !662, !DIExpression(), !684)
  %62 = trunc i64 %40 to i32, !dbg !741
  %63 = add i32 %62, -9, !dbg !741
  %64 = icmp ult i32 %63, -4, !dbg !741
  %65 = zext i1 %64 to i32, !dbg !743
    #dbg_value(i32 %65, !662, !DIExpression(), !684)
  br label %67

66:                                               ; preds = %39
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !744
    #dbg_value(i32 1, !662, !DIExpression(), !684)
    #dbg_value(i32 0, !661, !DIExpression(), !684)
  br label %70, !dbg !746

67:                                               ; preds = %55, %61
  %68 = phi i32 [ %65, %61 ], [ %58, %55 ], !dbg !747
    #dbg_value(i32 %68, !662, !DIExpression(), !684)
    #dbg_value(i32 0, !661, !DIExpression(), !684)
  %69 = icmp sgt i32 %68, 0, !dbg !748
  br i1 %69, label %70, label %113, !dbg !746

70:                                               ; preds = %66, %67
  %71 = phi i32 [ 1, %66 ], [ %68, %67 ]
  br label %72, !dbg !749

72:                                               ; preds = %70, %72
  %73 = phi i32 [ %111, %72 ], [ 0, %70 ]
    #dbg_value(i32 %73, !661, !DIExpression(), !684)
  %74 = call i32 @Port_Rand() #11, !dbg !750
  %75 = call i32 @Port_Rand() #11, !dbg !751
  %76 = sitofp i32 %75 to float, !dbg !752
  %77 = fdiv float %76, 0x41DFFFFFE0000000, !dbg !753
  %78 = fmul float %77, 1.500000e+00, !dbg !754
  %79 = fadd float %18, %78, !dbg !755
  %80 = fmul float %2, %79, !dbg !756
    #dbg_value(float %80, !668, !DIExpression(), !757)
  %81 = call i32 @Port_Rand() #11, !dbg !758
  %82 = call i32 @Port_Rand() #11, !dbg !759
  %83 = sitofp i32 %82 to float, !dbg !760
  %84 = fdiv float %83, 0x41DFFFFFE0000000, !dbg !761
  %85 = fmul float %84, 5.000000e-01, !dbg !762
  %86 = fadd float %85, 0x3FE6666660000000, !dbg !763
    #dbg_value(float %86, !671, !DIExpression(), !757)
  %87 = load float, ptr %5, align 16, !dbg !764
  %88 = uitofp nneg i32 %73 to float, !dbg !765
  %89 = load float, ptr %6, align 16, !dbg !766
  %90 = fmul float %89, %88, !dbg !767
  %91 = fadd float %87, %90, !dbg !768
  store float %91, ptr %4, align 16, !dbg !769, !DIAssignID !770
    #dbg_assign(float %91, !651, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !770, ptr %4, !DIExpression(), !684)
  %92 = load float, ptr %21, align 4, !dbg !771
  %93 = load float, ptr %22, align 4, !dbg !772
  %94 = fmul float %93, %88, !dbg !773
  %95 = fadd float %92, %94, !dbg !774
  store float %95, ptr %23, align 4, !dbg !775, !DIAssignID !776
    #dbg_assign(float %95, !651, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !776, ptr %23, !DIExpression(), !684)
  %96 = load float, ptr %24, align 8, !dbg !777
  %97 = load float, ptr %25, align 8, !dbg !778
  %98 = fmul float %97, %88, !dbg !779
  %99 = fadd float %96, %98, !dbg !780
  store float %99, ptr %26, align 8, !dbg !781, !DIAssignID !782
    #dbg_assign(float %99, !651, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !782, ptr %26, !DIExpression(), !684)
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %7) #11, !dbg !783
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #11, !dbg !784
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 0.000000e+00) #11, !dbg !785
  %100 = call i32 @Port_Rand() #11, !dbg !786
  %101 = srem i32 %100, 32, !dbg !787
  %102 = sub nsw i32 128, %101, !dbg !788
    #dbg_value(i32 %102, !672, !DIExpression(), !789)
    #dbg_value(float 1.280000e+02, !674, !DIExpression(), !789)
    #dbg_value(float 1.280000e+02, !675, !DIExpression(), !789)
    #dbg_value(float 1.280000e+02, !676, !DIExpression(), !789)
    #dbg_value(ptr addrspace(271) poison, !677, !DIExpression(), !789)
  %103 = uitofp nneg i32 %102 to float, !dbg !790
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %103) #11, !dbg !791
  store float 1.000000e+00, ptr %27, align 4, !dbg !792, !DIAssignID !793
    #dbg_assign(float 1.000000e+00, !655, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !793, ptr %27, !DIExpression(), !684)
  store float 1.000000e+00, ptr %28, align 4, !dbg !794, !DIAssignID !795
    #dbg_assign(float 1.000000e+00, !651, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !795, ptr %28, !DIExpression(), !684)
  call void @Vec4_Copy(ptr noundef nonnull %1, ptr noundef nonnull %4) #11, !dbg !796
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %8) #11, !dbg !797
  call void @Vec4_Set(ptr noundef nonnull %30, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !798
  %104 = fmul float %86, 3.000000e+01, !dbg !799
  %105 = fptosi float %104 to i16, !dbg !800
  store i16 %105, ptr %31, align 2, !dbg !801
  store i16 5, ptr %32, align 4, !dbg !802
  store float 0x3FB9999980000000, ptr %33, align 4, !dbg !803
  store float 0x3FE9999980000000, ptr %34, align 4, !dbg !804
  store float 0x3F847AE140000000, ptr %35, align 4, !dbg !805
  store i16 0, ptr %36, align 2, !dbg !806
  store float 1.500000e+00, ptr %37, align 4, !dbg !807
  store float 0.000000e+00, ptr %38, align 4, !dbg !808
  %106 = call i32 @Port_Rand() #11, !dbg !809
  %107 = sitofp i32 %106 to float, !dbg !810
  %108 = fdiv float %107, 0x41DFFFFFE0000000, !dbg !811
  %109 = fmul float %108, 0x401921FB40000000, !dbg !812
    #dbg_value(float %109, !678, !DIExpression(), !813)
    #dbg_value(float %80, !680, !DIExpression(), !813)
    #dbg_value(ptr %1, !681, !DIExpression(), !813)
    #dbg_value(ptr %0, !682, !DIExpression(), !813)
  %110 = call ptr @EftGndDust_SpawnPiece(ptr noundef %0, ptr noundef nonnull %1, i32 noundef 0, float noundef %80, float noundef %109) #13, !dbg !814
  %111 = add nuw nsw i32 %73, 1, !dbg !815
    #dbg_value(i32 %111, !661, !DIExpression(), !684)
  %112 = icmp eq i32 %111, %71, !dbg !816
  br i1 %112, label %113, label %72, !dbg !817, !llvm.loop !818

113:                                              ; preds = %72, %67
  %114 = add nuw nsw i64 %40, 1, !dbg !820
    #dbg_value(i64 %114, !660, !DIExpression(), !684)
  %115 = icmp eq i64 %114, 10, !dbg !821
  br i1 %115, label %116, label %39, !dbg !822, !llvm.loop !823

116:                                              ; preds = %113
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !826
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !826
  ret void, !dbg !827
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !828 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !837 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnChip(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !844 {
  %8 = alloca %struct.EftAaVec, align 16, !DIAssignID !871
    #dbg_assign(i1 poison, !855, !DIExpression(), !871, ptr %8, !DIExpression(), !872)
  %9 = alloca %struct.EftAaVec, align 16, !DIAssignID !873
    #dbg_assign(i1 poison, !856, !DIExpression(), !873, ptr %9, !DIExpression(), !872)
  %10 = alloca %struct.EftAaVec, align 16, !DIAssignID !874
    #dbg_assign(i1 poison, !857, !DIExpression(), !874, ptr %10, !DIExpression(), !872)
  %11 = alloca %struct.EftAaVec, align 16, !DIAssignID !875
    #dbg_assign(i1 poison, !858, !DIExpression(), !875, ptr %11, !DIExpression(), !872)
  %12 = alloca %struct.EftAaVec8, align 8, !DIAssignID !876
    #dbg_assign(i1 poison, !859, !DIExpression(), !876, ptr %12, !DIExpression(), !872)
    #dbg_value(ptr %0, !848, !DIExpression(), !872)
    #dbg_value(ptr %1, !849, !DIExpression(), !872)
    #dbg_value(ptr %2, !850, !DIExpression(), !872)
    #dbg_value(ptr %3, !851, !DIExpression(), !872)
    #dbg_value(ptr %4, !852, !DIExpression(), !872)
    #dbg_value(i32 %5, !853, !DIExpression(), !872)
    #dbg_value(i32 %6, !854, !DIExpression(), !872)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !877
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !878
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !879
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !880
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, i8 0, i64 16, i1 false), !dbg !881, !DIAssignID !882
    #dbg_assign(i8 0, !858, !DIExpression(), !882, ptr %11, !DIExpression(), !872)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !883
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %12, ptr noundef nonnull align 8 dereferenceable(16) @__const.EftGndDust_SpawnChip.up, i64 16, i1 false), !dbg !884, !DIAssignID !885
    #dbg_assign(i1 poison, !859, !DIExpression(), !885, ptr %12, !DIExpression(), !872)
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !886
  store float 1.000000e+00, ptr %13, align 4, !dbg !887, !DIAssignID !888
    #dbg_assign(float 1.000000e+00, !858, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !888, ptr %13, !DIExpression(), !872)
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef %2) #11, !dbg !889
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !890
  store float 1.000000e+00, ptr %14, align 4, !dbg !891, !DIAssignID !892
    #dbg_assign(float 1.000000e+00, !857, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !892, ptr %14, !DIExpression(), !872)
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !893
  store float 0.000000e+00, ptr %15, align 4, !dbg !894, !DIAssignID !895
    #dbg_assign(float 0.000000e+00, !857, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !895, ptr %15, !DIExpression(), !872)
  %16 = call i32 @Port_Rand() #11, !dbg !896
  %17 = sitofp i32 %16 to float, !dbg !897
  %18 = fdiv float %17, 0x41DFFFFFE0000000, !dbg !898
  %19 = fmul float %18, 5.000000e+00, !dbg !899
  %20 = fadd float %19, 4.000000e+00, !dbg !900
    #dbg_value(float %20, !867, !DIExpression(), !901)
    #dbg_value(ptr addrspace(271) poison, !869, !DIExpression(), !901)
    #dbg_value(ptr addrspace(271) poison, !870, !DIExpression(), !901)
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %10, float noundef %20) #11, !dbg !902
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef %1, ptr noundef nonnull %8) #11, !dbg !903
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !904
  %22 = load float, ptr %21, align 4, !dbg !905
  %23 = fadd float %22, 7.000000e+00, !dbg !906
  store float %23, ptr %21, align 4, !dbg !907, !DIAssignID !908
    #dbg_assign(float %23, !856, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !908, ptr %21, !DIExpression(), !872)
  call void @Vec3_Lerp(ptr noundef nonnull %11, ptr noundef nonnull %12, ptr noundef nonnull %10, float noundef 5.000000e-01) #11, !dbg !909
  %24 = trunc i32 %5 to i16, !dbg !910
  %25 = trunc i32 %6 to i16, !dbg !911
  %26 = call ptr @EftGndDust_SpawnPieceEx(ptr noundef %0, ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef %3, ptr noundef %4, float noundef 0x3FE9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0x3FC9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, i16 noundef %24, i16 noundef %25, i16 noundef 10, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef 80) #13, !dbg !912
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !913
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !913
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !913
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !913
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !913
  ret void, !dbg !914
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !915 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !916 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !917 dso_local void @Vec3_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_MakeFacingMtx(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !920 {
  %4 = alloca %struct.EftAaVec, align 16, !DIAssignID !941
    #dbg_assign(i1 poison, !934, !DIExpression(), !941, ptr %4, !DIExpression(), !942)
  %5 = alloca %struct.EftAaVec, align 16, !DIAssignID !943
    #dbg_assign(i1 poison, !935, !DIExpression(), !943, ptr %5, !DIExpression(), !942)
  %6 = alloca %struct.EftAaVec, align 16, !DIAssignID !944
    #dbg_assign(i1 poison, !936, !DIExpression(), !944, ptr %6, !DIExpression(), !942)
  %7 = alloca %struct.EftAaVec, align 16, !DIAssignID !945
    #dbg_assign(i1 poison, !937, !DIExpression(), !945, ptr %7, !DIExpression(), !942)
  %8 = alloca %struct.EftAaVec, align 16, !DIAssignID !946
    #dbg_assign(i1 poison, !938, !DIExpression(), !946, ptr %8, !DIExpression(), !942)
    #dbg_value(ptr %0, !931, !DIExpression(), !942)
    #dbg_value(ptr %1, !932, !DIExpression(), !942)
    #dbg_value(ptr %2, !933, !DIExpression(), !942)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !947
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !948
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !949
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !950
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !951
    #dbg_value(float 0.000000e+00, !940, !DIExpression(), !942)
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !952
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !952
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !953
  store float %11, ptr %8, align 16, !dbg !954, !DIAssignID !955
    #dbg_assign(float %11, !938, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !955, ptr %8, !DIExpression(), !942)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !956
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !957
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !958
  store float %13, ptr %14, align 4, !dbg !959, !DIAssignID !960
    #dbg_assign(float %13, !938, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !960, ptr %14, !DIExpression(), !942)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !961
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !962
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !963
  store float %16, ptr %17, align 8, !dbg !964, !DIAssignID !965
    #dbg_assign(float %16, !938, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !965, ptr %17, !DIExpression(), !942)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !966
  store float 1.000000e+00, ptr %18, align 4, !dbg !967, !DIAssignID !968
    #dbg_assign(float 1.000000e+00, !938, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !968, ptr %18, !DIExpression(), !942)
  %19 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef %1) #11, !dbg !969
    #dbg_value(float %19, !939, !DIExpression(), !942)
  %20 = fcmp olt float %19, 0.000000e+00, !dbg !970
  %21 = load float, ptr %14, align 4, !dbg !972
  br i1 %20, label %22, label %29, !dbg !973

22:                                               ; preds = %3
    #dbg_value(float poison, !939, !DIExpression(), !942)
  %23 = load float, ptr %8, align 16, !dbg !974
  %24 = fneg float %23, !dbg !976
    #dbg_assign(float %24, !934, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !977, ptr %4, !DIExpression(), !942)
  %25 = fneg float %21, !dbg !978
    #dbg_assign(float %25, !934, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !979, ptr %38, !DIExpression(), !942)
  %26 = load float, ptr %17, align 8, !dbg !980
  %27 = fneg float %26, !dbg !981
    #dbg_assign(float %27, !934, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !982, ptr %39, !DIExpression(), !942)
    #dbg_assign(float 1.000000e+00, !934, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !983, ptr %40, !DIExpression(), !942)
  %28 = fmul float %19, -5.000000e-01, !dbg !984
    #dbg_value(float %28, !940, !DIExpression(), !942)
  br label %33, !dbg !985

29:                                               ; preds = %3
  %30 = fmul float %19, 5.000000e-01, !dbg !986
    #dbg_value(float %30, !940, !DIExpression(), !942)
  %31 = load float, ptr %8, align 16, !dbg !988
    #dbg_assign(float %31, !934, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !977, ptr %4, !DIExpression(), !942)
    #dbg_assign(float %21, !934, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !979, ptr %38, !DIExpression(), !942)
  %32 = load float, ptr %17, align 8, !dbg !989
    #dbg_assign(float %32, !934, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !982, ptr %39, !DIExpression(), !942)
    #dbg_assign(float 1.000000e+00, !934, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !983, ptr %40, !DIExpression(), !942)
  br label %33

33:                                               ; preds = %29, %22
  %34 = phi float [ %24, %22 ], [ %31, %29 ], !dbg !972
  %35 = phi float [ %25, %22 ], [ %21, %29 ], !dbg !972
  %36 = phi float [ %27, %22 ], [ %32, %29 ], !dbg !972
  %37 = phi float [ %28, %22 ], [ %30, %29 ], !dbg !972
  store float %34, ptr %4, align 16, !dbg !972, !DIAssignID !977
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !972
  store float %35, ptr %38, align 4, !dbg !972, !DIAssignID !979
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !972
  store float %36, ptr %39, align 8, !dbg !972, !DIAssignID !982
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !972
  store float 1.000000e+00, ptr %40, align 4, !dbg !972, !DIAssignID !983
    #dbg_value(float %37, !940, !DIExpression(), !942)
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %4) #11, !dbg !990
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #11, !dbg !991
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %37) #11, !dbg !992
  %41 = load float, ptr %1, align 4, !dbg !993
  %42 = load float, ptr %4, align 16, !dbg !994
  %43 = fadd float %41, %42, !dbg !995
  store float %43, ptr %7, align 16, !dbg !996, !DIAssignID !997
    #dbg_assign(float %43, !937, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !997, ptr %7, !DIExpression(), !942)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !998
  %45 = load float, ptr %44, align 4, !dbg !998
  %46 = load float, ptr %38, align 4, !dbg !999
  %47 = fadd float %45, %46, !dbg !1000
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1001
  store float %47, ptr %48, align 4, !dbg !1002, !DIAssignID !1003
    #dbg_assign(float %47, !937, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1003, ptr %48, !DIExpression(), !942)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1004
  %50 = load float, ptr %49, align 4, !dbg !1004
  %51 = load float, ptr %39, align 8, !dbg !1005
  %52 = fadd float %50, %51, !dbg !1006
  %53 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1007
  store float %52, ptr %53, align 8, !dbg !1008, !DIAssignID !1009
    #dbg_assign(float %52, !937, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1009, ptr %53, !DIExpression(), !942)
  %54 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1010
  store float 1.000000e+00, ptr %54, align 4, !dbg !1011, !DIAssignID !1012
    #dbg_assign(float 1.000000e+00, !937, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1012, ptr %54, !DIExpression(), !942)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #11, !dbg !1013
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef nonnull %7) #11, !dbg !1014
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #11, !dbg !1015
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %7) #11, !dbg !1016
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #11, !dbg !1017
  call void @Mtx_StoreIdentity(ptr noundef %0) #11, !dbg !1018
  %55 = load float, ptr %5, align 16, !dbg !1019
  store float %55, ptr %0, align 4, !dbg !1020
  %56 = load float, ptr %6, align 16, !dbg !1021
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1022
  store float %56, ptr %57, align 4, !dbg !1023
  %58 = load float, ptr %7, align 16, !dbg !1024
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1025
  store float %58, ptr %59, align 4, !dbg !1026
  %60 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1027
  %61 = load float, ptr %60, align 4, !dbg !1028
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1029
  store float %61, ptr %62, align 4, !dbg !1030
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1031
  %64 = load float, ptr %63, align 4, !dbg !1032
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1033
  store float %64, ptr %65, align 4, !dbg !1034
  %66 = load float, ptr %48, align 4, !dbg !1035
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1036
  store float %66, ptr %67, align 4, !dbg !1037
  %68 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1038
  %69 = load float, ptr %68, align 8, !dbg !1039
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1040
  store float %69, ptr %70, align 4, !dbg !1041
  %71 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1042
  %72 = load float, ptr %71, align 8, !dbg !1043
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1044
  store float %72, ptr %73, align 4, !dbg !1045
  %74 = load float, ptr %53, align 8, !dbg !1046
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1047
  store float %74, ptr %75, align 4, !dbg !1048
  %76 = load float, ptr %2, align 4, !dbg !1049
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1050
  store float %76, ptr %77, align 4, !dbg !1051
  %78 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1052
  %79 = load float, ptr %78, align 4, !dbg !1053
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1054
  store float %79, ptr %80, align 4, !dbg !1055
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1056
  %82 = load float, ptr %81, align 4, !dbg !1057
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1058
  store float %82, ptr %83, align 4, !dbg !1059
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1060
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1060
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1060
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1060
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1060
  ret void, !dbg !1061
}

; Function Attrs: noimplicitfloat
declare !dbg !1062 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1066 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftGndDust_IsOnScreen(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !1069 {
    #dbg_value(ptr %0, !1081, !DIExpression(), !1083)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1084
  %3 = load i32, ptr %2, align 4, !dbg !1084
  %4 = icmp slt i32 %3, 1, !dbg !1086
  br i1 %4, label %15, label %5, !dbg !1087

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 4, !dbg !1088
  %7 = add i32 %6, -65520, !dbg !1090
  %8 = icmp ult i32 %7, -65519, !dbg !1090
  br i1 %8, label %15, label %9, !dbg !1090

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1091
  %11 = load i32, ptr %10, align 4, !dbg !1091
    #dbg_value(i32 %11, !1082, !DIExpression(DW_OP_consts, 0, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1083)
  %12 = add i32 %11, -1, !dbg !1092
  %13 = icmp ult i32 %12, 65519, !dbg !1092
  %14 = zext i1 %13 to i32, !dbg !1092
    #dbg_value(i32 %14, !1082, !DIExpression(), !1083)
  br label %15, !dbg !1094

15:                                               ; preds = %5, %1, %9
  %16 = phi i32 [ %14, %9 ], [ 0, %1 ], [ 0, %5 ], !dbg !1083
  ret i32 %16, !dbg !1095
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_DrawQuad(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i64 noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, i8 noundef %12) local_unnamed_addr #0 !dbg !1096 {
  %14 = alloca [4 x %struct.EftAaVec], align 16, !DIAssignID !1134
    #dbg_assign(i1 poison, !1113, !DIExpression(), !1134, ptr %14, !DIExpression(), !1135)
  %15 = alloca [4 x %struct.EftAaVec], align 16, !DIAssignID !1136
    #dbg_assign(i1 poison, !1115, !DIExpression(), !1136, ptr %15, !DIExpression(), !1135)
  %16 = alloca [4 x %struct.EftAaVec], align 16, !DIAssignID !1137
    #dbg_assign(i1 poison, !1116, !DIExpression(), !1137, ptr %16, !DIExpression(), !1135)
  %17 = alloca [4 x %struct.EftAaScr], align 16, !DIAssignID !1138
    #dbg_assign(i1 poison, !1117, !DIExpression(), !1138, ptr %17, !DIExpression(), !1135)
    #dbg_value(ptr %0, !1100, !DIExpression(), !1135)
    #dbg_value(ptr %1, !1101, !DIExpression(), !1135)
    #dbg_value(ptr %2, !1102, !DIExpression(), !1135)
    #dbg_value(i64 %3, !1103, !DIExpression(), !1135)
    #dbg_value(float %4, !1104, !DIExpression(), !1135)
    #dbg_value(float %5, !1105, !DIExpression(), !1135)
    #dbg_value(float %6, !1106, !DIExpression(), !1135)
    #dbg_value(float %7, !1107, !DIExpression(), !1135)
    #dbg_value(float %8, !1108, !DIExpression(), !1135)
    #dbg_value(float %9, !1109, !DIExpression(), !1135)
    #dbg_value(float %10, !1110, !DIExpression(), !1135)
    #dbg_value(float %11, !1111, !DIExpression(), !1135)
    #dbg_value(i8 %12, !1112, !DIExpression(), !1135)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #12, !dbg !1139
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !1140
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !1141
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #12, !dbg !1142
  %18 = tail call i32 @EftBurst_IsBusy() #11, !dbg !1143
  %19 = icmp eq i32 %18, 0, !dbg !1145
  br i1 %19, label %20, label %301, !dbg !1146

20:                                               ; preds = %13
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1147
  %22 = load float, ptr %21, align 4, !dbg !1147
  %23 = fcmp ugt float %22, 0.000000e+00, !dbg !1149
  br i1 %23, label %24, label %301, !dbg !1150

24:                                               ; preds = %20
  %25 = fmul float %4, %7, !dbg !1151
  %26 = fmul float %25, 5.000000e-01, !dbg !1152
    #dbg_value(float %26, !1128, !DIExpression(), !1135)
  %27 = fmul float %4, %5, !dbg !1153
    #dbg_value(float %27, !1129, !DIExpression(), !1135)
  %28 = fmul float %4, %6, !dbg !1154
    #dbg_value(float %28, !1130, !DIExpression(), !1135)
  %29 = fneg float %26, !dbg !1155
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef %29, float noundef 0.000000e+00, float noundef %27, float noundef 1.000000e+00) #11, !dbg !1156
  %30 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !1157
  call void @Vec4_Set(ptr noundef nonnull %30, float noundef %26, float noundef 0.000000e+00, float noundef %27, float noundef 1.000000e+00) #11, !dbg !1158
  %31 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !1159
  call void @Vec4_Set(ptr noundef nonnull %31, float noundef %29, float noundef 0.000000e+00, float noundef %28, float noundef 1.000000e+00) #11, !dbg !1160
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !1161
  call void @Vec4_Set(ptr noundef nonnull %32, float noundef %26, float noundef 0.000000e+00, float noundef %28, float noundef 1.000000e+00) #11, !dbg !1162
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %8, float noundef %9, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1163
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !1164
  call void @Vec4_Set(ptr noundef nonnull %33, float noundef %10, float noundef %9, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1165
  %34 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !1166
  call void @Vec4_Set(ptr noundef nonnull %34, float noundef %8, float noundef %11, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1167
  %35 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !1168
  call void @Vec4_Set(ptr noundef nonnull %35, float noundef %10, float noundef %11, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1169
    #dbg_value(i64 0, !1131, !DIExpression(), !1135)
  call void @Mtx_MulVec4(ptr noundef nonnull %14, ptr noundef %2, ptr noundef nonnull %14) #11, !dbg !1170
  call void @Vec4_Add(ptr noundef nonnull %14, ptr noundef nonnull %14, ptr noundef %0) #11, !dbg !1173
  %36 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !1174
  store float 1.000000e+00, ptr %36, align 4, !dbg !1175
    #dbg_value(i64 1, !1131, !DIExpression(), !1135)
  call void @Mtx_MulVec4(ptr noundef nonnull %30, ptr noundef %2, ptr noundef nonnull %30) #11, !dbg !1170
  call void @Vec4_Add(ptr noundef nonnull %30, ptr noundef nonnull %30, ptr noundef %0) #11, !dbg !1173
  %37 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !1174
  store float 1.000000e+00, ptr %37, align 4, !dbg !1176
    #dbg_value(i64 2, !1131, !DIExpression(), !1135)
  call void @Mtx_MulVec4(ptr noundef nonnull %31, ptr noundef %2, ptr noundef nonnull %31) #11, !dbg !1170
  call void @Vec4_Add(ptr noundef nonnull %31, ptr noundef nonnull %31, ptr noundef %0) #11, !dbg !1173
  %38 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !1174
  store float 1.000000e+00, ptr %38, align 4, !dbg !1177
    #dbg_value(i64 3, !1131, !DIExpression(), !1135)
  call void @Mtx_MulVec4(ptr noundef nonnull %32, ptr noundef %2, ptr noundef nonnull %32) #11, !dbg !1170
  call void @Vec4_Add(ptr noundef nonnull %32, ptr noundef nonnull %32, ptr noundef %0) #11, !dbg !1173
  %39 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !1174
  store float 1.000000e+00, ptr %39, align 4, !dbg !1178
    #dbg_value(i64 4, !1131, !DIExpression(), !1135)
  call void @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %17, ptr noundef nonnull %15, ptr noundef nonnull %14, ptr noundef nonnull %16, i32 noundef 4) #11, !dbg !1179
    #dbg_value(i64 0, !1131, !DIExpression(), !1135)
    #dbg_value(ptr %17, !1081, !DIExpression(), !1180)
  %40 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !1185
  %41 = load i32, ptr %40, align 8, !dbg !1185
  %42 = icmp slt i32 %41, 1, !dbg !1186
  br i1 %42, label %301, label %89, !dbg !1187

43:                                               ; preds = %93
    #dbg_value(i64 1, !1131, !DIExpression(), !1135)
  %44 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !1188
    #dbg_value(ptr %44, !1081, !DIExpression(), !1180)
  %45 = getelementptr inbounds nuw i8, ptr %17, i64 24, !dbg !1185
  %46 = load i32, ptr %45, align 8, !dbg !1185
  %47 = icmp slt i32 %46, 1, !dbg !1189
  br i1 %47, label %301, label %48, !dbg !1190

48:                                               ; preds = %43
  %49 = load i32, ptr %44, align 16, !dbg !1191
  %50 = add i32 %49, -65520, !dbg !1192
  %51 = icmp ult i32 %50, -65519, !dbg !1192
  br i1 %51, label %301, label %52, !dbg !1192

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1193
  %54 = load i32, ptr %53, align 4, !dbg !1193
    #dbg_value(i32 %54, !1082, !DIExpression(DW_OP_consts, 0, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
  %55 = add i32 %54, -65520, !dbg !1194
  %56 = icmp ult i32 %55, -65519, !dbg !1194
    #dbg_value(i1 %56, !1082, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
    #dbg_value(i64 1, !1131, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1135)
  br i1 %56, label %301, label %57, !dbg !1195

57:                                               ; preds = %52
    #dbg_value(i64 2, !1131, !DIExpression(), !1135)
  %58 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !1188
    #dbg_value(ptr %58, !1081, !DIExpression(), !1180)
  %59 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !1185
  %60 = load i32, ptr %59, align 8, !dbg !1185
  %61 = icmp slt i32 %60, 1, !dbg !1196
  br i1 %61, label %301, label %62, !dbg !1197

62:                                               ; preds = %57
  %63 = load i32, ptr %58, align 16, !dbg !1191
  %64 = add i32 %63, -65520, !dbg !1198
  %65 = icmp ult i32 %64, -65519, !dbg !1198
  br i1 %65, label %301, label %66, !dbg !1198

66:                                               ; preds = %62
  %67 = getelementptr inbounds nuw i8, ptr %17, i64 36, !dbg !1193
  %68 = load i32, ptr %67, align 4, !dbg !1193
    #dbg_value(i32 %68, !1082, !DIExpression(DW_OP_consts, 0, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
  %69 = add i32 %68, -65520, !dbg !1199
  %70 = icmp ult i32 %69, -65519, !dbg !1199
    #dbg_value(i1 %70, !1082, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
    #dbg_value(i64 2, !1131, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1135)
  br i1 %70, label %301, label %71, !dbg !1200

71:                                               ; preds = %66
    #dbg_value(i64 3, !1131, !DIExpression(), !1135)
  %72 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !1188
    #dbg_value(ptr %72, !1081, !DIExpression(), !1180)
  %73 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !1185
  %74 = load i32, ptr %73, align 8, !dbg !1185
  %75 = icmp slt i32 %74, 1, !dbg !1201
  br i1 %75, label %301, label %76, !dbg !1202

76:                                               ; preds = %71
  %77 = load i32, ptr %72, align 16, !dbg !1191
  %78 = add i32 %77, -65520, !dbg !1203
  %79 = icmp ult i32 %78, -65519, !dbg !1203
  br i1 %79, label %301, label %80, !dbg !1203

80:                                               ; preds = %76
  %81 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !1193
  %82 = load i32, ptr %81, align 4, !dbg !1193
    #dbg_value(i32 %82, !1082, !DIExpression(DW_OP_consts, 0, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
  %83 = add i32 %82, -65520, !dbg !1204
  %84 = icmp ult i32 %83, -65519, !dbg !1204
    #dbg_value(i1 %84, !1082, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
    #dbg_value(i64 3, !1131, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1135)
  br i1 %84, label %301, label %85, !dbg !1205

85:                                               ; preds = %80
    #dbg_value(i64 4, !1131, !DIExpression(), !1135)
  %86 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1206
    #dbg_value(ptr addrspace(271) %86, !1119, !DIExpression(), !1135)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 144, !dbg !1207
  store ptr addrspace(271) %87, ptr @gOtCur, align 4, !dbg !1208
  %88 = icmp eq ptr addrspace(271) %86, null, !dbg !1209
  br i1 %88, label %301, label %98, !dbg !1211

89:                                               ; preds = %24
  %90 = load i32, ptr %17, align 16, !dbg !1191
  %91 = add i32 %90, -65520, !dbg !1212
  %92 = icmp ult i32 %91, -65519, !dbg !1212
  br i1 %92, label %301, label %93, !dbg !1212

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1193
  %95 = load i32, ptr %94, align 4, !dbg !1193
    #dbg_value(i32 %95, !1082, !DIExpression(DW_OP_consts, 0, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
  %96 = add i32 %95, -65520, !dbg !1213
  %97 = icmp ult i32 %96, -65519, !dbg !1213
    #dbg_value(i1 %97, !1082, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1180)
    #dbg_value(i64 0, !1131, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1135)
  br i1 %97, label %301, label %43, !dbg !1214

98:                                               ; preds = %85
  store i32 536870920, ptr addrspace(271) %86, align 8, !dbg !1215
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 12, !dbg !1216
  store i32 1342177288, ptr addrspace(271) %99, align 4, !dbg !1217
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 32, !dbg !1218
  store i64 92, ptr addrspace(271) %100, align 8, !dbg !1219
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 8, !dbg !1220
  store i32 268435456, ptr addrspace(271) %101, align 8, !dbg !1221
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !1222
  store i64 -2017612633061949439, ptr addrspace(271) %102, align 8, !dbg !1223
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 24, !dbg !1224
  store i64 18599481537995104, ptr addrspace(271) %103, align 8, !dbg !1225
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 4, !dbg !1226
  store ptr addrspace(271) null, ptr addrspace(271) %104, align 4, !dbg !1227
  %105 = load float, ptr %1, align 4, !dbg !1228
  %106 = fptoui float %105 to i8, !dbg !1229
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 48, !dbg !1230
  store i8 %106, ptr addrspace(271) %107, align 8, !dbg !1231
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1232
  %109 = load float, ptr %108, align 4, !dbg !1233
  %110 = fptoui float %109 to i8, !dbg !1234
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 49, !dbg !1235
  store i8 %110, ptr addrspace(271) %111, align 1, !dbg !1236
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1237
  %113 = load float, ptr %112, align 4, !dbg !1238
  %114 = fptoui float %113 to i8, !dbg !1239
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 50, !dbg !1240
  store i8 %114, ptr addrspace(271) %115, align 2, !dbg !1241
  %116 = load float, ptr %21, align 4, !dbg !1242
  %117 = fptoui float %116 to i8, !dbg !1243
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 51, !dbg !1244
  store i8 %117, ptr addrspace(271) %118, align 1, !dbg !1245
  %119 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1246
  %120 = load float, ptr %119, align 8, !dbg !1247
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 52, !dbg !1248
  store float %120, ptr addrspace(271) %121, align 4, !dbg !1249
  %122 = load float, ptr %1, align 4, !dbg !1250
  %123 = fptoui float %122 to i8, !dbg !1251
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 72, !dbg !1252
  store i8 %123, ptr addrspace(271) %124, align 8, !dbg !1253
  %125 = load float, ptr %108, align 4, !dbg !1254
  %126 = fptoui float %125 to i8, !dbg !1255
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 73, !dbg !1256
  store i8 %126, ptr addrspace(271) %127, align 1, !dbg !1257
  %128 = load float, ptr %112, align 4, !dbg !1258
  %129 = fptoui float %128 to i8, !dbg !1259
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 74, !dbg !1260
  store i8 %129, ptr addrspace(271) %130, align 2, !dbg !1261
  %131 = load float, ptr %21, align 4, !dbg !1262
  %132 = fptoui float %131 to i8, !dbg !1263
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 75, !dbg !1264
  store i8 %132, ptr addrspace(271) %133, align 1, !dbg !1265
  %134 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !1266
  %135 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !1267
  %136 = load float, ptr %135, align 8, !dbg !1268
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 76, !dbg !1269
  store float %136, ptr addrspace(271) %137, align 4, !dbg !1270
  %138 = load float, ptr %1, align 4, !dbg !1271
  %139 = fptoui float %138 to i8, !dbg !1272
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 96, !dbg !1273
  store i8 %139, ptr addrspace(271) %140, align 8, !dbg !1274
  %141 = load float, ptr %108, align 4, !dbg !1275
  %142 = fptoui float %141 to i8, !dbg !1276
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 97, !dbg !1277
  store i8 %142, ptr addrspace(271) %143, align 1, !dbg !1278
  %144 = load float, ptr %112, align 4, !dbg !1279
  %145 = fptoui float %144 to i8, !dbg !1280
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 98, !dbg !1281
  store i8 %145, ptr addrspace(271) %146, align 2, !dbg !1282
  %147 = load float, ptr %21, align 4, !dbg !1283
  %148 = fptoui float %147 to i8, !dbg !1284
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 99, !dbg !1285
  store i8 %148, ptr addrspace(271) %149, align 1, !dbg !1286
  %150 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !1287
  %151 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !1288
  %152 = load float, ptr %151, align 8, !dbg !1289
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 100, !dbg !1290
  store float %152, ptr addrspace(271) %153, align 4, !dbg !1291
  %154 = load float, ptr %1, align 4, !dbg !1292
  %155 = fptoui float %154 to i8, !dbg !1293
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 120, !dbg !1294
  store i8 %155, ptr addrspace(271) %156, align 8, !dbg !1295
  %157 = load float, ptr %108, align 4, !dbg !1296
  %158 = fptoui float %157 to i8, !dbg !1297
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 121, !dbg !1298
  store i8 %158, ptr addrspace(271) %159, align 1, !dbg !1299
  %160 = load float, ptr %112, align 4, !dbg !1300
  %161 = fptoui float %160 to i8, !dbg !1301
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 122, !dbg !1302
  store i8 %161, ptr addrspace(271) %162, align 2, !dbg !1303
  %163 = load float, ptr %21, align 4, !dbg !1304
  %164 = fptoui float %163 to i8, !dbg !1305
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 123, !dbg !1306
  store i8 %164, ptr addrspace(271) %165, align 1, !dbg !1307
  %166 = zext i8 %12 to i32, !dbg !1308
    #dbg_value(i32 %166, !1132, !DIExpression(), !1135)
  %167 = icmp ugt i8 %12, 1, !dbg !1309
  %168 = add nsw i32 %166, -2
  %169 = select i1 %167, i32 %168, i32 %166, !dbg !1311
    #dbg_value(i32 %169, !1132, !DIExpression(), !1135)
  %170 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !1312
  %171 = getelementptr inbounds nuw i8, ptr %15, i64 56, !dbg !1313
  %172 = load float, ptr %171, align 8, !dbg !1314
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 124, !dbg !1315
  store float %172, ptr addrspace(271) %173, align 4, !dbg !1316
  %174 = load float, ptr %15, align 16, !dbg !1317
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 56, !dbg !1318
  store float %174, ptr addrspace(271) %175, align 8, !dbg !1319
  %176 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1320
  %177 = load float, ptr %176, align 4, !dbg !1321
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 60, !dbg !1322
  store float %177, ptr addrspace(271) %178, align 4, !dbg !1323
  %179 = load float, ptr %134, align 16, !dbg !1324
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 80, !dbg !1325
  store float %179, ptr addrspace(271) %180, align 8, !dbg !1326
  %181 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !1327
  %182 = load float, ptr %181, align 4, !dbg !1328
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 84, !dbg !1329
  store float %182, ptr addrspace(271) %183, align 4, !dbg !1330
  %184 = load float, ptr %150, align 16, !dbg !1331
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 104, !dbg !1332
  store float %184, ptr addrspace(271) %185, align 8, !dbg !1333
  %186 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !1334
  %187 = load float, ptr %186, align 4, !dbg !1335
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 108, !dbg !1336
  store float %187, ptr addrspace(271) %188, align 4, !dbg !1337
  %189 = load float, ptr %170, align 16, !dbg !1338
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 128, !dbg !1339
  store float %189, ptr addrspace(271) %190, align 8, !dbg !1340
  %191 = getelementptr inbounds nuw i8, ptr %15, i64 52, !dbg !1341
  %192 = load float, ptr %191, align 4, !dbg !1342
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 132, !dbg !1343
  store float %192, ptr addrspace(271) %193, align 4, !dbg !1344
  %194 = load i32, ptr %17, align 16, !dbg !1345
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 64, !dbg !1346
  %196 = load i64, ptr addrspace(271) %195, align 8, !dbg !1347
  %197 = and i32 %194, 65535, !dbg !1347
  %198 = zext nneg i32 %197 to i64, !dbg !1347
  %199 = and i64 %196, -65536, !dbg !1347
  %200 = or disjoint i64 %199, %198, !dbg !1348
  store i64 %200, ptr addrspace(271) %195, align 8, !dbg !1349
  %201 = load i32, ptr %94, align 4, !dbg !1350
  %202 = shl i32 %201, 16, !dbg !1351
  %203 = zext i32 %202 to i64, !dbg !1351
  %204 = and i64 %200, -4294901761, !dbg !1351
  %205 = or disjoint i64 %204, %203, !dbg !1352
  store i64 %205, ptr addrspace(271) %195, align 8, !dbg !1353
  %206 = load i32, ptr %40, align 8, !dbg !1354
  %207 = and i32 %206, 16777215, !dbg !1355
  %208 = zext nneg i32 %207 to i64, !dbg !1355
  %209 = shl nuw nsw i64 %208, 32, !dbg !1355
  %210 = and i64 %205, 4294967295, !dbg !1355
  %211 = or disjoint i64 %209, %210, !dbg !1356
  %212 = or disjoint i64 %211, -72057594037927936, !dbg !1357
  store i64 %212, ptr addrspace(271) %195, align 8, !dbg !1358
  %213 = load i32, ptr %44, align 16, !dbg !1359
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 88, !dbg !1360
  %215 = load i64, ptr addrspace(271) %214, align 8, !dbg !1361
  %216 = and i32 %213, 65535, !dbg !1361
  %217 = zext nneg i32 %216 to i64, !dbg !1361
  %218 = and i64 %215, -65536, !dbg !1361
  %219 = or disjoint i64 %218, %217, !dbg !1362
  store i64 %219, ptr addrspace(271) %214, align 8, !dbg !1363
  %220 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1364
  %221 = load i32, ptr %220, align 4, !dbg !1364
  %222 = shl i32 %221, 16, !dbg !1365
  %223 = zext i32 %222 to i64, !dbg !1365
  %224 = and i64 %219, -4294901761, !dbg !1365
  %225 = or disjoint i64 %224, %223, !dbg !1366
  store i64 %225, ptr addrspace(271) %214, align 8, !dbg !1367
  %226 = getelementptr inbounds nuw i8, ptr %17, i64 24, !dbg !1368
  %227 = load i32, ptr %226, align 8, !dbg !1368
  %228 = and i32 %227, 16777215, !dbg !1369
  %229 = zext nneg i32 %228 to i64, !dbg !1369
  %230 = shl nuw nsw i64 %229, 32, !dbg !1369
  %231 = and i64 %225, 4294967295, !dbg !1369
  %232 = or disjoint i64 %230, %231, !dbg !1370
  %233 = or disjoint i64 %232, -72057594037927936, !dbg !1371
  store i64 %233, ptr addrspace(271) %214, align 8, !dbg !1372
  %234 = load i32, ptr %58, align 16, !dbg !1373
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 112, !dbg !1374
  %236 = load i64, ptr addrspace(271) %235, align 8, !dbg !1375
  %237 = and i32 %234, 65535, !dbg !1375
  %238 = zext nneg i32 %237 to i64, !dbg !1375
  %239 = and i64 %236, -65536, !dbg !1375
  %240 = or disjoint i64 %239, %238, !dbg !1376
  store i64 %240, ptr addrspace(271) %235, align 8, !dbg !1377
  %241 = getelementptr inbounds nuw i8, ptr %17, i64 36, !dbg !1378
  %242 = load i32, ptr %241, align 4, !dbg !1378
  %243 = shl i32 %242, 16, !dbg !1379
  %244 = zext i32 %243 to i64, !dbg !1379
  %245 = and i64 %240, -4294901761, !dbg !1379
  %246 = or disjoint i64 %245, %244, !dbg !1380
  store i64 %246, ptr addrspace(271) %235, align 8, !dbg !1381
  %247 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !1382
  %248 = load i32, ptr %247, align 8, !dbg !1382
  %249 = and i32 %248, 16777215, !dbg !1383
  %250 = zext nneg i32 %249 to i64, !dbg !1383
  %251 = shl nuw nsw i64 %250, 32, !dbg !1383
  %252 = and i64 %246, 4294967295, !dbg !1383
  %253 = or disjoint i64 %251, %252, !dbg !1384
  %254 = or disjoint i64 %253, -72057594037927936, !dbg !1385
  store i64 %254, ptr addrspace(271) %235, align 8, !dbg !1386
  %255 = load i32, ptr %72, align 16, !dbg !1387
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 136, !dbg !1388
  %257 = load i64, ptr addrspace(271) %256, align 8, !dbg !1389
  %258 = and i32 %255, 65535, !dbg !1389
  %259 = zext nneg i32 %258 to i64, !dbg !1389
  %260 = and i64 %257, -65536, !dbg !1389
  %261 = or disjoint i64 %260, %259, !dbg !1390
  store i64 %261, ptr addrspace(271) %256, align 8, !dbg !1391
  %262 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !1392
  %263 = load i32, ptr %262, align 4, !dbg !1392
  %264 = shl i32 %263, 16, !dbg !1393
  %265 = zext i32 %264 to i64, !dbg !1393
  %266 = and i64 %261, -4294901761, !dbg !1393
  %267 = or disjoint i64 %266, %265, !dbg !1394
  store i64 %267, ptr addrspace(271) %256, align 8, !dbg !1395
  %268 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !1396
  %269 = load i32, ptr %268, align 8, !dbg !1396
  %270 = and i32 %269, 16777215, !dbg !1397
  %271 = zext nneg i32 %270 to i64, !dbg !1397
  %272 = shl nuw nsw i64 %271, 32, !dbg !1397
  %273 = and i64 %267, 4294967295, !dbg !1397
  %274 = or disjoint i64 %272, %273, !dbg !1398
  %275 = or disjoint i64 %274, -72057594037927936, !dbg !1399
  store i64 %275, ptr addrspace(271) %256, align 8, !dbg !1400
  %276 = load i32, ptr %40, align 8, !dbg !1401
  %277 = load i32, ptr %226, align 8, !dbg !1402
  %278 = add nsw i32 %277, %276, !dbg !1403
  %279 = load i32, ptr %247, align 8, !dbg !1404
  %280 = add nsw i32 %278, %279, !dbg !1405
  %281 = load i32, ptr %268, align 8, !dbg !1406
  %282 = add nsw i32 %280, %281, !dbg !1407
  %283 = ashr i32 %282, 10, !dbg !1408
    #dbg_value(i32 %283, !1133, !DIExpression(), !1135)
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 40, !dbg !1409
  store i64 %3, ptr addrspace(271) %284, align 8, !dbg !1410
  %285 = icmp slt i32 %283, 0, !dbg !1411
  br i1 %285, label %286, label %288, !dbg !1413

286:                                              ; preds = %98
  %287 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1414
    #dbg_value(ptr addrspace(271) %297, !1120, !DIExpression(), !1135)
  br label %295, !dbg !1416

288:                                              ; preds = %98
  %289 = icmp samesign ugt i32 %283, 4095, !dbg !1417
  %290 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1419
    #dbg_value(ptr addrspace(271) %297, !1120, !DIExpression(), !1135)
    #dbg_value(ptr addrspace(271) %297, !1120, !DIExpression(), !1135)
  br i1 %289, label %291, label %293, !dbg !1420

291:                                              ; preds = %288
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 65520, !dbg !1421
  br label %295, !dbg !1423

293:                                              ; preds = %288
  %294 = getelementptr inbounds nuw %struct.EftAaOtSlot, ptr addrspace(271) %290, i32 %283, !dbg !1424
  br label %295

295:                                              ; preds = %291, %293, %286
  %296 = phi ptr addrspace(271) [ %292, %291 ], [ %294, %293 ], [ %287, %286 ]
  %297 = getelementptr inbounds %struct.EftAaOtEntry, ptr addrspace(271) %296, i32 %169, !dbg !1426
    #dbg_value(ptr addrspace(271) %297, !1120, !DIExpression(), !1135)
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 4, !dbg !1427
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !1427
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 4, !dbg !1428
  store ptr addrspace(271) %86, ptr addrspace(271) %300, align 4, !dbg !1429
  store ptr addrspace(271) %86, ptr addrspace(271) %298, align 4, !dbg !1430
  br label %301, !dbg !1431

301:                                              ; preds = %89, %24, %93, %43, %48, %52, %57, %62, %66, %71, %76, %80, %85, %20, %13, %295
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #12, !dbg !1431
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !1431
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !1431
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #12, !dbg !1431
  ret void, !dbg !1432
}

; Function Attrs: noimplicitfloat
declare !dbg !1433 dso_local i32 @EftBurst_IsBusy() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1434 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1437 dso_local void @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_DrawPiece(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, i64 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8) local_unnamed_addr #0 !dbg !1440 {
  %10 = alloca %struct.Mtx44, align 4, !DIAssignID !1454
    #dbg_assign(i1 poison, !1453, !DIExpression(), !1454, ptr %10, !DIExpression(), !1455)
    #dbg_value(ptr %0, !1444, !DIExpression(), !1455)
    #dbg_value(ptr %1, !1445, !DIExpression(), !1455)
    #dbg_value(ptr %2, !1446, !DIExpression(), !1455)
    #dbg_value(i32 %3, !1447, !DIExpression(), !1455)
    #dbg_value(i64 %4, !1448, !DIExpression(), !1455)
    #dbg_value(i32 %5, !1449, !DIExpression(), !1455)
    #dbg_value(float %6, !1450, !DIExpression(), !1455)
    #dbg_value(float %7, !1451, !DIExpression(), !1455)
    #dbg_value(float %8, !1452, !DIExpression(), !1455)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !1456
  %11 = icmp eq i32 %5, 0, !dbg !1457
  br i1 %11, label %14, label %12, !dbg !1459

12:                                               ; preds = %9
  call void @EftGndDust_MakeFacingMtx(ptr noundef nonnull %10, ptr noundef %2, ptr noundef nonnull @D_002EC2C0) #13, !dbg !1460
  %13 = trunc i32 %3 to i8, !dbg !1462
  call void @EftGndDust_DrawQuad(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %10, i64 noundef %4, float noundef 1.000000e+00, float noundef %7, float noundef 0.000000e+00, float noundef %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i8 noundef %13) #13, !dbg !1463
  br label %15, !dbg !1464

14:                                               ; preds = %9
  tail call void @EftGfx_DrawSprite(ptr noundef %0, ptr noundef %1, float noundef %6, float noundef %7, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %8, i32 noundef %3, i32 noundef 0, i64 noundef %4) #11, !dbg !1465
  br label %15

15:                                               ; preds = %14, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1467
  ret void, !dbg !1468
}

; Function Attrs: noimplicitfloat
declare !dbg !1469 dso_local void @EftGfx_DrawSprite(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySe_Start(i32 noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1472 {
  %4 = alloca %struct.EftDelaySeArg, align 4, !DIAssignID !1496
    #dbg_assign(i1 poison, !1485, !DIExpression(), !1496, ptr %4, !DIExpression(), !1497)
    #dbg_value(i32 %0, !1482, !DIExpression(), !1497)
    #dbg_value(ptr %1, !1483, !DIExpression(), !1497)
    #dbg_value(i32 %2, !1484, !DIExpression(), !1497)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1498
    #dbg_value(i32 0, !1495, !DIExpression(), !1497)
  %5 = icmp sgt i32 %2, 0, !dbg !1499
  br i1 %5, label %6, label %20, !dbg !1501

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %8 = zext nneg i32 %2 to i64, !dbg !1502
  br label %9, !dbg !1501

9:                                                ; preds = %6, %9
  %10 = phi i64 [ 0, %6 ], [ %18, %9 ]
    #dbg_value(i64 %10, !1495, !DIExpression(), !1497)
  %11 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 12) #11, !dbg !1503
  store i32 %0, ptr %4, align 4, !dbg !1505, !DIAssignID !1506
    #dbg_assign(i32 %0, !1485, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1506, ptr %4, !DIExpression(), !1497)
  %12 = getelementptr inbounds nuw %struct.EftDelaySeDef, ptr %1, i64 %10, !dbg !1507
  %13 = load i64, ptr %12, align 4, !dbg !1508
  store i64 %13, ptr %7, align 4, !dbg !1508, !DIAssignID !1509
    #dbg_assign(i1 poison, !1485, !DIExpression(DW_OP_LLVM_fragment, 32, 64), !1509, ptr %7, !DIExpression(), !1497)
  %14 = load ptr addrspace(271), ptr @gEftDelaySe, align 4, !dbg !1510
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1511
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1510
  %17 = call ptr @BtlTaskList_AddTail(ptr noundef %16, ptr noundef nonnull @gEftDelaySeClass, ptr noundef nonnull %4) #11, !dbg !1512
  %18 = add nuw nsw i64 %10, 1, !dbg !1513
    #dbg_value(i64 %18, !1495, !DIExpression(), !1497)
  %19 = icmp eq i64 %18, %8, !dbg !1502
  br i1 %19, label %20, label %9, !dbg !1514, !llvm.loop !1515

20:                                               ; preds = %9, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1518
  ret void, !dbg !1519
}

; Function Attrs: noimplicitfloat
declare !dbg !1520 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1523 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySeMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1544 {
    #dbg_value(ptr %0, !1548, !DIExpression(), !1552)
    #dbg_value(i64 4, !1549, !DIExpression(), !1553)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !1554
    #dbg_value(i32 %2, !1551, !DIExpression(), !1553)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 4) #11, !dbg !1555
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1556
  store ptr addrspace(271) %4, ptr @gEftDelaySe, align 4, !dbg !1557
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1558
  %5 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 5, i32 noundef 12) #11, !dbg !1559
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1560
  %7 = load ptr addrspace(271), ptr @gEftDelaySe, align 4, !dbg !1561
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 4, !dbg !1562
  ret void, !dbg !1563
}

; Function Attrs: noimplicitfloat
declare !dbg !1564 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1565 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1568 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySeMgr_Term() local_unnamed_addr #0 !dbg !1571 {
  %1 = load ptr addrspace(271), ptr @gEftDelaySe, align 4, !dbg !1585
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1586
  br i1 %2, label %6, label %3, !dbg !1587

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !1575, !DIExpression(), !1588)
  %4 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !1589
    #dbg_value(i32 %4, !1584, !DIExpression(), !1588)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1590
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #11, !dbg !1591
  store ptr addrspace(271) null, ptr @gEftDelaySe, align 4, !dbg !1592
  br label %6, !dbg !1593

6:                                                ; preds = %3, %0
  ret void, !dbg !1594
}

; Function Attrs: noimplicitfloat
declare !dbg !1595 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftDelaySeMgr_Update() local_unnamed_addr #6 !dbg !1598 {
  ret void, !dbg !1599
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySe_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1600 {
    #dbg_value(ptr %0, !1611, !DIExpression(), !1615)
    #dbg_value(ptr %1, !1612, !DIExpression(), !1615)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1616
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1617
    #dbg_value(ptr addrspace(271) %4, !1613, !DIExpression(), !1615)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1618
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 12) #11, !dbg !1619
  %p32fix.1 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(12) %1, i64 12, i1 false), !dbg !1620
  ret void, !dbg !1621
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftDelaySe_Term() local_unnamed_addr #6 !dbg !1622 {
  ret void, !dbg !1623
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySe_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1624 {
    #dbg_value(ptr %0, !1626, !DIExpression(), !1628)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1629
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1630
    #dbg_value(ptr addrspace(271) %3, !1627, !DIExpression(), !1628)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1631
  %5 = tail call i32 @BtlScene_IsCharStopped(i32 noundef %4) #11, !dbg !1633
  %6 = icmp eq i32 %5, 0, !dbg !1634
  br i1 %6, label %7, label %16, !dbg !1635

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1636
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1639
  %10 = add nsw i32 %9, -1, !dbg !1640
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !1641
  %11 = icmp slt i32 %9, 2, !dbg !1642
  br i1 %11, label %12, label %16, !dbg !1643

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1644
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1644
  %15 = tail call i32 @Snd_PlaySeEx(i32 noundef 4, i32 noundef %14, i32 noundef 127, i32 noundef 64, i32 noundef 0) #11, !dbg !1646
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #11, !dbg !1647
  br label %16, !dbg !1648

16:                                               ; preds = %7, %12, %1
  ret void, !dbg !1649
}

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local i32 @BtlScene_IsCharStopped(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1653 dso_local i32 @Snd_PlaySeEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1656 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftDelaySe_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1657 {
    #dbg_value(ptr %0, !1659, !DIExpression(), !1660)
  tail call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !1661
  ret void, !dbg !1662
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharSlotMgr_Init() local_unnamed_addr #0 !dbg !1663 {
    #dbg_value(i64 480, !1665, !DIExpression(), !1668)
  %1 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !1669
    #dbg_value(i32 %1, !1667, !DIExpression(), !1668)
  %2 = tail call ptr @BtlPool_Alloc(i32 noundef %1, i32 noundef 480) #11, !dbg !1670
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1671
  store ptr addrspace(271) %3, ptr @gEftCharSlot, align 4, !dbg !1672
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 480) #11, !dbg !1673
  ret void, !dbg !1674
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftCharSlotMgr_Term() local_unnamed_addr #0 !dbg !1675 {
  %1 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1695
    #dbg_value(ptr addrspace(271) %1, !1677, !DIExpression(), !1696)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !1697
    #dbg_value(i32 %2, !1694, !DIExpression(), !1696)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1698
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #11, !dbg !1699
  store ptr addrspace(271) null, ptr @gEftCharSlot, align 4, !dbg !1700
  ret void, !dbg !1701
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharSlotMgr_Update() local_unnamed_addr #6 !dbg !1702 {
  ret void, !dbg !1703
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftCharSlotMgr_Reset() local_unnamed_addr #6 !dbg !1704 {
  ret void, !dbg !1705
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Set0(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1706 {
    #dbg_value(i32 %0, !1708, !DIExpression(), !1712)
    #dbg_value(ptr %1, !1709, !DIExpression(), !1712)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1710, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1712)
  %3 = icmp eq ptr %1, null, !dbg !1713
  br i1 %3, label %9, label %4, !dbg !1715

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1716
    #dbg_value(!DIArgList(ptr addrspace(271) %5, i32 %0), !1710, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1712)
  %6 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %5, i32 %0, !dbg !1717
    #dbg_value(ptr addrspace(271) %6, !1710, !DIExpression(), !1712)
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1718
  store ptr addrspace(271) %7, ptr addrspace(271) %6, align 4, !dbg !1720
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1721
  store i32 1, ptr addrspace(271) %8, align 4, !dbg !1722
  br label %9, !dbg !1723

9:                                                ; preds = %4, %2
  ret void, !dbg !1724
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Clear0(i32 noundef %0) local_unnamed_addr #7 !dbg !1725 {
    #dbg_value(i32 %0, !1729, !DIExpression(), !1731)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1732
  %3 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %2, i32 %0, !dbg !1733
    #dbg_value(ptr addrspace(271) %3, !1730, !DIExpression(), !1731)
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !1734
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1735
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1736
  ret void, !dbg !1737
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftCharSlot_Get0(i32 noundef %0) local_unnamed_addr #8 !dbg !1738 {
    #dbg_value(i32 %0, !1742, !DIExpression(), !1743)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1744
  %3 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %2, i32 %0, !dbg !1744
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1745
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1746
  ret ptr %5, !dbg !1747
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Set1(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1748 {
    #dbg_value(i32 %0, !1750, !DIExpression(), !1753)
    #dbg_value(ptr %1, !1751, !DIExpression(), !1753)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1752, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 96, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1753)
  %3 = icmp eq ptr %1, null, !dbg !1754
  br i1 %3, label %10, label %4, !dbg !1756

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1757
    #dbg_value(!DIArgList(ptr addrspace(271) %5, i32 %0), !1752, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 96, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1753)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !1758
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !1752, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1753)
  %7 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %6, i32 %0, !dbg !1759
    #dbg_value(ptr addrspace(271) %7, !1752, !DIExpression(), !1753)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1760
  store ptr addrspace(271) %8, ptr addrspace(271) %7, align 4, !dbg !1762
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1763
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !1764
  br label %10, !dbg !1765

10:                                               ; preds = %4, %2
  ret void, !dbg !1766
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Clear1(i32 noundef %0) local_unnamed_addr #7 !dbg !1767 {
    #dbg_value(i32 %0, !1769, !DIExpression(), !1771)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1772
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !1773
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1774
    #dbg_value(ptr addrspace(271) %4, !1770, !DIExpression(), !1771)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1775
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1776
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1777
  ret void, !dbg !1778
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftCharSlot_Get1(i32 noundef %0) local_unnamed_addr #8 !dbg !1779 {
    #dbg_value(i32 %0, !1781, !DIExpression(), !1783)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1784
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !1785
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1786
    #dbg_value(ptr addrspace(271) %4, !1782, !DIExpression(), !1783)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1787
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1788
  ret ptr %6, !dbg !1789
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Set2(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1790 {
    #dbg_value(i32 %0, !1792, !DIExpression(), !1795)
    #dbg_value(ptr %1, !1793, !DIExpression(), !1795)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1794, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 192, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1795)
  %3 = icmp eq ptr %1, null, !dbg !1796
  br i1 %3, label %10, label %4, !dbg !1798

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1799
    #dbg_value(!DIArgList(ptr addrspace(271) %5, i32 %0), !1794, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 192, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1795)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !1800
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !1794, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1795)
  %7 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %6, i32 %0, !dbg !1801
    #dbg_value(ptr addrspace(271) %7, !1794, !DIExpression(), !1795)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1802
  store ptr addrspace(271) %8, ptr addrspace(271) %7, align 4, !dbg !1804
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1805
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !1806
  br label %10, !dbg !1807

10:                                               ; preds = %4, %2
  ret void, !dbg !1808
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Clear2(i32 noundef %0) local_unnamed_addr #7 !dbg !1809 {
    #dbg_value(i32 %0, !1811, !DIExpression(), !1813)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1814
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !1815
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1816
    #dbg_value(ptr addrspace(271) %4, !1812, !DIExpression(), !1813)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1817
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1818
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1819
  ret void, !dbg !1820
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftCharSlot_Get2(i32 noundef %0) local_unnamed_addr #8 !dbg !1821 {
    #dbg_value(i32 %0, !1823, !DIExpression(), !1825)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1826
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !1827
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1828
    #dbg_value(ptr addrspace(271) %4, !1824, !DIExpression(), !1825)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1829
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1830
  ret ptr %6, !dbg !1831
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Set3(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1832 {
    #dbg_value(i32 %0, !1834, !DIExpression(), !1837)
    #dbg_value(ptr %1, !1835, !DIExpression(), !1837)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1836, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 288, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1837)
  %3 = icmp eq ptr %1, null, !dbg !1838
  br i1 %3, label %10, label %4, !dbg !1840

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1841
    #dbg_value(!DIArgList(ptr addrspace(271) %5, i32 %0), !1836, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 288, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1837)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !1842
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !1836, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1837)
  %7 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %6, i32 %0, !dbg !1843
    #dbg_value(ptr addrspace(271) %7, !1836, !DIExpression(), !1837)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1844
  store ptr addrspace(271) %8, ptr addrspace(271) %7, align 4, !dbg !1846
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1847
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !1848
  br label %10, !dbg !1849

10:                                               ; preds = %4, %2
  ret void, !dbg !1850
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_Clear3(i32 noundef %0) local_unnamed_addr #7 !dbg !1851 {
    #dbg_value(i32 %0, !1853, !DIExpression(), !1855)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1856
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !1857
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1858
    #dbg_value(ptr addrspace(271) %4, !1854, !DIExpression(), !1855)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1859
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1860
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1861
  ret void, !dbg !1862
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftCharSlot_Get3(i32 noundef %0) local_unnamed_addr #8 !dbg !1863 {
    #dbg_value(i32 %0, !1865, !DIExpression(), !1867)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1868
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !1869
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1870
    #dbg_value(ptr addrspace(271) %4, !1866, !DIExpression(), !1867)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1871
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1872
  ret ptr %6, !dbg !1873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_SetAbsorb(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1874 {
    #dbg_value(i32 %0, !1876, !DIExpression(), !1879)
    #dbg_value(ptr %1, !1877, !DIExpression(), !1879)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1878, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 384, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1879)
  %3 = icmp eq ptr %1, null, !dbg !1880
  br i1 %3, label %10, label %4, !dbg !1882

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1883
    #dbg_value(!DIArgList(ptr addrspace(271) %5, i32 %0), !1878, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 384, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1879)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !1884
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !1878, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 8, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1879)
  %7 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %6, i32 %0, !dbg !1885
    #dbg_value(ptr addrspace(271) %7, !1878, !DIExpression(), !1879)
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1886
  store ptr addrspace(271) %8, ptr addrspace(271) %7, align 4, !dbg !1888
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1889
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !1890
  br label %10, !dbg !1891

10:                                               ; preds = %4, %2
  ret void, !dbg !1892
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftCharSlot_ClearAbsorb(i32 noundef %0) local_unnamed_addr #7 !dbg !1893 {
    #dbg_value(i32 %0, !1895, !DIExpression(), !1897)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1898
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 384, !dbg !1899
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1900
    #dbg_value(ptr addrspace(271) %4, !1896, !DIExpression(), !1897)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1901
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1902
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1903
  ret void, !dbg !1904
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftCharSlot_GetAbsorb(i32 noundef %0) local_unnamed_addr #8 !dbg !1905 {
    #dbg_value(i32 %0, !1907, !DIExpression(), !1909)
  %2 = load ptr addrspace(271), ptr @gEftCharSlot, align 4, !dbg !1910
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 384, !dbg !1911
  %4 = getelementptr inbounds %struct.EftCharSlot, ptr addrspace(271) %3, i32 %0, !dbg !1912
    #dbg_value(ptr addrspace(271) %4, !1908, !DIExpression(), !1909)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1913
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1914
  ret ptr %6, !dbg !1915
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_Create(i32 noundef %0) local_unnamed_addr #0 !dbg !1916 {
  %2 = alloca %struct.EftBladeTrail, align 16, !DIAssignID !1939
    #dbg_assign(i1 poison, !1919, !DIExpression(), !1939, ptr %2, !DIExpression(), !1940)
    #dbg_value(i32 %0, !1918, !DIExpression(), !1940)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1941
  %3 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 4768) #11, !dbg !1942
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 4736, !dbg !1943
  store i32 %0, ptr %4, align 16, !dbg !1944, !DIAssignID !1945
    #dbg_assign(i32 %0, !1919, !DIExpression(DW_OP_LLVM_fragment, 37888, 32), !1945, ptr %4, !DIExpression(), !1940)
  %5 = call i32 @Port_Rand() #11, !dbg !1946
  %6 = srem i32 %5, 30, !dbg !1947
  %7 = add nsw i32 %6, 60, !dbg !1948
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4740, !dbg !1949
  store i32 %7, ptr %8, align 4, !dbg !1950, !DIAssignID !1951
    #dbg_assign(i32 %7, !1919, !DIExpression(DW_OP_LLVM_fragment, 37920, 32), !1951, ptr %8, !DIExpression(), !1940)
  %9 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !1952
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1953
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1952
  %12 = call ptr @BtlTaskList_AddTail(ptr noundef %11, ptr noundef nonnull @gEftBladeClass, ptr noundef nonnull %2) #11, !dbg !1954
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1955
  ret void, !dbg !1956
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBladeMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1957 {
  %2 = alloca %struct.EftBladeTrail, align 16, !DIAssignID !1974
  %3 = alloca %struct.EftBladeTrail, align 16, !DIAssignID !1975
    #dbg_value(ptr %0, !1959, !DIExpression(), !1976)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), !1960, !DIExpression(), !1976)
  tail call void @Vec4_Set(ptr noundef nonnull @gEftBladeDef, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !1977
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 16) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.050000e+01, float noundef 1.000000e+00) #11, !dbg !1978
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 32) to ptr), float noundef 5.300000e+01, float noundef 1.470000e+02, float noundef 2.420000e+02, float noundef 2.190000e+02) #11, !dbg !1979
  store i32 62, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 52), align 4, !dbg !1980
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 48), align 4, !dbg !1981
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 64) to ptr), float noundef -1.500000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !1982
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 80) to ptr), float noundef -1.500000e+00, float noundef 0.000000e+00, float noundef -1.450000e+01, float noundef 1.000000e+00) #11, !dbg !1983
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 96) to ptr), float noundef 2.200000e+02, float noundef 0.000000e+00, float noundef 1.500000e+02, float noundef 2.150000e+02) #11, !dbg !1984
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 112), align 4, !dbg !1985
  store i32 138, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 116), align 4, !dbg !1986
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 128) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !1987
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 144) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0xC020333320000000, float noundef 1.000000e+00) #11, !dbg !1988
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 160) to ptr), float noundef 5.300000e+01, float noundef 1.470000e+02, float noundef 2.420000e+02, float noundef 2.190000e+02) #11, !dbg !1989
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 176), align 4, !dbg !1990
  store i32 39, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 180), align 4, !dbg !1991
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 192) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !1992
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 208) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0xC020333320000000, float noundef 1.000000e+00) #11, !dbg !1993
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 224) to ptr), float noundef 5.300000e+01, float noundef 1.470000e+02, float noundef 2.420000e+02, float noundef 2.190000e+02) #11, !dbg !1994
  store i32 1, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 240), align 4, !dbg !1995
  store i32 40, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 244), align 4, !dbg !1996
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 256) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !1997
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 272) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -8.500000e+00, float noundef 1.000000e+00) #11, !dbg !1998
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 288) to ptr), float noundef 2.200000e+02, float noundef 2.200000e+02, float noundef 2.400000e+02, float noundef 2.550000e+02) #11, !dbg !1999
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 304), align 4, !dbg !2000
  store i32 60, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 308), align 4, !dbg !2001
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 320) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !2002
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 336) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.050000e+01, float noundef 1.000000e+00) #11, !dbg !2003
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 352) to ptr), float noundef 2.200000e+02, float noundef 2.200000e+02, float noundef 2.400000e+02, float noundef 2.550000e+02) #11, !dbg !2004
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 368), align 4, !dbg !2005
  store i32 148, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 372), align 4, !dbg !2006
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 384) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !2007
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 400) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.600000e+01, float noundef 1.000000e+00) #11, !dbg !2008
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 416) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 2.300000e+02) #11, !dbg !2009
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 432), align 4, !dbg !2010
  store i32 111, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 436), align 4, !dbg !2011
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 448) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.500000e+00, float noundef 1.000000e+00) #11, !dbg !2012
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 464) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.600000e+01, float noundef 1.000000e+00) #11, !dbg !2013
  tail call void @Vec4_Set(ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 480) to ptr), float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 2.300000e+02) #11, !dbg !2014
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 496), align 4, !dbg !2015
  store i32 97, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gEftBladeDef to ptr addrspace(271)), i32 500), align 4, !dbg !2016
    #dbg_value(i64 16, !1971, !DIExpression(), !2017)
  %4 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2018
    #dbg_value(i32 %4, !1973, !DIExpression(), !2017)
  %5 = tail call ptr @BtlPool_Alloc(i32 noundef %4, i32 noundef 16) #11, !dbg !2019
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2020
  store ptr addrspace(271) %6, ptr @gEftBlade, align 4, !dbg !2021
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 16) #11, !dbg !2022
  %8 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2023
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !2024
  store ptr addrspace(271) addrspacecast (ptr @gEftBladeColor to ptr addrspace(271)), ptr addrspace(271) %9, align 4, !dbg !2025
  %10 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 4784) #11, !dbg !2026
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2027
  %12 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2028
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !2029
  %13 = tail call i32 @BtlCharApi_GetChara(i32 noundef 0) #11, !dbg !2030
  %14 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2031
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !2032
  store i32 %13, ptr addrspace(271) %15, align 4, !dbg !2033
  %16 = tail call i32 @BtlCharApi_GetChara(i32 noundef 1) #11, !dbg !2034
  %17 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2035
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2035
  store i32 %16, ptr addrspace(271) %18, align 4, !dbg !2036
    #dbg_assign(i1 poison, !1919, !DIExpression(), !1975, ptr %3, !DIExpression(), !2037)
    #dbg_value(i32 0, !1918, !DIExpression(), !2037)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2039
  %19 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 4768) #11, !dbg !2040
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 4736, !dbg !2041
  store i32 0, ptr %20, align 16, !dbg !2042, !DIAssignID !2043
    #dbg_assign(i32 0, !1919, !DIExpression(DW_OP_LLVM_fragment, 37888, 32), !2043, ptr %20, !DIExpression(), !2037)
  %21 = call i32 @Port_Rand() #11, !dbg !2044
  %22 = srem i32 %21, 30, !dbg !2045
  %23 = add nsw i32 %22, 60, !dbg !2046
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 4740, !dbg !2047
  store i32 %23, ptr %24, align 4, !dbg !2048, !DIAssignID !2049
    #dbg_assign(i32 %23, !1919, !DIExpression(DW_OP_LLVM_fragment, 37920, 32), !2049, ptr %24, !DIExpression(), !2037)
  %25 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2050
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !2051
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2050
  %28 = call ptr @BtlTaskList_AddTail(ptr noundef %27, ptr noundef nonnull @gEftBladeClass, ptr noundef nonnull %3) #11, !dbg !2052
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2053
    #dbg_assign(i1 poison, !1919, !DIExpression(), !1974, ptr %2, !DIExpression(), !2054)
    #dbg_value(i32 1, !1918, !DIExpression(), !2054)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2056
  %29 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 4768) #11, !dbg !2057
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 4736, !dbg !2058
  store i32 1, ptr %30, align 16, !dbg !2059, !DIAssignID !2060
    #dbg_assign(i32 1, !1919, !DIExpression(DW_OP_LLVM_fragment, 37888, 32), !2060, ptr %30, !DIExpression(), !2054)
  %31 = call i32 @Port_Rand() #11, !dbg !2061
  %32 = srem i32 %31, 30, !dbg !2062
  %33 = add nsw i32 %32, 60, !dbg !2063
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 4740, !dbg !2064
  store i32 %33, ptr %34, align 4, !dbg !2065, !DIAssignID !2066
    #dbg_assign(i32 %33, !1919, !DIExpression(DW_OP_LLVM_fragment, 37920, 32), !2066, ptr %34, !DIExpression(), !2054)
  %35 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2067
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !2068
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2067
  %38 = call ptr @BtlTaskList_AddTail(ptr noundef %37, ptr noundef nonnull @gEftBladeClass, ptr noundef nonnull %2) #11, !dbg !2069
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2070
  ret void, !dbg !2071
}

; Function Attrs: noimplicitfloat
declare !dbg !2072 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBladeMgr_Term() local_unnamed_addr #0 !dbg !2073 {
  %1 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2088
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2089
  br i1 %2, label %6, label %3, !dbg !2090

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !2075, !DIExpression(), !2091)
  %4 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2092
    #dbg_value(i32 %4, !2087, !DIExpression(), !2091)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2093
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #11, !dbg !2094
  store ptr addrspace(271) null, ptr @gEftBlade, align 4, !dbg !2095
  br label %6, !dbg !2096

6:                                                ; preds = %3, %0
  ret void, !dbg !2097
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBladeMgr_Update() local_unnamed_addr #6 !dbg !2098 {
  ret void, !dbg !2099
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !2100 {
    #dbg_value(ptr %0, !2105, !DIExpression(), !2114)
    #dbg_value(ptr %1, !2106, !DIExpression(), !2114)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2115
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2116
    #dbg_value(ptr addrspace(271) %4, !2107, !DIExpression(), !2114)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2117
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 4784) #11, !dbg !2118
  %p32fix.2 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(4768) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(4768) %1, i64 4768, i1 false), !dbg !2119
  %7 = tail call i32 @Port_Rand() #11, !dbg !2120
  %8 = sitofp i32 %7 to float, !dbg !2121
  %9 = fdiv float %8, 0x41DFFFFFE0000000, !dbg !2122
  %10 = fmul float %9, 2.000000e+01, !dbg !2123
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4768, !dbg !2124
  store float %10, ptr addrspace(271) %11, align 16, !dbg !2125
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4772, !dbg !2126
  store float -1.000000e+01, ptr addrspace(271) %12, align 4, !dbg !2127
  %13 = tail call i32 @Port_Rand() #11, !dbg !2128
  %14 = sitofp i32 %13 to float, !dbg !2129
  %15 = fdiv float %14, 0x41DFFFFFE0000000, !dbg !2130
  %16 = fmul float %15, 2.000000e+01, !dbg !2131
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4776, !dbg !2132
  store float %16, ptr addrspace(271) %17, align 8, !dbg !2133
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4780, !dbg !2134
  store float 1.000000e+00, ptr addrspace(271) %18, align 4, !dbg !2135
  ret void, !dbg !2136
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlade_Term() local_unnamed_addr #6 !dbg !2137 {
  ret void, !dbg !2138
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBlade_Reset() local_unnamed_addr #6 !dbg !2139 {
  ret void, !dbg !2140
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_AddPoint(ptr noundef %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2141 {
  %5 = alloca %struct.EftAaVec, align 16, !DIAssignID !2163
    #dbg_assign(i1 poison, !2156, !DIExpression(), !2163, ptr %5, !DIExpression(), !2164)
  %6 = alloca %struct.EftAaVec, align 16, !DIAssignID !2165
    #dbg_assign(i1 poison, !2161, !DIExpression(), !2165, ptr %6, !DIExpression(), !2164)
  %7 = alloca %struct.EftAaVec, align 16, !DIAssignID !2166
    #dbg_assign(i1 poison, !2162, !DIExpression(), !2166, ptr %7, !DIExpression(), !2164)
    #dbg_value(ptr %0, !2145, !DIExpression(), !2167)
    #dbg_value(ptr %1, !2146, !DIExpression(DW_OP_deref), !2167)
    #dbg_value(ptr %2, !2147, !DIExpression(DW_OP_deref), !2167)
    #dbg_value(i32 %3, !2148, !DIExpression(), !2167)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4752, !dbg !2168
  %9 = load i32, ptr %8, align 16, !dbg !2169
    #dbg_value(i32 %9, !2149, !DIExpression(), !2167)
  %10 = add nsw i32 %9, 124, !dbg !2170
  %11 = and i32 %10, 127, !dbg !2171
    #dbg_value(i32 %11, !2150, !DIExpression(), !2167)
  %12 = add nsw i32 %9, 125, !dbg !2172
  %13 = and i32 %12, 127, !dbg !2173
    #dbg_value(i32 %13, !2151, !DIExpression(), !2167)
  %14 = add nsw i32 %9, 127, !dbg !2174
  %15 = and i32 %14, 127, !dbg !2175
    #dbg_value(i32 %15, !2152, !DIExpression(), !2167)
  %16 = add nsw i32 %9, 126, !dbg !2176
  %17 = and i32 %16, 127, !dbg !2177
    #dbg_value(i32 %17, !2153, !DIExpression(), !2167)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4748, !dbg !2178
  %19 = load i32, ptr %18, align 4, !dbg !2179
    #dbg_value(i32 %19, !2154, !DIExpression(), !2167)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4756, !dbg !2180
  %21 = load i32, ptr %20, align 4, !dbg !2180
  %22 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %3) #11, !dbg !2182
  %23 = icmp eq i32 %21, %22, !dbg !2183
  br i1 %23, label %36, label %24, !dbg !2184

24:                                               ; preds = %4
  %25 = load i32, ptr %20, align 4, !dbg !2185
  %26 = icmp eq i32 %25, 0, !dbg !2186
  br i1 %26, label %27, label %36, !dbg !2187

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4096
    #dbg_value(i32 0, !2155, !DIExpression(), !2167)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4160
    #dbg_value(i64 0, !2155, !DIExpression(), !2167)
  tail call void @Vec4_Copy(ptr noundef nonnull %28, ptr noundef %1) #11, !dbg !2188
  tail call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef %2) #11, !dbg !2192
    #dbg_value(i64 1, !2155, !DIExpression(), !2167)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4112, !dbg !2193
  tail call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef %1) #11, !dbg !2188
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4176, !dbg !2194
  tail call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef %2) #11, !dbg !2192
    #dbg_value(i64 2, !2155, !DIExpression(), !2167)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4128, !dbg !2193
  tail call void @Vec4_Copy(ptr noundef nonnull %32, ptr noundef %1) #11, !dbg !2188
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4192, !dbg !2194
  tail call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef %2) #11, !dbg !2192
    #dbg_value(i64 3, !2155, !DIExpression(), !2167)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4144, !dbg !2193
  tail call void @Vec4_Copy(ptr noundef nonnull %34, ptr noundef %1) #11, !dbg !2188
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4208, !dbg !2194
  tail call void @Vec4_Copy(ptr noundef nonnull %35, ptr noundef %2) #11, !dbg !2192
    #dbg_value(i64 4, !2155, !DIExpression(), !2167)
  br label %36, !dbg !2195

36:                                               ; preds = %27, %24, %4
  %37 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %3) #11, !dbg !2195
  store i32 %37, ptr %20, align 4, !dbg !2196
  %38 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %3) #11, !dbg !2197
  %39 = icmp eq i32 %38, 0, !dbg !2199
  br i1 %39, label %51, label %40, !dbg !2200

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 4096
    #dbg_value(i32 0, !2155, !DIExpression(), !2167)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4160
    #dbg_value(i64 0, !2155, !DIExpression(), !2167)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4112, !dbg !2201
  tail call void @Vec4_Copy(ptr noundef nonnull %41, ptr noundef nonnull %43) #11, !dbg !2205
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 4176, !dbg !2206
  tail call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull %44) #11, !dbg !2207
    #dbg_value(i64 1, !2155, !DIExpression(), !2167)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4128, !dbg !2201
  tail call void @Vec4_Copy(ptr noundef nonnull %43, ptr noundef nonnull %45) #11, !dbg !2205
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4192, !dbg !2206
  tail call void @Vec4_Copy(ptr noundef nonnull %44, ptr noundef nonnull %46) #11, !dbg !2207
    #dbg_value(i64 2, !2155, !DIExpression(), !2167)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4144, !dbg !2201
  tail call void @Vec4_Copy(ptr noundef nonnull %45, ptr noundef nonnull %47) #11, !dbg !2205
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4208, !dbg !2206
  tail call void @Vec4_Copy(ptr noundef nonnull %46, ptr noundef nonnull %48) #11, !dbg !2207
    #dbg_value(i64 3, !2155, !DIExpression(), !2167)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 4144, !dbg !2208
  tail call void @Vec4_Copy(ptr noundef nonnull %49, ptr noundef %1) #11, !dbg !2209
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4208, !dbg !2210
  tail call void @Vec4_Copy(ptr noundef nonnull %50, ptr noundef %2) #11, !dbg !2211
  br label %51, !dbg !2212

51:                                               ; preds = %40, %36
  %52 = icmp eq i32 %9, %19, !dbg !2213
  %53 = icmp eq i32 %15, %19
  %54 = select i1 %52, i1 true, i1 %53, !dbg !2214
  %55 = icmp eq i32 %17, %19
  %56 = select i1 %54, i1 true, i1 %55, !dbg !2214
  %57 = icmp eq i32 %13, %19
  %58 = select i1 %56, i1 true, i1 %57, !dbg !2214
  %59 = icmp eq i32 %11, %19
  %60 = select i1 %58, i1 true, i1 %59, !dbg !2214
  %61 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %3) #11, !dbg !2215
  %62 = icmp eq i32 %61, 0, !dbg !2215
  br i1 %60, label %63, label %77, !dbg !2214

63:                                               ; preds = %51
  br i1 %62, label %197, label %64, !dbg !2216

64:                                               ; preds = %63
  %65 = sext i32 %9 to i64, !dbg !2219
  %66 = getelementptr inbounds %struct.EftAaVec, ptr %0, i64 %65, !dbg !2219
  tail call void @Vec4_Copy(ptr noundef %66, ptr noundef %1) #11, !dbg !2221
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 2048, !dbg !2222
  %68 = getelementptr inbounds %struct.EftAaVec, ptr %67, i64 %65, !dbg !2223
  tail call void @Vec4_Copy(ptr noundef nonnull %68, ptr noundef %2) #11, !dbg !2224
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 4224, !dbg !2225
  %70 = getelementptr inbounds i32, ptr %69, i64 %65, !dbg !2226
  store i32 81, ptr %70, align 4, !dbg !2227
  %71 = add nsw i32 %9, 1, !dbg !2228
  %72 = and i32 %71, 127, !dbg !2229
    #dbg_value(i32 %72, !2149, !DIExpression(), !2167)
  %73 = icmp eq i32 %72, %19, !dbg !2230
  br i1 %73, label %74, label %197, !dbg !2232

74:                                               ; preds = %64
  %75 = add nuw nsw i32 %19, 1, !dbg !2233
  %76 = and i32 %75, 127, !dbg !2235
    #dbg_value(i32 %76, !2154, !DIExpression(), !2167)
  br label %197, !dbg !2236

77:                                               ; preds = %51
  br i1 %62, label %197, label %78, !dbg !2237

78:                                               ; preds = %77
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2238
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !2239
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !2240
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 4144, !dbg !2241
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 4128, !dbg !2242
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %79, ptr noundef nonnull %80) #11, !dbg !2243
  %81 = call float @Vec3_Length(ptr noundef nonnull %7) #11, !dbg !2244
  %82 = fcmp ugt float %81, 1.000000e+00, !dbg !2246
  br i1 %82, label %83, label %182, !dbg !2247

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !2248
  %85 = zext nneg i32 %15 to i64, !dbg !2249
  %86 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %85, !dbg !2249
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %86) #11, !dbg !2251
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 2048, !dbg !2252
  %88 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %85, !dbg !2253
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %88) #11, !dbg !2254
  call void @EftBlade_Spline(ptr noundef %86, ptr noundef nonnull %84, float noundef 0x3FB9999980000000) #13, !dbg !2255
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 4160, !dbg !2256
  call void @EftBlade_Spline(ptr noundef nonnull %88, ptr noundef nonnull %89, float noundef 0x3FB9999980000000) #13, !dbg !2257
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 4224, !dbg !2258
  %91 = getelementptr inbounds nuw i32, ptr %90, i64 %85, !dbg !2259
  store i32 76, ptr %91, align 4, !dbg !2260
  %92 = sext i32 %9 to i64, !dbg !2261
  %93 = getelementptr inbounds %struct.EftAaVec, ptr %0, i64 %92, !dbg !2261
  call void @EftBlade_Spline(ptr noundef %93, ptr noundef nonnull %84, float noundef 0x3FC9999980000000) #13, !dbg !2262
  %94 = getelementptr inbounds %struct.EftAaVec, ptr %87, i64 %92, !dbg !2263
  call void @EftBlade_Spline(ptr noundef nonnull %94, ptr noundef nonnull %89, float noundef 0x3FC9999980000000) #13, !dbg !2264
  %95 = getelementptr inbounds i32, ptr %90, i64 %92, !dbg !2265
  store i32 78, ptr %95, align 4, !dbg !2266
  %96 = add nsw i32 %9, 1, !dbg !2267
  %97 = and i32 %96, 127, !dbg !2268
    #dbg_value(i32 %96, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %98 = icmp eq i32 %97, %19, !dbg !2269
  %99 = add nuw nsw i32 %19, 1, !dbg !2271
  %100 = and i32 %99, 127, !dbg !2271
  %101 = select i1 %98, i32 %100, i32 %19, !dbg !2271
    #dbg_value(i32 %101, !2154, !DIExpression(), !2167)
  %102 = zext nneg i32 %97 to i64, !dbg !2272
  %103 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %102, !dbg !2272
  call void @EftBlade_Spline(ptr noundef %103, ptr noundef nonnull %84, float noundef 0x3FD3333320000000) #13, !dbg !2273
  %104 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %102, !dbg !2274
  call void @EftBlade_Spline(ptr noundef nonnull %104, ptr noundef nonnull %89, float noundef 0x3FD3333320000000) #13, !dbg !2275
  %105 = getelementptr inbounds nuw i32, ptr %90, i64 %102, !dbg !2276
  store i32 80, ptr %105, align 4, !dbg !2277
  %106 = add i32 %9, 2, !dbg !2278
  %107 = and i32 %106, 127, !dbg !2279
    #dbg_value(i32 %106, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %108 = icmp eq i32 %107, %101, !dbg !2280
  %109 = add nuw nsw i32 %101, 1, !dbg !2282
  %110 = and i32 %109, 127, !dbg !2282
  %111 = select i1 %108, i32 %110, i32 %101, !dbg !2282
    #dbg_value(i32 %111, !2154, !DIExpression(), !2167)
  %112 = zext nneg i32 %107 to i64, !dbg !2283
  %113 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %112, !dbg !2283
  call void @EftBlade_Spline(ptr noundef %113, ptr noundef nonnull %84, float noundef 0x3FD9999980000000) #13, !dbg !2284
  %114 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %112, !dbg !2285
  call void @EftBlade_Spline(ptr noundef nonnull %114, ptr noundef nonnull %89, float noundef 0x3FD9999980000000) #13, !dbg !2286
  %115 = getelementptr inbounds nuw i32, ptr %90, i64 %112, !dbg !2287
  store i32 82, ptr %115, align 4, !dbg !2288
  %116 = add i32 %9, 3, !dbg !2289
  %117 = and i32 %116, 127, !dbg !2290
    #dbg_value(i32 %116, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %118 = icmp eq i32 %117, %111, !dbg !2291
  %119 = add nuw nsw i32 %111, 1, !dbg !2293
  %120 = and i32 %119, 127, !dbg !2293
  %121 = select i1 %118, i32 %120, i32 %111, !dbg !2293
    #dbg_value(i32 %121, !2154, !DIExpression(), !2167)
  %122 = zext nneg i32 %117 to i64, !dbg !2294
  %123 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %122, !dbg !2294
  call void @EftBlade_Spline(ptr noundef %123, ptr noundef nonnull %84, float noundef 5.000000e-01) #13, !dbg !2295
  %124 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %122, !dbg !2296
  call void @EftBlade_Spline(ptr noundef nonnull %124, ptr noundef nonnull %89, float noundef 5.000000e-01) #13, !dbg !2297
  %125 = getelementptr inbounds nuw i32, ptr %90, i64 %122, !dbg !2298
  store i32 84, ptr %125, align 4, !dbg !2299
  %126 = add i32 %9, 4, !dbg !2300
  %127 = and i32 %126, 127, !dbg !2301
    #dbg_value(i32 %126, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %128 = icmp eq i32 %127, %121, !dbg !2302
  %129 = add nuw nsw i32 %121, 1, !dbg !2304
  %130 = and i32 %129, 127, !dbg !2304
  %131 = select i1 %128, i32 %130, i32 %121, !dbg !2304
    #dbg_value(i32 %131, !2154, !DIExpression(), !2167)
  %132 = zext nneg i32 %127 to i64, !dbg !2305
  %133 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %132, !dbg !2305
  call void @EftBlade_Spline(ptr noundef %133, ptr noundef nonnull %84, float noundef 0x3FE3333320000000) #13, !dbg !2306
  %134 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %132, !dbg !2307
  call void @EftBlade_Spline(ptr noundef nonnull %134, ptr noundef nonnull %89, float noundef 0x3FE3333320000000) #13, !dbg !2308
  %135 = getelementptr inbounds nuw i32, ptr %90, i64 %132, !dbg !2309
  store i32 86, ptr %135, align 4, !dbg !2310
  %136 = add i32 %9, 5, !dbg !2311
  %137 = and i32 %136, 127, !dbg !2312
    #dbg_value(i32 %136, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %138 = icmp eq i32 %137, %131, !dbg !2313
  %139 = add nuw nsw i32 %131, 1, !dbg !2315
  %140 = and i32 %139, 127, !dbg !2315
  %141 = select i1 %138, i32 %140, i32 %131, !dbg !2315
    #dbg_value(i32 %141, !2154, !DIExpression(), !2167)
  %142 = zext nneg i32 %137 to i64, !dbg !2316
  %143 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %142, !dbg !2316
  call void @EftBlade_Spline(ptr noundef %143, ptr noundef nonnull %84, float noundef 0x3FE6666660000000) #13, !dbg !2317
  %144 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %142, !dbg !2318
  call void @EftBlade_Spline(ptr noundef nonnull %144, ptr noundef nonnull %89, float noundef 0x3FE6666660000000) #13, !dbg !2319
  %145 = getelementptr inbounds nuw i32, ptr %90, i64 %142, !dbg !2320
  store i32 88, ptr %145, align 4, !dbg !2321
  %146 = add i32 %9, 6, !dbg !2322
  %147 = and i32 %146, 127, !dbg !2323
    #dbg_value(i32 %146, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %148 = icmp eq i32 %147, %141, !dbg !2324
  %149 = add nuw nsw i32 %141, 1, !dbg !2326
  %150 = and i32 %149, 127, !dbg !2326
  %151 = select i1 %148, i32 %150, i32 %141, !dbg !2326
    #dbg_value(i32 %151, !2154, !DIExpression(), !2167)
  %152 = zext nneg i32 %147 to i64, !dbg !2327
  %153 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %152, !dbg !2327
  call void @EftBlade_Spline(ptr noundef %153, ptr noundef nonnull %84, float noundef 0x3FE9999980000000) #13, !dbg !2328
  %154 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %152, !dbg !2329
  call void @EftBlade_Spline(ptr noundef nonnull %154, ptr noundef nonnull %89, float noundef 0x3FE9999980000000) #13, !dbg !2330
  %155 = getelementptr inbounds nuw i32, ptr %90, i64 %152, !dbg !2331
  store i32 90, ptr %155, align 4, !dbg !2332
  %156 = add i32 %9, 7, !dbg !2333
  %157 = and i32 %156, 127, !dbg !2334
    #dbg_value(i32 %156, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %158 = icmp eq i32 %157, %151, !dbg !2335
  %159 = add nuw nsw i32 %151, 1, !dbg !2337
  %160 = and i32 %159, 127, !dbg !2337
  %161 = select i1 %158, i32 %160, i32 %151, !dbg !2337
    #dbg_value(i32 %161, !2154, !DIExpression(), !2167)
  %162 = zext nneg i32 %157 to i64, !dbg !2338
  %163 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %162, !dbg !2338
  call void @EftBlade_Spline(ptr noundef %163, ptr noundef nonnull %84, float noundef 0x3FECCCCCC0000000) #13, !dbg !2339
  %164 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %162, !dbg !2340
  call void @EftBlade_Spline(ptr noundef nonnull %164, ptr noundef nonnull %89, float noundef 0x3FECCCCCC0000000) #13, !dbg !2341
  %165 = getelementptr inbounds nuw i32, ptr %90, i64 %162, !dbg !2342
  store i32 92, ptr %165, align 4, !dbg !2343
  %166 = add i32 %9, 8, !dbg !2344
  %167 = and i32 %166, 127, !dbg !2345
    #dbg_value(i32 %166, !2149, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2167)
  %168 = icmp eq i32 %167, %161, !dbg !2346
  %169 = add nuw nsw i32 %161, 1, !dbg !2348
  %170 = and i32 %169, 127, !dbg !2348
  %171 = select i1 %168, i32 %170, i32 %161, !dbg !2348
    #dbg_value(i32 %171, !2154, !DIExpression(), !2167)
  %172 = zext nneg i32 %167 to i64, !dbg !2349
  %173 = getelementptr inbounds nuw %struct.EftAaVec, ptr %0, i64 %172, !dbg !2349
  call void @Vec4_Copy(ptr noundef %173, ptr noundef nonnull %5) #11, !dbg !2350
  %174 = getelementptr inbounds nuw %struct.EftAaVec, ptr %87, i64 %172, !dbg !2351
  call void @Vec4_Copy(ptr noundef nonnull %174, ptr noundef nonnull %6) #11, !dbg !2352
  %175 = getelementptr inbounds nuw i32, ptr %90, i64 %172, !dbg !2353
  store i32 94, ptr %175, align 4, !dbg !2354
  %176 = add i32 %9, 9, !dbg !2355
  %177 = and i32 %176, 127, !dbg !2356
    #dbg_value(i32 %177, !2149, !DIExpression(), !2167)
  %178 = icmp eq i32 %177, %171, !dbg !2357
  br i1 %178, label %179, label %182, !dbg !2359

179:                                              ; preds = %83
  %180 = add nuw nsw i32 %171, 1, !dbg !2360
  %181 = and i32 %180, 127, !dbg !2362
    #dbg_value(i32 %181, !2154, !DIExpression(), !2167)
  br label %182, !dbg !2363

182:                                              ; preds = %83, %179, %78
  %183 = phi i32 [ %9, %78 ], [ %171, %179 ], [ %177, %83 ], !dbg !2167
  %184 = phi i32 [ %19, %78 ], [ %181, %179 ], [ %171, %83 ], !dbg !2167
    #dbg_value(i32 %184, !2154, !DIExpression(), !2167)
    #dbg_value(i32 %183, !2149, !DIExpression(), !2167)
  %185 = sext i32 %183 to i64, !dbg !2364
  %186 = getelementptr inbounds %struct.EftAaVec, ptr %0, i64 %185, !dbg !2364
  call void @Vec4_Copy(ptr noundef %186, ptr noundef %1) #11, !dbg !2365
  %187 = getelementptr inbounds nuw i8, ptr %0, i64 2048, !dbg !2366
  %188 = getelementptr inbounds %struct.EftAaVec, ptr %187, i64 %185, !dbg !2367
  call void @Vec4_Copy(ptr noundef nonnull %188, ptr noundef %2) #11, !dbg !2368
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 4224, !dbg !2369
  %190 = getelementptr inbounds i32, ptr %189, i64 %185, !dbg !2370
  store i32 96, ptr %190, align 4, !dbg !2371
  %191 = add nsw i32 %183, 1, !dbg !2372
  %192 = and i32 %191, 127, !dbg !2373
    #dbg_value(i32 %192, !2149, !DIExpression(), !2167)
  %193 = icmp eq i32 %192, %184, !dbg !2374
  %194 = add nuw nsw i32 %184, 1, !dbg !2376
  %195 = and i32 %194, 127, !dbg !2376
  %196 = select i1 %193, i32 %195, i32 %184, !dbg !2376
    #dbg_value(i32 %196, !2154, !DIExpression(), !2167)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2377
  br label %197, !dbg !2378

197:                                              ; preds = %77, %182, %63, %74, %64
  %198 = phi i32 [ %19, %74 ], [ %72, %64 ], [ %9, %63 ], [ %192, %182 ], [ %9, %77 ], !dbg !2167
  %199 = phi i32 [ %76, %74 ], [ %19, %64 ], [ %19, %63 ], [ %196, %182 ], [ %19, %77 ], !dbg !2167
    #dbg_value(i32 %199, !2154, !DIExpression(), !2167)
    #dbg_value(i32 %198, !2149, !DIExpression(), !2167)
  store i32 %199, ptr %18, align 4, !dbg !2379
  store i32 %198, ptr %8, align 16, !dbg !2380
  ret void, !dbg !2381
}

; Function Attrs: noimplicitfloat
declare !dbg !2382 dso_local i32 @BtlCharApi_HasWeaponOut(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_Spline(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2383 {
  %4 = alloca %struct.EftAaVec, align 16, !DIAssignID !2397
    #dbg_assign(i1 poison, !2391, !DIExpression(), !2397, ptr %4, !DIExpression(), !2398)
  %5 = alloca %struct.EftAaVec, align 16, !DIAssignID !2399
    #dbg_assign(i1 poison, !2392, !DIExpression(), !2399, ptr %5, !DIExpression(), !2398)
  %6 = alloca %struct.EftAaVec, align 16, !DIAssignID !2400
    #dbg_assign(i1 poison, !2393, !DIExpression(), !2400, ptr %6, !DIExpression(), !2398)
  %7 = alloca %struct.EftAaVec, align 16, !DIAssignID !2401
    #dbg_assign(i1 poison, !2394, !DIExpression(), !2401, ptr %7, !DIExpression(), !2398)
    #dbg_value(ptr %0, !2388, !DIExpression(), !2398)
    #dbg_value(ptr %1, !2389, !DIExpression(), !2398)
    #dbg_value(float %2, !2390, !DIExpression(), !2398)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2402
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2403
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !2404
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !2405
  %8 = fmul float %2, %2, !dbg !2406
    #dbg_value(float %8, !2395, !DIExpression(), !2398)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2407
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %9, ptr noundef %1) #11, !dbg !2408
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2409
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %10, ptr noundef nonnull %9) #11, !dbg !2410
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !2411
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2412
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %11, ptr noundef nonnull %10) #11, !dbg !2413
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef nonnull %5) #11, !dbg !2414
  %12 = fmul float %2, %8, !dbg !2415
    #dbg_value(float %12, !2396, !DIExpression(), !2398)
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef 5.000000e-01) #11, !dbg !2416
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef 5.000000e-01) #11, !dbg !2417
  %13 = fmul float %12, 2.000000e+00, !dbg !2418
  %14 = fmul float %8, 3.000000e+00, !dbg !2419
  %15 = fsub float %13, %14, !dbg !2420
  %16 = fadd float %15, 1.000000e+00, !dbg !2421
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %9, float noundef %16) #11, !dbg !2422
  %17 = fmul float %8, 2.000000e+00, !dbg !2423
  %18 = fsub float %12, %17, !dbg !2424
  %19 = fadd float %2, %18, !dbg !2425
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %19) #11, !dbg !2426
  %20 = fsub float %12, %8, !dbg !2427
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %20) #11, !dbg !2428
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %4) #11, !dbg !2429
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !2430
  %21 = fsub float %14, %13, !dbg !2431
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %10, float noundef %21) #11, !dbg !2432
  call void @Vec4_Add(ptr noundef %0, ptr noundef nonnull %6, ptr noundef nonnull %4) #11, !dbg !2433
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !2434
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !2434
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2434
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2434
  ret void, !dbg !2435
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2436 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2450
    #dbg_assign(i1 poison, !2441, !DIExpression(), !2450, ptr %2, !DIExpression(), !2451)
  %3 = alloca %struct.EftAaVec, align 16, !DIAssignID !2452
    #dbg_assign(i1 poison, !2442, !DIExpression(), !2452, ptr %3, !DIExpression(), !2451)
  %4 = alloca %struct.EftAaVec, align 16, !DIAssignID !2453
    #dbg_assign(i1 poison, !2443, !DIExpression(), !2453, ptr %4, !DIExpression(), !2451)
  %5 = alloca [2 x %struct.EftAaVec], align 16, !DIAssignID !2454
    #dbg_assign(i1 poison, !2444, !DIExpression(), !2454, ptr %5, !DIExpression(), !2451)
  %6 = alloca %struct.EftAaVec, align 16
  %7 = alloca %struct.EftAaVec, align 16
    #dbg_value(ptr %0, !2438, !DIExpression(), !2451)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2455
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2456
    #dbg_value(ptr addrspace(271) %9, !2439, !DIExpression(), !2451)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2457
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2458
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2459
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2460
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %5, ptr noundef nonnull align 16 dereferenceable(32) @__const.EftBlade_Update.blade, i64 32, i1 false), !dbg !2461, !DIAssignID !2462
    #dbg_assign(i1 poison, !2444, !DIExpression(), !2462, ptr %5, !DIExpression(), !2451)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4752, !dbg !2463
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !2464
    #dbg_value(i32 %11, !2446, !DIExpression(), !2451)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4748, !dbg !2465
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2466
    #dbg_value(i32 %13, !2447, !DIExpression(), !2451)
  %14 = tail call ptr @Battle_GetWork() #11, !dbg !2467
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 6640, !dbg !2469
  %16 = load i64, ptr %15, align 8, !dbg !2469
  %17 = and i64 %16, 256, !dbg !2470
  %18 = icmp eq i64 %17, 0, !dbg !2471
  br i1 %18, label %19, label %96, !dbg !2472

19:                                               ; preds = %1
    #dbg_value(i32 %13, !2448, !DIExpression(), !2451)
  %20 = icmp eq i32 %13, %11, !dbg !2473
  br i1 %20, label %36, label %21, !dbg !2475

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4224
  br label %23, !dbg !2475

23:                                               ; preds = %21, %32
  %24 = phi i32 [ %13, %21 ], [ %34, %32 ]
    #dbg_value(i32 %24, !2448, !DIExpression(), !2451)
  %25 = getelementptr inbounds i32, ptr addrspace(271) %22, i32 %24, !dbg !2476
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2476
  %27 = icmp sgt i32 %26, 0, !dbg !2479
  br i1 %27, label %28, label %32, !dbg !2480

28:                                               ; preds = %23
  %29 = add nsw i32 %26, -20, !dbg !2481
  store i32 %29, ptr addrspace(271) %25, align 4, !dbg !2483
  %30 = icmp samesign ult i32 %26, 21, !dbg !2484
  br i1 %30, label %31, label %32, !dbg !2486

31:                                               ; preds = %28
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !2487
  store i32 %24, ptr addrspace(271) %12, align 4, !dbg !2489
  br label %32, !dbg !2490

32:                                               ; preds = %23, %31, %28
  %33 = add nsw i32 %24, 1, !dbg !2491
  %34 = and i32 %33, 127, !dbg !2492
    #dbg_value(i32 %34, !2448, !DIExpression(), !2451)
  %35 = icmp eq i32 %34, %11, !dbg !2493
  br i1 %35, label %36, label %23, !dbg !2494, !llvm.loop !2495

36:                                               ; preds = %32, %19
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4736, !dbg !2498
  %38 = load i32, ptr addrspace(271) %37, align 16, !dbg !2498
  %39 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %38) #11, !dbg !2500
  %40 = icmp eq i32 %39, 0, !dbg !2501
  br i1 %40, label %94, label %41, !dbg !2502

41:                                               ; preds = %36
    #dbg_value(i32 0, !2449, !DIExpression(), !2451)
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 16
    #dbg_value(i64 0, !2449, !DIExpression(), !2451)
  %43 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 52), align 4, !dbg !2503
  %44 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %45 = tail call i32 @BtlCharApi_GetChara(i32 noundef %44) #11, !dbg !2509
  %46 = icmp eq i32 %43, %45, !dbg !2510
  br i1 %46, label %47, label %48, !dbg !2511

47:                                               ; preds = %41
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull @gEftBladeDef) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 16)) #11, !dbg !2514
  br label %48, !dbg !2515

48:                                               ; preds = %41, %47
    #dbg_value(i64 1, !2449, !DIExpression(), !2451)
  %49 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 116), align 4, !dbg !2503
  %50 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %51 = call i32 @BtlCharApi_GetChara(i32 noundef %50) #11, !dbg !2509
  %52 = icmp eq i32 %49, %51, !dbg !2516
  br i1 %52, label %53, label %54, !dbg !2517

53:                                               ; preds = %48
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 64)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 80)) #11, !dbg !2514
  br label %54, !dbg !2515

54:                                               ; preds = %53, %48
    #dbg_value(i64 2, !2449, !DIExpression(), !2451)
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 180), align 4, !dbg !2503
  %56 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %57 = call i32 @BtlCharApi_GetChara(i32 noundef %56) #11, !dbg !2509
  %58 = icmp eq i32 %55, %57, !dbg !2518
  br i1 %58, label %59, label %60, !dbg !2519

59:                                               ; preds = %54
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 128)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 144)) #11, !dbg !2514
  br label %60, !dbg !2515

60:                                               ; preds = %59, %54
    #dbg_value(i64 3, !2449, !DIExpression(), !2451)
  %61 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 244), align 4, !dbg !2503
  %62 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %63 = call i32 @BtlCharApi_GetChara(i32 noundef %62) #11, !dbg !2509
  %64 = icmp eq i32 %61, %63, !dbg !2520
  br i1 %64, label %65, label %66, !dbg !2521

65:                                               ; preds = %60
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 192)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 208)) #11, !dbg !2514
  br label %66, !dbg !2515

66:                                               ; preds = %65, %60
    #dbg_value(i64 4, !2449, !DIExpression(), !2451)
  %67 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 308), align 4, !dbg !2503
  %68 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %69 = call i32 @BtlCharApi_GetChara(i32 noundef %68) #11, !dbg !2509
  %70 = icmp eq i32 %67, %69, !dbg !2522
  br i1 %70, label %71, label %72, !dbg !2523

71:                                               ; preds = %66
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 256)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 272)) #11, !dbg !2514
  br label %72, !dbg !2515

72:                                               ; preds = %71, %66
    #dbg_value(i64 5, !2449, !DIExpression(), !2451)
  %73 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 372), align 4, !dbg !2503
  %74 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %75 = call i32 @BtlCharApi_GetChara(i32 noundef %74) #11, !dbg !2509
  %76 = icmp eq i32 %73, %75, !dbg !2524
  br i1 %76, label %77, label %78, !dbg !2525

77:                                               ; preds = %72
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 320)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 336)) #11, !dbg !2514
  br label %78, !dbg !2515

78:                                               ; preds = %77, %72
    #dbg_value(i64 6, !2449, !DIExpression(), !2451)
  %79 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 436), align 4, !dbg !2503
  %80 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %81 = call i32 @BtlCharApi_GetChara(i32 noundef %80) #11, !dbg !2509
  %82 = icmp eq i32 %79, %81, !dbg !2526
  br i1 %82, label %83, label %84, !dbg !2527

83:                                               ; preds = %78
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 384)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 400)) #11, !dbg !2514
  br label %84, !dbg !2515

84:                                               ; preds = %83, %78
    #dbg_value(i64 7, !2449, !DIExpression(), !2451)
  %85 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 500), align 4, !dbg !2503
  %86 = load i32, ptr addrspace(271) %37, align 16, !dbg !2508
  %87 = call i32 @BtlCharApi_GetChara(i32 noundef %86) #11, !dbg !2509
  %88 = icmp eq i32 %85, %87, !dbg !2528
  br i1 %88, label %89, label %90, !dbg !2529

89:                                               ; preds = %84
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 448)) #11, !dbg !2512
  call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 464)) #11, !dbg !2514
  br label %90, !dbg !2515

90:                                               ; preds = %89, %84
    #dbg_value(i64 8, !2449, !DIExpression(), !2451)
  %91 = load i32, ptr addrspace(271) %37, align 16, !dbg !2530
  call void @BtlCharApi_GetNodeMtx(i32 noundef %91, i32 noundef 64, ptr noundef nonnull %2) #11, !dbg !2531
  call void @Mtx_MulVec4(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %5) #11, !dbg !2532
  call void @Mtx_MulVec4(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull %42) #11, !dbg !2533
  %92 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2534
  %93 = load i32, ptr addrspace(271) %37, align 16, !dbg !2535
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !2536
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !2536
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !2536
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false), !dbg !2536
  call void @EftBlade_AddPoint(ptr noundef %92, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7, i32 noundef %93) #13, !dbg !2536
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !2536
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !2536
  br label %96, !dbg !2537

94:                                               ; preds = %36
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4756, !dbg !2538
  store i32 0, ptr addrspace(271) %95, align 4, !dbg !2540
  br label %96

96:                                               ; preds = %90, %94, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2541
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2541
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2541
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2541
  ret void, !dbg !2542
}

; Function Attrs: noimplicitfloat
declare !dbg !2543 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2555 dso_local void @BtlCharApi_GetNodeMtx(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlade_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2558 {
  %2 = alloca [3 x %struct.EftAaVec], align 16, !DIAssignID !2596
    #dbg_assign(i1 poison, !2562, !DIExpression(), !2596, ptr %2, !DIExpression(), !2597)
  %3 = alloca [3 x %struct.EftAaVec], align 16, !DIAssignID !2598
    #dbg_assign(i1 poison, !2564, !DIExpression(), !2598, ptr %3, !DIExpression(), !2597)
  %4 = alloca [3 x %struct.EftAaScr], align 16, !DIAssignID !2599
    #dbg_assign(i1 poison, !2565, !DIExpression(), !2599, ptr %4, !DIExpression(), !2597)
  %5 = alloca [3 x %struct.EftAaVec], align 16, !DIAssignID !2600
    #dbg_assign(i1 poison, !2567, !DIExpression(), !2600, ptr %5, !DIExpression(), !2597)
    #dbg_value(ptr %0, !2560, !DIExpression(), !2597)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2601
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2602
    #dbg_value(ptr addrspace(271) %7, !2561, !DIExpression(), !2597)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2603
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %2, i8 0, i64 48, i1 false), !dbg !2604, !DIAssignID !2605
    #dbg_assign(i8 0, !2562, !DIExpression(), !2605, ptr %2, !DIExpression(), !2597)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2606
  store float 1.000000e+00, ptr %8, align 4, !dbg !2604, !DIAssignID !2607
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2607, ptr %8, !DIExpression(), !2597)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2606
  store float 1.000000e+00, ptr %9, align 16, !dbg !2604, !DIAssignID !2608
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2608, ptr %9, !DIExpression(), !2597)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !2606
  store float 1.000000e+00, ptr %10, align 4, !dbg !2604, !DIAssignID !2609
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2609, ptr %10, !DIExpression(), !2597)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2606
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !2606
  store float 1.000000e+00, ptr %12, align 4, !dbg !2604, !DIAssignID !2610
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2610, ptr %12, !DIExpression(), !2597)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !2606
  store float 1.000000e+00, ptr %13, align 4, !dbg !2604, !DIAssignID !2611
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2611, ptr %13, !DIExpression(), !2597)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2612
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2613
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2614
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4752, !dbg !2615
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !2616
    #dbg_value(i32 %15, !2578, !DIExpression(), !2597)
    #dbg_value(i32 %15, !2579, !DIExpression(DW_OP_plus_uconst, 125, DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
    #dbg_value(i32 %15, !2580, !DIExpression(DW_OP_plus_uconst, 126, DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %16 = add nsw i32 %15, 127, !dbg !2617
  %17 = and i32 %16, 127, !dbg !2618
    #dbg_value(i32 %17, !2581, !DIExpression(), !2597)
    #dbg_value(i32 %15, !2582, !DIExpression(DW_OP_plus_uconst, 124, DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4748, !dbg !2619
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2620
    #dbg_value(i32 %19, !2583, !DIExpression(), !2597)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4736, !dbg !2621
  %21 = load i32, ptr addrspace(271) %20, align 16, !dbg !2621
  %22 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %21) #11, !dbg !2623
  %23 = icmp eq i32 %22, 0, !dbg !2624
  br i1 %23, label %24, label %264, !dbg !2625

24:                                               ; preds = %1
  %25 = add nsw i32 %15, 124, !dbg !2626
    #dbg_value(i32 %25, !2582, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %26 = and i32 %25, 127, !dbg !2627
    #dbg_value(i32 %26, !2582, !DIExpression(), !2597)
  %27 = add nsw i32 %15, 126, !dbg !2628
    #dbg_value(i32 %27, !2580, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %28 = and i32 %27, 127, !dbg !2629
    #dbg_value(i32 %28, !2580, !DIExpression(), !2597)
  %29 = add nsw i32 %15, 125, !dbg !2630
    #dbg_value(i32 %29, !2579, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %30 = and i32 %29, 127, !dbg !2631
    #dbg_value(i32 %30, !2579, !DIExpression(), !2597)
  %31 = icmp eq i32 %15, %19, !dbg !2632
  %32 = icmp eq i32 %17, %19
  %33 = select i1 %31, i1 true, i1 %32, !dbg !2634
  %34 = icmp eq i32 %28, %19
  %35 = select i1 %33, i1 true, i1 %34, !dbg !2634
  %36 = icmp eq i32 %30, %19
  %37 = select i1 %35, i1 true, i1 %36, !dbg !2634
  %38 = icmp eq i32 %26, %19
  %39 = select i1 %37, i1 true, i1 %38, !dbg !2634
  br i1 %39, label %264, label %40, !dbg !2634

40:                                               ; preds = %24
  %41 = load i32, ptr addrspace(271) %20, align 16, !dbg !2635
  %42 = tail call ptr @EftBlade_FindDef(i32 noundef %41) #13, !dbg !2636
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !2637
    #dbg_value(ptr addrspace(271) %43, !2584, !DIExpression(), !2597)
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !2638
  br i1 %44, label %264, label %45, !dbg !2640

45:                                               ; preds = %40
    #dbg_value(i32 poison, !2568, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2597)
    #dbg_value(i32 poison, !2568, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2597)
    #dbg_value(i32 poison, !2568, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2597)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 44, !dbg !2641
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !2642
  %48 = fptosi float %47 to i32, !dbg !2643
    #dbg_value(i32 %48, !2568, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2597)
  %49 = sitofp i32 %48 to float, !dbg !2644
  %50 = fdiv float %49, 2.550000e+02, !dbg !2645
    #dbg_value(float %50, !2585, !DIExpression(), !2597)
    #dbg_value(i32 %19, !2583, !DIExpression(), !2597)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 40, !dbg !2646
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !2647
  %53 = fptosi float %52 to i32, !dbg !2648
    #dbg_value(i32 %53, !2568, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2597)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 36, !dbg !2649
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2650
  %56 = fptosi float %55 to i32, !dbg !2651
    #dbg_value(i32 %56, !2568, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2597)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32, !dbg !2652
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !2653
  %59 = fptosi float %58 to i32, !dbg !2654
    #dbg_value(i32 %59, !2568, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2597)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4224
  %61 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2048
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 44
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %75 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48
  %78 = trunc i32 %59 to i8
  %79 = trunc i32 %56 to i8
  %80 = trunc i32 %53 to i8
  br label %81, !dbg !2655

81:                                               ; preds = %45, %90
  %82 = phi i32 [ %19, %45 ], [ %84, %90 ]
    #dbg_value(i32 %82, !2583, !DIExpression(), !2597)
  %83 = add nsw i32 %82, 1, !dbg !2656
  %84 = and i32 %83, 127, !dbg !2657
    #dbg_value(i32 %83, !2583, !DIExpression(DW_OP_constu, 127, DW_OP_and, DW_OP_stack_value), !2597)
  %85 = icmp eq i32 %84, %17, !dbg !2658
  br i1 %85, label %264, label %86, !dbg !2660

86:                                               ; preds = %81
  %87 = getelementptr inbounds nuw i32, ptr addrspace(271) %60, i32 %84, !dbg !2661
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !2661
  %89 = icmp eq i32 %88, 0, !dbg !2663
  br i1 %89, label %90, label %92, !dbg !2664

90:                                               ; preds = %263, %86
    #dbg_value(i32 %84, !2583, !DIExpression(), !2597)
  %91 = icmp eq i32 %84, %15, !dbg !2665
  br i1 %91, label %264, label %81, !dbg !2666

92:                                               ; preds = %86
    #dbg_value(i32 0, !2586, !DIExpression(), !2597)
  %93 = getelementptr inbounds nuw %struct.EftAaVec, ptr addrspace(271) %7, i32 %84
  %94 = addrspacecast ptr addrspace(271) %93 to ptr
  %95 = getelementptr inbounds nuw %struct.EftAaVec, ptr addrspace(271) %62, i32 %84
  %96 = addrspacecast ptr addrspace(271) %95 to ptr
  %97 = add i32 %82, 2
  %98 = and i32 %97, 127
  %99 = getelementptr inbounds nuw %struct.EftAaVec, ptr addrspace(271) %7, i32 %98
  %100 = addrspacecast ptr addrspace(271) %99 to ptr
  %101 = getelementptr inbounds nuw %struct.EftAaVec, ptr addrspace(271) %62, i32 %98
  %102 = addrspacecast ptr addrspace(271) %101 to ptr
  %103 = getelementptr inbounds nuw i32, ptr addrspace(271) %60, i32 %98
  br label %104, !dbg !2667

104:                                              ; preds = %92, %263
  %105 = phi i1 [ true, %92 ], [ false, %263 ]
    #dbg_value(i32 poison, !2586, !DIExpression(), !2597)
    #dbg_value(i32 1, !2592, !DIExpression(), !2668)
  br i1 %105, label %109, label %106, !dbg !2669

106:                                              ; preds = %104
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %94) #11, !dbg !2671
  call void @Vec4_Copy(ptr noundef nonnull %61, ptr noundef %96) #11, !dbg !2673
  call void @Vec4_Copy(ptr noundef nonnull %63, ptr noundef %100) #11, !dbg !2674
  store float 1.000000e+00, ptr %2, align 16, !dbg !2675, !DIAssignID !2676
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2676, ptr %2, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %64, align 4, !dbg !2677, !DIAssignID !2678
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2678, ptr %64, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %9, align 16, !dbg !2679, !DIAssignID !2680
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2680, ptr %9, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %65, align 4, !dbg !2681, !DIAssignID !2682
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2682, ptr %65, !DIExpression(), !2597)
  store float 1.000000e+00, ptr %11, align 16, !dbg !2683, !DIAssignID !2684
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2684, ptr %11, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %12, align 4, !dbg !2685, !DIAssignID !2686
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2686, ptr %12, !DIExpression(), !2597)
  %107 = load i32, ptr addrspace(271) %87, align 4, !dbg !2687
    #dbg_value(i32 %107, !2576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2597)
    #dbg_value(i32 0, !2576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2597)
    #dbg_value(i32 0, !2576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2597)
  %108 = sitofp i32 %107 to float, !dbg !2688
  br label %114, !dbg !2689

109:                                              ; preds = %104
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %96) #11, !dbg !2690
  call void @Vec4_Copy(ptr noundef nonnull %61, ptr noundef %100) #11, !dbg !2692
  call void @Vec4_Copy(ptr noundef nonnull %63, ptr noundef %102) #11, !dbg !2693
  store float 0.000000e+00, ptr %2, align 16, !dbg !2694, !DIAssignID !2695
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2695, ptr %2, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %64, align 4, !dbg !2696, !DIAssignID !2697
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2697, ptr %64, !DIExpression(), !2597)
  store float 1.000000e+00, ptr %9, align 16, !dbg !2698, !DIAssignID !2699
    #dbg_assign(float 1.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2699, ptr %9, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %65, align 4, !dbg !2700, !DIAssignID !2701
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2701, ptr %65, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %11, align 16, !dbg !2702, !DIAssignID !2703
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2703, ptr %11, !DIExpression(), !2597)
  store float 0.000000e+00, ptr %12, align 4, !dbg !2704, !DIAssignID !2705
    #dbg_assign(float 0.000000e+00, !2562, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2705, ptr %12, !DIExpression(), !2597)
  %110 = load i32, ptr addrspace(271) %87, align 4, !dbg !2706
    #dbg_value(i32 %110, !2576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2597)
  %111 = load i32, ptr addrspace(271) %103, align 4, !dbg !2707
    #dbg_value(i32 %111, !2576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2597)
    #dbg_value(i32 0, !2576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2597)
  %112 = sitofp i32 %110 to float, !dbg !2708
  %113 = sitofp i32 %111 to float, !dbg !2709
  br label %114

114:                                              ; preds = %109, %106
  %115 = phi float [ 0.000000e+00, %106 ], [ %112, %109 ], !dbg !2710
  %116 = phi float [ %108, %106 ], [ 0.000000e+00, %109 ], !dbg !2710
  %117 = phi float [ 0.000000e+00, %106 ], [ %113, %109 ], !dbg !2710
    #dbg_value(i32 poison, !2576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2597)
    #dbg_value(i32 poison, !2576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2597)
    #dbg_value(i32 poison, !2576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2597)
  store float 1.000000e+00, ptr %66, align 4, !dbg !2711, !DIAssignID !2712
    #dbg_assign(float 1.000000e+00, !2564, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2712, ptr %66, !DIExpression(), !2597)
  store float 1.000000e+00, ptr %67, align 4, !dbg !2713, !DIAssignID !2714
    #dbg_assign(float 1.000000e+00, !2564, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2714, ptr %67, !DIExpression(), !2597)
  store float 1.000000e+00, ptr %68, align 4, !dbg !2715, !DIAssignID !2716
    #dbg_assign(float 1.000000e+00, !2564, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2716, ptr %68, !DIExpression(), !2597)
  %118 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2717
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 320, !dbg !2718
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !2719
  call void @Mtx_ProjectPointsStq(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef %120, ptr noundef nonnull %3, ptr noundef nonnull %2, i32 noundef 3) #11, !dbg !2720
    #dbg_value(ptr %4, !2721, !DIExpression(), !2725)
  %121 = load i32, ptr %69, align 8, !dbg !2728
  %122 = icmp slt i32 %121, 1, !dbg !2730
  br i1 %122, label %263, label %123, !dbg !2731

123:                                              ; preds = %114
  %124 = load i32, ptr %4, align 16, !dbg !2732
  %125 = add i32 %124, -65520, !dbg !2734
  %126 = icmp ult i32 %125, -65519, !dbg !2734
  br i1 %126, label %263, label %127, !dbg !2734

127:                                              ; preds = %123
  %128 = load i32, ptr %70, align 4, !dbg !2735
    #dbg_value(i32 %128, !2724, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2725)
  %129 = add i32 %128, -65520, !dbg !2736
  %130 = icmp ult i32 %129, -65519, !dbg !2736
    #dbg_value(i1 %130, !2724, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2725)
    #dbg_value(ptr %71, !2721, !DIExpression(), !2738)
  %131 = load i32, ptr %72, align 8
  %132 = icmp slt i32 %131, 1
  %133 = select i1 %130, i1 true, i1 %132, !dbg !2741
  br i1 %133, label %263, label %134, !dbg !2741

134:                                              ; preds = %127
  %135 = load i32, ptr %71, align 16, !dbg !2742
  %136 = add i32 %135, -65520, !dbg !2743
  %137 = icmp ult i32 %136, -65519, !dbg !2743
  br i1 %137, label %263, label %138, !dbg !2743

138:                                              ; preds = %134
  %139 = load i32, ptr %73, align 4, !dbg !2744
    #dbg_value(i32 %139, !2724, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2738)
  %140 = add i32 %139, -65520, !dbg !2745
  %141 = icmp ult i32 %140, -65519, !dbg !2745
    #dbg_value(i1 %141, !2724, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2738)
    #dbg_value(ptr %74, !2721, !DIExpression(), !2746)
  %142 = load i32, ptr %75, align 8
  %143 = icmp slt i32 %142, 1
  %144 = select i1 %141, i1 true, i1 %143, !dbg !2749
  br i1 %144, label %263, label %145, !dbg !2749

145:                                              ; preds = %138
  %146 = load i32, ptr %74, align 16, !dbg !2750
  %147 = add i32 %146, -65520, !dbg !2751
  %148 = icmp ult i32 %147, -65519, !dbg !2751
  br i1 %148, label %263, label %149, !dbg !2751

149:                                              ; preds = %145
  %150 = load i32, ptr %76, align 4, !dbg !2752
    #dbg_value(i32 %150, !2724, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2746)
  %151 = add i32 %150, -1, !dbg !2753
  %152 = icmp ult i32 %151, 65519, !dbg !2753
    #dbg_value(i1 %152, !2724, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2746)
  br i1 %152, label %153, label %263, !dbg !2754

153:                                              ; preds = %149
  %154 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2755
    #dbg_value(ptr addrspace(271) %154, !2587, !DIExpression(), !2668)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 96, !dbg !2756
  store ptr addrspace(271) %155, ptr @gOtCur, align 4, !dbg !2757
  %156 = load i32, ptr addrspace(271) %77, align 4, !dbg !2758
    #dbg_value(i32 %156, !2593, !DIExpression(), !2668)
  %157 = icmp sgt i32 %156, 1, !dbg !2759
    #dbg_value(i32 11, !2760, !DIExpression(), !2767)
    #dbg_value(i32 1, !2765, !DIExpression(), !2767)
    #dbg_value(i1 %157, !2766, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2767)
  %158 = select i1 %157, i64 587, i64 75, !dbg !2769
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 32, !dbg !2770
  store i64 %158, ptr addrspace(271) %159, align 8, !dbg !2771
  store i32 536870917, ptr addrspace(271) %154, align 8, !dbg !2772
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 12, !dbg !2773
  store i32 1342177285, ptr addrspace(271) %160, align 4, !dbg !2774
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 8, !dbg !2775
  store i32 268435456, ptr addrspace(271) %161, align 8, !dbg !2776
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 16, !dbg !2777
  store i64 -8935141660703031295, ptr addrspace(271) %162, align 8, !dbg !2778
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 24, !dbg !2779
  store i64 4094956560, ptr addrspace(271) %163, align 8, !dbg !2780
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 4, !dbg !2781
  store ptr addrspace(271) null, ptr addrspace(271) %164, align 4, !dbg !2782
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 40, !dbg !2783
  store i8 %78, ptr addrspace(271) %165, align 8, !dbg !2784
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 41, !dbg !2785
  store i8 %79, ptr addrspace(271) %166, align 1, !dbg !2786
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 42, !dbg !2787
  store i8 %80, ptr addrspace(271) %167, align 2, !dbg !2788
  %168 = fmul float %50, %115, !dbg !2789
  %169 = fptoui float %168 to i8, !dbg !2790
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 43, !dbg !2791
  store i8 %169, ptr addrspace(271) %170, align 1, !dbg !2792
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 44, !dbg !2793
  store float 1.000000e+00, ptr addrspace(271) %171, align 4, !dbg !2794
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 56, !dbg !2795
  store i8 %78, ptr addrspace(271) %172, align 8, !dbg !2796
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 57, !dbg !2797
  store i8 %79, ptr addrspace(271) %173, align 1, !dbg !2798
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 58, !dbg !2799
  store i8 %80, ptr addrspace(271) %174, align 2, !dbg !2800
  %175 = fmul float %50, %116, !dbg !2801
  %176 = fptoui float %175 to i8, !dbg !2802
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 59, !dbg !2803
  store i8 %176, ptr addrspace(271) %177, align 1, !dbg !2804
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 60, !dbg !2805
  store float 1.000000e+00, ptr addrspace(271) %178, align 4, !dbg !2806
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 72, !dbg !2807
  store i8 %78, ptr addrspace(271) %179, align 8, !dbg !2808
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 73, !dbg !2809
  store i8 %79, ptr addrspace(271) %180, align 1, !dbg !2810
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 74, !dbg !2811
  store i8 %80, ptr addrspace(271) %181, align 2, !dbg !2812
  %182 = fmul float %50, %117, !dbg !2813
  %183 = fptoui float %182 to i8, !dbg !2814
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 75, !dbg !2815
  store i8 %183, ptr addrspace(271) %184, align 1, !dbg !2816
    #dbg_value(i32 %156, !2594, !DIExpression(), !2668)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 76, !dbg !2817
  store float 1.000000e+00, ptr addrspace(271) %185, align 4, !dbg !2818
  %186 = add nsw i32 %156, -2
  %187 = select i1 %157, i32 %186, i32 %156, !dbg !2819
    #dbg_value(i32 %187, !2594, !DIExpression(), !2668)
  %188 = load i32, ptr %4, align 16, !dbg !2821
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 48, !dbg !2822
  %190 = load i64, ptr addrspace(271) %189, align 8, !dbg !2823
  %191 = and i32 %188, 65535, !dbg !2823
  %192 = zext nneg i32 %191 to i64, !dbg !2823
  %193 = and i64 %190, -65536, !dbg !2823
  %194 = or disjoint i64 %193, %192, !dbg !2824
  store i64 %194, ptr addrspace(271) %189, align 8, !dbg !2825
  %195 = load i32, ptr %70, align 4, !dbg !2826
  %196 = shl i32 %195, 16, !dbg !2827
  %197 = zext i32 %196 to i64, !dbg !2827
  %198 = and i64 %194, -4294901761, !dbg !2827
  %199 = or disjoint i64 %198, %197, !dbg !2828
  store i64 %199, ptr addrspace(271) %189, align 8, !dbg !2829
  %200 = load i32, ptr %69, align 8, !dbg !2830
  %201 = and i32 %200, 16777215, !dbg !2831
  %202 = zext nneg i32 %201 to i64, !dbg !2831
  %203 = shl nuw nsw i64 %202, 32, !dbg !2831
  %204 = and i64 %199, 4294967295, !dbg !2831
  %205 = or disjoint i64 %203, %204, !dbg !2832
  %206 = or disjoint i64 %205, -72057594037927936, !dbg !2833
  store i64 %206, ptr addrspace(271) %189, align 8, !dbg !2834
  %207 = load i32, ptr %71, align 16, !dbg !2835
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 64, !dbg !2836
  %209 = load i64, ptr addrspace(271) %208, align 8, !dbg !2837
  %210 = and i32 %207, 65535, !dbg !2837
  %211 = zext nneg i32 %210 to i64, !dbg !2837
  %212 = and i64 %209, -65536, !dbg !2837
  %213 = or disjoint i64 %212, %211, !dbg !2838
  store i64 %213, ptr addrspace(271) %208, align 8, !dbg !2839
  %214 = load i32, ptr %73, align 4, !dbg !2840
  %215 = shl i32 %214, 16, !dbg !2841
  %216 = zext i32 %215 to i64, !dbg !2841
  %217 = and i64 %213, -4294901761, !dbg !2841
  %218 = or disjoint i64 %217, %216, !dbg !2842
  store i64 %218, ptr addrspace(271) %208, align 8, !dbg !2843
  %219 = load i32, ptr %72, align 8, !dbg !2844
  %220 = and i32 %219, 16777215, !dbg !2845
  %221 = zext nneg i32 %220 to i64, !dbg !2845
  %222 = shl nuw nsw i64 %221, 32, !dbg !2845
  %223 = and i64 %218, 4294967295, !dbg !2845
  %224 = or disjoint i64 %222, %223, !dbg !2846
  %225 = or disjoint i64 %224, -72057594037927936, !dbg !2847
  store i64 %225, ptr addrspace(271) %208, align 8, !dbg !2848
  %226 = load i32, ptr %74, align 16, !dbg !2849
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 80, !dbg !2850
  %228 = load i64, ptr addrspace(271) %227, align 8, !dbg !2851
  %229 = and i32 %226, 65535, !dbg !2851
  %230 = zext nneg i32 %229 to i64, !dbg !2851
  %231 = and i64 %228, -65536, !dbg !2851
  %232 = or disjoint i64 %231, %230, !dbg !2852
  store i64 %232, ptr addrspace(271) %227, align 8, !dbg !2853
  %233 = load i32, ptr %76, align 4, !dbg !2854
  %234 = shl i32 %233, 16, !dbg !2855
  %235 = zext i32 %234 to i64, !dbg !2855
  %236 = and i64 %232, -4294901761, !dbg !2855
  %237 = or disjoint i64 %236, %235, !dbg !2856
  store i64 %237, ptr addrspace(271) %227, align 8, !dbg !2857
  %238 = load i32, ptr %75, align 8, !dbg !2858
  %239 = and i32 %238, 16777215, !dbg !2859
  %240 = zext nneg i32 %239 to i64, !dbg !2859
  %241 = shl nuw nsw i64 %240, 32, !dbg !2859
  %242 = and i64 %237, 4294967295, !dbg !2859
  %243 = or disjoint i64 %241, %242, !dbg !2860
  %244 = or disjoint i64 %243, -72057594037927936, !dbg !2861
  store i64 %244, ptr addrspace(271) %227, align 8, !dbg !2862
  %245 = load i32, ptr %69, align 8, !dbg !2863
  %246 = ashr i32 %245, 8, !dbg !2864
    #dbg_value(i32 %246, !2595, !DIExpression(), !2668)
  %247 = icmp slt i32 %246, 0, !dbg !2865
  br i1 %247, label %248, label %250, !dbg !2867

248:                                              ; preds = %153
  %249 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2868
    #dbg_value(ptr addrspace(271) %259, !2591, !DIExpression(), !2668)
  br label %257, !dbg !2870

250:                                              ; preds = %153
  %251 = icmp samesign ugt i32 %246, 4095, !dbg !2871
  %252 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2873
    #dbg_value(ptr addrspace(271) %259, !2591, !DIExpression(), !2668)
    #dbg_value(ptr addrspace(271) %259, !2591, !DIExpression(), !2668)
  br i1 %251, label %253, label %255, !dbg !2874

253:                                              ; preds = %250
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 65520, !dbg !2875
  br label %257, !dbg !2877

255:                                              ; preds = %250
  %256 = getelementptr inbounds nuw %struct.EftAaOtSlot, ptr addrspace(271) %252, i32 %246, !dbg !2878
  br label %257

257:                                              ; preds = %253, %255, %248
  %258 = phi ptr addrspace(271) [ %254, %253 ], [ %256, %255 ], [ %249, %248 ]
  %259 = getelementptr inbounds %struct.EftAaOtEntry, ptr addrspace(271) %258, i32 %187, !dbg !2880
    #dbg_value(ptr addrspace(271) %259, !2591, !DIExpression(), !2668)
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 4, !dbg !2881
  %261 = load ptr addrspace(271), ptr addrspace(271) %260, align 4, !dbg !2881
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 4, !dbg !2882
  store ptr addrspace(271) %154, ptr addrspace(271) %262, align 4, !dbg !2883
  store ptr addrspace(271) %154, ptr addrspace(271) %260, align 4, !dbg !2884
  br label %263, !dbg !2885

263:                                              ; preds = %145, %134, %123, %114, %149, %138, %127, %257
    #dbg_value(i32 poison, !2586, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2597)
  br i1 %105, label %104, label %90, !dbg !2886, !llvm.loop !2887

264:                                              ; preds = %81, %90, %40, %24, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2890
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2890
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2890
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2890
  ret void, !dbg !2891
}

; Function Attrs: noimplicitfloat
declare !dbg !2892 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftBlade_GetColor(ptr noundef writeonly captures(none) initializes((0, 16)) %0) local_unnamed_addr #9 !dbg !2893 {
    #dbg_value(ptr %0, !2898, !DIExpression(), !2900)
    #dbg_value(ptr addrspace(271) null, !2899, !DIExpression(), !2900)
  %2 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2901
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2903
  br i1 %3, label %8, label %4, !dbg !2904

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !2905
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2905
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2906
  br i1 %7, label %8, label %12, !dbg !2907

8:                                                ; preds = %4, %1
  store i32 240, ptr %0, align 4, !dbg !2908
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2910
  store i32 240, ptr %9, align 4, !dbg !2911
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2912
  store i32 240, ptr %10, align 4, !dbg !2913
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2914
  store i32 128, ptr %11, align 4, !dbg !2915
  br label %29, !dbg !2916

12:                                               ; preds = %4
    #dbg_value(ptr addrspace(271) %6, !2899, !DIExpression(), !2900)
  %13 = load i8, ptr addrspace(271) %6, align 1, !dbg !2917
  %14 = zext i8 %13 to i32, !dbg !2918
  store i32 %14, ptr %0, align 4, !dbg !2919
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1, !dbg !2920
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !2921
  %17 = zext i8 %16 to i32, !dbg !2922
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2923
  store i32 %17, ptr %18, align 4, !dbg !2924
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2, !dbg !2925
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !2926
  %21 = zext i8 %20 to i32, !dbg !2927
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2928
  store i32 %21, ptr %22, align 4, !dbg !2929
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3, !dbg !2930
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !2931
  %25 = zext i8 %24 to i32, !dbg !2932
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2933
  store i32 %25, ptr %26, align 4, !dbg !2934
  %27 = uitofp i8 %24 to float, !dbg !2935
  %28 = fdiv float %27, 2.550000e+02, !dbg !2936
  br label %29, !dbg !2937

29:                                               ; preds = %12, %8
  %30 = phi float [ 1.000000e+00, %8 ], [ %28, %12 ], !dbg !2900
  ret float %30, !dbg !2938
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftBlade_FindDef(i32 noundef %0) local_unnamed_addr #0 !dbg !2939 {
    #dbg_value(i32 %0, !2944, !DIExpression(), !2946)
    #dbg_value(i32 0, !2945, !DIExpression(), !2946)
    #dbg_value(i64 0, !2945, !DIExpression(), !2946)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 52), align 4, !dbg !2947
  %3 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %4 = icmp eq i32 %2, %3, !dbg !2952
    #dbg_value(i64 0, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %4, label %34, label %5, !dbg !2953

5:                                                ; preds = %1
    #dbg_value(i64 1, !2945, !DIExpression(), !2946)
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 116), align 4, !dbg !2947
  %7 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %8 = icmp eq i32 %6, %7, !dbg !2954
    #dbg_value(i64 1, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %8, label %34, label %9, !dbg !2955

9:                                                ; preds = %5
    #dbg_value(i64 2, !2945, !DIExpression(), !2946)
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 180), align 4, !dbg !2947
  %11 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %12 = icmp eq i32 %10, %11, !dbg !2956
    #dbg_value(i64 2, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %12, label %34, label %13, !dbg !2957

13:                                               ; preds = %9
    #dbg_value(i64 3, !2945, !DIExpression(), !2946)
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 244), align 4, !dbg !2947
  %15 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %16 = icmp eq i32 %14, %15, !dbg !2958
    #dbg_value(i64 3, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %16, label %34, label %17, !dbg !2959

17:                                               ; preds = %13
    #dbg_value(i64 4, !2945, !DIExpression(), !2946)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 308), align 4, !dbg !2947
  %19 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %20 = icmp eq i32 %18, %19, !dbg !2960
    #dbg_value(i64 4, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %20, label %34, label %21, !dbg !2961

21:                                               ; preds = %17
    #dbg_value(i64 5, !2945, !DIExpression(), !2946)
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 372), align 4, !dbg !2947
  %23 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %24 = icmp eq i32 %22, %23, !dbg !2962
    #dbg_value(i64 5, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %24, label %34, label %25, !dbg !2963

25:                                               ; preds = %21
    #dbg_value(i64 6, !2945, !DIExpression(), !2946)
  %26 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 436), align 4, !dbg !2947
  %27 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %28 = icmp eq i32 %26, %27, !dbg !2964
    #dbg_value(i64 6, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  br i1 %28, label %34, label %29, !dbg !2965

29:                                               ; preds = %25
    #dbg_value(i64 7, !2945, !DIExpression(), !2946)
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 500), align 4, !dbg !2947
  %31 = tail call i32 @BtlCharApi_GetChara(i32 noundef %0) #11, !dbg !2951
  %32 = icmp eq i32 %30, %31, !dbg !2966
    #dbg_value(i64 7, !2945, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2946)
  %33 = select i1 %32, ptr getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 448), ptr null, !dbg !2967
  br label %34, !dbg !2967

34:                                               ; preds = %29, %25, %21, %17, %13, %9, %5, %1
  %35 = phi ptr [ @gEftBladeDef, %1 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 256), %17 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 64), %5 ], [ %33, %29 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 128), %9 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 320), %21 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 192), %13 ], [ getelementptr inbounds nuw (i8, ptr @gEftBladeDef, i64 384), %25 ], !dbg !2946
  ret ptr %35, !dbg !2968
}

; Function Attrs: noimplicitfloat
declare !dbg !2969 dso_local void @Mtx_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftBlade_IsClipped(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !2722 {
    #dbg_value(ptr %0, !2721, !DIExpression(), !2972)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2973
  %3 = load i32, ptr %2, align 4, !dbg !2973
  %4 = icmp slt i32 %3, 1, !dbg !2974
  br i1 %4, label %15, label %5, !dbg !2975

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 4, !dbg !2976
  %7 = add i32 %6, -65520, !dbg !2977
  %8 = icmp ult i32 %7, -65519, !dbg !2977
  br i1 %8, label %15, label %9, !dbg !2977

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2978
  %11 = load i32, ptr %10, align 4, !dbg !2978
    #dbg_value(i32 %11, !2724, !DIExpression(DW_OP_consts, 1, DW_OP_lt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2972)
  %12 = add i32 %11, -65520, !dbg !2979
  %13 = icmp ult i32 %12, -65519, !dbg !2979
  %14 = zext i1 %13 to i32, !dbg !2979
    #dbg_value(i32 %14, !2724, !DIExpression(), !2972)
  br label %15, !dbg !2980

15:                                               ; preds = %5, %1, %9
  %16 = phi i32 [ %14, %9 ], [ 1, %1 ], [ 1, %5 ], !dbg !2972
  ret i32 %16, !dbg !2981
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftBlade_GetColorPtr() local_unnamed_addr #8 !dbg !2982 {
    #dbg_value(ptr addrspace(271) null, !2984, !DIExpression(), !2985)
  %1 = load ptr addrspace(271), ptr @gEftBlade, align 4, !dbg !2986
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2988
  br i1 %2, label %6, label %3, !dbg !2989

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !2990
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2992
    #dbg_value(ptr addrspace(271) %5, !2984, !DIExpression(), !2985)
  br label %6, !dbg !2993

6:                                                ; preds = %3, %0
  %7 = phi ptr addrspace(271) [ %5, %3 ], [ null, %0 ], !dbg !2985
    #dbg_value(ptr addrspace(271) %7, !2984, !DIExpression(), !2985)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2994
  ret ptr %8, !dbg !2995
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlind_Init() local_unnamed_addr #0 !dbg !2996 {
    #dbg_value(i64 12, !2998, !DIExpression(), !3001)
  %1 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !3002
    #dbg_value(i32 %1, !3000, !DIExpression(), !3001)
  %2 = tail call ptr @BtlPool_Alloc(i32 noundef %1, i32 noundef 12) #11, !dbg !3003
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3004
  store ptr addrspace(271) %3, ptr @gEftBlind, align 4, !dbg !3005
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 12) #11, !dbg !3006
  %5 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3007
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !3008
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3009
  %8 = or i32 %7, 1, !dbg !3010
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !3011
  ret void, !dbg !3012
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlind_Update() local_unnamed_addr #0 !dbg !3013 {
  %1 = tail call i32 @BtlScene_IsTimeStopped() #11, !dbg !3014
  %2 = icmp eq i32 %1, 0, !dbg !3016
  br i1 %2, label %3, label %51, !dbg !3017

3:                                                ; preds = %0
  %4 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 0) #11, !dbg !3018
  %5 = fmul float %4, 2.550000e+02, !dbg !3019
  %6 = fcmp olt float %5, 0.000000e+00, !dbg !3020
  br i1 %6, label %14, label %7, !dbg !3021

7:                                                ; preds = %3
  %8 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 0) #11, !dbg !3022
  %9 = fmul float %8, 2.550000e+02, !dbg !3023
  %10 = fcmp ogt float %9, 2.550000e+02, !dbg !3024
  br i1 %10, label %14, label %11, !dbg !3025

11:                                               ; preds = %7
  %12 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 0) #11, !dbg !3026
  %13 = fmul float %12, 2.550000e+02, !dbg !3027
  br label %14, !dbg !3028

14:                                               ; preds = %11, %7, %3
  %15 = phi float [ 0.000000e+00, %3 ], [ %13, %11 ], [ 2.550000e+02, %7 ], !dbg !3029
  %16 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3030
  store float %15, ptr addrspace(271) %16, align 4, !dbg !3031
  %17 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3032
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !3032
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !3034
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !3035
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !3035
  %22 = and i32 %21, -9, !dbg !3036
  %23 = select i1 %19, i32 8, i32 0, !dbg !3036
  %24 = or disjoint i32 %22, %23, !dbg !3036
  store i32 %24, ptr addrspace(271) %20, align 4, !dbg !3035
  %25 = tail call i32 @Battle_IsSplitScreen() #11, !dbg !3037
  %26 = icmp eq i32 %25, 0, !dbg !3039
  br i1 %26, label %51, label %27, !dbg !3040

27:                                               ; preds = %14
  %28 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 1) #11, !dbg !3041
  %29 = fmul float %28, 2.550000e+02, !dbg !3043
  %30 = fcmp olt float %29, 0.000000e+00, !dbg !3044
  br i1 %30, label %38, label %31, !dbg !3045

31:                                               ; preds = %27
  %32 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 1) #11, !dbg !3046
  %33 = fmul float %32, 2.550000e+02, !dbg !3047
  %34 = fcmp ogt float %33, 2.550000e+02, !dbg !3048
  br i1 %34, label %38, label %35, !dbg !3049

35:                                               ; preds = %31
  %36 = tail call float @BtlCharApi_GetBlindRatio(i32 noundef 1) #11, !dbg !3050
  %37 = fmul float %36, 2.550000e+02, !dbg !3051
  br label %38, !dbg !3052

38:                                               ; preds = %35, %31, %27
  %39 = phi float [ 0.000000e+00, %27 ], [ %37, %35 ], [ 2.550000e+02, %31 ], !dbg !3053
  %40 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3054
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !3054
  store float %39, ptr addrspace(271) %41, align 4, !dbg !3055
  %42 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3056
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !3056
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !3056
  %45 = fcmp ugt float %44, 0.000000e+00, !dbg !3058
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !3059
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !3059
  %48 = and i32 %47, -17, !dbg !3060
  %49 = select i1 %45, i32 16, i32 0, !dbg !3060
  %50 = or disjoint i32 %48, %49, !dbg !3060
  store i32 %50, ptr addrspace(271) %46, align 4, !dbg !3059
  br label %51, !dbg !3061

51:                                               ; preds = %38, %0, %14
  ret void, !dbg !3061
}

; Function Attrs: noimplicitfloat
declare !dbg !3062 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3063 dso_local float @BtlCharApi_GetBlindRatio(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3064 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlind_Draw() local_unnamed_addr #0 !dbg !3065 {
  %1 = alloca %struct.EftAaVec, align 16, !DIAssignID !3066
  %2 = alloca %struct.EftAaVec, align 16, !DIAssignID !3067
  %3 = alloca %struct.EftAaVec, align 16, !DIAssignID !3068
  %4 = tail call i32 @BattleReplay_IsActive() #11, !dbg !3069
  %5 = icmp eq i32 %4, 0, !dbg !3071
  br i1 %5, label %6, label %132, !dbg !3072

6:                                                ; preds = %0
  %7 = tail call i32 @Battle_IsSplitScreen() #11, !dbg !3073
  %8 = icmp eq i32 %7, 0, !dbg !3075
  br i1 %8, label %93, label %9, !dbg !3076

9:                                                ; preds = %6
  %10 = tail call i32 @BtlScene_IsSingleView() #11, !dbg !3077
  %11 = icmp eq i32 %10, 0, !dbg !3080
  br i1 %11, label %12, label %132, !dbg !3081

12:                                               ; preds = %9
  %13 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3082
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !3084
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3084
  %16 = and i32 %15, 8, !dbg !3085
  %17 = icmp eq i32 %16, 0, !dbg !3086
  br i1 %17, label %54, label %18, !dbg !3087

18:                                               ; preds = %12
  %19 = load float, ptr addrspace(271) %13, align 4, !dbg !3088
    #dbg_assign(i1 poison, !3090, !DIExpression(), !3068, ptr %3, !DIExpression(), !3100)
    #dbg_value(i32 0, !3095, !DIExpression(), !3100)
    #dbg_value(i32 0, !3096, !DIExpression(), !3100)
    #dbg_value(float %19, !3097, !DIExpression(), !3100)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3102
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %19) #11, !dbg !3103
  %20 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3104
    #dbg_value(ptr addrspace(271) %20, !3098, !DIExpression(), !3100)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !3105
  store ptr addrspace(271) %21, ptr @gOtCur, align 4, !dbg !3106
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !3107
  store i64 70, ptr addrspace(271) %22, align 8, !dbg !3108
  store i32 536870915, ptr addrspace(271) %20, align 8, !dbg !3109
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !3110
  store i32 1342177283, ptr addrspace(271) %23, align 4, !dbg !3111
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !3112
  store i32 268435456, ptr addrspace(271) %24, align 8, !dbg !3113
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !3114
  store i64 4899916394579132417, ptr addrspace(271) %25, align 8, !dbg !3115
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !3116
  store i64 17424, ptr addrspace(271) %26, align 8, !dbg !3117
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !3118
  store ptr addrspace(271) null, ptr addrspace(271) %27, align 4, !dbg !3119
  %28 = load float, ptr %3, align 16, !dbg !3120
  %29 = fptoui float %28 to i8, !dbg !3121
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !3122
  store i8 %29, ptr addrspace(271) %30, align 8, !dbg !3123
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3124
  %32 = load float, ptr %31, align 4, !dbg !3125
  %33 = fptoui float %32 to i8, !dbg !3126
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 41, !dbg !3127
  store i8 %33, ptr addrspace(271) %34, align 1, !dbg !3128
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3129
  %36 = load float, ptr %35, align 8, !dbg !3130
  %37 = fptoui float %36 to i8, !dbg !3131
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 42, !dbg !3132
  store i8 %37, ptr addrspace(271) %38, align 2, !dbg !3133
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3134
  %40 = load float, ptr %39, align 4, !dbg !3135
  %41 = fptoui float %40 to i8, !dbg !3136
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 43, !dbg !3137
  store i8 %41, ptr addrspace(271) %42, align 1, !dbg !3138
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 44, !dbg !3139
  store float 1.000000e+00, ptr addrspace(271) %43, align 4, !dbg !3140
  %44 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3141
    #dbg_value(ptr %44, !3145, !DIExpression(), !3155)
    #dbg_value(ptr %44, !3145, !DIExpression(), !3158)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3155)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3158)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3155)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3158)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 48, !dbg !3161
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 56, !dbg !3163
    #dbg_value(i32 28672, !3151, !DIExpression(), !3155)
    #dbg_value(i32 -32768, !3153, !DIExpression(), !3155)
  store i64 -2382336000, ptr %45, align 8, !dbg !3164
  store i64 -1912569856, ptr %46, align 8, !dbg !3165
  %47 = load ptr addrspace(271), ptr @gOtLast, align 4, !dbg !3166
    #dbg_value(ptr addrspace(271) %47, !3099, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3100)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !3167
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !3167
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !3168
  store ptr addrspace(271) %20, ptr addrspace(271) %50, align 4, !dbg !3169
  store ptr addrspace(271) %20, ptr addrspace(271) %48, align 4, !dbg !3170
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !3171
  %51 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3172
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !3174
  br label %54, !dbg !3175

54:                                               ; preds = %18, %12
  %55 = phi i32 [ %53, %18 ], [ %15, %12 ], !dbg !3174
  %56 = phi ptr addrspace(271) [ %51, %18 ], [ %13, %12 ], !dbg !3172
  %57 = and i32 %55, 16, !dbg !3176
  %58 = icmp eq i32 %57, 0, !dbg !3177
  br i1 %58, label %132, label %59, !dbg !3178

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !3179
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !3179
    #dbg_assign(i1 poison, !3090, !DIExpression(), !3067, ptr %2, !DIExpression(), !3181)
    #dbg_value(i32 1, !3095, !DIExpression(), !3181)
    #dbg_value(i32 0, !3096, !DIExpression(), !3181)
    #dbg_value(float %61, !3097, !DIExpression(), !3181)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3183
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %61) #11, !dbg !3184
  %62 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3185
    #dbg_value(ptr addrspace(271) %62, !3098, !DIExpression(), !3181)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 64, !dbg !3186
  store ptr addrspace(271) %63, ptr @gOtCur, align 4, !dbg !3187
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 32, !dbg !3188
  store i64 70, ptr addrspace(271) %64, align 8, !dbg !3189
  store i32 536870915, ptr addrspace(271) %62, align 8, !dbg !3190
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !3191
  store i32 1342177283, ptr addrspace(271) %65, align 4, !dbg !3192
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !3193
  store i32 268435456, ptr addrspace(271) %66, align 8, !dbg !3194
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !3195
  store i64 4899916394579132417, ptr addrspace(271) %67, align 8, !dbg !3196
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 24, !dbg !3197
  store i64 17424, ptr addrspace(271) %68, align 8, !dbg !3198
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !3199
  store ptr addrspace(271) null, ptr addrspace(271) %69, align 4, !dbg !3200
  %70 = load float, ptr %2, align 16, !dbg !3201
  %71 = fptoui float %70 to i8, !dbg !3202
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 40, !dbg !3203
  store i8 %71, ptr addrspace(271) %72, align 8, !dbg !3204
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3205
  %74 = load float, ptr %73, align 4, !dbg !3206
  %75 = fptoui float %74 to i8, !dbg !3207
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 41, !dbg !3208
  store i8 %75, ptr addrspace(271) %76, align 1, !dbg !3209
  %77 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3210
  %78 = load float, ptr %77, align 8, !dbg !3211
  %79 = fptoui float %78 to i8, !dbg !3212
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 42, !dbg !3213
  store i8 %79, ptr addrspace(271) %80, align 2, !dbg !3214
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3215
  %82 = load float, ptr %81, align 4, !dbg !3216
  %83 = fptoui float %82 to i8, !dbg !3217
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 43, !dbg !3218
  store i8 %83, ptr addrspace(271) %84, align 1, !dbg !3219
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 44, !dbg !3220
  store float 1.000000e+00, ptr addrspace(271) %85, align 4, !dbg !3221
  %86 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3222
    #dbg_value(ptr %86, !3145, !DIExpression(), !3223)
    #dbg_value(ptr %86, !3145, !DIExpression(), !3225)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3223)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3225)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3223)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3225)
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 48, !dbg !3227
  %88 = getelementptr inbounds nuw i8, ptr %86, i64 56, !dbg !3229
    #dbg_value(i32 -32768, !3151, !DIExpression(), !3225)
    #dbg_value(i32 -28672, !3153, !DIExpression(), !3225)
  store i64 -2382331904, ptr %87, align 8, !dbg !3230
  store i64 -1912565760, ptr %88, align 8, !dbg !3231
  %89 = load ptr addrspace(271), ptr @gOtLast, align 4, !dbg !3232
    #dbg_value(ptr addrspace(271) %89, !3099, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3181)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 12, !dbg !3233
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !3233
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !3234
  store ptr addrspace(271) %62, ptr addrspace(271) %92, align 4, !dbg !3235
  store ptr addrspace(271) %62, ptr addrspace(271) %90, align 4, !dbg !3236
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !3237
  br label %132, !dbg !3238

93:                                               ; preds = %6
  %94 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3239
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8, !dbg !3242
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !3242
  %97 = and i32 %96, 8, !dbg !3243
  %98 = icmp eq i32 %97, 0, !dbg !3244
  br i1 %98, label %132, label %99, !dbg !3245

99:                                               ; preds = %93
  %100 = load float, ptr addrspace(271) %94, align 4, !dbg !3246
    #dbg_assign(i1 poison, !3090, !DIExpression(), !3066, ptr %1, !DIExpression(), !3248)
    #dbg_value(i32 0, !3095, !DIExpression(), !3248)
    #dbg_value(i32 1, !3096, !DIExpression(), !3248)
    #dbg_value(float %100, !3097, !DIExpression(), !3248)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !3250
  call void @Vec4_Set(ptr noundef nonnull %1, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %100) #11, !dbg !3251
  %101 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3252
    #dbg_value(ptr addrspace(271) %101, !3098, !DIExpression(), !3248)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 64, !dbg !3253
  store ptr addrspace(271) %102, ptr @gOtCur, align 4, !dbg !3254
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 32, !dbg !3255
  store i64 70, ptr addrspace(271) %103, align 8, !dbg !3256
  store i32 536870915, ptr addrspace(271) %101, align 8, !dbg !3257
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 12, !dbg !3258
  store i32 1342177283, ptr addrspace(271) %104, align 4, !dbg !3259
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 8, !dbg !3260
  store i32 268435456, ptr addrspace(271) %105, align 8, !dbg !3261
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !3262
  store i64 4899916394579132417, ptr addrspace(271) %106, align 8, !dbg !3263
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 24, !dbg !3264
  store i64 17424, ptr addrspace(271) %107, align 8, !dbg !3265
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 4, !dbg !3266
  store ptr addrspace(271) null, ptr addrspace(271) %108, align 4, !dbg !3267
  %109 = load float, ptr %1, align 16, !dbg !3268
  %110 = fptoui float %109 to i8, !dbg !3269
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 40, !dbg !3270
  store i8 %110, ptr addrspace(271) %111, align 8, !dbg !3271
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3272
  %113 = load float, ptr %112, align 4, !dbg !3273
  %114 = fptoui float %113 to i8, !dbg !3274
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 41, !dbg !3275
  store i8 %114, ptr addrspace(271) %115, align 1, !dbg !3276
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3277
  %117 = load float, ptr %116, align 8, !dbg !3278
  %118 = fptoui float %117 to i8, !dbg !3279
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 42, !dbg !3280
  store i8 %118, ptr addrspace(271) %119, align 2, !dbg !3281
  %120 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3282
  %121 = load float, ptr %120, align 4, !dbg !3283
  %122 = fptoui float %121 to i8, !dbg !3284
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 43, !dbg !3285
  store i8 %122, ptr addrspace(271) %123, align 1, !dbg !3286
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 44, !dbg !3287
  store float 1.000000e+00, ptr addrspace(271) %124, align 4, !dbg !3288
  %125 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !3289
    #dbg_value(ptr %125, !3145, !DIExpression(), !3291)
    #dbg_value(i32 28672, !3151, !DIExpression(), !3291)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3291)
    #dbg_value(i32 -28672, !3153, !DIExpression(), !3291)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3291)
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 48, !dbg !3293
  %127 = getelementptr inbounds nuw i8, ptr %125, i64 56, !dbg !3294
  store i64 -2382336000, ptr %126, align 8, !dbg !3295
  store i64 -1912565760, ptr %127, align 8, !dbg !3296
  %128 = load ptr addrspace(271), ptr @gOtLast, align 4, !dbg !3297
    #dbg_value(ptr addrspace(271) %128, !3099, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3248)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 12, !dbg !3298
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !3298
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4, !dbg !3299
  store ptr addrspace(271) %101, ptr addrspace(271) %131, align 4, !dbg !3300
  store ptr addrspace(271) %101, ptr addrspace(271) %129, align 4, !dbg !3301
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !3302
  br label %132, !dbg !3303

132:                                              ; preds = %93, %99, %54, %59, %9, %0
  ret void, !dbg !3304
}

; Function Attrs: noimplicitfloat
declare !dbg !3305 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3306 dso_local i32 @BtlScene_IsSingleView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlind_DrawOverlay(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !3091 {
  %4 = alloca %struct.EftAaVec, align 16, !DIAssignID !3307
    #dbg_assign(i1 poison, !3090, !DIExpression(), !3307, ptr %4, !DIExpression(), !3308)
    #dbg_value(i32 %0, !3095, !DIExpression(), !3308)
    #dbg_value(i32 %1, !3096, !DIExpression(), !3308)
    #dbg_value(float %2, !3097, !DIExpression(), !3308)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !3309
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef %2) #11, !dbg !3310
  %5 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3311
    #dbg_value(ptr addrspace(271) %5, !3098, !DIExpression(), !3308)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !3312
  store ptr addrspace(271) %6, ptr @gOtCur, align 4, !dbg !3313
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !3314
  store i64 70, ptr addrspace(271) %7, align 8, !dbg !3315
  store i32 536870915, ptr addrspace(271) %5, align 8, !dbg !3316
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !3317
  store i32 1342177283, ptr addrspace(271) %8, align 4, !dbg !3318
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !3319
  store i32 268435456, ptr addrspace(271) %9, align 8, !dbg !3320
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3321
  store i64 4899916394579132417, ptr addrspace(271) %10, align 8, !dbg !3322
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !3323
  store i64 17424, ptr addrspace(271) %11, align 8, !dbg !3324
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !3325
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !3326
  %13 = load float, ptr %4, align 16, !dbg !3327
  %14 = fptoui float %13 to i8, !dbg !3328
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !3329
  store i8 %14, ptr addrspace(271) %15, align 8, !dbg !3330
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3331
  %17 = load float, ptr %16, align 4, !dbg !3332
  %18 = fptoui float %17 to i8, !dbg !3333
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 41, !dbg !3334
  store i8 %18, ptr addrspace(271) %19, align 1, !dbg !3335
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3336
  %21 = load float, ptr %20, align 8, !dbg !3337
  %22 = fptoui float %21 to i8, !dbg !3338
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 42, !dbg !3339
  store i8 %22, ptr addrspace(271) %23, align 2, !dbg !3340
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3341
  %25 = load float, ptr %24, align 4, !dbg !3342
  %26 = fptoui float %25 to i8, !dbg !3343
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 43, !dbg !3344
  store i8 %26, ptr addrspace(271) %27, align 1, !dbg !3345
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !3346
  store float 1.000000e+00, ptr addrspace(271) %28, align 4, !dbg !3347
  %29 = icmp eq i32 %1, 0, !dbg !3348
  br i1 %29, label %30, label %37, !dbg !3349

30:                                               ; preds = %3
  %31 = icmp eq i32 %0, 0, !dbg !3350
  %32 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3351
    #dbg_value(ptr %32, !3145, !DIExpression(), !3352)
    #dbg_value(ptr %32, !3145, !DIExpression(), !3354)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3352)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3354)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3352)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3354)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 48, !dbg !3356
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 56, !dbg !3357
  br i1 %31, label %35, label %36, !dbg !3358

35:                                               ; preds = %30
    #dbg_value(i32 28672, !3151, !DIExpression(), !3352)
    #dbg_value(i32 -32768, !3153, !DIExpression(), !3352)
  store i64 -2382336000, ptr %33, align 8, !dbg !3359
  store i64 -1912569856, ptr %34, align 8, !dbg !3360
  br label %41, !dbg !3361

36:                                               ; preds = %30
    #dbg_value(i32 -32768, !3151, !DIExpression(), !3354)
    #dbg_value(i32 -28672, !3153, !DIExpression(), !3354)
  store i64 -2382331904, ptr %33, align 8, !dbg !3362
  store i64 -1912565760, ptr %34, align 8, !dbg !3363
  br label %41

37:                                               ; preds = %3
  %38 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3364
    #dbg_value(ptr %38, !3145, !DIExpression(), !3365)
    #dbg_value(i32 28672, !3151, !DIExpression(), !3365)
    #dbg_value(i32 29184, !3152, !DIExpression(), !3365)
    #dbg_value(i32 -28672, !3153, !DIExpression(), !3365)
    #dbg_value(i32 -29184, !3154, !DIExpression(), !3365)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 48, !dbg !3367
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 56, !dbg !3368
  store i64 -2382336000, ptr %39, align 8, !dbg !3369
  store i64 -1912565760, ptr %40, align 8, !dbg !3370
  br label %41

41:                                               ; preds = %35, %36, %37
  %42 = load ptr addrspace(271), ptr @gOtLast, align 4, !dbg !3371
    #dbg_value(ptr addrspace(271) %42, !3099, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3308)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !3372
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3372
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !3373
  store ptr addrspace(271) %5, ptr addrspace(271) %45, align 4, !dbg !3374
  store ptr addrspace(271) %5, ptr addrspace(271) %43, align 4, !dbg !3375
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !3376
  ret void, !dbg !3377
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBlind_Term() local_unnamed_addr #0 !dbg !3378 {
  %1 = load ptr addrspace(271), ptr @gEftBlind, align 4, !dbg !3390
    #dbg_value(ptr addrspace(271) %1, !3380, !DIExpression(), !3391)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !3392
    #dbg_value(i32 %2, !3389, !DIExpression(), !3391)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3393
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #11, !dbg !3394
  store ptr addrspace(271) null, ptr @gEftBlind, align 4, !dbg !3395
  ret void, !dbg !3396
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftAnimPart_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !3397 {
    #dbg_value(ptr %0, !3402, !DIExpression(), !3403)
  %2 = load ptr addrspace(271), ptr @gEftAnimPartList, align 4, !dbg !3404
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !3404
  %4 = tail call ptr @BtlTaskList_AddTail(ptr noundef %3, ptr noundef nonnull @gEftAnimPartClass, ptr noundef %0) #11, !dbg !3405
  ret ptr %4, !dbg !3406
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 !dbg !3407 {
    #dbg_value(ptr %0, !3411, !DIExpression(), !3412)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3417)
  %2 = icmp eq ptr %0, null, !dbg !3420
  br i1 %2, label %28, label %3, !dbg !3422

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !3423
  %5 = and i8 %4, 1, !dbg !3425
  %6 = icmp eq i8 %5, 0, !dbg !3426
  br i1 %6, label %7, label %28, !dbg !3427

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3428
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3428
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3430
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3431
  br i1 %11, label %12, label %28, !dbg !3432

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3433
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3434
    #dbg_value(ptr addrspace(271) %14, !3416, !DIExpression(), !3417)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 148, !dbg !3435
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3435
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3437
  %18 = load i16, ptr %17, align 2, !dbg !3437
  %19 = zext i16 %18 to i32, !dbg !3438
  %20 = icmp eq i32 %16, %19, !dbg !3439
  br i1 %20, label %21, label %28, !dbg !3440

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !3441
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !3441
  %24 = and i32 %23, 1, !dbg !3443
  %25 = icmp eq i32 %24, 0, !dbg !3444
  br i1 %25, label %28, label %26, !dbg !3445

26:                                               ; preds = %21
  %27 = or i32 %23, 4, !dbg !3446
  store i32 %27, ptr addrspace(271) %22, align 8, !dbg !3448
  br label %28, !dbg !3449

28:                                               ; preds = %7, %3, %1, %12, %21, %26
  %29 = phi i32 [ 1, %26 ], [ 0, %21 ], [ 0, %12 ], [ 0, %1 ], [ 0, %3 ], [ 0, %7 ], !dbg !3412
  ret i32 %29, !dbg !3450
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_IsValid(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !3414 {
    #dbg_value(ptr %0, !3413, !DIExpression(), !3451)
  %2 = icmp eq ptr %0, null, !dbg !3452
  br i1 %2, label %25, label %3, !dbg !3453

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !3454
  %5 = and i8 %4, 1, !dbg !3455
  %6 = icmp eq i8 %5, 0, !dbg !3456
  br i1 %6, label %7, label %25, !dbg !3457

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3458
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3458
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3459
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3460
  br i1 %11, label %12, label %25, !dbg !3461

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3462
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3463
    #dbg_value(ptr addrspace(271) %14, !3416, !DIExpression(), !3451)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 148, !dbg !3464
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3464
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3465
  %18 = load i16, ptr %17, align 2, !dbg !3465
  %19 = zext i16 %18 to i32, !dbg !3466
  %20 = icmp eq i32 %16, %19, !dbg !3467
  br i1 %20, label %21, label %25, !dbg !3468

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !3469
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !3469
  %24 = and i32 %23, 1, !dbg !3470
  br label %25, !dbg !3451

25:                                               ; preds = %21, %12, %7, %3, %1
  %26 = phi i32 [ 0, %12 ], [ 0, %1 ], [ 0, %3 ], [ 0, %7 ], [ %24, %21 ], !dbg !3451
  ret i32 %26, !dbg !3471
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #10 !dbg !3472 {
    #dbg_value(ptr %0, !3474, !DIExpression(), !3475)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3476)
  %2 = icmp eq ptr %0, null, !dbg !3479
  br i1 %2, label %28, label %3, !dbg !3480

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !3481
  %5 = and i8 %4, 1, !dbg !3482
  %6 = icmp eq i8 %5, 0, !dbg !3483
  br i1 %6, label %7, label %28, !dbg !3484

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3485
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3485
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3486
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3487
  br i1 %11, label %12, label %28, !dbg !3488

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3489
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3490
    #dbg_value(ptr addrspace(271) %14, !3416, !DIExpression(), !3476)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 148, !dbg !3491
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3491
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3492
  %18 = load i16, ptr %17, align 2, !dbg !3492
  %19 = zext i16 %18 to i32, !dbg !3493
  %20 = icmp eq i32 %16, %19, !dbg !3494
  br i1 %20, label %21, label %28, !dbg !3495

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !3496
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !3496
  %24 = and i32 %23, 1, !dbg !3497
  %25 = icmp eq i32 %24, 0, !dbg !3498
  br i1 %25, label %28, label %26, !dbg !3499

26:                                               ; preds = %21
  %27 = or i32 %23, 8, !dbg !3500
  store i32 %27, ptr addrspace(271) %22, align 8, !dbg !3502
  br label %28, !dbg !3503

28:                                               ; preds = %7, %3, %1, %12, %21, %26
  %29 = phi i32 [ 1, %26 ], [ 0, %21 ], [ 0, %12 ], [ 0, %1 ], [ 0, %3 ], [ 0, %7 ], !dbg !3475
  ret i32 %29, !dbg !3504
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !3505 {
    #dbg_value(ptr %0, !3509, !DIExpression(), !3511)
    #dbg_value(i32 %1, !3510, !DIExpression(), !3511)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3512)
  %3 = icmp eq ptr %0, null, !dbg !3515
  br i1 %3, label %29, label %4, !dbg !3516

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3517
  %6 = and i8 %5, 1, !dbg !3518
  %7 = icmp eq i8 %6, 0, !dbg !3519
  br i1 %7, label %8, label %29, !dbg !3520

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3521
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3521
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3522
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3523
  br i1 %12, label %13, label %29, !dbg !3524

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3525
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3526
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3512)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3527
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3527
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3528
  %19 = load i16, ptr %18, align 2, !dbg !3528
  %20 = zext i16 %19 to i32, !dbg !3529
  %21 = icmp eq i32 %17, %20, !dbg !3530
  br i1 %21, label %22, label %29, !dbg !3531

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3532
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3532
  %25 = and i32 %24, 1, !dbg !3533
  %26 = icmp eq i32 %25, 0, !dbg !3534
  br i1 %26, label %29, label %27, !dbg !3535

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 144, !dbg !3536
  store i32 %1, ptr addrspace(271) %28, align 16, !dbg !3538
  br label %29, !dbg !3539

29:                                               ; preds = %8, %4, %2, %13, %22, %27
  %30 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3511
  ret i32 %30, !dbg !3540
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3541 {
    #dbg_value(ptr %0, !3545, !DIExpression(), !3547)
    #dbg_value(ptr %1, !3546, !DIExpression(), !3547)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3548)
  %3 = icmp eq ptr %0, null, !dbg !3551
  br i1 %3, label %29, label %4, !dbg !3552

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3553
  %6 = and i8 %5, 1, !dbg !3554
  %7 = icmp eq i8 %6, 0, !dbg !3555
  br i1 %7, label %8, label %29, !dbg !3556

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3557
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3557
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3558
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3559
  br i1 %12, label %13, label %29, !dbg !3560

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3561
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3562
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3548)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3563
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3563
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3564
  %19 = load i16, ptr %18, align 2, !dbg !3564
  %20 = zext i16 %19 to i32, !dbg !3565
  %21 = icmp eq i32 %17, %20, !dbg !3566
  br i1 %21, label %22, label %29, !dbg !3567

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3568
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3568
  %25 = and i32 %24, 1, !dbg !3569
  %26 = icmp eq i32 %25, 0, !dbg !3570
  br i1 %26, label %29, label %27, !dbg !3571

27:                                               ; preds = %22
  %28 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3572
  tail call void @EftSprAnim_SetPos(ptr noundef %28, ptr noundef %1) #11, !dbg !3574
  br label %29, !dbg !3575

29:                                               ; preds = %8, %4, %2, %13, %22, %27
  %30 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3547
  ret i32 %30, !dbg !3576
}

; Function Attrs: noimplicitfloat
declare !dbg !3577 dso_local void @EftSprAnim_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #0 !dbg !3580 {
  %3 = alloca %struct.EftAaVec, align 16, !DIAssignID !3590
    #dbg_assign(i1 poison, !3586, !DIExpression(), !3590, ptr %3, !DIExpression(), !3591)
    #dbg_value(ptr %0, !3584, !DIExpression(), !3591)
    #dbg_value(float %1, !3585, !DIExpression(), !3591)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3592
    #dbg_value(ptr %0, !3413, !DIExpression(), !3593)
  %4 = icmp eq ptr %0, null, !dbg !3595
  br i1 %4, label %30, label %5, !dbg !3596

5:                                                ; preds = %2
  %6 = load i8, ptr %0, align 4, !dbg !3597
  %7 = and i8 %6, 1, !dbg !3598
  %8 = icmp eq i8 %7, 0, !dbg !3599
  br i1 %8, label %9, label %30, !dbg !3600

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3601
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3601
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3602
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3603
  br i1 %13, label %14, label %30, !dbg !3604

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3605
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !3606
    #dbg_value(ptr addrspace(271) %16, !3416, !DIExpression(), !3593)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 148, !dbg !3607
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !3607
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3608
  %20 = load i16, ptr %19, align 2, !dbg !3608
  %21 = zext i16 %20 to i32, !dbg !3609
  %22 = icmp eq i32 %18, %21, !dbg !3610
  br i1 %22, label %23, label %30, !dbg !3611

23:                                               ; preds = %14
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 152, !dbg !3612
  %25 = load i32, ptr addrspace(271) %24, align 8, !dbg !3612
  %26 = and i32 %25, 1, !dbg !3613
  %27 = icmp eq i32 %26, 0, !dbg !3614
  br i1 %27, label %30, label %28, !dbg !3615

28:                                               ; preds = %23
    #dbg_value(ptr addrspace(271) %16, !3587, !DIExpression(), !3616)
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %1, float noundef %1, float noundef %1, float noundef 1.000000e+00) #11, !dbg !3617
  %29 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3618
  call void @EftSprAnim_SetScale(ptr noundef %29, ptr noundef nonnull %3) #11, !dbg !3619
  br label %30

30:                                               ; preds = %9, %5, %2, %14, %23, %28
  %31 = phi i32 [ 1, %28 ], [ 0, %23 ], [ 0, %14 ], [ 0, %2 ], [ 0, %5 ], [ 0, %9 ], !dbg !3591
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !3620
  ret i32 %31, !dbg !3621
}

; Function Attrs: noimplicitfloat
declare !dbg !3622 dso_local void @EftSprAnim_SetScale(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3623 {
    #dbg_value(ptr %0, !3625, !DIExpression(), !3627)
    #dbg_value(ptr %1, !3626, !DIExpression(), !3627)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3628)
  %3 = icmp eq ptr %0, null, !dbg !3631
  br i1 %3, label %29, label %4, !dbg !3632

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3633
  %6 = and i8 %5, 1, !dbg !3634
  %7 = icmp eq i8 %6, 0, !dbg !3635
  br i1 %7, label %8, label %29, !dbg !3636

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3637
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3637
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3638
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3639
  br i1 %12, label %13, label %29, !dbg !3640

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3641
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3642
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3628)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3643
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3643
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3644
  %19 = load i16, ptr %18, align 2, !dbg !3644
  %20 = zext i16 %19 to i32, !dbg !3645
  %21 = icmp eq i32 %17, %20, !dbg !3646
  br i1 %21, label %22, label %29, !dbg !3647

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3648
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3648
  %25 = and i32 %24, 1, !dbg !3649
  %26 = icmp eq i32 %25, 0, !dbg !3650
  br i1 %26, label %29, label %27, !dbg !3651

27:                                               ; preds = %22
  %28 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3652
  tail call void @EftSprAnim_SetDir(ptr noundef %28, ptr noundef %1) #11, !dbg !3654
  br label %29, !dbg !3655

29:                                               ; preds = %8, %4, %2, %13, %22, %27
  %30 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3627
  ret i32 %30, !dbg !3656
}

; Function Attrs: noimplicitfloat
declare !dbg !3657 dso_local void @EftSprAnim_SetDir(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #10 !dbg !3658 {
    #dbg_value(ptr %0, !3660, !DIExpression(), !3662)
    #dbg_value(float %1, !3661, !DIExpression(), !3662)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3663)
  %3 = icmp eq ptr %0, null, !dbg !3666
  br i1 %3, label %29, label %4, !dbg !3667

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3668
  %6 = and i8 %5, 1, !dbg !3669
  %7 = icmp eq i8 %6, 0, !dbg !3670
  br i1 %7, label %8, label %29, !dbg !3671

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3672
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3672
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3673
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3674
  br i1 %12, label %13, label %29, !dbg !3675

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3676
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3677
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3663)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3678
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3678
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3679
  %19 = load i16, ptr %18, align 2, !dbg !3679
  %20 = zext i16 %19 to i32, !dbg !3680
  %21 = icmp eq i32 %17, %20, !dbg !3681
  br i1 %21, label %22, label %29, !dbg !3682

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3683
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3683
  %25 = and i32 %24, 1, !dbg !3684
  %26 = icmp eq i32 %25, 0, !dbg !3685
  br i1 %26, label %29, label %27, !dbg !3686

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 156, !dbg !3687
  store float %1, ptr addrspace(271) %28, align 4, !dbg !3689
  br label %29, !dbg !3690

29:                                               ; preds = %8, %4, %2, %13, %22, %27
  %30 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3662
  ret i32 %30, !dbg !3691
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetHold(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #10 !dbg !3692 {
    #dbg_value(ptr %0, !3694, !DIExpression(), !3696)
    #dbg_value(float %1, !3695, !DIExpression(), !3696)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3697)
  %3 = icmp eq ptr %0, null, !dbg !3700
  br i1 %3, label %29, label %4, !dbg !3701

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3702
  %6 = and i8 %5, 1, !dbg !3703
  %7 = icmp eq i8 %6, 0, !dbg !3704
  br i1 %7, label %8, label %29, !dbg !3705

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3706
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3706
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3707
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3708
  br i1 %12, label %13, label %29, !dbg !3709

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3710
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3711
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3697)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3712
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3712
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3713
  %19 = load i16, ptr %18, align 2, !dbg !3713
  %20 = zext i16 %19 to i32, !dbg !3714
  %21 = icmp eq i32 %17, %20, !dbg !3715
  br i1 %21, label %22, label %29, !dbg !3716

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3717
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3717
  %25 = and i32 %24, 1, !dbg !3718
  %26 = icmp eq i32 %25, 0, !dbg !3719
  br i1 %26, label %29, label %27, !dbg !3720

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 160, !dbg !3721
  store float %1, ptr addrspace(271) %28, align 16, !dbg !3723
  br label %29, !dbg !3724

29:                                               ; preds = %8, %4, %2, %13, %22, %27
  %30 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3696
  ret i32 %30, !dbg !3725
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_SetFade(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #10 !dbg !3726 {
    #dbg_value(ptr %0, !3728, !DIExpression(), !3733)
    #dbg_value(float %1, !3729, !DIExpression(), !3733)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3734)
  %3 = icmp eq ptr %0, null, !dbg !3736
  br i1 %3, label %30, label %4, !dbg !3737

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 4, !dbg !3738
  %6 = and i8 %5, 1, !dbg !3739
  %7 = icmp eq i8 %6, 0, !dbg !3740
  br i1 %7, label %8, label %30, !dbg !3741

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3742
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3742
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3743
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3744
  br i1 %12, label %13, label %30, !dbg !3745

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3746
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3747
    #dbg_value(ptr addrspace(271) %15, !3416, !DIExpression(), !3734)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !3748
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3748
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3749
  %19 = load i16, ptr %18, align 2, !dbg !3749
  %20 = zext i16 %19 to i32, !dbg !3750
  %21 = icmp eq i32 %17, %20, !dbg !3751
  br i1 %21, label %22, label %30, !dbg !3752

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 152, !dbg !3753
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !3753
  %25 = and i32 %24, 1, !dbg !3754
  %26 = icmp eq i32 %25, 0, !dbg !3755
  br i1 %26, label %30, label %27, !dbg !3756

27:                                               ; preds = %22
    #dbg_value(ptr addrspace(271) %15, !3730, !DIExpression(), !3757)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 168, !dbg !3758
  store float %1, ptr addrspace(271) %28, align 8, !dbg !3759
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 164, !dbg !3760
  store float %1, ptr addrspace(271) %29, align 4, !dbg !3761
  br label %30

30:                                               ; preds = %8, %4, %2, %13, %22, %27
  %31 = phi i32 [ 1, %27 ], [ 0, %22 ], [ 0, %13 ], [ 0, %2 ], [ 0, %4 ], [ 0, %8 ], !dbg !3733
  ret i32 %31, !dbg !3762
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftAnimPart_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !3763 {
    #dbg_value(ptr %0, !3765, !DIExpression(), !3766)
    #dbg_value(ptr %0, !3413, !DIExpression(), !3767)
  %2 = icmp eq ptr %0, null, !dbg !3769
  br i1 %2, label %25, label %3, !dbg !3770

3:                                                ; preds = %1
  %4 = load i8, ptr %0, align 4, !dbg !3771
  %5 = and i8 %4, 1, !dbg !3772
  %6 = icmp eq i8 %5, 0, !dbg !3773
  br i1 %6, label %7, label %25, !dbg !3774

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3775
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3775
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3776
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftAnimPart_Update to ptr addrspace(271)), !dbg !3777
  br i1 %11, label %12, label %25, !dbg !3778

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3779
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3780
    #dbg_value(ptr addrspace(271) %14, !3416, !DIExpression(), !3767)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 148, !dbg !3781
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !3781
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3782
  %18 = load i16, ptr %17, align 2, !dbg !3782
  %19 = zext i16 %18 to i32, !dbg !3783
  %20 = icmp eq i32 %16, %19, !dbg !3784
  br i1 %20, label %21, label %25, !dbg !3785

21:                                               ; preds = %12
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !3786
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !3786
  %24 = and i32 %23, 1, !dbg !3787
  br label %25, !dbg !3767

25:                                               ; preds = %1, %3, %7, %12, %21
  %26 = phi i32 [ 0, %12 ], [ 0, %1 ], [ 0, %3 ], [ 0, %7 ], [ %24, %21 ], !dbg !3767
  ret i32 %26, !dbg !3788
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPartMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !3789 {
    #dbg_value(ptr %0, !3791, !DIExpression(), !3792)
  %2 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 32, i32 noundef 192) #11, !dbg !3793
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3794
  store ptr addrspace(271) %3, ptr @gEftAnimPartList, align 4, !dbg !3795
  ret void, !dbg !3796
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftAnimPartMgr_Term() local_unnamed_addr #6 !dbg !3797 {
  ret void, !dbg !3798
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftAnimPartMgr_Update() local_unnamed_addr #6 !dbg !3799 {
  ret void, !dbg !3800
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPart_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3801 {
  %3 = alloca %struct.EftAaVec, align 16, !DIAssignID !3809
    #dbg_assign(i1 poison, !3808, !DIExpression(), !3809, ptr %3, !DIExpression(), !3810)
    #dbg_value(ptr %0, !3805, !DIExpression(), !3810)
    #dbg_value(ptr %1, !3806, !DIExpression(), !3810)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3811
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3812
    #dbg_value(ptr addrspace(271) %5, !3807, !DIExpression(), !3810)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3813
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3814
  %7 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 192) #11, !dbg !3815
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3816
  %p32fix.3 = addrspacecast ptr addrspace(271) %8 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.3, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !3817
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !3818
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3818
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3819
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !3820
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !3820
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3821
  tail call void @EftSprAnim_Create(ptr noundef %6, ptr noundef %11, ptr noundef %14) #11, !dbg !3822
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3823
  %16 = load i16, ptr %15, align 2, !dbg !3824
  %17 = zext i16 %16 to i32, !dbg !3825
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !3826
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !3827
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !3828
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !3829
  %21 = or i32 %20, 1, !dbg !3830
  store i32 %21, ptr addrspace(271) %19, align 8, !dbg !3831
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3832
  %23 = load float, ptr %22, align 8, !dbg !3832
  %24 = fcmp ogt float %23, 0.000000e+00, !dbg !3834
  br i1 %24, label %25, label %29, !dbg !3835

25:                                               ; preds = %2
  %26 = fmul float %23, 3.000000e+01, !dbg !3836
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 172, !dbg !3838
  store float %26, ptr addrspace(271) %27, align 4, !dbg !3839
  %28 = or i32 %20, 17, !dbg !3840
  store i32 %28, ptr addrspace(271) %19, align 8, !dbg !3841
  br label %29, !dbg !3842

29:                                               ; preds = %25, %2
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !3843
  %31 = load float, ptr addrspace(271) %30, align 16, !dbg !3843
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %31, float noundef %31, float noundef %31, float noundef 1.000000e+00) #11, !dbg !3844
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3845
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3846
  call void @EftSprAnim_SetPos(ptr noundef %6, ptr noundef %33) #11, !dbg !3847
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !3848
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3849
  call void @EftSprAnim_SetDir(ptr noundef %6, ptr noundef %35) #11, !dbg !3850
  call void @EftSprAnim_SetScale(ptr noundef %6, ptr noundef nonnull %3) #11, !dbg !3851
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !3852
  ret void, !dbg !3853
}

; Function Attrs: noimplicitfloat
declare !dbg !3854 dso_local void @EftSprAnim_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPart_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3857 {
    #dbg_value(ptr %0, !3859, !DIExpression(), !3860)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3861
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3861
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3862
  tail call void @EftSprAnim_Destroy(ptr noundef %4) #11, !dbg !3863
  ret void, !dbg !3864
}

; Function Attrs: noimplicitfloat
declare !dbg !3865 dso_local void @EftSprAnim_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPart_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !3868 {
    #dbg_value(ptr %0, !3870, !DIExpression(), !3871)
  tail call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !3872
  ret void, !dbg !3873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_EftAnimPartSetTerrainSphere(ptr noundef readonly captures(address) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !3874 {
    #dbg_value(ptr %0, !3878, !DIExpression(), !3885)
    #dbg_value(i32 %1, !3879, !DIExpression(), !3885)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3886
    #dbg_value(ptr addrspace(271) %3, !3880, !DIExpression(), !3885)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3887
  br i1 %4, label %12, label %5, !dbg !3888

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !3889
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3890
    #dbg_value(ptr addrspace(271) %7, !3882, !DIExpression(), !3891)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !3892
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !3893
  %10 = or i32 %9, 32, !dbg !3894
  store i32 %10, ptr addrspace(271) %8, align 8, !dbg !3895
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 180, !dbg !3896
  store i32 %1, ptr addrspace(271) %11, align 4, !dbg !3897
  br label %12, !dbg !3898

12:                                               ; preds = %5, %2
  ret void, !dbg !3899
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPart_Update(ptr noundef %0) #0 !dbg !3900 {
  %2 = alloca %struct.EftAaVec, align 16, !DIAssignID !3906
    #dbg_assign(i1 poison, !3905, !DIExpression(), !3906, ptr %2, !DIExpression(), !3907)
    #dbg_value(ptr %0, !3902, !DIExpression(), !3907)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3908
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3909
    #dbg_value(ptr addrspace(271) %4, !3903, !DIExpression(), !3907)
    #dbg_value(float 0.000000e+00, !3904, !DIExpression(), !3907)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3910
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3911
  %6 = load i32, ptr addrspace(271) %5, align 16, !dbg !3913
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3914
  %8 = load i32, ptr addrspace(271) %7, align 16, !dbg !3914
  %9 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef %8) #11, !dbg !3915
  %10 = icmp eq i32 %9, 0, !dbg !3916
  br i1 %10, label %11, label %85, !dbg !3917

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !3918
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !3918
  %14 = fcmp ugt float %13, 0.000000e+00, !dbg !3921
  br i1 %14, label %53, label %15, !dbg !3922

15:                                               ; preds = %11
  %16 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3923
  tail call void @EftSprAnim_Step(ptr noundef %16) #11, !dbg !3925
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !3926
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !3927
  %19 = or i32 %18, 2, !dbg !3928
  store i32 %19, ptr addrspace(271) %17, align 8, !dbg !3929
  %20 = and i32 %18, 36, !dbg !3930
  %21 = icmp eq i32 %20, 32, !dbg !3932
  br i1 %21, label %22, label %35, !dbg !3933

22:                                               ; preds = %15
  %23 = load i32, ptr addrspace(271) %5, align 16, !dbg !3934
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !3937
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !3937
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !3938
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3939
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !3940
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3941
  %30 = tail call i32 @Port_EftSprAnimTerrainContact(ptr noundef %16, i32 noundef %23, i32 noundef %25, ptr noundef %27, ptr noundef %29) #11, !dbg !3942
  %31 = icmp eq i32 %30, 0, !dbg !3943
  %32 = load i32, ptr addrspace(271) %17, align 8, !dbg !3944
  br i1 %31, label %35, label %33, !dbg !3946

33:                                               ; preds = %22
  %34 = and i32 %32, -33, !dbg !3947
  store i32 %34, ptr addrspace(271) %17, align 8, !dbg !3948
  br label %35, !dbg !3949

35:                                               ; preds = %22, %33, %15
  %36 = phi i32 [ %32, %22 ], [ %34, %33 ], [ %19, %15 ], !dbg !3944
  %37 = and i32 %36, 16, !dbg !3950
  %38 = icmp eq i32 %37, 0, !dbg !3951
  br i1 %38, label %46, label %39, !dbg !3952

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 172, !dbg !3953
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !3955
  %42 = fadd float %41, -1.000000e+00, !dbg !3956
  store float %42, ptr addrspace(271) %40, align 4, !dbg !3957
  %43 = fcmp ugt float %42, 0.000000e+00, !dbg !3958
  br i1 %43, label %46, label %44, !dbg !3960

44:                                               ; preds = %39
  %45 = or i32 %36, 4, !dbg !3961
  store i32 %45, ptr addrspace(271) %17, align 8, !dbg !3963
  br label %46, !dbg !3964

46:                                               ; preds = %39, %44, %35
  %47 = tail call i32 @EftSprAnim_IsPlaying(ptr noundef %16) #11, !dbg !3965
  %48 = icmp eq i32 %47, 0, !dbg !3967
  br i1 %48, label %49, label %55, !dbg !3968

49:                                               ; preds = %46
  %50 = load i32, ptr addrspace(271) %17, align 8, !dbg !3969
  %51 = and i32 %50, -7, !dbg !3971
  %52 = or disjoint i32 %51, 4, !dbg !3972
  store i32 %52, ptr addrspace(271) %17, align 8, !dbg !3973
  br label %55, !dbg !3974

53:                                               ; preds = %11
  %54 = fadd float %13, -1.000000e+00, !dbg !3975
  store float %54, ptr addrspace(271) %12, align 4, !dbg !3977
  br label %55

55:                                               ; preds = %46, %49, %53
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !3978
  %57 = load i32, ptr addrspace(271) %56, align 8, !dbg !3978
  %58 = and i32 %57, 4, !dbg !3980
  %59 = icmp eq i32 %58, 0, !dbg !3981
  br i1 %59, label %85, label %60, !dbg !3982

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3983
  %62 = load float, ptr addrspace(271) %61, align 16, !dbg !3983
  %63 = fcmp ogt float %62, 0.000000e+00, !dbg !3986
  br i1 %63, label %64, label %66, !dbg !3987

64:                                               ; preds = %60
  %65 = fadd float %62, -1.000000e+00, !dbg !3988
  store float %65, ptr addrspace(271) %61, align 16, !dbg !3990
  br label %85, !dbg !3991

66:                                               ; preds = %60
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !3992
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !3992
  %69 = fcmp ogt float %68, 0.000000e+00, !dbg !3995
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168
  %71 = load float, ptr addrspace(271) %70, align 8, !dbg !3996
  br i1 %69, label %72, label %75, !dbg !3997

72:                                               ; preds = %66
  %73 = fdiv float %71, %68, !dbg !3998
    #dbg_value(float %73, !3904, !DIExpression(), !3907)
  %74 = fadd float %71, -1.000000e+00, !dbg !4000
  store float %74, ptr addrspace(271) %70, align 8, !dbg !4001
  br label %75, !dbg !4002

75:                                               ; preds = %66, %72
  %76 = phi float [ %74, %72 ], [ %71, %66 ], !dbg !4003
  %77 = phi float [ %73, %72 ], [ 0.000000e+00, %66 ], !dbg !3907
    #dbg_value(float %77, !3904, !DIExpression(), !3907)
  %78 = fcmp ugt float %76, 0.000000e+00, !dbg !4005
  br i1 %78, label %82, label %79, !dbg !4006

79:                                               ; preds = %75
  %80 = and i32 %57, -10, !dbg !4007
  %81 = or disjoint i32 %80, 8, !dbg !4007
  store i32 %81, ptr addrspace(271) %56, align 8, !dbg !4009
    #dbg_value(float 0.000000e+00, !3904, !DIExpression(), !3907)
  br label %82, !dbg !4010

82:                                               ; preds = %79, %75
  %83 = phi float [ 0.000000e+00, %79 ], [ %77, %75 ], !dbg !3996
    #dbg_value(float %83, !3904, !DIExpression(), !3907)
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %83) #11, !dbg !4011
  %84 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4012
  call void @EftSprAnim_SetColor(ptr noundef %84, ptr noundef nonnull %2) #11, !dbg !4013
  br label %85

85:                                               ; preds = %55, %82, %64, %1
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !4014
  %87 = load i32, ptr addrspace(271) %86, align 8, !dbg !4014
  %88 = and i32 %87, 8, !dbg !4016
  %89 = icmp eq i32 %88, 0, !dbg !4017
  br i1 %89, label %91, label %90, !dbg !4018

90:                                               ; preds = %85
  call void @BtlTask_SetDead(ptr noundef nonnull %0) #11, !dbg !4019
  br label %93, !dbg !4021

91:                                               ; preds = %85
  %92 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4022
  call void @EftSprAnim_KeepTextures(ptr noundef %92) #11, !dbg !4024
  br label %93

93:                                               ; preds = %91, %90
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !4025
  ret void, !dbg !4026
}

; Function Attrs: noimplicitfloat
declare !dbg !4027 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4030 dso_local void @EftSprAnim_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4031 dso_local i32 @Port_EftSprAnimTerrainContact(ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4036 dso_local i32 @EftSprAnim_IsPlaying(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4039 dso_local void @EftSprAnim_SetColor(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4040 dso_local void @EftSprAnim_KeepTextures(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAnimPart_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4041 {
    #dbg_value(ptr %0, !4043, !DIExpression(), !4053)
    #dbg_value(i32 0, !4044, !DIExpression(), !4053)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4054
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4055
    #dbg_value(ptr addrspace(271) %3, !4045, !DIExpression(), !4053)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !4056
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !4057
    #dbg_value(i32 %5, !4046, !DIExpression(), !4053)
    #dbg_value(i32 0, !4047, !DIExpression(), !4053)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !4058
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !4058
  %8 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %5, i32 noundef %7) #11, !dbg !4060
  %9 = icmp eq i32 %8, 0, !dbg !4061
  br i1 %9, label %10, label %40, !dbg !4062

10:                                               ; preds = %1
  %11 = tail call i32 @EftCam_IsActive() #11, !dbg !4063
  %12 = icmp eq i32 %11, 0, !dbg !4065
  br i1 %12, label %13, label %16, !dbg !4066

13:                                               ; preds = %10
  %14 = tail call i32 @BtlScene_IsCharInView(i32 noundef %5) #11, !dbg !4067
  %15 = icmp ne i32 %14, 0, !dbg !4069
    #dbg_value(i1 %15, !4047, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4053)
  br label %16, !dbg !4070

16:                                               ; preds = %13, %10
  %17 = phi i1 [ true, %10 ], [ %15, %13 ], !dbg !4053
    #dbg_value(i32 poison, !4047, !DIExpression(), !4053)
    #dbg_value(i32 poison, !4047, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4053)
    #dbg_value(i32 poison, !4047, !DIExpression(), !4053)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !4071
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !4072
  switch i32 %19, label %27 [
    i32 1, label %20
    i32 3, label %20
    i32 4, label %21
    i32 5, label %22
    i32 6, label %23
    i32 0, label %24
    i32 2, label %24
    i32 9, label %26
    i32 8, label %25
  ], !dbg !4073

20:                                               ; preds = %16, %16
  br i1 %17, label %27, label %40, !dbg !4074

21:                                               ; preds = %16
    #dbg_value(i32 10, !4044, !DIExpression(), !4053)
  br label %27, !dbg !4077

22:                                               ; preds = %16
    #dbg_value(i32 6, !4044, !DIExpression(), !4053)
  br label %27, !dbg !4078

23:                                               ; preds = %16
  br i1 %17, label %27, label %24, !dbg !4079

24:                                               ; preds = %23, %16, %16
    #dbg_value(i32 9, !4044, !DIExpression(), !4053)
  br label %27, !dbg !4081

25:                                               ; preds = %16
  br i1 %17, label %27, label %40, !dbg !4082

26:                                               ; preds = %16
    #dbg_value(i32 18, !4044, !DIExpression(), !4053)
  br label %27, !dbg !4084

27:                                               ; preds = %25, %23, %20, %16, %26, %24, %22, %21
  %28 = phi i32 [ 17, %25 ], [ 18, %26 ], [ 10, %21 ], [ 6, %22 ], [ 9, %24 ], [ 5, %20 ], [ 5, %23 ], [ 0, %16 ], !dbg !4053
    #dbg_value(i32 %28, !4044, !DIExpression(), !4053)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !4085
  %30 = load i32, ptr addrspace(271) %29, align 8, !dbg !4085
  %31 = and i32 %30, 2, !dbg !4086
  %32 = icmp eq i32 %31, 0, !dbg !4087
  br i1 %32, label %40, label %33, !dbg !4088

33:                                               ; preds = %27
  %34 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4089
  tail call void @EftSprAnim_SetDrawFlags(ptr noundef %34, i32 noundef %28) #11, !dbg !4090
    #dbg_value(ptr addrspace(271) %3, !4048, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4091)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !4092
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !4093
    #dbg_value(float %36, !4052, !DIExpression(), !4091)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !4094
  %38 = load float, ptr addrspace(271) %37, align 16, !dbg !4094
  %39 = fadd float %36, %38, !dbg !4095
  store float %39, ptr addrspace(271) %35, align 4, !dbg !4096
  tail call void @EftSprAnim_Draw(ptr noundef %34) #11, !dbg !4097
  store float %36, ptr addrspace(271) %35, align 4, !dbg !4098
  br label %40, !dbg !4099

40:                                               ; preds = %27, %33, %25, %20, %1
  ret void, !dbg !4100
}

; Function Attrs: noimplicitfloat
declare !dbg !4101 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4102 dso_local i32 @EftCam_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4103 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4104 dso_local void @EftSprAnim_SetDrawFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4107 dso_local void @EftSprAnim_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftOrbTailMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !4108 {
    #dbg_assign(i1 poison, !4122, !DIExpression(), !4134, ptr poison, !DIExpression(), !4135)
    #dbg_assign(i1 poison, !4127, !DIExpression(), !4136, ptr poison, !DIExpression(), !4135)
    #dbg_assign(i1 poison, !4128, !DIExpression(), !4137, ptr poison, !DIExpression(), !4135)
    #dbg_value(ptr %0, !4110, !DIExpression(), !4138)
    #dbg_value(i64 4, !4112, !DIExpression(), !4139)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !4140
    #dbg_value(i32 %2, !4114, !DIExpression(), !4139)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 4) #11, !dbg !4141
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4142
  store ptr addrspace(271) %4, ptr @gEftOrbTail, align 4, !dbg !4143
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !4144
    #dbg_value(i64 47456, !4115, !DIExpression(), !4145)
  %5 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !4146
    #dbg_value(i32 %5, !4117, !DIExpression(), !4145)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 47456) #11, !dbg !4147
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4148
  %8 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4149
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !4150
  %9 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4151
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !4152
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4151
  %12 = tail call ptr @memset(ptr noundef %11, i32 noundef 0, i32 noundef 47456) #11, !dbg !4153
  %13 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 601) #11, !dbg !4154
    #dbg_value(ptr %13, !4118, !DIExpression(), !4155)
  %14 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4156
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !4157
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !4158
    #dbg_value(ptr addrspace(271) %16, !4121, !DIExpression(), !4155)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4159
  tail call void @EftTexSet_Load16(ptr noundef %17, ptr noundef %13) #11, !dbg !4160
  %18 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 603) #11, !dbg !4161
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !4162
  %20 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4163
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !4164
  store ptr addrspace(271) %19, ptr addrspace(271) %21, align 4, !dbg !4165
  %22 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 602) #11, !dbg !4166
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !4167
  %24 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4168
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !4169
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !4170
  store ptr addrspace(271) %23, ptr addrspace(271) %26, align 4, !dbg !4171
    #dbg_assign(i1 poison, !4122, !DIExpression(), !4172, ptr poison, !DIExpression(), !4135)
    #dbg_assign(i1 poison, !4127, !DIExpression(), !4173, ptr poison, !DIExpression(), !4135)
    #dbg_assign(i1 poison, !4128, !DIExpression(), !4174, ptr poison, !DIExpression(), !4135)
    #dbg_value(i32 0, !4111, !DIExpression(), !4138)
    #dbg_value(i64 0, !4111, !DIExpression(), !4138)
  %27 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 604) #11, !dbg !4175
    #dbg_value(ptr %27, !4129, !DIExpression(), !4176)
  %28 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4177
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !4178
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 272, !dbg !4179
    #dbg_value(ptr addrspace(271) %30, !4133, !DIExpression(), !4176)
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !4180
  tail call void @EftTexSet_Load16(ptr noundef %31, ptr noundef %27) #11, !dbg !4181
    #dbg_value(i64 1, !4111, !DIExpression(), !4138)
  %32 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 606) #11, !dbg !4182
    #dbg_value(ptr %32, !4129, !DIExpression(), !4176)
  %33 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4177
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !4178
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 536, !dbg !4177
    #dbg_value(ptr addrspace(271) %35, !4133, !DIExpression(), !4176)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4180
  tail call void @EftTexSet_Load16(ptr noundef %36, ptr noundef %32) #11, !dbg !4181
    #dbg_value(i64 2, !4111, !DIExpression(), !4138)
  %37 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 606) #11, !dbg !4183
    #dbg_value(ptr %37, !4129, !DIExpression(), !4176)
  %38 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4177
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !4178
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 800, !dbg !4177
    #dbg_value(ptr addrspace(271) %40, !4133, !DIExpression(), !4176)
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4180
  tail call void @EftTexSet_Load16(ptr noundef %41, ptr noundef %37) #11, !dbg !4181
    #dbg_value(i64 3, !4111, !DIExpression(), !4138)
    #dbg_value(i64 0, !4111, !DIExpression(), !4138)
  %42 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 605) #11, !dbg !4184
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !4187
  %44 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4188
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !4189
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1064, !dbg !4190
  store ptr addrspace(271) %43, ptr addrspace(271) %46, align 4, !dbg !4191
    #dbg_value(i64 1, !4111, !DIExpression(), !4138)
  %47 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 607) #11, !dbg !4192
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !4193
  %49 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4188
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !4189
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1068, !dbg !4188
  store ptr addrspace(271) %48, ptr addrspace(271) %51, align 4, !dbg !4194
    #dbg_value(i64 2, !4111, !DIExpression(), !4138)
  %52 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 608) #11, !dbg !4195
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !4196
  %54 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4188
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !4189
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 1072, !dbg !4188
  store ptr addrspace(271) %53, ptr addrspace(271) %56, align 4, !dbg !4197
    #dbg_value(i64 3, !4111, !DIExpression(), !4138)
    #dbg_value(i64 0, !4111, !DIExpression(), !4138)
  %57 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 609) #11, !dbg !4198
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !4201
  %59 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !4203
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1076, !dbg !4204
  store ptr addrspace(271) %58, ptr addrspace(271) %61, align 4, !dbg !4205
    #dbg_value(i64 1, !4111, !DIExpression(), !4138)
  %62 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 610) #11, !dbg !4206
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !4207
  %64 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !4203
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1080, !dbg !4202
  store ptr addrspace(271) %63, ptr addrspace(271) %66, align 4, !dbg !4208
    #dbg_value(i64 2, !4111, !DIExpression(), !4138)
  %67 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 611) #11, !dbg !4209
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !4210
  %69 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !4203
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 1084, !dbg !4202
  store ptr addrspace(271) %68, ptr addrspace(271) %71, align 4, !dbg !4211
    #dbg_value(i64 3, !4111, !DIExpression(), !4138)
  %72 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 612) #11, !dbg !4212
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !4213
  %74 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !4203
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1088, !dbg !4202
  store ptr addrspace(271) %73, ptr addrspace(271) %76, align 4, !dbg !4214
    #dbg_value(i64 4, !4111, !DIExpression(), !4138)
  %77 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 613) #11, !dbg !4215
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !4216
  %79 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !4203
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1092, !dbg !4202
  store ptr addrspace(271) %78, ptr addrspace(271) %81, align 4, !dbg !4217
    #dbg_value(i64 5, !4111, !DIExpression(), !4138)
  %82 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 614) #11, !dbg !4218
  %83 = addrspacecast ptr %82 to ptr addrspace(271), !dbg !4219
  %84 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !4203
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1096, !dbg !4202
  store ptr addrspace(271) %83, ptr addrspace(271) %86, align 4, !dbg !4220
    #dbg_value(i64 6, !4111, !DIExpression(), !4138)
  %87 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 615) #11, !dbg !4221
  %88 = addrspacecast ptr %87 to ptr addrspace(271), !dbg !4222
  %89 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4202
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !4203
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1100, !dbg !4202
  store ptr addrspace(271) %88, ptr addrspace(271) %91, align 4, !dbg !4223
    #dbg_value(i64 7, !4111, !DIExpression(), !4138)
  %92 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 2, i32 noundef 480) #11, !dbg !4224
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !4225
  %94 = load ptr addrspace(271), ptr @gEftOrbTail, align 4, !dbg !4226
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !4227
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 47448, !dbg !4228
  store ptr addrspace(271) %93, ptr addrspace(271) %96, align 4, !dbg !4229
  ret void, !dbg !4230
}

; Function Attrs: noimplicitfloat
declare !dbg !4231 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4234 dso_local void @EftTexSet_Load16(ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!149, !150, !151, !152, !153, !154, !155}
!llvm.ident = !{!156}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_aa.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!2 = !{!3, !6, !15, !64, !65, !72, !92, !106, !42, !28}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!5 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !8, line: 13, baseType: !9)
!8 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !8, line: 8, size: 128, elements: !10)
!10 = !{!11, !12, !13, !14}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !9, file: !8, line: 9, baseType: !5, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !9, file: !8, line: 10, baseType: !5, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !9, file: !8, line: 11, baseType: !5, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !9, file: !8, line: 12, baseType: !5, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundQuadPkt", file: !17, line: 169, baseType: !18)
!17 = !DIFile(filename: "include/battle/eft_aa.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundQuadPkt", file: !17, line: 155, size: 1152, elements: !19)
!19 = !{!20, !23, !25, !26, !27, !30, !31, !32, !33}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !18, file: !17, line: 156, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !22)
!22 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !18, file: !17, line: 157, baseType: !24, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !18, file: !17, line: 158, baseType: !21, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !18, file: !17, line: 159, baseType: !21, size: 32, offset: 96)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !18, file: !17, line: 160, baseType: !28, size: 64, offset: 128)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !29)
!29 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !18, file: !17, line: 161, baseType: !28, size: 64, offset: 192)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !18, file: !17, line: 162, baseType: !28, size: 64, offset: 256)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !18, file: !17, line: 163, baseType: !28, size: 64, offset: 320)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !18, file: !17, line: 168, baseType: !34, size: 768, offset: 384)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 768, elements: !62)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !18, file: !17, line: 164, size: 192, elements: !36)
!36 = !{!37, !48, !54}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !35, file: !17, line: 165, baseType: !38, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaRgbaq", file: !17, line: 63, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaRgbaq", file: !17, line: 60, size: 64, elements: !40)
!40 = !{!41, !44, !45, !46, !47}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !39, file: !17, line: 61, baseType: !42, size: 8)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !43)
!43 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !39, file: !17, line: 61, baseType: !42, size: 8, offset: 8)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !39, file: !17, line: 61, baseType: !42, size: 8, offset: 16)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !39, file: !17, line: 61, baseType: !42, size: 8, offset: 24)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !39, file: !17, line: 62, baseType: !3, size: 32, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !35, file: !17, line: 166, baseType: !49, size: 64, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaSt", file: !17, line: 67, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaSt", file: !17, line: 65, size: 64, elements: !51)
!51 = !{!52, !53}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !50, file: !17, line: 66, baseType: !3, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !50, file: !17, line: 66, baseType: !3, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !35, file: !17, line: 167, baseType: !55, size: 64, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaXyzf", file: !17, line: 58, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaXyzf", file: !17, line: 53, size: 64, elements: !57)
!57 = !{!58, !59, !60, !61}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !56, file: !17, line: 54, baseType: !28, size: 16, flags: DIFlagBitField, extraData: i64 0)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !56, file: !17, line: 55, baseType: !28, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !56, file: !17, line: 56, baseType: !28, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !56, file: !17, line: 57, baseType: !28, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!62 = !{!63}
!63 = !DISubrange(count: 4)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaOtPrim", file: !67, line: 31, baseType: !68)
!67 = !DIFile(filename: "port/build/gen/src/src/battle/eft_aa.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaOtPrim", file: !67, line: 28, size: 64, elements: !69)
!69 = !{!70, !71}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !68, file: !67, line: 29, baseType: !21, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !68, file: !67, line: 30, baseType: !24, size: 32, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBladeTriPkt", file: !17, line: 275, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBladeTriPkt", file: !17, line: 262, size: 768, elements: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82, !83, !91}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !74, file: !17, line: 263, baseType: !21, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !74, file: !17, line: 264, baseType: !24, size: 32, offset: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !74, file: !17, line: 265, baseType: !21, size: 32, offset: 64)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !74, file: !17, line: 266, baseType: !21, size: 32, offset: 96)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !74, file: !17, line: 267, baseType: !28, size: 64, offset: 128)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !74, file: !17, line: 268, baseType: !28, size: 64, offset: 192)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !74, file: !17, line: 269, baseType: !28, size: 64, offset: 256)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !74, file: !17, line: 273, baseType: !84, size: 384, offset: 320)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 384, elements: !89)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !74, file: !17, line: 270, size: 128, elements: !86)
!86 = !{!87, !88}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !85, file: !17, line: 271, baseType: !38, size: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !85, file: !17, line: 272, baseType: !55, size: 64, offset: 64)
!89 = !{!90}
!90 = !DISubrange(count: 3)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !74, file: !17, line: 274, baseType: !28, size: 64, offset: 704)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlindPkt", file: !17, line: 300, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlindPkt", file: !17, line: 289, size: 512, elements: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !94, file: !17, line: 290, baseType: !21, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !94, file: !17, line: 291, baseType: !24, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !94, file: !17, line: 292, baseType: !21, size: 32, offset: 64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !94, file: !17, line: 293, baseType: !21, size: 32, offset: 96)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !94, file: !17, line: 294, baseType: !28, size: 64, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !94, file: !17, line: 295, baseType: !28, size: 64, offset: 192)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !94, file: !17, line: 296, baseType: !28, size: 64, offset: 256)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !94, file: !17, line: 297, baseType: !38, size: 64, offset: 320)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !94, file: !17, line: 298, baseType: !55, size: 64, offset: 384)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !94, file: !17, line: 299, baseType: !55, size: 64, offset: 448)
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 32)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAnimPart", file: !17, line: 341, baseType: !108)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAnimPart", file: !17, line: 325, size: 1536, elements: !109)
!109 = !{!110, !114, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !108, file: !17, line: 326, baseType: !111, size: 640)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 640, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 80)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !108, file: !17, line: 327, baseType: !115, size: 512, offset: 640)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAnimPartArg", file: !17, line: 322, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAnimPartArg", file: !17, line: 311, size: 512, elements: !117)
!117 = !{!118, !121, !122, !123, !125, !133, !134, !135, !136, !137}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !116, file: !17, line: 312, baseType: !119, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !120)
!120 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !116, file: !17, line: 313, baseType: !119, size: 32, offset: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !116, file: !17, line: 314, baseType: !3, size: 32, offset: 64)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !116, file: !17, line: 315, baseType: !124, size: 32, offset: 96)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 32, elements: !62)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !116, file: !17, line: 316, baseType: !126, size: 128, align: 128, offset: 128)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaVec", file: !17, line: 26, baseType: !127)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaVec", file: !17, line: 21, size: 128, align: 128, elements: !128)
!128 = !{!129, !130, !131, !132}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !127, file: !17, line: 22, baseType: !3, size: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !127, file: !17, line: 23, baseType: !3, size: 32, offset: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !127, file: !17, line: 24, baseType: !3, size: 32, offset: 64)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !127, file: !17, line: 25, baseType: !3, size: 32, offset: 96)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !116, file: !17, line: 317, baseType: !126, size: 128, align: 128, offset: 256)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !116, file: !17, line: 318, baseType: !3, size: 32, offset: 384)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !116, file: !17, line: 319, baseType: !24, size: 32, offset: 416)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !116, file: !17, line: 320, baseType: !24, size: 32, offset: 448)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !116, file: !17, line: 321, baseType: !124, size: 32, offset: 480)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !108, file: !17, line: 328, baseType: !119, size: 32, offset: 1152)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "taskId", scope: !108, file: !17, line: 329, baseType: !119, size: 32, offset: 1184)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !108, file: !17, line: 330, baseType: !119, size: 32, offset: 1216)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !108, file: !17, line: 331, baseType: !3, size: 32, offset: 1248)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !108, file: !17, line: 332, baseType: !3, size: 32, offset: 1280)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !108, file: !17, line: 333, baseType: !3, size: 32, offset: 1312)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !108, file: !17, line: 334, baseType: !3, size: 32, offset: 1344)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !108, file: !17, line: 335, baseType: !3, size: 32, offset: 1376)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "localFloorOffset", scope: !108, file: !17, line: 337, baseType: !3, size: 32, offset: 1408)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "localFloorTechnique", scope: !108, file: !17, line: 338, baseType: !119, size: 32, offset: 1440)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "localFloorAge", scope: !108, file: !17, line: 339, baseType: !119, size: 32, offset: 1472)
!149 = !{i32 7, !"Dwarf Version", i32 4}
!150 = !{i32 2, !"Debug Info Version", i32 3}
!151 = !{i32 1, !"wchar_size", i32 2}
!152 = !{i32 8, !"PIC Level", i32 2}
!153 = !{i32 7, !"uwtable", i32 2}
!154 = !{i32 1, !"MaxTLSAlign", i32 65536}
!155 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!156 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!157 = distinct !DISubprogram(name: "EftGndDust_MoveNode", scope: !67, file: !67, line: 127, type: !158, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !180, keyInstructions: true)
!158 = !DISubroutineType(types: !159)
!159 = !{!160, !168, !168, !160}
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 64)
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !162, line: 10, baseType: !163)
!162 = !DIFile(filename: "include/sys/list.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !162, line: 7, size: 64, elements: !164)
!164 = !{!165, !167}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !163, file: !162, line: 8, baseType: !166, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !163, file: !162, line: 9, baseType: !166, size: 32, offset: 32)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !162, line: 20, baseType: !170)
!170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !162, line: 16, size: 96, elements: !171)
!171 = !{!172, !174, !175}
!172 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !170, file: !162, line: 17, baseType: !173, size: 32)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 32)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !170, file: !162, line: 18, baseType: !173, size: 32, offset: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, scope: !170, file: !162, line: 19, baseType: !176, size: 32, offset: 64)
!176 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !170, file: !162, line: 19, size: 32, elements: !177)
!177 = !{!178, !179}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !176, file: !162, line: 19, baseType: !119, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !176, file: !162, line: 19, baseType: !173, size: 32)
!180 = !{!181, !182, !183, !184}
!181 = !DILocalVariable(name: "from", arg: 1, scope: !157, file: !67, line: 127, type: !168)
!182 = !DILocalVariable(name: "to", arg: 2, scope: !157, file: !67, line: 127, type: !168)
!183 = !DILocalVariable(name: "node", arg: 3, scope: !157, file: !67, line: 127, type: !160)
!184 = !DILocalVariable(name: "next", scope: !157, file: !67, line: 128, type: !173)
!185 = !DILocation(line: 0, scope: !157)
!186 = !DILocation(line: 130, column: 14, scope: !187, atomGroup: 2, atomRank: 2)
!187 = distinct !DILexicalBlock(scope: !157, file: !67, line: 130, column: 9)
!188 = !DILocation(line: 130, column: 14, scope: !187, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 131, column: 16, scope: !190, atomGroup: 3, atomRank: 3)
!190 = distinct !DILexicalBlock(scope: !187, file: !67, line: 130, column: 20)
!191 = !DILocation(line: 131, column: 16, scope: !190, atomGroup: 3, atomRank: 2)
!192 = !DILocation(line: 132, column: 9, scope: !190)
!193 = !DILocation(line: 133, column: 9, scope: !190)
!194 = !DILocation(line: 134, column: 5, scope: !190)
!195 = !DILocation(line: 135, column: 12, scope: !157, atomGroup: 5, atomRank: 2)
!196 = !DILocation(line: 135, column: 5, scope: !157, atomGroup: 5, atomRank: 1)
!197 = !DISubprogram(name: "List_GetNext", scope: !162, file: !162, line: 51, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!198 = !DISubroutineType(types: !199)
!199 = !{!160, !160}
!200 = !DISubprogram(name: "List_Remove", scope: !162, file: !162, line: 47, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!201 = !DISubroutineType(types: !202)
!202 = !{!160, !168, !160}
!203 = !DISubprogram(name: "List_PushBack", scope: !162, file: !162, line: 42, type: !204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!204 = !DISubroutineType(types: !205)
!205 = !{null, !168, !160}
!206 = distinct !DISubprogram(name: "EftGndDust_GetTex", scope: !67, file: !67, line: 139, type: !207, scopeLine: 139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !224, keyInstructions: true)
!207 = !DISubroutineType(types: !208)
!208 = !{!28, !209, !119}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64)
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundTex", file: !17, line: 137, baseType: !211)
!211 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundTex", file: !17, line: 133, size: 1088, elements: !212)
!212 = !{!213, !222, !223}
!213 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !211, file: !17, line: 134, baseType: !214, size: 1024)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !215, size: 1024, elements: !220)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundTexEntry", file: !17, line: 130, baseType: !216)
!216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundTexEntry", file: !17, line: 127, size: 128, elements: !217)
!217 = !{!218, !219}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !216, file: !17, line: 128, baseType: !28, size: 64)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !216, file: !17, line: 129, baseType: !28, size: 64, offset: 64)
!220 = !{!221}
!221 = !DISubrange(count: 8)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !211, file: !17, line: 135, baseType: !119, size: 32, offset: 1024)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !211, file: !17, line: 136, baseType: !119, size: 32, offset: 1056)
!224 = !{!225, !226, !227}
!225 = !DILocalVariable(name: "tex", arg: 1, scope: !206, file: !67, line: 139, type: !209)
!226 = !DILocalVariable(name: "idx", arg: 2, scope: !206, file: !67, line: 139, type: !119)
!227 = !DILocalVariable(name: "bit", scope: !206, file: !67, line: 140, type: !119)
!228 = !DILocation(line: 0, scope: !206)
!229 = !DILocation(line: 140, column: 17, scope: !206, atomGroup: 1, atomRank: 2)
!230 = !DILocation(line: 142, column: 16, scope: !231)
!231 = distinct !DILexicalBlock(scope: !206, file: !67, line: 142, column: 9)
!232 = !DILocation(line: 142, column: 23, scope: !231)
!233 = !DILocation(line: 142, column: 23, scope: !231, atomGroup: 2, atomRank: 2)
!234 = !DILocation(line: 142, column: 9, scope: !231, atomGroup: 2, atomRank: 1)
!235 = !DILocation(line: 143, column: 48, scope: !236)
!236 = distinct !DILexicalBlock(scope: !231, file: !67, line: 142, column: 31)
!237 = !DILocation(line: 143, column: 32, scope: !236, atomGroup: 3, atomRank: 2)
!238 = !DILocation(line: 143, column: 30, scope: !236, atomGroup: 3, atomRank: 1)
!239 = !DILocation(line: 144, column: 21, scope: !236)
!240 = !DILocation(line: 144, column: 21, scope: !236, atomGroup: 4, atomRank: 2)
!241 = !DILocation(line: 144, column: 21, scope: !236, atomGroup: 4, atomRank: 1)
!242 = !DILocation(line: 145, column: 5, scope: !236)
!243 = !DILocation(line: 146, column: 12, scope: !206)
!244 = !DILocation(line: 146, column: 28, scope: !206, atomGroup: 6, atomRank: 2)
!245 = !DILocation(line: 146, column: 5, scope: !206, atomGroup: 6, atomRank: 1)
!246 = !DISubprogram(name: "EftVram_AddTex", scope: !67, file: !67, line: 101, type: !247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!247 = !DISubroutineType(types: !248)
!248 = !{!28, !249, !119, !119}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!250 = distinct !DISubprogram(name: "EftGndDust_GetLightColors", scope: !67, file: !67, line: 150, type: !251, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !254, keyInstructions: true)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !253, !253}
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!254 = !{!255, !256, !257}
!255 = !DILocalVariable(name: "colA", arg: 1, scope: !250, file: !67, line: 150, type: !253)
!256 = !DILocalVariable(name: "colB", arg: 2, scope: !250, file: !67, line: 150, type: !253)
!257 = !DILocalVariable(name: "src", scope: !250, file: !67, line: 151, type: !64)
!258 = !DILocation(line: 0, scope: !250)
!259 = !DILocation(line: 153, column: 9, scope: !260)
!260 = distinct !DILexicalBlock(scope: !250, file: !67, line: 153, column: 9)
!261 = !DILocation(line: 153, column: 21, scope: !260, atomGroup: 1, atomRank: 2)
!262 = !DILocation(line: 153, column: 21, scope: !260, atomGroup: 1, atomRank: 1)
!263 = !DILocation(line: 154, column: 15, scope: !264, atomGroup: 2, atomRank: 3)
!264 = distinct !DILexicalBlock(scope: !260, file: !67, line: 153, column: 27)
!265 = !DILocation(line: 154, column: 15, scope: !264, atomGroup: 2, atomRank: 2)
!266 = !DILocation(line: 155, column: 17, scope: !267, atomGroup: 3, atomRank: 2)
!267 = distinct !DILexicalBlock(scope: !264, file: !67, line: 155, column: 13)
!268 = !DILocation(line: 155, column: 17, scope: !267, atomGroup: 3, atomRank: 1)
!269 = !DILocation(line: 156, column: 23, scope: !270, atomGroup: 4, atomRank: 2)
!270 = distinct !DILexicalBlock(scope: !267, file: !67, line: 155, column: 23)
!271 = !DILocation(line: 156, column: 21, scope: !270, atomGroup: 4, atomRank: 1)
!272 = !DILocation(line: 157, column: 23, scope: !270)
!273 = !DILocation(line: 157, column: 23, scope: !270, atomGroup: 5, atomRank: 2)
!274 = !DILocation(line: 157, column: 13, scope: !270)
!275 = !DILocation(line: 157, column: 21, scope: !270, atomGroup: 5, atomRank: 1)
!276 = !DILocation(line: 158, column: 23, scope: !270)
!277 = !DILocation(line: 158, column: 23, scope: !270, atomGroup: 6, atomRank: 2)
!278 = !DILocation(line: 158, column: 13, scope: !270)
!279 = !DILocation(line: 158, column: 21, scope: !270, atomGroup: 6, atomRank: 1)
!280 = !DILocation(line: 159, column: 23, scope: !270)
!281 = !DILocation(line: 159, column: 23, scope: !270, atomGroup: 7, atomRank: 2)
!282 = !DILocation(line: 159, column: 13, scope: !270)
!283 = !DILocation(line: 159, column: 21, scope: !270, atomGroup: 7, atomRank: 1)
!284 = !DILocation(line: 160, column: 23, scope: !270)
!285 = !DILocation(line: 160, column: 23, scope: !270, atomGroup: 8, atomRank: 2)
!286 = !DILocation(line: 160, column: 21, scope: !270, atomGroup: 8, atomRank: 1)
!287 = !DILocation(line: 161, column: 23, scope: !270)
!288 = !DILocation(line: 161, column: 23, scope: !270, atomGroup: 9, atomRank: 2)
!289 = !DILocation(line: 161, column: 13, scope: !270)
!290 = !DILocation(line: 161, column: 21, scope: !270, atomGroup: 9, atomRank: 1)
!291 = !DILocation(line: 162, column: 23, scope: !270)
!292 = !DILocation(line: 162, column: 23, scope: !270, atomGroup: 10, atomRank: 2)
!293 = !DILocation(line: 162, column: 13, scope: !270)
!294 = !DILocation(line: 162, column: 21, scope: !270, atomGroup: 10, atomRank: 1)
!295 = !DILocation(line: 163, column: 23, scope: !270)
!296 = !DILocation(line: 163, column: 23, scope: !270, atomGroup: 11, atomRank: 2)
!297 = !DILocation(line: 164, column: 9, scope: !270)
!298 = !DILocation(line: 165, column: 21, scope: !299, atomGroup: 12, atomRank: 1)
!299 = distinct !DILexicalBlock(scope: !267, file: !67, line: 164, column: 16)
!300 = !DILocation(line: 166, column: 13, scope: !299)
!301 = !DILocation(line: 166, column: 21, scope: !299, atomGroup: 13, atomRank: 1)
!302 = !DILocation(line: 167, column: 13, scope: !299)
!303 = !DILocation(line: 167, column: 21, scope: !299, atomGroup: 14, atomRank: 1)
!304 = !DILocation(line: 168, column: 13, scope: !299)
!305 = !DILocation(line: 168, column: 21, scope: !299, atomGroup: 15, atomRank: 1)
!306 = !DILocation(line: 169, column: 21, scope: !299, atomGroup: 16, atomRank: 1)
!307 = !DILocation(line: 170, column: 13, scope: !299)
!308 = !DILocation(line: 170, column: 21, scope: !299, atomGroup: 17, atomRank: 1)
!309 = !DILocation(line: 171, column: 13, scope: !299)
!310 = !DILocation(line: 171, column: 21, scope: !299, atomGroup: 18, atomRank: 1)
!311 = !DILocation(line: 0, scope: !267)
!312 = !DILocation(line: 174, column: 9, scope: !264)
!313 = !DILocation(line: 174, column: 17, scope: !264)
!314 = !DILocation(line: 174, column: 17, scope: !264, atomGroup: 20, atomRank: 3)
!315 = !DILocation(line: 174, column: 17, scope: !264, atomGroup: 20, atomRank: 1)
!316 = !DILocation(line: 175, column: 17, scope: !264)
!317 = !DILocation(line: 175, column: 17, scope: !264, atomGroup: 21, atomRank: 3)
!318 = !DILocation(line: 175, column: 17, scope: !264, atomGroup: 21, atomRank: 1)
!319 = !DILocation(line: 176, column: 5, scope: !264)
!320 = !DILocation(line: 177, column: 1, scope: !250, atomGroup: 22, atomRank: 1)
!321 = !DISubprogram(name: "BtlStage_GetLightColors", scope: !67, file: !67, line: 73, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!322 = !DISubroutineType(types: !323)
!323 = !{!253}
!324 = distinct !DISubprogram(name: "EftGndDust_SpawnPiece", scope: !67, file: !67, line: 180, type: !325, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !410, keyInstructions: true)
!325 = !DISubroutineType(types: !326)
!326 = !{!327, !368, !384, !119, !3, !3}
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !328, size: 64)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundPiece", file: !17, line: 102, baseType: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundPiece", file: !17, line: 76, size: 1536, elements: !330)
!330 = !{!331, !332, !334, !335, !336, !337, !338, !339, !340, !341, !342, !347, !348, !351, !352, !353, !354, !357, !361, !362, !363, !364, !365, !366, !367}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !329, file: !17, line: 77, baseType: !161, size: 64)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !329, file: !17, line: 78, baseType: !333, size: 64, offset: 64)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 64, elements: !220)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !329, file: !17, line: 79, baseType: !7, size: 128, offset: 128)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !329, file: !17, line: 80, baseType: !7, size: 128, offset: 256)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !329, file: !17, line: 81, baseType: !7, size: 128, offset: 384)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !329, file: !17, line: 82, baseType: !7, size: 128, offset: 512)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !329, file: !17, line: 83, baseType: !7, size: 128, offset: 640)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !329, file: !17, line: 84, baseType: !7, size: 128, offset: 768)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !329, file: !17, line: 85, baseType: !7, size: 128, offset: 896)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !329, file: !17, line: 86, baseType: !7, size: 128, offset: 1024)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !329, file: !17, line: 87, baseType: !343, size: 32, offset: 1152)
!343 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundRgba", file: !17, line: 73, baseType: !344)
!344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundRgba", file: !17, line: 71, size: 32, elements: !345)
!345 = !{!346}
!346 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !344, file: !17, line: 72, baseType: !124, size: 32)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !329, file: !17, line: 88, baseType: !343, size: 32, offset: 1184)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !329, file: !17, line: 89, baseType: !349, size: 16, offset: 1216)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !350)
!350 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !329, file: !17, line: 90, baseType: !349, size: 16, offset: 1232)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !329, file: !17, line: 91, baseType: !349, size: 16, offset: 1248)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "fadeMax", scope: !329, file: !17, line: 92, baseType: !349, size: 16, offset: 1264)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !329, file: !17, line: 93, baseType: !355, size: 16, offset: 1280)
!355 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !356)
!356 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unkA2", scope: !329, file: !17, line: 94, baseType: !358, size: 16, offset: 1296)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 16, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 2)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !329, file: !17, line: 95, baseType: !3, size: 32, offset: 1312)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !329, file: !17, line: 96, baseType: !3, size: 32, offset: 1344)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !329, file: !17, line: 97, baseType: !3, size: 32, offset: 1376)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !329, file: !17, line: 98, baseType: !3, size: 32, offset: 1408)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !329, file: !17, line: 99, baseType: !3, size: 32, offset: 1440)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8", scope: !329, file: !17, line: 100, baseType: !3, size: 32, offset: 1472)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !329, file: !17, line: 101, baseType: !119, size: 32, offset: 1504)
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 64)
!369 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundWork", file: !17, line: 146, baseType: !370)
!370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundWork", file: !17, line: 140, size: 202176, elements: !371)
!371 = !{!372, !376, !378, !379, !383}
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !370, file: !17, line: 141, baseType: !373, size: 1600)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 1600, elements: !374)
!374 = !{!375}
!375 = !DISubrange(count: 200)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !370, file: !17, line: 142, baseType: !377, size: 32, offset: 1600)
!377 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 32)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !370, file: !17, line: 143, baseType: !169, size: 96, offset: 1632)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !370, file: !17, line: 144, baseType: !380, size: 200416, offset: 1728)
!380 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 200416, elements: !381)
!381 = !{!382}
!382 = !DISubrange(count: 25052)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !370, file: !17, line: 145, baseType: !119, size: 32, offset: 202144)
!384 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !385, size: 64)
!385 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundDef", file: !17, line: 125, baseType: !386)
!386 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundDef", file: !17, line: 105, size: 800, elements: !387)
!387 = !{!388, !389, !390, !391, !392, !393, !396, !398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409}
!388 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !386, file: !17, line: 106, baseType: !7, size: 128)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !386, file: !17, line: 107, baseType: !7, size: 128, offset: 128)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "grav", scope: !386, file: !17, line: 108, baseType: !7, size: 128, offset: 256)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !386, file: !17, line: 109, baseType: !343, size: 32, offset: 384)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !386, file: !17, line: 110, baseType: !343, size: 32, offset: 416)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !386, file: !17, line: 111, baseType: !394, size: 8, offset: 448)
!394 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !395)
!395 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk39", scope: !386, file: !17, line: 112, baseType: !397, size: 24, offset: 456)
!397 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 24, elements: !89)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !386, file: !17, line: 113, baseType: !355, size: 16, offset: 480)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !386, file: !17, line: 114, baseType: !349, size: 16, offset: 496)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !386, file: !17, line: 115, baseType: !349, size: 16, offset: 512)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !386, file: !17, line: 116, baseType: !349, size: 16, offset: 528)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !386, file: !17, line: 117, baseType: !124, size: 32, offset: 544)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !386, file: !17, line: 118, baseType: !3, size: 32, offset: 576)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !386, file: !17, line: 119, baseType: !124, size: 32, offset: 608)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !386, file: !17, line: 120, baseType: !3, size: 32, offset: 640)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "speedRand", scope: !386, file: !17, line: 121, baseType: !3, size: 32, offset: 672)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !386, file: !17, line: 122, baseType: !3, size: 32, offset: 704)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !386, file: !17, line: 123, baseType: !3, size: 32, offset: 736)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !386, file: !17, line: 124, baseType: !3, size: 32, offset: 768)
!410 = !{!411, !412, !413, !414, !415, !416, !418}
!411 = !DILocalVariable(name: "w", arg: 1, scope: !324, file: !67, line: 180, type: !368)
!412 = !DILocalVariable(name: "def", arg: 2, scope: !324, file: !67, line: 180, type: !384)
!413 = !DILocalVariable(name: "flags", arg: 3, scope: !324, file: !67, line: 180, type: !119)
!414 = !DILocalVariable(name: "size", arg: 4, scope: !324, file: !67, line: 180, type: !3)
!415 = !DILocalVariable(name: "rot", arg: 5, scope: !324, file: !67, line: 180, type: !3)
!416 = !DILocalVariable(name: "p", scope: !324, file: !67, line: 181, type: !417)
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !328, size: 32)
!418 = !DILocalVariable(name: "spin", scope: !324, file: !67, line: 182, type: !3)
!419 = !DILocation(line: 0, scope: !324)
!420 = !DILocation(line: 181, column: 66, scope: !324)
!421 = !DILocation(line: 181, column: 77, scope: !324)
!422 = !DILocation(line: 181, column: 74, scope: !324)
!423 = !DILocation(line: 181, column: 41, scope: !324, atomGroup: 1, atomRank: 3)
!424 = !DILocation(line: 181, column: 41, scope: !324, atomGroup: 1, atomRank: 2)
!425 = !DILocation(line: 184, column: 11, scope: !426, atomGroup: 2, atomRank: 2)
!426 = distinct !DILexicalBlock(scope: !324, file: !67, line: 184, column: 9)
!427 = !DILocation(line: 184, column: 11, scope: !426, atomGroup: 2, atomRank: 1)
!428 = !DILocation(line: 185, column: 23, scope: !429)
!429 = distinct !DILexicalBlock(scope: !426, file: !67, line: 184, column: 17)
!430 = !DILocation(line: 185, column: 19, scope: !429)
!431 = !DILocation(line: 185, column: 9, scope: !429)
!432 = !DILocation(line: 186, column: 23, scope: !429)
!433 = !DILocation(line: 186, column: 19, scope: !429)
!434 = !DILocation(line: 186, column: 34, scope: !429)
!435 = !DILocation(line: 186, column: 9, scope: !429)
!436 = !DILocation(line: 187, column: 22, scope: !429)
!437 = !DILocation(line: 187, column: 18, scope: !429)
!438 = !DILocation(line: 187, column: 9, scope: !429)
!439 = !DILocation(line: 188, column: 24, scope: !429)
!440 = !DILocation(line: 188, column: 20, scope: !429)
!441 = !DILocation(line: 188, column: 37, scope: !429)
!442 = !DILocation(line: 188, column: 48, scope: !429)
!443 = !DILocation(line: 188, column: 63, scope: !429)
!444 = !DILocation(line: 188, column: 56, scope: !429)
!445 = !DILocation(line: 188, column: 76, scope: !429)
!446 = !DILocation(line: 188, column: 69, scope: !429)
!447 = !DILocation(line: 188, column: 9, scope: !429)
!448 = !DILocation(line: 189, column: 9, scope: !429)
!449 = !DILocation(line: 190, column: 22, scope: !429)
!450 = !DILocation(line: 190, column: 18, scope: !429)
!451 = !DILocation(line: 190, column: 9, scope: !429)
!452 = !DILocation(line: 191, column: 22, scope: !429)
!453 = !DILocation(line: 191, column: 18, scope: !429)
!454 = !DILocation(line: 191, column: 33, scope: !429)
!455 = !DILocation(line: 191, column: 9, scope: !429)
!456 = !DILocation(line: 192, column: 12, scope: !429)
!457 = !DILocation(line: 192, column: 24, scope: !429)
!458 = !DILocation(line: 192, column: 24, scope: !429, atomGroup: 3, atomRank: 1)
!459 = !DILocation(line: 193, column: 12, scope: !429)
!460 = !DILocation(line: 193, column: 24, scope: !429)
!461 = !DILocation(line: 193, column: 24, scope: !429, atomGroup: 4, atomRank: 1)
!462 = !DILocation(line: 194, column: 26, scope: !429)
!463 = !DILocation(line: 194, column: 39, scope: !429)
!464 = !DILocation(line: 194, column: 51, scope: !429)
!465 = !DILocation(line: 194, column: 49, scope: !429)
!466 = !DILocation(line: 194, column: 32, scope: !429)
!467 = !DILocation(line: 194, column: 74, scope: !429)
!468 = !DILocation(line: 194, column: 67, scope: !429, atomGroup: 5, atomRank: 2)
!469 = !DILocation(line: 194, column: 12, scope: !429)
!470 = !DILocation(line: 194, column: 18, scope: !429, atomGroup: 5, atomRank: 1)
!471 = !DILocation(line: 195, column: 24, scope: !429)
!472 = !DILocation(line: 195, column: 24, scope: !429, atomGroup: 6, atomRank: 2)
!473 = !DILocation(line: 195, column: 12, scope: !429)
!474 = !DILocation(line: 195, column: 17, scope: !429, atomGroup: 6, atomRank: 1)
!475 = !DILocation(line: 196, column: 42, scope: !429)
!476 = !DILocation(line: 196, column: 42, scope: !429, atomGroup: 7, atomRank: 4)
!477 = !DILocation(line: 196, column: 25, scope: !429)
!478 = !DILocation(line: 196, column: 30, scope: !429, atomGroup: 8, atomRank: 1)
!479 = !DILocation(line: 196, column: 12, scope: !429)
!480 = !DILocation(line: 196, column: 20, scope: !429, atomGroup: 7, atomRank: 1)
!481 = !DILocation(line: 197, column: 42, scope: !429)
!482 = !DILocation(line: 197, column: 42, scope: !429, atomGroup: 9, atomRank: 4)
!483 = !DILocation(line: 197, column: 22, scope: !429)
!484 = !DILocation(line: 197, column: 30, scope: !429, atomGroup: 10, atomRank: 1)
!485 = !DILocation(line: 197, column: 12, scope: !429)
!486 = !DILocation(line: 197, column: 17, scope: !429, atomGroup: 9, atomRank: 1)
!487 = !DILocation(line: 198, column: 12, scope: !429)
!488 = !DILocation(line: 198, column: 18, scope: !429, atomGroup: 11, atomRank: 1)
!489 = !DILocation(line: 199, column: 12, scope: !429)
!490 = !DILocation(line: 199, column: 18, scope: !429, atomGroup: 12, atomRank: 1)
!491 = !DILocation(line: 200, column: 12, scope: !429)
!492 = !DILocation(line: 200, column: 16, scope: !429, atomGroup: 13, atomRank: 1)
!493 = !DILocation(line: 201, column: 23, scope: !429)
!494 = !DILocation(line: 201, column: 23, scope: !429, atomGroup: 14, atomRank: 2)
!495 = !DILocation(line: 201, column: 12, scope: !429)
!496 = !DILocation(line: 201, column: 16, scope: !429, atomGroup: 14, atomRank: 1)
!497 = !DILocation(line: 202, column: 26, scope: !429)
!498 = !DILocation(line: 202, column: 16, scope: !429)
!499 = !DILocation(line: 202, column: 31, scope: !429, atomGroup: 15, atomRank: 2)
!500 = !DILocation(line: 203, column: 12, scope: !429)
!501 = !DILocation(line: 203, column: 17, scope: !429, atomGroup: 16, atomRank: 1)
!502 = !DILocation(line: 204, column: 19, scope: !429)
!503 = !DILocation(line: 204, column: 34, scope: !429, atomGroup: 18, atomRank: 2)
!504 = !DILocation(line: 204, column: 19, scope: !429, atomGroup: 18, atomRank: 1)
!505 = !DILocation(line: 204, column: 17, scope: !429, atomGroup: 17, atomRank: 1)
!506 = !DILocation(line: 205, column: 24, scope: !429)
!507 = !DILocation(line: 205, column: 20, scope: !429)
!508 = !DILocation(line: 205, column: 41, scope: !429)
!509 = !DILocation(line: 205, column: 9, scope: !429)
!510 = !DILocation(line: 206, column: 12, scope: !429)
!511 = !DILocation(line: 0, scope: !429)
!512 = !DILocation(line: 210, column: 9, scope: !429)
!513 = !DILocation(line: 210, column: 22, scope: !429)
!514 = !DILocation(line: 210, column: 27, scope: !429)
!515 = !DILocation(line: 210, column: 27, scope: !429, atomGroup: 22, atomRank: 2)
!516 = !DILocation(line: 210, column: 27, scope: !429, atomGroup: 22, atomRank: 1)
!517 = !DILocation(line: 211, column: 9, scope: !429, atomGroup: 23, atomRank: 1)
!518 = !DILocation(line: 214, column: 1, scope: !324, atomGroup: 25, atomRank: 1)
!519 = !DISubprogram(name: "EftGndDust_AllocPart", scope: !67, file: !67, line: 88, type: !520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!520 = !DISubroutineType(types: !521)
!521 = !{!327, !168, !168}
!522 = !DISubprogram(name: "Vec4_Copy", scope: !67, file: !67, line: 41, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !525, !525}
!525 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!526 = !DISubprogram(name: "Vec4_Set", scope: !67, file: !67, line: 40, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!527 = !DISubroutineType(types: !528)
!528 = !{null, !525, !3, !3, !3, !3}
!529 = !DISubprogram(name: "Vec3_Scale", scope: !67, file: !67, line: 46, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!530 = !DISubroutineType(types: !531)
!531 = !{null, !525, !525, !3}
!532 = !DISubprogram(name: "Vec3_Normalize", scope: !67, file: !67, line: 47, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!533 = !DISubprogram(name: "Rand_Float01", scope: !67, file: !67, line: 53, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DISubroutineType(types: !535)
!535 = !{!3}
!536 = distinct !DISubprogram(name: "EftGndDust_SpawnPieceEx", scope: !67, file: !67, line: 218, type: !537, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !540, keyInstructions: true)
!537 = !DISubroutineType(types: !538)
!538 = !{!327, !368, !525, !525, !539, !539, !3, !3, !3, !3, !3, !3, !3, !3, !349, !349, !349, !3, !3, !119}
!539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !343, size: 64)
!540 = !{!541, !542, !543, !544, !545, !546, !547, !548, !549, !550, !551, !552, !553, !554, !555, !556, !557, !558, !559, !560}
!541 = !DILocalVariable(name: "w", arg: 1, scope: !536, file: !67, line: 218, type: !368)
!542 = !DILocalVariable(name: "pos", arg: 2, scope: !536, file: !67, line: 218, type: !525)
!543 = !DILocalVariable(name: "dir", arg: 3, scope: !536, file: !67, line: 218, type: !525)
!544 = !DILocalVariable(name: "colA", arg: 4, scope: !536, file: !67, line: 218, type: !539)
!545 = !DILocalVariable(name: "colB", arg: 5, scope: !536, file: !67, line: 218, type: !539)
!546 = !DILocalVariable(name: "sizeX", arg: 6, scope: !536, file: !67, line: 219, type: !3)
!547 = !DILocalVariable(name: "sizeY", arg: 7, scope: !536, file: !67, line: 219, type: !3)
!548 = !DILocalVariable(name: "growX", arg: 8, scope: !536, file: !67, line: 219, type: !3)
!549 = !DILocalVariable(name: "growY", arg: 9, scope: !536, file: !67, line: 219, type: !3)
!550 = !DILocalVariable(name: "speed", arg: 10, scope: !536, file: !67, line: 219, type: !3)
!551 = !DILocalVariable(name: "drag", arg: 11, scope: !536, file: !67, line: 219, type: !3)
!552 = !DILocalVariable(name: "rot", arg: 12, scope: !536, file: !67, line: 219, type: !3)
!553 = !DILocalVariable(name: "spin", arg: 13, scope: !536, file: !67, line: 220, type: !3)
!554 = !DILocalVariable(name: "life", arg: 14, scope: !536, file: !67, line: 220, type: !349)
!555 = !DILocalVariable(name: "fade", arg: 15, scope: !536, file: !67, line: 220, type: !349)
!556 = !DILocalVariable(name: "tex", arg: 16, scope: !536, file: !67, line: 220, type: !349)
!557 = !DILocalVariable(name: "unkB8", arg: 17, scope: !536, file: !67, line: 220, type: !3)
!558 = !DILocalVariable(name: "gravity", arg: 18, scope: !536, file: !67, line: 220, type: !3)
!559 = !DILocalVariable(name: "flags", arg: 19, scope: !536, file: !67, line: 220, type: !119)
!560 = !DILocalVariable(name: "p", scope: !536, file: !67, line: 221, type: !417)
!561 = !DILocation(line: 0, scope: !536)
!562 = !DILocation(line: 221, column: 66, scope: !536)
!563 = !DILocation(line: 221, column: 77, scope: !536)
!564 = !DILocation(line: 221, column: 74, scope: !536)
!565 = !DILocation(line: 221, column: 41, scope: !536, atomGroup: 1, atomRank: 3)
!566 = !DILocation(line: 221, column: 41, scope: !536, atomGroup: 1, atomRank: 2)
!567 = !DILocation(line: 223, column: 11, scope: !568, atomGroup: 2, atomRank: 2)
!568 = distinct !DILexicalBlock(scope: !536, file: !67, line: 223, column: 9)
!569 = !DILocation(line: 223, column: 11, scope: !568, atomGroup: 2, atomRank: 1)
!570 = !DILocation(line: 224, column: 23, scope: !571)
!571 = distinct !DILexicalBlock(scope: !568, file: !67, line: 223, column: 17)
!572 = !DILocation(line: 224, column: 19, scope: !571)
!573 = !DILocation(line: 224, column: 9, scope: !571)
!574 = !DILocation(line: 225, column: 23, scope: !571)
!575 = !DILocation(line: 225, column: 19, scope: !571)
!576 = !DILocation(line: 225, column: 9, scope: !571)
!577 = !DILocation(line: 226, column: 22, scope: !571)
!578 = !DILocation(line: 226, column: 18, scope: !571)
!579 = !DILocation(line: 226, column: 9, scope: !571)
!580 = !DILocation(line: 227, column: 22, scope: !571)
!581 = !DILocation(line: 227, column: 18, scope: !571)
!582 = !DILocation(line: 227, column: 37, scope: !571)
!583 = !DILocation(line: 227, column: 9, scope: !571)
!584 = !DILocation(line: 228, column: 9, scope: !571)
!585 = !DILocation(line: 229, column: 22, scope: !571)
!586 = !DILocation(line: 229, column: 18, scope: !571)
!587 = !DILocation(line: 229, column: 9, scope: !571)
!588 = !DILocation(line: 230, column: 22, scope: !571)
!589 = !DILocation(line: 230, column: 18, scope: !571)
!590 = !DILocation(line: 230, column: 9, scope: !571)
!591 = !DILocation(line: 231, column: 12, scope: !571)
!592 = !DILocation(line: 231, column: 19, scope: !571, atomGroup: 3, atomRank: 1)
!593 = !DILocation(line: 232, column: 12, scope: !571)
!594 = !DILocation(line: 232, column: 19, scope: !571, atomGroup: 4, atomRank: 1)
!595 = !DILocation(line: 233, column: 12, scope: !571)
!596 = !DILocation(line: 233, column: 18, scope: !571, atomGroup: 5, atomRank: 1)
!597 = !DILocation(line: 234, column: 12, scope: !571)
!598 = !DILocation(line: 234, column: 17, scope: !571, atomGroup: 6, atomRank: 1)
!599 = !DILocation(line: 235, column: 12, scope: !571)
!600 = !DILocation(line: 235, column: 17, scope: !571, atomGroup: 7, atomRank: 1)
!601 = !DILocation(line: 236, column: 12, scope: !571)
!602 = !DILocation(line: 236, column: 20, scope: !571, atomGroup: 8, atomRank: 1)
!603 = !DILocation(line: 237, column: 12, scope: !571)
!604 = !DILocation(line: 237, column: 20, scope: !571, atomGroup: 9, atomRank: 1)
!605 = !DILocation(line: 238, column: 12, scope: !571)
!606 = !DILocation(line: 238, column: 17, scope: !571, atomGroup: 10, atomRank: 1)
!607 = !DILocation(line: 239, column: 12, scope: !571)
!608 = !DILocation(line: 239, column: 18, scope: !571, atomGroup: 11, atomRank: 1)
!609 = !DILocation(line: 240, column: 12, scope: !571)
!610 = !DILocation(line: 240, column: 18, scope: !571, atomGroup: 12, atomRank: 1)
!611 = !DILocation(line: 241, column: 12, scope: !571)
!612 = !DILocation(line: 241, column: 16, scope: !571, atomGroup: 13, atomRank: 1)
!613 = !DILocation(line: 242, column: 12, scope: !571)
!614 = !DILocation(line: 242, column: 16, scope: !571, atomGroup: 14, atomRank: 1)
!615 = !DILocation(line: 243, column: 12, scope: !571)
!616 = !DILocation(line: 243, column: 17, scope: !571, atomGroup: 15, atomRank: 1)
!617 = !DILocation(line: 244, column: 19, scope: !571)
!618 = !DILocation(line: 244, column: 34, scope: !571, atomGroup: 17, atomRank: 2)
!619 = !DILocation(line: 244, column: 19, scope: !571, atomGroup: 17, atomRank: 1)
!620 = !DILocation(line: 244, column: 17, scope: !571, atomGroup: 16, atomRank: 1)
!621 = !DILocation(line: 245, column: 24, scope: !571)
!622 = !DILocation(line: 245, column: 20, scope: !571)
!623 = !DILocation(line: 245, column: 41, scope: !571)
!624 = !DILocation(line: 245, column: 9, scope: !571)
!625 = !DILocation(line: 246, column: 12, scope: !571)
!626 = !DILocation(line: 0, scope: !571)
!627 = !DILocation(line: 250, column: 9, scope: !571)
!628 = !DILocation(line: 250, column: 22, scope: !571)
!629 = !DILocation(line: 250, column: 27, scope: !571)
!630 = !DILocation(line: 250, column: 27, scope: !571, atomGroup: 21, atomRank: 2)
!631 = !DILocation(line: 250, column: 27, scope: !571, atomGroup: 21, atomRank: 1)
!632 = !DILocation(line: 251, column: 9, scope: !571, atomGroup: 22, atomRank: 1)
!633 = !DILocation(line: 254, column: 1, scope: !536, atomGroup: 24, atomRank: 1)
!634 = distinct !DISubprogram(name: "EftGndDust_SpawnBodyDust", scope: !67, file: !67, line: 261, type: !635, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !368, !384, !3}
!637 = !{!638, !639, !640, !641, !651, !652, !653, !654, !655, !656, !657, !658, !659, !660, !661, !662, !663, !668, !671, !672, !674, !675, !676, !677, !678, !680, !681, !682}
!638 = !DILocalVariable(name: "w", arg: 1, scope: !634, file: !67, line: 261, type: !368)
!639 = !DILocalVariable(name: "def", arg: 2, scope: !634, file: !67, line: 261, type: !384)
!640 = !DILocalVariable(name: "scale", arg: 3, scope: !634, file: !67, line: 261, type: !3)
!641 = !DILocalVariable(name: "seg", scope: !634, file: !67, line: 262, type: !642)
!642 = !DICompositeType(tag: DW_TAG_array_type, baseType: !643, size: 960, elements: !649)
!643 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGroundSeg", file: !17, line: 153, baseType: !644)
!644 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGroundSeg", file: !17, line: 149, size: 96, elements: !645)
!645 = !{!646, !647, !648}
!646 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !644, file: !17, line: 150, baseType: !119, size: 32)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !644, file: !17, line: 151, baseType: !119, size: 32, offset: 32)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "skipShort", scope: !644, file: !17, line: 152, baseType: !119, size: 32, offset: 64)
!649 = !{!650}
!650 = !DISubrange(count: 10)
!651 = !DILocalVariable(name: "pos", scope: !634, file: !67, line: 266, type: !126)
!652 = !DILocalVariable(name: "start", scope: !634, file: !67, line: 267, type: !126)
!653 = !DILocalVariable(name: "step", scope: !634, file: !67, line: 268, type: !126)
!654 = !DILocalVariable(name: "center", scope: !634, file: !67, line: 269, type: !126)
!655 = !DILocalVariable(name: "dir", scope: !634, file: !67, line: 270, type: !126)
!656 = !DILocalVariable(name: "delta", scope: !634, file: !67, line: 271, type: !126)
!657 = !DILocalVariable(name: "unkE0", scope: !634, file: !67, line: 272, type: !126)
!658 = !DILocalVariable(name: "unkF0", scope: !634, file: !67, line: 273, type: !126)
!659 = !DILocalVariable(name: "h", scope: !634, file: !67, line: 274, type: !3)
!660 = !DILocalVariable(name: "i", scope: !634, file: !67, line: 275, type: !119)
!661 = !DILocalVariable(name: "j", scope: !634, file: !67, line: 276, type: !119)
!662 = !DILocalVariable(name: "n", scope: !634, file: !67, line: 277, type: !119)
!663 = !DILocalVariable(name: "len", scope: !664, file: !67, line: 288, type: !3)
!664 = distinct !DILexicalBlock(scope: !665, file: !67, line: 287, column: 30)
!665 = distinct !DILexicalBlock(scope: !666, file: !67, line: 287, column: 13)
!666 = distinct !DILexicalBlock(scope: !667, file: !67, line: 284, column: 30)
!667 = distinct !DILexicalBlock(scope: !634, file: !67, line: 284, column: 5)
!668 = !DILocalVariable(name: "extra", scope: !669, file: !67, line: 308, type: !3)
!669 = distinct !DILexicalBlock(scope: !670, file: !67, line: 307, column: 33)
!670 = distinct !DILexicalBlock(scope: !666, file: !67, line: 307, column: 9)
!671 = !DILocalVariable(name: "life", scope: !669, file: !67, line: 309, type: !3)
!672 = !DILocalVariable(name: "__r2l1", scope: !673, file: !67, line: 321, type: !120)
!673 = distinct !DILexicalBlock(scope: !669, file: !67, line: 321, column: 14)
!674 = !DILocalVariable(name: "__r2l2", scope: !673, file: !67, line: 321, type: !5)
!675 = !DILocalVariable(name: "__r2l3", scope: !673, file: !67, line: 321, type: !5)
!676 = !DILocalVariable(name: "__r2l4", scope: !673, file: !67, line: 321, type: !5)
!677 = !DILocalVariable(name: "__r2l5", scope: !673, file: !67, line: 321, type: !6)
!678 = !DILocalVariable(name: "__r2l6", scope: !679, file: !67, line: 335, type: !5)
!679 = distinct !DILexicalBlock(scope: !669, file: !67, line: 335, column: 14)
!680 = !DILocalVariable(name: "__r2l7", scope: !679, file: !67, line: 335, type: !3)
!681 = !DILocalVariable(name: "__r2l8", scope: !679, file: !67, line: 335, type: !384)
!682 = !DILocalVariable(name: "__r2l9", scope: !679, file: !67, line: 335, type: !368)
!683 = distinct !DIAssignID()
!684 = !DILocation(line: 0, scope: !634)
!685 = distinct !DIAssignID()
!686 = distinct !DIAssignID()
!687 = distinct !DIAssignID()
!688 = distinct !DIAssignID()
!689 = distinct !DIAssignID()
!690 = distinct !DIAssignID()
!691 = distinct !DIAssignID()
!692 = !DILocation(line: 266, column: 5, scope: !634)
!693 = !DILocation(line: 267, column: 5, scope: !634)
!694 = !DILocation(line: 268, column: 5, scope: !634)
!695 = !DILocation(line: 269, column: 5, scope: !634)
!696 = !DILocation(line: 270, column: 5, scope: !634)
!697 = !DILocation(line: 270, column: 14, scope: !634, atomGroup: 2, atomRank: 1)
!698 = distinct !DIAssignID()
!699 = !DILocation(line: 271, column: 5, scope: !634)
!700 = !DILocation(line: 272, column: 5, scope: !634)
!701 = !DILocation(line: 273, column: 5, scope: !634)
!702 = !DILocation(line: 279, column: 35, scope: !634)
!703 = !DILocation(line: 279, column: 30, scope: !634)
!704 = !DILocation(line: 279, column: 9, scope: !634)
!705 = !DILocation(line: 279, column: 42, scope: !634, atomGroup: 3, atomRank: 2)
!706 = !DILocation(line: 280, column: 11, scope: !707, atomGroup: 4, atomRank: 2)
!707 = distinct !DILexicalBlock(scope: !634, file: !67, line: 280, column: 9)
!708 = !DILocation(line: 280, column: 11, scope: !707, atomGroup: 4, atomRank: 1)
!709 = !DILocation(line: 283, column: 32, scope: !634)
!710 = !DILocation(line: 283, column: 27, scope: !634)
!711 = !DILocation(line: 283, column: 5, scope: !634)
!712 = !DILocation(line: 284, column: 5, scope: !634, atomGroup: 118, atomRank: 1)
!713 = !DILocation(line: 285, column: 36, scope: !666)
!714 = !DILocation(line: 285, column: 31, scope: !666)
!715 = !DILocation(line: 285, column: 43, scope: !666)
!716 = !DILocation(line: 285, column: 50, scope: !666)
!717 = !DILocation(line: 285, column: 9, scope: !666)
!718 = !DILocation(line: 286, column: 9, scope: !666)
!719 = !DILocation(line: 287, column: 24, scope: !665, atomGroup: 9, atomRank: 2)
!720 = !DILocation(line: 287, column: 24, scope: !665, atomGroup: 9, atomRank: 1)
!721 = !DILocation(line: 287, column: 20, scope: !665)
!722 = !DILocation(line: 290, column: 40, scope: !664)
!723 = !DILocation(line: 290, column: 35, scope: !664)
!724 = !DILocation(line: 290, column: 13, scope: !664)
!725 = !DILocation(line: 291, column: 13, scope: !664)
!726 = !DILocation(line: 292, column: 19, scope: !664, atomGroup: 10, atomRank: 2)
!727 = !DILocation(line: 0, scope: !664)
!728 = !DILocation(line: 293, column: 19, scope: !729, atomGroup: 11, atomRank: 2)
!729 = distinct !DILexicalBlock(scope: !664, file: !67, line: 293, column: 17)
!730 = !DILocation(line: 293, column: 19, scope: !729, atomGroup: 11, atomRank: 1)
!731 = !DILocation(line: 294, column: 25, scope: !732)
!732 = distinct !DILexicalBlock(scope: !729, file: !67, line: 293, column: 26)
!733 = !DILocation(line: 294, column: 29, scope: !732, atomGroup: 12, atomRank: 3)
!734 = !DILocation(line: 294, column: 21, scope: !732, atomGroup: 12, atomRank: 2)
!735 = !DILocation(line: 295, column: 107, scope: !732)
!736 = !DILocation(line: 295, column: 105, scope: !732)
!737 = !DILocation(line: 295, column: 17, scope: !732)
!738 = !DILocation(line: 296, column: 13, scope: !732)
!739 = !DILocation(line: 297, column: 17, scope: !740)
!740 = distinct !DILexicalBlock(scope: !729, file: !67, line: 296, column: 20)
!741 = !DILocation(line: 299, column: 38, scope: !742, atomGroup: 14, atomRank: 2)
!742 = distinct !DILexicalBlock(scope: !740, file: !67, line: 299, column: 21)
!743 = !DILocation(line: 299, column: 38, scope: !742, atomGroup: 14, atomRank: 1)
!744 = !DILocation(line: 304, column: 13, scope: !745)
!745 = distinct !DILexicalBlock(scope: !665, file: !67, line: 303, column: 16)
!746 = !DILocation(line: 307, column: 9, scope: !666, atomGroup: 116, atomRank: 1)
!747 = !DILocation(line: 0, scope: !665)
!748 = !DILocation(line: 307, column: 23, scope: !670, atomGroup: 115, atomRank: 1)
!749 = !DILocation(line: 307, column: 9, scope: !666)
!750 = !DILocation(line: 311, column: 13, scope: !669)
!751 = !DILocation(line: 312, column: 27, scope: !669)
!752 = !DILocation(line: 312, column: 22, scope: !669)
!753 = !DILocation(line: 312, column: 39, scope: !669)
!754 = !DILocation(line: 312, column: 53, scope: !669)
!755 = !DILocation(line: 312, column: 69, scope: !669)
!756 = !DILocation(line: 312, column: 74, scope: !669, atomGroup: 20, atomRank: 2)
!757 = !DILocation(line: 0, scope: !669)
!758 = !DILocation(line: 313, column: 13, scope: !669)
!759 = !DILocation(line: 314, column: 25, scope: !669)
!760 = !DILocation(line: 314, column: 20, scope: !669)
!761 = !DILocation(line: 314, column: 37, scope: !669)
!762 = !DILocation(line: 314, column: 51, scope: !669)
!763 = !DILocation(line: 314, column: 67, scope: !669, atomGroup: 21, atomRank: 2)
!764 = !DILocation(line: 315, column: 27, scope: !669)
!765 = !DILocation(line: 315, column: 31, scope: !669)
!766 = !DILocation(line: 315, column: 45, scope: !669)
!767 = !DILocation(line: 315, column: 38, scope: !669)
!768 = !DILocation(line: 315, column: 29, scope: !669, atomGroup: 22, atomRank: 2)
!769 = !DILocation(line: 315, column: 19, scope: !669, atomGroup: 22, atomRank: 1)
!770 = distinct !DIAssignID()
!771 = !DILocation(line: 316, column: 27, scope: !669)
!772 = !DILocation(line: 316, column: 45, scope: !669)
!773 = !DILocation(line: 316, column: 38, scope: !669)
!774 = !DILocation(line: 316, column: 29, scope: !669, atomGroup: 23, atomRank: 2)
!775 = !DILocation(line: 316, column: 19, scope: !669, atomGroup: 23, atomRank: 1)
!776 = distinct !DIAssignID()
!777 = !DILocation(line: 317, column: 27, scope: !669)
!778 = !DILocation(line: 317, column: 45, scope: !669)
!779 = !DILocation(line: 317, column: 38, scope: !669)
!780 = !DILocation(line: 317, column: 29, scope: !669, atomGroup: 24, atomRank: 2)
!781 = !DILocation(line: 317, column: 19, scope: !669, atomGroup: 24, atomRank: 1)
!782 = distinct !DIAssignID()
!783 = !DILocation(line: 318, column: 13, scope: !669)
!784 = !DILocation(line: 319, column: 13, scope: !669)
!785 = !DILocation(line: 320, column: 13, scope: !669)
!786 = !DILocation(line: 321, column: 45, scope: !673)
!787 = !DILocation(line: 321, column: 57, scope: !673)
!788 = !DILocation(line: 321, column: 43, scope: !673, atomGroup: 25, atomRank: 2)
!789 = !DILocation(line: 0, scope: !673)
!790 = !DILocation(line: 321, column: 274, scope: !673)
!791 = !DILocation(line: 321, column: 233, scope: !673)
!792 = !DILocation(line: 322, column: 19, scope: !669, atomGroup: 30, atomRank: 1)
!793 = distinct !DIAssignID()
!794 = !DILocation(line: 323, column: 19, scope: !669, atomGroup: 31, atomRank: 1)
!795 = distinct !DIAssignID()
!796 = !DILocation(line: 324, column: 13, scope: !669)
!797 = !DILocation(line: 325, column: 13, scope: !669)
!798 = !DILocation(line: 326, column: 13, scope: !669)
!799 = !DILocation(line: 327, column: 30, scope: !669, atomGroup: 32, atomRank: 3)
!800 = !DILocation(line: 327, column: 25, scope: !669, atomGroup: 32, atomRank: 2)
!801 = !DILocation(line: 327, column: 23, scope: !669, atomGroup: 32, atomRank: 1)
!802 = !DILocation(line: 328, column: 23, scope: !669, atomGroup: 33, atomRank: 1)
!803 = !DILocation(line: 329, column: 23, scope: !669, atomGroup: 34, atomRank: 1)
!804 = !DILocation(line: 330, column: 23, scope: !669, atomGroup: 35, atomRank: 1)
!805 = !DILocation(line: 331, column: 26, scope: !669, atomGroup: 36, atomRank: 1)
!806 = !DILocation(line: 332, column: 23, scope: !669, atomGroup: 37, atomRank: 1)
!807 = !DILocation(line: 333, column: 24, scope: !669, atomGroup: 38, atomRank: 1)
!808 = !DILocation(line: 334, column: 28, scope: !669, atomGroup: 39, atomRank: 1)
!809 = !DILocation(line: 335, column: 43, scope: !679)
!810 = !DILocation(line: 335, column: 38, scope: !679)
!811 = !DILocation(line: 335, column: 55, scope: !679)
!812 = !DILocation(line: 335, column: 69, scope: !679, atomGroup: 40, atomRank: 2)
!813 = !DILocation(line: 0, scope: !679)
!814 = !DILocation(line: 335, column: 171, scope: !679)
!815 = !DILocation(line: 307, column: 29, scope: !670, atomGroup: 44, atomRank: 2)
!816 = !DILocation(line: 307, column: 23, scope: !670, atomGroup: 18, atomRank: 1)
!817 = !DILocation(line: 307, column: 9, scope: !666, atomGroup: 19, atomRank: 1)
!818 = distinct !{!818, !749, !819}
!819 = !DILocation(line: 336, column: 9, scope: !666)
!820 = !DILocation(line: 284, column: 26, scope: !667, atomGroup: 46, atomRank: 2)
!821 = !DILocation(line: 284, column: 19, scope: !667, atomGroup: 7, atomRank: 1)
!822 = !DILocation(line: 284, column: 5, scope: !634, atomGroup: 8, atomRank: 1)
!823 = distinct !{!823, !824, !825}
!824 = !DILocation(line: 284, column: 5, scope: !634)
!825 = !DILocation(line: 337, column: 5, scope: !634)
!826 = !DILocation(line: 338, column: 1, scope: !634)
!827 = !DILocation(line: 338, column: 1, scope: !634, atomGroup: 48, atomRank: 1)
!828 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !67, file: !67, line: 77, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!829 = !DISubroutineType(types: !830)
!830 = !{!3, !119}
!831 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !67, file: !67, line: 78, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = !DISubroutineType(types: !833)
!833 = !{null, !119, !119, !525}
!834 = !DISubprogram(name: "Vec4_Sub", scope: !67, file: !67, line: 43, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !525, !525, !525}
!837 = !DISubprogram(name: "Vec3_Length", scope: !67, file: !67, line: 50, type: !838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = !DISubroutineType(types: !839)
!839 = !{!3, !525}
!840 = !DISubprogram(name: "Port_Rand", scope: !67, file: !67, line: 38, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DISubroutineType(types: !842)
!842 = !{!119}
!843 = !DISubprogram(name: "Vec3_Sub", scope: !67, file: !67, line: 45, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = distinct !DISubprogram(name: "EftGndDust_SpawnChip", scope: !67, file: !67, line: 352, type: !845, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !847, keyInstructions: true)
!845 = !DISubroutineType(types: !846)
!846 = !{null, !368, !525, !525, !539, !539, !119, !119}
!847 = !{!848, !849, !850, !851, !852, !853, !854, !855, !856, !857, !858, !859, !867, !869, !870}
!848 = !DILocalVariable(name: "w", arg: 1, scope: !844, file: !67, line: 352, type: !368)
!849 = !DILocalVariable(name: "pos", arg: 2, scope: !844, file: !67, line: 352, type: !525)
!850 = !DILocalVariable(name: "dir", arg: 3, scope: !844, file: !67, line: 352, type: !525)
!851 = !DILocalVariable(name: "colA", arg: 4, scope: !844, file: !67, line: 352, type: !539)
!852 = !DILocalVariable(name: "colB", arg: 5, scope: !844, file: !67, line: 352, type: !539)
!853 = !DILocalVariable(name: "life", arg: 6, scope: !844, file: !67, line: 352, type: !119)
!854 = !DILocalVariable(name: "fade", arg: 7, scope: !844, file: !67, line: 353, type: !119)
!855 = !DILocalVariable(name: "off", scope: !844, file: !67, line: 354, type: !126)
!856 = !DILocalVariable(name: "p", scope: !844, file: !67, line: 355, type: !126)
!857 = !DILocalVariable(name: "d", scope: !844, file: !67, line: 356, type: !126)
!858 = !DILocalVariable(name: "q", scope: !844, file: !67, line: 357, type: !126)
!859 = !DILocalVariable(name: "up", scope: !844, file: !67, line: 358, type: !860)
!860 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaVec8", file: !17, line: 31, baseType: !861)
!861 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaVec8", file: !17, line: 29, size: 128, align: 64, elements: !862)
!862 = !{!863, !864, !865, !866}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !861, file: !17, line: 30, baseType: !3, size: 32)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !861, file: !17, line: 30, baseType: !3, size: 32, offset: 32)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !861, file: !17, line: 30, baseType: !3, size: 32, offset: 64)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !861, file: !17, line: 30, baseType: !3, size: 32, offset: 96)
!867 = !DILocalVariable(name: "__r2l10", scope: !868, file: !67, line: 364, type: !5)
!868 = distinct !DILexicalBlock(scope: !844, file: !67, line: 364, column: 6)
!869 = !DILocalVariable(name: "__r2l11", scope: !868, file: !67, line: 364, type: !6)
!870 = !DILocalVariable(name: "__r2l12", scope: !868, file: !67, line: 364, type: !6)
!871 = distinct !DIAssignID()
!872 = !DILocation(line: 0, scope: !844)
!873 = distinct !DIAssignID()
!874 = distinct !DIAssignID()
!875 = distinct !DIAssignID()
!876 = distinct !DIAssignID()
!877 = !DILocation(line: 354, column: 5, scope: !844)
!878 = !DILocation(line: 355, column: 5, scope: !844)
!879 = !DILocation(line: 356, column: 5, scope: !844)
!880 = !DILocation(line: 357, column: 5, scope: !844)
!881 = !DILocation(line: 357, column: 14, scope: !844, atomGroup: 1, atomRank: 1)
!882 = distinct !DIAssignID()
!883 = !DILocation(line: 358, column: 5, scope: !844)
!884 = !DILocation(line: 358, column: 15, scope: !844, atomGroup: 2, atomRank: 1)
!885 = distinct !DIAssignID()
!886 = !DILocation(line: 360, column: 7, scope: !844)
!887 = !DILocation(line: 360, column: 9, scope: !844, atomGroup: 3, atomRank: 1)
!888 = distinct !DIAssignID()
!889 = !DILocation(line: 361, column: 5, scope: !844)
!890 = !DILocation(line: 362, column: 7, scope: !844)
!891 = !DILocation(line: 362, column: 9, scope: !844, atomGroup: 4, atomRank: 1)
!892 = distinct !DIAssignID()
!893 = !DILocation(line: 363, column: 7, scope: !844)
!894 = !DILocation(line: 363, column: 9, scope: !844, atomGroup: 5, atomRank: 1)
!895 = distinct !DIAssignID()
!896 = !DILocation(line: 364, column: 36, scope: !868)
!897 = !DILocation(line: 364, column: 31, scope: !868)
!898 = !DILocation(line: 364, column: 48, scope: !868)
!899 = !DILocation(line: 364, column: 62, scope: !868)
!900 = !DILocation(line: 364, column: 78, scope: !868, atomGroup: 6, atomRank: 2)
!901 = !DILocation(line: 0, scope: !868)
!902 = !DILocation(line: 364, column: 202, scope: !868)
!903 = !DILocation(line: 365, column: 5, scope: !844)
!904 = !DILocation(line: 366, column: 7, scope: !844)
!905 = !DILocation(line: 366, column: 9, scope: !844)
!906 = !DILocation(line: 366, column: 9, scope: !844, atomGroup: 9, atomRank: 2)
!907 = !DILocation(line: 366, column: 9, scope: !844, atomGroup: 9, atomRank: 1)
!908 = distinct !DIAssignID()
!909 = !DILocation(line: 367, column: 5, scope: !844)
!910 = !DILocation(line: 369, column: 28, scope: !844)
!911 = !DILocation(line: 369, column: 39, scope: !844)
!912 = !DILocation(line: 368, column: 5, scope: !844)
!913 = !DILocation(line: 370, column: 1, scope: !844)
!914 = !DILocation(line: 370, column: 1, scope: !844, atomGroup: 10, atomRank: 1)
!915 = !DISubprogram(name: "Vec4_Scale", scope: !67, file: !67, line: 44, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!916 = !DISubprogram(name: "Vec4_Add", scope: !67, file: !67, line: 42, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!917 = !DISubprogram(name: "Vec3_Lerp", scope: !67, file: !67, line: 56, type: !918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!918 = !DISubroutineType(types: !919)
!919 = !{null, !525, !525, !525, !3}
!920 = distinct !DISubprogram(name: "EftGndDust_MakeFacingMtx", scope: !67, file: !67, line: 373, type: !921, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !930, keyInstructions: true)
!921 = !DISubroutineType(types: !922)
!922 = !{null, !923, !525, !525}
!923 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !924, size: 64)
!924 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !8, line: 27, baseType: !925)
!925 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !8, line: 25, size: 512, elements: !926)
!926 = !{!927}
!927 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !925, file: !8, line: 26, baseType: !928, size: 512)
!928 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !929)
!929 = !{!63, !63}
!930 = !{!931, !932, !933, !934, !935, !936, !937, !938, !939, !940}
!931 = !DILocalVariable(name: "out", arg: 1, scope: !920, file: !67, line: 373, type: !923)
!932 = !DILocalVariable(name: "dir", arg: 2, scope: !920, file: !67, line: 373, type: !525)
!933 = !DILocalVariable(name: "pos", arg: 3, scope: !920, file: !67, line: 373, type: !525)
!934 = !DILocalVariable(name: "v", scope: !920, file: !67, line: 374, type: !126)
!935 = !DILocalVariable(name: "x", scope: !920, file: !67, line: 375, type: !126)
!936 = !DILocalVariable(name: "y", scope: !920, file: !67, line: 376, type: !126)
!937 = !DILocalVariable(name: "z", scope: !920, file: !67, line: 377, type: !126)
!938 = !DILocalVariable(name: "cam", scope: !920, file: !67, line: 378, type: !126)
!939 = !DILocalVariable(name: "d", scope: !920, file: !67, line: 379, type: !3)
!940 = !DILocalVariable(name: "half", scope: !920, file: !67, line: 380, type: !3)
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 0, scope: !920)
!943 = distinct !DIAssignID()
!944 = distinct !DIAssignID()
!945 = distinct !DIAssignID()
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 374, column: 5, scope: !920)
!948 = !DILocation(line: 375, column: 5, scope: !920)
!949 = !DILocation(line: 376, column: 5, scope: !920)
!950 = !DILocation(line: 377, column: 5, scope: !920)
!951 = !DILocation(line: 378, column: 5, scope: !920)
!952 = !DILocation(line: 382, column: 13, scope: !920)
!953 = !DILocation(line: 382, column: 13, scope: !920, atomGroup: 2, atomRank: 2)
!954 = !DILocation(line: 382, column: 11, scope: !920, atomGroup: 2, atomRank: 1)
!955 = distinct !DIAssignID()
!956 = !DILocation(line: 383, column: 13, scope: !920)
!957 = !DILocation(line: 383, column: 13, scope: !920, atomGroup: 3, atomRank: 2)
!958 = !DILocation(line: 383, column: 9, scope: !920)
!959 = !DILocation(line: 383, column: 11, scope: !920, atomGroup: 3, atomRank: 1)
!960 = distinct !DIAssignID()
!961 = !DILocation(line: 384, column: 13, scope: !920)
!962 = !DILocation(line: 384, column: 13, scope: !920, atomGroup: 4, atomRank: 2)
!963 = !DILocation(line: 384, column: 9, scope: !920)
!964 = !DILocation(line: 384, column: 11, scope: !920, atomGroup: 4, atomRank: 1)
!965 = distinct !DIAssignID()
!966 = !DILocation(line: 385, column: 9, scope: !920)
!967 = !DILocation(line: 385, column: 11, scope: !920, atomGroup: 5, atomRank: 1)
!968 = distinct !DIAssignID()
!969 = !DILocation(line: 386, column: 9, scope: !920, atomGroup: 6, atomRank: 2)
!970 = !DILocation(line: 387, column: 11, scope: !971, atomGroup: 7, atomRank: 2)
!971 = distinct !DILexicalBlock(scope: !920, file: !67, line: 387, column: 9)
!972 = !DILocation(line: 0, scope: !971)
!973 = !DILocation(line: 387, column: 11, scope: !971, atomGroup: 7, atomRank: 1)
!974 = !DILocation(line: 389, column: 20, scope: !975)
!975 = distinct !DILexicalBlock(scope: !971, file: !67, line: 387, column: 21)
!976 = !DILocation(line: 389, column: 15, scope: !975, atomGroup: 9, atomRank: 2)
!977 = distinct !DIAssignID()
!978 = !DILocation(line: 390, column: 15, scope: !975, atomGroup: 10, atomRank: 2)
!979 = distinct !DIAssignID()
!980 = !DILocation(line: 391, column: 20, scope: !975)
!981 = !DILocation(line: 391, column: 15, scope: !975, atomGroup: 11, atomRank: 2)
!982 = distinct !DIAssignID()
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 393, column: 18, scope: !975, atomGroup: 13, atomRank: 2)
!985 = !DILocation(line: 394, column: 5, scope: !975)
!986 = !DILocation(line: 395, column: 18, scope: !987, atomGroup: 14, atomRank: 2)
!987 = distinct !DILexicalBlock(scope: !971, file: !67, line: 394, column: 12)
!988 = !DILocation(line: 396, column: 19, scope: !987, atomGroup: 15, atomRank: 2)
!989 = !DILocation(line: 398, column: 19, scope: !987, atomGroup: 17, atomRank: 2)
!990 = !DILocation(line: 401, column: 5, scope: !920)
!991 = !DILocation(line: 402, column: 5, scope: !920)
!992 = !DILocation(line: 403, column: 5, scope: !920)
!993 = !DILocation(line: 404, column: 16, scope: !920)
!994 = !DILocation(line: 404, column: 22, scope: !920)
!995 = !DILocation(line: 404, column: 18, scope: !920, atomGroup: 19, atomRank: 2)
!996 = !DILocation(line: 404, column: 9, scope: !920, atomGroup: 19, atomRank: 1)
!997 = distinct !DIAssignID()
!998 = !DILocation(line: 405, column: 16, scope: !920)
!999 = !DILocation(line: 405, column: 22, scope: !920)
!1000 = !DILocation(line: 405, column: 18, scope: !920, atomGroup: 20, atomRank: 2)
!1001 = !DILocation(line: 405, column: 7, scope: !920)
!1002 = !DILocation(line: 405, column: 9, scope: !920, atomGroup: 20, atomRank: 1)
!1003 = distinct !DIAssignID()
!1004 = !DILocation(line: 406, column: 16, scope: !920)
!1005 = !DILocation(line: 406, column: 22, scope: !920)
!1006 = !DILocation(line: 406, column: 18, scope: !920, atomGroup: 21, atomRank: 2)
!1007 = !DILocation(line: 406, column: 7, scope: !920)
!1008 = !DILocation(line: 406, column: 9, scope: !920, atomGroup: 21, atomRank: 1)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 407, column: 7, scope: !920)
!1011 = !DILocation(line: 407, column: 9, scope: !920, atomGroup: 22, atomRank: 1)
!1012 = distinct !DIAssignID()
!1013 = !DILocation(line: 408, column: 5, scope: !920)
!1014 = !DILocation(line: 409, column: 5, scope: !920)
!1015 = !DILocation(line: 410, column: 5, scope: !920)
!1016 = !DILocation(line: 411, column: 5, scope: !920)
!1017 = !DILocation(line: 412, column: 5, scope: !920)
!1018 = !DILocation(line: 413, column: 5, scope: !920)
!1019 = !DILocation(line: 414, column: 22, scope: !920, atomGroup: 23, atomRank: 2)
!1020 = !DILocation(line: 414, column: 18, scope: !920, atomGroup: 23, atomRank: 1)
!1021 = !DILocation(line: 415, column: 22, scope: !920, atomGroup: 24, atomRank: 2)
!1022 = !DILocation(line: 415, column: 5, scope: !920)
!1023 = !DILocation(line: 415, column: 18, scope: !920, atomGroup: 24, atomRank: 1)
!1024 = !DILocation(line: 416, column: 22, scope: !920, atomGroup: 25, atomRank: 2)
!1025 = !DILocation(line: 416, column: 5, scope: !920)
!1026 = !DILocation(line: 416, column: 18, scope: !920, atomGroup: 25, atomRank: 1)
!1027 = !DILocation(line: 417, column: 22, scope: !920)
!1028 = !DILocation(line: 417, column: 22, scope: !920, atomGroup: 26, atomRank: 2)
!1029 = !DILocation(line: 417, column: 5, scope: !920)
!1030 = !DILocation(line: 417, column: 18, scope: !920, atomGroup: 26, atomRank: 1)
!1031 = !DILocation(line: 418, column: 22, scope: !920)
!1032 = !DILocation(line: 418, column: 22, scope: !920, atomGroup: 27, atomRank: 2)
!1033 = !DILocation(line: 418, column: 5, scope: !920)
!1034 = !DILocation(line: 418, column: 18, scope: !920, atomGroup: 27, atomRank: 1)
!1035 = !DILocation(line: 419, column: 22, scope: !920, atomGroup: 28, atomRank: 2)
!1036 = !DILocation(line: 419, column: 5, scope: !920)
!1037 = !DILocation(line: 419, column: 18, scope: !920, atomGroup: 28, atomRank: 1)
!1038 = !DILocation(line: 420, column: 22, scope: !920)
!1039 = !DILocation(line: 420, column: 22, scope: !920, atomGroup: 29, atomRank: 2)
!1040 = !DILocation(line: 420, column: 5, scope: !920)
!1041 = !DILocation(line: 420, column: 18, scope: !920, atomGroup: 29, atomRank: 1)
!1042 = !DILocation(line: 421, column: 22, scope: !920)
!1043 = !DILocation(line: 421, column: 22, scope: !920, atomGroup: 30, atomRank: 2)
!1044 = !DILocation(line: 421, column: 5, scope: !920)
!1045 = !DILocation(line: 421, column: 18, scope: !920, atomGroup: 30, atomRank: 1)
!1046 = !DILocation(line: 422, column: 22, scope: !920, atomGroup: 31, atomRank: 2)
!1047 = !DILocation(line: 422, column: 5, scope: !920)
!1048 = !DILocation(line: 422, column: 18, scope: !920, atomGroup: 31, atomRank: 1)
!1049 = !DILocation(line: 423, column: 25, scope: !920, atomGroup: 32, atomRank: 2)
!1050 = !DILocation(line: 423, column: 5, scope: !920)
!1051 = !DILocation(line: 423, column: 18, scope: !920, atomGroup: 32, atomRank: 1)
!1052 = !DILocation(line: 424, column: 25, scope: !920)
!1053 = !DILocation(line: 424, column: 25, scope: !920, atomGroup: 33, atomRank: 2)
!1054 = !DILocation(line: 424, column: 5, scope: !920)
!1055 = !DILocation(line: 424, column: 18, scope: !920, atomGroup: 33, atomRank: 1)
!1056 = !DILocation(line: 425, column: 25, scope: !920)
!1057 = !DILocation(line: 425, column: 25, scope: !920, atomGroup: 34, atomRank: 2)
!1058 = !DILocation(line: 425, column: 5, scope: !920)
!1059 = !DILocation(line: 425, column: 18, scope: !920, atomGroup: 34, atomRank: 1)
!1060 = !DILocation(line: 426, column: 1, scope: !920)
!1061 = !DILocation(line: 426, column: 1, scope: !920, atomGroup: 35, atomRank: 1)
!1062 = !DISubprogram(name: "Vec3_Dot", scope: !67, file: !67, line: 49, type: !1063, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1063 = !DISubroutineType(types: !1064)
!1064 = !{!3, !525, !525}
!1065 = !DISubprogram(name: "Vec3_Cross", scope: !67, file: !67, line: 48, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !67, file: !67, line: 51, type: !1067, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1067 = !DISubroutineType(types: !1068)
!1068 = !{null, !923}
!1069 = distinct !DISubprogram(name: "EftGndDust_IsOnScreen", scope: !67, file: !67, line: 429, type: !1070, scopeLine: 429, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1080, keyInstructions: true)
!1070 = !DISubroutineType(types: !1071)
!1071 = !{!119, !1072}
!1072 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1073, size: 64)
!1073 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaScr", file: !17, line: 39, baseType: !1074)
!1074 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaScr", file: !17, line: 34, size: 128, elements: !1075)
!1075 = !{!1076, !1077, !1078, !1079}
!1076 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1074, file: !17, line: 35, baseType: !119, size: 32)
!1077 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1074, file: !17, line: 36, baseType: !119, size: 32, offset: 32)
!1078 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1074, file: !17, line: 37, baseType: !119, size: 32, offset: 64)
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1074, file: !17, line: 38, baseType: !119, size: 32, offset: 96)
!1080 = !{!1081, !1082}
!1081 = !DILocalVariable(name: "p", arg: 1, scope: !1069, file: !67, line: 429, type: !1072)
!1082 = !DILocalVariable(name: "r", scope: !1069, file: !67, line: 430, type: !119)
!1083 = !DILocation(line: 0, scope: !1069)
!1084 = !DILocation(line: 432, column: 12, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !1069, file: !67, line: 432, column: 9)
!1086 = !DILocation(line: 432, column: 14, scope: !1085, atomGroup: 1, atomRank: 2)
!1087 = !DILocation(line: 432, column: 14, scope: !1085, atomGroup: 1, atomRank: 1)
!1088 = !DILocation(line: 435, column: 12, scope: !1089)
!1089 = distinct !DILexicalBlock(scope: !1069, file: !67, line: 435, column: 9)
!1090 = !DILocation(line: 435, column: 14, scope: !1089, atomGroup: 3, atomRank: 1)
!1091 = !DILocation(line: 441, column: 12, scope: !1069)
!1092 = !DILocation(line: 442, column: 14, scope: !1093, atomGroup: 8, atomRank: 1)
!1093 = distinct !DILexicalBlock(scope: !1069, file: !67, line: 442, column: 9)
!1094 = !DILocation(line: 445, column: 5, scope: !1069, atomGroup: 10, atomRank: 1)
!1095 = !DILocation(line: 446, column: 1, scope: !1069, atomGroup: 11, atomRank: 1)
!1096 = distinct !DISubprogram(name: "EftGndDust_DrawQuad", scope: !67, file: !67, line: 450, type: !1097, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1099, keyInstructions: true)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{null, !525, !525, !923, !28, !3, !3, !3, !3, !3, !3, !3, !3, !42}
!1099 = !{!1100, !1101, !1102, !1103, !1104, !1105, !1106, !1107, !1108, !1109, !1110, !1111, !1112, !1113, !1115, !1116, !1117, !1119, !1120, !1128, !1129, !1130, !1131, !1132, !1133}
!1100 = !DILocalVariable(name: "pos", arg: 1, scope: !1096, file: !67, line: 450, type: !525)
!1101 = !DILocalVariable(name: "color", arg: 2, scope: !1096, file: !67, line: 450, type: !525)
!1102 = !DILocalVariable(name: "mtx", arg: 3, scope: !1096, file: !67, line: 450, type: !923)
!1103 = !DILocalVariable(name: "tex0", arg: 4, scope: !1096, file: !67, line: 450, type: !28)
!1104 = !DILocalVariable(name: "scale", arg: 5, scope: !1096, file: !67, line: 450, type: !3)
!1105 = !DILocalVariable(name: "z0", arg: 6, scope: !1096, file: !67, line: 450, type: !3)
!1106 = !DILocalVariable(name: "z1", arg: 7, scope: !1096, file: !67, line: 450, type: !3)
!1107 = !DILocalVariable(name: "width", arg: 8, scope: !1096, file: !67, line: 450, type: !3)
!1108 = !DILocalVariable(name: "u0", arg: 9, scope: !1096, file: !67, line: 450, type: !3)
!1109 = !DILocalVariable(name: "v0", arg: 10, scope: !1096, file: !67, line: 451, type: !3)
!1110 = !DILocalVariable(name: "u1", arg: 11, scope: !1096, file: !67, line: 451, type: !3)
!1111 = !DILocalVariable(name: "v1", arg: 12, scope: !1096, file: !67, line: 451, type: !3)
!1112 = !DILocalVariable(name: "layer", arg: 13, scope: !1096, file: !67, line: 451, type: !42)
!1113 = !DILocalVariable(name: "c", scope: !1096, file: !67, line: 452, type: !1114)
!1114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 512, align: 128, elements: !62)
!1115 = !DILocalVariable(name: "stq", scope: !1096, file: !67, line: 453, type: !1114)
!1116 = !DILocalVariable(name: "uv", scope: !1096, file: !67, line: 454, type: !1114)
!1117 = !DILocalVariable(name: "scr", scope: !1096, file: !67, line: 455, type: !1118)
!1118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1073, size: 512, elements: !62)
!1119 = !DILocalVariable(name: "p", scope: !1096, file: !67, line: 456, type: !15)
!1120 = !DILocalVariable(name: "e", scope: !1096, file: !67, line: 457, type: !1121)
!1121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1122, size: 32)
!1122 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaOtEntry", file: !67, line: 26, baseType: !1123)
!1123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaOtEntry", file: !67, line: 23, size: 64, elements: !1124)
!1124 = !{!1125, !1127}
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1123, file: !67, line: 24, baseType: !1126, size: 32)
!1126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1123, file: !67, line: 25, baseType: !1126, size: 32, offset: 32)
!1128 = !DILocalVariable(name: "hw", scope: !1096, file: !67, line: 458, type: !3)
!1129 = !DILocalVariable(name: "n", scope: !1096, file: !67, line: 459, type: !3)
!1130 = !DILocalVariable(name: "f", scope: !1096, file: !67, line: 460, type: !3)
!1131 = !DILocalVariable(name: "i", scope: !1096, file: !67, line: 461, type: !119)
!1132 = !DILocalVariable(name: "l", scope: !1096, file: !67, line: 462, type: !119)
!1133 = !DILocalVariable(name: "z", scope: !1096, file: !67, line: 463, type: !119)
!1134 = distinct !DIAssignID()
!1135 = !DILocation(line: 0, scope: !1096)
!1136 = distinct !DIAssignID()
!1137 = distinct !DIAssignID()
!1138 = distinct !DIAssignID()
!1139 = !DILocation(line: 452, column: 5, scope: !1096)
!1140 = !DILocation(line: 453, column: 5, scope: !1096)
!1141 = !DILocation(line: 454, column: 5, scope: !1096)
!1142 = !DILocation(line: 455, column: 5, scope: !1096)
!1143 = !DILocation(line: 465, column: 9, scope: !1144)
!1144 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 465, column: 9)
!1145 = !DILocation(line: 465, column: 9, scope: !1144, atomGroup: 1, atomRank: 2)
!1146 = !DILocation(line: 465, column: 9, scope: !1144, atomGroup: 1, atomRank: 1)
!1147 = !DILocation(line: 468, column: 16, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 468, column: 9)
!1149 = !DILocation(line: 468, column: 18, scope: !1148, atomGroup: 3, atomRank: 2)
!1150 = !DILocation(line: 468, column: 18, scope: !1148, atomGroup: 3, atomRank: 1)
!1151 = !DILocation(line: 471, column: 16, scope: !1096)
!1152 = !DILocation(line: 471, column: 24, scope: !1096, atomGroup: 5, atomRank: 2)
!1153 = !DILocation(line: 472, column: 15, scope: !1096, atomGroup: 6, atomRank: 2)
!1154 = !DILocation(line: 473, column: 15, scope: !1096, atomGroup: 7, atomRank: 2)
!1155 = !DILocation(line: 474, column: 45, scope: !1096)
!1156 = !DILocation(line: 474, column: 5, scope: !1096)
!1157 = !DILocation(line: 475, column: 39, scope: !1096)
!1158 = !DILocation(line: 475, column: 5, scope: !1096)
!1159 = !DILocation(line: 476, column: 39, scope: !1096)
!1160 = !DILocation(line: 476, column: 5, scope: !1096)
!1161 = !DILocation(line: 477, column: 39, scope: !1096)
!1162 = !DILocation(line: 477, column: 5, scope: !1096)
!1163 = !DILocation(line: 478, column: 5, scope: !1096)
!1164 = !DILocation(line: 479, column: 39, scope: !1096)
!1165 = !DILocation(line: 479, column: 5, scope: !1096)
!1166 = !DILocation(line: 480, column: 39, scope: !1096)
!1167 = !DILocation(line: 480, column: 5, scope: !1096)
!1168 = !DILocation(line: 481, column: 39, scope: !1096)
!1169 = !DILocation(line: 481, column: 5, scope: !1096)
!1170 = !DILocation(line: 483, column: 9, scope: !1171)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !67, line: 482, column: 29)
!1172 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 482, column: 5)
!1173 = !DILocation(line: 484, column: 9, scope: !1171)
!1174 = !DILocation(line: 485, column: 14, scope: !1171)
!1175 = !DILocation(line: 485, column: 16, scope: !1171, atomGroup: 11, atomRank: 1)
!1176 = !DILocation(line: 485, column: 16, scope: !1171, atomGroup: 125, atomRank: 1)
!1177 = !DILocation(line: 485, column: 16, scope: !1171, atomGroup: 129, atomRank: 1)
!1178 = !DILocation(line: 485, column: 16, scope: !1171, atomGroup: 133, atomRank: 1)
!1179 = !DILocation(line: 487, column: 5, scope: !1096)
!1180 = !DILocation(line: 0, scope: !1069, inlinedAt: !1181)
!1181 = distinct !DILocation(line: 489, column: 14, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1183, file: !67, line: 489, column: 13)
!1183 = distinct !DILexicalBlock(scope: !1184, file: !67, line: 488, column: 29)
!1184 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 488, column: 5)
!1185 = !DILocation(line: 432, column: 12, scope: !1085, inlinedAt: !1181)
!1186 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 1, atomRank: 2)
!1187 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 1, atomRank: 1)
!1188 = !DILocation(line: 489, column: 37, scope: !1182)
!1189 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 137, atomRank: 2)
!1190 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 137, atomRank: 1)
!1191 = !DILocation(line: 435, column: 12, scope: !1089, inlinedAt: !1181)
!1192 = !DILocation(line: 435, column: 14, scope: !1089, inlinedAt: !1181, atomGroup: 138, atomRank: 1)
!1193 = !DILocation(line: 441, column: 12, scope: !1069, inlinedAt: !1181)
!1194 = !DILocation(line: 442, column: 14, scope: !1093, inlinedAt: !1181, atomGroup: 139, atomRank: 1)
!1195 = !DILocation(line: 489, column: 13, scope: !1182, atomGroup: 140, atomRank: 1)
!1196 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 144, atomRank: 2)
!1197 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 144, atomRank: 1)
!1198 = !DILocation(line: 435, column: 14, scope: !1089, inlinedAt: !1181, atomGroup: 145, atomRank: 1)
!1199 = !DILocation(line: 442, column: 14, scope: !1093, inlinedAt: !1181, atomGroup: 146, atomRank: 1)
!1200 = !DILocation(line: 489, column: 13, scope: !1182, atomGroup: 147, atomRank: 1)
!1201 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 151, atomRank: 2)
!1202 = !DILocation(line: 432, column: 14, scope: !1085, inlinedAt: !1181, atomGroup: 151, atomRank: 1)
!1203 = !DILocation(line: 435, column: 14, scope: !1089, inlinedAt: !1181, atomGroup: 152, atomRank: 1)
!1204 = !DILocation(line: 442, column: 14, scope: !1093, inlinedAt: !1181, atomGroup: 153, atomRank: 1)
!1205 = !DILocation(line: 489, column: 13, scope: !1182, atomGroup: 154, atomRank: 1)
!1206 = !DILocation(line: 493, column: 45, scope: !1096, atomGroup: 21, atomRank: 2)
!1207 = !DILocation(line: 494, column: 39, scope: !1096, atomGroup: 22, atomRank: 2)
!1208 = !DILocation(line: 494, column: 12, scope: !1096, atomGroup: 22, atomRank: 1)
!1209 = !DILocation(line: 495, column: 11, scope: !1210, atomGroup: 23, atomRank: 2)
!1210 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 495, column: 9)
!1211 = !DILocation(line: 495, column: 11, scope: !1210, atomGroup: 23, atomRank: 1)
!1212 = !DILocation(line: 435, column: 14, scope: !1089, inlinedAt: !1181, atomGroup: 3, atomRank: 1)
!1213 = !DILocation(line: 442, column: 14, scope: !1093, inlinedAt: !1181, atomGroup: 8, atomRank: 1)
!1214 = !DILocation(line: 489, column: 13, scope: !1182, atomGroup: 17, atomRank: 1)
!1215 = !DILocation(line: 498, column: 15, scope: !1096, atomGroup: 25, atomRank: 1)
!1216 = !DILocation(line: 499, column: 8, scope: !1096)
!1217 = !DILocation(line: 499, column: 13, scope: !1096, atomGroup: 26, atomRank: 1)
!1218 = !DILocation(line: 500, column: 8, scope: !1096)
!1219 = !DILocation(line: 500, column: 13, scope: !1096, atomGroup: 27, atomRank: 1)
!1220 = !DILocation(line: 501, column: 8, scope: !1096)
!1221 = !DILocation(line: 501, column: 13, scope: !1096, atomGroup: 28, atomRank: 1)
!1222 = !DILocation(line: 502, column: 8, scope: !1096)
!1223 = !DILocation(line: 502, column: 15, scope: !1096, atomGroup: 29, atomRank: 1)
!1224 = !DILocation(line: 503, column: 8, scope: !1096)
!1225 = !DILocation(line: 503, column: 13, scope: !1096, atomGroup: 30, atomRank: 1)
!1226 = !DILocation(line: 504, column: 8, scope: !1096)
!1227 = !DILocation(line: 504, column: 13, scope: !1096, atomGroup: 31, atomRank: 1)
!1228 = !DILocation(line: 505, column: 30, scope: !1096, atomGroup: 32, atomRank: 3)
!1229 = !DILocation(line: 505, column: 23, scope: !1096, atomGroup: 32, atomRank: 2)
!1230 = !DILocation(line: 505, column: 8, scope: !1096)
!1231 = !DILocation(line: 505, column: 21, scope: !1096, atomGroup: 32, atomRank: 1)
!1232 = !DILocation(line: 506, column: 30, scope: !1096)
!1233 = !DILocation(line: 506, column: 30, scope: !1096, atomGroup: 33, atomRank: 3)
!1234 = !DILocation(line: 506, column: 23, scope: !1096, atomGroup: 33, atomRank: 2)
!1235 = !DILocation(line: 506, column: 19, scope: !1096)
!1236 = !DILocation(line: 506, column: 21, scope: !1096, atomGroup: 33, atomRank: 1)
!1237 = !DILocation(line: 507, column: 30, scope: !1096)
!1238 = !DILocation(line: 507, column: 30, scope: !1096, atomGroup: 34, atomRank: 3)
!1239 = !DILocation(line: 507, column: 23, scope: !1096, atomGroup: 34, atomRank: 2)
!1240 = !DILocation(line: 507, column: 19, scope: !1096)
!1241 = !DILocation(line: 507, column: 21, scope: !1096, atomGroup: 34, atomRank: 1)
!1242 = !DILocation(line: 508, column: 30, scope: !1096, atomGroup: 35, atomRank: 3)
!1243 = !DILocation(line: 508, column: 23, scope: !1096, atomGroup: 35, atomRank: 2)
!1244 = !DILocation(line: 508, column: 19, scope: !1096)
!1245 = !DILocation(line: 508, column: 21, scope: !1096, atomGroup: 35, atomRank: 1)
!1246 = !DILocation(line: 509, column: 30, scope: !1096)
!1247 = !DILocation(line: 509, column: 30, scope: !1096, atomGroup: 36, atomRank: 2)
!1248 = !DILocation(line: 509, column: 19, scope: !1096)
!1249 = !DILocation(line: 509, column: 21, scope: !1096, atomGroup: 36, atomRank: 1)
!1250 = !DILocation(line: 510, column: 30, scope: !1096, atomGroup: 37, atomRank: 3)
!1251 = !DILocation(line: 510, column: 23, scope: !1096, atomGroup: 37, atomRank: 2)
!1252 = !DILocation(line: 510, column: 5, scope: !1096)
!1253 = !DILocation(line: 510, column: 21, scope: !1096, atomGroup: 37, atomRank: 1)
!1254 = !DILocation(line: 511, column: 30, scope: !1096, atomGroup: 38, atomRank: 3)
!1255 = !DILocation(line: 511, column: 23, scope: !1096, atomGroup: 38, atomRank: 2)
!1256 = !DILocation(line: 511, column: 19, scope: !1096)
!1257 = !DILocation(line: 511, column: 21, scope: !1096, atomGroup: 38, atomRank: 1)
!1258 = !DILocation(line: 512, column: 30, scope: !1096, atomGroup: 39, atomRank: 3)
!1259 = !DILocation(line: 512, column: 23, scope: !1096, atomGroup: 39, atomRank: 2)
!1260 = !DILocation(line: 512, column: 19, scope: !1096)
!1261 = !DILocation(line: 512, column: 21, scope: !1096, atomGroup: 39, atomRank: 1)
!1262 = !DILocation(line: 513, column: 30, scope: !1096, atomGroup: 40, atomRank: 3)
!1263 = !DILocation(line: 513, column: 23, scope: !1096, atomGroup: 40, atomRank: 2)
!1264 = !DILocation(line: 513, column: 19, scope: !1096)
!1265 = !DILocation(line: 513, column: 21, scope: !1096, atomGroup: 40, atomRank: 1)
!1266 = !DILocation(line: 514, column: 23, scope: !1096)
!1267 = !DILocation(line: 514, column: 30, scope: !1096)
!1268 = !DILocation(line: 514, column: 30, scope: !1096, atomGroup: 41, atomRank: 2)
!1269 = !DILocation(line: 514, column: 19, scope: !1096)
!1270 = !DILocation(line: 514, column: 21, scope: !1096, atomGroup: 41, atomRank: 1)
!1271 = !DILocation(line: 515, column: 30, scope: !1096, atomGroup: 42, atomRank: 3)
!1272 = !DILocation(line: 515, column: 23, scope: !1096, atomGroup: 42, atomRank: 2)
!1273 = !DILocation(line: 515, column: 5, scope: !1096)
!1274 = !DILocation(line: 515, column: 21, scope: !1096, atomGroup: 42, atomRank: 1)
!1275 = !DILocation(line: 516, column: 30, scope: !1096, atomGroup: 43, atomRank: 3)
!1276 = !DILocation(line: 516, column: 23, scope: !1096, atomGroup: 43, atomRank: 2)
!1277 = !DILocation(line: 516, column: 19, scope: !1096)
!1278 = !DILocation(line: 516, column: 21, scope: !1096, atomGroup: 43, atomRank: 1)
!1279 = !DILocation(line: 517, column: 30, scope: !1096, atomGroup: 44, atomRank: 3)
!1280 = !DILocation(line: 517, column: 23, scope: !1096, atomGroup: 44, atomRank: 2)
!1281 = !DILocation(line: 517, column: 19, scope: !1096)
!1282 = !DILocation(line: 517, column: 21, scope: !1096, atomGroup: 44, atomRank: 1)
!1283 = !DILocation(line: 518, column: 30, scope: !1096, atomGroup: 45, atomRank: 3)
!1284 = !DILocation(line: 518, column: 23, scope: !1096, atomGroup: 45, atomRank: 2)
!1285 = !DILocation(line: 518, column: 19, scope: !1096)
!1286 = !DILocation(line: 518, column: 21, scope: !1096, atomGroup: 45, atomRank: 1)
!1287 = !DILocation(line: 519, column: 23, scope: !1096)
!1288 = !DILocation(line: 519, column: 30, scope: !1096)
!1289 = !DILocation(line: 519, column: 30, scope: !1096, atomGroup: 46, atomRank: 2)
!1290 = !DILocation(line: 519, column: 19, scope: !1096)
!1291 = !DILocation(line: 519, column: 21, scope: !1096, atomGroup: 46, atomRank: 1)
!1292 = !DILocation(line: 520, column: 30, scope: !1096, atomGroup: 47, atomRank: 3)
!1293 = !DILocation(line: 520, column: 23, scope: !1096, atomGroup: 47, atomRank: 2)
!1294 = !DILocation(line: 520, column: 5, scope: !1096)
!1295 = !DILocation(line: 520, column: 21, scope: !1096, atomGroup: 47, atomRank: 1)
!1296 = !DILocation(line: 521, column: 30, scope: !1096, atomGroup: 48, atomRank: 3)
!1297 = !DILocation(line: 521, column: 23, scope: !1096, atomGroup: 48, atomRank: 2)
!1298 = !DILocation(line: 521, column: 19, scope: !1096)
!1299 = !DILocation(line: 521, column: 21, scope: !1096, atomGroup: 48, atomRank: 1)
!1300 = !DILocation(line: 522, column: 30, scope: !1096, atomGroup: 49, atomRank: 3)
!1301 = !DILocation(line: 522, column: 23, scope: !1096, atomGroup: 49, atomRank: 2)
!1302 = !DILocation(line: 522, column: 19, scope: !1096)
!1303 = !DILocation(line: 522, column: 21, scope: !1096, atomGroup: 49, atomRank: 1)
!1304 = !DILocation(line: 523, column: 30, scope: !1096, atomGroup: 50, atomRank: 3)
!1305 = !DILocation(line: 523, column: 23, scope: !1096, atomGroup: 50, atomRank: 2)
!1306 = !DILocation(line: 523, column: 19, scope: !1096)
!1307 = !DILocation(line: 523, column: 21, scope: !1096, atomGroup: 50, atomRank: 1)
!1308 = !DILocation(line: 524, column: 9, scope: !1096, atomGroup: 51, atomRank: 2)
!1309 = !DILocation(line: 525, column: 11, scope: !1310, atomGroup: 52, atomRank: 2)
!1310 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 525, column: 9)
!1311 = !DILocation(line: 525, column: 11, scope: !1310, atomGroup: 52, atomRank: 1)
!1312 = !DILocation(line: 528, column: 23, scope: !1096)
!1313 = !DILocation(line: 528, column: 30, scope: !1096)
!1314 = !DILocation(line: 528, column: 30, scope: !1096, atomGroup: 54, atomRank: 2)
!1315 = !DILocation(line: 528, column: 19, scope: !1096)
!1316 = !DILocation(line: 528, column: 21, scope: !1096, atomGroup: 54, atomRank: 1)
!1317 = !DILocation(line: 529, column: 27, scope: !1096, atomGroup: 55, atomRank: 2)
!1318 = !DILocation(line: 529, column: 13, scope: !1096)
!1319 = !DILocation(line: 529, column: 18, scope: !1096, atomGroup: 55, atomRank: 1)
!1320 = !DILocation(line: 530, column: 27, scope: !1096)
!1321 = !DILocation(line: 530, column: 27, scope: !1096, atomGroup: 56, atomRank: 2)
!1322 = !DILocation(line: 530, column: 16, scope: !1096)
!1323 = !DILocation(line: 530, column: 18, scope: !1096, atomGroup: 56, atomRank: 1)
!1324 = !DILocation(line: 531, column: 27, scope: !1096, atomGroup: 57, atomRank: 2)
!1325 = !DILocation(line: 531, column: 13, scope: !1096)
!1326 = !DILocation(line: 531, column: 18, scope: !1096, atomGroup: 57, atomRank: 1)
!1327 = !DILocation(line: 532, column: 27, scope: !1096)
!1328 = !DILocation(line: 532, column: 27, scope: !1096, atomGroup: 58, atomRank: 2)
!1329 = !DILocation(line: 532, column: 16, scope: !1096)
!1330 = !DILocation(line: 532, column: 18, scope: !1096, atomGroup: 58, atomRank: 1)
!1331 = !DILocation(line: 533, column: 27, scope: !1096, atomGroup: 59, atomRank: 2)
!1332 = !DILocation(line: 533, column: 13, scope: !1096)
!1333 = !DILocation(line: 533, column: 18, scope: !1096, atomGroup: 59, atomRank: 1)
!1334 = !DILocation(line: 534, column: 27, scope: !1096)
!1335 = !DILocation(line: 534, column: 27, scope: !1096, atomGroup: 60, atomRank: 2)
!1336 = !DILocation(line: 534, column: 16, scope: !1096)
!1337 = !DILocation(line: 534, column: 18, scope: !1096, atomGroup: 60, atomRank: 1)
!1338 = !DILocation(line: 535, column: 27, scope: !1096, atomGroup: 61, atomRank: 2)
!1339 = !DILocation(line: 535, column: 13, scope: !1096)
!1340 = !DILocation(line: 535, column: 18, scope: !1096, atomGroup: 61, atomRank: 1)
!1341 = !DILocation(line: 536, column: 27, scope: !1096)
!1342 = !DILocation(line: 536, column: 27, scope: !1096, atomGroup: 62, atomRank: 2)
!1343 = !DILocation(line: 536, column: 16, scope: !1096)
!1344 = !DILocation(line: 536, column: 18, scope: !1096, atomGroup: 62, atomRank: 1)
!1345 = !DILocation(line: 537, column: 28, scope: !1096)
!1346 = !DILocation(line: 537, column: 13, scope: !1096)
!1347 = !DILocation(line: 537, column: 19, scope: !1096)
!1348 = !DILocation(line: 537, column: 19, scope: !1096, atomGroup: 63, atomRank: 2)
!1349 = !DILocation(line: 537, column: 19, scope: !1096, atomGroup: 63, atomRank: 1)
!1350 = !DILocation(line: 538, column: 28, scope: !1096)
!1351 = !DILocation(line: 538, column: 19, scope: !1096)
!1352 = !DILocation(line: 538, column: 19, scope: !1096, atomGroup: 64, atomRank: 2)
!1353 = !DILocation(line: 538, column: 19, scope: !1096, atomGroup: 64, atomRank: 1)
!1354 = !DILocation(line: 539, column: 28, scope: !1096)
!1355 = !DILocation(line: 539, column: 19, scope: !1096)
!1356 = !DILocation(line: 539, column: 19, scope: !1096, atomGroup: 65, atomRank: 2)
!1357 = !DILocation(line: 540, column: 19, scope: !1096, atomGroup: 66, atomRank: 2)
!1358 = !DILocation(line: 540, column: 19, scope: !1096, atomGroup: 66, atomRank: 1)
!1359 = !DILocation(line: 541, column: 28, scope: !1096)
!1360 = !DILocation(line: 541, column: 13, scope: !1096)
!1361 = !DILocation(line: 541, column: 19, scope: !1096)
!1362 = !DILocation(line: 541, column: 19, scope: !1096, atomGroup: 67, atomRank: 2)
!1363 = !DILocation(line: 541, column: 19, scope: !1096, atomGroup: 67, atomRank: 1)
!1364 = !DILocation(line: 542, column: 28, scope: !1096)
!1365 = !DILocation(line: 542, column: 19, scope: !1096)
!1366 = !DILocation(line: 542, column: 19, scope: !1096, atomGroup: 68, atomRank: 2)
!1367 = !DILocation(line: 542, column: 19, scope: !1096, atomGroup: 68, atomRank: 1)
!1368 = !DILocation(line: 543, column: 28, scope: !1096)
!1369 = !DILocation(line: 543, column: 19, scope: !1096)
!1370 = !DILocation(line: 543, column: 19, scope: !1096, atomGroup: 69, atomRank: 2)
!1371 = !DILocation(line: 544, column: 19, scope: !1096, atomGroup: 70, atomRank: 2)
!1372 = !DILocation(line: 544, column: 19, scope: !1096, atomGroup: 70, atomRank: 1)
!1373 = !DILocation(line: 545, column: 28, scope: !1096)
!1374 = !DILocation(line: 545, column: 13, scope: !1096)
!1375 = !DILocation(line: 545, column: 19, scope: !1096)
!1376 = !DILocation(line: 545, column: 19, scope: !1096, atomGroup: 71, atomRank: 2)
!1377 = !DILocation(line: 545, column: 19, scope: !1096, atomGroup: 71, atomRank: 1)
!1378 = !DILocation(line: 546, column: 28, scope: !1096)
!1379 = !DILocation(line: 546, column: 19, scope: !1096)
!1380 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 72, atomRank: 2)
!1381 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 72, atomRank: 1)
!1382 = !DILocation(line: 547, column: 28, scope: !1096)
!1383 = !DILocation(line: 547, column: 19, scope: !1096)
!1384 = !DILocation(line: 547, column: 19, scope: !1096, atomGroup: 73, atomRank: 2)
!1385 = !DILocation(line: 548, column: 19, scope: !1096, atomGroup: 74, atomRank: 2)
!1386 = !DILocation(line: 548, column: 19, scope: !1096, atomGroup: 74, atomRank: 1)
!1387 = !DILocation(line: 549, column: 28, scope: !1096)
!1388 = !DILocation(line: 549, column: 13, scope: !1096)
!1389 = !DILocation(line: 549, column: 19, scope: !1096)
!1390 = !DILocation(line: 549, column: 19, scope: !1096, atomGroup: 75, atomRank: 2)
!1391 = !DILocation(line: 549, column: 19, scope: !1096, atomGroup: 75, atomRank: 1)
!1392 = !DILocation(line: 550, column: 28, scope: !1096)
!1393 = !DILocation(line: 550, column: 19, scope: !1096)
!1394 = !DILocation(line: 550, column: 19, scope: !1096, atomGroup: 76, atomRank: 2)
!1395 = !DILocation(line: 550, column: 19, scope: !1096, atomGroup: 76, atomRank: 1)
!1396 = !DILocation(line: 551, column: 28, scope: !1096)
!1397 = !DILocation(line: 551, column: 19, scope: !1096)
!1398 = !DILocation(line: 551, column: 19, scope: !1096, atomGroup: 77, atomRank: 2)
!1399 = !DILocation(line: 552, column: 19, scope: !1096, atomGroup: 78, atomRank: 2)
!1400 = !DILocation(line: 552, column: 19, scope: !1096, atomGroup: 78, atomRank: 1)
!1401 = !DILocation(line: 553, column: 17, scope: !1096)
!1402 = !DILocation(line: 553, column: 28, scope: !1096)
!1403 = !DILocation(line: 553, column: 19, scope: !1096)
!1404 = !DILocation(line: 553, column: 39, scope: !1096)
!1405 = !DILocation(line: 553, column: 30, scope: !1096)
!1406 = !DILocation(line: 553, column: 50, scope: !1096)
!1407 = !DILocation(line: 553, column: 41, scope: !1096)
!1408 = !DILocation(line: 553, column: 53, scope: !1096, atomGroup: 79, atomRank: 2)
!1409 = !DILocation(line: 554, column: 8, scope: !1096)
!1410 = !DILocation(line: 554, column: 13, scope: !1096, atomGroup: 80, atomRank: 1)
!1411 = !DILocation(line: 555, column: 11, scope: !1412, atomGroup: 81, atomRank: 2)
!1412 = distinct !DILexicalBlock(scope: !1096, file: !67, line: 555, column: 9)
!1413 = !DILocation(line: 555, column: 11, scope: !1412, atomGroup: 81, atomRank: 1)
!1414 = !DILocation(line: 556, column: 14, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1412, file: !67, line: 555, column: 16)
!1416 = !DILocation(line: 557, column: 5, scope: !1415)
!1417 = !DILocation(line: 557, column: 18, scope: !1418, atomGroup: 83, atomRank: 2)
!1418 = distinct !DILexicalBlock(scope: !1412, file: !67, line: 557, column: 16)
!1419 = !DILocation(line: 0, scope: !1418)
!1420 = !DILocation(line: 557, column: 18, scope: !1418, atomGroup: 83, atomRank: 1)
!1421 = !DILocation(line: 558, column: 14, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1418, file: !67, line: 557, column: 29)
!1423 = !DILocation(line: 559, column: 5, scope: !1422)
!1424 = !DILocation(line: 560, column: 14, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1418, file: !67, line: 559, column: 12)
!1426 = !DILocation(line: 0, scope: !1412)
!1427 = !DILocation(line: 562, column: 8, scope: !1096)
!1428 = !DILocation(line: 562, column: 14, scope: !1096)
!1429 = !DILocation(line: 562, column: 19, scope: !1096, atomGroup: 86, atomRank: 1)
!1430 = !DILocation(line: 563, column: 13, scope: !1096, atomGroup: 87, atomRank: 1)
!1431 = !DILocation(line: 564, column: 1, scope: !1096)
!1432 = !DILocation(line: 564, column: 1, scope: !1096, atomGroup: 88, atomRank: 1)
!1433 = !DISubprogram(name: "EftBurst_IsBusy", scope: !67, file: !67, line: 85, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1434 = !DISubprogram(name: "Mtx_MulVec4", scope: !67, file: !67, line: 52, type: !1435, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1435 = !DISubroutineType(types: !1436)
!1436 = !{null, !525, !923, !525}
!1437 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !67, file: !67, line: 54, type: !1438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1438 = !DISubroutineType(types: !1439)
!1439 = !{null, !1072, !525, !525, !525, !119}
!1440 = distinct !DISubprogram(name: "EftGndDust_DrawPiece", scope: !67, file: !67, line: 572, type: !1441, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1443, keyInstructions: true)
!1441 = !DISubroutineType(types: !1442)
!1442 = !{null, !525, !525, !525, !119, !28, !119, !3, !3, !3}
!1443 = !{!1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1452, !1453}
!1444 = !DILocalVariable(name: "pos", arg: 1, scope: !1440, file: !67, line: 572, type: !525)
!1445 = !DILocalVariable(name: "color", arg: 2, scope: !1440, file: !67, line: 572, type: !525)
!1446 = !DILocalVariable(name: "dir", arg: 3, scope: !1440, file: !67, line: 572, type: !525)
!1447 = !DILocalVariable(name: "layer", arg: 4, scope: !1440, file: !67, line: 572, type: !119)
!1448 = !DILocalVariable(name: "tex0", arg: 5, scope: !1440, file: !67, line: 572, type: !28)
!1449 = !DILocalVariable(name: "along", arg: 6, scope: !1440, file: !67, line: 572, type: !119)
!1450 = !DILocalVariable(name: "w", arg: 7, scope: !1440, file: !67, line: 572, type: !3)
!1451 = !DILocalVariable(name: "h", arg: 8, scope: !1440, file: !67, line: 572, type: !3)
!1452 = !DILocalVariable(name: "rot", arg: 9, scope: !1440, file: !67, line: 572, type: !3)
!1453 = !DILocalVariable(name: "m", scope: !1440, file: !67, line: 573, type: !924)
!1454 = distinct !DIAssignID()
!1455 = !DILocation(line: 0, scope: !1440)
!1456 = !DILocation(line: 573, column: 5, scope: !1440)
!1457 = !DILocation(line: 575, column: 15, scope: !1458, atomGroup: 1, atomRank: 2)
!1458 = distinct !DILexicalBlock(scope: !1440, file: !67, line: 575, column: 9)
!1459 = !DILocation(line: 575, column: 15, scope: !1458, atomGroup: 1, atomRank: 1)
!1460 = !DILocation(line: 576, column: 9, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1458, file: !67, line: 575, column: 21)
!1462 = !DILocation(line: 577, column: 126, scope: !1461)
!1463 = !DILocation(line: 577, column: 9, scope: !1461)
!1464 = !DILocation(line: 578, column: 5, scope: !1461)
!1465 = !DILocation(line: 579, column: 9, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1458, file: !67, line: 578, column: 12)
!1467 = !DILocation(line: 581, column: 1, scope: !1440)
!1468 = !DILocation(line: 581, column: 1, scope: !1440, atomGroup: 2, atomRank: 1)
!1469 = !DISubprogram(name: "EftGfx_DrawSprite", scope: !67, file: !67, line: 86, type: !1470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1470 = !DISubroutineType(types: !1471)
!1471 = !{null, !525, !525, !3, !3, !3, !3, !3, !3, !3, !119, !119, !28}
!1472 = distinct !DISubprogram(name: "EftDelaySe_Start", scope: !67, file: !67, line: 597, type: !1473, scopeLine: 597, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1481, keyInstructions: true)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{null, !119, !1475, !119}
!1475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1476, size: 64)
!1476 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDelaySeDef", file: !17, line: 176, baseType: !1477)
!1477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDelaySeDef", file: !17, line: 173, size: 64, elements: !1478)
!1478 = !{!1479, !1480}
!1479 = !DIDerivedType(tag: DW_TAG_member, name: "seId", scope: !1477, file: !17, line: 174, baseType: !119, size: 32)
!1480 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !1477, file: !17, line: 175, baseType: !119, size: 32, offset: 32)
!1481 = !{!1482, !1483, !1484, !1485, !1495}
!1482 = !DILocalVariable(name: "objId", arg: 1, scope: !1472, file: !67, line: 597, type: !119)
!1483 = !DILocalVariable(name: "def", arg: 2, scope: !1472, file: !67, line: 597, type: !1475)
!1484 = !DILocalVariable(name: "count", arg: 3, scope: !1472, file: !67, line: 597, type: !119)
!1485 = !DILocalVariable(name: "arg", scope: !1472, file: !67, line: 598, type: !1486)
!1486 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDelaySeArg", file: !67, line: 594, baseType: !1487)
!1487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDelaySeArg", file: !67, line: 588, size: 128, elements: !1488)
!1488 = !{!1489, !1490}
!1489 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1487, file: !67, line: 589, baseType: !119, size: 32)
!1490 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !1487, file: !67, line: 593, baseType: !1491, size: 96, offset: 32)
!1491 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1487, file: !67, line: 590, size: 96, elements: !1492)
!1492 = !{!1493, !1494}
!1493 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !1491, file: !67, line: 591, baseType: !1476, size: 64)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1491, file: !67, line: 592, baseType: !119, size: 32, offset: 64)
!1495 = !DILocalVariable(name: "i", scope: !1472, file: !67, line: 599, type: !119)
!1496 = distinct !DIAssignID()
!1497 = !DILocation(line: 0, scope: !1472)
!1498 = !DILocation(line: 598, column: 5, scope: !1472)
!1499 = !DILocation(line: 601, column: 19, scope: !1500, atomGroup: 158, atomRank: 1)
!1500 = distinct !DILexicalBlock(scope: !1472, file: !67, line: 601, column: 5)
!1501 = !DILocation(line: 601, column: 5, scope: !1472, atomGroup: 159, atomRank: 1)
!1502 = !DILocation(line: 601, column: 19, scope: !1500, atomGroup: 2, atomRank: 1)
!1503 = !DILocation(line: 602, column: 9, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1500, file: !67, line: 601, column: 33)
!1505 = !DILocation(line: 603, column: 19, scope: !1504, atomGroup: 4, atomRank: 1)
!1506 = distinct !DIAssignID()
!1507 = !DILocation(line: 604, column: 21, scope: !1504)
!1508 = !DILocation(line: 604, column: 21, scope: !1504, atomGroup: 5, atomRank: 1)
!1509 = distinct !DIAssignID()
!1510 = !DILocation(line: 605, column: 29, scope: !1504)
!1511 = !DILocation(line: 605, column: 42, scope: !1504)
!1512 = !DILocation(line: 605, column: 9, scope: !1504)
!1513 = !DILocation(line: 601, column: 29, scope: !1500, atomGroup: 6, atomRank: 2)
!1514 = !DILocation(line: 601, column: 5, scope: !1472, atomGroup: 3, atomRank: 1)
!1515 = distinct !{!1515, !1516, !1517}
!1516 = !DILocation(line: 601, column: 5, scope: !1472)
!1517 = !DILocation(line: 606, column: 5, scope: !1472)
!1518 = !DILocation(line: 607, column: 1, scope: !1472)
!1519 = !DILocation(line: 607, column: 1, scope: !1472, atomGroup: 8, atomRank: 1)
!1520 = !DISubprogram(name: "memset", scope: !67, file: !67, line: 37, type: !1521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{!249, !249, !119, !21}
!1523 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !67, file: !67, line: 62, type: !1524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1524 = !DISubroutineType(types: !1525)
!1525 = !{!1526, !249, !249, !249}
!1526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1527, size: 64)
!1527 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaTask", file: !17, line: 50, baseType: !1528)
!1528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaTask", file: !17, line: 42, size: 480, elements: !1529)
!1529 = !{!1530, !1531, !1532, !1533, !1537, !1539, !1543}
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1528, file: !17, line: 43, baseType: !42, size: 8)
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !1528, file: !17, line: 44, baseType: !42, size: 8, offset: 8)
!1532 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1528, file: !17, line: 45, baseType: !355, size: 16, offset: 16)
!1533 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1528, file: !17, line: 46, baseType: !1534, size: 288, offset: 32)
!1534 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 288, elements: !1535)
!1535 = !{!1536}
!1536 = !DISubrange(count: 36)
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !1528, file: !17, line: 47, baseType: !1538, size: 32, offset: 320)
!1538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!1539 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !1528, file: !17, line: 48, baseType: !1540, size: 96, offset: 352)
!1540 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 96, elements: !1541)
!1541 = !{!1542}
!1542 = !DISubrange(count: 12)
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1528, file: !17, line: 49, baseType: !24, size: 32, offset: 448)
!1544 = distinct !DISubprogram(name: "EftDelaySeMgr_Init", scope: !67, file: !67, line: 610, type: !1545, scopeLine: 610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1547, keyInstructions: true)
!1545 = !DISubroutineType(types: !1546)
!1546 = !{null, !1526}
!1547 = !{!1548, !1549, !1551}
!1548 = !DILocalVariable(name: "task", arg: 1, scope: !1544, file: !67, line: 610, type: !1526)
!1549 = !DILocalVariable(name: "__r2l13", scope: !1550, file: !67, line: 611, type: !29)
!1550 = distinct !DILexicalBlock(scope: !1544, file: !67, line: 611, column: 20)
!1551 = !DILocalVariable(name: "__r2l14", scope: !1550, file: !67, line: 611, type: !119)
!1552 = !DILocation(line: 0, scope: !1544)
!1553 = !DILocation(line: 0, scope: !1550)
!1554 = !DILocation(line: 611, column: 92, scope: !1550, atomGroup: 3, atomRank: 2)
!1555 = !DILocation(line: 611, column: 115, scope: !1550, atomGroup: 1, atomRank: 2)
!1556 = !DILocation(line: 611, column: 19, scope: !1544, atomGroup: 1, atomRank: 2)
!1557 = !DILocation(line: 611, column: 17, scope: !1544, atomGroup: 1, atomRank: 1)
!1558 = !DILocation(line: 612, column: 23, scope: !1544, atomGroup: 4, atomRank: 1)
!1559 = !DILocation(line: 613, column: 25, scope: !1544, atomGroup: 5, atomRank: 3)
!1560 = !DILocation(line: 613, column: 25, scope: !1544, atomGroup: 5, atomRank: 2)
!1561 = !DILocation(line: 613, column: 5, scope: !1544)
!1562 = !DILocation(line: 613, column: 23, scope: !1544, atomGroup: 5, atomRank: 1)
!1563 = !DILocation(line: 614, column: 1, scope: !1544, atomGroup: 6, atomRank: 1)
!1564 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !67, file: !67, line: 58, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1565 = !DISubprogram(name: "BtlPool_Alloc", scope: !67, file: !67, line: 59, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1566 = !DISubroutineType(types: !1567)
!1567 = !{!249, !119, !119}
!1568 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !67, file: !67, line: 61, type: !1569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1569 = !DISubroutineType(types: !1570)
!1570 = !{!249, !1526, !119, !119}
!1571 = distinct !DISubprogram(name: "EftDelaySeMgr_Term", scope: !67, file: !67, line: 617, type: !1572, scopeLine: 617, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1574, keyInstructions: true)
!1572 = !DISubroutineType(types: !1573)
!1573 = !{null}
!1574 = !{!1575, !1584}
!1575 = !DILocalVariable(name: "__r2l15", scope: !1576, file: !67, line: 619, type: !1579)
!1576 = distinct !DILexicalBlock(scope: !1577, file: !67, line: 619, column: 10)
!1577 = distinct !DILexicalBlock(scope: !1578, file: !67, line: 618, column: 27)
!1578 = distinct !DILexicalBlock(scope: !1571, file: !67, line: 618, column: 9)
!1579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1580, size: 32)
!1580 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDelaySeMgr", file: !17, line: 187, baseType: !1581)
!1581 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDelaySeMgr", file: !17, line: 185, size: 32, elements: !1582)
!1582 = !{!1583}
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1581, file: !17, line: 186, baseType: !24, size: 32)
!1584 = !DILocalVariable(name: "__r2l16", scope: !1576, file: !67, line: 619, type: !119)
!1585 = !DILocation(line: 618, column: 9, scope: !1578)
!1586 = !DILocation(line: 618, column: 21, scope: !1578, atomGroup: 1, atomRank: 2)
!1587 = !DILocation(line: 618, column: 21, scope: !1578, atomGroup: 1, atomRank: 1)
!1588 = !DILocation(line: 0, scope: !1576)
!1589 = !DILocation(line: 619, column: 72, scope: !1576, atomGroup: 3, atomRank: 2)
!1590 = !DILocation(line: 619, column: 117, scope: !1576)
!1591 = !DILocation(line: 619, column: 95, scope: !1576)
!1592 = !DILocation(line: 620, column: 21, scope: !1577, atomGroup: 4, atomRank: 1)
!1593 = !DILocation(line: 621, column: 5, scope: !1577)
!1594 = !DILocation(line: 622, column: 1, scope: !1571, atomGroup: 5, atomRank: 1)
!1595 = !DISubprogram(name: "BtlPool_Free", scope: !67, file: !67, line: 60, type: !1596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1596 = !DISubroutineType(types: !1597)
!1597 = !{null, !119, !249}
!1598 = distinct !DISubprogram(name: "EftDelaySeMgr_Update", scope: !67, file: !67, line: 625, type: !1572, scopeLine: 625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1599 = !DILocation(line: 626, column: 1, scope: !1598, atomGroup: 1, atomRank: 1)
!1600 = distinct !DISubprogram(name: "EftDelaySe_Init", scope: !67, file: !67, line: 629, type: !1601, scopeLine: 629, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1610, keyInstructions: true)
!1601 = !DISubroutineType(types: !1602)
!1602 = !{null, !1526, !1603}
!1603 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1604, size: 64)
!1604 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftDelaySe", file: !17, line: 183, baseType: !1605)
!1605 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftDelaySe", file: !17, line: 179, size: 96, elements: !1606)
!1606 = !{!1607, !1608, !1609}
!1607 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1605, file: !17, line: 180, baseType: !119, size: 32)
!1608 = !DIDerivedType(tag: DW_TAG_member, name: "seId", scope: !1605, file: !17, line: 181, baseType: !119, size: 32, offset: 32)
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !1605, file: !17, line: 182, baseType: !119, size: 32, offset: 64)
!1610 = !{!1611, !1612, !1613}
!1611 = !DILocalVariable(name: "task", arg: 1, scope: !1600, file: !67, line: 629, type: !1526)
!1612 = !DILocalVariable(name: "arg", arg: 2, scope: !1600, file: !67, line: 629, type: !1603)
!1613 = !DILocalVariable(name: "w", scope: !1600, file: !67, line: 630, type: !1614)
!1614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1604, size: 32)
!1615 = !DILocation(line: 0, scope: !1600)
!1616 = !DILocation(line: 630, column: 43, scope: !1600)
!1617 = !DILocation(line: 630, column: 43, scope: !1600, atomGroup: 1, atomRank: 2)
!1618 = !DILocation(line: 632, column: 12, scope: !1600)
!1619 = !DILocation(line: 632, column: 5, scope: !1600)
!1620 = !DILocation(line: 633, column: 10, scope: !1600, atomGroup: 2, atomRank: 1)
!1621 = !DILocation(line: 634, column: 1, scope: !1600, atomGroup: 3, atomRank: 1)
!1622 = distinct !DISubprogram(name: "EftDelaySe_Term", scope: !67, file: !67, line: 637, type: !1572, scopeLine: 637, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1623 = !DILocation(line: 638, column: 1, scope: !1622, atomGroup: 1, atomRank: 1)
!1624 = distinct !DISubprogram(name: "EftDelaySe_Update", scope: !67, file: !67, line: 641, type: !1545, scopeLine: 641, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1625, keyInstructions: true)
!1625 = !{!1626, !1627}
!1626 = !DILocalVariable(name: "task", arg: 1, scope: !1624, file: !67, line: 641, type: !1526)
!1627 = !DILocalVariable(name: "w", scope: !1624, file: !67, line: 642, type: !1614)
!1628 = !DILocation(line: 0, scope: !1624)
!1629 = !DILocation(line: 642, column: 43, scope: !1624)
!1630 = !DILocation(line: 642, column: 43, scope: !1624, atomGroup: 1, atomRank: 2)
!1631 = !DILocation(line: 644, column: 36, scope: !1632)
!1632 = distinct !DILexicalBlock(scope: !1624, file: !67, line: 644, column: 9)
!1633 = !DILocation(line: 644, column: 10, scope: !1632)
!1634 = !DILocation(line: 644, column: 10, scope: !1632, atomGroup: 2, atomRank: 2)
!1635 = !DILocation(line: 644, column: 9, scope: !1632, atomGroup: 2, atomRank: 1)
!1636 = !DILocation(line: 645, column: 18, scope: !1637)
!1637 = distinct !DILexicalBlock(scope: !1638, file: !67, line: 645, column: 13)
!1638 = distinct !DILexicalBlock(scope: !1632, file: !67, line: 644, column: 44)
!1639 = !DILocation(line: 645, column: 13, scope: !1637)
!1640 = !DILocation(line: 645, column: 13, scope: !1637, atomGroup: 3, atomRank: 2)
!1641 = !DILocation(line: 645, column: 13, scope: !1637, atomGroup: 3, atomRank: 1)
!1642 = !DILocation(line: 645, column: 24, scope: !1637, atomGroup: 4, atomRank: 2)
!1643 = !DILocation(line: 645, column: 24, scope: !1637, atomGroup: 4, atomRank: 1)
!1644 = !DILocation(line: 646, column: 32, scope: !1645)
!1645 = distinct !DILexicalBlock(scope: !1637, file: !67, line: 645, column: 30)
!1646 = !DILocation(line: 646, column: 13, scope: !1645)
!1647 = !DILocation(line: 647, column: 13, scope: !1645)
!1648 = !DILocation(line: 648, column: 9, scope: !1645)
!1649 = !DILocation(line: 650, column: 1, scope: !1624, atomGroup: 5, atomRank: 1)
!1650 = !DISubprogram(name: "BtlScene_IsCharStopped", scope: !67, file: !67, line: 64, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubroutineType(types: !1652)
!1652 = !{!119, !119}
!1653 = !DISubprogram(name: "Snd_PlaySeEx", scope: !67, file: !67, line: 74, type: !1654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1654 = !DISubroutineType(types: !1655)
!1655 = !{!119, !21, !119, !119, !119, !119}
!1656 = !DISubprogram(name: "BtlTask_SetDead", scope: !67, file: !67, line: 100, type: !1545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1657 = distinct !DISubprogram(name: "EftDelaySe_Reset", scope: !67, file: !67, line: 653, type: !1545, scopeLine: 653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1658, keyInstructions: true)
!1658 = !{!1659}
!1659 = !DILocalVariable(name: "task", arg: 1, scope: !1657, file: !67, line: 653, type: !1526)
!1660 = !DILocation(line: 0, scope: !1657)
!1661 = !DILocation(line: 654, column: 5, scope: !1657)
!1662 = !DILocation(line: 655, column: 1, scope: !1657, atomGroup: 1, atomRank: 1)
!1663 = distinct !DISubprogram(name: "EftCharSlotMgr_Init", scope: !67, file: !67, line: 660, type: !1572, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1664, keyInstructions: true)
!1664 = !{!1665, !1667}
!1665 = !DILocalVariable(name: "__r2l17", scope: !1666, file: !67, line: 661, type: !29)
!1666 = distinct !DILexicalBlock(scope: !1663, file: !67, line: 661, column: 21)
!1667 = !DILocalVariable(name: "__r2l18", scope: !1666, file: !67, line: 661, type: !119)
!1668 = !DILocation(line: 0, scope: !1666)
!1669 = !DILocation(line: 661, column: 92, scope: !1666, atomGroup: 3, atomRank: 2)
!1670 = !DILocation(line: 661, column: 115, scope: !1666, atomGroup: 1, atomRank: 2)
!1671 = !DILocation(line: 661, column: 20, scope: !1663, atomGroup: 1, atomRank: 2)
!1672 = !DILocation(line: 661, column: 18, scope: !1663, atomGroup: 1, atomRank: 1)
!1673 = !DILocation(line: 662, column: 5, scope: !1663)
!1674 = !DILocation(line: 663, column: 1, scope: !1663, atomGroup: 4, atomRank: 1)
!1675 = distinct !DISubprogram(name: "EftCharSlotMgr_Term", scope: !67, file: !67, line: 666, type: !1572, scopeLine: 666, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1676, keyInstructions: true)
!1676 = !{!1677, !1694}
!1677 = !DILocalVariable(name: "__r2l19", scope: !1678, file: !67, line: 667, type: !1679)
!1678 = distinct !DILexicalBlock(scope: !1675, file: !67, line: 667, column: 6)
!1679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1680, size: 32)
!1680 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharSlots", file: !17, line: 215, baseType: !1681)
!1681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharSlots", file: !17, line: 197, size: 3840, elements: !1682)
!1682 = !{!1683, !1690, !1691, !1692, !1693}
!1683 = !DIDerivedType(tag: DW_TAG_member, name: "kind0", scope: !1681, file: !17, line: 203, baseType: !1684, size: 768)
!1684 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1685, size: 768, elements: !1541)
!1685 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftCharSlot", file: !17, line: 194, baseType: !1686)
!1686 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftCharSlot", file: !17, line: 191, size: 64, elements: !1687)
!1687 = !{!1688, !1689}
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !1686, file: !17, line: 192, baseType: !24, size: 32)
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "on", scope: !1686, file: !17, line: 193, baseType: !119, size: 32, offset: 32)
!1690 = !DIDerivedType(tag: DW_TAG_member, name: "kind1", scope: !1681, file: !17, line: 204, baseType: !1684, size: 768, offset: 768)
!1691 = !DIDerivedType(tag: DW_TAG_member, name: "kind2", scope: !1681, file: !17, line: 205, baseType: !1684, size: 768, offset: 1536)
!1692 = !DIDerivedType(tag: DW_TAG_member, name: "kind3", scope: !1681, file: !17, line: 206, baseType: !1684, size: 768, offset: 2304)
!1693 = !DIDerivedType(tag: DW_TAG_member, name: "absorb", scope: !1681, file: !17, line: 207, baseType: !1684, size: 768, offset: 3072)
!1694 = !DILocalVariable(name: "__r2l20", scope: !1678, file: !67, line: 667, type: !119)
!1695 = !DILocation(line: 667, column: 31, scope: !1678, atomGroup: 1, atomRank: 2)
!1696 = !DILocation(line: 0, scope: !1678)
!1697 = !DILocation(line: 667, column: 69, scope: !1678, atomGroup: 2, atomRank: 2)
!1698 = !DILocation(line: 667, column: 114, scope: !1678)
!1699 = !DILocation(line: 667, column: 92, scope: !1678)
!1700 = !DILocation(line: 668, column: 18, scope: !1675, atomGroup: 3, atomRank: 1)
!1701 = !DILocation(line: 669, column: 1, scope: !1675, atomGroup: 4, atomRank: 1)
!1702 = distinct !DISubprogram(name: "EftCharSlotMgr_Update", scope: !67, file: !67, line: 672, type: !1572, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1703 = !DILocation(line: 673, column: 1, scope: !1702, atomGroup: 1, atomRank: 1)
!1704 = distinct !DISubprogram(name: "EftCharSlotMgr_Reset", scope: !67, file: !67, line: 676, type: !1572, scopeLine: 676, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1705 = !DILocation(line: 677, column: 1, scope: !1704, atomGroup: 1, atomRank: 1)
!1706 = distinct !DISubprogram(name: "EftCharSlot_Set0", scope: !67, file: !67, line: 680, type: !1596, scopeLine: 680, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1707, keyInstructions: true)
!1707 = !{!1708, !1709, !1710}
!1708 = !DILocalVariable(name: "objId", arg: 1, scope: !1706, file: !67, line: 680, type: !119)
!1709 = !DILocalVariable(name: "task", arg: 2, scope: !1706, file: !67, line: 680, type: !249)
!1710 = !DILocalVariable(name: "s", scope: !1706, file: !67, line: 681, type: !1711)
!1711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1685, size: 32)
!1712 = !DILocation(line: 0, scope: !1706)
!1713 = !DILocation(line: 683, column: 14, scope: !1714, atomGroup: 2, atomRank: 2)
!1714 = distinct !DILexicalBlock(scope: !1706, file: !67, line: 683, column: 9)
!1715 = !DILocation(line: 683, column: 14, scope: !1714, atomGroup: 2, atomRank: 1)
!1716 = !DILocation(line: 681, column: 39, scope: !1706)
!1717 = !DILocation(line: 681, column: 39, scope: !1706, atomGroup: 1, atomRank: 2)
!1718 = !DILocation(line: 684, column: 19, scope: !1719, atomGroup: 3, atomRank: 2)
!1719 = distinct !DILexicalBlock(scope: !1714, file: !67, line: 683, column: 20)
!1720 = !DILocation(line: 684, column: 17, scope: !1719, atomGroup: 3, atomRank: 1)
!1721 = !DILocation(line: 685, column: 12, scope: !1719)
!1722 = !DILocation(line: 685, column: 15, scope: !1719, atomGroup: 4, atomRank: 1)
!1723 = !DILocation(line: 686, column: 5, scope: !1719)
!1724 = !DILocation(line: 687, column: 1, scope: !1706, atomGroup: 5, atomRank: 1)
!1725 = distinct !DISubprogram(name: "EftCharSlot_Clear0", scope: !67, file: !67, line: 690, type: !1726, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1728, keyInstructions: true)
!1726 = !DISubroutineType(types: !1727)
!1727 = !{null, !119}
!1728 = !{!1729, !1730}
!1729 = !DILocalVariable(name: "objId", arg: 1, scope: !1725, file: !67, line: 690, type: !119)
!1730 = !DILocalVariable(name: "s", scope: !1725, file: !67, line: 691, type: !1711)
!1731 = !DILocation(line: 0, scope: !1725)
!1732 = !DILocation(line: 691, column: 39, scope: !1725)
!1733 = !DILocation(line: 691, column: 39, scope: !1725, atomGroup: 1, atomRank: 2)
!1734 = !DILocation(line: 693, column: 13, scope: !1725, atomGroup: 2, atomRank: 1)
!1735 = !DILocation(line: 694, column: 8, scope: !1725)
!1736 = !DILocation(line: 694, column: 11, scope: !1725, atomGroup: 3, atomRank: 1)
!1737 = !DILocation(line: 695, column: 1, scope: !1725, atomGroup: 4, atomRank: 1)
!1738 = distinct !DISubprogram(name: "EftCharSlot_Get0", scope: !67, file: !67, line: 698, type: !1739, scopeLine: 698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1741, keyInstructions: true)
!1739 = !DISubroutineType(types: !1740)
!1740 = !{!249, !119}
!1741 = !{!1742}
!1742 = !DILocalVariable(name: "objId", arg: 1, scope: !1738, file: !67, line: 698, type: !119)
!1743 = !DILocation(line: 0, scope: !1738)
!1744 = !DILocation(line: 699, column: 12, scope: !1738)
!1745 = !DILocation(line: 699, column: 39, scope: !1738, atomGroup: 1, atomRank: 3)
!1746 = !DILocation(line: 699, column: 12, scope: !1738, atomGroup: 1, atomRank: 2)
!1747 = !DILocation(line: 699, column: 5, scope: !1738, atomGroup: 1, atomRank: 1)
!1748 = distinct !DISubprogram(name: "EftCharSlot_Set1", scope: !67, file: !67, line: 703, type: !1596, scopeLine: 703, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1749, keyInstructions: true)
!1749 = !{!1750, !1751, !1752}
!1750 = !DILocalVariable(name: "objId", arg: 1, scope: !1748, file: !67, line: 703, type: !119)
!1751 = !DILocalVariable(name: "task", arg: 2, scope: !1748, file: !67, line: 703, type: !249)
!1752 = !DILocalVariable(name: "s", scope: !1748, file: !67, line: 704, type: !1711)
!1753 = !DILocation(line: 0, scope: !1748)
!1754 = !DILocation(line: 706, column: 14, scope: !1755, atomGroup: 2, atomRank: 2)
!1755 = distinct !DILexicalBlock(scope: !1748, file: !67, line: 706, column: 9)
!1756 = !DILocation(line: 706, column: 14, scope: !1755, atomGroup: 2, atomRank: 1)
!1757 = !DILocation(line: 704, column: 39, scope: !1748)
!1758 = !DILocation(line: 704, column: 53, scope: !1748)
!1759 = !DILocation(line: 704, column: 39, scope: !1748, atomGroup: 1, atomRank: 2)
!1760 = !DILocation(line: 707, column: 19, scope: !1761, atomGroup: 3, atomRank: 2)
!1761 = distinct !DILexicalBlock(scope: !1755, file: !67, line: 706, column: 20)
!1762 = !DILocation(line: 707, column: 17, scope: !1761, atomGroup: 3, atomRank: 1)
!1763 = !DILocation(line: 708, column: 12, scope: !1761)
!1764 = !DILocation(line: 708, column: 15, scope: !1761, atomGroup: 4, atomRank: 1)
!1765 = !DILocation(line: 709, column: 5, scope: !1761)
!1766 = !DILocation(line: 710, column: 1, scope: !1748, atomGroup: 5, atomRank: 1)
!1767 = distinct !DISubprogram(name: "EftCharSlot_Clear1", scope: !67, file: !67, line: 713, type: !1726, scopeLine: 713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1768, keyInstructions: true)
!1768 = !{!1769, !1770}
!1769 = !DILocalVariable(name: "objId", arg: 1, scope: !1767, file: !67, line: 713, type: !119)
!1770 = !DILocalVariable(name: "s", scope: !1767, file: !67, line: 714, type: !1711)
!1771 = !DILocation(line: 0, scope: !1767)
!1772 = !DILocation(line: 714, column: 39, scope: !1767)
!1773 = !DILocation(line: 714, column: 53, scope: !1767)
!1774 = !DILocation(line: 714, column: 39, scope: !1767, atomGroup: 1, atomRank: 2)
!1775 = !DILocation(line: 716, column: 13, scope: !1767, atomGroup: 2, atomRank: 1)
!1776 = !DILocation(line: 717, column: 8, scope: !1767)
!1777 = !DILocation(line: 717, column: 11, scope: !1767, atomGroup: 3, atomRank: 1)
!1778 = !DILocation(line: 718, column: 1, scope: !1767, atomGroup: 4, atomRank: 1)
!1779 = distinct !DISubprogram(name: "EftCharSlot_Get1", scope: !67, file: !67, line: 721, type: !1739, scopeLine: 721, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1780, keyInstructions: true)
!1780 = !{!1781, !1782}
!1781 = !DILocalVariable(name: "objId", arg: 1, scope: !1779, file: !67, line: 721, type: !119)
!1782 = !DILocalVariable(name: "s", scope: !1779, file: !67, line: 722, type: !1711)
!1783 = !DILocation(line: 0, scope: !1779)
!1784 = !DILocation(line: 722, column: 39, scope: !1779)
!1785 = !DILocation(line: 722, column: 53, scope: !1779)
!1786 = !DILocation(line: 722, column: 39, scope: !1779, atomGroup: 1, atomRank: 2)
!1787 = !DILocation(line: 724, column: 15, scope: !1779, atomGroup: 3, atomRank: 3)
!1788 = !DILocation(line: 724, column: 12, scope: !1779, atomGroup: 3, atomRank: 2)
!1789 = !DILocation(line: 724, column: 5, scope: !1779, atomGroup: 3, atomRank: 1)
!1790 = distinct !DISubprogram(name: "EftCharSlot_Set2", scope: !67, file: !67, line: 728, type: !1596, scopeLine: 728, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1791, keyInstructions: true)
!1791 = !{!1792, !1793, !1794}
!1792 = !DILocalVariable(name: "objId", arg: 1, scope: !1790, file: !67, line: 728, type: !119)
!1793 = !DILocalVariable(name: "task", arg: 2, scope: !1790, file: !67, line: 728, type: !249)
!1794 = !DILocalVariable(name: "s", scope: !1790, file: !67, line: 729, type: !1711)
!1795 = !DILocation(line: 0, scope: !1790)
!1796 = !DILocation(line: 731, column: 14, scope: !1797, atomGroup: 2, atomRank: 2)
!1797 = distinct !DILexicalBlock(scope: !1790, file: !67, line: 731, column: 9)
!1798 = !DILocation(line: 731, column: 14, scope: !1797, atomGroup: 2, atomRank: 1)
!1799 = !DILocation(line: 729, column: 39, scope: !1790)
!1800 = !DILocation(line: 729, column: 53, scope: !1790)
!1801 = !DILocation(line: 729, column: 39, scope: !1790, atomGroup: 1, atomRank: 2)
!1802 = !DILocation(line: 732, column: 19, scope: !1803, atomGroup: 3, atomRank: 2)
!1803 = distinct !DILexicalBlock(scope: !1797, file: !67, line: 731, column: 20)
!1804 = !DILocation(line: 732, column: 17, scope: !1803, atomGroup: 3, atomRank: 1)
!1805 = !DILocation(line: 733, column: 12, scope: !1803)
!1806 = !DILocation(line: 733, column: 15, scope: !1803, atomGroup: 4, atomRank: 1)
!1807 = !DILocation(line: 734, column: 5, scope: !1803)
!1808 = !DILocation(line: 735, column: 1, scope: !1790, atomGroup: 5, atomRank: 1)
!1809 = distinct !DISubprogram(name: "EftCharSlot_Clear2", scope: !67, file: !67, line: 738, type: !1726, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1810, keyInstructions: true)
!1810 = !{!1811, !1812}
!1811 = !DILocalVariable(name: "objId", arg: 1, scope: !1809, file: !67, line: 738, type: !119)
!1812 = !DILocalVariable(name: "s", scope: !1809, file: !67, line: 739, type: !1711)
!1813 = !DILocation(line: 0, scope: !1809)
!1814 = !DILocation(line: 739, column: 39, scope: !1809)
!1815 = !DILocation(line: 739, column: 53, scope: !1809)
!1816 = !DILocation(line: 739, column: 39, scope: !1809, atomGroup: 1, atomRank: 2)
!1817 = !DILocation(line: 741, column: 13, scope: !1809, atomGroup: 2, atomRank: 1)
!1818 = !DILocation(line: 742, column: 8, scope: !1809)
!1819 = !DILocation(line: 742, column: 11, scope: !1809, atomGroup: 3, atomRank: 1)
!1820 = !DILocation(line: 743, column: 1, scope: !1809, atomGroup: 4, atomRank: 1)
!1821 = distinct !DISubprogram(name: "EftCharSlot_Get2", scope: !67, file: !67, line: 746, type: !1739, scopeLine: 746, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1822, keyInstructions: true)
!1822 = !{!1823, !1824}
!1823 = !DILocalVariable(name: "objId", arg: 1, scope: !1821, file: !67, line: 746, type: !119)
!1824 = !DILocalVariable(name: "s", scope: !1821, file: !67, line: 747, type: !1711)
!1825 = !DILocation(line: 0, scope: !1821)
!1826 = !DILocation(line: 747, column: 39, scope: !1821)
!1827 = !DILocation(line: 747, column: 53, scope: !1821)
!1828 = !DILocation(line: 747, column: 39, scope: !1821, atomGroup: 1, atomRank: 2)
!1829 = !DILocation(line: 749, column: 15, scope: !1821, atomGroup: 3, atomRank: 3)
!1830 = !DILocation(line: 749, column: 12, scope: !1821, atomGroup: 3, atomRank: 2)
!1831 = !DILocation(line: 749, column: 5, scope: !1821, atomGroup: 3, atomRank: 1)
!1832 = distinct !DISubprogram(name: "EftCharSlot_Set3", scope: !67, file: !67, line: 753, type: !1596, scopeLine: 753, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1833, keyInstructions: true)
!1833 = !{!1834, !1835, !1836}
!1834 = !DILocalVariable(name: "objId", arg: 1, scope: !1832, file: !67, line: 753, type: !119)
!1835 = !DILocalVariable(name: "task", arg: 2, scope: !1832, file: !67, line: 753, type: !249)
!1836 = !DILocalVariable(name: "s", scope: !1832, file: !67, line: 754, type: !1711)
!1837 = !DILocation(line: 0, scope: !1832)
!1838 = !DILocation(line: 756, column: 14, scope: !1839, atomGroup: 2, atomRank: 2)
!1839 = distinct !DILexicalBlock(scope: !1832, file: !67, line: 756, column: 9)
!1840 = !DILocation(line: 756, column: 14, scope: !1839, atomGroup: 2, atomRank: 1)
!1841 = !DILocation(line: 754, column: 39, scope: !1832)
!1842 = !DILocation(line: 754, column: 53, scope: !1832)
!1843 = !DILocation(line: 754, column: 39, scope: !1832, atomGroup: 1, atomRank: 2)
!1844 = !DILocation(line: 757, column: 19, scope: !1845, atomGroup: 3, atomRank: 2)
!1845 = distinct !DILexicalBlock(scope: !1839, file: !67, line: 756, column: 20)
!1846 = !DILocation(line: 757, column: 17, scope: !1845, atomGroup: 3, atomRank: 1)
!1847 = !DILocation(line: 758, column: 12, scope: !1845)
!1848 = !DILocation(line: 758, column: 15, scope: !1845, atomGroup: 4, atomRank: 1)
!1849 = !DILocation(line: 759, column: 5, scope: !1845)
!1850 = !DILocation(line: 760, column: 1, scope: !1832, atomGroup: 5, atomRank: 1)
!1851 = distinct !DISubprogram(name: "EftCharSlot_Clear3", scope: !67, file: !67, line: 763, type: !1726, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1852, keyInstructions: true)
!1852 = !{!1853, !1854}
!1853 = !DILocalVariable(name: "objId", arg: 1, scope: !1851, file: !67, line: 763, type: !119)
!1854 = !DILocalVariable(name: "s", scope: !1851, file: !67, line: 764, type: !1711)
!1855 = !DILocation(line: 0, scope: !1851)
!1856 = !DILocation(line: 764, column: 39, scope: !1851)
!1857 = !DILocation(line: 764, column: 53, scope: !1851)
!1858 = !DILocation(line: 764, column: 39, scope: !1851, atomGroup: 1, atomRank: 2)
!1859 = !DILocation(line: 766, column: 13, scope: !1851, atomGroup: 2, atomRank: 1)
!1860 = !DILocation(line: 767, column: 8, scope: !1851)
!1861 = !DILocation(line: 767, column: 11, scope: !1851, atomGroup: 3, atomRank: 1)
!1862 = !DILocation(line: 768, column: 1, scope: !1851, atomGroup: 4, atomRank: 1)
!1863 = distinct !DISubprogram(name: "EftCharSlot_Get3", scope: !67, file: !67, line: 771, type: !1739, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1865, !1866}
!1865 = !DILocalVariable(name: "objId", arg: 1, scope: !1863, file: !67, line: 771, type: !119)
!1866 = !DILocalVariable(name: "s", scope: !1863, file: !67, line: 772, type: !1711)
!1867 = !DILocation(line: 0, scope: !1863)
!1868 = !DILocation(line: 772, column: 39, scope: !1863)
!1869 = !DILocation(line: 772, column: 53, scope: !1863)
!1870 = !DILocation(line: 772, column: 39, scope: !1863, atomGroup: 1, atomRank: 2)
!1871 = !DILocation(line: 774, column: 15, scope: !1863, atomGroup: 3, atomRank: 3)
!1872 = !DILocation(line: 774, column: 12, scope: !1863, atomGroup: 3, atomRank: 2)
!1873 = !DILocation(line: 774, column: 5, scope: !1863, atomGroup: 3, atomRank: 1)
!1874 = distinct !DISubprogram(name: "EftCharSlot_SetAbsorb", scope: !67, file: !67, line: 778, type: !1596, scopeLine: 778, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1875, keyInstructions: true)
!1875 = !{!1876, !1877, !1878}
!1876 = !DILocalVariable(name: "objId", arg: 1, scope: !1874, file: !67, line: 778, type: !119)
!1877 = !DILocalVariable(name: "task", arg: 2, scope: !1874, file: !67, line: 778, type: !249)
!1878 = !DILocalVariable(name: "s", scope: !1874, file: !67, line: 779, type: !1711)
!1879 = !DILocation(line: 0, scope: !1874)
!1880 = !DILocation(line: 781, column: 14, scope: !1881, atomGroup: 2, atomRank: 2)
!1881 = distinct !DILexicalBlock(scope: !1874, file: !67, line: 781, column: 9)
!1882 = !DILocation(line: 781, column: 14, scope: !1881, atomGroup: 2, atomRank: 1)
!1883 = !DILocation(line: 779, column: 39, scope: !1874)
!1884 = !DILocation(line: 779, column: 53, scope: !1874)
!1885 = !DILocation(line: 779, column: 39, scope: !1874, atomGroup: 1, atomRank: 2)
!1886 = !DILocation(line: 782, column: 19, scope: !1887, atomGroup: 3, atomRank: 2)
!1887 = distinct !DILexicalBlock(scope: !1881, file: !67, line: 781, column: 20)
!1888 = !DILocation(line: 782, column: 17, scope: !1887, atomGroup: 3, atomRank: 1)
!1889 = !DILocation(line: 783, column: 12, scope: !1887)
!1890 = !DILocation(line: 783, column: 15, scope: !1887, atomGroup: 4, atomRank: 1)
!1891 = !DILocation(line: 784, column: 5, scope: !1887)
!1892 = !DILocation(line: 785, column: 1, scope: !1874, atomGroup: 5, atomRank: 1)
!1893 = distinct !DISubprogram(name: "EftCharSlot_ClearAbsorb", scope: !67, file: !67, line: 788, type: !1726, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1894, keyInstructions: true)
!1894 = !{!1895, !1896}
!1895 = !DILocalVariable(name: "objId", arg: 1, scope: !1893, file: !67, line: 788, type: !119)
!1896 = !DILocalVariable(name: "s", scope: !1893, file: !67, line: 789, type: !1711)
!1897 = !DILocation(line: 0, scope: !1893)
!1898 = !DILocation(line: 789, column: 39, scope: !1893)
!1899 = !DILocation(line: 789, column: 53, scope: !1893)
!1900 = !DILocation(line: 789, column: 39, scope: !1893, atomGroup: 1, atomRank: 2)
!1901 = !DILocation(line: 791, column: 13, scope: !1893, atomGroup: 2, atomRank: 1)
!1902 = !DILocation(line: 792, column: 8, scope: !1893)
!1903 = !DILocation(line: 792, column: 11, scope: !1893, atomGroup: 3, atomRank: 1)
!1904 = !DILocation(line: 793, column: 1, scope: !1893, atomGroup: 4, atomRank: 1)
!1905 = distinct !DISubprogram(name: "EftCharSlot_GetAbsorb", scope: !67, file: !67, line: 796, type: !1739, scopeLine: 796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1906, keyInstructions: true)
!1906 = !{!1907, !1908}
!1907 = !DILocalVariable(name: "objId", arg: 1, scope: !1905, file: !67, line: 796, type: !119)
!1908 = !DILocalVariable(name: "s", scope: !1905, file: !67, line: 797, type: !1711)
!1909 = !DILocation(line: 0, scope: !1905)
!1910 = !DILocation(line: 797, column: 39, scope: !1905)
!1911 = !DILocation(line: 797, column: 53, scope: !1905)
!1912 = !DILocation(line: 797, column: 39, scope: !1905, atomGroup: 1, atomRank: 2)
!1913 = !DILocation(line: 799, column: 15, scope: !1905, atomGroup: 3, atomRank: 3)
!1914 = !DILocation(line: 799, column: 12, scope: !1905, atomGroup: 3, atomRank: 2)
!1915 = !DILocation(line: 799, column: 5, scope: !1905, atomGroup: 3, atomRank: 1)
!1916 = distinct !DISubprogram(name: "EftBlade_Create", scope: !67, file: !67, line: 805, type: !1726, scopeLine: 805, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1917, keyInstructions: true)
!1917 = !{!1918, !1919}
!1918 = !DILocalVariable(name: "objId", arg: 1, scope: !1916, file: !67, line: 805, type: !119)
!1919 = !DILocalVariable(name: "arg", scope: !1916, file: !67, line: 806, type: !1920)
!1920 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBladeTrail", file: !17, line: 243, baseType: !1921)
!1921 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBladeTrail", file: !17, line: 230, size: 38144, elements: !1922)
!1922 = !{!1923, !1927, !1928, !1929, !1930, !1932, !1933, !1934, !1935, !1936, !1937, !1938}
!1923 = !DIDerivedType(tag: DW_TAG_member, name: "edgeA", scope: !1921, file: !17, line: 231, baseType: !1924, size: 16384, align: 128)
!1924 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 16384, align: 128, elements: !1925)
!1925 = !{!1926}
!1926 = !DISubrange(count: 128)
!1927 = !DIDerivedType(tag: DW_TAG_member, name: "edgeB", scope: !1921, file: !17, line: 232, baseType: !1924, size: 16384, align: 128, offset: 16384)
!1928 = !DIDerivedType(tag: DW_TAG_member, name: "lastA", scope: !1921, file: !17, line: 233, baseType: !1114, size: 512, align: 128, offset: 32768)
!1929 = !DIDerivedType(tag: DW_TAG_member, name: "lastB", scope: !1921, file: !17, line: 234, baseType: !1114, size: 512, align: 128, offset: 33280)
!1930 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !1921, file: !17, line: 235, baseType: !1931, size: 4096, offset: 33792)
!1931 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 4096, elements: !1925)
!1932 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1921, file: !17, line: 236, baseType: !119, size: 32, offset: 37888)
!1933 = !DIDerivedType(tag: DW_TAG_member, name: "unk1284", scope: !1921, file: !17, line: 237, baseType: !119, size: 32, offset: 37920)
!1934 = !DIDerivedType(tag: DW_TAG_member, name: "unk1288", scope: !1921, file: !17, line: 238, baseType: !119, size: 32, offset: 37952)
!1935 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1921, file: !17, line: 239, baseType: !119, size: 32, offset: 37984)
!1936 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1921, file: !17, line: 240, baseType: !119, size: 32, offset: 38016)
!1937 = !DIDerivedType(tag: DW_TAG_member, name: "wasOut", scope: !1921, file: !17, line: 241, baseType: !119, size: 32, offset: 38048)
!1938 = !DIDerivedType(tag: DW_TAG_member, name: "unk1298", scope: !1921, file: !17, line: 242, baseType: !333, size: 64, offset: 38080)
!1939 = distinct !DIAssignID()
!1940 = !DILocation(line: 0, scope: !1916)
!1941 = !DILocation(line: 806, column: 5, scope: !1916)
!1942 = !DILocation(line: 808, column: 5, scope: !1916)
!1943 = !DILocation(line: 809, column: 9, scope: !1916)
!1944 = !DILocation(line: 809, column: 15, scope: !1916, atomGroup: 1, atomRank: 1)
!1945 = distinct !DIAssignID()
!1946 = !DILocation(line: 810, column: 19, scope: !1916)
!1947 = !DILocation(line: 810, column: 31, scope: !1916)
!1948 = !DILocation(line: 810, column: 36, scope: !1916, atomGroup: 2, atomRank: 2)
!1949 = !DILocation(line: 810, column: 9, scope: !1916)
!1950 = !DILocation(line: 810, column: 17, scope: !1916, atomGroup: 2, atomRank: 1)
!1951 = distinct !DIAssignID()
!1952 = !DILocation(line: 811, column: 25, scope: !1916)
!1953 = !DILocation(line: 811, column: 36, scope: !1916)
!1954 = !DILocation(line: 811, column: 5, scope: !1916)
!1955 = !DILocation(line: 812, column: 1, scope: !1916)
!1956 = !DILocation(line: 812, column: 1, scope: !1916, atomGroup: 3, atomRank: 1)
!1957 = distinct !DISubprogram(name: "EftBladeMgr_Init", scope: !67, file: !67, line: 815, type: !1545, scopeLine: 815, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1958, keyInstructions: true)
!1958 = !{!1959, !1960, !1971, !1973}
!1959 = !DILocalVariable(name: "task", arg: 1, scope: !1957, file: !67, line: 815, type: !1526)
!1960 = !DILocalVariable(name: "d", scope: !1957, file: !67, line: 816, type: !1961)
!1961 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1962, size: 32)
!1962 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBladeDef", file: !17, line: 227, baseType: !1963)
!1963 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBladeDef", file: !17, line: 220, size: 512, elements: !1964)
!1964 = !{!1965, !1966, !1967, !1968, !1969, !1970}
!1965 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !1963, file: !17, line: 221, baseType: !7, size: 128)
!1966 = !DIDerivedType(tag: DW_TAG_member, name: "tip", scope: !1963, file: !17, line: 222, baseType: !7, size: 128, offset: 128)
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1963, file: !17, line: 223, baseType: !7, size: 128, offset: 256)
!1968 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !1963, file: !17, line: 224, baseType: !119, size: 32, offset: 384)
!1969 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1963, file: !17, line: 225, baseType: !119, size: 32, offset: 416)
!1970 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !1963, file: !17, line: 226, baseType: !333, size: 64, offset: 448)
!1971 = !DILocalVariable(name: "__r2l21", scope: !1972, file: !67, line: 858, type: !29)
!1972 = distinct !DILexicalBlock(scope: !1957, file: !67, line: 858, column: 18)
!1973 = !DILocalVariable(name: "__r2l22", scope: !1972, file: !67, line: 858, type: !119)
!1974 = distinct !DIAssignID()
!1975 = distinct !DIAssignID()
!1976 = !DILocation(line: 0, scope: !1957)
!1977 = !DILocation(line: 818, column: 5, scope: !1957)
!1978 = !DILocation(line: 819, column: 5, scope: !1957)
!1979 = !DILocation(line: 820, column: 5, scope: !1957)
!1980 = !DILocation(line: 821, column: 16, scope: !1957, atomGroup: 2, atomRank: 1)
!1981 = !DILocation(line: 822, column: 16, scope: !1957, atomGroup: 3, atomRank: 1)
!1982 = !DILocation(line: 823, column: 5, scope: !1957)
!1983 = !DILocation(line: 824, column: 5, scope: !1957)
!1984 = !DILocation(line: 825, column: 5, scope: !1957)
!1985 = !DILocation(line: 826, column: 16, scope: !1957, atomGroup: 4, atomRank: 1)
!1986 = !DILocation(line: 827, column: 16, scope: !1957, atomGroup: 5, atomRank: 1)
!1987 = !DILocation(line: 828, column: 5, scope: !1957)
!1988 = !DILocation(line: 829, column: 5, scope: !1957)
!1989 = !DILocation(line: 830, column: 5, scope: !1957)
!1990 = !DILocation(line: 831, column: 16, scope: !1957, atomGroup: 6, atomRank: 1)
!1991 = !DILocation(line: 832, column: 16, scope: !1957, atomGroup: 7, atomRank: 1)
!1992 = !DILocation(line: 833, column: 5, scope: !1957)
!1993 = !DILocation(line: 834, column: 5, scope: !1957)
!1994 = !DILocation(line: 835, column: 5, scope: !1957)
!1995 = !DILocation(line: 836, column: 16, scope: !1957, atomGroup: 8, atomRank: 1)
!1996 = !DILocation(line: 837, column: 16, scope: !1957, atomGroup: 9, atomRank: 1)
!1997 = !DILocation(line: 838, column: 5, scope: !1957)
!1998 = !DILocation(line: 839, column: 5, scope: !1957)
!1999 = !DILocation(line: 840, column: 5, scope: !1957)
!2000 = !DILocation(line: 841, column: 16, scope: !1957, atomGroup: 10, atomRank: 1)
!2001 = !DILocation(line: 842, column: 16, scope: !1957, atomGroup: 11, atomRank: 1)
!2002 = !DILocation(line: 843, column: 5, scope: !1957)
!2003 = !DILocation(line: 844, column: 5, scope: !1957)
!2004 = !DILocation(line: 845, column: 5, scope: !1957)
!2005 = !DILocation(line: 846, column: 16, scope: !1957, atomGroup: 12, atomRank: 1)
!2006 = !DILocation(line: 847, column: 16, scope: !1957, atomGroup: 13, atomRank: 1)
!2007 = !DILocation(line: 848, column: 5, scope: !1957)
!2008 = !DILocation(line: 849, column: 5, scope: !1957)
!2009 = !DILocation(line: 850, column: 5, scope: !1957)
!2010 = !DILocation(line: 851, column: 16, scope: !1957, atomGroup: 14, atomRank: 1)
!2011 = !DILocation(line: 852, column: 16, scope: !1957, atomGroup: 15, atomRank: 1)
!2012 = !DILocation(line: 853, column: 5, scope: !1957)
!2013 = !DILocation(line: 854, column: 5, scope: !1957)
!2014 = !DILocation(line: 855, column: 5, scope: !1957)
!2015 = !DILocation(line: 856, column: 16, scope: !1957, atomGroup: 16, atomRank: 1)
!2016 = !DILocation(line: 857, column: 16, scope: !1957, atomGroup: 17, atomRank: 1)
!2017 = !DILocation(line: 0, scope: !1972)
!2018 = !DILocation(line: 858, column: 88, scope: !1972, atomGroup: 20, atomRank: 2)
!2019 = !DILocation(line: 858, column: 111, scope: !1972, atomGroup: 18, atomRank: 2)
!2020 = !DILocation(line: 858, column: 17, scope: !1957, atomGroup: 18, atomRank: 2)
!2021 = !DILocation(line: 858, column: 15, scope: !1957, atomGroup: 18, atomRank: 1)
!2022 = !DILocation(line: 859, column: 5, scope: !1957)
!2023 = !DILocation(line: 860, column: 5, scope: !1957)
!2024 = !DILocation(line: 860, column: 16, scope: !1957)
!2025 = !DILocation(line: 860, column: 22, scope: !1957, atomGroup: 21, atomRank: 1)
!2026 = !DILocation(line: 861, column: 23, scope: !1957, atomGroup: 22, atomRank: 3)
!2027 = !DILocation(line: 861, column: 23, scope: !1957, atomGroup: 22, atomRank: 2)
!2028 = !DILocation(line: 861, column: 5, scope: !1957)
!2029 = !DILocation(line: 861, column: 21, scope: !1957, atomGroup: 22, atomRank: 1)
!2030 = !DILocation(line: 862, column: 27, scope: !1957, atomGroup: 23, atomRank: 2)
!2031 = !DILocation(line: 862, column: 5, scope: !1957)
!2032 = !DILocation(line: 862, column: 16, scope: !1957)
!2033 = !DILocation(line: 862, column: 25, scope: !1957, atomGroup: 23, atomRank: 1)
!2034 = !DILocation(line: 863, column: 27, scope: !1957, atomGroup: 24, atomRank: 2)
!2035 = !DILocation(line: 863, column: 5, scope: !1957)
!2036 = !DILocation(line: 863, column: 25, scope: !1957, atomGroup: 24, atomRank: 1)
!2037 = !DILocation(line: 0, scope: !1916, inlinedAt: !2038)
!2038 = distinct !DILocation(line: 864, column: 5, scope: !1957)
!2039 = !DILocation(line: 806, column: 5, scope: !1916, inlinedAt: !2038)
!2040 = !DILocation(line: 808, column: 5, scope: !1916, inlinedAt: !2038)
!2041 = !DILocation(line: 809, column: 9, scope: !1916, inlinedAt: !2038)
!2042 = !DILocation(line: 809, column: 15, scope: !1916, inlinedAt: !2038, atomGroup: 1, atomRank: 1)
!2043 = distinct !DIAssignID()
!2044 = !DILocation(line: 810, column: 19, scope: !1916, inlinedAt: !2038)
!2045 = !DILocation(line: 810, column: 31, scope: !1916, inlinedAt: !2038)
!2046 = !DILocation(line: 810, column: 36, scope: !1916, inlinedAt: !2038, atomGroup: 2, atomRank: 2)
!2047 = !DILocation(line: 810, column: 9, scope: !1916, inlinedAt: !2038)
!2048 = !DILocation(line: 810, column: 17, scope: !1916, inlinedAt: !2038, atomGroup: 2, atomRank: 1)
!2049 = distinct !DIAssignID()
!2050 = !DILocation(line: 811, column: 25, scope: !1916, inlinedAt: !2038)
!2051 = !DILocation(line: 811, column: 36, scope: !1916, inlinedAt: !2038)
!2052 = !DILocation(line: 811, column: 5, scope: !1916, inlinedAt: !2038)
!2053 = !DILocation(line: 812, column: 1, scope: !1916, inlinedAt: !2038)
!2054 = !DILocation(line: 0, scope: !1916, inlinedAt: !2055)
!2055 = distinct !DILocation(line: 865, column: 5, scope: !1957)
!2056 = !DILocation(line: 806, column: 5, scope: !1916, inlinedAt: !2055)
!2057 = !DILocation(line: 808, column: 5, scope: !1916, inlinedAt: !2055)
!2058 = !DILocation(line: 809, column: 9, scope: !1916, inlinedAt: !2055)
!2059 = !DILocation(line: 809, column: 15, scope: !1916, inlinedAt: !2055, atomGroup: 1, atomRank: 1)
!2060 = distinct !DIAssignID()
!2061 = !DILocation(line: 810, column: 19, scope: !1916, inlinedAt: !2055)
!2062 = !DILocation(line: 810, column: 31, scope: !1916, inlinedAt: !2055)
!2063 = !DILocation(line: 810, column: 36, scope: !1916, inlinedAt: !2055, atomGroup: 2, atomRank: 2)
!2064 = !DILocation(line: 810, column: 9, scope: !1916, inlinedAt: !2055)
!2065 = !DILocation(line: 810, column: 17, scope: !1916, inlinedAt: !2055, atomGroup: 2, atomRank: 1)
!2066 = distinct !DIAssignID()
!2067 = !DILocation(line: 811, column: 25, scope: !1916, inlinedAt: !2055)
!2068 = !DILocation(line: 811, column: 36, scope: !1916, inlinedAt: !2055)
!2069 = !DILocation(line: 811, column: 5, scope: !1916, inlinedAt: !2055)
!2070 = !DILocation(line: 812, column: 1, scope: !1916, inlinedAt: !2055)
!2071 = !DILocation(line: 866, column: 1, scope: !1957, atomGroup: 25, atomRank: 1)
!2072 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !67, file: !67, line: 76, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2073 = distinct !DISubprogram(name: "EftBladeMgr_Term", scope: !67, file: !67, line: 869, type: !1572, scopeLine: 869, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2074, keyInstructions: true)
!2074 = !{!2075, !2087}
!2075 = !DILocalVariable(name: "__r2l23", scope: !2076, file: !67, line: 871, type: !2079)
!2076 = distinct !DILexicalBlock(scope: !2077, file: !67, line: 871, column: 10)
!2077 = distinct !DILexicalBlock(scope: !2078, file: !67, line: 870, column: 25)
!2078 = distinct !DILexicalBlock(scope: !2073, file: !67, line: 870, column: 9)
!2079 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2080, size: 32)
!2080 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBladeMgr", file: !17, line: 256, baseType: !2081)
!2081 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBladeMgr", file: !17, line: 252, size: 128, elements: !2082)
!2082 = !{!2083, !2084, !2086}
!2083 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2081, file: !17, line: 253, baseType: !24, size: 32)
!2084 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !2081, file: !17, line: 254, baseType: !2085, size: 64, offset: 32)
!2085 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 64, elements: !359)
!2086 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !2081, file: !17, line: 255, baseType: !64, size: 32, offset: 96)
!2087 = !DILocalVariable(name: "__r2l24", scope: !2076, file: !67, line: 871, type: !119)
!2088 = !DILocation(line: 870, column: 9, scope: !2078)
!2089 = !DILocation(line: 870, column: 19, scope: !2078, atomGroup: 1, atomRank: 2)
!2090 = !DILocation(line: 870, column: 19, scope: !2078, atomGroup: 1, atomRank: 1)
!2091 = !DILocation(line: 0, scope: !2076)
!2092 = !DILocation(line: 871, column: 70, scope: !2076, atomGroup: 3, atomRank: 2)
!2093 = !DILocation(line: 871, column: 115, scope: !2076)
!2094 = !DILocation(line: 871, column: 93, scope: !2076)
!2095 = !DILocation(line: 872, column: 19, scope: !2077, atomGroup: 4, atomRank: 1)
!2096 = !DILocation(line: 873, column: 5, scope: !2077)
!2097 = !DILocation(line: 874, column: 1, scope: !2073, atomGroup: 5, atomRank: 1)
!2098 = distinct !DISubprogram(name: "EftBladeMgr_Update", scope: !67, file: !67, line: 877, type: !1572, scopeLine: 877, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2099 = !DILocation(line: 878, column: 1, scope: !2098, atomGroup: 1, atomRank: 1)
!2100 = distinct !DISubprogram(name: "EftBlade_Init", scope: !67, file: !67, line: 881, type: !2101, scopeLine: 881, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2104, keyInstructions: true)
!2101 = !DISubroutineType(types: !2102)
!2102 = !{null, !1526, !2103}
!2103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1920, size: 64)
!2104 = !{!2105, !2106, !2107}
!2105 = !DILocalVariable(name: "task", arg: 1, scope: !2100, file: !67, line: 881, type: !1526)
!2106 = !DILocalVariable(name: "arg", arg: 2, scope: !2100, file: !67, line: 881, type: !2103)
!2107 = !DILocalVariable(name: "w", scope: !2100, file: !67, line: 882, type: !2108)
!2108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2109, size: 32)
!2109 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlade", file: !17, line: 249, baseType: !2110)
!2110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlade", file: !17, line: 246, size: 38272, elements: !2111)
!2111 = !{!2112, !2113}
!2112 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !2110, file: !17, line: 247, baseType: !1920, size: 38144)
!2113 = !DIDerivedType(tag: DW_TAG_member, name: "unk12A0", scope: !2110, file: !17, line: 248, baseType: !7, size: 128, offset: 38144)
!2114 = !DILocation(line: 0, scope: !2100)
!2115 = !DILocation(line: 882, column: 41, scope: !2100)
!2116 = !DILocation(line: 882, column: 41, scope: !2100, atomGroup: 1, atomRank: 2)
!2117 = !DILocation(line: 884, column: 12, scope: !2100)
!2118 = !DILocation(line: 884, column: 5, scope: !2100)
!2119 = !DILocation(line: 885, column: 12, scope: !2100, atomGroup: 2, atomRank: 1)
!2120 = !DILocation(line: 886, column: 25, scope: !2100)
!2121 = !DILocation(line: 886, column: 20, scope: !2100)
!2122 = !DILocation(line: 886, column: 37, scope: !2100)
!2123 = !DILocation(line: 886, column: 51, scope: !2100, atomGroup: 3, atomRank: 2)
!2124 = !DILocation(line: 886, column: 8, scope: !2100)
!2125 = !DILocation(line: 886, column: 18, scope: !2100, atomGroup: 3, atomRank: 1)
!2126 = !DILocation(line: 887, column: 16, scope: !2100)
!2127 = !DILocation(line: 887, column: 18, scope: !2100, atomGroup: 4, atomRank: 1)
!2128 = !DILocation(line: 888, column: 25, scope: !2100)
!2129 = !DILocation(line: 888, column: 20, scope: !2100)
!2130 = !DILocation(line: 888, column: 37, scope: !2100)
!2131 = !DILocation(line: 888, column: 51, scope: !2100, atomGroup: 5, atomRank: 2)
!2132 = !DILocation(line: 888, column: 16, scope: !2100)
!2133 = !DILocation(line: 888, column: 18, scope: !2100, atomGroup: 5, atomRank: 1)
!2134 = !DILocation(line: 889, column: 16, scope: !2100)
!2135 = !DILocation(line: 889, column: 18, scope: !2100, atomGroup: 6, atomRank: 1)
!2136 = !DILocation(line: 890, column: 1, scope: !2100, atomGroup: 7, atomRank: 1)
!2137 = distinct !DISubprogram(name: "EftBlade_Term", scope: !67, file: !67, line: 893, type: !1572, scopeLine: 893, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2138 = !DILocation(line: 894, column: 1, scope: !2137, atomGroup: 1, atomRank: 1)
!2139 = distinct !DISubprogram(name: "EftBlade_Reset", scope: !67, file: !67, line: 897, type: !1572, scopeLine: 897, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2140 = !DILocation(line: 898, column: 1, scope: !2139, atomGroup: 1, atomRank: 1)
!2141 = distinct !DISubprogram(name: "EftBlade_AddPoint", scope: !67, file: !67, line: 916, type: !2142, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2144, keyInstructions: true)
!2142 = !DISubroutineType(types: !2143)
!2143 = !{null, !2103, !126, !126, !119}
!2144 = !{!2145, !2146, !2147, !2148, !2149, !2150, !2151, !2152, !2153, !2154, !2155, !2156, !2161, !2162}
!2145 = !DILocalVariable(name: "t", arg: 1, scope: !2141, file: !67, line: 916, type: !2103)
!2146 = !DILocalVariable(name: "a", arg: 2, scope: !2141, file: !67, line: 916, type: !126)
!2147 = !DILocalVariable(name: "b", arg: 3, scope: !2141, file: !67, line: 916, type: !126)
!2148 = !DILocalVariable(name: "objId", arg: 4, scope: !2141, file: !67, line: 916, type: !119)
!2149 = !DILocalVariable(name: "head", scope: !2141, file: !67, line: 917, type: !119)
!2150 = !DILocalVariable(name: "p4", scope: !2141, file: !67, line: 918, type: !119)
!2151 = !DILocalVariable(name: "p3", scope: !2141, file: !67, line: 919, type: !119)
!2152 = !DILocalVariable(name: "p1", scope: !2141, file: !67, line: 920, type: !119)
!2153 = !DILocalVariable(name: "p2", scope: !2141, file: !67, line: 921, type: !119)
!2154 = !DILocalVariable(name: "tail", scope: !2141, file: !67, line: 922, type: !119)
!2155 = !DILocalVariable(name: "i", scope: !2141, file: !67, line: 923, type: !119)
!2156 = !DILocalVariable(name: "sa", scope: !2157, file: !67, line: 949, type: !126)
!2157 = distinct !DILexicalBlock(scope: !2158, file: !67, line: 948, column: 45)
!2158 = distinct !DILexicalBlock(scope: !2159, file: !67, line: 948, column: 13)
!2159 = distinct !DILexicalBlock(scope: !2160, file: !67, line: 947, column: 12)
!2160 = distinct !DILexicalBlock(scope: !2141, file: !67, line: 940, column: 9)
!2161 = !DILocalVariable(name: "sb", scope: !2157, file: !67, line: 950, type: !126)
!2162 = !DILocalVariable(name: "d", scope: !2157, file: !67, line: 951, type: !126)
!2163 = distinct !DIAssignID()
!2164 = !DILocation(line: 0, scope: !2157)
!2165 = distinct !DIAssignID()
!2166 = distinct !DIAssignID()
!2167 = !DILocation(line: 0, scope: !2141)
!2168 = !DILocation(line: 917, column: 19, scope: !2141)
!2169 = !DILocation(line: 917, column: 19, scope: !2141, atomGroup: 1, atomRank: 2)
!2170 = !DILocation(line: 918, column: 20, scope: !2141)
!2171 = !DILocation(line: 918, column: 28, scope: !2141, atomGroup: 2, atomRank: 2)
!2172 = !DILocation(line: 919, column: 20, scope: !2141)
!2173 = !DILocation(line: 919, column: 28, scope: !2141, atomGroup: 3, atomRank: 2)
!2174 = !DILocation(line: 920, column: 20, scope: !2141)
!2175 = !DILocation(line: 920, column: 28, scope: !2141, atomGroup: 4, atomRank: 2)
!2176 = !DILocation(line: 921, column: 20, scope: !2141)
!2177 = !DILocation(line: 921, column: 28, scope: !2141, atomGroup: 5, atomRank: 2)
!2178 = !DILocation(line: 922, column: 19, scope: !2141)
!2179 = !DILocation(line: 922, column: 19, scope: !2141, atomGroup: 6, atomRank: 2)
!2180 = !DILocation(line: 925, column: 12, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !2141, file: !67, line: 925, column: 9)
!2182 = !DILocation(line: 925, column: 22, scope: !2181)
!2183 = !DILocation(line: 925, column: 19, scope: !2181, atomGroup: 7, atomRank: 2)
!2184 = !DILocation(line: 925, column: 53, scope: !2181, atomGroup: 7, atomRank: 1)
!2185 = !DILocation(line: 925, column: 59, scope: !2181)
!2186 = !DILocation(line: 925, column: 66, scope: !2181, atomGroup: 8, atomRank: 2)
!2187 = !DILocation(line: 925, column: 53, scope: !2181, atomGroup: 8, atomRank: 1)
!2188 = !DILocation(line: 927, column: 13, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2190, file: !67, line: 926, column: 33)
!2190 = distinct !DILexicalBlock(scope: !2191, file: !67, line: 926, column: 9)
!2191 = distinct !DILexicalBlock(scope: !2181, file: !67, line: 925, column: 72)
!2192 = !DILocation(line: 928, column: 13, scope: !2189)
!2193 = !DILocation(line: 927, column: 48, scope: !2189)
!2194 = !DILocation(line: 928, column: 48, scope: !2189)
!2195 = !DILocation(line: 931, column: 17, scope: !2141, atomGroup: 14, atomRank: 2)
!2196 = !DILocation(line: 931, column: 15, scope: !2141, atomGroup: 14, atomRank: 1)
!2197 = !DILocation(line: 932, column: 9, scope: !2198)
!2198 = distinct !DILexicalBlock(scope: !2141, file: !67, line: 932, column: 9)
!2199 = !DILocation(line: 932, column: 9, scope: !2198, atomGroup: 15, atomRank: 2)
!2200 = !DILocation(line: 932, column: 9, scope: !2198, atomGroup: 15, atomRank: 1)
!2201 = !DILocation(line: 934, column: 86, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2203, file: !67, line: 933, column: 33)
!2203 = distinct !DILexicalBlock(scope: !2204, file: !67, line: 933, column: 9)
!2204 = distinct !DILexicalBlock(scope: !2198, file: !67, line: 932, column: 41)
!2205 = !DILocation(line: 934, column: 13, scope: !2202)
!2206 = !DILocation(line: 935, column: 86, scope: !2202)
!2207 = !DILocation(line: 935, column: 13, scope: !2202)
!2208 = !DILocation(line: 937, column: 44, scope: !2204)
!2209 = !DILocation(line: 937, column: 9, scope: !2204)
!2210 = !DILocation(line: 938, column: 44, scope: !2204)
!2211 = !DILocation(line: 938, column: 9, scope: !2204)
!2212 = !DILocation(line: 939, column: 5, scope: !2204)
!2213 = !DILocation(line: 940, column: 14, scope: !2160, atomGroup: 21, atomRank: 2)
!2214 = !DILocation(line: 940, column: 22, scope: !2160, atomGroup: 21, atomRank: 1)
!2215 = !DILocation(line: 0, scope: !2160)
!2216 = !DILocation(line: 941, column: 13, scope: !2217, atomGroup: 26, atomRank: 1)
!2217 = distinct !DILexicalBlock(scope: !2218, file: !67, line: 941, column: 13)
!2218 = distinct !DILexicalBlock(scope: !2160, file: !67, line: 940, column: 79)
!2219 = !DILocation(line: 942, column: 48, scope: !2220)
!2220 = distinct !DILexicalBlock(scope: !2217, file: !67, line: 941, column: 45)
!2221 = !DILocation(line: 942, column: 13, scope: !2220)
!2222 = !DILocation(line: 943, column: 51, scope: !2220)
!2223 = !DILocation(line: 943, column: 48, scope: !2220)
!2224 = !DILocation(line: 943, column: 13, scope: !2220)
!2225 = !DILocation(line: 944, column: 16, scope: !2220)
!2226 = !DILocation(line: 944, column: 13, scope: !2220)
!2227 = !DILocation(line: 944, column: 28, scope: !2220, atomGroup: 27, atomRank: 1)
!2228 = !DILocation(line: 945, column: 26, scope: !2220)
!2229 = !DILocation(line: 945, column: 31, scope: !2220, atomGroup: 28, atomRank: 2)
!2230 = !DILocation(line: 945, column: 48, scope: !2231, atomGroup: 29, atomRank: 2)
!2231 = distinct !DILexicalBlock(scope: !2220, file: !67, line: 945, column: 43)
!2232 = !DILocation(line: 945, column: 48, scope: !2231, atomGroup: 29, atomRank: 1)
!2233 = !DILocation(line: 945, column: 72, scope: !2234)
!2234 = distinct !DILexicalBlock(scope: !2231, file: !67, line: 945, column: 57)
!2235 = !DILocation(line: 945, column: 77, scope: !2234, atomGroup: 30, atomRank: 2)
!2236 = !DILocation(line: 945, column: 85, scope: !2234)
!2237 = !DILocation(line: 948, column: 13, scope: !2158, atomGroup: 31, atomRank: 1)
!2238 = !DILocation(line: 949, column: 13, scope: !2157)
!2239 = !DILocation(line: 950, column: 13, scope: !2157)
!2240 = !DILocation(line: 951, column: 13, scope: !2157)
!2241 = !DILocation(line: 953, column: 75, scope: !2157)
!2242 = !DILocation(line: 953, column: 113, scope: !2157)
!2243 = !DILocation(line: 953, column: 13, scope: !2157)
!2244 = !DILocation(line: 954, column: 19, scope: !2245)
!2245 = distinct !DILexicalBlock(scope: !2157, file: !67, line: 954, column: 17)
!2246 = !DILocation(line: 954, column: 59, scope: !2245, atomGroup: 32, atomRank: 2)
!2247 = !DILocation(line: 954, column: 17, scope: !2245, atomGroup: 32, atomRank: 1)
!2248 = !DILocation(line: 953, column: 78, scope: !2157)
!2249 = !DILocation(line: 955, column: 81, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2245, file: !67, line: 954, column: 78)
!2251 = !DILocation(line: 955, column: 17, scope: !2250)
!2252 = !DILocation(line: 956, column: 84, scope: !2250)
!2253 = !DILocation(line: 956, column: 81, scope: !2250)
!2254 = !DILocation(line: 956, column: 17, scope: !2250)
!2255 = !DILocation(line: 957, column: 17, scope: !2250)
!2256 = !DILocation(line: 958, column: 51, scope: !2250)
!2257 = !DILocation(line: 958, column: 17, scope: !2250)
!2258 = !DILocation(line: 959, column: 20, scope: !2250)
!2259 = !DILocation(line: 959, column: 17, scope: !2250)
!2260 = !DILocation(line: 959, column: 30, scope: !2250, atomGroup: 33, atomRank: 1)
!2261 = !DILocation(line: 960, column: 34, scope: !2250)
!2262 = !DILocation(line: 960, column: 17, scope: !2250)
!2263 = !DILocation(line: 960, column: 93, scope: !2250)
!2264 = !DILocation(line: 960, column: 76, scope: !2250)
!2265 = !DILocation(line: 960, column: 135, scope: !2250)
!2266 = !DILocation(line: 960, column: 150, scope: !2250, atomGroup: 34, atomRank: 1)
!2267 = !DILocation(line: 960, column: 171, scope: !2250)
!2268 = !DILocation(line: 960, column: 176, scope: !2250, atomGroup: 35, atomRank: 2)
!2269 = !DILocation(line: 960, column: 193, scope: !2270, atomGroup: 36, atomRank: 2)
!2270 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 960, column: 188)
!2271 = !DILocation(line: 960, column: 193, scope: !2270, atomGroup: 36, atomRank: 1)
!2272 = !DILocation(line: 961, column: 34, scope: !2250)
!2273 = !DILocation(line: 961, column: 17, scope: !2250)
!2274 = !DILocation(line: 961, column: 93, scope: !2250)
!2275 = !DILocation(line: 961, column: 76, scope: !2250)
!2276 = !DILocation(line: 961, column: 135, scope: !2250)
!2277 = !DILocation(line: 961, column: 150, scope: !2250, atomGroup: 38, atomRank: 1)
!2278 = !DILocation(line: 961, column: 171, scope: !2250)
!2279 = !DILocation(line: 961, column: 176, scope: !2250, atomGroup: 39, atomRank: 2)
!2280 = !DILocation(line: 961, column: 193, scope: !2281, atomGroup: 40, atomRank: 2)
!2281 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 961, column: 188)
!2282 = !DILocation(line: 961, column: 193, scope: !2281, atomGroup: 40, atomRank: 1)
!2283 = !DILocation(line: 962, column: 34, scope: !2250)
!2284 = !DILocation(line: 962, column: 17, scope: !2250)
!2285 = !DILocation(line: 962, column: 93, scope: !2250)
!2286 = !DILocation(line: 962, column: 76, scope: !2250)
!2287 = !DILocation(line: 962, column: 135, scope: !2250)
!2288 = !DILocation(line: 962, column: 150, scope: !2250, atomGroup: 42, atomRank: 1)
!2289 = !DILocation(line: 962, column: 171, scope: !2250)
!2290 = !DILocation(line: 962, column: 176, scope: !2250, atomGroup: 43, atomRank: 2)
!2291 = !DILocation(line: 962, column: 193, scope: !2292, atomGroup: 44, atomRank: 2)
!2292 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 962, column: 188)
!2293 = !DILocation(line: 962, column: 193, scope: !2292, atomGroup: 44, atomRank: 1)
!2294 = !DILocation(line: 963, column: 34, scope: !2250)
!2295 = !DILocation(line: 963, column: 17, scope: !2250)
!2296 = !DILocation(line: 963, column: 93, scope: !2250)
!2297 = !DILocation(line: 963, column: 76, scope: !2250)
!2298 = !DILocation(line: 963, column: 135, scope: !2250)
!2299 = !DILocation(line: 963, column: 150, scope: !2250, atomGroup: 46, atomRank: 1)
!2300 = !DILocation(line: 963, column: 171, scope: !2250)
!2301 = !DILocation(line: 963, column: 176, scope: !2250, atomGroup: 47, atomRank: 2)
!2302 = !DILocation(line: 963, column: 193, scope: !2303, atomGroup: 48, atomRank: 2)
!2303 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 963, column: 188)
!2304 = !DILocation(line: 963, column: 193, scope: !2303, atomGroup: 48, atomRank: 1)
!2305 = !DILocation(line: 964, column: 34, scope: !2250)
!2306 = !DILocation(line: 964, column: 17, scope: !2250)
!2307 = !DILocation(line: 964, column: 93, scope: !2250)
!2308 = !DILocation(line: 964, column: 76, scope: !2250)
!2309 = !DILocation(line: 964, column: 135, scope: !2250)
!2310 = !DILocation(line: 964, column: 150, scope: !2250, atomGroup: 50, atomRank: 1)
!2311 = !DILocation(line: 964, column: 171, scope: !2250)
!2312 = !DILocation(line: 964, column: 176, scope: !2250, atomGroup: 51, atomRank: 2)
!2313 = !DILocation(line: 964, column: 193, scope: !2314, atomGroup: 52, atomRank: 2)
!2314 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 964, column: 188)
!2315 = !DILocation(line: 964, column: 193, scope: !2314, atomGroup: 52, atomRank: 1)
!2316 = !DILocation(line: 965, column: 34, scope: !2250)
!2317 = !DILocation(line: 965, column: 17, scope: !2250)
!2318 = !DILocation(line: 965, column: 93, scope: !2250)
!2319 = !DILocation(line: 965, column: 76, scope: !2250)
!2320 = !DILocation(line: 965, column: 135, scope: !2250)
!2321 = !DILocation(line: 965, column: 150, scope: !2250, atomGroup: 54, atomRank: 1)
!2322 = !DILocation(line: 965, column: 171, scope: !2250)
!2323 = !DILocation(line: 965, column: 176, scope: !2250, atomGroup: 55, atomRank: 2)
!2324 = !DILocation(line: 965, column: 193, scope: !2325, atomGroup: 56, atomRank: 2)
!2325 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 965, column: 188)
!2326 = !DILocation(line: 965, column: 193, scope: !2325, atomGroup: 56, atomRank: 1)
!2327 = !DILocation(line: 966, column: 34, scope: !2250)
!2328 = !DILocation(line: 966, column: 17, scope: !2250)
!2329 = !DILocation(line: 966, column: 93, scope: !2250)
!2330 = !DILocation(line: 966, column: 76, scope: !2250)
!2331 = !DILocation(line: 966, column: 135, scope: !2250)
!2332 = !DILocation(line: 966, column: 150, scope: !2250, atomGroup: 58, atomRank: 1)
!2333 = !DILocation(line: 966, column: 171, scope: !2250)
!2334 = !DILocation(line: 966, column: 176, scope: !2250, atomGroup: 59, atomRank: 2)
!2335 = !DILocation(line: 966, column: 193, scope: !2336, atomGroup: 60, atomRank: 2)
!2336 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 966, column: 188)
!2337 = !DILocation(line: 966, column: 193, scope: !2336, atomGroup: 60, atomRank: 1)
!2338 = !DILocation(line: 967, column: 34, scope: !2250)
!2339 = !DILocation(line: 967, column: 17, scope: !2250)
!2340 = !DILocation(line: 967, column: 93, scope: !2250)
!2341 = !DILocation(line: 967, column: 76, scope: !2250)
!2342 = !DILocation(line: 967, column: 135, scope: !2250)
!2343 = !DILocation(line: 967, column: 150, scope: !2250, atomGroup: 62, atomRank: 1)
!2344 = !DILocation(line: 967, column: 171, scope: !2250)
!2345 = !DILocation(line: 967, column: 176, scope: !2250, atomGroup: 63, atomRank: 2)
!2346 = !DILocation(line: 967, column: 193, scope: !2347, atomGroup: 64, atomRank: 2)
!2347 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 967, column: 188)
!2348 = !DILocation(line: 967, column: 193, scope: !2347, atomGroup: 64, atomRank: 1)
!2349 = !DILocation(line: 968, column: 52, scope: !2250)
!2350 = !DILocation(line: 968, column: 17, scope: !2250)
!2351 = !DILocation(line: 969, column: 52, scope: !2250)
!2352 = !DILocation(line: 969, column: 17, scope: !2250)
!2353 = !DILocation(line: 970, column: 17, scope: !2250)
!2354 = !DILocation(line: 970, column: 32, scope: !2250, atomGroup: 66, atomRank: 1)
!2355 = !DILocation(line: 971, column: 30, scope: !2250)
!2356 = !DILocation(line: 971, column: 35, scope: !2250, atomGroup: 67, atomRank: 2)
!2357 = !DILocation(line: 971, column: 52, scope: !2358, atomGroup: 68, atomRank: 2)
!2358 = distinct !DILexicalBlock(scope: !2250, file: !67, line: 971, column: 47)
!2359 = !DILocation(line: 971, column: 52, scope: !2358, atomGroup: 68, atomRank: 1)
!2360 = !DILocation(line: 971, column: 76, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2358, file: !67, line: 971, column: 61)
!2362 = !DILocation(line: 971, column: 81, scope: !2361, atomGroup: 69, atomRank: 2)
!2363 = !DILocation(line: 971, column: 89, scope: !2361)
!2364 = !DILocation(line: 973, column: 48, scope: !2157)
!2365 = !DILocation(line: 973, column: 13, scope: !2157)
!2366 = !DILocation(line: 974, column: 51, scope: !2157)
!2367 = !DILocation(line: 974, column: 48, scope: !2157)
!2368 = !DILocation(line: 974, column: 13, scope: !2157)
!2369 = !DILocation(line: 975, column: 16, scope: !2157)
!2370 = !DILocation(line: 975, column: 13, scope: !2157)
!2371 = !DILocation(line: 975, column: 28, scope: !2157, atomGroup: 70, atomRank: 1)
!2372 = !DILocation(line: 976, column: 26, scope: !2157)
!2373 = !DILocation(line: 976, column: 31, scope: !2157, atomGroup: 71, atomRank: 2)
!2374 = !DILocation(line: 976, column: 48, scope: !2375, atomGroup: 72, atomRank: 2)
!2375 = distinct !DILexicalBlock(scope: !2157, file: !67, line: 976, column: 43)
!2376 = !DILocation(line: 976, column: 48, scope: !2375, atomGroup: 72, atomRank: 1)
!2377 = !DILocation(line: 977, column: 9, scope: !2158)
!2378 = !DILocation(line: 977, column: 9, scope: !2157)
!2379 = !DILocation(line: 979, column: 13, scope: !2141, atomGroup: 74, atomRank: 1)
!2380 = !DILocation(line: 980, column: 13, scope: !2141, atomGroup: 75, atomRank: 1)
!2381 = !DILocation(line: 981, column: 1, scope: !2141, atomGroup: 76, atomRank: 1)
!2382 = !DISubprogram(name: "BtlCharApi_HasWeaponOut", scope: !67, file: !67, line: 82, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2383 = distinct !DISubprogram(name: "EftBlade_Spline", scope: !67, file: !67, line: 1186, type: !2384, scopeLine: 1186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2387, keyInstructions: true)
!2384 = !DISubroutineType(types: !2385)
!2385 = !{null, !2386, !2386, !3}
!2386 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !126, size: 64)
!2387 = !{!2388, !2389, !2390, !2391, !2392, !2393, !2394, !2395, !2396}
!2388 = !DILocalVariable(name: "out", arg: 1, scope: !2383, file: !67, line: 1186, type: !2386)
!2389 = !DILocalVariable(name: "p", arg: 2, scope: !2383, file: !67, line: 1186, type: !2386)
!2390 = !DILocalVariable(name: "t", arg: 3, scope: !2383, file: !67, line: 1186, type: !3)
!2391 = !DILocalVariable(name: "m0", scope: !2383, file: !67, line: 1187, type: !126)
!2392 = !DILocalVariable(name: "m1", scope: !2383, file: !67, line: 1188, type: !126)
!2393 = !DILocalVariable(name: "a", scope: !2383, file: !67, line: 1189, type: !126)
!2394 = !DILocalVariable(name: "b", scope: !2383, file: !67, line: 1190, type: !126)
!2395 = !DILocalVariable(name: "t2", scope: !2383, file: !67, line: 1191, type: !3)
!2396 = !DILocalVariable(name: "t3", scope: !2383, file: !67, line: 1192, type: !3)
!2397 = distinct !DIAssignID()
!2398 = !DILocation(line: 0, scope: !2383)
!2399 = distinct !DIAssignID()
!2400 = distinct !DIAssignID()
!2401 = distinct !DIAssignID()
!2402 = !DILocation(line: 1187, column: 5, scope: !2383)
!2403 = !DILocation(line: 1188, column: 5, scope: !2383)
!2404 = !DILocation(line: 1189, column: 5, scope: !2383)
!2405 = !DILocation(line: 1190, column: 5, scope: !2383)
!2406 = !DILocation(line: 1191, column: 16, scope: !2383, atomGroup: 1, atomRank: 2)
!2407 = !DILocation(line: 1194, column: 67, scope: !2383)
!2408 = !DILocation(line: 1194, column: 5, scope: !2383)
!2409 = !DILocation(line: 1195, column: 67, scope: !2383)
!2410 = !DILocation(line: 1195, column: 5, scope: !2383)
!2411 = !DILocation(line: 1196, column: 5, scope: !2383)
!2412 = !DILocation(line: 1197, column: 68, scope: !2383)
!2413 = !DILocation(line: 1197, column: 5, scope: !2383)
!2414 = !DILocation(line: 1198, column: 5, scope: !2383)
!2415 = !DILocation(line: 1199, column: 13, scope: !2383, atomGroup: 2, atomRank: 2)
!2416 = !DILocation(line: 1200, column: 5, scope: !2383)
!2417 = !DILocation(line: 1201, column: 5, scope: !2383)
!2418 = !DILocation(line: 1202, column: 89, scope: !2383)
!2419 = !DILocation(line: 1202, column: 110, scope: !2383)
!2420 = !DILocation(line: 1202, column: 94, scope: !2383)
!2421 = !DILocation(line: 1202, column: 115, scope: !2383)
!2422 = !DILocation(line: 1202, column: 5, scope: !2383)
!2423 = !DILocation(line: 1203, column: 93, scope: !2383)
!2424 = !DILocation(line: 1203, column: 77, scope: !2383)
!2425 = !DILocation(line: 1203, column: 98, scope: !2383)
!2426 = !DILocation(line: 1203, column: 5, scope: !2383)
!2427 = !DILocation(line: 1204, column: 77, scope: !2383)
!2428 = !DILocation(line: 1204, column: 5, scope: !2383)
!2429 = !DILocation(line: 1205, column: 5, scope: !2383)
!2430 = !DILocation(line: 1206, column: 5, scope: !2383)
!2431 = !DILocation(line: 1207, column: 95, scope: !2383)
!2432 = !DILocation(line: 1207, column: 5, scope: !2383)
!2433 = !DILocation(line: 1208, column: 5, scope: !2383)
!2434 = !DILocation(line: 1209, column: 1, scope: !2383)
!2435 = !DILocation(line: 1209, column: 1, scope: !2383, atomGroup: 3, atomRank: 1)
!2436 = distinct !DISubprogram(name: "EftBlade_Update", scope: !67, file: !67, line: 995, type: !1545, scopeLine: 995, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2437, keyInstructions: true)
!2437 = !{!2438, !2439, !2441, !2442, !2443, !2444, !2446, !2447, !2448, !2449}
!2438 = !DILocalVariable(name: "task", arg: 1, scope: !2436, file: !67, line: 995, type: !1526)
!2439 = !DILocalVariable(name: "t", scope: !2436, file: !67, line: 996, type: !2440)
!2440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1920, size: 32)
!2441 = !DILocalVariable(name: "m", scope: !2436, file: !67, line: 997, type: !924)
!2442 = !DILocalVariable(name: "a", scope: !2436, file: !67, line: 998, type: !126)
!2443 = !DILocalVariable(name: "b", scope: !2436, file: !67, line: 999, type: !126)
!2444 = !DILocalVariable(name: "blade", scope: !2436, file: !67, line: 1000, type: !2445)
!2445 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 256, align: 128, elements: !359)
!2446 = !DILocalVariable(name: "head", scope: !2436, file: !67, line: 1001, type: !119)
!2447 = !DILocalVariable(name: "tail", scope: !2436, file: !67, line: 1002, type: !119)
!2448 = !DILocalVariable(name: "i", scope: !2436, file: !67, line: 1003, type: !119)
!2449 = !DILocalVariable(name: "j", scope: !2436, file: !67, line: 1004, type: !119)
!2450 = distinct !DIAssignID()
!2451 = !DILocation(line: 0, scope: !2436)
!2452 = distinct !DIAssignID()
!2453 = distinct !DIAssignID()
!2454 = distinct !DIAssignID()
!2455 = !DILocation(line: 996, column: 46, scope: !2436)
!2456 = !DILocation(line: 996, column: 46, scope: !2436, atomGroup: 1, atomRank: 2)
!2457 = !DILocation(line: 997, column: 5, scope: !2436)
!2458 = !DILocation(line: 998, column: 5, scope: !2436)
!2459 = !DILocation(line: 999, column: 5, scope: !2436)
!2460 = !DILocation(line: 1000, column: 5, scope: !2436)
!2461 = !DILocation(line: 1000, column: 14, scope: !2436, atomGroup: 2, atomRank: 1)
!2462 = distinct !DIAssignID()
!2463 = !DILocation(line: 1001, column: 19, scope: !2436)
!2464 = !DILocation(line: 1001, column: 19, scope: !2436, atomGroup: 3, atomRank: 2)
!2465 = !DILocation(line: 1002, column: 19, scope: !2436)
!2466 = !DILocation(line: 1002, column: 19, scope: !2436, atomGroup: 4, atomRank: 2)
!2467 = !DILocation(line: 1006, column: 9, scope: !2468)
!2468 = distinct !DILexicalBlock(scope: !2436, file: !67, line: 1006, column: 9)
!2469 = !DILocation(line: 1006, column: 27, scope: !2468)
!2470 = !DILocation(line: 1006, column: 33, scope: !2468)
!2471 = !DILocation(line: 1006, column: 33, scope: !2468, atomGroup: 5, atomRank: 2)
!2472 = !DILocation(line: 1006, column: 33, scope: !2468, atomGroup: 5, atomRank: 1)
!2473 = !DILocation(line: 1009, column: 22, scope: !2474, atomGroup: 177, atomRank: 1)
!2474 = distinct !DILexicalBlock(scope: !2436, file: !67, line: 1009, column: 5)
!2475 = !DILocation(line: 1009, column: 5, scope: !2436, atomGroup: 178, atomRank: 1)
!2476 = !DILocation(line: 1010, column: 13, scope: !2477)
!2477 = distinct !DILexicalBlock(scope: !2478, file: !67, line: 1010, column: 13)
!2478 = distinct !DILexicalBlock(scope: !2474, file: !67, line: 1009, column: 51)
!2479 = !DILocation(line: 1010, column: 25, scope: !2477, atomGroup: 10, atomRank: 2)
!2480 = !DILocation(line: 1010, column: 25, scope: !2477, atomGroup: 10, atomRank: 1)
!2481 = !DILocation(line: 1011, column: 25, scope: !2482, atomGroup: 11, atomRank: 2)
!2482 = distinct !DILexicalBlock(scope: !2477, file: !67, line: 1010, column: 30)
!2483 = !DILocation(line: 1011, column: 25, scope: !2482, atomGroup: 11, atomRank: 1)
!2484 = !DILocation(line: 1012, column: 29, scope: !2485, atomGroup: 12, atomRank: 2)
!2485 = distinct !DILexicalBlock(scope: !2482, file: !67, line: 1012, column: 17)
!2486 = !DILocation(line: 1012, column: 29, scope: !2485, atomGroup: 12, atomRank: 1)
!2487 = !DILocation(line: 1013, column: 29, scope: !2488, atomGroup: 13, atomRank: 1)
!2488 = distinct !DILexicalBlock(scope: !2485, file: !67, line: 1012, column: 35)
!2489 = !DILocation(line: 1014, column: 25, scope: !2488, atomGroup: 14, atomRank: 1)
!2490 = !DILocation(line: 1015, column: 13, scope: !2488)
!2491 = !DILocation(line: 1009, column: 38, scope: !2474)
!2492 = !DILocation(line: 1009, column: 43, scope: !2474, atomGroup: 15, atomRank: 2)
!2493 = !DILocation(line: 1009, column: 22, scope: !2474, atomGroup: 8, atomRank: 1)
!2494 = !DILocation(line: 1009, column: 5, scope: !2436, atomGroup: 9, atomRank: 1)
!2495 = distinct !{!2495, !2496, !2497}
!2496 = !DILocation(line: 1009, column: 5, scope: !2436)
!2497 = !DILocation(line: 1017, column: 5, scope: !2436)
!2498 = !DILocation(line: 1018, column: 36, scope: !2499)
!2499 = distinct !DILexicalBlock(scope: !2436, file: !67, line: 1018, column: 9)
!2500 = !DILocation(line: 1018, column: 9, scope: !2499)
!2501 = !DILocation(line: 1018, column: 9, scope: !2499, atomGroup: 17, atomRank: 2)
!2502 = !DILocation(line: 1018, column: 9, scope: !2499, atomGroup: 17, atomRank: 1)
!2503 = !DILocation(line: 1020, column: 33, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2505, file: !67, line: 1020, column: 17)
!2505 = distinct !DILexicalBlock(scope: !2506, file: !67, line: 1019, column: 33)
!2506 = distinct !DILexicalBlock(scope: !2507, file: !67, line: 1019, column: 9)
!2507 = distinct !DILexicalBlock(scope: !2499, file: !67, line: 1018, column: 44)
!2508 = !DILocation(line: 1020, column: 65, scope: !2504)
!2509 = !DILocation(line: 1020, column: 42, scope: !2504)
!2510 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 21, atomRank: 2)
!2511 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 21, atomRank: 1)
!2512 = !DILocation(line: 1021, column: 17, scope: !2513)
!2513 = distinct !DILexicalBlock(scope: !2504, file: !67, line: 1020, column: 73)
!2514 = !DILocation(line: 1022, column: 17, scope: !2513)
!2515 = !DILocation(line: 1023, column: 13, scope: !2513)
!2516 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 181, atomRank: 2)
!2517 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 181, atomRank: 1)
!2518 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 185, atomRank: 2)
!2519 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 185, atomRank: 1)
!2520 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 189, atomRank: 2)
!2521 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 189, atomRank: 1)
!2522 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 193, atomRank: 2)
!2523 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 193, atomRank: 1)
!2524 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 197, atomRank: 2)
!2525 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 197, atomRank: 1)
!2526 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 201, atomRank: 2)
!2527 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 201, atomRank: 1)
!2528 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 205, atomRank: 2)
!2529 = !DILocation(line: 1020, column: 39, scope: !2504, atomGroup: 205, atomRank: 1)
!2530 = !DILocation(line: 1025, column: 34, scope: !2507)
!2531 = !DILocation(line: 1025, column: 9, scope: !2507)
!2532 = !DILocation(line: 1026, column: 9, scope: !2507)
!2533 = !DILocation(line: 1027, column: 9, scope: !2507)
!2534 = !DILocation(line: 1028, column: 27, scope: !2507)
!2535 = !DILocation(line: 1028, column: 39, scope: !2507)
!2536 = !DILocation(line: 1028, column: 9, scope: !2507)
!2537 = !DILocation(line: 1029, column: 5, scope: !2507)
!2538 = !DILocation(line: 1030, column: 12, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2499, file: !67, line: 1029, column: 12)
!2540 = !DILocation(line: 1030, column: 19, scope: !2539, atomGroup: 24, atomRank: 1)
!2541 = !DILocation(line: 1032, column: 1, scope: !2436)
!2542 = !DILocation(line: 1032, column: 1, scope: !2436, atomGroup: 25, atomRank: 1)
!2543 = !DISubprogram(name: "Battle_GetWork", scope: !67, file: !67, line: 70, type: !2544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2544 = !DISubroutineType(types: !2545)
!2545 = !{!2546}
!2546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2547, size: 64)
!2547 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaBattleWork", file: !67, line: 13, baseType: !2548)
!2548 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaBattleWork", file: !67, line: 10, size: 53184, elements: !2549)
!2549 = !{!2550, !2554}
!2550 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2548, file: !67, line: 11, baseType: !2551, size: 53120)
!2551 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 53120, elements: !2552)
!2552 = !{!2553}
!2553 = !DISubrange(count: 6640)
!2554 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2548, file: !67, line: 12, baseType: !28, size: 64, offset: 53120)
!2555 = !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !67, file: !67, line: 79, type: !2556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2556 = !DISubroutineType(types: !2557)
!2557 = !{null, !119, !119, !923}
!2558 = distinct !DISubprogram(name: "EftBlade_Draw", scope: !67, file: !67, line: 1040, type: !1545, scopeLine: 1040, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2559, keyInstructions: true)
!2559 = !{!2560, !2561, !2562, !2564, !2565, !2567, !2568, !2576, !2578, !2579, !2580, !2581, !2582, !2583, !2584, !2585, !2586, !2587, !2591, !2592, !2593, !2594, !2595}
!2560 = !DILocalVariable(name: "task", arg: 1, scope: !2558, file: !67, line: 1040, type: !1526)
!2561 = !DILocalVariable(name: "t", scope: !2558, file: !67, line: 1041, type: !2440)
!2562 = !DILocalVariable(name: "uv", scope: !2558, file: !67, line: 1042, type: !2563)
!2563 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 384, align: 128, elements: !89)
!2564 = !DILocalVariable(name: "pos", scope: !2558, file: !67, line: 1043, type: !2563)
!2565 = !DILocalVariable(name: "scr", scope: !2558, file: !67, line: 1044, type: !2566)
!2566 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1073, size: 384, elements: !89)
!2567 = !DILocalVariable(name: "stq", scope: !2558, file: !67, line: 1045, type: !2563)
!2568 = !DILocalVariable(name: "col", scope: !2558, file: !67, line: 1046, type: !2569)
!2569 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAaIVec", file: !17, line: 260, baseType: !2570)
!2570 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAaIVec", file: !17, line: 258, size: 128, elements: !2571)
!2571 = !{!2572, !2573, !2574, !2575}
!2572 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2570, file: !17, line: 259, baseType: !119, size: 32)
!2573 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2570, file: !17, line: 259, baseType: !119, size: 32, offset: 32)
!2574 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2570, file: !17, line: 259, baseType: !119, size: 32, offset: 64)
!2575 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2570, file: !17, line: 259, baseType: !119, size: 32, offset: 96)
!2576 = !DILocalVariable(name: "alpha", scope: !2558, file: !67, line: 1047, type: !2577)
!2577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 96, elements: !89)
!2578 = !DILocalVariable(name: "head", scope: !2558, file: !67, line: 1048, type: !119)
!2579 = !DILocalVariable(name: "p3", scope: !2558, file: !67, line: 1049, type: !119)
!2580 = !DILocalVariable(name: "p2", scope: !2558, file: !67, line: 1050, type: !119)
!2581 = !DILocalVariable(name: "p1", scope: !2558, file: !67, line: 1051, type: !119)
!2582 = !DILocalVariable(name: "p4", scope: !2558, file: !67, line: 1052, type: !119)
!2583 = !DILocalVariable(name: "i", scope: !2558, file: !67, line: 1053, type: !119)
!2584 = !DILocalVariable(name: "def", scope: !2558, file: !67, line: 1054, type: !1961)
!2585 = !DILocalVariable(name: "aScale", scope: !2558, file: !67, line: 1055, type: !3)
!2586 = !DILocalVariable(name: "k", scope: !2558, file: !67, line: 1056, type: !119)
!2587 = !DILocalVariable(name: "p", scope: !2588, file: !67, line: 1083, type: !72)
!2588 = distinct !DILexicalBlock(scope: !2589, file: !67, line: 1082, column: 33)
!2589 = distinct !DILexicalBlock(scope: !2590, file: !67, line: 1082, column: 9)
!2590 = distinct !DILexicalBlock(scope: !2558, file: !67, line: 1074, column: 23)
!2591 = !DILocalVariable(name: "e", scope: !2588, file: !67, line: 1084, type: !1121)
!2592 = !DILocalVariable(name: "abe", scope: !2588, file: !67, line: 1085, type: !119)
!2593 = !DILocalVariable(name: "layer", scope: !2588, file: !67, line: 1086, type: !119)
!2594 = !DILocalVariable(name: "l", scope: !2588, file: !67, line: 1087, type: !119)
!2595 = !DILocalVariable(name: "z", scope: !2588, file: !67, line: 1088, type: !119)
!2596 = distinct !DIAssignID()
!2597 = !DILocation(line: 0, scope: !2558)
!2598 = distinct !DIAssignID()
!2599 = distinct !DIAssignID()
!2600 = distinct !DIAssignID()
!2601 = !DILocation(line: 1041, column: 46, scope: !2558)
!2602 = !DILocation(line: 1041, column: 46, scope: !2558, atomGroup: 1, atomRank: 2)
!2603 = !DILocation(line: 1042, column: 5, scope: !2558)
!2604 = !DILocation(line: 1042, column: 14, scope: !2558, atomGroup: 2, atomRank: 1)
!2605 = distinct !DIAssignID()
!2606 = !DILocation(line: 1042, column: 14, scope: !2558)
!2607 = distinct !DIAssignID()
!2608 = distinct !DIAssignID()
!2609 = distinct !DIAssignID()
!2610 = distinct !DIAssignID()
!2611 = distinct !DIAssignID()
!2612 = !DILocation(line: 1043, column: 5, scope: !2558)
!2613 = !DILocation(line: 1044, column: 5, scope: !2558)
!2614 = !DILocation(line: 1045, column: 5, scope: !2558)
!2615 = !DILocation(line: 1048, column: 19, scope: !2558)
!2616 = !DILocation(line: 1048, column: 19, scope: !2558, atomGroup: 3, atomRank: 2)
!2617 = !DILocation(line: 1051, column: 20, scope: !2558)
!2618 = !DILocation(line: 1051, column: 28, scope: !2558, atomGroup: 6, atomRank: 2)
!2619 = !DILocation(line: 1053, column: 16, scope: !2558)
!2620 = !DILocation(line: 1053, column: 16, scope: !2558, atomGroup: 8, atomRank: 2)
!2621 = !DILocation(line: 1058, column: 32, scope: !2622)
!2622 = distinct !DILexicalBlock(scope: !2558, file: !67, line: 1058, column: 9)
!2623 = !DILocation(line: 1058, column: 9, scope: !2622)
!2624 = !DILocation(line: 1058, column: 9, scope: !2622, atomGroup: 9, atomRank: 2)
!2625 = !DILocation(line: 1058, column: 9, scope: !2622, atomGroup: 9, atomRank: 1)
!2626 = !DILocation(line: 1052, column: 20, scope: !2558)
!2627 = !DILocation(line: 1052, column: 28, scope: !2558, atomGroup: 7, atomRank: 2)
!2628 = !DILocation(line: 1050, column: 20, scope: !2558)
!2629 = !DILocation(line: 1050, column: 28, scope: !2558, atomGroup: 5, atomRank: 2)
!2630 = !DILocation(line: 1049, column: 20, scope: !2558)
!2631 = !DILocation(line: 1049, column: 28, scope: !2558, atomGroup: 4, atomRank: 2)
!2632 = !DILocation(line: 1061, column: 14, scope: !2633, atomGroup: 11, atomRank: 2)
!2633 = distinct !DILexicalBlock(scope: !2558, file: !67, line: 1061, column: 9)
!2634 = !DILocation(line: 1061, column: 19, scope: !2633, atomGroup: 11, atomRank: 1)
!2635 = !DILocation(line: 1065, column: 31, scope: !2558)
!2636 = !DILocation(line: 1065, column: 11, scope: !2558, atomGroup: 17, atomRank: 3)
!2637 = !DILocation(line: 1065, column: 11, scope: !2558, atomGroup: 17, atomRank: 2)
!2638 = !DILocation(line: 1066, column: 13, scope: !2639, atomGroup: 18, atomRank: 2)
!2639 = distinct !DILexicalBlock(scope: !2558, file: !67, line: 1066, column: 9)
!2640 = !DILocation(line: 1066, column: 13, scope: !2639, atomGroup: 18, atomRank: 1)
!2641 = !DILocation(line: 1072, column: 24, scope: !2558)
!2642 = !DILocation(line: 1072, column: 24, scope: !2558, atomGroup: 23, atomRank: 3)
!2643 = !DILocation(line: 1072, column: 13, scope: !2558, atomGroup: 23, atomRank: 2)
!2644 = !DILocation(line: 1073, column: 14, scope: !2558)
!2645 = !DILocation(line: 1073, column: 25, scope: !2558, atomGroup: 24, atomRank: 2)
!2646 = !DILocation(line: 1071, column: 24, scope: !2558)
!2647 = !DILocation(line: 1071, column: 24, scope: !2558, atomGroup: 22, atomRank: 3)
!2648 = !DILocation(line: 1071, column: 13, scope: !2558, atomGroup: 22, atomRank: 2)
!2649 = !DILocation(line: 1070, column: 24, scope: !2558)
!2650 = !DILocation(line: 1070, column: 24, scope: !2558, atomGroup: 21, atomRank: 3)
!2651 = !DILocation(line: 1070, column: 13, scope: !2558, atomGroup: 21, atomRank: 2)
!2652 = !DILocation(line: 1069, column: 18, scope: !2558)
!2653 = !DILocation(line: 1069, column: 24, scope: !2558, atomGroup: 20, atomRank: 3)
!2654 = !DILocation(line: 1069, column: 13, scope: !2558, atomGroup: 20, atomRank: 2)
!2655 = !DILocation(line: 1074, column: 5, scope: !2558, atomGroup: 245, atomRank: 1)
!2656 = !DILocation(line: 1075, column: 16, scope: !2590)
!2657 = !DILocation(line: 1075, column: 21, scope: !2590, atomGroup: 27, atomRank: 2)
!2658 = !DILocation(line: 1076, column: 15, scope: !2659, atomGroup: 28, atomRank: 2)
!2659 = distinct !DILexicalBlock(scope: !2590, file: !67, line: 1076, column: 13)
!2660 = !DILocation(line: 1076, column: 15, scope: !2659, atomGroup: 28, atomRank: 1)
!2661 = !DILocation(line: 1079, column: 13, scope: !2662)
!2662 = distinct !DILexicalBlock(scope: !2590, file: !67, line: 1079, column: 13)
!2663 = !DILocation(line: 1079, column: 25, scope: !2662, atomGroup: 30, atomRank: 2)
!2664 = !DILocation(line: 1079, column: 25, scope: !2662, atomGroup: 30, atomRank: 1)
!2665 = !DILocation(line: 1074, column: 14, scope: !2558, atomGroup: 25, atomRank: 1)
!2666 = !DILocation(line: 1074, column: 5, scope: !2558, atomGroup: 26, atomRank: 1)
!2667 = !DILocation(line: 1082, column: 9, scope: !2590, atomGroup: 243, atomRank: 1)
!2668 = !DILocation(line: 0, scope: !2588)
!2669 = !DILocation(line: 1090, column: 19, scope: !2670, atomGroup: 36, atomRank: 1)
!2670 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1090, column: 17)
!2671 = !DILocation(line: 1091, column: 17, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2670, file: !67, line: 1090, column: 24)
!2673 = !DILocation(line: 1092, column: 17, scope: !2672)
!2674 = !DILocation(line: 1093, column: 17, scope: !2672)
!2675 = !DILocation(line: 1094, column: 25, scope: !2672, atomGroup: 37, atomRank: 1)
!2676 = distinct !DIAssignID()
!2677 = !DILocation(line: 1095, column: 25, scope: !2672, atomGroup: 38, atomRank: 1)
!2678 = distinct !DIAssignID()
!2679 = !DILocation(line: 1096, column: 25, scope: !2672, atomGroup: 39, atomRank: 1)
!2680 = distinct !DIAssignID()
!2681 = !DILocation(line: 1097, column: 25, scope: !2672, atomGroup: 40, atomRank: 1)
!2682 = distinct !DIAssignID()
!2683 = !DILocation(line: 1098, column: 25, scope: !2672, atomGroup: 41, atomRank: 1)
!2684 = distinct !DIAssignID()
!2685 = !DILocation(line: 1099, column: 25, scope: !2672, atomGroup: 42, atomRank: 1)
!2686 = distinct !DIAssignID()
!2687 = !DILocation(line: 1100, column: 28, scope: !2672, atomGroup: 43, atomRank: 2)
!2688 = !DILocation(line: 1148, column: 31, scope: !2588)
!2689 = !DILocation(line: 1103, column: 13, scope: !2672)
!2690 = !DILocation(line: 1104, column: 17, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2670, file: !67, line: 1103, column: 20)
!2692 = !DILocation(line: 1105, column: 17, scope: !2691)
!2693 = !DILocation(line: 1106, column: 17, scope: !2691)
!2694 = !DILocation(line: 1107, column: 25, scope: !2691, atomGroup: 46, atomRank: 1)
!2695 = distinct !DIAssignID()
!2696 = !DILocation(line: 1108, column: 25, scope: !2691, atomGroup: 47, atomRank: 1)
!2697 = distinct !DIAssignID()
!2698 = !DILocation(line: 1109, column: 25, scope: !2691, atomGroup: 48, atomRank: 1)
!2699 = distinct !DIAssignID()
!2700 = !DILocation(line: 1110, column: 25, scope: !2691, atomGroup: 49, atomRank: 1)
!2701 = distinct !DIAssignID()
!2702 = !DILocation(line: 1111, column: 25, scope: !2691, atomGroup: 50, atomRank: 1)
!2703 = distinct !DIAssignID()
!2704 = !DILocation(line: 1112, column: 25, scope: !2691, atomGroup: 51, atomRank: 1)
!2705 = distinct !DIAssignID()
!2706 = !DILocation(line: 1113, column: 28, scope: !2691, atomGroup: 52, atomRank: 2)
!2707 = !DILocation(line: 1114, column: 28, scope: !2691, atomGroup: 53, atomRank: 2)
!2708 = !DILocation(line: 1143, column: 31, scope: !2588)
!2709 = !DILocation(line: 1153, column: 31, scope: !2588)
!2710 = !DILocation(line: 0, scope: !2670)
!2711 = !DILocation(line: 1117, column: 22, scope: !2588, atomGroup: 55, atomRank: 1)
!2712 = distinct !DIAssignID()
!2713 = !DILocation(line: 1118, column: 22, scope: !2588, atomGroup: 56, atomRank: 1)
!2714 = distinct !DIAssignID()
!2715 = !DILocation(line: 1119, column: 22, scope: !2588, atomGroup: 57, atomRank: 1)
!2716 = distinct !DIAssignID()
!2717 = !DILocation(line: 1120, column: 69, scope: !2588)
!2718 = !DILocation(line: 1120, column: 82, scope: !2588)
!2719 = !DILocation(line: 1120, column: 68, scope: !2588)
!2720 = !DILocation(line: 1120, column: 13, scope: !2588)
!2721 = !DILocalVariable(name: "p", arg: 1, scope: !2722, file: !67, line: 1258, type: !1072)
!2722 = distinct !DISubprogram(name: "EftBlade_IsClipped", scope: !67, file: !67, line: 1258, type: !1070, scopeLine: 1258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2723, keyInstructions: true)
!2723 = !{!2721, !2724}
!2724 = !DILocalVariable(name: "r", scope: !2722, file: !67, line: 1259, type: !119)
!2725 = !DILocation(line: 0, scope: !2722, inlinedAt: !2726)
!2726 = distinct !DILocation(line: 1121, column: 17, scope: !2727)
!2727 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1121, column: 17)
!2728 = !DILocation(line: 1261, column: 12, scope: !2729, inlinedAt: !2726)
!2729 = distinct !DILexicalBlock(scope: !2722, file: !67, line: 1261, column: 9)
!2730 = !DILocation(line: 1261, column: 14, scope: !2729, inlinedAt: !2726, atomGroup: 1, atomRank: 2)
!2731 = !DILocation(line: 1261, column: 14, scope: !2729, inlinedAt: !2726, atomGroup: 1, atomRank: 1)
!2732 = !DILocation(line: 1264, column: 12, scope: !2733, inlinedAt: !2726)
!2733 = distinct !DILexicalBlock(scope: !2722, file: !67, line: 1264, column: 9)
!2734 = !DILocation(line: 1264, column: 14, scope: !2733, inlinedAt: !2726, atomGroup: 3, atomRank: 1)
!2735 = !DILocation(line: 1270, column: 12, scope: !2722, inlinedAt: !2726)
!2736 = !DILocation(line: 1271, column: 14, scope: !2737, inlinedAt: !2726, atomGroup: 8, atomRank: 1)
!2737 = distinct !DILexicalBlock(scope: !2722, file: !67, line: 1271, column: 9)
!2738 = !DILocation(line: 0, scope: !2722, inlinedAt: !2739)
!2739 = distinct !DILocation(line: 1124, column: 17, scope: !2740)
!2740 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1124, column: 17)
!2741 = !DILocation(line: 1121, column: 17, scope: !2727, atomGroup: 58, atomRank: 1)
!2742 = !DILocation(line: 1264, column: 12, scope: !2733, inlinedAt: !2739)
!2743 = !DILocation(line: 1264, column: 14, scope: !2733, inlinedAt: !2739, atomGroup: 3, atomRank: 1)
!2744 = !DILocation(line: 1270, column: 12, scope: !2722, inlinedAt: !2739)
!2745 = !DILocation(line: 1271, column: 14, scope: !2737, inlinedAt: !2739, atomGroup: 8, atomRank: 1)
!2746 = !DILocation(line: 0, scope: !2722, inlinedAt: !2747)
!2747 = distinct !DILocation(line: 1127, column: 17, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1127, column: 17)
!2749 = !DILocation(line: 1124, column: 17, scope: !2740, atomGroup: 60, atomRank: 1)
!2750 = !DILocation(line: 1264, column: 12, scope: !2733, inlinedAt: !2747)
!2751 = !DILocation(line: 1264, column: 14, scope: !2733, inlinedAt: !2747, atomGroup: 3, atomRank: 1)
!2752 = !DILocation(line: 1270, column: 12, scope: !2722, inlinedAt: !2747)
!2753 = !DILocation(line: 1271, column: 14, scope: !2737, inlinedAt: !2747, atomGroup: 8, atomRank: 1)
!2754 = !DILocation(line: 1127, column: 17, scope: !2748, atomGroup: 62, atomRank: 1)
!2755 = !DILocation(line: 1130, column: 51, scope: !2588, atomGroup: 64, atomRank: 2)
!2756 = !DILocation(line: 1131, column: 47, scope: !2588, atomGroup: 65, atomRank: 2)
!2757 = !DILocation(line: 1131, column: 20, scope: !2588, atomGroup: 65, atomRank: 1)
!2758 = !DILocation(line: 1132, column: 26, scope: !2588, atomGroup: 66, atomRank: 2)
!2759 = !DILocation(line: 1133, column: 57, scope: !2588)
!2760 = !DILocalVariable(name: "type", arg: 1, scope: !2761, file: !67, line: 1035, type: !119)
!2761 = distinct !DISubprogram(name: "EftBlade_MakePrim", scope: !67, file: !67, line: 1035, type: !2762, scopeLine: 1035, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2764, keyInstructions: true)
!2762 = !DISubroutineType(types: !2763)
!2763 = !{!28, !119, !119, !119}
!2764 = !{!2760, !2765, !2766}
!2765 = !DILocalVariable(name: "abe", arg: 2, scope: !2761, file: !67, line: 1035, type: !119)
!2766 = !DILocalVariable(name: "ctx", arg: 3, scope: !2761, file: !67, line: 1035, type: !119)
!2767 = !DILocation(line: 0, scope: !2761, inlinedAt: !2768)
!2768 = distinct !DILocation(line: 1133, column: 23, scope: !2588)
!2769 = !DILocation(line: 1036, column: 46, scope: !2761, inlinedAt: !2768, atomGroup: 1, atomRank: 2)
!2770 = !DILocation(line: 1133, column: 16, scope: !2588)
!2771 = !DILocation(line: 1133, column: 21, scope: !2588, atomGroup: 67, atomRank: 1)
!2772 = !DILocation(line: 1134, column: 23, scope: !2588, atomGroup: 68, atomRank: 1)
!2773 = !DILocation(line: 1135, column: 16, scope: !2588)
!2774 = !DILocation(line: 1135, column: 21, scope: !2588, atomGroup: 69, atomRank: 1)
!2775 = !DILocation(line: 1136, column: 16, scope: !2588)
!2776 = !DILocation(line: 1136, column: 21, scope: !2588, atomGroup: 70, atomRank: 1)
!2777 = !DILocation(line: 1137, column: 16, scope: !2588)
!2778 = !DILocation(line: 1137, column: 23, scope: !2588, atomGroup: 71, atomRank: 1)
!2779 = !DILocation(line: 1138, column: 16, scope: !2588)
!2780 = !DILocation(line: 1138, column: 21, scope: !2588, atomGroup: 72, atomRank: 1)
!2781 = !DILocation(line: 1139, column: 16, scope: !2588)
!2782 = !DILocation(line: 1139, column: 21, scope: !2588, atomGroup: 73, atomRank: 1)
!2783 = !DILocation(line: 1140, column: 16, scope: !2588)
!2784 = !DILocation(line: 1140, column: 29, scope: !2588, atomGroup: 74, atomRank: 1)
!2785 = !DILocation(line: 1141, column: 27, scope: !2588)
!2786 = !DILocation(line: 1141, column: 29, scope: !2588, atomGroup: 75, atomRank: 1)
!2787 = !DILocation(line: 1142, column: 27, scope: !2588)
!2788 = !DILocation(line: 1142, column: 29, scope: !2588, atomGroup: 76, atomRank: 1)
!2789 = !DILocation(line: 1143, column: 45, scope: !2588, atomGroup: 77, atomRank: 3)
!2790 = !DILocation(line: 1143, column: 31, scope: !2588, atomGroup: 77, atomRank: 2)
!2791 = !DILocation(line: 1143, column: 27, scope: !2588)
!2792 = !DILocation(line: 1143, column: 29, scope: !2588, atomGroup: 77, atomRank: 1)
!2793 = !DILocation(line: 1144, column: 27, scope: !2588)
!2794 = !DILocation(line: 1144, column: 29, scope: !2588, atomGroup: 78, atomRank: 1)
!2795 = !DILocation(line: 1145, column: 13, scope: !2588)
!2796 = !DILocation(line: 1145, column: 29, scope: !2588, atomGroup: 79, atomRank: 1)
!2797 = !DILocation(line: 1146, column: 27, scope: !2588)
!2798 = !DILocation(line: 1146, column: 29, scope: !2588, atomGroup: 80, atomRank: 1)
!2799 = !DILocation(line: 1147, column: 27, scope: !2588)
!2800 = !DILocation(line: 1147, column: 29, scope: !2588, atomGroup: 81, atomRank: 1)
!2801 = !DILocation(line: 1148, column: 45, scope: !2588, atomGroup: 82, atomRank: 3)
!2802 = !DILocation(line: 1148, column: 31, scope: !2588, atomGroup: 82, atomRank: 2)
!2803 = !DILocation(line: 1148, column: 27, scope: !2588)
!2804 = !DILocation(line: 1148, column: 29, scope: !2588, atomGroup: 82, atomRank: 1)
!2805 = !DILocation(line: 1149, column: 27, scope: !2588)
!2806 = !DILocation(line: 1149, column: 29, scope: !2588, atomGroup: 83, atomRank: 1)
!2807 = !DILocation(line: 1150, column: 13, scope: !2588)
!2808 = !DILocation(line: 1150, column: 29, scope: !2588, atomGroup: 84, atomRank: 1)
!2809 = !DILocation(line: 1151, column: 27, scope: !2588)
!2810 = !DILocation(line: 1151, column: 29, scope: !2588, atomGroup: 85, atomRank: 1)
!2811 = !DILocation(line: 1152, column: 27, scope: !2588)
!2812 = !DILocation(line: 1152, column: 29, scope: !2588, atomGroup: 86, atomRank: 1)
!2813 = !DILocation(line: 1153, column: 45, scope: !2588, atomGroup: 87, atomRank: 3)
!2814 = !DILocation(line: 1153, column: 31, scope: !2588, atomGroup: 87, atomRank: 2)
!2815 = !DILocation(line: 1153, column: 27, scope: !2588)
!2816 = !DILocation(line: 1153, column: 29, scope: !2588, atomGroup: 87, atomRank: 1)
!2817 = !DILocation(line: 1155, column: 27, scope: !2588)
!2818 = !DILocation(line: 1155, column: 29, scope: !2588, atomGroup: 89, atomRank: 1)
!2819 = !DILocation(line: 1156, column: 19, scope: !2820, atomGroup: 90, atomRank: 1)
!2820 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1156, column: 17)
!2821 = !DILocation(line: 1159, column: 36, scope: !2588)
!2822 = !DILocation(line: 1159, column: 21, scope: !2588)
!2823 = !DILocation(line: 1159, column: 27, scope: !2588)
!2824 = !DILocation(line: 1159, column: 27, scope: !2588, atomGroup: 92, atomRank: 2)
!2825 = !DILocation(line: 1159, column: 27, scope: !2588, atomGroup: 92, atomRank: 1)
!2826 = !DILocation(line: 1160, column: 36, scope: !2588)
!2827 = !DILocation(line: 1160, column: 27, scope: !2588)
!2828 = !DILocation(line: 1160, column: 27, scope: !2588, atomGroup: 93, atomRank: 2)
!2829 = !DILocation(line: 1160, column: 27, scope: !2588, atomGroup: 93, atomRank: 1)
!2830 = !DILocation(line: 1161, column: 36, scope: !2588)
!2831 = !DILocation(line: 1161, column: 27, scope: !2588)
!2832 = !DILocation(line: 1161, column: 27, scope: !2588, atomGroup: 94, atomRank: 2)
!2833 = !DILocation(line: 1162, column: 27, scope: !2588, atomGroup: 95, atomRank: 2)
!2834 = !DILocation(line: 1162, column: 27, scope: !2588, atomGroup: 95, atomRank: 1)
!2835 = !DILocation(line: 1163, column: 36, scope: !2588)
!2836 = !DILocation(line: 1163, column: 21, scope: !2588)
!2837 = !DILocation(line: 1163, column: 27, scope: !2588)
!2838 = !DILocation(line: 1163, column: 27, scope: !2588, atomGroup: 96, atomRank: 2)
!2839 = !DILocation(line: 1163, column: 27, scope: !2588, atomGroup: 96, atomRank: 1)
!2840 = !DILocation(line: 1164, column: 36, scope: !2588)
!2841 = !DILocation(line: 1164, column: 27, scope: !2588)
!2842 = !DILocation(line: 1164, column: 27, scope: !2588, atomGroup: 97, atomRank: 2)
!2843 = !DILocation(line: 1164, column: 27, scope: !2588, atomGroup: 97, atomRank: 1)
!2844 = !DILocation(line: 1165, column: 36, scope: !2588)
!2845 = !DILocation(line: 1165, column: 27, scope: !2588)
!2846 = !DILocation(line: 1165, column: 27, scope: !2588, atomGroup: 98, atomRank: 2)
!2847 = !DILocation(line: 1166, column: 27, scope: !2588, atomGroup: 99, atomRank: 2)
!2848 = !DILocation(line: 1166, column: 27, scope: !2588, atomGroup: 99, atomRank: 1)
!2849 = !DILocation(line: 1167, column: 36, scope: !2588)
!2850 = !DILocation(line: 1167, column: 21, scope: !2588)
!2851 = !DILocation(line: 1167, column: 27, scope: !2588)
!2852 = !DILocation(line: 1167, column: 27, scope: !2588, atomGroup: 100, atomRank: 2)
!2853 = !DILocation(line: 1167, column: 27, scope: !2588, atomGroup: 100, atomRank: 1)
!2854 = !DILocation(line: 1168, column: 36, scope: !2588)
!2855 = !DILocation(line: 1168, column: 27, scope: !2588)
!2856 = !DILocation(line: 1168, column: 27, scope: !2588, atomGroup: 101, atomRank: 2)
!2857 = !DILocation(line: 1168, column: 27, scope: !2588, atomGroup: 101, atomRank: 1)
!2858 = !DILocation(line: 1169, column: 36, scope: !2588)
!2859 = !DILocation(line: 1169, column: 27, scope: !2588)
!2860 = !DILocation(line: 1169, column: 27, scope: !2588, atomGroup: 102, atomRank: 2)
!2861 = !DILocation(line: 1170, column: 27, scope: !2588, atomGroup: 103, atomRank: 2)
!2862 = !DILocation(line: 1170, column: 27, scope: !2588, atomGroup: 103, atomRank: 1)
!2863 = !DILocation(line: 1171, column: 24, scope: !2588)
!2864 = !DILocation(line: 1171, column: 26, scope: !2588, atomGroup: 104, atomRank: 2)
!2865 = !DILocation(line: 1172, column: 19, scope: !2866, atomGroup: 105, atomRank: 2)
!2866 = distinct !DILexicalBlock(scope: !2588, file: !67, line: 1172, column: 17)
!2867 = !DILocation(line: 1172, column: 19, scope: !2866, atomGroup: 105, atomRank: 1)
!2868 = !DILocation(line: 1173, column: 22, scope: !2869)
!2869 = distinct !DILexicalBlock(scope: !2866, file: !67, line: 1172, column: 24)
!2870 = !DILocation(line: 1174, column: 13, scope: !2869)
!2871 = !DILocation(line: 1174, column: 26, scope: !2872, atomGroup: 107, atomRank: 2)
!2872 = distinct !DILexicalBlock(scope: !2866, file: !67, line: 1174, column: 24)
!2873 = !DILocation(line: 0, scope: !2872)
!2874 = !DILocation(line: 1174, column: 26, scope: !2872, atomGroup: 107, atomRank: 1)
!2875 = !DILocation(line: 1175, column: 22, scope: !2876)
!2876 = distinct !DILexicalBlock(scope: !2872, file: !67, line: 1174, column: 37)
!2877 = !DILocation(line: 1176, column: 13, scope: !2876)
!2878 = !DILocation(line: 1177, column: 22, scope: !2879)
!2879 = distinct !DILexicalBlock(scope: !2872, file: !67, line: 1176, column: 20)
!2880 = !DILocation(line: 0, scope: !2866)
!2881 = !DILocation(line: 1179, column: 16, scope: !2588)
!2882 = !DILocation(line: 1179, column: 22, scope: !2588)
!2883 = !DILocation(line: 1179, column: 27, scope: !2588, atomGroup: 110, atomRank: 1)
!2884 = !DILocation(line: 1180, column: 21, scope: !2588, atomGroup: 111, atomRank: 1)
!2885 = !DILocation(line: 1181, column: 9, scope: !2589)
!2886 = !DILocation(line: 1082, column: 9, scope: !2590, atomGroup: 34, atomRank: 1)
!2887 = distinct !{!2887, !2888, !2889}
!2888 = !DILocation(line: 1082, column: 9, scope: !2590)
!2889 = !DILocation(line: 1181, column: 9, scope: !2590)
!2890 = !DILocation(line: 1183, column: 1, scope: !2558)
!2891 = !DILocation(line: 1183, column: 1, scope: !2558, atomGroup: 114, atomRank: 1)
!2892 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !67, file: !67, line: 80, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2893 = distinct !DISubprogram(name: "EftBlade_GetColor", scope: !67, file: !67, line: 1227, type: !2894, scopeLine: 1227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2897, keyInstructions: true)
!2894 = !DISubroutineType(types: !2895)
!2895 = !{!3, !2896}
!2896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2569, size: 64)
!2897 = !{!2898, !2899}
!2898 = !DILocalVariable(name: "out", arg: 1, scope: !2893, file: !67, line: 1227, type: !2896)
!2899 = !DILocalVariable(name: "c", scope: !2893, file: !67, line: 1228, type: !64)
!2900 = !DILocation(line: 0, scope: !2893)
!2901 = !DILocation(line: 1230, column: 9, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2893, file: !67, line: 1230, column: 9)
!2903 = !DILocation(line: 1230, column: 19, scope: !2902, atomGroup: 2, atomRank: 2)
!2904 = !DILocation(line: 1230, column: 24, scope: !2902, atomGroup: 2, atomRank: 1)
!2905 = !DILocation(line: 1230, column: 38, scope: !2902)
!2906 = !DILocation(line: 1230, column: 44, scope: !2902, atomGroup: 3, atomRank: 2)
!2907 = !DILocation(line: 1230, column: 24, scope: !2902, atomGroup: 3, atomRank: 1)
!2908 = !DILocation(line: 1231, column: 16, scope: !2909, atomGroup: 4, atomRank: 1)
!2909 = distinct !DILexicalBlock(scope: !2902, file: !67, line: 1230, column: 50)
!2910 = !DILocation(line: 1232, column: 14, scope: !2909)
!2911 = !DILocation(line: 1232, column: 16, scope: !2909, atomGroup: 5, atomRank: 1)
!2912 = !DILocation(line: 1233, column: 14, scope: !2909)
!2913 = !DILocation(line: 1233, column: 16, scope: !2909, atomGroup: 6, atomRank: 1)
!2914 = !DILocation(line: 1234, column: 14, scope: !2909)
!2915 = !DILocation(line: 1234, column: 16, scope: !2909, atomGroup: 7, atomRank: 1)
!2916 = !DILocation(line: 1235, column: 9, scope: !2909, atomGroup: 8, atomRank: 1)
!2917 = !DILocation(line: 1238, column: 14, scope: !2893, atomGroup: 10, atomRank: 3)
!2918 = !DILocation(line: 1238, column: 14, scope: !2893, atomGroup: 10, atomRank: 2)
!2919 = !DILocation(line: 1238, column: 12, scope: !2893, atomGroup: 10, atomRank: 1)
!2920 = !DILocation(line: 1239, column: 14, scope: !2893)
!2921 = !DILocation(line: 1239, column: 14, scope: !2893, atomGroup: 11, atomRank: 3)
!2922 = !DILocation(line: 1239, column: 14, scope: !2893, atomGroup: 11, atomRank: 2)
!2923 = !DILocation(line: 1239, column: 10, scope: !2893)
!2924 = !DILocation(line: 1239, column: 12, scope: !2893, atomGroup: 11, atomRank: 1)
!2925 = !DILocation(line: 1240, column: 14, scope: !2893)
!2926 = !DILocation(line: 1240, column: 14, scope: !2893, atomGroup: 12, atomRank: 3)
!2927 = !DILocation(line: 1240, column: 14, scope: !2893, atomGroup: 12, atomRank: 2)
!2928 = !DILocation(line: 1240, column: 10, scope: !2893)
!2929 = !DILocation(line: 1240, column: 12, scope: !2893, atomGroup: 12, atomRank: 1)
!2930 = !DILocation(line: 1241, column: 14, scope: !2893)
!2931 = !DILocation(line: 1241, column: 14, scope: !2893, atomGroup: 13, atomRank: 3)
!2932 = !DILocation(line: 1241, column: 14, scope: !2893, atomGroup: 13, atomRank: 2)
!2933 = !DILocation(line: 1241, column: 10, scope: !2893)
!2934 = !DILocation(line: 1241, column: 12, scope: !2893, atomGroup: 13, atomRank: 1)
!2935 = !DILocation(line: 1242, column: 12, scope: !2893)
!2936 = !DILocation(line: 1242, column: 24, scope: !2893, atomGroup: 14, atomRank: 2)
!2937 = !DILocation(line: 1242, column: 5, scope: !2893, atomGroup: 14, atomRank: 1)
!2938 = !DILocation(line: 1243, column: 1, scope: !2893, atomGroup: 15, atomRank: 1)
!2939 = distinct !DISubprogram(name: "EftBlade_FindDef", scope: !67, file: !67, line: 1246, type: !2940, scopeLine: 1246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2943, keyInstructions: true)
!2940 = !DISubroutineType(types: !2941)
!2941 = !{!2942, !119}
!2942 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1962, size: 64)
!2943 = !{!2944, !2945}
!2944 = !DILocalVariable(name: "objId", arg: 1, scope: !2939, file: !67, line: 1246, type: !119)
!2945 = !DILocalVariable(name: "i", scope: !2939, file: !67, line: 1247, type: !119)
!2946 = !DILocation(line: 0, scope: !2939)
!2947 = !DILocation(line: 1250, column: 29, scope: !2948)
!2948 = distinct !DILexicalBlock(scope: !2949, file: !67, line: 1250, column: 13)
!2949 = distinct !DILexicalBlock(scope: !2950, file: !67, line: 1249, column: 29)
!2950 = distinct !DILexicalBlock(scope: !2939, file: !67, line: 1249, column: 5)
!2951 = !DILocation(line: 1250, column: 38, scope: !2948)
!2952 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 4, atomRank: 2)
!2953 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 4, atomRank: 1)
!2954 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 211, atomRank: 2)
!2955 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 211, atomRank: 1)
!2956 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 215, atomRank: 2)
!2957 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 215, atomRank: 1)
!2958 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 219, atomRank: 2)
!2959 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 219, atomRank: 1)
!2960 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 223, atomRank: 2)
!2961 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 223, atomRank: 1)
!2962 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 227, atomRank: 2)
!2963 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 227, atomRank: 1)
!2964 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 231, atomRank: 2)
!2965 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 231, atomRank: 1)
!2966 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 235, atomRank: 2)
!2967 = !DILocation(line: 1250, column: 35, scope: !2948, atomGroup: 235, atomRank: 1)
!2968 = !DILocation(line: 1255, column: 1, scope: !2939, atomGroup: 9, atomRank: 1)
!2969 = !DISubprogram(name: "Mtx_ProjectPointsStq", scope: !67, file: !67, line: 55, type: !2970, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2970 = !DISubroutineType(types: !2971)
!2971 = !{null, !1072, !525, !923, !525, !525, !119}
!2972 = !DILocation(line: 0, scope: !2722)
!2973 = !DILocation(line: 1261, column: 12, scope: !2729)
!2974 = !DILocation(line: 1261, column: 14, scope: !2729, atomGroup: 1, atomRank: 2)
!2975 = !DILocation(line: 1261, column: 14, scope: !2729, atomGroup: 1, atomRank: 1)
!2976 = !DILocation(line: 1264, column: 12, scope: !2733)
!2977 = !DILocation(line: 1264, column: 14, scope: !2733, atomGroup: 3, atomRank: 1)
!2978 = !DILocation(line: 1270, column: 12, scope: !2722)
!2979 = !DILocation(line: 1271, column: 14, scope: !2737, atomGroup: 8, atomRank: 1)
!2980 = !DILocation(line: 1274, column: 5, scope: !2722, atomGroup: 10, atomRank: 1)
!2981 = !DILocation(line: 1275, column: 1, scope: !2722, atomGroup: 11, atomRank: 1)
!2982 = distinct !DISubprogram(name: "EftBlade_GetColorPtr", scope: !67, file: !67, line: 1212, type: !322, scopeLine: 1212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2983, keyInstructions: true)
!2983 = !{!2984}
!2984 = !DILocalVariable(name: "r", scope: !2982, file: !67, line: 1213, type: !64)
!2985 = !DILocation(line: 0, scope: !2982)
!2986 = !DILocation(line: 1215, column: 9, scope: !2987)
!2987 = distinct !DILexicalBlock(scope: !2982, file: !67, line: 1215, column: 9)
!2988 = !DILocation(line: 1215, column: 19, scope: !2987, atomGroup: 2, atomRank: 2)
!2989 = !DILocation(line: 1215, column: 19, scope: !2987, atomGroup: 2, atomRank: 1)
!2990 = !DILocation(line: 1216, column: 24, scope: !2991)
!2991 = distinct !DILexicalBlock(scope: !2987, file: !67, line: 1215, column: 25)
!2992 = !DILocation(line: 1216, column: 24, scope: !2991, atomGroup: 3, atomRank: 2)
!2993 = !DILocation(line: 1217, column: 5, scope: !2991)
!2994 = !DILocation(line: 1218, column: 12, scope: !2982, atomGroup: 5, atomRank: 2)
!2995 = !DILocation(line: 1218, column: 5, scope: !2982, atomGroup: 5, atomRank: 1)
!2996 = distinct !DISubprogram(name: "EftBlind_Init", scope: !67, file: !67, line: 1282, type: !1572, scopeLine: 1282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2997, keyInstructions: true)
!2997 = !{!2998, !3000}
!2998 = !DILocalVariable(name: "__r2l25", scope: !2999, file: !67, line: 1283, type: !29)
!2999 = distinct !DILexicalBlock(scope: !2996, file: !67, line: 1283, column: 18)
!3000 = !DILocalVariable(name: "__r2l26", scope: !2999, file: !67, line: 1283, type: !119)
!3001 = !DILocation(line: 0, scope: !2999)
!3002 = !DILocation(line: 1283, column: 85, scope: !2999, atomGroup: 3, atomRank: 2)
!3003 = !DILocation(line: 1283, column: 108, scope: !2999, atomGroup: 1, atomRank: 2)
!3004 = !DILocation(line: 1283, column: 17, scope: !2996, atomGroup: 1, atomRank: 2)
!3005 = !DILocation(line: 1283, column: 15, scope: !2996, atomGroup: 1, atomRank: 1)
!3006 = !DILocation(line: 1284, column: 5, scope: !2996)
!3007 = !DILocation(line: 1285, column: 5, scope: !2996)
!3008 = !DILocation(line: 1285, column: 16, scope: !2996)
!3009 = !DILocation(line: 1285, column: 22, scope: !2996)
!3010 = !DILocation(line: 1285, column: 22, scope: !2996, atomGroup: 4, atomRank: 2)
!3011 = !DILocation(line: 1285, column: 22, scope: !2996, atomGroup: 4, atomRank: 1)
!3012 = !DILocation(line: 1286, column: 1, scope: !2996, atomGroup: 5, atomRank: 1)
!3013 = distinct !DISubprogram(name: "EftBlind_Update", scope: !67, file: !67, line: 1290, type: !1572, scopeLine: 1290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3014 = !DILocation(line: 1291, column: 9, scope: !3015)
!3015 = distinct !DILexicalBlock(scope: !3013, file: !67, line: 1291, column: 9)
!3016 = !DILocation(line: 1291, column: 9, scope: !3015, atomGroup: 1, atomRank: 2)
!3017 = !DILocation(line: 1291, column: 9, scope: !3015, atomGroup: 1, atomRank: 1)
!3018 = !DILocation(line: 1294, column: 29, scope: !3013)
!3019 = !DILocation(line: 1294, column: 57, scope: !3013)
!3020 = !DILocation(line: 1294, column: 74, scope: !3013, atomGroup: 4, atomRank: 2)
!3021 = !DILocation(line: 1294, column: 28, scope: !3013, atomGroup: 4, atomRank: 1)
!3022 = !DILocation(line: 1294, column: 96, scope: !3013)
!3023 = !DILocation(line: 1294, column: 124, scope: !3013)
!3024 = !DILocation(line: 1294, column: 141, scope: !3013, atomGroup: 5, atomRank: 2)
!3025 = !DILocation(line: 1294, column: 95, scope: !3013, atomGroup: 5, atomRank: 1)
!3026 = !DILocation(line: 1294, column: 176, scope: !3013)
!3027 = !DILocation(line: 1294, column: 204, scope: !3013)
!3028 = !DILocation(line: 1294, column: 95, scope: !3013)
!3029 = !DILocation(line: 1294, column: 28, scope: !3013, atomGroup: 3, atomRank: 2)
!3030 = !DILocation(line: 1294, column: 5, scope: !3013)
!3031 = !DILocation(line: 1294, column: 25, scope: !3013, atomGroup: 3, atomRank: 1)
!3032 = !DILocation(line: 1295, column: 9, scope: !3033)
!3033 = distinct !DILexicalBlock(scope: !3013, file: !67, line: 1295, column: 9)
!3034 = !DILocation(line: 1295, column: 29, scope: !3033, atomGroup: 6, atomRank: 2)
!3035 = !DILocation(line: 0, scope: !3033)
!3036 = !DILocation(line: 1295, column: 29, scope: !3033, atomGroup: 6, atomRank: 1)
!3037 = !DILocation(line: 1300, column: 9, scope: !3038)
!3038 = distinct !DILexicalBlock(scope: !3013, file: !67, line: 1300, column: 9)
!3039 = !DILocation(line: 1300, column: 9, scope: !3038, atomGroup: 9, atomRank: 2)
!3040 = !DILocation(line: 1300, column: 9, scope: !3038, atomGroup: 9, atomRank: 1)
!3041 = !DILocation(line: 1301, column: 33, scope: !3042)
!3042 = distinct !DILexicalBlock(scope: !3038, file: !67, line: 1300, column: 33)
!3043 = !DILocation(line: 1301, column: 61, scope: !3042)
!3044 = !DILocation(line: 1301, column: 78, scope: !3042, atomGroup: 11, atomRank: 2)
!3045 = !DILocation(line: 1301, column: 32, scope: !3042, atomGroup: 11, atomRank: 1)
!3046 = !DILocation(line: 1301, column: 100, scope: !3042)
!3047 = !DILocation(line: 1301, column: 128, scope: !3042)
!3048 = !DILocation(line: 1301, column: 145, scope: !3042, atomGroup: 12, atomRank: 2)
!3049 = !DILocation(line: 1301, column: 99, scope: !3042, atomGroup: 12, atomRank: 1)
!3050 = !DILocation(line: 1301, column: 180, scope: !3042)
!3051 = !DILocation(line: 1301, column: 208, scope: !3042)
!3052 = !DILocation(line: 1301, column: 99, scope: !3042)
!3053 = !DILocation(line: 1301, column: 32, scope: !3042, atomGroup: 10, atomRank: 2)
!3054 = !DILocation(line: 1301, column: 9, scope: !3042)
!3055 = !DILocation(line: 1301, column: 29, scope: !3042, atomGroup: 10, atomRank: 1)
!3056 = !DILocation(line: 1302, column: 13, scope: !3057)
!3057 = distinct !DILexicalBlock(scope: !3042, file: !67, line: 1302, column: 13)
!3058 = !DILocation(line: 1302, column: 33, scope: !3057, atomGroup: 13, atomRank: 2)
!3059 = !DILocation(line: 0, scope: !3057)
!3060 = !DILocation(line: 1302, column: 33, scope: !3057, atomGroup: 13, atomRank: 1)
!3061 = !DILocation(line: 1308, column: 1, scope: !3013, atomGroup: 16, atomRank: 1)
!3062 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !67, file: !67, line: 63, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3063 = !DISubprogram(name: "BtlCharApi_GetBlindRatio", scope: !67, file: !67, line: 81, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3064 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !67, file: !67, line: 71, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3065 = distinct !DISubprogram(name: "EftBlind_Draw", scope: !67, file: !67, line: 1311, type: !1572, scopeLine: 1311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3066 = distinct !DIAssignID()
!3067 = distinct !DIAssignID()
!3068 = distinct !DIAssignID()
!3069 = !DILocation(line: 1312, column: 9, scope: !3070)
!3070 = distinct !DILexicalBlock(scope: !3065, file: !67, line: 1312, column: 9)
!3071 = !DILocation(line: 1312, column: 9, scope: !3070, atomGroup: 1, atomRank: 2)
!3072 = !DILocation(line: 1312, column: 9, scope: !3070, atomGroup: 1, atomRank: 1)
!3073 = !DILocation(line: 1315, column: 9, scope: !3074)
!3074 = distinct !DILexicalBlock(scope: !3065, file: !67, line: 1315, column: 9)
!3075 = !DILocation(line: 1315, column: 9, scope: !3074, atomGroup: 3, atomRank: 2)
!3076 = !DILocation(line: 1315, column: 9, scope: !3074, atomGroup: 3, atomRank: 1)
!3077 = !DILocation(line: 1316, column: 13, scope: !3078)
!3078 = distinct !DILexicalBlock(scope: !3079, file: !67, line: 1316, column: 13)
!3079 = distinct !DILexicalBlock(scope: !3074, file: !67, line: 1315, column: 33)
!3080 = !DILocation(line: 1316, column: 13, scope: !3078, atomGroup: 4, atomRank: 2)
!3081 = !DILocation(line: 1316, column: 13, scope: !3078, atomGroup: 4, atomRank: 1)
!3082 = !DILocation(line: 1319, column: 13, scope: !3083)
!3083 = distinct !DILexicalBlock(scope: !3079, file: !67, line: 1319, column: 13)
!3084 = !DILocation(line: 1319, column: 24, scope: !3083)
!3085 = !DILocation(line: 1319, column: 30, scope: !3083)
!3086 = !DILocation(line: 1319, column: 30, scope: !3083, atomGroup: 6, atomRank: 2)
!3087 = !DILocation(line: 1319, column: 30, scope: !3083, atomGroup: 6, atomRank: 1)
!3088 = !DILocation(line: 1320, column: 40, scope: !3089)
!3089 = distinct !DILexicalBlock(scope: !3083, file: !67, line: 1319, column: 35)
!3090 = !DILocalVariable(name: "c", scope: !3091, file: !67, line: 1353, type: !126)
!3091 = distinct !DISubprogram(name: "EftBlind_DrawOverlay", scope: !67, file: !67, line: 1352, type: !3092, scopeLine: 1352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3094, keyInstructions: true)
!3092 = !DISubroutineType(types: !3093)
!3093 = !{null, !119, !119, !3}
!3094 = !{!3095, !3096, !3097, !3090, !3098, !3099}
!3095 = !DILocalVariable(name: "view", arg: 1, scope: !3091, file: !67, line: 1352, type: !119)
!3096 = !DILocalVariable(name: "full", arg: 2, scope: !3091, file: !67, line: 1352, type: !119)
!3097 = !DILocalVariable(name: "alpha", arg: 3, scope: !3091, file: !67, line: 1352, type: !3)
!3098 = !DILocalVariable(name: "p", scope: !3091, file: !67, line: 1354, type: !92)
!3099 = !DILocalVariable(name: "e", scope: !3091, file: !67, line: 1355, type: !1121)
!3100 = !DILocation(line: 0, scope: !3091, inlinedAt: !3101)
!3101 = distinct !DILocation(line: 1320, column: 13, scope: !3089)
!3102 = !DILocation(line: 1353, column: 5, scope: !3091, inlinedAt: !3101)
!3103 = !DILocation(line: 1357, column: 5, scope: !3091, inlinedAt: !3101)
!3104 = !DILocation(line: 1358, column: 40, scope: !3091, inlinedAt: !3101, atomGroup: 1, atomRank: 2)
!3105 = !DILocation(line: 1359, column: 39, scope: !3091, inlinedAt: !3101, atomGroup: 2, atomRank: 2)
!3106 = !DILocation(line: 1359, column: 12, scope: !3091, inlinedAt: !3101, atomGroup: 2, atomRank: 1)
!3107 = !DILocation(line: 1360, column: 8, scope: !3091, inlinedAt: !3101)
!3108 = !DILocation(line: 1360, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 3, atomRank: 1)
!3109 = !DILocation(line: 1361, column: 15, scope: !3091, inlinedAt: !3101, atomGroup: 4, atomRank: 1)
!3110 = !DILocation(line: 1362, column: 8, scope: !3091, inlinedAt: !3101)
!3111 = !DILocation(line: 1362, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 5, atomRank: 1)
!3112 = !DILocation(line: 1363, column: 8, scope: !3091, inlinedAt: !3101)
!3113 = !DILocation(line: 1363, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 6, atomRank: 1)
!3114 = !DILocation(line: 1364, column: 8, scope: !3091, inlinedAt: !3101)
!3115 = !DILocation(line: 1364, column: 15, scope: !3091, inlinedAt: !3101, atomGroup: 7, atomRank: 1)
!3116 = !DILocation(line: 1365, column: 8, scope: !3091, inlinedAt: !3101)
!3117 = !DILocation(line: 1365, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 8, atomRank: 1)
!3118 = !DILocation(line: 1366, column: 8, scope: !3091, inlinedAt: !3101)
!3119 = !DILocation(line: 1366, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 9, atomRank: 1)
!3120 = !DILocation(line: 1367, column: 20, scope: !3091, inlinedAt: !3101, atomGroup: 10, atomRank: 3)
!3121 = !DILocation(line: 1367, column: 18, scope: !3091, inlinedAt: !3101, atomGroup: 10, atomRank: 2)
!3122 = !DILocation(line: 1367, column: 8, scope: !3091, inlinedAt: !3101)
!3123 = !DILocation(line: 1367, column: 16, scope: !3091, inlinedAt: !3101, atomGroup: 10, atomRank: 1)
!3124 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3101)
!3125 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3101, atomGroup: 11, atomRank: 3)
!3126 = !DILocation(line: 1368, column: 18, scope: !3091, inlinedAt: !3101, atomGroup: 11, atomRank: 2)
!3127 = !DILocation(line: 1368, column: 14, scope: !3091, inlinedAt: !3101)
!3128 = !DILocation(line: 1368, column: 16, scope: !3091, inlinedAt: !3101, atomGroup: 11, atomRank: 1)
!3129 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3101)
!3130 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3101, atomGroup: 12, atomRank: 3)
!3131 = !DILocation(line: 1369, column: 18, scope: !3091, inlinedAt: !3101, atomGroup: 12, atomRank: 2)
!3132 = !DILocation(line: 1369, column: 14, scope: !3091, inlinedAt: !3101)
!3133 = !DILocation(line: 1369, column: 16, scope: !3091, inlinedAt: !3101, atomGroup: 12, atomRank: 1)
!3134 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3101)
!3135 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3101, atomGroup: 13, atomRank: 3)
!3136 = !DILocation(line: 1370, column: 18, scope: !3091, inlinedAt: !3101, atomGroup: 13, atomRank: 2)
!3137 = !DILocation(line: 1370, column: 14, scope: !3091, inlinedAt: !3101)
!3138 = !DILocation(line: 1370, column: 16, scope: !3091, inlinedAt: !3101, atomGroup: 13, atomRank: 1)
!3139 = !DILocation(line: 1371, column: 14, scope: !3091, inlinedAt: !3101)
!3140 = !DILocation(line: 1371, column: 16, scope: !3091, inlinedAt: !3101, atomGroup: 14, atomRank: 1)
!3141 = !DILocation(line: 0, scope: !3142, inlinedAt: !3101)
!3142 = distinct !DILexicalBlock(scope: !3143, file: !67, line: 1373, column: 13)
!3143 = distinct !DILexicalBlock(scope: !3144, file: !67, line: 1372, column: 20)
!3144 = distinct !DILexicalBlock(scope: !3091, file: !67, line: 1372, column: 9)
!3145 = !DILocalVariable(name: "p", arg: 1, scope: !3146, file: !67, line: 1339, type: !3149)
!3146 = distinct !DISubprogram(name: "EftBlind_SetRect", scope: !67, file: !67, line: 1339, type: !3147, scopeLine: 1339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3150, keyInstructions: true)
!3147 = !DISubroutineType(types: !3148)
!3148 = !{null, !3149, !119, !119, !119, !119}
!3149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!3150 = !{!3145, !3151, !3152, !3153, !3154}
!3151 = !DILocalVariable(name: "x0", arg: 2, scope: !3146, file: !67, line: 1339, type: !119)
!3152 = !DILocalVariable(name: "y0", arg: 3, scope: !3146, file: !67, line: 1339, type: !119)
!3153 = !DILocalVariable(name: "x1", arg: 4, scope: !3146, file: !67, line: 1339, type: !119)
!3154 = !DILocalVariable(name: "y1", arg: 5, scope: !3146, file: !67, line: 1339, type: !119)
!3155 = !DILocation(line: 0, scope: !3146, inlinedAt: !3156)
!3156 = distinct !DILocation(line: 1374, column: 13, scope: !3157, inlinedAt: !3101)
!3157 = distinct !DILexicalBlock(scope: !3142, file: !67, line: 1373, column: 24)
!3158 = !DILocation(line: 0, scope: !3146, inlinedAt: !3159)
!3159 = distinct !DILocation(line: 1376, column: 13, scope: !3160, inlinedAt: !3101)
!3160 = distinct !DILexicalBlock(scope: !3142, file: !67, line: 1375, column: 16)
!3161 = !DILocation(line: 1340, column: 8, scope: !3146, inlinedAt: !3162)
!3162 = distinct !DILocation(line: 0, scope: !3142, inlinedAt: !3101)
!3163 = !DILocation(line: 1342, column: 8, scope: !3146, inlinedAt: !3162)
!3164 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3156, atomGroup: 7, atomRank: 1)
!3165 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3156, atomGroup: 8, atomRank: 1)
!3166 = !DILocation(line: 1381, column: 10, scope: !3091, inlinedAt: !3101)
!3167 = !DILocation(line: 1382, column: 8, scope: !3091, inlinedAt: !3101)
!3168 = !DILocation(line: 1382, column: 14, scope: !3091, inlinedAt: !3101)
!3169 = !DILocation(line: 1382, column: 19, scope: !3091, inlinedAt: !3101, atomGroup: 18, atomRank: 1)
!3170 = !DILocation(line: 1383, column: 13, scope: !3091, inlinedAt: !3101, atomGroup: 19, atomRank: 1)
!3171 = !DILocation(line: 1384, column: 1, scope: !3091, inlinedAt: !3101)
!3172 = !DILocation(line: 1322, column: 13, scope: !3173)
!3173 = distinct !DILexicalBlock(scope: !3079, file: !67, line: 1322, column: 13)
!3174 = !DILocation(line: 1322, column: 24, scope: !3173)
!3175 = !DILocation(line: 1321, column: 9, scope: !3089)
!3176 = !DILocation(line: 1322, column: 30, scope: !3173)
!3177 = !DILocation(line: 1322, column: 30, scope: !3173, atomGroup: 7, atomRank: 2)
!3178 = !DILocation(line: 1322, column: 30, scope: !3173, atomGroup: 7, atomRank: 1)
!3179 = !DILocation(line: 1323, column: 40, scope: !3180)
!3180 = distinct !DILexicalBlock(scope: !3173, file: !67, line: 1322, column: 38)
!3181 = !DILocation(line: 0, scope: !3091, inlinedAt: !3182)
!3182 = distinct !DILocation(line: 1323, column: 13, scope: !3180)
!3183 = !DILocation(line: 1353, column: 5, scope: !3091, inlinedAt: !3182)
!3184 = !DILocation(line: 1357, column: 5, scope: !3091, inlinedAt: !3182)
!3185 = !DILocation(line: 1358, column: 40, scope: !3091, inlinedAt: !3182, atomGroup: 1, atomRank: 2)
!3186 = !DILocation(line: 1359, column: 39, scope: !3091, inlinedAt: !3182, atomGroup: 2, atomRank: 2)
!3187 = !DILocation(line: 1359, column: 12, scope: !3091, inlinedAt: !3182, atomGroup: 2, atomRank: 1)
!3188 = !DILocation(line: 1360, column: 8, scope: !3091, inlinedAt: !3182)
!3189 = !DILocation(line: 1360, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 3, atomRank: 1)
!3190 = !DILocation(line: 1361, column: 15, scope: !3091, inlinedAt: !3182, atomGroup: 4, atomRank: 1)
!3191 = !DILocation(line: 1362, column: 8, scope: !3091, inlinedAt: !3182)
!3192 = !DILocation(line: 1362, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 5, atomRank: 1)
!3193 = !DILocation(line: 1363, column: 8, scope: !3091, inlinedAt: !3182)
!3194 = !DILocation(line: 1363, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 6, atomRank: 1)
!3195 = !DILocation(line: 1364, column: 8, scope: !3091, inlinedAt: !3182)
!3196 = !DILocation(line: 1364, column: 15, scope: !3091, inlinedAt: !3182, atomGroup: 7, atomRank: 1)
!3197 = !DILocation(line: 1365, column: 8, scope: !3091, inlinedAt: !3182)
!3198 = !DILocation(line: 1365, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 8, atomRank: 1)
!3199 = !DILocation(line: 1366, column: 8, scope: !3091, inlinedAt: !3182)
!3200 = !DILocation(line: 1366, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 9, atomRank: 1)
!3201 = !DILocation(line: 1367, column: 20, scope: !3091, inlinedAt: !3182, atomGroup: 10, atomRank: 3)
!3202 = !DILocation(line: 1367, column: 18, scope: !3091, inlinedAt: !3182, atomGroup: 10, atomRank: 2)
!3203 = !DILocation(line: 1367, column: 8, scope: !3091, inlinedAt: !3182)
!3204 = !DILocation(line: 1367, column: 16, scope: !3091, inlinedAt: !3182, atomGroup: 10, atomRank: 1)
!3205 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3182)
!3206 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3182, atomGroup: 11, atomRank: 3)
!3207 = !DILocation(line: 1368, column: 18, scope: !3091, inlinedAt: !3182, atomGroup: 11, atomRank: 2)
!3208 = !DILocation(line: 1368, column: 14, scope: !3091, inlinedAt: !3182)
!3209 = !DILocation(line: 1368, column: 16, scope: !3091, inlinedAt: !3182, atomGroup: 11, atomRank: 1)
!3210 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3182)
!3211 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3182, atomGroup: 12, atomRank: 3)
!3212 = !DILocation(line: 1369, column: 18, scope: !3091, inlinedAt: !3182, atomGroup: 12, atomRank: 2)
!3213 = !DILocation(line: 1369, column: 14, scope: !3091, inlinedAt: !3182)
!3214 = !DILocation(line: 1369, column: 16, scope: !3091, inlinedAt: !3182, atomGroup: 12, atomRank: 1)
!3215 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3182)
!3216 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3182, atomGroup: 13, atomRank: 3)
!3217 = !DILocation(line: 1370, column: 18, scope: !3091, inlinedAt: !3182, atomGroup: 13, atomRank: 2)
!3218 = !DILocation(line: 1370, column: 14, scope: !3091, inlinedAt: !3182)
!3219 = !DILocation(line: 1370, column: 16, scope: !3091, inlinedAt: !3182, atomGroup: 13, atomRank: 1)
!3220 = !DILocation(line: 1371, column: 14, scope: !3091, inlinedAt: !3182)
!3221 = !DILocation(line: 1371, column: 16, scope: !3091, inlinedAt: !3182, atomGroup: 14, atomRank: 1)
!3222 = !DILocation(line: 0, scope: !3142, inlinedAt: !3182)
!3223 = !DILocation(line: 0, scope: !3146, inlinedAt: !3224)
!3224 = distinct !DILocation(line: 1374, column: 13, scope: !3157, inlinedAt: !3182)
!3225 = !DILocation(line: 0, scope: !3146, inlinedAt: !3226)
!3226 = distinct !DILocation(line: 1376, column: 13, scope: !3160, inlinedAt: !3182)
!3227 = !DILocation(line: 1340, column: 8, scope: !3146, inlinedAt: !3228)
!3228 = distinct !DILocation(line: 0, scope: !3142, inlinedAt: !3182)
!3229 = !DILocation(line: 1342, column: 8, scope: !3146, inlinedAt: !3228)
!3230 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3226, atomGroup: 7, atomRank: 1)
!3231 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3226, atomGroup: 8, atomRank: 1)
!3232 = !DILocation(line: 1381, column: 10, scope: !3091, inlinedAt: !3182)
!3233 = !DILocation(line: 1382, column: 8, scope: !3091, inlinedAt: !3182)
!3234 = !DILocation(line: 1382, column: 14, scope: !3091, inlinedAt: !3182)
!3235 = !DILocation(line: 1382, column: 19, scope: !3091, inlinedAt: !3182, atomGroup: 18, atomRank: 1)
!3236 = !DILocation(line: 1383, column: 13, scope: !3091, inlinedAt: !3182, atomGroup: 19, atomRank: 1)
!3237 = !DILocation(line: 1384, column: 1, scope: !3091, inlinedAt: !3182)
!3238 = !DILocation(line: 1324, column: 9, scope: !3180)
!3239 = !DILocation(line: 1326, column: 13, scope: !3240)
!3240 = distinct !DILexicalBlock(scope: !3241, file: !67, line: 1326, column: 13)
!3241 = distinct !DILexicalBlock(scope: !3074, file: !67, line: 1325, column: 12)
!3242 = !DILocation(line: 1326, column: 24, scope: !3240)
!3243 = !DILocation(line: 1326, column: 30, scope: !3240)
!3244 = !DILocation(line: 1326, column: 30, scope: !3240, atomGroup: 8, atomRank: 2)
!3245 = !DILocation(line: 1326, column: 30, scope: !3240, atomGroup: 8, atomRank: 1)
!3246 = !DILocation(line: 1327, column: 40, scope: !3247)
!3247 = distinct !DILexicalBlock(scope: !3240, file: !67, line: 1326, column: 35)
!3248 = !DILocation(line: 0, scope: !3091, inlinedAt: !3249)
!3249 = distinct !DILocation(line: 1327, column: 13, scope: !3247)
!3250 = !DILocation(line: 1353, column: 5, scope: !3091, inlinedAt: !3249)
!3251 = !DILocation(line: 1357, column: 5, scope: !3091, inlinedAt: !3249)
!3252 = !DILocation(line: 1358, column: 40, scope: !3091, inlinedAt: !3249, atomGroup: 1, atomRank: 2)
!3253 = !DILocation(line: 1359, column: 39, scope: !3091, inlinedAt: !3249, atomGroup: 2, atomRank: 2)
!3254 = !DILocation(line: 1359, column: 12, scope: !3091, inlinedAt: !3249, atomGroup: 2, atomRank: 1)
!3255 = !DILocation(line: 1360, column: 8, scope: !3091, inlinedAt: !3249)
!3256 = !DILocation(line: 1360, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 3, atomRank: 1)
!3257 = !DILocation(line: 1361, column: 15, scope: !3091, inlinedAt: !3249, atomGroup: 4, atomRank: 1)
!3258 = !DILocation(line: 1362, column: 8, scope: !3091, inlinedAt: !3249)
!3259 = !DILocation(line: 1362, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 5, atomRank: 1)
!3260 = !DILocation(line: 1363, column: 8, scope: !3091, inlinedAt: !3249)
!3261 = !DILocation(line: 1363, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 6, atomRank: 1)
!3262 = !DILocation(line: 1364, column: 8, scope: !3091, inlinedAt: !3249)
!3263 = !DILocation(line: 1364, column: 15, scope: !3091, inlinedAt: !3249, atomGroup: 7, atomRank: 1)
!3264 = !DILocation(line: 1365, column: 8, scope: !3091, inlinedAt: !3249)
!3265 = !DILocation(line: 1365, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 8, atomRank: 1)
!3266 = !DILocation(line: 1366, column: 8, scope: !3091, inlinedAt: !3249)
!3267 = !DILocation(line: 1366, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 9, atomRank: 1)
!3268 = !DILocation(line: 1367, column: 20, scope: !3091, inlinedAt: !3249, atomGroup: 10, atomRank: 3)
!3269 = !DILocation(line: 1367, column: 18, scope: !3091, inlinedAt: !3249, atomGroup: 10, atomRank: 2)
!3270 = !DILocation(line: 1367, column: 8, scope: !3091, inlinedAt: !3249)
!3271 = !DILocation(line: 1367, column: 16, scope: !3091, inlinedAt: !3249, atomGroup: 10, atomRank: 1)
!3272 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3249)
!3273 = !DILocation(line: 1368, column: 20, scope: !3091, inlinedAt: !3249, atomGroup: 11, atomRank: 3)
!3274 = !DILocation(line: 1368, column: 18, scope: !3091, inlinedAt: !3249, atomGroup: 11, atomRank: 2)
!3275 = !DILocation(line: 1368, column: 14, scope: !3091, inlinedAt: !3249)
!3276 = !DILocation(line: 1368, column: 16, scope: !3091, inlinedAt: !3249, atomGroup: 11, atomRank: 1)
!3277 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3249)
!3278 = !DILocation(line: 1369, column: 20, scope: !3091, inlinedAt: !3249, atomGroup: 12, atomRank: 3)
!3279 = !DILocation(line: 1369, column: 18, scope: !3091, inlinedAt: !3249, atomGroup: 12, atomRank: 2)
!3280 = !DILocation(line: 1369, column: 14, scope: !3091, inlinedAt: !3249)
!3281 = !DILocation(line: 1369, column: 16, scope: !3091, inlinedAt: !3249, atomGroup: 12, atomRank: 1)
!3282 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3249)
!3283 = !DILocation(line: 1370, column: 20, scope: !3091, inlinedAt: !3249, atomGroup: 13, atomRank: 3)
!3284 = !DILocation(line: 1370, column: 18, scope: !3091, inlinedAt: !3249, atomGroup: 13, atomRank: 2)
!3285 = !DILocation(line: 1370, column: 14, scope: !3091, inlinedAt: !3249)
!3286 = !DILocation(line: 1370, column: 16, scope: !3091, inlinedAt: !3249, atomGroup: 13, atomRank: 1)
!3287 = !DILocation(line: 1371, column: 14, scope: !3091, inlinedAt: !3249)
!3288 = !DILocation(line: 1371, column: 16, scope: !3091, inlinedAt: !3249, atomGroup: 14, atomRank: 1)
!3289 = !DILocation(line: 1379, column: 26, scope: !3290, inlinedAt: !3249)
!3290 = distinct !DILexicalBlock(scope: !3144, file: !67, line: 1378, column: 12)
!3291 = !DILocation(line: 0, scope: !3146, inlinedAt: !3292)
!3292 = distinct !DILocation(line: 1379, column: 9, scope: !3290, inlinedAt: !3249)
!3293 = !DILocation(line: 1340, column: 8, scope: !3146, inlinedAt: !3292)
!3294 = !DILocation(line: 1342, column: 8, scope: !3146, inlinedAt: !3292)
!3295 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3292, atomGroup: 7, atomRank: 1)
!3296 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3292, atomGroup: 8, atomRank: 1)
!3297 = !DILocation(line: 1381, column: 10, scope: !3091, inlinedAt: !3249)
!3298 = !DILocation(line: 1382, column: 8, scope: !3091, inlinedAt: !3249)
!3299 = !DILocation(line: 1382, column: 14, scope: !3091, inlinedAt: !3249)
!3300 = !DILocation(line: 1382, column: 19, scope: !3091, inlinedAt: !3249, atomGroup: 18, atomRank: 1)
!3301 = !DILocation(line: 1383, column: 13, scope: !3091, inlinedAt: !3249, atomGroup: 19, atomRank: 1)
!3302 = !DILocation(line: 1384, column: 1, scope: !3091, inlinedAt: !3249)
!3303 = !DILocation(line: 1328, column: 9, scope: !3247)
!3304 = !DILocation(line: 1330, column: 1, scope: !3065, atomGroup: 9, atomRank: 1)
!3305 = !DISubprogram(name: "BattleReplay_IsActive", scope: !67, file: !67, line: 72, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3306 = !DISubprogram(name: "BtlScene_IsSingleView", scope: !67, file: !67, line: 68, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3307 = distinct !DIAssignID()
!3308 = !DILocation(line: 0, scope: !3091)
!3309 = !DILocation(line: 1353, column: 5, scope: !3091)
!3310 = !DILocation(line: 1357, column: 5, scope: !3091)
!3311 = !DILocation(line: 1358, column: 40, scope: !3091, atomGroup: 1, atomRank: 2)
!3312 = !DILocation(line: 1359, column: 39, scope: !3091, atomGroup: 2, atomRank: 2)
!3313 = !DILocation(line: 1359, column: 12, scope: !3091, atomGroup: 2, atomRank: 1)
!3314 = !DILocation(line: 1360, column: 8, scope: !3091)
!3315 = !DILocation(line: 1360, column: 13, scope: !3091, atomGroup: 3, atomRank: 1)
!3316 = !DILocation(line: 1361, column: 15, scope: !3091, atomGroup: 4, atomRank: 1)
!3317 = !DILocation(line: 1362, column: 8, scope: !3091)
!3318 = !DILocation(line: 1362, column: 13, scope: !3091, atomGroup: 5, atomRank: 1)
!3319 = !DILocation(line: 1363, column: 8, scope: !3091)
!3320 = !DILocation(line: 1363, column: 13, scope: !3091, atomGroup: 6, atomRank: 1)
!3321 = !DILocation(line: 1364, column: 8, scope: !3091)
!3322 = !DILocation(line: 1364, column: 15, scope: !3091, atomGroup: 7, atomRank: 1)
!3323 = !DILocation(line: 1365, column: 8, scope: !3091)
!3324 = !DILocation(line: 1365, column: 13, scope: !3091, atomGroup: 8, atomRank: 1)
!3325 = !DILocation(line: 1366, column: 8, scope: !3091)
!3326 = !DILocation(line: 1366, column: 13, scope: !3091, atomGroup: 9, atomRank: 1)
!3327 = !DILocation(line: 1367, column: 20, scope: !3091, atomGroup: 10, atomRank: 3)
!3328 = !DILocation(line: 1367, column: 18, scope: !3091, atomGroup: 10, atomRank: 2)
!3329 = !DILocation(line: 1367, column: 8, scope: !3091)
!3330 = !DILocation(line: 1367, column: 16, scope: !3091, atomGroup: 10, atomRank: 1)
!3331 = !DILocation(line: 1368, column: 20, scope: !3091)
!3332 = !DILocation(line: 1368, column: 20, scope: !3091, atomGroup: 11, atomRank: 3)
!3333 = !DILocation(line: 1368, column: 18, scope: !3091, atomGroup: 11, atomRank: 2)
!3334 = !DILocation(line: 1368, column: 14, scope: !3091)
!3335 = !DILocation(line: 1368, column: 16, scope: !3091, atomGroup: 11, atomRank: 1)
!3336 = !DILocation(line: 1369, column: 20, scope: !3091)
!3337 = !DILocation(line: 1369, column: 20, scope: !3091, atomGroup: 12, atomRank: 3)
!3338 = !DILocation(line: 1369, column: 18, scope: !3091, atomGroup: 12, atomRank: 2)
!3339 = !DILocation(line: 1369, column: 14, scope: !3091)
!3340 = !DILocation(line: 1369, column: 16, scope: !3091, atomGroup: 12, atomRank: 1)
!3341 = !DILocation(line: 1370, column: 20, scope: !3091)
!3342 = !DILocation(line: 1370, column: 20, scope: !3091, atomGroup: 13, atomRank: 3)
!3343 = !DILocation(line: 1370, column: 18, scope: !3091, atomGroup: 13, atomRank: 2)
!3344 = !DILocation(line: 1370, column: 14, scope: !3091)
!3345 = !DILocation(line: 1370, column: 16, scope: !3091, atomGroup: 13, atomRank: 1)
!3346 = !DILocation(line: 1371, column: 14, scope: !3091)
!3347 = !DILocation(line: 1371, column: 16, scope: !3091, atomGroup: 14, atomRank: 1)
!3348 = !DILocation(line: 1372, column: 14, scope: !3144, atomGroup: 15, atomRank: 2)
!3349 = !DILocation(line: 1372, column: 14, scope: !3144, atomGroup: 15, atomRank: 1)
!3350 = !DILocation(line: 1373, column: 18, scope: !3142, atomGroup: 16, atomRank: 2)
!3351 = !DILocation(line: 0, scope: !3142)
!3352 = !DILocation(line: 0, scope: !3146, inlinedAt: !3353)
!3353 = distinct !DILocation(line: 1374, column: 13, scope: !3157)
!3354 = !DILocation(line: 0, scope: !3146, inlinedAt: !3355)
!3355 = distinct !DILocation(line: 1376, column: 13, scope: !3160)
!3356 = !DILocation(line: 1340, column: 8, scope: !3146, inlinedAt: !3351)
!3357 = !DILocation(line: 1342, column: 8, scope: !3146, inlinedAt: !3351)
!3358 = !DILocation(line: 1373, column: 18, scope: !3142, atomGroup: 16, atomRank: 1)
!3359 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3353, atomGroup: 7, atomRank: 1)
!3360 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3353, atomGroup: 8, atomRank: 1)
!3361 = !DILocation(line: 1375, column: 9, scope: !3157)
!3362 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3355, atomGroup: 7, atomRank: 1)
!3363 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3355, atomGroup: 8, atomRank: 1)
!3364 = !DILocation(line: 1379, column: 26, scope: !3290)
!3365 = !DILocation(line: 0, scope: !3146, inlinedAt: !3366)
!3366 = distinct !DILocation(line: 1379, column: 9, scope: !3290)
!3367 = !DILocation(line: 1340, column: 8, scope: !3146, inlinedAt: !3366)
!3368 = !DILocation(line: 1342, column: 8, scope: !3146, inlinedAt: !3366)
!3369 = !DILocation(line: 1346, column: 15, scope: !3146, inlinedAt: !3366, atomGroup: 7, atomRank: 1)
!3370 = !DILocation(line: 1347, column: 15, scope: !3146, inlinedAt: !3366, atomGroup: 8, atomRank: 1)
!3371 = !DILocation(line: 1381, column: 10, scope: !3091)
!3372 = !DILocation(line: 1382, column: 8, scope: !3091)
!3373 = !DILocation(line: 1382, column: 14, scope: !3091)
!3374 = !DILocation(line: 1382, column: 19, scope: !3091, atomGroup: 18, atomRank: 1)
!3375 = !DILocation(line: 1383, column: 13, scope: !3091, atomGroup: 19, atomRank: 1)
!3376 = !DILocation(line: 1384, column: 1, scope: !3091)
!3377 = !DILocation(line: 1384, column: 1, scope: !3091, atomGroup: 20, atomRank: 1)
!3378 = distinct !DISubprogram(name: "EftBlind_Term", scope: !67, file: !67, line: 1333, type: !1572, scopeLine: 1333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3379, keyInstructions: true)
!3379 = !{!3380, !3389}
!3380 = !DILocalVariable(name: "__r2l27", scope: !3381, file: !67, line: 1334, type: !3382)
!3381 = distinct !DILexicalBlock(scope: !3378, file: !67, line: 1334, column: 6)
!3382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3383, size: 32)
!3383 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBlind", file: !17, line: 287, baseType: !3384)
!3384 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBlind", file: !17, line: 284, size: 96, elements: !3385)
!3385 = !{!3386, !3388}
!3386 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !3384, file: !17, line: 285, baseType: !3387, size: 64)
!3387 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !359)
!3388 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3384, file: !17, line: 286, baseType: !119, size: 32, offset: 64)
!3389 = !DILocalVariable(name: "__r2l28", scope: !3381, file: !67, line: 1334, type: !119)
!3390 = !DILocation(line: 1334, column: 31, scope: !3381, atomGroup: 1, atomRank: 2)
!3391 = !DILocation(line: 0, scope: !3381)
!3392 = !DILocation(line: 1334, column: 66, scope: !3381, atomGroup: 2, atomRank: 2)
!3393 = !DILocation(line: 1334, column: 111, scope: !3381)
!3394 = !DILocation(line: 1334, column: 89, scope: !3381)
!3395 = !DILocation(line: 1335, column: 15, scope: !3378, atomGroup: 3, atomRank: 1)
!3396 = !DILocation(line: 1336, column: 1, scope: !3378, atomGroup: 4, atomRank: 1)
!3397 = distinct !DISubprogram(name: "EftAnimPart_Create", scope: !67, file: !67, line: 1389, type: !3398, scopeLine: 1389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3401, keyInstructions: true)
!3398 = !DISubroutineType(types: !3399)
!3399 = !{!1526, !3400}
!3400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!3401 = !{!3402}
!3402 = !DILocalVariable(name: "arg", arg: 1, scope: !3397, file: !67, line: 1389, type: !3400)
!3403 = !DILocation(line: 0, scope: !3397)
!3404 = !DILocation(line: 1390, column: 32, scope: !3397)
!3405 = !DILocation(line: 1390, column: 12, scope: !3397, atomGroup: 1, atomRank: 2)
!3406 = !DILocation(line: 1390, column: 5, scope: !3397, atomGroup: 1, atomRank: 1)
!3407 = distinct !DISubprogram(name: "EftAnimPart_Stop", scope: !67, file: !67, line: 1394, type: !3408, scopeLine: 1394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3410, keyInstructions: true)
!3408 = !DISubroutineType(types: !3409)
!3409 = !{!119, !1526}
!3410 = !{!3411}
!3411 = !DILocalVariable(name: "task", arg: 1, scope: !3407, file: !67, line: 1394, type: !1526)
!3412 = !DILocation(line: 0, scope: !3407)
!3413 = !DILocalVariable(name: "task", arg: 1, scope: !3414, file: !67, line: 1679, type: !1526)
!3414 = distinct !DISubprogram(name: "EftAnimPart_IsValid", scope: !67, file: !67, line: 1679, type: !3408, scopeLine: 1679, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3415, keyInstructions: true)
!3415 = !{!3413, !3416}
!3416 = !DILocalVariable(name: "w", scope: !3414, file: !67, line: 1680, type: !106)
!3417 = !DILocation(line: 0, scope: !3414, inlinedAt: !3418)
!3418 = distinct !DILocation(line: 1395, column: 9, scope: !3419)
!3419 = distinct !DILexicalBlock(scope: !3407, file: !67, line: 1395, column: 9)
!3420 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3418, atomGroup: 1, atomRank: 2)
!3421 = distinct !DILexicalBlock(scope: !3414, file: !67, line: 1682, column: 9)
!3422 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3418, atomGroup: 1, atomRank: 1)
!3423 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3418)
!3424 = distinct !DILexicalBlock(scope: !3414, file: !67, line: 1685, column: 9)
!3425 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3418)
!3426 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3418, atomGroup: 3, atomRank: 2)
!3427 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3418, atomGroup: 3, atomRank: 1)
!3428 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3418)
!3429 = distinct !DILexicalBlock(scope: !3414, file: !67, line: 1688, column: 9)
!3430 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3418)
!3431 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3418, atomGroup: 5, atomRank: 2)
!3432 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3418, atomGroup: 5, atomRank: 1)
!3433 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3418)
!3434 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3418, atomGroup: 7, atomRank: 2)
!3435 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3418)
!3436 = distinct !DILexicalBlock(scope: !3414, file: !67, line: 1692, column: 9)
!3437 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3418)
!3438 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3418)
!3439 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3418, atomGroup: 8, atomRank: 2)
!3440 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3418, atomGroup: 8, atomRank: 1)
!3441 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3418)
!3442 = distinct !DILexicalBlock(scope: !3414, file: !67, line: 1695, column: 9)
!3443 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3418)
!3444 = !DILocation(line: 1395, column: 9, scope: !3419, atomGroup: 1, atomRank: 2)
!3445 = !DILocation(line: 1395, column: 9, scope: !3419, atomGroup: 1, atomRank: 1)
!3446 = !DILocation(line: 1396, column: 60, scope: !3447, atomGroup: 2, atomRank: 2)
!3447 = distinct !DILexicalBlock(scope: !3419, file: !67, line: 1395, column: 36)
!3448 = !DILocation(line: 1396, column: 60, scope: !3447, atomGroup: 2, atomRank: 1)
!3449 = !DILocation(line: 1397, column: 9, scope: !3447, atomGroup: 3, atomRank: 1)
!3450 = !DILocation(line: 1400, column: 1, scope: !3407, atomGroup: 5, atomRank: 1)
!3451 = !DILocation(line: 0, scope: !3414)
!3452 = !DILocation(line: 1682, column: 14, scope: !3421, atomGroup: 1, atomRank: 2)
!3453 = !DILocation(line: 1682, column: 14, scope: !3421, atomGroup: 1, atomRank: 1)
!3454 = !DILocation(line: 1685, column: 20, scope: !3424)
!3455 = !DILocation(line: 1685, column: 26, scope: !3424)
!3456 = !DILocation(line: 1685, column: 9, scope: !3424, atomGroup: 3, atomRank: 2)
!3457 = !DILocation(line: 1685, column: 9, scope: !3424, atomGroup: 3, atomRank: 1)
!3458 = !DILocation(line: 1688, column: 15, scope: !3429)
!3459 = !DILocation(line: 1688, column: 9, scope: !3429)
!3460 = !DILocation(line: 1688, column: 22, scope: !3429, atomGroup: 5, atomRank: 2)
!3461 = !DILocation(line: 1688, column: 22, scope: !3429, atomGroup: 5, atomRank: 1)
!3462 = !DILocation(line: 1691, column: 15, scope: !3414)
!3463 = !DILocation(line: 1691, column: 15, scope: !3414, atomGroup: 7, atomRank: 2)
!3464 = !DILocation(line: 1692, column: 12, scope: !3436)
!3465 = !DILocation(line: 1692, column: 28, scope: !3436)
!3466 = !DILocation(line: 1692, column: 22, scope: !3436)
!3467 = !DILocation(line: 1692, column: 19, scope: !3436, atomGroup: 8, atomRank: 2)
!3468 = !DILocation(line: 1692, column: 19, scope: !3436, atomGroup: 8, atomRank: 1)
!3469 = !DILocation(line: 1695, column: 12, scope: !3442)
!3470 = !DILocation(line: 1695, column: 18, scope: !3442)
!3471 = !DILocation(line: 1699, column: 1, scope: !3414, atomGroup: 13, atomRank: 1)
!3472 = distinct !DISubprogram(name: "EftAnimPart_Kill", scope: !67, file: !67, line: 1403, type: !3408, scopeLine: 1403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3473, keyInstructions: true)
!3473 = !{!3474}
!3474 = !DILocalVariable(name: "task", arg: 1, scope: !3472, file: !67, line: 1403, type: !1526)
!3475 = !DILocation(line: 0, scope: !3472)
!3476 = !DILocation(line: 0, scope: !3414, inlinedAt: !3477)
!3477 = distinct !DILocation(line: 1404, column: 9, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3472, file: !67, line: 1404, column: 9)
!3479 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3477, atomGroup: 1, atomRank: 2)
!3480 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3477, atomGroup: 1, atomRank: 1)
!3481 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3477)
!3482 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3477)
!3483 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3477, atomGroup: 3, atomRank: 2)
!3484 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3477, atomGroup: 3, atomRank: 1)
!3485 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3477)
!3486 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3477)
!3487 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3477, atomGroup: 5, atomRank: 2)
!3488 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3477, atomGroup: 5, atomRank: 1)
!3489 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3477)
!3490 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3477, atomGroup: 7, atomRank: 2)
!3491 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3477)
!3492 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3477)
!3493 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3477)
!3494 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3477, atomGroup: 8, atomRank: 2)
!3495 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3477, atomGroup: 8, atomRank: 1)
!3496 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3477)
!3497 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3477)
!3498 = !DILocation(line: 1404, column: 9, scope: !3478, atomGroup: 1, atomRank: 2)
!3499 = !DILocation(line: 1404, column: 9, scope: !3478, atomGroup: 1, atomRank: 1)
!3500 = !DILocation(line: 1405, column: 60, scope: !3501, atomGroup: 2, atomRank: 2)
!3501 = distinct !DILexicalBlock(scope: !3478, file: !67, line: 1404, column: 36)
!3502 = !DILocation(line: 1405, column: 60, scope: !3501, atomGroup: 2, atomRank: 1)
!3503 = !DILocation(line: 1406, column: 9, scope: !3501, atomGroup: 3, atomRank: 1)
!3504 = !DILocation(line: 1409, column: 1, scope: !3472, atomGroup: 5, atomRank: 1)
!3505 = distinct !DISubprogram(name: "EftAnimPart_SetType", scope: !67, file: !67, line: 1412, type: !3506, scopeLine: 1412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3508, keyInstructions: true)
!3506 = !DISubroutineType(types: !3507)
!3507 = !{!119, !1526, !119}
!3508 = !{!3509, !3510}
!3509 = !DILocalVariable(name: "task", arg: 1, scope: !3505, file: !67, line: 1412, type: !1526)
!3510 = !DILocalVariable(name: "type", arg: 2, scope: !3505, file: !67, line: 1412, type: !119)
!3511 = !DILocation(line: 0, scope: !3505)
!3512 = !DILocation(line: 0, scope: !3414, inlinedAt: !3513)
!3513 = distinct !DILocation(line: 1413, column: 9, scope: !3514)
!3514 = distinct !DILexicalBlock(scope: !3505, file: !67, line: 1413, column: 9)
!3515 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3513, atomGroup: 1, atomRank: 2)
!3516 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3513, atomGroup: 1, atomRank: 1)
!3517 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3513)
!3518 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3513)
!3519 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3513, atomGroup: 3, atomRank: 2)
!3520 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3513, atomGroup: 3, atomRank: 1)
!3521 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3513)
!3522 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3513)
!3523 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3513, atomGroup: 5, atomRank: 2)
!3524 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3513, atomGroup: 5, atomRank: 1)
!3525 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3513)
!3526 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3513, atomGroup: 7, atomRank: 2)
!3527 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3513)
!3528 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3513)
!3529 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3513)
!3530 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3513, atomGroup: 8, atomRank: 2)
!3531 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3513, atomGroup: 8, atomRank: 1)
!3532 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3513)
!3533 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3513)
!3534 = !DILocation(line: 1413, column: 9, scope: !3514, atomGroup: 1, atomRank: 2)
!3535 = !DILocation(line: 1413, column: 9, scope: !3514, atomGroup: 1, atomRank: 1)
!3536 = !DILocation(line: 1414, column: 54, scope: !3537)
!3537 = distinct !DILexicalBlock(scope: !3514, file: !67, line: 1413, column: 36)
!3538 = !DILocation(line: 1414, column: 59, scope: !3537, atomGroup: 2, atomRank: 1)
!3539 = !DILocation(line: 1415, column: 9, scope: !3537, atomGroup: 3, atomRank: 1)
!3540 = !DILocation(line: 1418, column: 1, scope: !3505, atomGroup: 5, atomRank: 1)
!3541 = distinct !DISubprogram(name: "EftAnimPart_SetPos", scope: !67, file: !67, line: 1421, type: !3542, scopeLine: 1421, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3544, keyInstructions: true)
!3542 = !DISubroutineType(types: !3543)
!3543 = !{!119, !1526, !525}
!3544 = !{!3545, !3546}
!3545 = !DILocalVariable(name: "task", arg: 1, scope: !3541, file: !67, line: 1421, type: !1526)
!3546 = !DILocalVariable(name: "pos", arg: 2, scope: !3541, file: !67, line: 1421, type: !525)
!3547 = !DILocation(line: 0, scope: !3541)
!3548 = !DILocation(line: 0, scope: !3414, inlinedAt: !3549)
!3549 = distinct !DILocation(line: 1422, column: 9, scope: !3550)
!3550 = distinct !DILexicalBlock(scope: !3541, file: !67, line: 1422, column: 9)
!3551 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3549, atomGroup: 1, atomRank: 2)
!3552 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3549, atomGroup: 1, atomRank: 1)
!3553 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3549)
!3554 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3549)
!3555 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3549, atomGroup: 3, atomRank: 2)
!3556 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3549, atomGroup: 3, atomRank: 1)
!3557 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3549)
!3558 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3549)
!3559 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3549, atomGroup: 5, atomRank: 2)
!3560 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3549, atomGroup: 5, atomRank: 1)
!3561 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3549)
!3562 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3549, atomGroup: 7, atomRank: 2)
!3563 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3549)
!3564 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3549)
!3565 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3549)
!3566 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3549, atomGroup: 8, atomRank: 2)
!3567 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3549, atomGroup: 8, atomRank: 1)
!3568 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3549)
!3569 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3549)
!3570 = !DILocation(line: 1422, column: 9, scope: !3550, atomGroup: 1, atomRank: 2)
!3571 = !DILocation(line: 1422, column: 9, scope: !3550, atomGroup: 1, atomRank: 1)
!3572 = !DILocation(line: 1423, column: 27, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3550, file: !67, line: 1422, column: 36)
!3574 = !DILocation(line: 1423, column: 9, scope: !3573)
!3575 = !DILocation(line: 1424, column: 9, scope: !3573, atomGroup: 2, atomRank: 1)
!3576 = !DILocation(line: 1427, column: 1, scope: !3541, atomGroup: 4, atomRank: 1)
!3577 = !DISubprogram(name: "EftSprAnim_SetPos", scope: !67, file: !67, line: 94, type: !3578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3578 = !DISubroutineType(types: !3579)
!3579 = !{null, !249, !525}
!3580 = distinct !DISubprogram(name: "EftAnimPart_SetSize", scope: !67, file: !67, line: 1430, type: !3581, scopeLine: 1430, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3583, keyInstructions: true)
!3581 = !DISubroutineType(types: !3582)
!3582 = !{!119, !1526, !3}
!3583 = !{!3584, !3585, !3586, !3587}
!3584 = !DILocalVariable(name: "task", arg: 1, scope: !3580, file: !67, line: 1430, type: !1526)
!3585 = !DILocalVariable(name: "size", arg: 2, scope: !3580, file: !67, line: 1430, type: !3)
!3586 = !DILocalVariable(name: "v", scope: !3580, file: !67, line: 1431, type: !126)
!3587 = !DILocalVariable(name: "w", scope: !3588, file: !67, line: 1434, type: !106)
!3588 = distinct !DILexicalBlock(scope: !3589, file: !67, line: 1433, column: 36)
!3589 = distinct !DILexicalBlock(scope: !3580, file: !67, line: 1433, column: 9)
!3590 = distinct !DIAssignID()
!3591 = !DILocation(line: 0, scope: !3580)
!3592 = !DILocation(line: 1431, column: 5, scope: !3580)
!3593 = !DILocation(line: 0, scope: !3414, inlinedAt: !3594)
!3594 = distinct !DILocation(line: 1433, column: 9, scope: !3589)
!3595 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3594, atomGroup: 1, atomRank: 2)
!3596 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3594, atomGroup: 1, atomRank: 1)
!3597 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3594)
!3598 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3594)
!3599 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3594, atomGroup: 3, atomRank: 2)
!3600 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3594, atomGroup: 3, atomRank: 1)
!3601 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3594)
!3602 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3594)
!3603 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3594, atomGroup: 5, atomRank: 2)
!3604 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3594, atomGroup: 5, atomRank: 1)
!3605 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3594)
!3606 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3594, atomGroup: 7, atomRank: 2)
!3607 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3594)
!3608 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3594)
!3609 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3594)
!3610 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3594, atomGroup: 8, atomRank: 2)
!3611 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3594, atomGroup: 8, atomRank: 1)
!3612 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3594)
!3613 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3594)
!3614 = !DILocation(line: 1433, column: 9, scope: !3589, atomGroup: 1, atomRank: 2)
!3615 = !DILocation(line: 1433, column: 9, scope: !3589, atomGroup: 1, atomRank: 1)
!3616 = !DILocation(line: 0, scope: !3588)
!3617 = !DILocation(line: 1436, column: 9, scope: !3588)
!3618 = !DILocation(line: 1437, column: 29, scope: !3588)
!3619 = !DILocation(line: 1437, column: 9, scope: !3588)
!3620 = !DILocation(line: 1441, column: 1, scope: !3580)
!3621 = !DILocation(line: 1441, column: 1, scope: !3580, atomGroup: 5, atomRank: 1)
!3622 = !DISubprogram(name: "EftSprAnim_SetScale", scope: !67, file: !67, line: 96, type: !3578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3623 = distinct !DISubprogram(name: "EftAnimPart_SetDir", scope: !67, file: !67, line: 1444, type: !3542, scopeLine: 1444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3624, keyInstructions: true)
!3624 = !{!3625, !3626}
!3625 = !DILocalVariable(name: "task", arg: 1, scope: !3623, file: !67, line: 1444, type: !1526)
!3626 = !DILocalVariable(name: "dir", arg: 2, scope: !3623, file: !67, line: 1444, type: !525)
!3627 = !DILocation(line: 0, scope: !3623)
!3628 = !DILocation(line: 0, scope: !3414, inlinedAt: !3629)
!3629 = distinct !DILocation(line: 1445, column: 9, scope: !3630)
!3630 = distinct !DILexicalBlock(scope: !3623, file: !67, line: 1445, column: 9)
!3631 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3629, atomGroup: 1, atomRank: 2)
!3632 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3629, atomGroup: 1, atomRank: 1)
!3633 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3629)
!3634 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3629)
!3635 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3629, atomGroup: 3, atomRank: 2)
!3636 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3629, atomGroup: 3, atomRank: 1)
!3637 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3629)
!3638 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3629)
!3639 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3629, atomGroup: 5, atomRank: 2)
!3640 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3629, atomGroup: 5, atomRank: 1)
!3641 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3629)
!3642 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3629, atomGroup: 7, atomRank: 2)
!3643 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3629)
!3644 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3629)
!3645 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3629)
!3646 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3629, atomGroup: 8, atomRank: 2)
!3647 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3629, atomGroup: 8, atomRank: 1)
!3648 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3629)
!3649 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3629)
!3650 = !DILocation(line: 1445, column: 9, scope: !3630, atomGroup: 1, atomRank: 2)
!3651 = !DILocation(line: 1445, column: 9, scope: !3630, atomGroup: 1, atomRank: 1)
!3652 = !DILocation(line: 1446, column: 27, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3630, file: !67, line: 1445, column: 36)
!3654 = !DILocation(line: 1446, column: 9, scope: !3653)
!3655 = !DILocation(line: 1447, column: 9, scope: !3653, atomGroup: 2, atomRank: 1)
!3656 = !DILocation(line: 1450, column: 1, scope: !3623, atomGroup: 4, atomRank: 1)
!3657 = !DISubprogram(name: "EftSprAnim_SetDir", scope: !67, file: !67, line: 95, type: !3578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3658 = distinct !DISubprogram(name: "EftAnimPart_SetDelay", scope: !67, file: !67, line: 1453, type: !3581, scopeLine: 1453, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3659, keyInstructions: true)
!3659 = !{!3660, !3661}
!3660 = !DILocalVariable(name: "task", arg: 1, scope: !3658, file: !67, line: 1453, type: !1526)
!3661 = !DILocalVariable(name: "frames", arg: 2, scope: !3658, file: !67, line: 1453, type: !3)
!3662 = !DILocation(line: 0, scope: !3658)
!3663 = !DILocation(line: 0, scope: !3414, inlinedAt: !3664)
!3664 = distinct !DILocation(line: 1454, column: 9, scope: !3665)
!3665 = distinct !DILexicalBlock(scope: !3658, file: !67, line: 1454, column: 9)
!3666 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3664, atomGroup: 1, atomRank: 2)
!3667 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3664, atomGroup: 1, atomRank: 1)
!3668 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3664)
!3669 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3664)
!3670 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3664, atomGroup: 3, atomRank: 2)
!3671 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3664, atomGroup: 3, atomRank: 1)
!3672 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3664)
!3673 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3664)
!3674 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3664, atomGroup: 5, atomRank: 2)
!3675 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3664, atomGroup: 5, atomRank: 1)
!3676 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3664)
!3677 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3664, atomGroup: 7, atomRank: 2)
!3678 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3664)
!3679 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3664)
!3680 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3664)
!3681 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3664, atomGroup: 8, atomRank: 2)
!3682 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3664, atomGroup: 8, atomRank: 1)
!3683 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3664)
!3684 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3664)
!3685 = !DILocation(line: 1454, column: 9, scope: !3665, atomGroup: 1, atomRank: 2)
!3686 = !DILocation(line: 1454, column: 9, scope: !3665, atomGroup: 1, atomRank: 1)
!3687 = !DILocation(line: 1455, column: 54, scope: !3688)
!3688 = distinct !DILexicalBlock(scope: !3665, file: !67, line: 1454, column: 36)
!3689 = !DILocation(line: 1455, column: 60, scope: !3688, atomGroup: 2, atomRank: 1)
!3690 = !DILocation(line: 1456, column: 9, scope: !3688, atomGroup: 3, atomRank: 1)
!3691 = !DILocation(line: 1459, column: 1, scope: !3658, atomGroup: 5, atomRank: 1)
!3692 = distinct !DISubprogram(name: "EftAnimPart_SetHold", scope: !67, file: !67, line: 1462, type: !3581, scopeLine: 1462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3693, keyInstructions: true)
!3693 = !{!3694, !3695}
!3694 = !DILocalVariable(name: "task", arg: 1, scope: !3692, file: !67, line: 1462, type: !1526)
!3695 = !DILocalVariable(name: "frames", arg: 2, scope: !3692, file: !67, line: 1462, type: !3)
!3696 = !DILocation(line: 0, scope: !3692)
!3697 = !DILocation(line: 0, scope: !3414, inlinedAt: !3698)
!3698 = distinct !DILocation(line: 1463, column: 9, scope: !3699)
!3699 = distinct !DILexicalBlock(scope: !3692, file: !67, line: 1463, column: 9)
!3700 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3698, atomGroup: 1, atomRank: 2)
!3701 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3698, atomGroup: 1, atomRank: 1)
!3702 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3698)
!3703 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3698)
!3704 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3698, atomGroup: 3, atomRank: 2)
!3705 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3698, atomGroup: 3, atomRank: 1)
!3706 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3698)
!3707 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3698)
!3708 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3698, atomGroup: 5, atomRank: 2)
!3709 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3698, atomGroup: 5, atomRank: 1)
!3710 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3698)
!3711 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3698, atomGroup: 7, atomRank: 2)
!3712 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3698)
!3713 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3698)
!3714 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3698)
!3715 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3698, atomGroup: 8, atomRank: 2)
!3716 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3698, atomGroup: 8, atomRank: 1)
!3717 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3698)
!3718 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3698)
!3719 = !DILocation(line: 1463, column: 9, scope: !3699, atomGroup: 1, atomRank: 2)
!3720 = !DILocation(line: 1463, column: 9, scope: !3699, atomGroup: 1, atomRank: 1)
!3721 = !DILocation(line: 1464, column: 54, scope: !3722)
!3722 = distinct !DILexicalBlock(scope: !3699, file: !67, line: 1463, column: 36)
!3723 = !DILocation(line: 1464, column: 59, scope: !3722, atomGroup: 2, atomRank: 1)
!3724 = !DILocation(line: 1465, column: 9, scope: !3722, atomGroup: 3, atomRank: 1)
!3725 = !DILocation(line: 1468, column: 1, scope: !3692, atomGroup: 5, atomRank: 1)
!3726 = distinct !DISubprogram(name: "EftAnimPart_SetFade", scope: !67, file: !67, line: 1471, type: !3581, scopeLine: 1471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3727, keyInstructions: true)
!3727 = !{!3728, !3729, !3730}
!3728 = !DILocalVariable(name: "task", arg: 1, scope: !3726, file: !67, line: 1471, type: !1526)
!3729 = !DILocalVariable(name: "frames", arg: 2, scope: !3726, file: !67, line: 1471, type: !3)
!3730 = !DILocalVariable(name: "w", scope: !3731, file: !67, line: 1473, type: !106)
!3731 = distinct !DILexicalBlock(scope: !3732, file: !67, line: 1472, column: 36)
!3732 = distinct !DILexicalBlock(scope: !3726, file: !67, line: 1472, column: 9)
!3733 = !DILocation(line: 0, scope: !3726)
!3734 = !DILocation(line: 0, scope: !3414, inlinedAt: !3735)
!3735 = distinct !DILocation(line: 1472, column: 9, scope: !3732)
!3736 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3735, atomGroup: 1, atomRank: 2)
!3737 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3735, atomGroup: 1, atomRank: 1)
!3738 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3735)
!3739 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3735)
!3740 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3735, atomGroup: 3, atomRank: 2)
!3741 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3735, atomGroup: 3, atomRank: 1)
!3742 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3735)
!3743 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3735)
!3744 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3735, atomGroup: 5, atomRank: 2)
!3745 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3735, atomGroup: 5, atomRank: 1)
!3746 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3735)
!3747 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3735, atomGroup: 7, atomRank: 2)
!3748 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3735)
!3749 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3735)
!3750 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3735)
!3751 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3735, atomGroup: 8, atomRank: 2)
!3752 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3735, atomGroup: 8, atomRank: 1)
!3753 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3735)
!3754 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3735)
!3755 = !DILocation(line: 1472, column: 9, scope: !3732, atomGroup: 1, atomRank: 2)
!3756 = !DILocation(line: 1472, column: 9, scope: !3732, atomGroup: 1, atomRank: 1)
!3757 = !DILocation(line: 0, scope: !3731)
!3758 = !DILocation(line: 1475, column: 12, scope: !3731)
!3759 = !DILocation(line: 1475, column: 17, scope: !3731, atomGroup: 3, atomRank: 1)
!3760 = !DILocation(line: 1476, column: 12, scope: !3731)
!3761 = !DILocation(line: 1476, column: 21, scope: !3731, atomGroup: 4, atomRank: 1)
!3762 = !DILocation(line: 1480, column: 1, scope: !3726, atomGroup: 7, atomRank: 1)
!3763 = distinct !DISubprogram(name: "EftAnimPart_IsAlive", scope: !67, file: !67, line: 1483, type: !3408, scopeLine: 1483, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3764, keyInstructions: true)
!3764 = !{!3765}
!3765 = !DILocalVariable(name: "task", arg: 1, scope: !3763, file: !67, line: 1483, type: !1526)
!3766 = !DILocation(line: 0, scope: !3763)
!3767 = !DILocation(line: 0, scope: !3414, inlinedAt: !3768)
!3768 = distinct !DILocation(line: 1484, column: 12, scope: !3763)
!3769 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3768, atomGroup: 1, atomRank: 2)
!3770 = !DILocation(line: 1682, column: 14, scope: !3421, inlinedAt: !3768, atomGroup: 1, atomRank: 1)
!3771 = !DILocation(line: 1685, column: 20, scope: !3424, inlinedAt: !3768)
!3772 = !DILocation(line: 1685, column: 26, scope: !3424, inlinedAt: !3768)
!3773 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3768, atomGroup: 3, atomRank: 2)
!3774 = !DILocation(line: 1685, column: 9, scope: !3424, inlinedAt: !3768, atomGroup: 3, atomRank: 1)
!3775 = !DILocation(line: 1688, column: 15, scope: !3429, inlinedAt: !3768)
!3776 = !DILocation(line: 1688, column: 9, scope: !3429, inlinedAt: !3768)
!3777 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3768, atomGroup: 5, atomRank: 2)
!3778 = !DILocation(line: 1688, column: 22, scope: !3429, inlinedAt: !3768, atomGroup: 5, atomRank: 1)
!3779 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3768)
!3780 = !DILocation(line: 1691, column: 15, scope: !3414, inlinedAt: !3768, atomGroup: 7, atomRank: 2)
!3781 = !DILocation(line: 1692, column: 12, scope: !3436, inlinedAt: !3768)
!3782 = !DILocation(line: 1692, column: 28, scope: !3436, inlinedAt: !3768)
!3783 = !DILocation(line: 1692, column: 22, scope: !3436, inlinedAt: !3768)
!3784 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3768, atomGroup: 8, atomRank: 2)
!3785 = !DILocation(line: 1692, column: 19, scope: !3436, inlinedAt: !3768, atomGroup: 8, atomRank: 1)
!3786 = !DILocation(line: 1695, column: 12, scope: !3442, inlinedAt: !3768)
!3787 = !DILocation(line: 1695, column: 18, scope: !3442, inlinedAt: !3768)
!3788 = !DILocation(line: 1484, column: 5, scope: !3763, atomGroup: 1, atomRank: 1)
!3789 = distinct !DISubprogram(name: "EftAnimPartMgr_Init", scope: !67, file: !67, line: 1488, type: !1545, scopeLine: 1488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3790, keyInstructions: true)
!3790 = !{!3791}
!3791 = !DILocalVariable(name: "task", arg: 1, scope: !3789, file: !67, line: 1488, type: !1526)
!3792 = !DILocation(line: 0, scope: !3789)
!3793 = !DILocation(line: 1489, column: 24, scope: !3789, atomGroup: 1, atomRank: 3)
!3794 = !DILocation(line: 1489, column: 24, scope: !3789, atomGroup: 1, atomRank: 2)
!3795 = !DILocation(line: 1489, column: 22, scope: !3789, atomGroup: 1, atomRank: 1)
!3796 = !DILocation(line: 1490, column: 1, scope: !3789, atomGroup: 2, atomRank: 1)
!3797 = distinct !DISubprogram(name: "EftAnimPartMgr_Term", scope: !67, file: !67, line: 1493, type: !1572, scopeLine: 1493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3798 = !DILocation(line: 1494, column: 1, scope: !3797, atomGroup: 1, atomRank: 1)
!3799 = distinct !DISubprogram(name: "EftAnimPartMgr_Update", scope: !67, file: !67, line: 1497, type: !1572, scopeLine: 1497, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!3800 = !DILocation(line: 1498, column: 1, scope: !3799, atomGroup: 1, atomRank: 1)
!3801 = distinct !DISubprogram(name: "EftAnimPart_Init", scope: !67, file: !67, line: 1501, type: !3802, scopeLine: 1501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3804, keyInstructions: true)
!3802 = !DISubroutineType(types: !3803)
!3803 = !{null, !1526, !3400}
!3804 = !{!3805, !3806, !3807, !3808}
!3805 = !DILocalVariable(name: "task", arg: 1, scope: !3801, file: !67, line: 1501, type: !1526)
!3806 = !DILocalVariable(name: "arg", arg: 2, scope: !3801, file: !67, line: 1501, type: !3400)
!3807 = !DILocalVariable(name: "w", scope: !3801, file: !67, line: 1502, type: !106)
!3808 = !DILocalVariable(name: "v", scope: !3801, file: !67, line: 1503, type: !126)
!3809 = distinct !DIAssignID()
!3810 = !DILocation(line: 0, scope: !3801)
!3811 = !DILocation(line: 1502, column: 44, scope: !3801)
!3812 = !DILocation(line: 1502, column: 44, scope: !3801, atomGroup: 1, atomRank: 2)
!3813 = !DILocation(line: 1503, column: 5, scope: !3801)
!3814 = !DILocation(line: 1505, column: 12, scope: !3801)
!3815 = !DILocation(line: 1505, column: 5, scope: !3801)
!3816 = !DILocation(line: 1506, column: 8, scope: !3801)
!3817 = !DILocation(line: 1506, column: 14, scope: !3801, atomGroup: 2, atomRank: 1)
!3818 = !DILocation(line: 1507, column: 33, scope: !3801)
!3819 = !DILocation(line: 1507, column: 26, scope: !3801)
!3820 = !DILocation(line: 1507, column: 45, scope: !3801)
!3821 = !DILocation(line: 1507, column: 38, scope: !3801)
!3822 = !DILocation(line: 1507, column: 5, scope: !3801)
!3823 = !DILocation(line: 1508, column: 23, scope: !3801)
!3824 = !DILocation(line: 1508, column: 23, scope: !3801, atomGroup: 3, atomRank: 3)
!3825 = !DILocation(line: 1508, column: 17, scope: !3801, atomGroup: 3, atomRank: 2)
!3826 = !DILocation(line: 1508, column: 8, scope: !3801)
!3827 = !DILocation(line: 1508, column: 15, scope: !3801, atomGroup: 3, atomRank: 1)
!3828 = !DILocation(line: 1509, column: 8, scope: !3801)
!3829 = !DILocation(line: 1509, column: 14, scope: !3801)
!3830 = !DILocation(line: 1509, column: 14, scope: !3801, atomGroup: 4, atomRank: 2)
!3831 = !DILocation(line: 1509, column: 14, scope: !3801, atomGroup: 4, atomRank: 1)
!3832 = !DILocation(line: 1510, column: 14, scope: !3833)
!3833 = distinct !DILexicalBlock(scope: !3801, file: !67, line: 1510, column: 9)
!3834 = !DILocation(line: 1510, column: 19, scope: !3833, atomGroup: 5, atomRank: 2)
!3835 = !DILocation(line: 1510, column: 19, scope: !3833, atomGroup: 5, atomRank: 1)
!3836 = !DILocation(line: 1511, column: 29, scope: !3837, atomGroup: 6, atomRank: 2)
!3837 = distinct !DILexicalBlock(scope: !3833, file: !67, line: 1510, column: 29)
!3838 = !DILocation(line: 1511, column: 12, scope: !3837)
!3839 = !DILocation(line: 1511, column: 17, scope: !3837, atomGroup: 6, atomRank: 1)
!3840 = !DILocation(line: 1512, column: 18, scope: !3837, atomGroup: 7, atomRank: 2)
!3841 = !DILocation(line: 1512, column: 18, scope: !3837, atomGroup: 7, atomRank: 1)
!3842 = !DILocation(line: 1513, column: 5, scope: !3837)
!3843 = !DILocation(line: 1514, column: 49, scope: !3801)
!3844 = !DILocation(line: 1514, column: 5, scope: !3801)
!3845 = !DILocation(line: 1515, column: 58, scope: !3801)
!3846 = !DILocation(line: 1515, column: 26, scope: !3801)
!3847 = !DILocation(line: 1515, column: 5, scope: !3801)
!3848 = !DILocation(line: 1516, column: 58, scope: !3801)
!3849 = !DILocation(line: 1516, column: 26, scope: !3801)
!3850 = !DILocation(line: 1516, column: 5, scope: !3801)
!3851 = !DILocation(line: 1517, column: 5, scope: !3801)
!3852 = !DILocation(line: 1518, column: 1, scope: !3801)
!3853 = !DILocation(line: 1518, column: 1, scope: !3801, atomGroup: 8, atomRank: 1)
!3854 = !DISubprogram(name: "EftSprAnim_Create", scope: !67, file: !67, line: 89, type: !3855, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3855 = !DISubroutineType(types: !3856)
!3856 = !{null, !249, !249, !249}
!3857 = distinct !DISubprogram(name: "EftAnimPart_Term", scope: !67, file: !67, line: 1521, type: !1545, scopeLine: 1521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3858, keyInstructions: true)
!3858 = !{!3859}
!3859 = !DILocalVariable(name: "task", arg: 1, scope: !3857, file: !67, line: 1521, type: !1526)
!3860 = !DILocation(line: 0, scope: !3857)
!3861 = !DILocation(line: 1522, column: 30, scope: !3857)
!3862 = !DILocation(line: 1522, column: 24, scope: !3857)
!3863 = !DILocation(line: 1522, column: 5, scope: !3857)
!3864 = !DILocation(line: 1523, column: 1, scope: !3857, atomGroup: 1, atomRank: 1)
!3865 = !DISubprogram(name: "EftSprAnim_Destroy", scope: !67, file: !67, line: 90, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3866 = !DISubroutineType(types: !3867)
!3867 = !{null, !249}
!3868 = distinct !DISubprogram(name: "EftAnimPart_Reset", scope: !67, file: !67, line: 1526, type: !1545, scopeLine: 1526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3869, keyInstructions: true)
!3869 = !{!3870}
!3870 = !DILocalVariable(name: "task", arg: 1, scope: !3868, file: !67, line: 1526, type: !1526)
!3871 = !DILocation(line: 0, scope: !3868)
!3872 = !DILocation(line: 1527, column: 5, scope: !3868)
!3873 = !DILocation(line: 1528, column: 1, scope: !3868, atomGroup: 1, atomRank: 1)
!3874 = distinct !DISubprogram(name: "Port_EftAnimPartSetTerrainSphere", scope: !67, file: !67, line: 1533, type: !3875, scopeLine: 1533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3877, keyInstructions: true)
!3875 = !DISubroutineType(types: !3876)
!3876 = !{null, !249, !120}
!3877 = !{!3878, !3879, !3880, !3882}
!3878 = !DILocalVariable(name: "raw", arg: 1, scope: !3874, file: !67, line: 1533, type: !249)
!3879 = !DILocalVariable(name: "technique", arg: 2, scope: !3874, file: !67, line: 1533, type: !120)
!3880 = !DILocalVariable(name: "task", scope: !3874, file: !67, line: 1534, type: !3881)
!3881 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1527, size: 32)
!3882 = !DILocalVariable(name: "part", scope: !3883, file: !67, line: 1536, type: !106)
!3883 = distinct !DILexicalBlock(scope: !3884, file: !67, line: 1535, column: 15)
!3884 = distinct !DILexicalBlock(scope: !3874, file: !67, line: 1535, column: 9)
!3885 = !DILocation(line: 0, scope: !3874)
!3886 = !DILocation(line: 1534, column: 39, scope: !3874, atomGroup: 1, atomRank: 2)
!3887 = !DILocation(line: 1535, column: 9, scope: !3884, atomGroup: 2, atomRank: 2)
!3888 = !DILocation(line: 1535, column: 9, scope: !3884, atomGroup: 2, atomRank: 1)
!3889 = !DILocation(line: 1536, column: 51, scope: !3883)
!3890 = !DILocation(line: 1536, column: 51, scope: !3883, atomGroup: 3, atomRank: 2)
!3891 = !DILocation(line: 0, scope: !3883)
!3892 = !DILocation(line: 1537, column: 15, scope: !3883)
!3893 = !DILocation(line: 1537, column: 21, scope: !3883)
!3894 = !DILocation(line: 1537, column: 21, scope: !3883, atomGroup: 4, atomRank: 2)
!3895 = !DILocation(line: 1537, column: 21, scope: !3883, atomGroup: 4, atomRank: 1)
!3896 = !DILocation(line: 1538, column: 15, scope: !3883)
!3897 = !DILocation(line: 1538, column: 35, scope: !3883, atomGroup: 5, atomRank: 1)
!3898 = !DILocation(line: 1539, column: 5, scope: !3883)
!3899 = !DILocation(line: 1540, column: 1, scope: !3874, atomGroup: 6, atomRank: 1)
!3900 = distinct !DISubprogram(name: "EftAnimPart_Update", scope: !67, file: !67, line: 1544, type: !1545, scopeLine: 1544, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3901, keyInstructions: true)
!3901 = !{!3902, !3903, !3904, !3905}
!3902 = !DILocalVariable(name: "task", arg: 1, scope: !3900, file: !67, line: 1544, type: !1526)
!3903 = !DILocalVariable(name: "w", scope: !3900, file: !67, line: 1545, type: !106)
!3904 = !DILocalVariable(name: "a", scope: !3900, file: !67, line: 1546, type: !3)
!3905 = !DILocalVariable(name: "c", scope: !3900, file: !67, line: 1547, type: !126)
!3906 = distinct !DIAssignID()
!3907 = !DILocation(line: 0, scope: !3900)
!3908 = !DILocation(line: 1545, column: 44, scope: !3900)
!3909 = !DILocation(line: 1545, column: 44, scope: !3900, atomGroup: 1, atomRank: 2)
!3910 = !DILocation(line: 1547, column: 5, scope: !3900)
!3911 = !DILocation(line: 1549, column: 38, scope: !3912)
!3912 = distinct !DILexicalBlock(scope: !3900, file: !67, line: 1549, column: 9)
!3913 = !DILocation(line: 1549, column: 42, scope: !3912)
!3914 = !DILocation(line: 1549, column: 50, scope: !3912)
!3915 = !DILocation(line: 1549, column: 10, scope: !3912)
!3916 = !DILocation(line: 1549, column: 10, scope: !3912, atomGroup: 3, atomRank: 2)
!3917 = !DILocation(line: 1549, column: 9, scope: !3912, atomGroup: 3, atomRank: 1)
!3918 = !DILocation(line: 1550, column: 16, scope: !3919)
!3919 = distinct !DILexicalBlock(scope: !3920, file: !67, line: 1550, column: 13)
!3920 = distinct !DILexicalBlock(scope: !3912, file: !67, line: 1549, column: 57)
!3921 = !DILocation(line: 1550, column: 22, scope: !3919, atomGroup: 4, atomRank: 2)
!3922 = !DILocation(line: 1550, column: 22, scope: !3919, atomGroup: 4, atomRank: 1)
!3923 = !DILocation(line: 1551, column: 29, scope: !3924)
!3924 = distinct !DILexicalBlock(scope: !3919, file: !67, line: 1550, column: 33)
!3925 = !DILocation(line: 1551, column: 13, scope: !3924)
!3926 = !DILocation(line: 1552, column: 16, scope: !3924)
!3927 = !DILocation(line: 1552, column: 22, scope: !3924)
!3928 = !DILocation(line: 1552, column: 22, scope: !3924, atomGroup: 5, atomRank: 2)
!3929 = !DILocation(line: 1552, column: 22, scope: !3924, atomGroup: 5, atomRank: 1)
!3930 = !DILocation(line: 1554, column: 27, scope: !3931)
!3931 = distinct !DILexicalBlock(scope: !3924, file: !67, line: 1554, column: 17)
!3932 = !DILocation(line: 1554, column: 41, scope: !3931, atomGroup: 6, atomRank: 2)
!3933 = !DILocation(line: 1554, column: 41, scope: !3931, atomGroup: 6, atomRank: 1)
!3934 = !DILocation(line: 1557, column: 61, scope: !3935)
!3935 = distinct !DILexicalBlock(scope: !3936, file: !67, line: 1557, column: 21)
!3936 = distinct !DILexicalBlock(scope: !3931, file: !67, line: 1555, column: 23)
!3937 = !DILocation(line: 1557, column: 69, scope: !3935)
!3938 = !DILocation(line: 1557, column: 94, scope: !3935)
!3939 = !DILocation(line: 1557, column: 90, scope: !3935)
!3940 = !DILocation(line: 1557, column: 116, scope: !3935)
!3941 = !DILocation(line: 1557, column: 112, scope: !3935)
!3942 = !DILocation(line: 1557, column: 21, scope: !3935)
!3943 = !DILocation(line: 1557, column: 21, scope: !3935, atomGroup: 7, atomRank: 2)
!3944 = !DILocation(line: 1561, column: 20, scope: !3945)
!3945 = distinct !DILexicalBlock(scope: !3924, file: !67, line: 1561, column: 17)
!3946 = !DILocation(line: 1557, column: 21, scope: !3935, atomGroup: 7, atomRank: 1)
!3947 = !DILocation(line: 1558, column: 30, scope: !3935, atomGroup: 8, atomRank: 2)
!3948 = !DILocation(line: 1558, column: 30, scope: !3935, atomGroup: 8, atomRank: 1)
!3949 = !DILocation(line: 1558, column: 21, scope: !3935)
!3950 = !DILocation(line: 1561, column: 26, scope: !3945)
!3951 = !DILocation(line: 1561, column: 26, scope: !3945, atomGroup: 9, atomRank: 2)
!3952 = !DILocation(line: 1561, column: 26, scope: !3945, atomGroup: 9, atomRank: 1)
!3953 = !DILocation(line: 1562, column: 20, scope: !3954)
!3954 = distinct !DILexicalBlock(scope: !3945, file: !67, line: 1561, column: 34)
!3955 = !DILocation(line: 1562, column: 25, scope: !3954)
!3956 = !DILocation(line: 1562, column: 25, scope: !3954, atomGroup: 10, atomRank: 2)
!3957 = !DILocation(line: 1562, column: 25, scope: !3954, atomGroup: 10, atomRank: 1)
!3958 = !DILocation(line: 1563, column: 29, scope: !3959, atomGroup: 11, atomRank: 2)
!3959 = distinct !DILexicalBlock(scope: !3954, file: !67, line: 1563, column: 21)
!3960 = !DILocation(line: 1563, column: 29, scope: !3959, atomGroup: 11, atomRank: 1)
!3961 = !DILocation(line: 1564, column: 30, scope: !3962, atomGroup: 12, atomRank: 2)
!3962 = distinct !DILexicalBlock(scope: !3959, file: !67, line: 1563, column: 40)
!3963 = !DILocation(line: 1564, column: 30, scope: !3962, atomGroup: 12, atomRank: 1)
!3964 = !DILocation(line: 1565, column: 17, scope: !3962)
!3965 = !DILocation(line: 1567, column: 18, scope: !3966)
!3966 = distinct !DILexicalBlock(scope: !3924, file: !67, line: 1567, column: 17)
!3967 = !DILocation(line: 1567, column: 18, scope: !3966, atomGroup: 13, atomRank: 2)
!3968 = !DILocation(line: 1567, column: 17, scope: !3966, atomGroup: 13, atomRank: 1)
!3969 = !DILocation(line: 1568, column: 26, scope: !3970)
!3970 = distinct !DILexicalBlock(scope: !3966, file: !67, line: 1567, column: 43)
!3971 = !DILocation(line: 1568, column: 26, scope: !3970, atomGroup: 14, atomRank: 2)
!3972 = !DILocation(line: 1569, column: 26, scope: !3970, atomGroup: 15, atomRank: 2)
!3973 = !DILocation(line: 1569, column: 26, scope: !3970, atomGroup: 15, atomRank: 1)
!3974 = !DILocation(line: 1570, column: 13, scope: !3970)
!3975 = !DILocation(line: 1572, column: 22, scope: !3976, atomGroup: 16, atomRank: 2)
!3976 = distinct !DILexicalBlock(scope: !3919, file: !67, line: 1571, column: 16)
!3977 = !DILocation(line: 1572, column: 22, scope: !3976, atomGroup: 16, atomRank: 1)
!3978 = !DILocation(line: 1574, column: 16, scope: !3979)
!3979 = distinct !DILexicalBlock(scope: !3920, file: !67, line: 1574, column: 13)
!3980 = !DILocation(line: 1574, column: 22, scope: !3979)
!3981 = !DILocation(line: 1574, column: 22, scope: !3979, atomGroup: 17, atomRank: 2)
!3982 = !DILocation(line: 1574, column: 22, scope: !3979, atomGroup: 17, atomRank: 1)
!3983 = !DILocation(line: 1575, column: 20, scope: !3984)
!3984 = distinct !DILexicalBlock(scope: !3985, file: !67, line: 1575, column: 17)
!3985 = distinct !DILexicalBlock(scope: !3979, file: !67, line: 1574, column: 27)
!3986 = !DILocation(line: 1575, column: 25, scope: !3984, atomGroup: 18, atomRank: 2)
!3987 = !DILocation(line: 1575, column: 25, scope: !3984, atomGroup: 18, atomRank: 1)
!3988 = !DILocation(line: 1576, column: 25, scope: !3989, atomGroup: 19, atomRank: 2)
!3989 = distinct !DILexicalBlock(scope: !3984, file: !67, line: 1575, column: 35)
!3990 = !DILocation(line: 1576, column: 25, scope: !3989, atomGroup: 19, atomRank: 1)
!3991 = !DILocation(line: 1577, column: 13, scope: !3989)
!3992 = !DILocation(line: 1578, column: 24, scope: !3993)
!3993 = distinct !DILexicalBlock(scope: !3994, file: !67, line: 1578, column: 21)
!3994 = distinct !DILexicalBlock(scope: !3984, file: !67, line: 1577, column: 20)
!3995 = !DILocation(line: 1578, column: 33, scope: !3993, atomGroup: 20, atomRank: 2)
!3996 = !DILocation(line: 0, scope: !3994)
!3997 = !DILocation(line: 1578, column: 33, scope: !3993, atomGroup: 20, atomRank: 1)
!3998 = !DILocation(line: 1579, column: 33, scope: !3999, atomGroup: 21, atomRank: 2)
!3999 = distinct !DILexicalBlock(scope: !3993, file: !67, line: 1578, column: 43)
!4000 = !DILocation(line: 1580, column: 29, scope: !3999, atomGroup: 22, atomRank: 2)
!4001 = !DILocation(line: 1580, column: 29, scope: !3999, atomGroup: 22, atomRank: 1)
!4002 = !DILocation(line: 1581, column: 17, scope: !3999)
!4003 = !DILocation(line: 1582, column: 24, scope: !4004)
!4004 = distinct !DILexicalBlock(scope: !3994, file: !67, line: 1582, column: 21)
!4005 = !DILocation(line: 1582, column: 29, scope: !4004, atomGroup: 23, atomRank: 2)
!4006 = !DILocation(line: 1582, column: 29, scope: !4004, atomGroup: 23, atomRank: 1)
!4007 = !DILocation(line: 1584, column: 30, scope: !4008, atomGroup: 25, atomRank: 2)
!4008 = distinct !DILexicalBlock(scope: !4004, file: !67, line: 1582, column: 40)
!4009 = !DILocation(line: 1584, column: 30, scope: !4008, atomGroup: 25, atomRank: 1)
!4010 = !DILocation(line: 1586, column: 17, scope: !4008)
!4011 = !DILocation(line: 1587, column: 17, scope: !3994)
!4012 = !DILocation(line: 1588, column: 37, scope: !3994)
!4013 = !DILocation(line: 1588, column: 17, scope: !3994)
!4014 = !DILocation(line: 1592, column: 12, scope: !4015)
!4015 = distinct !DILexicalBlock(scope: !3900, file: !67, line: 1592, column: 9)
!4016 = !DILocation(line: 1592, column: 18, scope: !4015)
!4017 = !DILocation(line: 1592, column: 18, scope: !4015, atomGroup: 27, atomRank: 2)
!4018 = !DILocation(line: 1592, column: 18, scope: !4015, atomGroup: 27, atomRank: 1)
!4019 = !DILocation(line: 1593, column: 9, scope: !4020)
!4020 = distinct !DILexicalBlock(scope: !4015, file: !67, line: 1592, column: 23)
!4021 = !DILocation(line: 1594, column: 5, scope: !4020)
!4022 = !DILocation(line: 1595, column: 33, scope: !4023)
!4023 = distinct !DILexicalBlock(scope: !4015, file: !67, line: 1594, column: 12)
!4024 = !DILocation(line: 1595, column: 9, scope: !4023)
!4025 = !DILocation(line: 1597, column: 1, scope: !3900)
!4026 = !DILocation(line: 1597, column: 1, scope: !3900, atomGroup: 28, atomRank: 1)
!4027 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !67, file: !67, line: 65, type: !4028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4028 = !DISubroutineType(types: !4029)
!4029 = !{!119, !119, !119}
!4030 = !DISubprogram(name: "EftSprAnim_Step", scope: !67, file: !67, line: 91, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4031 = !DISubprogram(name: "Port_EftSprAnimTerrainContact", scope: !67, file: !67, line: 1556, type: !4032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4032 = !DISubroutineType(types: !4033)
!4033 = !{!120, !249, !120, !120, !4034, !4035}
!4034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!4035 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 64)
!4036 = !DISubprogram(name: "EftSprAnim_IsPlaying", scope: !67, file: !67, line: 93, type: !4037, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4037 = !DISubroutineType(types: !4038)
!4038 = !{!119, !249}
!4039 = !DISubprogram(name: "EftSprAnim_SetColor", scope: !67, file: !67, line: 97, type: !3578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4040 = !DISubprogram(name: "EftSprAnim_KeepTextures", scope: !67, file: !67, line: 99, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4041 = distinct !DISubprogram(name: "EftAnimPart_Draw", scope: !67, file: !67, line: 1610, type: !1545, scopeLine: 1610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4042, keyInstructions: true)
!4042 = !{!4043, !4044, !4045, !4046, !4047, !4048, !4052}
!4043 = !DILocalVariable(name: "task", arg: 1, scope: !4041, file: !67, line: 1610, type: !1526)
!4044 = !DILocalVariable(name: "layer", scope: !4041, file: !67, line: 1611, type: !119)
!4045 = !DILocalVariable(name: "w", scope: !4041, file: !67, line: 1612, type: !106)
!4046 = !DILocalVariable(name: "chr", scope: !4041, file: !67, line: 1613, type: !119)
!4047 = !DILocalVariable(name: "other", scope: !4041, file: !67, line: 1614, type: !119)
!4048 = !DILocalVariable(name: "position", scope: !4049, file: !67, line: 1665, type: !6)
!4049 = distinct !DILexicalBlock(scope: !4050, file: !67, line: 1663, column: 9)
!4050 = distinct !DILexicalBlock(scope: !4051, file: !67, line: 1660, column: 23)
!4051 = distinct !DILexicalBlock(scope: !4041, file: !67, line: 1660, column: 9)
!4052 = !DILocalVariable(name: "y", scope: !4049, file: !67, line: 1666, type: !3)
!4053 = !DILocation(line: 0, scope: !4041)
!4054 = !DILocation(line: 1612, column: 44, scope: !4041)
!4055 = !DILocation(line: 1612, column: 44, scope: !4041, atomGroup: 2, atomRank: 2)
!4056 = !DILocation(line: 1613, column: 18, scope: !4041)
!4057 = !DILocation(line: 1613, column: 22, scope: !4041, atomGroup: 3, atomRank: 2)
!4058 = !DILocation(line: 1616, column: 41, scope: !4059)
!4059 = distinct !DILexicalBlock(scope: !4041, file: !67, line: 1616, column: 9)
!4060 = !DILocation(line: 1616, column: 9, scope: !4059)
!4061 = !DILocation(line: 1616, column: 9, scope: !4059, atomGroup: 5, atomRank: 2)
!4062 = !DILocation(line: 1616, column: 9, scope: !4059, atomGroup: 5, atomRank: 1)
!4063 = !DILocation(line: 1619, column: 10, scope: !4064)
!4064 = distinct !DILexicalBlock(scope: !4041, file: !67, line: 1619, column: 9)
!4065 = !DILocation(line: 1619, column: 10, scope: !4064, atomGroup: 7, atomRank: 2)
!4066 = !DILocation(line: 1619, column: 9, scope: !4064, atomGroup: 7, atomRank: 1)
!4067 = !DILocation(line: 1620, column: 17, scope: !4068)
!4068 = distinct !DILexicalBlock(scope: !4064, file: !67, line: 1619, column: 29)
!4069 = !DILocation(line: 1620, column: 44, scope: !4068, atomGroup: 8, atomRank: 3)
!4070 = !DILocation(line: 1621, column: 5, scope: !4068)
!4071 = !DILocation(line: 1624, column: 20, scope: !4041)
!4072 = !DILocation(line: 1624, column: 20, scope: !4041, atomGroup: 11, atomRank: 2)
!4073 = !DILocation(line: 1624, column: 5, scope: !4041, atomGroup: 11, atomRank: 1)
!4074 = !DILocation(line: 1627, column: 13, scope: !4075, atomGroup: 12, atomRank: 1)
!4075 = distinct !DILexicalBlock(scope: !4076, file: !67, line: 1627, column: 13)
!4076 = distinct !DILexicalBlock(scope: !4041, file: !67, line: 1624, column: 26)
!4077 = !DILocation(line: 1634, column: 9, scope: !4076, atomGroup: 17, atomRank: 1)
!4078 = !DILocation(line: 1637, column: 9, scope: !4076, atomGroup: 19, atomRank: 1)
!4079 = !DILocation(line: 1639, column: 13, scope: !4080, atomGroup: 20, atomRank: 1)
!4080 = distinct !DILexicalBlock(scope: !4076, file: !67, line: 1639, column: 13)
!4081 = !DILocation(line: 1646, column: 9, scope: !4076, atomGroup: 24, atomRank: 1)
!4082 = !DILocation(line: 1651, column: 13, scope: !4083, atomGroup: 27, atomRank: 1)
!4083 = distinct !DILexicalBlock(scope: !4076, file: !67, line: 1651, column: 13)
!4084 = !DILocation(line: 1658, column: 9, scope: !4076, atomGroup: 32, atomRank: 1)
!4085 = !DILocation(line: 1660, column: 12, scope: !4051)
!4086 = !DILocation(line: 1660, column: 18, scope: !4051)
!4087 = !DILocation(line: 1660, column: 18, scope: !4051, atomGroup: 33, atomRank: 2)
!4088 = !DILocation(line: 1660, column: 18, scope: !4051, atomGroup: 33, atomRank: 1)
!4089 = !DILocation(line: 1661, column: 33, scope: !4050)
!4090 = !DILocation(line: 1661, column: 9, scope: !4050)
!4091 = !DILocation(line: 0, scope: !4049)
!4092 = !DILocation(line: 1666, column: 31, scope: !4049)
!4093 = !DILocation(line: 1666, column: 31, scope: !4049, atomGroup: 35, atomRank: 2)
!4094 = !DILocation(line: 1667, column: 31, scope: !4049)
!4095 = !DILocation(line: 1667, column: 25, scope: !4049, atomGroup: 36, atomRank: 2)
!4096 = !DILocation(line: 1667, column: 25, scope: !4049, atomGroup: 36, atomRank: 1)
!4097 = !DILocation(line: 1668, column: 13, scope: !4049)
!4098 = !DILocation(line: 1669, column: 25, scope: !4049, atomGroup: 37, atomRank: 1)
!4099 = !DILocation(line: 1674, column: 5, scope: !4050)
!4100 = !DILocation(line: 1675, column: 1, scope: !4041, atomGroup: 38, atomRank: 1)
!4101 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !67, file: !67, line: 66, type: !4028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4102 = !DISubprogram(name: "EftCam_IsActive", scope: !67, file: !67, line: 84, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4103 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !67, file: !67, line: 67, type: !1651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4104 = !DISubprogram(name: "EftSprAnim_SetDrawFlags", scope: !67, file: !67, line: 98, type: !4105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4105 = !DISubroutineType(types: !4106)
!4106 = !{null, !249, !119}
!4107 = !DISubprogram(name: "EftSprAnim_Draw", scope: !67, file: !67, line: 92, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4108 = distinct !DISubprogram(name: "EftOrbTailMgr_Init", scope: !67, file: !67, line: 1704, type: !1545, scopeLine: 1704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4109, keyInstructions: true)
!4109 = !{!4110, !4111, !4112, !4114, !4115, !4117, !4118, !4121, !4122, !4127, !4128, !4129, !4133}
!4110 = !DILocalVariable(name: "task", arg: 1, scope: !4108, file: !67, line: 1704, type: !1526)
!4111 = !DILocalVariable(name: "i", scope: !4108, file: !67, line: 1705, type: !119)
!4112 = !DILocalVariable(name: "__r2l29", scope: !4113, file: !67, line: 1707, type: !29)
!4113 = distinct !DILexicalBlock(scope: !4108, file: !67, line: 1707, column: 20)
!4114 = !DILocalVariable(name: "__r2l30", scope: !4113, file: !67, line: 1707, type: !119)
!4115 = !DILocalVariable(name: "__r2l31", scope: !4116, file: !67, line: 1709, type: !29)
!4116 = distinct !DILexicalBlock(scope: !4108, file: !67, line: 1709, column: 23)
!4117 = !DILocalVariable(name: "__r2l32", scope: !4116, file: !67, line: 1709, type: !119)
!4118 = !DILocalVariable(name: "__r2l33", scope: !4119, file: !67, line: 1711, type: !4120)
!4119 = distinct !DILexicalBlock(scope: !4108, file: !67, line: 1711, column: 6)
!4120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!4121 = !DILocalVariable(name: "__r2l34", scope: !4119, file: !67, line: 1711, type: !64)
!4122 = !DILocalVariable(name: "idsC", scope: !4123, file: !67, line: 1715, type: !4124)
!4123 = distinct !DILexicalBlock(scope: !4108, file: !67, line: 1714, column: 5)
!4124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 224, elements: !4125)
!4125 = !{!4126}
!4126 = !DISubrange(count: 7)
!4127 = !DILocalVariable(name: "idsB", scope: !4123, file: !67, line: 1716, type: !2577)
!4128 = !DILocalVariable(name: "idsA", scope: !4123, file: !67, line: 1717, type: !2577)
!4129 = !DILocalVariable(name: "__r2l35", scope: !4130, file: !67, line: 1720, type: !4120)
!4130 = distinct !DILexicalBlock(scope: !4131, file: !67, line: 1720, column: 14)
!4131 = distinct !DILexicalBlock(scope: !4132, file: !67, line: 1719, column: 33)
!4132 = distinct !DILexicalBlock(scope: !4123, file: !67, line: 1719, column: 9)
!4133 = !DILocalVariable(name: "__r2l36", scope: !4130, file: !67, line: 1720, type: !64)
!4134 = distinct !DIAssignID()
!4135 = !DILocation(line: 0, scope: !4123)
!4136 = distinct !DIAssignID()
!4137 = distinct !DIAssignID()
!4138 = !DILocation(line: 0, scope: !4108)
!4139 = !DILocation(line: 0, scope: !4113)
!4140 = !DILocation(line: 1707, column: 94, scope: !4113, atomGroup: 3, atomRank: 2)
!4141 = !DILocation(line: 1707, column: 117, scope: !4113, atomGroup: 1, atomRank: 2)
!4142 = !DILocation(line: 1707, column: 19, scope: !4108, atomGroup: 1, atomRank: 2)
!4143 = !DILocation(line: 1707, column: 17, scope: !4108, atomGroup: 1, atomRank: 1)
!4144 = !DILocation(line: 1708, column: 20, scope: !4108, atomGroup: 4, atomRank: 1)
!4145 = !DILocation(line: 0, scope: !4116)
!4146 = !DILocation(line: 1709, column: 98, scope: !4116, atomGroup: 7, atomRank: 2)
!4147 = !DILocation(line: 1709, column: 121, scope: !4116, atomGroup: 5, atomRank: 2)
!4148 = !DILocation(line: 1709, column: 22, scope: !4108, atomGroup: 5, atomRank: 2)
!4149 = !DILocation(line: 1709, column: 5, scope: !4108)
!4150 = !DILocation(line: 1709, column: 20, scope: !4108, atomGroup: 5, atomRank: 1)
!4151 = !DILocation(line: 1710, column: 12, scope: !4108)
!4152 = !DILocation(line: 1710, column: 25, scope: !4108)
!4153 = !DILocation(line: 1710, column: 5, scope: !4108)
!4154 = !DILocation(line: 1711, column: 31, scope: !4119, atomGroup: 8, atomRank: 2)
!4155 = !DILocation(line: 0, scope: !4119)
!4156 = !DILocation(line: 1711, column: 87, scope: !4119)
!4157 = !DILocation(line: 1711, column: 100, scope: !4119)
!4158 = !DILocation(line: 1711, column: 103, scope: !4119)
!4159 = !DILocation(line: 1711, column: 127, scope: !4119)
!4160 = !DILocation(line: 1711, column: 110, scope: !4119)
!4161 = !DILocation(line: 1712, column: 28, scope: !4108, atomGroup: 10, atomRank: 3)
!4162 = !DILocation(line: 1712, column: 28, scope: !4108, atomGroup: 10, atomRank: 2)
!4163 = !DILocation(line: 1712, column: 5, scope: !4108)
!4164 = !DILocation(line: 1712, column: 18, scope: !4108)
!4165 = !DILocation(line: 1712, column: 26, scope: !4108, atomGroup: 10, atomRank: 1)
!4166 = !DILocation(line: 1713, column: 28, scope: !4108, atomGroup: 11, atomRank: 3)
!4167 = !DILocation(line: 1713, column: 28, scope: !4108, atomGroup: 11, atomRank: 2)
!4168 = !DILocation(line: 1713, column: 5, scope: !4108)
!4169 = !DILocation(line: 1713, column: 18, scope: !4108)
!4170 = !DILocation(line: 1713, column: 21, scope: !4108)
!4171 = !DILocation(line: 1713, column: 26, scope: !4108, atomGroup: 11, atomRank: 1)
!4172 = distinct !DIAssignID()
!4173 = distinct !DIAssignID()
!4174 = distinct !DIAssignID()
!4175 = !DILocation(line: 1720, column: 39, scope: !4130, atomGroup: 18, atomRank: 2)
!4176 = !DILocation(line: 0, scope: !4130)
!4177 = !DILocation(line: 1720, column: 97, scope: !4130)
!4178 = !DILocation(line: 1720, column: 110, scope: !4130)
!4179 = !DILocation(line: 1720, column: 113, scope: !4130)
!4180 = !DILocation(line: 1720, column: 139, scope: !4130)
!4181 = !DILocation(line: 1720, column: 122, scope: !4130)
!4182 = !DILocation(line: 1720, column: 39, scope: !4130, atomGroup: 261, atomRank: 2)
!4183 = !DILocation(line: 1720, column: 39, scope: !4130, atomGroup: 265, atomRank: 2)
!4184 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 25, atomRank: 3)
!4185 = distinct !DILexicalBlock(scope: !4186, file: !67, line: 1722, column: 33)
!4186 = distinct !DILexicalBlock(scope: !4123, file: !67, line: 1722, column: 9)
!4187 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 25, atomRank: 2)
!4188 = !DILocation(line: 1723, column: 13, scope: !4185)
!4189 = !DILocation(line: 1723, column: 26, scope: !4185)
!4190 = !DILocation(line: 1723, column: 29, scope: !4185)
!4191 = !DILocation(line: 1723, column: 39, scope: !4185, atomGroup: 25, atomRank: 1)
!4192 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 269, atomRank: 3)
!4193 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 269, atomRank: 2)
!4194 = !DILocation(line: 1723, column: 39, scope: !4185, atomGroup: 269, atomRank: 1)
!4195 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 273, atomRank: 3)
!4196 = !DILocation(line: 1723, column: 41, scope: !4185, atomGroup: 273, atomRank: 2)
!4197 = !DILocation(line: 1723, column: 39, scope: !4185, atomGroup: 273, atomRank: 1)
!4198 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 31, atomRank: 3)
!4199 = distinct !DILexicalBlock(scope: !4200, file: !67, line: 1725, column: 33)
!4200 = distinct !DILexicalBlock(scope: !4123, file: !67, line: 1725, column: 9)
!4201 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 31, atomRank: 2)
!4202 = !DILocation(line: 1726, column: 13, scope: !4199)
!4203 = !DILocation(line: 1726, column: 26, scope: !4199)
!4204 = !DILocation(line: 1726, column: 29, scope: !4199)
!4205 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 31, atomRank: 1)
!4206 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 277, atomRank: 3)
!4207 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 277, atomRank: 2)
!4208 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 277, atomRank: 1)
!4209 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 281, atomRank: 3)
!4210 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 281, atomRank: 2)
!4211 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 281, atomRank: 1)
!4212 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 285, atomRank: 3)
!4213 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 285, atomRank: 2)
!4214 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 285, atomRank: 1)
!4215 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 289, atomRank: 3)
!4216 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 289, atomRank: 2)
!4217 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 289, atomRank: 1)
!4218 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 293, atomRank: 3)
!4219 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 293, atomRank: 2)
!4220 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 293, atomRank: 1)
!4221 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 297, atomRank: 3)
!4222 = !DILocation(line: 1726, column: 41, scope: !4199, atomGroup: 297, atomRank: 2)
!4223 = !DILocation(line: 1726, column: 39, scope: !4199, atomGroup: 297, atomRank: 1)
!4224 = !DILocation(line: 1729, column: 28, scope: !4108, atomGroup: 34, atomRank: 3)
!4225 = !DILocation(line: 1729, column: 28, scope: !4108, atomGroup: 34, atomRank: 2)
!4226 = !DILocation(line: 1729, column: 5, scope: !4108)
!4227 = !DILocation(line: 1729, column: 18, scope: !4108)
!4228 = !DILocation(line: 1729, column: 21, scope: !4108)
!4229 = !DILocation(line: 1729, column: 26, scope: !4108, atomGroup: 34, atomRank: 1)
!4230 = !DILocation(line: 1730, column: 1, scope: !4108, atomGroup: 35, atomRank: 1)
!4231 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !67, file: !67, line: 69, type: !4232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4232 = !DISubroutineType(types: !4233)
!4233 = !{!4120, !119}
!4234 = !DISubprogram(name: "EftTexSet_Load16", scope: !67, file: !67, line: 102, type: !4235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4235 = !DISubroutineType(types: !4236)
!4236 = !{null, !253, !4120}
