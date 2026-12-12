; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StgColVec = type { float, float, float, float }
%struct.StgColHit = type { i32, [12 x i8], %struct.StgColVec, %struct.StgColPoly, i32, [12 x i8] }
%struct.StgColPoly = type { i32, i32, [2 x i32], %struct.StgColVec }
%struct.StgColCtx = type { %struct.StgColSphere, %struct.StgColSeg, %struct.StgColBox, [8 x i8], %struct.StgColRay, float, [3 x float], %struct.StgColVec, %struct.StgColPoly, i32, i32, i32, [4 x i8] }
%struct.StgColSphere = type { %struct.StgColVec, float, float, [2 x float] }
%struct.StgColSeg = type { %struct.StgColVec, %struct.StgColVec }
%struct.StgColBox = type { [3 x float], [3 x float] }
%struct.StgColRay = type { %struct.StgColVec, %struct.StgColVec }
%struct.StgShadowOut = type { float, i32 }
%struct.StgColZone = type { i32, i32, i32, i32, i32, i32, i32, i32, %struct.StgColVec, %struct.StgColVec }
%struct.StgColRec = type { i32, i32, i32, i32 }
%struct.StgColObj = type { i32, [76 x i8] }
%struct.StgColTri = type { [3 x %struct.StgColVec], %struct.StgColVec }
%struct.StgColSweepCtx = type { %struct.StgColSweep, %struct.StgColSphere, %struct.StgColVec, %struct.StgColVec, float, [3 x float], float, [3 x float], %struct.StgColVec, %struct.StgColTri, i32, [12 x i8] }
%struct.StgColSweep = type { %struct.StgColVec, %struct.StgColVec, float, [3 x float] }
%struct.StgColResult = type { i32, i32, i32, i32, i64, i64 }
%struct.StgColPushCtx = type { i32, [12 x i8], %struct.StgColSphere, %struct.StgColBox, [8 x i8], %struct.StgColPoly }
%struct.TdEvent = type { i32, i32, i32, i32, float, float, float, float, float, float, float, float, float }
%struct.StgShadowCtx = type { i32, i32, i32, [4 x i8], %struct.StgColVec, float, float, %struct.StgColBox, %struct.StgColBox, [8 x i8] }

@gBtlStage = external local_unnamed_addr global i32, align 4
@gStgColMode = external local_unnamed_addr global i32, align 4
@gStgColMesh = external local_unnamed_addr global i32, align 4
@gPortTerrainStaticWalk = external local_unnamed_addr global i32, align 4
@D_002EC2C0 = external global %struct.StgColVec, align 16
@.str = private unnamed_addr constant [43 x i8] c"case06 caster sweep break frame actor zone\00", align 1, !dbg !0
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [44 x i8] c"case06 caster static slide frame actor zone\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [54 x i8] c"case06 caster static push frame actor normalY100 zone\00", align 1, !dbg !12
@StgCol_UpdateFighter.once = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !17
@gStgColFar = external local_unnamed_addr global [0 x float], align 4
@__const.StgCol_GetZoneBox.lo = private unnamed_addr constant %struct.StgColVec { float 0.000000e+00, float -1.000000e+04, float 0.000000e+00, float 1.000000e+00 }, align 16
@__const.StgCol_GetZoneBox.hi = private unnamed_addr constant %struct.StgColVec { float 0.000000e+00, float 1.000000e+04, float 0.000000e+00, float 1.000000e+00 }, align 16
@gStgColZoneVisits = external local_unnamed_addr global i32, align 4
@gStgColZoneMisses = external local_unnamed_addr global i32, align 4
@gStgColHit = external global %struct.StgColHit, align 16
@gStgColCtx = external global %struct.StgColCtx, align 16
@.str.3 = private unnamed_addr constant [47 x i8] c"case06 structure break frame object y100 state\00", align 1, !dbg !155
@D_002EC2E0 = external global %struct.StgColVec, align 16
@gStgShadow = external global %struct.StgShadowOut, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainCollectStatic(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !228 {
    #dbg_value(ptr %0, !232, !DIExpression(), !236)
    #dbg_value(ptr %1, !233, !DIExpression(), !236)
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !237
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !239
  br i1 %4, label %21, label %5, !dbg !240

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !241
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !242
    #dbg_value(i32 %7, !235, !DIExpression(), !236)
    #dbg_value(i32 0, !234, !DIExpression(), !236)
  %8 = add i32 %7, -1, !dbg !243
  %9 = icmp ult i32 %8, 4096, !dbg !243
  br i1 %9, label %10, label %21, !dbg !243

10:                                               ; preds = %5, %10
  %11 = phi i32 [ %19, %10 ], [ 0, %5 ]
    #dbg_value(i32 %11, !234, !DIExpression(), !236)
  %12 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !245
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !247
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !247
  %15 = getelementptr inbounds nuw %struct.StgColZone, ptr addrspace(271) %14, i32 %11, !dbg !245
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !248
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !248
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !245
  tail call void @Port_TerrainCollectMesh(ptr noundef %0, ptr noundef %1, ptr noundef %18) #9, !dbg !249
  %19 = add nuw i32 %11, 1, !dbg !250
    #dbg_value(i32 %19, !234, !DIExpression(), !236)
  %20 = icmp eq i32 %19, %7, !dbg !251
  br i1 %20, label %21, label %10, !dbg !252, !llvm.loop !253

21:                                               ; preds = %10, %5, %2
  ret void, !dbg !256
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local void @Port_TerrainCollectMesh(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgCol_SetModeAll() local_unnamed_addr #3 !dbg !260 {
  store i32 0, ptr @gStgColMode, align 4, !dbg !263
  ret void, !dbg !264
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgCol_SetModeObjects() local_unnamed_addr #3 !dbg !265 {
  store i32 1, ptr @gStgColMode, align 4, !dbg !266
  ret void, !dbg !267
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgCol_QueryZone(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr addrspace(271) noundef %4) local_unnamed_addr #0 !dbg !268 {
    #dbg_value(ptr %0, !309, !DIExpression(), !335)
    #dbg_value(ptr %1, !310, !DIExpression(), !335)
    #dbg_value(ptr %2, !311, !DIExpression(), !335)
    #dbg_value(ptr %3, !312, !DIExpression(), !335)
    #dbg_value(ptr addrspace(271) %4, !313, !DIExpression(), !335)
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !336
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !337
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !338
    #dbg_value(ptr addrspace(271) %8, !314, !DIExpression(), !335)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !339
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !340
    #dbg_value(ptr addrspace(271) %10, !324, !DIExpression(), !335)
  %11 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 32) #9, !dbg !341
  %12 = load i32, ptr @gStgColMode, align 4, !dbg !342
  %13 = icmp eq i32 %12, 0, !dbg !343
  br i1 %13, label %14, label %24, !dbg !344

14:                                               ; preds = %5
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !345
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !346
  store ptr addrspace(271) %16, ptr @gStgColMesh, align 4, !dbg !347
  store i32 1, ptr @gPortTerrainStaticWalk, align 4, !dbg !348
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !349
  %18 = tail call i32 @ColMesh_WalkBox(ptr noundef %17, ptr noundef %2, ptr noundef %3, ptr addrspace(271) noundef %4) #9, !dbg !350
    #dbg_value(i32 %18, !326, !DIExpression(), !351)
  store i32 0, ptr @gPortTerrainStaticWalk, align 4, !dbg !352
  %19 = tail call i32 @ColMesh_TerrainWalls(ptr noundef %2, ptr noundef %3, ptr addrspace(271) noundef %4) #9, !dbg !353
  %20 = or i32 %19, %18, !dbg !354
    #dbg_value(i32 %20, !326, !DIExpression(), !351)
  %21 = icmp eq i32 %20, 0, !dbg !355
  br i1 %21, label %24, label %22, !dbg !357

22:                                               ; preds = %14
  store i32 1, ptr %0, align 8, !dbg !358
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !360
  store i32 1, ptr %23, align 4, !dbg !361
  br label %24, !dbg !362

24:                                               ; preds = %14, %22, %5
    #dbg_value(i32 0, !325, !DIExpression(), !335)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %26 = load i32, ptr %25, align 4, !dbg !363
  %27 = icmp sgt i32 %26, 0, !dbg !364
  br i1 %27, label %28, label %77, !dbg !365

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24
  br label %33, !dbg !365

33:                                               ; preds = %28, %72
  %34 = phi i64 [ 0, %28 ], [ %73, %72 ]
    #dbg_value(i64 %34, !325, !DIExpression(), !335)
  %35 = trunc nuw nsw i64 %34 to i32, !dbg !366
  %36 = getelementptr inbounds nuw %struct.StgColRec, ptr addrspace(271) %10, i32 %35, !dbg !366
    #dbg_value(ptr addrspace(271) %36, !330, !DIExpression(), !367)
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !368
  %38 = icmp eq i32 %37, 0, !dbg !370
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !371
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !371
  %41 = getelementptr inbounds %struct.StgColObj, ptr addrspace(271) %8, i32 %40, !dbg !371
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !371
  %43 = and i32 %42, 1, !dbg !371
  %44 = icmp eq i32 %43, 0, !dbg !371
  br i1 %38, label %49, label %45, !dbg !372

45:                                               ; preds = %33
  %46 = load i32, ptr @gStgColMode, align 4
  %47 = icmp eq i32 %46, 1
  %48 = select i1 %44, i1 true, i1 %47, !dbg !373
  br i1 %48, label %72, label %50, !dbg !373

49:                                               ; preds = %33
  br i1 %44, label %50, label %72, !dbg !376

50:                                               ; preds = %45, %49
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !379
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !380
  store ptr addrspace(271) %52, ptr @gStgColMesh, align 4, !dbg !381
  %53 = load i32, ptr addrspace(271) %36, align 4, !dbg !382
  %54 = icmp ne i32 %53, 0, !dbg !383
  %55 = zext i1 %54 to i32, !dbg !384
  store i32 %55, ptr @gPortTerrainStaticWalk, align 4, !dbg !385
  %56 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !386
  %57 = tail call i32 @ColMesh_WalkBox(ptr noundef %56, ptr noundef %2, ptr noundef %3, ptr addrspace(271) noundef %4) #9, !dbg !387
    #dbg_value(i32 %57, !333, !DIExpression(), !388)
  store i32 0, ptr @gPortTerrainStaticWalk, align 4, !dbg !389
  %58 = icmp eq i32 %57, 0, !dbg !390
  br i1 %58, label %72, label %59, !dbg !392

59:                                               ; preds = %50
  %60 = shl nuw i64 1, %34, !dbg !393
  %61 = load i64, ptr %29, align 8, !dbg !395
  %62 = or i64 %61, %60, !dbg !396
  store i64 %62, ptr %29, align 8, !dbg !397
  store i32 1, ptr %0, align 8, !dbg !398
  store i32 1, ptr %30, align 8, !dbg !399
  %63 = load i32, ptr addrspace(271) %36, align 4, !dbg !400
  %64 = icmp eq i32 %63, 0, !dbg !402
  br i1 %64, label %65, label %72, !dbg !403

65:                                               ; preds = %59
  store i32 1, ptr %31, align 4, !dbg !404
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !406
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !406
  %68 = zext nneg i32 %67 to i64, !dbg !407
  %69 = shl nuw i64 1, %68, !dbg !407
  %70 = load i64, ptr %32, align 8, !dbg !408
  %71 = or i64 %69, %70, !dbg !409
  store i64 %71, ptr %32, align 8, !dbg !410
  br label %72, !dbg !411

72:                                               ; preds = %50, %65, %59, %49, %45
  %73 = add nuw nsw i64 %34, 1, !dbg !412
    #dbg_value(i64 %73, !325, !DIExpression(), !335)
  %74 = load i32, ptr %25, align 4, !dbg !363
  %75 = sext i32 %74 to i64, !dbg !413
  %76 = icmp slt i64 %73, %75, !dbg !413
  br i1 %76, label %33, label %77, !dbg !414, !llvm.loop !415

77:                                               ; preds = %72, %24
  %78 = load i32, ptr %0, align 8, !dbg !418
  ret i32 %78, !dbg !419
}

; Function Attrs: noimplicitfloat
declare !dbg !420 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local i32 @ColMesh_WalkBox(ptr noundef, ptr noundef, ptr noundef, ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local i32 @ColMesh_TerrainWalls(ptr noundef, ptr noundef, ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local range(i32 -1, 64) i32 @StgCol_FirstBit(i64 noundef %0) local_unnamed_addr #4 !dbg !429 {
    #dbg_value(i64 %0, !433, !DIExpression(), !435)
    #dbg_value(i32 0, !434, !DIExpression(), !435)
  br label %2, !dbg !436

2:                                                ; preds = %19, %1
  %3 = phi i64 [ 0, %1 ], [ %20, %19 ]
    #dbg_value(i64 %3, !434, !DIExpression(), !435)
  %4 = shl nuw i64 1, %3, !dbg !437
  %5 = and i64 %4, %0, !dbg !437
  %6 = icmp eq i64 %5, 0, !dbg !437
  br i1 %6, label %7, label %28, !dbg !441

7:                                                ; preds = %2
    #dbg_value(i64 %3, !434, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !435)
  %8 = shl nuw i64 2, %3, !dbg !442
  %9 = and i64 %8, %0, !dbg !442
  %10 = icmp eq i64 %9, 0, !dbg !442
  br i1 %10, label %11, label %26, !dbg !443

11:                                               ; preds = %7
    #dbg_value(i64 %3, !434, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !435)
  %12 = shl nuw i64 4, %3, !dbg !444
  %13 = and i64 %12, %0, !dbg !444
  %14 = icmp eq i64 %13, 0, !dbg !444
  br i1 %14, label %15, label %24, !dbg !445

15:                                               ; preds = %11
    #dbg_value(i64 %3, !434, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !435)
  %16 = shl nuw i64 8, %3, !dbg !446
  %17 = and i64 %16, %0, !dbg !446
  %18 = icmp eq i64 %17, 0, !dbg !446
  br i1 %18, label %19, label %22, !dbg !447

19:                                               ; preds = %15
  %20 = add nuw nsw i64 %3, 4, !dbg !448
    #dbg_value(i64 %20, !434, !DIExpression(), !435)
  %21 = icmp eq i64 %20, 64, !dbg !449
  br i1 %21, label %31, label %2, !dbg !450, !llvm.loop !451

22:                                               ; preds = %15
  %23 = or disjoint i64 %3, 3
  br label %28

24:                                               ; preds = %11
  %25 = or disjoint i64 %3, 2
  br label %28

26:                                               ; preds = %7
  %27 = or disjoint i64 %3, 1
  br label %28

28:                                               ; preds = %2, %26, %24, %22
  %29 = phi i64 [ %27, %26 ], [ %25, %24 ], [ %23, %22 ], [ %3, %2 ]
  %30 = trunc nuw nsw i64 %29 to i32
  br label %31, !dbg !454

31:                                               ; preds = %19, %28
  %32 = phi i32 [ %30, %28 ], [ -1, %19 ], !dbg !435
  ret i32 %32, !dbg !454
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_SweepCb(ptr noundef readonly captures(none) %0, ptr noundef %1) #0 !dbg !455 {
  %3 = alloca %struct.StgColTri, align 16, !DIAssignID !490
    #dbg_assign(i1 poison, !483, !DIExpression(), !490, ptr %3, !DIExpression(), !491)
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !492
    #dbg_assign(i1 poison, !484, !DIExpression(), !492, ptr %4, !DIExpression(), !491)
  %5 = alloca float, align 4, !DIAssignID !493
    #dbg_assign(i1 poison, !485, !DIExpression(), !493, ptr %5, !DIExpression(), !491)
    #dbg_value(ptr %0, !481, !DIExpression(), !491)
    #dbg_value(ptr %1, !482, !DIExpression(), !491)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !494
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !495
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !496
  %6 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #9, !dbg !497
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !498
  %8 = load i32, ptr %7, align 4, !dbg !499
    #dbg_value(i32 %8, !489, !DIExpression(), !491)
  %9 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !500
    #dbg_value(ptr addrspace(271) %9, !488, !DIExpression(), !491)
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !501
  store float 1.000000e+00, ptr %10, align 4, !dbg !502, !DIAssignID !503
    #dbg_assign(float 1.000000e+00, !484, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !503, ptr %10, !DIExpression(), !491)
  %11 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !504
  %12 = call ptr @ColMesh_GetPoly(ptr noundef %11, i32 noundef %8) #9, !dbg !505
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !506
    #dbg_value(ptr addrspace(271) %13, !486, !DIExpression(), !491)
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !507
  %15 = and i32 %14, 201326688, !dbg !509
  %16 = icmp eq i32 %15, 0, !dbg !510
  br i1 %16, label %17, label %36, !dbg !511

17:                                               ; preds = %2
  %18 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !512
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !512
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !513
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !514
  call void @ColMesh_GetPolyVerts(ptr noundef %19, ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %20, ptr noundef nonnull %21) #9, !dbg !515
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !516
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !517
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !518
  call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef %24) #9, !dbg !519
  %25 = call i32 @ColSweep_TestTri(ptr noundef %1, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !520
  %26 = icmp eq i32 %25, 0, !dbg !522
  br i1 %26, label %36, label %27, !dbg !523

27:                                               ; preds = %17
  %28 = load float, ptr %5, align 4, !dbg !524
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !527
  %30 = load float, ptr %29, align 16, !dbg !527
  %31 = fcmp olt float %28, %30, !dbg !528
  br i1 %31, label %32, label %36, !dbg !529

32:                                               ; preds = %27
  store float %28, ptr %29, align 16, !dbg !530
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !532
  store i32 1, ptr %33, align 16, !dbg !533
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !534
  call void @Vec4_Copy(ptr noundef nonnull %34, ptr noundef nonnull %4) #9, !dbg !535
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !536
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %35, ptr noundef nonnull align 16 dereferenceable(64) %3, i64 64, i1 false), !dbg !537
  br label %36, !dbg !538

36:                                               ; preds = %17, %27, %2, %32
  %37 = phi i32 [ 0, %2 ], [ 1, %32 ], [ 0, %27 ], [ 0, %17 ], !dbg !491
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !539
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !539
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !539
  ret i32 %37, !dbg !540
}

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local ptr @ColMesh_GetPoly(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !545 dso_local void @ColMesh_GetPolyVerts(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !549 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !552 dso_local i32 @ColSweep_TestTri(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_TraceSphere(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4) local_unnamed_addr #0 !dbg !557 {
  %6 = alloca %struct.StgColBox, align 4, !DIAssignID !575
    #dbg_assign(i1 poison, !567, !DIExpression(), !575, ptr %6, !DIExpression(), !576)
  %7 = alloca %struct.StgColSweepCtx, align 16, !DIAssignID !577
    #dbg_assign(i1 poison, !568, !DIExpression(), !577, ptr %7, !DIExpression(), !576)
  %8 = alloca %struct.StgColResult, align 8, !DIAssignID !578
    #dbg_assign(i1 poison, !569, !DIExpression(), !578, ptr %8, !DIExpression(), !576)
  %9 = alloca %struct.StgColVec, align 16, !DIAssignID !579
    #dbg_assign(i1 poison, !570, !DIExpression(), !579, ptr %9, !DIExpression(), !576)
  %10 = alloca [2 x %struct.StgColVec], align 16, !DIAssignID !580
    #dbg_assign(i1 poison, !571, !DIExpression(), !580, ptr %10, !DIExpression(), !576)
    #dbg_value(i32 %0, !562, !DIExpression(), !576)
    #dbg_value(ptr %1, !563, !DIExpression(), !576)
    #dbg_value(ptr %2, !564, !DIExpression(), !576)
    #dbg_value(ptr %3, !565, !DIExpression(), !576)
    #dbg_value(ptr %4, !566, !DIExpression(), !576)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !581
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !582
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !583
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !584
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !585
  %11 = tail call ptr @BtlStage_GetZone(i32 noundef %0) #9, !dbg !586
    #dbg_value(ptr addrspace(271) poison, !573, !DIExpression(), !576)
  call void @ColBounds_OfCapsule(ptr noundef nonnull %6, ptr noundef %1) #9, !dbg !587
  %12 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 240) #9, !dbg !588
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %7, ptr noundef nonnull align 16 dereferenceable(48) %1, i64 48, i1 false), !dbg !589, !DIAssignID !590
    #dbg_assign(i1 poison, !568, !DIExpression(DW_OP_LLVM_fragment, 0, 384), !590, ptr %7, !DIExpression(), !576)
  call void @ColCapsule_GetLongSegDir(ptr noundef nonnull %10, ptr noundef nonnull %9, ptr noundef nonnull %7) #9, !dbg !591
  %13 = load float, ptr %9, align 16, !dbg !592
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !593
  %15 = load float, ptr %14, align 16, !dbg !593
  %16 = fmul float %13, %15, !dbg !594
  %17 = fmul float %16, 2.000000e+00, !dbg !595
  %18 = load float, ptr %7, align 16, !dbg !596
  %19 = fsub float %18, %17, !dbg !597
  store float %19, ptr %7, align 16, !dbg !598, !DIAssignID !599
    #dbg_assign(float %19, !568, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !599, ptr %7, !DIExpression(), !576)
  %20 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !600
  %21 = load float, ptr %20, align 4, !dbg !600
  %22 = fmul float %15, %21, !dbg !601
  %23 = fmul float %22, 2.000000e+00, !dbg !602
  %24 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !603
  %25 = load float, ptr %24, align 4, !dbg !604
  %26 = fsub float %25, %23, !dbg !605
  store float %26, ptr %24, align 4, !dbg !606, !DIAssignID !607
    #dbg_assign(float %26, !568, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !607, ptr %24, !DIExpression(), !576)
  %27 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !608
  %28 = load float, ptr %27, align 8, !dbg !608
  %29 = fmul float %15, %28, !dbg !609
  %30 = fmul float %29, 2.000000e+00, !dbg !610
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !611
  %32 = load float, ptr %31, align 8, !dbg !612
  %33 = fsub float %32, %30, !dbg !613
  store float %33, ptr %31, align 8, !dbg !614, !DIAssignID !615
    #dbg_assign(float %33, !568, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !615, ptr %31, !DIExpression(), !576)
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !616
  call void @Vec4_Copy(ptr noundef nonnull %34, ptr noundef nonnull %7) #9, !dbg !617
  %35 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !618
  %36 = load float, ptr %35, align 16, !dbg !619
  %37 = getelementptr inbounds nuw i8, ptr %7, i64 64, !dbg !620
  store float %36, ptr %37, align 16, !dbg !621, !DIAssignID !622
    #dbg_assign(float %36, !568, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !622, ptr %37, !DIExpression(), !576)
  %38 = fmul float %36, %36, !dbg !623
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 68, !dbg !624
  store float %38, ptr %39, align 4, !dbg !625, !DIAssignID !626
    #dbg_assign(float %38, !568, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !626, ptr %39, !DIExpression(), !576)
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 80, !dbg !627
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !628
  call void @Vec3_Sub(ptr noundef nonnull %40, ptr noundef nonnull %41, ptr noundef nonnull %7) #9, !dbg !629
  %42 = call float @Vec3_Dot(ptr noundef nonnull %40, ptr noundef nonnull %40) #9, !dbg !630
  %43 = call float @Port_sqrtf(float noundef %42) #9, !dbg !631
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 112, !dbg !632
  store float %43, ptr %44, align 16, !dbg !633, !DIAssignID !634
    #dbg_assign(float %43, !568, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !634, ptr %44, !DIExpression(), !576)
  %45 = fcmp ogt float %43, 0.000000e+00, !dbg !635
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 96, !dbg !637
  br i1 %45, label %47, label %49, !dbg !638

47:                                               ; preds = %5
  %48 = fdiv float 1.000000e+00, %43, !dbg !639
  call void @Vec3_Scale(ptr noundef nonnull %46, ptr noundef nonnull %40, float noundef %48) #9, !dbg !641
  br label %50, !dbg !642

49:                                               ; preds = %5
  call void @Vec4_Copy(ptr noundef nonnull %46, ptr noundef nonnull @D_002EC2C0) #9, !dbg !643
  br label %50

50:                                               ; preds = %49, %47
  %51 = load float, ptr %44, align 16, !dbg !645
  %52 = getelementptr inbounds nuw i8, ptr %7, i64 128, !dbg !646
  store float %51, ptr %52, align 16, !dbg !647, !DIAssignID !648
    #dbg_assign(float %51, !568, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !648, ptr %52, !DIExpression(), !576)
  store i32 0, ptr @gStgColMode, align 4, !dbg !649
  %53 = call i32 @StgCol_QueryZone(ptr noundef nonnull %8, ptr noundef %11, ptr noundef nonnull %6, ptr noundef nonnull %7, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_SweepCb to ptr addrspace(271))) #11, !dbg !651
  %54 = icmp eq i32 %53, 0, !dbg !653
  br i1 %54, label %71, label %55, !dbg !654

55:                                               ; preds = %50
  %56 = icmp eq ptr %3, null, !dbg !655
  br i1 %56, label %65, label %57, !dbg !658

57:                                               ; preds = %55
  %58 = load float, ptr %44, align 16, !dbg !659
  %59 = fcmp ogt float %58, 0.000000e+00, !dbg !662
  br i1 %59, label %60, label %63, !dbg !663

60:                                               ; preds = %57
  %61 = load float, ptr %52, align 16, !dbg !664
  %62 = fdiv float %61, %58, !dbg !666
  br label %63, !dbg !667

63:                                               ; preds = %57, %60
  %64 = phi float [ %62, %60 ], [ 0.000000e+00, %57 ]
  store float %64, ptr %3, align 4, !dbg !668
  br label %65, !dbg !669

65:                                               ; preds = %63, %55
  %66 = icmp eq ptr %4, null, !dbg !669
  br i1 %66, label %69, label %67, !dbg !671

67:                                               ; preds = %65
  %68 = getelementptr inbounds nuw i8, ptr %7, i64 160, !dbg !672
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) %68, i64 64, i1 false), !dbg !674
  br label %69, !dbg !675

69:                                               ; preds = %67, %65
  %70 = getelementptr inbounds nuw i8, ptr %7, i64 144, !dbg !676
  call void @Vec4_Copy(ptr noundef %2, ptr noundef nonnull %70) #9, !dbg !677
  br label %71, !dbg !678

71:                                               ; preds = %50, %69
  %72 = phi i32 [ 1, %69 ], [ 0, %50 ], !dbg !576
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !679
  ret i32 %72, !dbg !680
}

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local ptr @BtlStage_GetZone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local void @ColBounds_OfCapsule(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local void @ColCapsule_GetLongSegDir(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @StgCol_SplitStep(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !702 {
    #dbg_value(ptr %0, !706, !DIExpression(), !712)
    #dbg_value(ptr %1, !707, !DIExpression(), !712)
    #dbg_value(float %2, !708, !DIExpression(), !712)
    #dbg_value(float %3, !709, !DIExpression(), !712)
  %5 = fmul float %2, 5.000000e-01, !dbg !713
  %6 = fdiv float %3, %5, !dbg !714
  %7 = fptosi float %6 to i32, !dbg !715
    #dbg_value(i32 %7, !710, !DIExpression(), !712)
    #dbg_value(float 1.000000e+00, !711, !DIExpression(), !712)
  %8 = icmp eq i32 %7, 0, !dbg !716
  br i1 %8, label %9, label %10, !dbg !719

9:                                                ; preds = %4
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #9, !dbg !720
  br label %14, !dbg !722

10:                                               ; preds = %4
  %11 = add nsw i32 %7, 1, !dbg !723
    #dbg_value(i32 %11, !710, !DIExpression(), !712)
  %12 = sitofp i32 %11 to float, !dbg !724
  %13 = fdiv float 1.000000e+00, %12, !dbg !725
    #dbg_value(float %13, !711, !DIExpression(), !712)
  tail call void @Vec3_Scale(ptr noundef %0, ptr noundef %1, float noundef %13) #9, !dbg !726
  br label %14, !dbg !727

14:                                               ; preds = %10, %9
  %15 = phi i32 [ 1, %9 ], [ %11, %10 ], !dbg !712
  ret i32 %15, !dbg !728
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_StepSphere(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !729 {
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !738
    #dbg_assign(i1 poison, !737, !DIExpression(), !738, ptr %4, !DIExpression(), !739)
    #dbg_value(ptr %0, !734, !DIExpression(), !739)
    #dbg_value(ptr %1, !735, !DIExpression(), !739)
    #dbg_value(ptr %2, !736, !DIExpression(), !739)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !740
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef %2) #9, !dbg !741
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !742
  %6 = load float, ptr %5, align 16, !dbg !742
  %7 = fadd float %6, 0x3FB9999980000000, !dbg !743
  store float %7, ptr %4, align 16, !dbg !744, !DIAssignID !745
    #dbg_assign(float %7, !737, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !745, ptr %4, !DIExpression(), !739)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !746
  store float %7, ptr %8, align 4, !dbg !747, !DIAssignID !748
    #dbg_assign(float %7, !737, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !748, ptr %8, !DIExpression(), !739)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !749
  store float %7, ptr %9, align 8, !dbg !750, !DIAssignID !751
    #dbg_assign(float %7, !737, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !751, ptr %9, !DIExpression(), !739)
  call void @ColBox_SetCenterHalf(ptr noundef %1, ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !752
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !753
  ret void, !dbg !754
}

; Function Attrs: noimplicitfloat
declare !dbg !755 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local void @ColBox_SetCenterHalf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_PushSphere(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !759 {
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !768
    #dbg_assign(i1 poison, !764, !DIExpression(), !768, ptr %4, !DIExpression(), !769)
  %5 = alloca %struct.StgColVec, align 16, !DIAssignID !770
    #dbg_assign(i1 poison, !765, !DIExpression(), !770, ptr %5, !DIExpression(), !769)
  %6 = alloca %struct.StgColVec, align 16, !DIAssignID !771
    #dbg_assign(i1 poison, !766, !DIExpression(), !771, ptr %6, !DIExpression(), !769)
    #dbg_value(ptr %0, !761, !DIExpression(), !769)
    #dbg_value(ptr %1, !762, !DIExpression(), !769)
    #dbg_value(ptr %2, !763, !DIExpression(), !769)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !772
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !773
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !774
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %0, ptr noundef %2) #9, !dbg !775
  %7 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #9, !dbg !776
  %8 = call float @Port_sqrtf(float noundef %7) #9, !dbg !777
    #dbg_value(float %8, !767, !DIExpression(), !769)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !778
  %10 = load float, ptr %9, align 16, !dbg !778
  %11 = fsub float %10, %8, !dbg !779
  %12 = fdiv float %11, %8, !dbg !780
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %4, float noundef %12) #9, !dbg !781
  call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %5) #9, !dbg !782
  %13 = load float, ptr %9, align 16, !dbg !783
  %14 = fadd float %13, 0x3FF1999980000000, !dbg !784
  store float %14, ptr %6, align 16, !dbg !785, !DIAssignID !786
    #dbg_assign(float %14, !766, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !786, ptr %6, !DIExpression(), !769)
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !787
  store float %14, ptr %15, align 4, !dbg !788, !DIAssignID !789
    #dbg_assign(float %14, !766, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !789, ptr %15, !DIExpression(), !769)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !790
  store float %14, ptr %16, align 8, !dbg !791, !DIAssignID !792
    #dbg_assign(float %14, !766, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !792, ptr %16, !DIExpression(), !769)
  call void @ColBox_SetCenterHalf(ptr noundef %1, ptr noundef %0, ptr noundef nonnull %6) #9, !dbg !793
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !794
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !794
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !794
  ret void, !dbg !795
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_PushCb(ptr noundef readonly captures(none) %0, ptr noundef %1) #0 !dbg !796 {
  %3 = alloca %struct.StgColTri, align 16, !DIAssignID !808
    #dbg_assign(i1 poison, !803, !DIExpression(), !808, ptr %3, !DIExpression(), !809)
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !810
    #dbg_assign(i1 poison, !804, !DIExpression(), !810, ptr %4, !DIExpression(), !809)
    #dbg_value(ptr %0, !801, !DIExpression(), !809)
    #dbg_value(ptr %1, !802, !DIExpression(), !809)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !811
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !812
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #9, !dbg !813
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !814
  %7 = load i32, ptr %6, align 4, !dbg !815
    #dbg_value(i32 %7, !807, !DIExpression(), !809)
  %8 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !816
    #dbg_value(ptr addrspace(271) %8, !806, !DIExpression(), !809)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !817
  store float 1.000000e+00, ptr %9, align 4, !dbg !818, !DIAssignID !819
    #dbg_assign(float 1.000000e+00, !804, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !819, ptr %9, !DIExpression(), !809)
  %10 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !820
  %11 = call ptr @ColMesh_GetPoly(ptr noundef %10, i32 noundef %7) #9, !dbg !821
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !822
    #dbg_value(ptr addrspace(271) %12, !805, !DIExpression(), !809)
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !823
  %14 = and i32 %13, 134217728, !dbg !825
  %15 = icmp eq i32 %14, 0, !dbg !826
  br i1 %15, label %16, label %30, !dbg !827

16:                                               ; preds = %2
  %17 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !828
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !828
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !829
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !830
  call void @ColMesh_GetPolyVerts(ptr noundef %18, ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull %19, ptr noundef nonnull %20) #9, !dbg !831
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !832
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !833
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !834
  call void @Vec4_Copy(ptr noundef nonnull %21, ptr noundef %23) #9, !dbg !835
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !836
  %25 = call i32 @ColSphere_TestTri(ptr noundef nonnull %4, ptr noundef nonnull %24, ptr noundef nonnull %3) #9, !dbg !838
  %26 = icmp eq i32 %25, 0, !dbg !839
  br i1 %26, label %30, label %27, !dbg !840

27:                                               ; preds = %16
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !841
  call void @StgCol_PushSphere(ptr noundef nonnull %24, ptr noundef nonnull %28, ptr noundef nonnull %4) #11, !dbg !843
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !844
  %p32fix.1 = addrspacecast ptr addrspace(271) %12 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %29, ptr noundef align 16 dereferenceable(32) %p32fix.1, i64 32, i1 false), !dbg !845
  store i32 1, ptr %1, align 16, !dbg !846
  br label %30, !dbg !847

30:                                               ; preds = %16, %2, %27
  %31 = phi i32 [ 0, %2 ], [ 1, %27 ], [ 0, %16 ], !dbg !809
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !848
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !848
  ret i32 %31, !dbg !849
}

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local i32 @ColSphere_TestTri(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_MoveFighter(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !853 {
  %9 = alloca %struct.StgColVec, align 16, !DIAssignID !893
  %10 = alloca { i32, i32, [2 x i32] }, align 16, !DIAssignID !894
    #dbg_assign(i1 poison, !895, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !894, ptr %10, !DIExpression(), !933)
  %11 = alloca %struct.StgColPushCtx, align 16, !DIAssignID !936
    #dbg_assign(i1 poison, !916, !DIExpression(), !936, ptr %11, !DIExpression(), !937)
  %12 = alloca %struct.StgColResult, align 8, !DIAssignID !938
    #dbg_assign(i1 poison, !919, !DIExpression(), !938, ptr %12, !DIExpression(), !937)
  %13 = alloca %struct.StgColVec, align 16, !DIAssignID !939
  %14 = alloca %struct.StgColVec, align 16, !DIAssignID !940
  %15 = alloca %struct.StgColResult, align 8, !DIAssignID !941
    #dbg_assign(i1 poison, !865, !DIExpression(), !941, ptr %15, !DIExpression(), !942)
  %16 = alloca { i32, [12 x i8] }, align 16, !DIAssignID !943
    #dbg_assign(i1 poison, !874, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !943, ptr %16, !DIExpression(), !944)
  %17 = alloca [84 x i8], align 4, !DIAssignID !945
    #dbg_assign(i1 poison, !874, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !945, ptr %17, !DIExpression(), !944)
    #dbg_value(ptr %16, !904, !DIExpression(), !933)
  %18 = alloca %struct.StgColPushCtx, align 16, !DIAssignID !946
    #dbg_assign(i1 poison, !877, !DIExpression(), !946, ptr %18, !DIExpression(), !947)
    #dbg_value(ptr %0, !857, !DIExpression(), !942)
    #dbg_value(ptr %1, !858, !DIExpression(), !942)
    #dbg_value(i32 %2, !859, !DIExpression(), !942)
    #dbg_value(i32 %3, !860, !DIExpression(), !942)
    #dbg_value(ptr %4, !861, !DIExpression(), !942)
    #dbg_value(ptr %5, !862, !DIExpression(), !942)
    #dbg_value(i32 %6, !863, !DIExpression(), !942)
    #dbg_value(i32 %7, !864, !DIExpression(), !942)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !948
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !949
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !950
    #dbg_value(ptr addrspace(271) %20, !866, !DIExpression(), !942)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !951
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !952
    #dbg_value(ptr addrspace(271) %22, !867, !DIExpression(), !942)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !953
  %24 = load ptr addrspace(271), ptr %23, align 16, !dbg !954
    #dbg_value(ptr addrspace(271) %24, !868, !DIExpression(), !942)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 80, !dbg !955
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 16, !dbg !956
    #dbg_value(ptr addrspace(271) %26, !869, !DIExpression(), !942)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !957
  %28 = load i32, ptr %27, align 16, !dbg !957
  %29 = tail call i32 @Port_Case06TurlesBodyContact(i32 noundef %28) #9, !dbg !958
    #dbg_value(i32 %29, !872, !DIExpression(), !942)
  %30 = icmp eq i32 %6, 0, !dbg !959
  br i1 %30, label %31, label %34, !dbg !961

31:                                               ; preds = %8
  %32 = tail call ptr @BtlStage_GetZone(i32 noundef %2) #9, !dbg !962
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !964
    #dbg_value(ptr addrspace(271) %33, !870, !DIExpression(), !942)
    #dbg_value(i32 %2, !871, !DIExpression(), !942)
  br label %34, !dbg !965

34:                                               ; preds = %8, %31
  %35 = phi ptr addrspace(271) [ %33, %31 ], [ null, %8 ], !dbg !966
    #dbg_value(ptr addrspace(271) %35, !870, !DIExpression(), !942)
    #dbg_value(i32 %2, !871, !DIExpression(), !942)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %42 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %43 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %44 = icmp eq i32 %29, 0
  %45 = getelementptr inbounds nuw i8, ptr %15, i64 24
  %46 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %47 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 12
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 100
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 96
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 104
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 108
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %55 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %58 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %59 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %60 = getelementptr inbounds nuw i8, ptr %11, i64 48
  %61 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %62 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %63 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %64 = getelementptr inbounds nuw i8, ptr %11, i64 24
  %65 = getelementptr inbounds nuw i8, ptr %12, i64 12
  %66 = getelementptr inbounds nuw i8, ptr %11, i64 20
  %67 = getelementptr inbounds nuw i8, ptr %11, i64 28
  br label %68, !dbg !967

68:                                               ; preds = %288, %34
  %69 = phi i32 [ %2, %34 ], [ %82, %288 ], !dbg !942
  %70 = phi ptr addrspace(271) [ %35, %34 ], [ %83, %288 ], !dbg !942
  %71 = phi i32 [ %3, %34 ], [ %289, %288 ]
    #dbg_value(i32 %71, !860, !DIExpression(), !942)
    #dbg_value(ptr addrspace(271) %70, !870, !DIExpression(), !942)
    #dbg_value(i32 %69, !871, !DIExpression(), !942)
  call void @llvm.lifetime.start.p0(ptr nonnull %16), !dbg !968
  call void @llvm.lifetime.start.p0(ptr nonnull %17), !dbg !968
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %1, i64 16, i1 false), !dbg !969, !DIAssignID !970
  %72 = load float, ptr %36, align 16, !dbg !969
  %73 = load float, ptr %37, align 4, !dbg !969
  %74 = load float, ptr %38, align 8, !dbg !969
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(84) %17, ptr noundef nonnull align 4 dereferenceable(84) %39, i64 84, i1 false), !dbg !969, !DIAssignID !971
    #dbg_assign(i1 poison, !874, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !970, ptr %16, !DIExpression(), !944)
    #dbg_value(float %72, !874, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !944)
    #dbg_value(float %73, !874, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !944)
    #dbg_value(float %74, !874, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !944)
    #dbg_assign(i1 poison, !874, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !971, ptr %17, !DIExpression(), !944)
    #dbg_assign(i1 poison, !737, !DIExpression(), !940, ptr %14, !DIExpression(), !972)
    #dbg_value(ptr %36, !734, !DIExpression(), !972)
    #dbg_value(ptr %40, !735, !DIExpression(), !972)
    #dbg_value(ptr %4, !736, !DIExpression(), !972)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !974
  call void @Vec4_Add(ptr noundef nonnull %36, ptr noundef nonnull %36, ptr noundef %4) #9, !dbg !975
  %75 = load float, ptr %41, align 16, !dbg !976
  %76 = fadd float %75, 0x3FB9999980000000, !dbg !977
  store float %76, ptr %14, align 16, !dbg !978, !DIAssignID !979
    #dbg_assign(float %76, !737, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !979, ptr %14, !DIExpression(), !972)
  store float %76, ptr %42, align 4, !dbg !980, !DIAssignID !981
    #dbg_assign(float %76, !737, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !981, ptr %42, !DIExpression(), !972)
  store float %76, ptr %43, align 8, !dbg !982, !DIAssignID !983
    #dbg_assign(float %76, !737, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !983, ptr %43, !DIExpression(), !972)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %40, ptr noundef nonnull %36, ptr noundef nonnull %14) #9, !dbg !984
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !985
  br i1 %30, label %81, label %77, !dbg !986

77:                                               ; preds = %68
  %78 = call i32 @BtlStage_FindZoneNear(i32 noundef %69, ptr noundef nonnull %36) #9, !dbg !988
    #dbg_value(i32 %78, !871, !DIExpression(), !942)
  %79 = call ptr @BtlStage_GetZone(i32 noundef %78) #9, !dbg !990
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !991
    #dbg_value(ptr addrspace(271) %80, !870, !DIExpression(), !942)
  br label %81, !dbg !992

81:                                               ; preds = %77, %68
  %82 = phi i32 [ %78, %77 ], [ %69, %68 ], !dbg !942
  %83 = phi ptr addrspace(271) [ %80, %77 ], [ %70, %68 ], !dbg !942
    #dbg_value(ptr addrspace(271) %83, !870, !DIExpression(), !942)
    #dbg_value(i32 %82, !871, !DIExpression(), !942)
  br i1 %44, label %248, label %84, !dbg !993

84:                                               ; preds = %81
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #10, !dbg !994
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %18, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !995, !DIAssignID !996
    #dbg_assign(i1 poison, !877, !DIExpression(), !996, ptr %18, !DIExpression(), !947)
    #dbg_value(i32 0, !880, !DIExpression(), !947)
  store i32 0, ptr @gStgColMode, align 4, !dbg !997
  %85 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !999
  %86 = call i32 @StgCol_QueryZone(ptr noundef nonnull %15, ptr noundef %85, ptr noundef nonnull %40, ptr noundef nonnull %1, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271))) #11, !dbg !1000
  %87 = icmp eq i32 %86, 0, !dbg !1001
  %88 = load i64, ptr %45, align 8
    #dbg_value(i64 %88, !881, !DIExpression(), !1002)
    #dbg_value(i32 0, !884, !DIExpression(), !1002)
  %89 = icmp eq i64 %88, 0
  %90 = select i1 %87, i1 true, i1 %89, !dbg !1003
  br i1 %90, label %111, label %91, !dbg !1003

91:                                               ; preds = %84, %100
  %92 = phi i32 [ %102, %100 ], [ 0, %84 ]
  %93 = phi i64 [ %103, %100 ], [ %88, %84 ]
  %94 = phi i32 [ %101, %100 ], [ 0, %84 ]
    #dbg_value(i32 %92, !884, !DIExpression(), !1002)
    #dbg_value(i64 %93, !881, !DIExpression(), !1002)
    #dbg_value(i32 %94, !880, !DIExpression(), !947)
  %95 = and i64 %93, 1, !dbg !1004
  %96 = icmp eq i64 %95, 0, !dbg !1008
  br i1 %96, label %100, label %97, !dbg !1009

97:                                               ; preds = %91
  %98 = call i32 @Port_Case06BreakObject(i32 noundef %92, ptr noundef nonnull %46) #11, !dbg !1010
  %99 = or i32 %98, %94, !dbg !1011
    #dbg_value(i32 %99, !880, !DIExpression(), !947)
  br label %100, !dbg !1012

100:                                              ; preds = %91, %97
  %101 = phi i32 [ %99, %97 ], [ %94, %91 ], !dbg !947
    #dbg_value(i32 %101, !880, !DIExpression(), !947)
  %102 = add nuw nsw i32 %92, 1, !dbg !1013
    #dbg_value(i32 %102, !884, !DIExpression(), !1002)
  %103 = lshr i64 %93, 1, !dbg !1014
    #dbg_value(i64 %103, !881, !DIExpression(), !1002)
  %104 = icmp eq i64 %103, 0, !dbg !1015
  br i1 %104, label %105, label %91, !dbg !1016, !llvm.loop !1017

105:                                              ; preds = %100
  %106 = icmp eq i32 %101, 0, !dbg !1020
    #dbg_value(i1 %106, !880, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !947)
  br i1 %106, label %111, label %107, !dbg !1022

107:                                              ; preds = %105
  %108 = load i32, ptr @gGsFrame, align 4, !dbg !1023
  %109 = load i32, ptr %27, align 16, !dbg !1025
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %108, i32 noundef %109, i32 noundef %82, i32 noundef 0) #9, !dbg !1026
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %1, ptr noundef nonnull align 16 dereferenceable(112) %18, i64 112, i1 false), !dbg !1027
  store i32 0, ptr @gStgColMode, align 4, !dbg !1028
  %110 = call i32 @StgCol_QueryZone(ptr noundef nonnull %15, ptr noundef %85, ptr noundef nonnull %40, ptr noundef nonnull %1, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271))) #11, !dbg !1030
  br label %111, !dbg !1031

111:                                              ; preds = %84, %107, %105
  %112 = load i32, ptr %1, align 16, !dbg !1032
  %113 = icmp eq i32 %112, 0, !dbg !1033
  %114 = load i32, ptr %47, align 4
  %115 = icmp eq i32 %114, 0
  %116 = select i1 %113, i1 true, i1 %115, !dbg !1034
  %117 = load i32, ptr %48, align 4
  %118 = icmp ne i32 %117, 0
  %119 = select i1 %116, i1 true, i1 %118, !dbg !1034
  br i1 %119, label %230, label %120, !dbg !1034

120:                                              ; preds = %111
  %121 = load float, ptr %49, align 4, !dbg !1035
  %122 = fcmp ult float %121, 0xBFEA3D70A0000000, !dbg !1036
  br i1 %122, label %230, label %123, !dbg !1037

123:                                              ; preds = %120
    #dbg_assign(i1 poison, !920, !DIExpression(), !939, ptr %13, !DIExpression(), !937)
    #dbg_value(ptr %1, !903, !DIExpression(), !933)
    #dbg_value(ptr undef, !904, !DIExpression(), !933)
    #dbg_value(ptr %4, !905, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %10), !dbg !1038
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %50, i64 16, i1 false), !dbg !1039, !DIAssignID !1040
  %124 = load float, ptr %51, align 16, !dbg !1039
  %125 = load float, ptr %52, align 8, !dbg !1039
  %126 = load float, ptr %53, align 4, !dbg !1039
    #dbg_assign(i1 poison, !895, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1040, ptr %10, !DIExpression(), !933)
    #dbg_value(float %124, !895, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !933)
    #dbg_value(float %121, !895, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !933)
    #dbg_value(float %125, !895, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !933)
    #dbg_value(float %126, !895, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !933)
    #dbg_value(float %124, !906, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !933)
    #dbg_value(float %121, !906, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !933)
    #dbg_value(float %125, !906, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !933)
    #dbg_value(float %126, !906, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !933)
  %127 = load float, ptr %4, align 16, !dbg !1041
  %128 = fmul float %127, %127, !dbg !1042
  %129 = load float, ptr %54, align 8, !dbg !1043
  %130 = fmul float %129, %129, !dbg !1044
  %131 = fadd float %128, %130, !dbg !1045
  %132 = call float @Port_sqrtf(float noundef %131) #9, !dbg !1046
    #dbg_value(float %132, !907, !DIExpression(), !933)
  %133 = fmul float %124, %124, !dbg !1047
  %134 = fmul float %125, %125, !dbg !1048
  %135 = fadd float %133, %134, !dbg !1049
  %136 = call float @Port_sqrtf(float noundef %135) #9, !dbg !1050
    #dbg_value(float %136, !909, !DIExpression(), !933)
    #dbg_value(float poison, !910, !DIExpression(), !933)
    #dbg_value(float poison, !911, !DIExpression(), !933)
  %137 = fcmp olt float %132, 2.500000e-01, !dbg !1051
  %138 = fcmp olt float %136, 0x3FE23D70A0000000
  %139 = select i1 %137, i1 true, i1 %138, !dbg !1053
  br i1 %139, label %229, label %140, !dbg !1053

140:                                              ; preds = %123
  %141 = load float, ptr %38, align 8, !dbg !1054
  %142 = fsub float %141, %74, !dbg !1055
    #dbg_value(float %142, !911, !DIExpression(), !933)
  %143 = load float, ptr %36, align 16, !dbg !1056
  %144 = fsub float %143, %72, !dbg !1057
    #dbg_value(float %144, !910, !DIExpression(), !933)
  %145 = load float, ptr %4, align 16, !dbg !1058
  %146 = fmul float %144, %145, !dbg !1059
  %147 = load float, ptr %54, align 8, !dbg !1060
  %148 = fmul float %142, %147, !dbg !1061
  %149 = fadd float %146, %148, !dbg !1062
  %150 = fmul float %132, 5.000000e-01, !dbg !1063
  %151 = fmul float %132, %150, !dbg !1064
  %152 = fcmp ult float %149, %151, !dbg !1065
  br i1 %152, label %153, label %229, !dbg !1066

153:                                              ; preds = %140
  %154 = fneg float %125, !dbg !1067
  %155 = fdiv float %154, %136, !dbg !1068
    #dbg_value(float %155, !912, !DIExpression(), !933)
  %156 = fdiv float %124, %136, !dbg !1069
    #dbg_value(float %156, !913, !DIExpression(), !933)
  %157 = fmul float %155, %145, !dbg !1070
  %158 = fmul float %156, %147, !dbg !1072
  %159 = fadd float %157, %158, !dbg !1073
  %160 = fcmp olt float %159, 0xBFB9999980000000, !dbg !1074
  %161 = fneg float %155, !dbg !1075
  %162 = fneg float %156, !dbg !1075
  %163 = select i1 %160, float %162, float %156, !dbg !1075
  %164 = select i1 %160, float %161, float %155, !dbg !1075
    #dbg_value(float %164, !912, !DIExpression(), !933)
    #dbg_value(float %163, !913, !DIExpression(), !933)
  %165 = fcmp olt float %132, 6.000000e+00, !dbg !1076
  %166 = select i1 %165, float %132, float 6.000000e+00, !dbg !1077
    #dbg_value(float %166, !914, !DIExpression(), !933)
    #dbg_value(i32 0, !915, !DIExpression(), !933)
  %167 = fmul float %166, 7.500000e-01
  %168 = fadd float %166, 1.000000e+00
  %169 = fmul float %168, %168
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1078
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 16 dereferenceable(16) %16, i64 16, i1 false), !dbg !1079, !DIAssignID !1080
  store float %72, ptr %59, align 16, !dbg !1079, !DIAssignID !1081
  store float %73, ptr %66, align 4, !dbg !1079, !DIAssignID !1082
  store float %74, ptr %64, align 8, !dbg !1079, !DIAssignID !1083
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(84) %67, ptr noundef nonnull align 4 dereferenceable(84) %17, i64 84, i1 false), !dbg !1079, !DIAssignID !1084
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1080, ptr %11, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1085, ptr %11, !DIExpression(), !937)
    #dbg_assign(float %72, !916, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1081, ptr %59, !DIExpression(), !937)
    #dbg_assign(float %72, !916, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1086, ptr %59, !DIExpression(), !937)
    #dbg_assign(float %73, !916, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1082, ptr %66, !DIExpression(), !937)
    #dbg_assign(float %73, !916, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1087, ptr %66, !DIExpression(), !937)
    #dbg_assign(float %74, !916, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1083, ptr %64, !DIExpression(), !937)
    #dbg_assign(float %74, !916, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1088, ptr %64, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !1084, ptr %67, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !1089, ptr %67, !DIExpression(), !937)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1090
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1091
  %170 = fmul float %166, %164, !dbg !1092
  store float %170, ptr %13, align 16, !dbg !1093, !DIAssignID !1094
    #dbg_assign(float %170, !920, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1094, ptr %13, !DIExpression(), !937)
  %171 = load float, ptr %56, align 4, !dbg !1095
  store float %171, ptr %55, align 4, !dbg !1093, !DIAssignID !1096
    #dbg_assign(float %171, !920, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1096, ptr %55, !DIExpression(), !937)
  %172 = fmul float %166, %163, !dbg !1097
  store float %172, ptr %57, align 8, !dbg !1093, !DIAssignID !1098
    #dbg_assign(float %172, !920, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1098, ptr %57, !DIExpression(), !937)
  store float 0.000000e+00, ptr %58, align 4, !dbg !1093, !DIAssignID !1099
    #dbg_assign(float 0.000000e+00, !920, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1099, ptr %58, !DIExpression(), !937)
    #dbg_assign(i1 poison, !737, !DIExpression(), !893, ptr %9, !DIExpression(), !1100)
    #dbg_value(ptr %59, !734, !DIExpression(), !1100)
    #dbg_value(ptr %60, !735, !DIExpression(), !1100)
    #dbg_value(ptr %13, !736, !DIExpression(), !1100)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1102
  call void @Vec4_Add(ptr noundef nonnull %59, ptr noundef nonnull %59, ptr noundef nonnull %13) #9, !dbg !1103
  %173 = load float, ptr %61, align 16, !dbg !1104
  %174 = fadd float %173, 0x3FB9999980000000, !dbg !1105
  store float %174, ptr %9, align 16, !dbg !1106, !DIAssignID !1107
    #dbg_assign(float %174, !737, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1107, ptr %9, !DIExpression(), !1100)
  store float %174, ptr %62, align 4, !dbg !1108, !DIAssignID !1109
    #dbg_assign(float %174, !737, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1109, ptr %62, !DIExpression(), !1100)
  store float %174, ptr %63, align 8, !dbg !1110, !DIAssignID !1111
    #dbg_assign(float %174, !737, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1111, ptr %63, !DIExpression(), !1100)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %60, ptr noundef nonnull %59, ptr noundef nonnull %9) #9, !dbg !1112
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1113
  %175 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %59) #9, !dbg !1114
    #dbg_value(i32 %175, !921, !DIExpression(), !937)
  %176 = icmp sgt i32 %175, -1, !dbg !1115
  br i1 %176, label %177, label %196, !dbg !1116

177:                                              ; preds = %153
  store i32 0, ptr @gStgColMode, align 4, !dbg !1117
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271)), !926, !DIExpression(), !1119)
    #dbg_value(ptr %11, !928, !DIExpression(), !1119)
    #dbg_value(ptr %60, !929, !DIExpression(), !1119)
  %178 = call ptr @BtlStage_GetZone(i32 noundef %175) #9, !dbg !1120
    #dbg_value(ptr %178, !930, !DIExpression(), !1119)
    #dbg_value(ptr %12, !931, !DIExpression(), !1119)
  %179 = call i32 @StgCol_QueryZone(ptr noundef nonnull %12, ptr noundef %178, ptr noundef nonnull %60, ptr noundef nonnull %11, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271))) #11, !dbg !1121
  %180 = load float, ptr %59, align 16, !dbg !1122
  %181 = fsub float %180, %72, !dbg !1123
    #dbg_value(float %181, !922, !DIExpression(), !1124)
  %182 = load float, ptr %64, align 8, !dbg !1125
  %183 = fsub float %182, %74, !dbg !1126
    #dbg_value(float %183, !925, !DIExpression(), !1124)
  %184 = load i32, ptr %65, align 4, !dbg !1127
  %185 = icmp eq i32 %184, 0, !dbg !1129
  br i1 %185, label %186, label %196, !dbg !1130

186:                                              ; preds = %177
  %187 = fmul float %164, %181, !dbg !1131
  %188 = fmul float %163, %183, !dbg !1132
  %189 = fadd float %187, %188, !dbg !1133
  %190 = fcmp ult float %189, %167, !dbg !1134
  br i1 %190, label %196, label %191, !dbg !1135

191:                                              ; preds = %186
  %192 = fmul float %181, %181, !dbg !1136
  %193 = fmul float %183, %183, !dbg !1137
  %194 = fadd float %192, %193, !dbg !1138
  %195 = fcmp ugt float %194, %169, !dbg !1139
  br i1 %195, label %196, label %226, !dbg !1140

196:                                              ; preds = %191, %186, %177, %153
  %197 = fneg float %164, !dbg !1141
    #dbg_value(float %197, !912, !DIExpression(), !933)
  %198 = fneg float %163, !dbg !1142
    #dbg_value(float %198, !913, !DIExpression(), !933)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1143
    #dbg_value(i32 1, !915, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1078
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 16 dereferenceable(16) %16, i64 16, i1 false), !dbg !1144, !DIAssignID !1085
  store float %72, ptr %59, align 16, !dbg !1144, !DIAssignID !1086
  store float %73, ptr %66, align 4, !dbg !1144, !DIAssignID !1087
  store float %74, ptr %64, align 8, !dbg !1144, !DIAssignID !1088
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(84) %67, ptr noundef nonnull align 4 dereferenceable(84) %17, i64 84, i1 false), !dbg !1144, !DIAssignID !1089
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1080, ptr %11, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1085, ptr %11, !DIExpression(), !937)
    #dbg_assign(float %72, !916, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1081, ptr %59, !DIExpression(), !937)
    #dbg_assign(float %72, !916, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1086, ptr %59, !DIExpression(), !937)
    #dbg_assign(float %73, !916, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1082, ptr %66, !DIExpression(), !937)
    #dbg_assign(float %73, !916, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1087, ptr %66, !DIExpression(), !937)
    #dbg_assign(float %74, !916, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1083, ptr %64, !DIExpression(), !937)
    #dbg_assign(float %74, !916, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1088, ptr %64, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !1084, ptr %67, !DIExpression(), !937)
    #dbg_assign(i1 poison, !916, !DIExpression(DW_OP_LLVM_fragment, 224, 672), !1089, ptr %67, !DIExpression(), !937)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1090
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1091
  %199 = fmul float %166, %197, !dbg !1145
  store float %199, ptr %13, align 16, !dbg !1146, !DIAssignID !1094
    #dbg_assign(float %199, !920, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1094, ptr %13, !DIExpression(), !937)
  %200 = load float, ptr %56, align 4, !dbg !1147
  store float %200, ptr %55, align 4, !dbg !1146, !DIAssignID !1096
    #dbg_assign(float %200, !920, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1096, ptr %55, !DIExpression(), !937)
  %201 = fmul float %166, %198, !dbg !1148
  store float %201, ptr %57, align 8, !dbg !1146, !DIAssignID !1098
    #dbg_assign(float %201, !920, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1098, ptr %57, !DIExpression(), !937)
  store float 0.000000e+00, ptr %58, align 4, !dbg !1146, !DIAssignID !1099
    #dbg_assign(float 0.000000e+00, !920, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1099, ptr %58, !DIExpression(), !937)
    #dbg_assign(i1 poison, !737, !DIExpression(), !893, ptr %9, !DIExpression(), !1100)
    #dbg_value(ptr %59, !734, !DIExpression(), !1100)
    #dbg_value(ptr %60, !735, !DIExpression(), !1100)
    #dbg_value(ptr %13, !736, !DIExpression(), !1100)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1102
  call void @Vec4_Add(ptr noundef nonnull %59, ptr noundef nonnull %59, ptr noundef nonnull %13) #9, !dbg !1103
  %202 = load float, ptr %61, align 16, !dbg !1104
  %203 = fadd float %202, 0x3FB9999980000000, !dbg !1149
  store float %203, ptr %9, align 16, !dbg !1150, !DIAssignID !1107
    #dbg_assign(float %203, !737, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1107, ptr %9, !DIExpression(), !1100)
  store float %203, ptr %62, align 4, !dbg !1151, !DIAssignID !1109
    #dbg_assign(float %203, !737, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1109, ptr %62, !DIExpression(), !1100)
  store float %203, ptr %63, align 8, !dbg !1152, !DIAssignID !1111
    #dbg_assign(float %203, !737, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1111, ptr %63, !DIExpression(), !1100)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %60, ptr noundef nonnull %59, ptr noundef nonnull %9) #9, !dbg !1112
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1113
  %204 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %59) #9, !dbg !1153
    #dbg_value(i32 %204, !921, !DIExpression(), !937)
  %205 = icmp sgt i32 %204, -1, !dbg !1154
  br i1 %205, label %206, label %225, !dbg !1155

206:                                              ; preds = %196
  store i32 0, ptr @gStgColMode, align 4, !dbg !1156
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271)), !926, !DIExpression(), !1119)
    #dbg_value(ptr %11, !928, !DIExpression(), !1119)
    #dbg_value(ptr %60, !929, !DIExpression(), !1119)
  %207 = call ptr @BtlStage_GetZone(i32 noundef %204) #9, !dbg !1157
    #dbg_value(ptr %207, !930, !DIExpression(), !1119)
    #dbg_value(ptr %12, !931, !DIExpression(), !1119)
  %208 = call i32 @StgCol_QueryZone(ptr noundef nonnull %12, ptr noundef %207, ptr noundef nonnull %60, ptr noundef nonnull %11, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271))) #11, !dbg !1121
  %209 = load float, ptr %59, align 16, !dbg !1122
  %210 = fsub float %209, %72, !dbg !1158
    #dbg_value(float %210, !922, !DIExpression(), !1124)
  %211 = load float, ptr %64, align 8, !dbg !1125
  %212 = fsub float %211, %74, !dbg !1159
    #dbg_value(float %212, !925, !DIExpression(), !1124)
  %213 = load i32, ptr %65, align 4, !dbg !1127
  %214 = icmp eq i32 %213, 0, !dbg !1160
  br i1 %214, label %215, label %225, !dbg !1161

215:                                              ; preds = %206
  %216 = fmul float %212, %198, !dbg !1132
  %217 = fmul float %164, %210, !dbg !1133
  %218 = fsub float %216, %217, !dbg !1133
  %219 = fcmp ult float %218, %167, !dbg !1162
  br i1 %219, label %225, label %220, !dbg !1163

220:                                              ; preds = %215
  %221 = fmul float %210, %210, !dbg !1136
  %222 = fmul float %212, %212, !dbg !1137
  %223 = fadd float %221, %222, !dbg !1138
  %224 = fcmp ugt float %223, %169, !dbg !1164
  br i1 %224, label %225, label %226, !dbg !1165

225:                                              ; preds = %220, %215, %206, %196
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1143
  br label %229, !dbg !1166

226:                                              ; preds = %220, %191
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %1, ptr noundef nonnull align 16 dereferenceable(112) %11, i64 80, i1 false), !dbg !1167
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %50, ptr noundef nonnull align 16 dereferenceable(16) %10, i64 16, i1 false), !dbg !1169
  store float %124, ptr %51, align 16, !dbg !1169
  store float %121, ptr %49, align 4, !dbg !1169
  store float %125, ptr %52, align 8, !dbg !1169
  store float %126, ptr %53, align 4, !dbg !1169
  store i32 1, ptr %1, align 16, !dbg !1170
    #dbg_value(float %197, !912, !DIExpression(), !933)
    #dbg_value(float %198, !913, !DIExpression(), !933)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1143
  call void @llvm.lifetime.end.p0(ptr nonnull %10), !dbg !1171
  %227 = load i32, ptr @gGsFrame, align 4, !dbg !1172
  %228 = load i32, ptr %27, align 16, !dbg !1173
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %227, i32 noundef %228, i32 noundef %82, i32 noundef 0) #9, !dbg !1174
  br label %247, !dbg !1174

229:                                              ; preds = %140, %123, %225
  call void @llvm.lifetime.end.p0(ptr nonnull %10), !dbg !1171
  br label %230, !dbg !1175

230:                                              ; preds = %229, %120, %111
  %231 = load i32, ptr %18, align 16, !dbg !1175
  %232 = icmp eq i32 %231, 0, !dbg !1177
  br i1 %232, label %233, label %247, !dbg !1178

233:                                              ; preds = %230
  %234 = load i32, ptr %1, align 16, !dbg !1179
  %235 = icmp ne i32 %234, 0, !dbg !1180
  %236 = load i32, ptr %47, align 4
  %237 = icmp ne i32 %236, 0
  %238 = select i1 %235, i1 %237, i1 false, !dbg !1181
  br i1 %238, label %239, label %247, !dbg !1181

239:                                              ; preds = %233
  %240 = load float, ptr %49, align 4, !dbg !1182
  %241 = fcmp ult float %240, 0xBFEA3D70A0000000, !dbg !1183
  br i1 %241, label %247, label %242, !dbg !1184

242:                                              ; preds = %239
  %243 = load i32, ptr @gGsFrame, align 4, !dbg !1185
  %244 = load i32, ptr %27, align 16, !dbg !1186
  %245 = fmul float %240, 1.000000e+02, !dbg !1187
  %246 = fptosi float %245 to i32, !dbg !1188
  call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %243, i32 noundef %244, i32 noundef %246, i32 noundef %82) #9, !dbg !1189
  br label %247, !dbg !1189

247:                                              ; preds = %230, %233, %239, %242, %226
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #10, !dbg !1190
  br label %288

248:                                              ; preds = %81
  store i32 0, ptr @gStgColMode, align 4, !dbg !1191
  %249 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1193
  %250 = call i32 @StgCol_QueryZone(ptr noundef nonnull %15, ptr noundef %249, ptr noundef nonnull %40, ptr noundef nonnull %1, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_PushCb to ptr addrspace(271))) #11, !dbg !1194
  %251 = icmp ne i32 %250, 0, !dbg !1195
  %252 = load i32, ptr %48, align 4
  %253 = icmp ne i32 %252, 0
  %254 = select i1 %251, i1 %253, i1 false, !dbg !1196
  br i1 %254, label %255, label %288, !dbg !1196

255:                                              ; preds = %248
    #dbg_value(ptr %5, !885, !DIExpression(), !1197)
  %256 = load i64, ptr %45, align 8, !dbg !1198
    #dbg_value(i64 %256, !433, !DIExpression(), !1199)
    #dbg_value(i32 0, !434, !DIExpression(), !1199)
  br label %257, !dbg !1201

257:                                              ; preds = %274, %255
  %258 = phi i64 [ 0, %255 ], [ %275, %274 ]
    #dbg_value(i64 %258, !434, !DIExpression(), !1199)
  %259 = shl nuw i64 1, %258, !dbg !1202
  %260 = and i64 %259, %256, !dbg !1202
  %261 = icmp eq i64 %260, 0, !dbg !1202
  br i1 %261, label %262, label %283, !dbg !1203

262:                                              ; preds = %257
    #dbg_value(i64 %258, !434, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1199)
  %263 = shl nuw i64 2, %258, !dbg !1204
  %264 = and i64 %263, %256, !dbg !1204
  %265 = icmp eq i64 %264, 0, !dbg !1204
  br i1 %265, label %266, label %281, !dbg !1205

266:                                              ; preds = %262
    #dbg_value(i64 %258, !434, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1199)
  %267 = shl nuw i64 4, %258, !dbg !1206
  %268 = and i64 %267, %256, !dbg !1206
  %269 = icmp eq i64 %268, 0, !dbg !1206
  br i1 %269, label %270, label %279, !dbg !1207

270:                                              ; preds = %266
    #dbg_value(i64 %258, !434, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1199)
  %271 = shl nuw i64 8, %258, !dbg !1208
  %272 = and i64 %271, %256, !dbg !1208
  %273 = icmp eq i64 %272, 0, !dbg !1208
  br i1 %273, label %274, label %277, !dbg !1209

274:                                              ; preds = %270
  %275 = add nuw nsw i64 %258, 4, !dbg !1210
    #dbg_value(i64 %275, !434, !DIExpression(), !1199)
  %276 = icmp eq i64 %275, 64, !dbg !1211
  br i1 %276, label %286, label %257, !dbg !1212, !llvm.loop !1213

277:                                              ; preds = %270
  %278 = or disjoint i64 %258, 3
  br label %283

279:                                              ; preds = %266
  %280 = or disjoint i64 %258, 2
  br label %283

281:                                              ; preds = %262
  %282 = or disjoint i64 %258, 1
  br label %283

283:                                              ; preds = %257, %281, %279, %277
  %284 = phi i64 [ %282, %281 ], [ %280, %279 ], [ %278, %277 ], [ %258, %257 ]
  %285 = trunc nuw nsw i64 %284 to i32
  br label %286, !dbg !1216

286:                                              ; preds = %274, %283
  %287 = phi i32 [ %285, %283 ], [ -1, %274 ], !dbg !1199
    #dbg_value(i32 %287, !891, !DIExpression(), !1197)
    #dbg_value(ptr %0, !892, !DIExpression(), !1197)
  call void @StgCol_FighterBreakObj(ptr noundef %0, i32 noundef %287, ptr noundef %5) #11, !dbg !1217
  br label %288, !dbg !1218

288:                                              ; preds = %248, %286, %247
  call void @llvm.lifetime.end.p0(ptr nonnull %16), !dbg !1219
  call void @llvm.lifetime.end.p0(ptr nonnull %17), !dbg !1219
  %289 = add nsw i32 %71, -1, !dbg !1220
    #dbg_value(i32 %289, !860, !DIExpression(), !942)
  %290 = icmp sgt i32 %71, 1, !dbg !1221
  br i1 %290, label %68, label %291, !dbg !1222, !llvm.loop !1223

291:                                              ; preds = %288
  %292 = load i32, ptr %1, align 16, !dbg !1225
  %293 = icmp eq i32 %292, 0, !dbg !1227
  br i1 %293, label %306, label %294, !dbg !1228

294:                                              ; preds = %291
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 98336, !dbg !1229
  %296 = load i32, ptr addrspace(271) %295, align 16, !dbg !1231
  %297 = or i32 %296, 32, !dbg !1232
  store i32 %297, ptr addrspace(271) %295, align 16, !dbg !1233
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 98400, !dbg !1234
  %p32fix.2 = addrspacecast ptr addrspace(271) %298 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(32) %50, i64 32, i1 false), !dbg !1235
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !1236
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !1237
  %301 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1238
  call void @Vec3_Sub(ptr noundef %300, ptr noundef %301, ptr noundef nonnull %36) #9, !dbg !1239
  call void @Vec3_Sub(ptr noundef nonnull %19, ptr noundef nonnull %19, ptr noundef %300) #9, !dbg !1240
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !1241
  store float 1.000000e+00, ptr addrspace(271) %302, align 4, !dbg !1242
  call void @BtlObjXf_Update(ptr noundef %0) #9, !dbg !1243
  call void @BtlObjPose_CalcMatrices(ptr noundef %0) #9, !dbg !1244
  %303 = icmp eq i32 %7, 0, !dbg !1245
  br i1 %303, label %305, label %304, !dbg !1247

304:                                              ; preds = %294
  call void @BtlObjBody_Update(ptr noundef nonnull %0, i32 noundef 0) #9, !dbg !1248
  br label %309, !dbg !1250

305:                                              ; preds = %294
  call void @Vec4_Copy(ptr noundef %301, ptr noundef nonnull %36) #9, !dbg !1251
  br label %309, !dbg !1252

306:                                              ; preds = %291
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !1253
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !1254
  call void @Vec4_Copy(ptr noundef %308, ptr noundef nonnull @D_002EC2C0) #9, !dbg !1255
  br label %309, !dbg !1256

309:                                              ; preds = %306, %305, %304
  %310 = phi i32 [ 1, %304 ], [ 1, %305 ], [ 0, %306 ], !dbg !942
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !1257
  ret i32 %310, !dbg !1258
}

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local i32 @Port_Case06TurlesBodyContact(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Case06BreakObject(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1265 {
  %3 = alloca %struct.StgColVec, align 16, !DIAssignID !1279
    #dbg_assign(i1 poison, !1271, !DIExpression(), !1279, ptr %3, !DIExpression(), !1280)
    #dbg_value(i32 %0, !1269, !DIExpression(), !1280)
    #dbg_value(ptr %1, !1270, !DIExpression(), !1280)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1281
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %1, i64 16, i1 false), !dbg !1282, !DIAssignID !1283
    #dbg_assign(i1 poison, !1271, !DIExpression(), !1283, ptr %3, !DIExpression(), !1280)
  %4 = tail call i32 @BtlStage_IsReady() #9, !dbg !1284
  %5 = icmp eq i32 %4, 0, !dbg !1286
  br i1 %5, label %23, label %6, !dbg !1287

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1288
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !1289
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1289
  %10 = icmp ult i32 %0, %9, !dbg !1290
  br i1 %10, label %11, label %23, !dbg !1291

11:                                               ; preds = %6
  %12 = tail call i32 @BtlStage_DamageObj(i32 noundef %0, i32 noundef 999999) #9, !dbg !1292
  %13 = icmp eq i32 %12, 0, !dbg !1293
  br i1 %13, label %23, label %14, !dbg !1294

14:                                               ; preds = %11
  %15 = call i32 @BtlStage_DestroyObj(i32 noundef -1, i32 noundef %0, ptr noundef nonnull %3) #9, !dbg !1295
  %16 = call i32 @BtlStage_IsObjBroken(i32 noundef %0) #9, !dbg !1296
    #dbg_value(i32 %16, !1272, !DIExpression(), !1297)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1298
  %18 = load float, ptr %17, align 4, !dbg !1298
  %19 = fmul float %18, 1.000000e+02, !dbg !1299
  %20 = fptosi float %19 to i32, !dbg !1300
    #dbg_value(i32 %20, !1274, !DIExpression(), !1297)
    #dbg_value(i32 %0, !1275, !DIExpression(), !1297)
  %21 = load i32, ptr @gGsFrame, align 4, !dbg !1301
    #dbg_value(i32 %21, !1276, !DIExpression(), !1297)
    #dbg_value(ptr @.str.3, !1277, !DIExpression(), !1297)
  call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %21, i32 noundef %0, i32 noundef %20, i32 noundef %16) #9, !dbg !1302
  %22 = call i32 @BtlStage_IsObjBroken(i32 noundef %0) #9, !dbg !1303
  br label %23, !dbg !1304

23:                                               ; preds = %2, %6, %11, %14
  %24 = phi i32 [ %22, %14 ], [ 0, %11 ], [ 0, %6 ], [ 0, %2 ], !dbg !1280
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1305
  ret i32 %24, !dbg !1306
}

; Function Attrs: noimplicitfloat
declare !dbg !1307 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_FighterBreakObj(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1312 {
    #dbg_value(ptr %0, !1316, !DIExpression(), !1321)
    #dbg_value(i32 %1, !1317, !DIExpression(), !1321)
    #dbg_value(ptr %2, !1318, !DIExpression(), !1321)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !1322
  %5 = load ptr addrspace(271), ptr %4, align 16, !dbg !1323
    #dbg_value(ptr addrspace(271) %5, !1319, !DIExpression(), !1321)
  %6 = icmp slt i32 %1, 0, !dbg !1324
  %7 = icmp eq ptr addrspace(271) %5, null
  %8 = select i1 %6, i1 true, i1 %7, !dbg !1326
  br i1 %8, label %46, label %9, !dbg !1326

9:                                                ; preds = %3
  %10 = tail call i32 @BtlStage_GetObjType(i32 noundef %1) #9, !dbg !1327
    #dbg_value(i32 %10, !1320, !DIExpression(), !1321)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1328
  %12 = load i32, ptr %11, align 16, !dbg !1328
  %13 = tail call i32 @BtlCharApi_TestStageBreakA(i32 noundef %12) #9, !dbg !1330
  %14 = icmp eq i32 %13, 0, !dbg !1331
  br i1 %14, label %18, label %15, !dbg !1332

15:                                               ; preds = %9
  %16 = and i32 %10, 256, !dbg !1333
  %17 = icmp eq i32 %16, 0, !dbg !1336
  br i1 %17, label %28, label %22, !dbg !1337

18:                                               ; preds = %9
  %19 = load i32, ptr %11, align 16, !dbg !1338
  %20 = tail call i32 @BtlCharApi_TestStageBreakB(i32 noundef %19) #9, !dbg !1341
  %21 = icmp eq i32 %20, 0, !dbg !1342
  br i1 %21, label %28, label %22, !dbg !1343

22:                                               ; preds = %18, %15
  %23 = load i32, ptr %11, align 16, !dbg !1344
  %24 = tail call i32 @BtlStage_DestroyObj(i32 noundef %23, i32 noundef %1, ptr noundef %2) #9, !dbg !1344
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 98336, !dbg !1344
  %26 = load i32, ptr addrspace(271) %25, align 16, !dbg !1344
  %27 = or i32 %26, 64, !dbg !1344
  store i32 %27, ptr addrspace(271) %25, align 16, !dbg !1344
  br label %28, !dbg !1345

28:                                               ; preds = %22, %18, %15
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 98336, !dbg !1345
  %30 = load i32, ptr addrspace(271) %29, align 16, !dbg !1345
  %31 = and i32 %30, 64, !dbg !1347
  %32 = icmp eq i32 %31, 0, !dbg !1348
  %33 = and i32 %10, 14336
  %34 = icmp eq i32 %33, 0
  %35 = select i1 %32, i1 true, i1 %34, !dbg !1349
  br i1 %35, label %46, label %36, !dbg !1349

36:                                               ; preds = %28
  %37 = lshr i32 %10, 4, !dbg !1350
  %38 = and i32 %37, 128, !dbg !1350
  %39 = lshr i32 %10, 5, !dbg !1353
  %40 = and i32 %39, 256, !dbg !1353
  %41 = or disjoint i32 %38, %40, !dbg !1353
  %42 = lshr i32 %10, 3, !dbg !1355
  %43 = and i32 %42, 512, !dbg !1355
  %44 = or disjoint i32 %41, %43, !dbg !1355
  %45 = or i32 %44, %30, !dbg !1355
  store i32 %45, ptr addrspace(271) %29, align 16, !dbg !1357
  br label %46, !dbg !1357

46:                                               ; preds = %36, %28, %3
  ret void, !dbg !1357
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1358 dso_local void @BtlObjXf_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1361 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1362 dso_local void @BtlObjBody_Update(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_UpdateFighter(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !19 {
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !1365
    #dbg_assign(i1 poison, !164, !DIExpression(), !1365, ptr %4, !DIExpression(), !1366)
  %5 = alloca %struct.StgColVec, align 16, !DIAssignID !1367
    #dbg_assign(i1 poison, !165, !DIExpression(), !1367, ptr %5, !DIExpression(), !1366)
  %6 = alloca %struct.StgColPushCtx, align 16, !DIAssignID !1368
    #dbg_assign(i1 poison, !166, !DIExpression(), !1368, ptr %6, !DIExpression(), !1366)
    #dbg_assign(i1 poison, !180, !DIExpression(), !1369, ptr poison, !DIExpression(), !1366)
  %7 = alloca %struct.TdEvent, align 4, !DIAssignID !1370
    #dbg_assign(i1 poison, !195, !DIExpression(), !1370, ptr %7, !DIExpression(), !1371)
    #dbg_value(ptr %0, !161, !DIExpression(), !1366)
    #dbg_value(i32 %1, !162, !DIExpression(), !1366)
    #dbg_value(i32 %2, !163, !DIExpression(), !1366)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1372
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1373
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1374
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !1375
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1376
    #dbg_value(ptr addrspace(271) %9, !181, !DIExpression(), !1366)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !1377
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1378
    #dbg_value(ptr addrspace(271) %11, !183, !DIExpression(), !1366)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !1379
  %13 = load ptr addrspace(271), ptr %12, align 16, !dbg !1380
    #dbg_value(ptr addrspace(271) %13, !185, !DIExpression(), !1366)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1381
  br i1 %14, label %169, label %15, !dbg !1383

15:                                               ; preds = %3
  tail call void @BtlObjBody_BeginFrame(ptr noundef nonnull %0) #9, !dbg !1384
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1385
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 16, !dbg !1386
    #dbg_value(ptr addrspace(271) %17, !186, !DIExpression(), !1366)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !1387
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1388
    #dbg_value(ptr addrspace(271) %19, !187, !DIExpression(), !1366)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 98336, !dbg !1389
  %21 = load i32, ptr addrspace(271) %20, align 16, !dbg !1390
  %22 = and i32 %21, -97, !dbg !1391
  store i32 %22, ptr addrspace(271) %20, align 16, !dbg !1392
  %23 = icmp eq i32 %1, 0, !dbg !1393
  br i1 %23, label %25, label %24, !dbg !1395

24:                                               ; preds = %15
  tail call void @BtlObjBody_Update(ptr noundef nonnull %0, i32 noundef 0) #9, !dbg !1396
  br label %31, !dbg !1398

25:                                               ; preds = %15
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 180, !dbg !1399
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1401
    #dbg_value(float %27, !191, !DIExpression(), !1366)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !1402
  store float %27, ptr addrspace(271) %28, align 16, !dbg !1403
  %29 = fmul float %27, %27, !dbg !1404
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !1405
  store float %29, ptr addrspace(271) %30, align 4, !dbg !1406
  br label %31

31:                                               ; preds = %25, %24
  %32 = icmp eq i32 %2, 0, !dbg !1407
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 184
  %34 = load float, ptr addrspace(271) %33, align 8, !dbg !1366
  br i1 %32, label %41, label %35, !dbg !1409

35:                                               ; preds = %31
  %36 = fadd float %34, 1.000000e+00, !dbg !1410
  store float %36, ptr addrspace(271) %33, align 8, !dbg !1412
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 180, !dbg !1413
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !1413
  %39 = fcmp olt float %38, %36, !dbg !1415
  br i1 %39, label %40, label %41, !dbg !1416

40:                                               ; preds = %35
  store float %38, ptr addrspace(271) %33, align 8, !dbg !1417
  br label %41, !dbg !1419

41:                                               ; preds = %31, %35, %40
  %42 = phi float [ %38, %40 ], [ %36, %35 ], [ %34, %31 ], !dbg !1420
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 184, !dbg !1420
  %44 = fcmp olt float %42, 4.000000e+00, !dbg !1422
  br i1 %44, label %45, label %46, !dbg !1423

45:                                               ; preds = %41
  store float 4.000000e+00, ptr addrspace(271) %43, align 8, !dbg !1424
  br label %46, !dbg !1426

46:                                               ; preds = %45, %41
  %47 = phi float [ 4.000000e+00, %45 ], [ %42, %41 ]
  %48 = icmp eq ptr addrspace(271) %19, null, !dbg !1427
  br i1 %48, label %54, label %49, !dbg !1429

49:                                               ; preds = %46
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1430
  store float %47, ptr addrspace(271) %50, align 16, !dbg !1432
  %51 = load float, ptr addrspace(271) %43, align 8, !dbg !1433
  %52 = fmul float %51, %51, !dbg !1434
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20, !dbg !1435
  store float %52, ptr addrspace(271) %53, align 4, !dbg !1436
  br label %54, !dbg !1437

54:                                               ; preds = %49, %46
  %55 = icmp eq ptr addrspace(271) %17, null, !dbg !1438
  br i1 %55, label %61, label %56, !dbg !1440

56:                                               ; preds = %54
  %57 = load float, ptr addrspace(271) %43, align 8, !dbg !1441
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !1443
  store float %57, ptr addrspace(271) %58, align 16, !dbg !1444
  %59 = fmul float %57, %57, !dbg !1445
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !1446
  store float %59, ptr addrspace(271) %60, align 4, !dbg !1447
  br label %61, !dbg !1448

61:                                               ; preds = %56, %54
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 212, !dbg !1449
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1449
  %64 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1450
  %65 = tail call i32 @BtlStage_FindZoneNear(i32 noundef %63, ptr noundef %64) #9, !dbg !1451
    #dbg_value(i32 %65, !188, !DIExpression(), !1366)
  %66 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 112) #9, !dbg !1452
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 188, !dbg !1453
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1453
  %69 = icmp eq i32 %68, 0, !dbg !1455
  %70 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1456
  br i1 %69, label %71, label %75, !dbg !1457

71:                                               ; preds = %61
  %p32fix.3 = addrspacecast ptr addrspace(271) %19 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %70, ptr noundef align 16 dereferenceable(32) %p32fix.3, i64 32, i1 false), !dbg !1458, !DIAssignID !1460
    #dbg_assign(i1 poison, !166, !DIExpression(DW_OP_LLVM_fragment, 128, 256), !1460, ptr %70, !DIExpression(), !1366)
  %72 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1461
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %64, ptr noundef %72) #9, !dbg !1462
  %73 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !1463
  %74 = call float @Port_sqrtf(float noundef %73) #9, !dbg !1464
    #dbg_value(float %74, !190, !DIExpression(), !1366)
  br label %76, !dbg !1465

75:                                               ; preds = %61
  %p32fix.4 = addrspacecast ptr addrspace(271) %17 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %70, ptr noundef align 16 dereferenceable(32) %p32fix.4, i64 32, i1 false), !dbg !1466, !DIAssignID !1468
    #dbg_assign(i1 poison, !166, !DIExpression(DW_OP_LLVM_fragment, 128, 256), !1468, ptr %70, !DIExpression(), !1366)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull @D_002EC2C0) #9, !dbg !1469
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !1470
    #dbg_value(float 0.000000e+00, !190, !DIExpression(), !1366)
  br label %76

76:                                               ; preds = %75, %71
  %77 = phi float [ 0.000000e+00, %75 ], [ %74, %71 ], !dbg !1456
    #dbg_value(float %77, !190, !DIExpression(), !1366)
  %78 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1471
  %79 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !1472
  %80 = load float, ptr %79, align 16, !dbg !1472
    #dbg_value(ptr %4, !706, !DIExpression(), !1473)
    #dbg_value(ptr %5, !707, !DIExpression(), !1473)
    #dbg_value(float %80, !708, !DIExpression(), !1473)
    #dbg_value(float %77, !709, !DIExpression(), !1473)
  %81 = fmul float %80, 5.000000e-01, !dbg !1475
  %82 = fdiv float %77, %81, !dbg !1476
  %83 = fptosi float %82 to i32, !dbg !1477
    #dbg_value(i32 %83, !710, !DIExpression(), !1473)
    #dbg_value(float 1.000000e+00, !711, !DIExpression(), !1473)
  %84 = icmp eq i32 %83, 0, !dbg !1478
  br i1 %84, label %85, label %86, !dbg !1479

85:                                               ; preds = %76
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !1480
  br label %90, !dbg !1481

86:                                               ; preds = %76
  %87 = add nsw i32 %83, 1, !dbg !1482
    #dbg_value(i32 %87, !710, !DIExpression(), !1473)
  %88 = sitofp i32 %87 to float, !dbg !1483
  %89 = fdiv float 1.000000e+00, %88, !dbg !1484
    #dbg_value(float %89, !711, !DIExpression(), !1473)
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %89) #9, !dbg !1485
  br label %90, !dbg !1486

90:                                               ; preds = %85, %86
  %91 = phi i32 [ 1, %85 ], [ %87, %86 ], !dbg !1473
    #dbg_value(i32 %91, !189, !DIExpression(), !1366)
    #dbg_assign(i1 poison, !180, !DIExpression(), !1487, ptr poison, !DIExpression(), !1366)
  br i1 %48, label %99, label %92, !dbg !1488

92:                                               ; preds = %90
  %93 = load i32, ptr addrspace(271) %62, align 4, !dbg !1490
  %94 = icmp eq i32 %65, %93, !dbg !1493
  br i1 %94, label %97, label %95, !dbg !1494

95:                                               ; preds = %92
  %96 = call i32 @StgCol_MoveFighter(ptr noundef nonnull %0, ptr noundef nonnull %6, i32 noundef %93, i32 noundef %91, ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef 1, i32 noundef %1) #11, !dbg !1495
  br label %101, !dbg !1497

97:                                               ; preds = %92
  %98 = call i32 @StgCol_MoveFighter(ptr noundef nonnull %0, ptr noundef nonnull %6, i32 noundef %65, i32 noundef %91, ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef 0, i32 noundef %1) #11, !dbg !1498
  br label %101

99:                                               ; preds = %90
  %100 = call i32 @StgCol_MoveFighter(ptr noundef nonnull %0, ptr noundef nonnull %6, i32 noundef %65, i32 noundef %91, ptr noundef nonnull %4, ptr noundef nonnull %5, i32 noundef 0, i32 noundef %1) #11, !dbg !1500
  br label %101

101:                                              ; preds = %95, %97, %99
  store i32 %65, ptr addrspace(271) %62, align 4, !dbg !1502
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1503
  %103 = load i32, ptr %102, align 16, !dbg !1504
    #dbg_value(i32 %103, !192, !DIExpression(), !1505)
  %104 = call i32 @BtlCharApi_TestStageBreakB(i32 noundef %103) #9, !dbg !1506
    #dbg_value(i32 %104, !194, !DIExpression(), !1505)
  %105 = icmp ult i32 %103, 16, !dbg !1507
  br i1 %105, label %106, label %169, !dbg !1507

106:                                              ; preds = %101
  %107 = icmp eq i32 %104, 0, !dbg !1508
  br i1 %107, label %108, label %111, !dbg !1509

108:                                              ; preds = %106
  %109 = zext nneg i32 %103 to i64, !dbg !1510
  %110 = getelementptr inbounds nuw i32, ptr @StgCol_UpdateFighter.once, i64 %109, !dbg !1510
  store i32 0, ptr %110, align 4, !dbg !1511
  br label %169, !dbg !1510

111:                                              ; preds = %106
  %112 = call i32 @Port_TerrainEnabled() #9, !dbg !1512
  %113 = icmp eq i32 %112, 0, !dbg !1513
  br i1 %113, label %169, label %114, !dbg !1514

114:                                              ; preds = %111
  %115 = zext nneg i32 %103 to i64, !dbg !1515
  %116 = getelementptr inbounds nuw i32, ptr @StgCol_UpdateFighter.once, i64 %115, !dbg !1515
  %117 = load i32, ptr %116, align 4, !dbg !1515
  %118 = icmp eq i32 %117, 0, !dbg !1516
  br i1 %118, label %119, label %169, !dbg !1517

119:                                              ; preds = %114
  %120 = load i32, ptr addrspace(271) %20, align 16, !dbg !1518
  %121 = and i32 %120, 32, !dbg !1519
  %122 = icmp ne i32 %121, 0, !dbg !1520
  %123 = fcmp ogt float %77, 3.000000e+00
  %124 = and i1 %123, %122, !dbg !1521
  %125 = getelementptr inbounds nuw i8, ptr %6, i64 100
  %126 = load float, ptr %125, align 4
  %127 = fcmp olt float %126, 0xBFEA3D70A0000000
  %128 = select i1 %124, i1 %127, i1 false, !dbg !1521
  br i1 %128, label %129, label %169, !dbg !1521

129:                                              ; preds = %119
  %130 = getelementptr inbounds nuw i8, ptr %6, i64 96
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1522
  %131 = call float @BtlCharApi_GetHeight(i32 noundef %103) #9, !dbg !1523
    #dbg_value(float %131, !218, !DIExpression(), !1371)
  %132 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 52) #9, !dbg !1524
  %133 = fcmp olt float %131, 1.000000e+00, !dbg !1525
  %134 = fcmp ogt float %131, 1.000000e+02
  %135 = or i1 %133, %134, !dbg !1527
    #dbg_value(float poison, !218, !DIExpression(), !1371)
  %136 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1528
  store i32 %103, ptr %136, align 4, !dbg !1529, !DIAssignID !1530
    #dbg_assign(i32 %103, !195, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1530, ptr %136, !DIExpression(), !1371)
  %137 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1531
  store i32 1, ptr %137, align 4, !dbg !1532, !DIAssignID !1533
    #dbg_assign(i32 1, !195, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1533, ptr %137, !DIExpression(), !1371)
  %138 = load float, ptr %78, align 16, !dbg !1534
  %139 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !1535
  store float %138, ptr %139, align 4, !dbg !1536, !DIAssignID !1537
    #dbg_assign(float %138, !195, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1537, ptr %139, !DIExpression(), !1371)
  %140 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1538
  store float %138, ptr %140, align 4, !dbg !1539, !DIAssignID !1540
    #dbg_assign(float %138, !195, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1540, ptr %140, !DIExpression(), !1371)
  %141 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !1541
  %142 = load float, ptr %141, align 8, !dbg !1542
  %143 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !1543
  store float %142, ptr %143, align 4, !dbg !1544, !DIAssignID !1545
    #dbg_assign(float %142, !195, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1545, ptr %143, !DIExpression(), !1371)
  %144 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !1546
  store float %142, ptr %144, align 4, !dbg !1547, !DIAssignID !1548
    #dbg_assign(float %142, !195, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1548, ptr %144, !DIExpression(), !1371)
  %145 = getelementptr inbounds nuw i8, ptr %6, i64 108, !dbg !1549
  %146 = load float, ptr %145, align 4, !dbg !1549
  %147 = load float, ptr %130, align 16, !dbg !1550
  %148 = fmul float %138, %147, !dbg !1551
  %149 = fsub float %146, %148, !dbg !1552
  %150 = getelementptr inbounds nuw i8, ptr %6, i64 104, !dbg !1553
  %151 = load float, ptr %150, align 8, !dbg !1553
  %152 = fmul float %142, %151, !dbg !1554
  %153 = fsub float %149, %152, !dbg !1555
  %154 = load float, ptr %125, align 4, !dbg !1556
  %155 = fdiv float %153, %154, !dbg !1557
  %156 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !1558
  store float %155, ptr %156, align 4, !dbg !1559, !DIAssignID !1560
    #dbg_assign(float %155, !195, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1560, ptr %156, !DIExpression(), !1371)
  %157 = fmul float %131, 0x3FECCCCCC0000000, !dbg !1561
  %158 = select i1 %135, float 1.800000e+01, float %157, !dbg !1527
  %159 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !1562
  store float %158, ptr %159, align 4, !dbg !1563, !DIAssignID !1564
    #dbg_assign(float %158, !195, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1564, ptr %159, !DIExpression(), !1371)
  %160 = fmul float %158, 0x3FD3333320000000, !dbg !1565
  %161 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !1566
  store float %160, ptr %161, align 4, !dbg !1567, !DIAssignID !1568
    #dbg_assign(float %160, !195, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1568, ptr %161, !DIExpression(), !1371)
  %162 = fneg float %147, !dbg !1569
  %163 = fdiv float %162, %154, !dbg !1570
  %164 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !1571
  store float %163, ptr %164, align 4, !dbg !1572, !DIAssignID !1573
    #dbg_assign(float %163, !195, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1573, ptr %164, !DIExpression(), !1371)
  %165 = fneg float %151, !dbg !1574
  %166 = fdiv float %165, %154, !dbg !1575
  %167 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !1576
  store float %166, ptr %167, align 4, !dbg !1577, !DIAssignID !1578
    #dbg_assign(float %166, !195, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1578, ptr %167, !DIExpression(), !1371)
  %168 = call i32 @Port_TerrainAdd(ptr noundef nonnull %7) #9, !dbg !1579
  store i32 1, ptr %116, align 4, !dbg !1580
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1581
  br label %169, !dbg !1582

169:                                              ; preds = %101, %111, %114, %119, %129, %108, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1583
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1583
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1583
  ret void, !dbg !1584
}

; Function Attrs: noimplicitfloat
declare !dbg !1585 dso_local void @BtlObjBody_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1586 dso_local i32 @BtlCharApi_TestStageBreakB(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1589 dso_local i32 @Port_TerrainEnabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1593 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1596 dso_local i32 @Port_TerrainAdd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1599 dso_local i32 @BtlStage_GetObjType(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1600 dso_local i32 @BtlCharApi_TestStageBreakA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1601 dso_local i32 @BtlStage_DestroyObj(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_SegCb(ptr noundef readonly captures(none) %0, ptr noundef %1) #0 !dbg !1604 {
  %3 = alloca %struct.StgColTri, align 16, !DIAssignID !1648
    #dbg_assign(i1 poison, !1644, !DIExpression(), !1648, ptr %3, !DIExpression(), !1649)
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !1650
    #dbg_assign(i1 poison, !1645, !DIExpression(), !1650, ptr %4, !DIExpression(), !1649)
  %5 = alloca float, align 4, !DIAssignID !1651
    #dbg_assign(i1 poison, !1646, !DIExpression(), !1651, ptr %5, !DIExpression(), !1649)
    #dbg_value(ptr %0, !1642, !DIExpression(), !1649)
    #dbg_value(ptr %1, !1643, !DIExpression(), !1649)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1652
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1653
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1654
  %6 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !1655
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1655
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1656
  %9 = load i32, ptr %8, align 4, !dbg !1656
  %10 = tail call ptr @ColMesh_GetPoly(ptr noundef %7, i32 noundef %9) #9, !dbg !1657
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1658
    #dbg_value(ptr addrspace(271) %11, !1647, !DIExpression(), !1649)
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !1659
  %13 = and i32 %12, 134217728, !dbg !1661
  %14 = icmp eq i32 %13, 0, !dbg !1662
  br i1 %14, label %15, label %36, !dbg !1663

15:                                               ; preds = %2
  %16 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !1664
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1664
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1665
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !1666
  call void @ColMesh_GetPolyVerts(ptr noundef %17, ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull %18, ptr noundef nonnull %19) #9, !dbg !1667
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !1668
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1669
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1670
  call void @Vec4_Copy(ptr noundef nonnull %20, ptr noundef %22) #9, !dbg !1671
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1672
  %24 = call i32 @ColSeg_TestTri(ptr noundef nonnull %23, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !1674
  %25 = icmp eq i32 %24, 0, !dbg !1675
  br i1 %25, label %36, label %26, !dbg !1676

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !1677
  %28 = load float, ptr %27, align 16, !dbg !1677
  %29 = load float, ptr %5, align 4, !dbg !1680
  %30 = fcmp ogt float %28, %29, !dbg !1681
  br i1 %30, label %31, label %36, !dbg !1682

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1683
  %p32fix.5 = addrspacecast ptr addrspace(271) %11 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %32, ptr noundef align 16 dereferenceable(32) %p32fix.5, i64 32, i1 false), !dbg !1685
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1686
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef nonnull %4) #9, !dbg !1687
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !1688
  store i32 1, ptr %34, align 8, !dbg !1689
  %35 = load float, ptr %5, align 4, !dbg !1690
  store float %35, ptr %27, align 16, !dbg !1691
  br label %36, !dbg !1692

36:                                               ; preds = %15, %26, %2, %31
  %37 = phi i32 [ 0, %2 ], [ 1, %31 ], [ 0, %26 ], [ 0, %15 ], !dbg !1649
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1693
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1693
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1693
  ret i32 %37, !dbg !1694
}

; Function Attrs: noimplicitfloat
declare !dbg !1695 dso_local i32 @ColSeg_TestTri(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_CollectCb(ptr noundef readonly captures(none) %0, ptr noundef %1) #0 !dbg !1699 {
  %3 = alloca %struct.StgColTri, align 16, !DIAssignID !1706
    #dbg_assign(i1 poison, !1703, !DIExpression(), !1706, ptr %3, !DIExpression(), !1707)
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !1708
    #dbg_assign(i1 poison, !1704, !DIExpression(), !1708, ptr %4, !DIExpression(), !1707)
    #dbg_value(ptr %0, !1701, !DIExpression(), !1707)
    #dbg_value(ptr %1, !1702, !DIExpression(), !1707)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1709
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1710
  %5 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !1711
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1711
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1712
  %8 = load i32, ptr %7, align 4, !dbg !1712
  %9 = tail call ptr @ColMesh_GetPoly(ptr noundef %6, i32 noundef %8) #9, !dbg !1713
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1714
    #dbg_value(ptr addrspace(271) %10, !1705, !DIExpression(), !1707)
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !1715
  %12 = and i32 %11, 134217728, !dbg !1717
  %13 = icmp eq i32 %12, 0, !dbg !1718
  br i1 %13, label %14, label %39, !dbg !1719

14:                                               ; preds = %2
  %15 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !1720
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1720
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1721
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !1722
  call void @ColMesh_GetPolyVerts(ptr noundef %16, ptr noundef %9, ptr noundef nonnull %3, ptr noundef nonnull %17, ptr noundef nonnull %18) #9, !dbg !1723
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !1724
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1725
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1726
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef %21) #9, !dbg !1727
  %22 = call i32 @ColSphere_TestTri(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %3) #9, !dbg !1728
  %23 = icmp eq i32 %22, 0, !dbg !1730
  br i1 %23, label %39, label %24, !dbg !1731

24:                                               ; preds = %14
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !1732
  %26 = load ptr addrspace(271), ptr %25, align 16, !dbg !1732
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !1735
  br i1 %27, label %37, label %28, !dbg !1736

28:                                               ; preds = %24
  %29 = load i32, ptr addrspace(271) %26, align 16, !dbg !1737
  %30 = icmp ult i32 %29, 64, !dbg !1740
  br i1 %30, label %31, label %37, !dbg !1741

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw %struct.StgColTri, ptr addrspace(271) %26, i32 %29, !dbg !1742
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !1744
  %p32fix.6 = addrspacecast ptr addrspace(271) %33 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.6, ptr noundef nonnull align 16 dereferenceable(64) %3, i64 64, i1 false), !dbg !1745
  %34 = load ptr addrspace(271), ptr %25, align 16, !dbg !1746
  %35 = load i32, ptr addrspace(271) %34, align 16, !dbg !1747
  %36 = add i32 %35, 1, !dbg !1748
  store i32 %36, ptr addrspace(271) %34, align 16, !dbg !1749
  br label %37, !dbg !1750

37:                                               ; preds = %28, %31, %24
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !1751
  store i32 1, ptr %38, align 8, !dbg !1752
  br label %39, !dbg !1753

39:                                               ; preds = %14, %2, %37
  %40 = phi i32 [ 0, %2 ], [ 1, %37 ], [ 0, %14 ], !dbg !1707
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1754
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1754
  ret i32 %40, !dbg !1755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_InitSegCtx(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1756 {
    #dbg_value(ptr %0, !1760, !DIExpression(), !1763)
    #dbg_value(ptr %1, !1761, !DIExpression(), !1763)
  %3 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 208) #9, !dbg !1764
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1765
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %4, ptr noundef nonnull align 16 dereferenceable(32) %1, i64 32, i1 false), !dbg !1766
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1767
  tail call void @ColBounds_OfSeg(ptr noundef nonnull %5, ptr noundef nonnull %1) #9, !dbg !1768
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1769
  %7 = tail call float @Vec3_Dist(ptr noundef nonnull %1, ptr noundef nonnull %6) #9, !dbg !1770
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1771
  store float %7, ptr %8, align 16, !dbg !1772
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1773
  tail call void @ColRay_FromSeg(ptr noundef nonnull %9, ptr noundef nonnull %1) #9, !dbg !1774
  %10 = load float, ptr @gStgColFar, align 4, !dbg !1775
    #dbg_value(float %10, !1762, !DIExpression(), !1763)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1776
  store i32 -1, ptr %11, align 4, !dbg !1777
  store float %10, ptr %8, align 16, !dbg !1778
  ret void, !dbg !1779
}

; Function Attrs: noimplicitfloat
declare !dbg !1780 dso_local void @ColBounds_OfSeg(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1783 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1784 dso_local void @ColRay_FromSeg(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_InitSphereCtx(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1788 {
    #dbg_value(ptr %0, !1793, !DIExpression(), !1796)
    #dbg_value(ptr %1, !1794, !DIExpression(), !1796)
    #dbg_value(ptr %2, !1795, !DIExpression(), !1796)
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 208) #9, !dbg !1797
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %0, ptr noundef nonnull align 16 dereferenceable(32) %1, i64 32, i1 false), !dbg !1798
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1799
  tail call void @ColBounds_OfSphere(ptr noundef nonnull %5, ptr noundef nonnull %1) #9, !dbg !1800
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1801
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1802
  store ptr addrspace(271) %6, ptr %7, align 16, !dbg !1803
  %8 = icmp eq ptr %2, null, !dbg !1804
  br i1 %8, label %10, label %9, !dbg !1806

9:                                                ; preds = %3
  store i32 0, ptr %2, align 16, !dbg !1807
  br label %10, !dbg !1809

10:                                               ; preds = %9, %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1810
  store i32 -1, ptr %11, align 4, !dbg !1811
  ret void, !dbg !1812
}

; Function Attrs: noimplicitfloat
declare !dbg !1813 dso_local void @ColBounds_OfSphere(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_GetZoneBox(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1816 {
  %3 = alloca %struct.StgColVec, align 16, !DIAssignID !1825
    #dbg_assign(i1 poison, !1823, !DIExpression(), !1825, ptr %3, !DIExpression(), !1826)
  %4 = alloca %struct.StgColVec, align 16, !DIAssignID !1827
    #dbg_assign(i1 poison, !1824, !DIExpression(), !1827, ptr %4, !DIExpression(), !1826)
    #dbg_value(ptr %0, !1820, !DIExpression(), !1826)
    #dbg_value(i32 %1, !1821, !DIExpression(), !1826)
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1828
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !1829
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1830
    #dbg_value(ptr addrspace(271) %7, !1822, !DIExpression(), !1826)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1831
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.lo, i64 16, i1 false), !dbg !1832, !DIAssignID !1833
    #dbg_assign(i1 poison, !1823, !DIExpression(), !1833, ptr %3, !DIExpression(), !1826)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1834
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.hi, i64 16, i1 false), !dbg !1835, !DIAssignID !1836
    #dbg_assign(i1 poison, !1824, !DIExpression(), !1836, ptr %4, !DIExpression(), !1826)
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #9, !dbg !1837
  %8 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %7, i32 %1, !dbg !1838
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !1839
  %10 = load float, ptr addrspace(271) %9, align 16, !dbg !1840
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1841
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !1842
  %13 = fsub float %10, %12, !dbg !1843
  store float %13, ptr %3, align 16, !dbg !1844, !DIAssignID !1845
    #dbg_assign(float %13, !1823, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1845, ptr %3, !DIExpression(), !1826)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !1846
  %15 = load float, ptr addrspace(271) %14, align 8, !dbg !1846
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !1847
  %17 = load float, ptr addrspace(271) %16, align 8, !dbg !1847
  %18 = fsub float %15, %17, !dbg !1848
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1849
  store float %18, ptr %19, align 8, !dbg !1850, !DIAssignID !1851
    #dbg_assign(float %18, !1823, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1851, ptr %19, !DIExpression(), !1826)
  %20 = fadd float %10, %12, !dbg !1852
  store float %20, ptr %4, align 16, !dbg !1853, !DIAssignID !1854
    #dbg_assign(float %20, !1824, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1854, ptr %4, !DIExpression(), !1826)
  %21 = fadd float %15, %17, !dbg !1855
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1856
  store float %21, ptr %22, align 8, !dbg !1857, !DIAssignID !1858
    #dbg_assign(float %21, !1824, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1858, ptr %22, !DIExpression(), !1826)
  call void @ColBox_AddPointKeepW(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !1859
  call void @ColBox_AddPointKeepW(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !1860
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1861
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1861
  ret void, !dbg !1862
}

; Function Attrs: noimplicitfloat
declare !dbg !1863 dso_local void @StgAabb_SetEmpty(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1866 dso_local void @ColBox_AddPointKeepW(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_ClipSegToZone(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6) local_unnamed_addr #0 !dbg !1869 {
  %8 = alloca %struct.StgColRay, align 16, !DIAssignID !1881
    #dbg_assign(i1 poison, !1880, !DIExpression(), !1881, ptr %8, !DIExpression(), !1882)
    #dbg_value(ptr %0, !1873, !DIExpression(), !1882)
    #dbg_value(i32 %1, !1874, !DIExpression(), !1882)
    #dbg_value(i32 %2, !1875, !DIExpression(), !1882)
    #dbg_value(i32 %3, !1876, !DIExpression(), !1882)
    #dbg_value(ptr %4, !1877, !DIExpression(), !1882)
    #dbg_value(ptr %5, !1878, !DIExpression(), !1882)
    #dbg_value(ptr %6, !1879, !DIExpression(), !1882)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1883
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #9, !dbg !1884
  %9 = icmp eq i32 %2, %3, !dbg !1885
  br i1 %9, label %10, label %12, !dbg !1887

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !1888
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %0, ptr noundef nonnull align 16 dereferenceable(24) %11, i64 24, i1 false), !dbg !1890
  br label %33, !dbg !1891

12:                                               ; preds = %7
  %13 = icmp eq i32 %1, %2, !dbg !1892
  br i1 %13, label %14, label %22, !dbg !1894

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !1895
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %15) #9, !dbg !1897
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !1898
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %8, ptr noundef nonnull align 16 dereferenceable(32) %16, i64 32, i1 false), !dbg !1899, !DIAssignID !1900
    #dbg_assign(i1 poison, !1880, !DIExpression(), !1900, ptr %8, !DIExpression(), !1882)
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !1901
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %17) #9, !dbg !1902
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !1903
  call void @Vec3_Scale(ptr noundef nonnull %18, ptr noundef nonnull %18, float noundef -1.000000e+00) #9, !dbg !1904
  %19 = call i32 @ColBox_ClipRay(ptr noundef %5, ptr noundef nonnull %8, ptr noundef %6) #9, !dbg !1905
  %20 = icmp eq i32 %19, 0, !dbg !1907
  br i1 %20, label %33, label %21, !dbg !1908

21:                                               ; preds = %14
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef %6) #9, !dbg !1909
  br label %33, !dbg !1911

22:                                               ; preds = %12
  %23 = icmp eq i32 %1, %3, !dbg !1912
  br i1 %23, label %24, label %26, !dbg !1914

24:                                               ; preds = %22
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !1915
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %25) #9, !dbg !1917
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef %6) #9, !dbg !1918
  br label %33, !dbg !1919

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !1920
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %8, ptr noundef nonnull align 16 dereferenceable(32) %27, i64 32, i1 false), !dbg !1922, !DIAssignID !1923
    #dbg_assign(i1 poison, !1880, !DIExpression(), !1923, ptr %8, !DIExpression(), !1882)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !1924
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %28) #9, !dbg !1925
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !1926
  call void @Vec3_Scale(ptr noundef nonnull %29, ptr noundef nonnull %29, float noundef -1.000000e+00) #9, !dbg !1927
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef %6) #9, !dbg !1928
  %30 = call i32 @ColBox_ClipRay(ptr noundef %5, ptr noundef nonnull %8, ptr noundef %6) #9, !dbg !1929
  %31 = icmp eq i32 %30, 0, !dbg !1931
  br i1 %31, label %33, label %32, !dbg !1932

32:                                               ; preds = %26
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef %6) #9, !dbg !1933
  br label %33, !dbg !1935

33:                                               ; preds = %21, %14, %26, %32, %24, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1936
  ret void, !dbg !1937
}

; Function Attrs: noimplicitfloat
declare !dbg !1938 dso_local void @ColBox_AddPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1939 dso_local i32 @ColBox_ClipRay(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_TraceZone(i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !1942 {
  %5 = alloca %struct.StgColVec, align 16, !DIAssignID !1959
    #dbg_assign(i1 poison, !1823, !DIExpression(), !1959, ptr %5, !DIExpression(), !1960)
  %6 = alloca %struct.StgColVec, align 16, !DIAssignID !1968
  %7 = alloca %struct.StgColVec, align 16, !DIAssignID !1969
    #dbg_assign(i1 poison, !1823, !DIExpression(), !1969, ptr %7, !DIExpression(), !1970)
  %8 = alloca %struct.StgColVec, align 16, !DIAssignID !1972
  %9 = alloca %struct.StgColResult, align 8, !DIAssignID !1973
    #dbg_assign(i1 poison, !1950, !DIExpression(), !1973, ptr %9, !DIExpression(), !1974)
  %10 = alloca %struct.StgColBox, align 4, !DIAssignID !1975
    #dbg_assign(i1 poison, !1951, !DIExpression(), !1975, ptr %10, !DIExpression(), !1974)
  %11 = alloca %struct.StgColBox, align 4, !DIAssignID !1976
    #dbg_assign(i1 poison, !1952, !DIExpression(), !1976, ptr %11, !DIExpression(), !1974)
  %12 = alloca %struct.StgColVec, align 16, !DIAssignID !1977
    #dbg_assign(i1 poison, !1953, !DIExpression(), !1977, ptr %12, !DIExpression(), !1974)
    #dbg_value(i32 %0, !1946, !DIExpression(), !1974)
    #dbg_value(i32 %1, !1947, !DIExpression(), !1974)
    #dbg_value(i32 %2, !1948, !DIExpression(), !1974)
    #dbg_value(ptr %3, !1949, !DIExpression(), !1974)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1978
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1979
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1980
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1981
  %13 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1982
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !1983
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1984
    #dbg_value(ptr addrspace(271) %15, !1954, !DIExpression(), !1974)
  %16 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %15, i32 %0, !dbg !1985
  %17 = load i32, ptr addrspace(271) %16, align 16, !dbg !1987
  %18 = and i32 %17, 1, !dbg !1988
  %19 = icmp eq i32 %18, 0, !dbg !1989
  br i1 %19, label %20, label %130, !dbg !1990

20:                                               ; preds = %4
  %21 = or disjoint i32 %17, 1, !dbg !1991
  store i32 %21, ptr addrspace(271) %16, align 16, !dbg !1992
  %22 = icmp eq i32 %2, %0, !dbg !1993
    #dbg_value(i1 %22, !1955, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1974)
  %23 = load i32, ptr @gStgColZoneVisits, align 4, !dbg !1994
  %24 = add nsw i32 %23, 1, !dbg !1995
  store i32 %24, ptr @gStgColZoneVisits, align 4, !dbg !1996
    #dbg_assign(i1 poison, !1824, !DIExpression(), !1972, ptr %8, !DIExpression(), !1970)
    #dbg_value(ptr %10, !1820, !DIExpression(), !1970)
    #dbg_value(i32 %0, !1821, !DIExpression(), !1970)
  %25 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1997
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 60, !dbg !1998
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1999
    #dbg_value(ptr addrspace(271) %27, !1822, !DIExpression(), !1970)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2000
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.lo, i64 16, i1 false), !dbg !2001, !DIAssignID !2002
    #dbg_assign(i1 poison, !1823, !DIExpression(), !2002, ptr %7, !DIExpression(), !1970)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2003
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.hi, i64 16, i1 false), !dbg !2004, !DIAssignID !2005
    #dbg_assign(i1 poison, !1824, !DIExpression(), !2005, ptr %8, !DIExpression(), !1970)
  call void @StgAabb_SetEmpty(ptr noundef nonnull %10) #9, !dbg !2006
  %28 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %27, i32 %0, !dbg !2007
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 32, !dbg !2008
  %30 = load float, ptr addrspace(271) %29, align 16, !dbg !2009
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 48, !dbg !2010
  %32 = load float, ptr addrspace(271) %31, align 16, !dbg !2011
  %33 = fsub float %30, %32, !dbg !2012
  store float %33, ptr %7, align 16, !dbg !2013, !DIAssignID !2014
    #dbg_assign(float %33, !1823, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2014, ptr %7, !DIExpression(), !1970)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 40, !dbg !2015
  %35 = load float, ptr addrspace(271) %34, align 8, !dbg !2015
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 56, !dbg !2016
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !2016
  %38 = fsub float %35, %37, !dbg !2017
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2018
  store float %38, ptr %39, align 8, !dbg !2019, !DIAssignID !2020
    #dbg_assign(float %38, !1823, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2020, ptr %39, !DIExpression(), !1970)
  %40 = fadd float %30, %32, !dbg !2021
  store float %40, ptr %8, align 16, !dbg !2022, !DIAssignID !2023
    #dbg_assign(float %40, !1824, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2023, ptr %8, !DIExpression(), !1970)
  %41 = fadd float %35, %37, !dbg !2024
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2025
  store float %41, ptr %42, align 8, !dbg !2026, !DIAssignID !2027
    #dbg_assign(float %41, !1824, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2027, ptr %42, !DIExpression(), !1970)
  call void @ColBox_AddPointKeepW(ptr noundef nonnull %10, ptr noundef nonnull %7) #9, !dbg !2028
  call void @ColBox_AddPointKeepW(ptr noundef nonnull %10, ptr noundef nonnull %8) #9, !dbg !2029
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2030
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2030
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !2031
  %44 = call i32 @ColBox_Overlaps(ptr noundef nonnull %10, ptr noundef nonnull %43) #9, !dbg !2033
  %45 = icmp eq i32 %44, 0, !dbg !2034
  br i1 %45, label %130, label %46, !dbg !2035

46:                                               ; preds = %20
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 96, !dbg !2036
  %48 = call i32 @ColBox_ClipRay(ptr noundef nonnull %10, ptr noundef nonnull %47, ptr noundef nonnull %12) #9, !dbg !2038
  %49 = icmp eq i32 %48, 0, !dbg !2039
  br i1 %49, label %130, label %50, !dbg !2040

50:                                               ; preds = %46
  call void @StgCol_ClipSegToZone(ptr noundef nonnull %11, i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %3, ptr noundef nonnull %10, ptr noundef nonnull %12) #11, !dbg !2041
  store i32 0, ptr @gStgColMode, align 4, !dbg !2042
  %51 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2044
  %52 = call i32 @StgCol_QueryZone(ptr noundef nonnull %9, ptr noundef %51, ptr noundef nonnull %11, ptr noundef nonnull %3, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_SegCb to ptr addrspace(271))) #11, !dbg !2045
  %53 = icmp eq i32 %52, 0, !dbg !2046
  br i1 %53, label %90, label %54, !dbg !2047

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !2048
  %56 = load i64, ptr %55, align 8, !dbg !2048
    #dbg_value(i64 %56, !433, !DIExpression(), !2050)
    #dbg_value(i32 0, !434, !DIExpression(), !2050)
  br label %57, !dbg !2052

57:                                               ; preds = %74, %54
  %58 = phi i64 [ 0, %54 ], [ %75, %74 ]
    #dbg_value(i64 poison, !434, !DIExpression(), !2050)
  %59 = shl nuw i64 1, %58, !dbg !2053
  %60 = and i64 %59, %56, !dbg !2053
  %61 = icmp eq i64 %60, 0, !dbg !2053
  br i1 %61, label %62, label %83, !dbg !2054

62:                                               ; preds = %57
    #dbg_value(i64 poison, !434, !DIExpression(), !2050)
  %63 = shl nuw i64 2, %58, !dbg !2055
  %64 = and i64 %63, %56, !dbg !2055
  %65 = icmp eq i64 %64, 0, !dbg !2055
  br i1 %65, label %66, label %81, !dbg !2056

66:                                               ; preds = %62
    #dbg_value(i64 poison, !434, !DIExpression(), !2050)
  %67 = shl nuw i64 4, %58, !dbg !2057
  %68 = and i64 %67, %56, !dbg !2057
  %69 = icmp eq i64 %68, 0, !dbg !2057
  br i1 %69, label %70, label %79, !dbg !2058

70:                                               ; preds = %66
    #dbg_value(i64 poison, !434, !DIExpression(), !2050)
  %71 = shl nuw i64 8, %58, !dbg !2059
  %72 = and i64 %71, %56, !dbg !2059
  %73 = icmp eq i64 %72, 0, !dbg !2059
  br i1 %73, label %74, label %77, !dbg !2060

74:                                               ; preds = %70
  %75 = add nuw nsw i64 %58, 4, !dbg !2061
    #dbg_value(i64 %75, !434, !DIExpression(), !2050)
  %76 = icmp eq i64 %75, 64, !dbg !2062
  br i1 %76, label %130, label %57, !dbg !2063, !llvm.loop !2064

77:                                               ; preds = %70
  %78 = or disjoint i64 %58, 3
  br label %83

79:                                               ; preds = %66
  %80 = or disjoint i64 %58, 2
  br label %83

81:                                               ; preds = %62
  %82 = or disjoint i64 %58, 1
  br label %83

83:                                               ; preds = %57, %81, %79, %77
  %84 = phi i64 [ %82, %81 ], [ %80, %79 ], [ %78, %77 ], [ %58, %57 ]
  %85 = trunc nuw nsw i64 %84 to i32
    #dbg_value(i32 %85, !1956, !DIExpression(), !1974)
  %86 = call i32 @BtlStage_IsObjBroken(i32 noundef %85) #9, !dbg !2067
  %87 = icmp eq i32 %86, 0, !dbg !2071
  br i1 %87, label %88, label %130, !dbg !2072

88:                                               ; preds = %83
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 196, !dbg !2073
  store i32 %85, ptr %89, align 4, !dbg !2075
  br label %130, !dbg !2076

90:                                               ; preds = %50
  %91 = load i32, ptr @gStgColZoneMisses, align 4, !dbg !2077
  %92 = add nsw i32 %91, 1, !dbg !2078
  store i32 %92, ptr @gStgColZoneMisses, align 4, !dbg !2079
  br i1 %22, label %130, label %93, !dbg !2080

93:                                               ; preds = %90
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !2081
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2082
    #dbg_value(ptr addrspace(271) %95, !1957, !DIExpression(), !1974)
    #dbg_value(i32 0, !1958, !DIExpression(), !1974)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8
  %97 = load i32, ptr addrspace(271) %96, align 8, !dbg !2083
  %98 = icmp sgt i32 %97, 0, !dbg !2084
  br i1 %98, label %99, label %130, !dbg !2085

99:                                               ; preds = %93
  %100 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %101 = getelementptr inbounds nuw i8, ptr %6, i64 8
  br label %102, !dbg !2085

102:                                              ; preds = %99, %126
  %103 = phi i32 [ 0, %99 ], [ %127, %126 ]
    #dbg_value(i32 %103, !1958, !DIExpression(), !1974)
  %104 = getelementptr inbounds nuw i32, ptr addrspace(271) %95, i32 %103, !dbg !2086
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !2086
    #dbg_assign(i1 poison, !1824, !DIExpression(), !1968, ptr %6, !DIExpression(), !1960)
    #dbg_value(ptr %10, !1820, !DIExpression(), !1960)
    #dbg_value(i32 %105, !1821, !DIExpression(), !1960)
  %106 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2087
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 60, !dbg !2088
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !2089
    #dbg_value(ptr addrspace(271) %108, !1822, !DIExpression(), !1960)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2090
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.lo, i64 16, i1 false), !dbg !2091, !DIAssignID !2092
    #dbg_assign(i1 poison, !1823, !DIExpression(), !2092, ptr %5, !DIExpression(), !1960)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2093
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @__const.StgCol_GetZoneBox.hi, i64 16, i1 false), !dbg !2094, !DIAssignID !2095
    #dbg_assign(i1 poison, !1824, !DIExpression(), !2095, ptr %6, !DIExpression(), !1960)
  call void @StgAabb_SetEmpty(ptr noundef nonnull %10) #9, !dbg !2096
  %109 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %108, i32 %105, !dbg !2097
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 32, !dbg !2098
  %111 = load float, ptr addrspace(271) %110, align 16, !dbg !2099
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 48, !dbg !2100
  %113 = load float, ptr addrspace(271) %112, align 16, !dbg !2101
  %114 = fsub float %111, %113, !dbg !2102
  store float %114, ptr %5, align 16, !dbg !2103, !DIAssignID !2104
    #dbg_assign(float %114, !1823, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2104, ptr %5, !DIExpression(), !1960)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 40, !dbg !2105
  %116 = load float, ptr addrspace(271) %115, align 8, !dbg !2105
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 56, !dbg !2106
  %118 = load float, ptr addrspace(271) %117, align 8, !dbg !2106
  %119 = fsub float %116, %118, !dbg !2107
  store float %119, ptr %100, align 8, !dbg !2108, !DIAssignID !2109
    #dbg_assign(float %119, !1823, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2109, ptr %100, !DIExpression(), !1960)
  %120 = fadd float %111, %113, !dbg !2110
  store float %120, ptr %6, align 16, !dbg !2111, !DIAssignID !2112
    #dbg_assign(float %120, !1824, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2112, ptr %6, !DIExpression(), !1960)
  %121 = fadd float %116, %118, !dbg !2113
  store float %121, ptr %101, align 8, !dbg !2114, !DIAssignID !2115
    #dbg_assign(float %121, !1824, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2115, ptr %101, !DIExpression(), !1960)
  call void @ColBox_AddPointKeepW(ptr noundef nonnull %10, ptr noundef nonnull %5) #9, !dbg !2116
  call void @ColBox_AddPointKeepW(ptr noundef nonnull %10, ptr noundef nonnull %6) #9, !dbg !2117
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2118
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2118
  %122 = call i32 @ColBox_ContainsPoint(ptr noundef nonnull %10, ptr noundef nonnull %12) #9, !dbg !2119
  %123 = icmp eq i32 %122, 0, !dbg !2121
  br i1 %123, label %126, label %124, !dbg !2122

124:                                              ; preds = %102
  %125 = load i32, ptr addrspace(271) %104, align 4, !dbg !2123
  call void @StgCol_TraceZone(i32 noundef %125, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %3) #11, !dbg !2125
  br label %126, !dbg !2126

126:                                              ; preds = %102, %124
  %127 = add nuw nsw i32 %103, 1, !dbg !2127
    #dbg_value(i32 %127, !1958, !DIExpression(), !1974)
  %128 = load i32, ptr addrspace(271) %96, align 8, !dbg !2083
  %129 = icmp slt i32 %127, %128, !dbg !2128
  br i1 %129, label %102, label %130, !dbg !2129, !llvm.loop !2130

130:                                              ; preds = %74, %126, %93, %83, %88, %90, %46, %20, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !2133
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !2133
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2133
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2133
  ret void, !dbg !2134
}

; Function Attrs: noimplicitfloat
declare !dbg !2135 dso_local i32 @ColBox_Overlaps(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2138 dso_local i32 @BtlStage_IsObjBroken(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2139 dso_local i32 @ColBox_ContainsPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgCol_CollectZone(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2142 {
  %3 = alloca %struct.StgColResult, align 8, !DIAssignID !2151
    #dbg_assign(i1 poison, !2148, !DIExpression(), !2151, ptr %3, !DIExpression(), !2152)
    #dbg_value(i32 %0, !2146, !DIExpression(), !2152)
    #dbg_value(ptr %1, !2147, !DIExpression(), !2152)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2153
  %4 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2154
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !2155
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2156
    #dbg_value(ptr addrspace(271) %6, !2149, !DIExpression(), !2152)
  store i32 0, ptr @gStgColMode, align 4, !dbg !2157
  %7 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %6, i32 %0, !dbg !2159
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2161
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2162
  %10 = call i32 @StgCol_QueryZone(ptr noundef nonnull %3, ptr noundef %8, ptr noundef nonnull %9, ptr noundef %1, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_CollectCb to ptr addrspace(271))) #11, !dbg !2163
  %11 = icmp eq i32 %10, 0, !dbg !2164
  br i1 %11, label %48, label %12, !dbg !2165

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2166
  %14 = load i64, ptr %13, align 8, !dbg !2166
    #dbg_value(i64 %14, !433, !DIExpression(), !2167)
    #dbg_value(i32 0, !434, !DIExpression(), !2167)
  br label %15, !dbg !2169

15:                                               ; preds = %32, %12
  %16 = phi i64 [ 0, %12 ], [ %33, %32 ]
    #dbg_value(i64 poison, !434, !DIExpression(), !2167)
  %17 = shl nuw i64 1, %16, !dbg !2170
  %18 = and i64 %17, %14, !dbg !2170
  %19 = icmp eq i64 %18, 0, !dbg !2170
  br i1 %19, label %20, label %41, !dbg !2171

20:                                               ; preds = %15
    #dbg_value(i64 poison, !434, !DIExpression(), !2167)
  %21 = shl nuw i64 2, %16, !dbg !2172
  %22 = and i64 %21, %14, !dbg !2172
  %23 = icmp eq i64 %22, 0, !dbg !2172
  br i1 %23, label %24, label %39, !dbg !2173

24:                                               ; preds = %20
    #dbg_value(i64 poison, !434, !DIExpression(), !2167)
  %25 = shl nuw i64 4, %16, !dbg !2174
  %26 = and i64 %25, %14, !dbg !2174
  %27 = icmp eq i64 %26, 0, !dbg !2174
  br i1 %27, label %28, label %37, !dbg !2175

28:                                               ; preds = %24
    #dbg_value(i64 poison, !434, !DIExpression(), !2167)
  %29 = shl nuw i64 8, %16, !dbg !2176
  %30 = and i64 %29, %14, !dbg !2176
  %31 = icmp eq i64 %30, 0, !dbg !2176
  br i1 %31, label %32, label %35, !dbg !2177

32:                                               ; preds = %28
  %33 = add nuw nsw i64 %16, 4, !dbg !2178
    #dbg_value(i64 %33, !434, !DIExpression(), !2167)
  %34 = icmp eq i64 %33, 64, !dbg !2179
  br i1 %34, label %48, label %15, !dbg !2180, !llvm.loop !2181

35:                                               ; preds = %28
  %36 = or disjoint i64 %16, 3
  br label %41

37:                                               ; preds = %24
  %38 = or disjoint i64 %16, 2
  br label %41

39:                                               ; preds = %20
  %40 = or disjoint i64 %16, 1
  br label %41

41:                                               ; preds = %15, %39, %37, %35
  %42 = phi i64 [ %40, %39 ], [ %38, %37 ], [ %36, %35 ], [ %16, %15 ]
  %43 = trunc nuw nsw i64 %42 to i32
    #dbg_value(i32 %43, !2150, !DIExpression(), !2152)
  %44 = call i32 @BtlStage_IsObjBroken(i32 noundef %43) #9, !dbg !2184
  %45 = icmp eq i32 %44, 0, !dbg !2188
  br i1 %45, label %46, label %48, !dbg !2189

46:                                               ; preds = %41
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !2190
  store i32 %43, ptr %47, align 4, !dbg !2192
  br label %48, !dbg !2193

48:                                               ; preds = %32, %46, %41, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2194
  ret void, !dbg !2195
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_TraceSegment(ptr noundef %0) local_unnamed_addr #0 !dbg !2196 {
    #dbg_value(ptr %0, !2200, !DIExpression(), !2203)
  %2 = tail call i32 @BtlStage_IsReady() #9, !dbg !2204
  %3 = icmp eq i32 %2, 0, !dbg !2206
  br i1 %3, label %17, label %4, !dbg !2207

4:                                                ; preds = %1
  %5 = tail call ptr @memset(ptr noundef nonnull @gStgColHit, i32 noundef 0, i32 noundef 80) #9, !dbg !2208
  tail call void @BtlStage_ClearZoneMarks() #9, !dbg !2209
  %6 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %0) #9, !dbg !2210
    #dbg_value(i32 %6, !2201, !DIExpression(), !2203)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2211
  %8 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %7) #9, !dbg !2212
    #dbg_value(i32 %8, !2202, !DIExpression(), !2203)
    #dbg_value(ptr @gStgColCtx, !1760, !DIExpression(), !2213)
    #dbg_value(ptr %0, !1761, !DIExpression(), !2213)
  %9 = tail call ptr @memset(ptr noundef nonnull @gStgColCtx, i32 noundef 0, i32 noundef 208) #9, !dbg !2215
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 32), ptr noundef nonnull align 16 dereferenceable(32) %0, i64 32, i1 false), !dbg !2216
  tail call void @ColBounds_OfSeg(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 64), ptr noundef nonnull %0) #9, !dbg !2217
  %10 = tail call float @Vec3_Dist(ptr noundef nonnull %0, ptr noundef nonnull %7) #9, !dbg !2218
  store float %10, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 128), align 16, !dbg !2219
  tail call void @ColRay_FromSeg(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 96), ptr noundef nonnull %0) #9, !dbg !2220
  %11 = load float, ptr @gStgColFar, align 4, !dbg !2221
    #dbg_value(float %11, !1762, !DIExpression(), !2213)
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 196), align 4, !dbg !2222
  store float %11, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 128), align 16, !dbg !2223
  store i32 0, ptr @gStgColZoneMisses, align 4, !dbg !2224
  store i32 0, ptr @gStgColZoneVisits, align 4, !dbg !2225
  tail call void @StgCol_TraceZone(i32 noundef %6, i32 noundef %6, i32 noundef %8, ptr noundef nonnull @gStgColCtx) #11, !dbg !2226
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 200), align 8, !dbg !2227
  %13 = icmp eq i32 %12, 0, !dbg !2229
  br i1 %13, label %17, label %14, !dbg !2230

14:                                               ; preds = %4
  store i32 1, ptr @gStgColHit, align 16, !dbg !2231
  tail call void @Vec4_Copy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColHit, i64 16), ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 144)) #9, !dbg !2233
  %15 = tail call ptr @memcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColHit, i64 32), ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 160), i32 noundef 32) #9, !dbg !2234
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 196), align 4, !dbg !2235
  store i32 %16, ptr getelementptr inbounds nuw (i8, ptr @gStgColHit, i64 64), align 16, !dbg !2236
  br label %17, !dbg !2237

17:                                               ; preds = %4, %1, %14
  %18 = phi i32 [ 1, %14 ], [ 0, %1 ], [ 0, %4 ], !dbg !2203
  ret i32 %18, !dbg !2238
}

; Function Attrs: noimplicitfloat
declare !dbg !2239 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2242 dso_local void @BtlStage_ClearZoneMarks() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2243 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_GetHitPos(ptr noundef %0) local_unnamed_addr #0 !dbg !2248 {
    #dbg_value(ptr %0, !2252, !DIExpression(), !2253)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 200), align 8, !dbg !2254
  %3 = icmp eq i32 %2, 0, !dbg !2256
  br i1 %3, label %5, label %4, !dbg !2257

4:                                                ; preds = %1
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 144)) #9, !dbg !2258
  br label %5, !dbg !2260

5:                                                ; preds = %1, %4
  %6 = phi i32 [ 1, %4 ], [ 0, %1 ], !dbg !2253
  ret i32 %6, !dbg !2261
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @StgCol_GetHit() local_unnamed_addr #6 !dbg !2262 {
  ret ptr @gStgColHit, !dbg !2273
}

; Function Attrs: noimplicitfloat
declare !dbg !2274 dso_local i32 @BtlStage_DamageObj(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @Port_Case06SphereObjectMask(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2277 {
  %2 = alloca %struct.StgColCtx, align 16, !DIAssignID !2295
    #dbg_assign(i1 poison, !2284, !DIExpression(), !2295, ptr %2, !DIExpression(), !2296)
  %3 = alloca %struct.StgColResult, align 8, !DIAssignID !2297
    #dbg_assign(i1 poison, !2285, !DIExpression(), !2297, ptr %3, !DIExpression(), !2296)
  %4 = alloca %struct.StgColSphere, align 16, !DIAssignID !2298
    #dbg_assign(i1 poison, !2286, !DIExpression(), !2298, ptr %4, !DIExpression(), !2296)
    #dbg_value(ptr %0, !2283, !DIExpression(), !2296)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2299
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2300
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2301
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %4, ptr noundef nonnull align 16 dereferenceable(32) %0, i64 32, i1 false), !dbg !2302, !DIAssignID !2303
    #dbg_assign(i1 poison, !2286, !DIExpression(), !2303, ptr %4, !DIExpression(), !2296)
    #dbg_value(i64 0, !2287, !DIExpression(), !2296)
  %5 = load i32, ptr @gStgColMode, align 4, !dbg !2304
    #dbg_value(i32 %5, !2290, !DIExpression(), !2296)
  %6 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !2305
    #dbg_value(ptr addrspace(271) %6, !2291, !DIExpression(), !2296)
  %7 = tail call i32 @BtlStage_IsReady() #9, !dbg !2306
  %8 = icmp eq i32 %7, 0, !dbg !2308
  br i1 %8, label %71, label %9, !dbg !2309

9:                                                ; preds = %1
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2310
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !2311
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2312
    #dbg_value(i32 %12, !2289, !DIExpression(), !2296)
    #dbg_value(ptr %2, !1793, !DIExpression(), !2313)
    #dbg_value(ptr %4, !1794, !DIExpression(), !2313)
    #dbg_value(ptr null, !1795, !DIExpression(), !2313)
  %13 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 208) #9, !dbg !2315
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %2, ptr noundef nonnull align 16 dereferenceable(32) %4, i64 32, i1 false), !dbg !2316, !DIAssignID !2317
    #dbg_assign(i1 poison, !2284, !DIExpression(DW_OP_LLVM_fragment, 0, 256), !2317, ptr %2, !DIExpression(), !2296)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !2318
  call void @ColBounds_OfSphere(ptr noundef nonnull %14, ptr noundef nonnull %4) #9, !dbg !2319
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 192, !dbg !2320
  store ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), ptr %15, align 16, !dbg !2321, !DIAssignID !2322
    #dbg_assign(ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), !2284, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !2322, ptr %15, !DIExpression(), !2296)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 196, !dbg !2323
  store i32 -1, ptr %16, align 4, !dbg !2324, !DIAssignID !2325
    #dbg_assign(i32 -1, !2284, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !2325, ptr %16, !DIExpression(), !2296)
  store i32 1, ptr @gStgColMode, align 4, !dbg !2326
    #dbg_value(i32 0, !2288, !DIExpression(), !2296)
    #dbg_value(i64 0, !2287, !DIExpression(), !2296)
  %17 = icmp eq i32 %12, 0, !dbg !2328
  br i1 %17, label %69, label %18, !dbg !2329

18:                                               ; preds = %9
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %22 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2330
  br label %23, !dbg !2329

23:                                               ; preds = %18, %64
  %24 = phi ptr addrspace(271) [ %22, %18 ], [ %65, %64 ], !dbg !2330
  %25 = phi i64 [ 0, %18 ], [ %66, %64 ]
  %26 = phi i32 [ 0, %18 ], [ %67, %64 ]
    #dbg_value(i64 %25, !2287, !DIExpression(), !2296)
    #dbg_value(i32 %26, !2288, !DIExpression(), !2296)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !2331
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !2331
  %29 = getelementptr inbounds nuw %struct.StgColZone, ptr addrspace(271) %28, i32 %26, !dbg !2332
    #dbg_value(ptr addrspace(271) %29, !2292, !DIExpression(), !2333)
  %30 = load float, ptr %4, align 16, !dbg !2334
  %31 = load float, ptr %19, align 16, !dbg !2336
  %32 = fadd float %30, %31, !dbg !2337
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !2338
  %34 = load float, ptr addrspace(271) %33, align 16, !dbg !2339
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48, !dbg !2340
  %36 = load float, ptr addrspace(271) %35, align 16, !dbg !2341
  %37 = fsub float %34, %36, !dbg !2342
  %38 = fcmp olt float %32, %37, !dbg !2343
  br i1 %38, label %64, label %39, !dbg !2344

39:                                               ; preds = %23
  %40 = fsub float %30, %31, !dbg !2345
  %41 = fadd float %34, %36, !dbg !2346
  %42 = fcmp ogt float %40, %41, !dbg !2347
  br i1 %42, label %64, label %43, !dbg !2348

43:                                               ; preds = %39
  %44 = load float, ptr %20, align 8, !dbg !2349
  %45 = fadd float %31, %44, !dbg !2350
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 40, !dbg !2351
  %47 = load float, ptr addrspace(271) %46, align 8, !dbg !2351
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 56, !dbg !2352
  %49 = load float, ptr addrspace(271) %48, align 8, !dbg !2352
  %50 = fsub float %47, %49, !dbg !2353
  %51 = fcmp olt float %45, %50, !dbg !2354
  br i1 %51, label %64, label %52, !dbg !2355

52:                                               ; preds = %43
  %53 = fsub float %44, %31, !dbg !2356
  %54 = fadd float %47, %49, !dbg !2357
  %55 = fcmp ogt float %53, %54, !dbg !2358
  br i1 %55, label %64, label %56, !dbg !2359

56:                                               ; preds = %52
  %57 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2360
  %58 = call i32 @StgCol_QueryZone(ptr noundef nonnull %3, ptr noundef %57, ptr noundef nonnull %14, ptr noundef nonnull %2, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_CollectCb to ptr addrspace(271))) #11, !dbg !2362
  %59 = icmp eq i32 %58, 0, !dbg !2363
  %60 = load i64, ptr %21, align 8, !dbg !2364
  %61 = select i1 %59, i64 0, i64 %60, !dbg !2364
  %62 = or i64 %61, %25, !dbg !2364
    #dbg_value(i64 %62, !2287, !DIExpression(), !2296)
  %63 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2330
  br label %64, !dbg !2365

64:                                               ; preds = %23, %39, %43, %52, %56
  %65 = phi ptr addrspace(271) [ %63, %56 ], [ %24, %52 ], [ %24, %43 ], [ %24, %39 ], [ %24, %23 ]
  %66 = phi i64 [ %62, %56 ], [ %25, %52 ], [ %25, %43 ], [ %25, %39 ], [ %25, %23 ], !dbg !2296
    #dbg_value(i64 %66, !2287, !DIExpression(), !2296)
  %67 = add nuw i32 %26, 1, !dbg !2366
    #dbg_value(i32 %67, !2288, !DIExpression(), !2296)
  %68 = icmp eq i32 %67, %12, !dbg !2367
  br i1 %68, label %69, label %23, !dbg !2368, !llvm.loop !2369

69:                                               ; preds = %64, %9
  %70 = phi i64 [ 0, %9 ], [ %66, %64 ], !dbg !2372
  store i32 %5, ptr @gStgColMode, align 4, !dbg !2373
  store ptr addrspace(271) %6, ptr @gStgColMesh, align 4, !dbg !2374
  br label %71, !dbg !2375

71:                                               ; preds = %1, %69
  %72 = phi i64 [ %70, %69 ], [ 0, %1 ], !dbg !2296
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2376
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2376
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2376
  ret i64 %72, !dbg !2377
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Case06BreakSphere(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2378 {
    #dbg_value(ptr %0, !2382, !DIExpression(), !2386)
  %2 = tail call i64 @Port_Case06SphereObjectMask(ptr noundef %0) #11, !dbg !2387
    #dbg_value(i64 %2, !2383, !DIExpression(), !2386)
    #dbg_value(i32 0, !2385, !DIExpression(), !2386)
    #dbg_value(i32 0, !2384, !DIExpression(), !2386)
  %3 = icmp eq i64 %2, 0, !dbg !2388
  br i1 %3, label %18, label %4, !dbg !2389

4:                                                ; preds = %1, %13
  %5 = phi i32 [ %14, %13 ], [ 0, %1 ]
  %6 = phi i32 [ %15, %13 ], [ 0, %1 ]
  %7 = phi i64 [ %16, %13 ], [ %2, %1 ]
    #dbg_value(i32 %5, !2385, !DIExpression(), !2386)
    #dbg_value(i32 %6, !2384, !DIExpression(), !2386)
    #dbg_value(i64 %7, !2383, !DIExpression(), !2386)
  %8 = and i64 %7, 1, !dbg !2390
  %9 = icmp eq i64 %8, 0, !dbg !2394
  br i1 %9, label %13, label %10, !dbg !2395

10:                                               ; preds = %4
  %11 = tail call i32 @Port_Case06BreakObject(i32 noundef %6, ptr noundef %0) #11, !dbg !2396
  %12 = add nsw i32 %11, %5, !dbg !2397
    #dbg_value(i32 %12, !2385, !DIExpression(), !2386)
  br label %13, !dbg !2398

13:                                               ; preds = %4, %10
  %14 = phi i32 [ %12, %10 ], [ %5, %4 ], !dbg !2386
    #dbg_value(i32 %14, !2385, !DIExpression(), !2386)
  %15 = add nuw nsw i32 %6, 1, !dbg !2399
    #dbg_value(i32 %15, !2384, !DIExpression(), !2386)
  %16 = lshr i64 %7, 1, !dbg !2400
    #dbg_value(i64 %16, !2383, !DIExpression(), !2386)
  %17 = icmp eq i64 %16, 0, !dbg !2401
  br i1 %17, label %18, label %4, !dbg !2402, !llvm.loop !2403

18:                                               ; preds = %13, %1
  %19 = phi i32 [ 0, %1 ], [ %14, %13 ], !dbg !2386
  ret i32 %19, !dbg !2406
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgCol_CollectSphere(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2407 {
  %3 = alloca %struct.StgColResult, align 8, !DIAssignID !2416
    #dbg_value(ptr %0, !2411, !DIExpression(), !2417)
    #dbg_value(ptr %1, !2412, !DIExpression(), !2417)
  %4 = tail call ptr @memset(ptr noundef nonnull @gStgColHit, i32 noundef 0, i32 noundef 80) #9, !dbg !2418
  tail call void @BtlStage_ClearZoneMarks() #9, !dbg !2419
  %5 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %0) #9, !dbg !2420
    #dbg_value(i32 %5, !2413, !DIExpression(), !2417)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgColCtx to ptr addrspace(271)), !2414, !DIExpression(), !2417)
    #dbg_value(ptr @gStgColCtx, !1793, !DIExpression(), !2421)
    #dbg_value(ptr %0, !1794, !DIExpression(), !2421)
    #dbg_value(ptr %1, !1795, !DIExpression(), !2421)
  %6 = tail call ptr @memset(ptr noundef nonnull @gStgColCtx, i32 noundef 0, i32 noundef 208) #9, !dbg !2423
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) @gStgColCtx, ptr noundef nonnull align 16 dereferenceable(32) %0, i64 32, i1 false), !dbg !2424
  tail call void @ColBounds_OfSphere(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 64), ptr noundef nonnull %0) #9, !dbg !2425
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2426
  store ptr addrspace(271) %7, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 192), align 16, !dbg !2427
  %8 = icmp eq ptr %1, null, !dbg !2428
  br i1 %8, label %10, label %9, !dbg !2429

9:                                                ; preds = %2
  store i32 0, ptr %1, align 16, !dbg !2430
  br label %10, !dbg !2431

10:                                               ; preds = %2, %9
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 196), align 4, !dbg !2432
  store i32 0, ptr @gStgColZoneMisses, align 4, !dbg !2433
  store i32 0, ptr @gStgColZoneVisits, align 4, !dbg !2434
    #dbg_assign(i1 poison, !2148, !DIExpression(), !2416, ptr %3, !DIExpression(), !2435)
    #dbg_value(i32 %5, !2146, !DIExpression(), !2435)
    #dbg_value(ptr @gStgColCtx, !2147, !DIExpression(), !2435)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2437
  %11 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2438
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 60, !dbg !2439
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2440
    #dbg_value(ptr addrspace(271) %13, !2149, !DIExpression(), !2435)
  store i32 0, ptr @gStgColMode, align 4, !dbg !2441
  %14 = getelementptr inbounds %struct.StgColZone, ptr addrspace(271) %13, i32 %5, !dbg !2443
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2444
  %16 = call i32 @StgCol_QueryZone(ptr noundef nonnull %3, ptr noundef %15, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 64), ptr noundef nonnull @gStgColCtx, ptr addrspace(271) noundef addrspacecast (ptr @StgCol_CollectCb to ptr addrspace(271))) #11, !dbg !2445
  %17 = icmp eq i32 %16, 0, !dbg !2446
  br i1 %17, label %53, label %18, !dbg !2447

18:                                               ; preds = %10
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2448
  %20 = load i64, ptr %19, align 8, !dbg !2448
    #dbg_value(i64 %20, !433, !DIExpression(), !2449)
    #dbg_value(i32 0, !434, !DIExpression(), !2449)
  br label %21, !dbg !2451

21:                                               ; preds = %38, %18
  %22 = phi i64 [ 0, %18 ], [ %39, %38 ]
    #dbg_value(i64 poison, !434, !DIExpression(), !2449)
  %23 = shl nuw i64 1, %22, !dbg !2452
  %24 = and i64 %23, %20, !dbg !2452
  %25 = icmp eq i64 %24, 0, !dbg !2452
  br i1 %25, label %26, label %47, !dbg !2453

26:                                               ; preds = %21
    #dbg_value(i64 poison, !434, !DIExpression(), !2449)
  %27 = shl nuw i64 2, %22, !dbg !2454
  %28 = and i64 %27, %20, !dbg !2454
  %29 = icmp eq i64 %28, 0, !dbg !2454
  br i1 %29, label %30, label %45, !dbg !2455

30:                                               ; preds = %26
    #dbg_value(i64 poison, !434, !DIExpression(), !2449)
  %31 = shl nuw i64 4, %22, !dbg !2456
  %32 = and i64 %31, %20, !dbg !2456
  %33 = icmp eq i64 %32, 0, !dbg !2456
  br i1 %33, label %34, label %43, !dbg !2457

34:                                               ; preds = %30
    #dbg_value(i64 poison, !434, !DIExpression(), !2449)
  %35 = shl nuw i64 8, %22, !dbg !2458
  %36 = and i64 %35, %20, !dbg !2458
  %37 = icmp eq i64 %36, 0, !dbg !2458
  br i1 %37, label %38, label %41, !dbg !2459

38:                                               ; preds = %34
  %39 = add nuw nsw i64 %22, 4, !dbg !2460
    #dbg_value(i64 %39, !434, !DIExpression(), !2449)
  %40 = icmp eq i64 %39, 64, !dbg !2461
  br i1 %40, label %53, label %21, !dbg !2462, !llvm.loop !2463

41:                                               ; preds = %34
  %42 = or disjoint i64 %22, 3
  br label %47

43:                                               ; preds = %30
  %44 = or disjoint i64 %22, 2
  br label %47

45:                                               ; preds = %26
  %46 = or disjoint i64 %22, 1
  br label %47

47:                                               ; preds = %21, %45, %43, %41
  %48 = phi i64 [ %46, %45 ], [ %44, %43 ], [ %42, %41 ], [ %22, %21 ]
  %49 = trunc nuw nsw i64 %48 to i32
    #dbg_value(i32 %49, !2150, !DIExpression(), !2435)
  %50 = call i32 @BtlStage_IsObjBroken(i32 noundef %49) #9, !dbg !2466
  %51 = icmp eq i32 %50, 0, !dbg !2467
  br i1 %51, label %52, label %53, !dbg !2468

52:                                               ; preds = %47
  store i32 %49, ptr getelementptr inbounds nuw (i8, ptr @gStgColCtx, i64 196), align 4, !dbg !2469
  br label %53, !dbg !2470

53:                                               ; preds = %38, %10, %47, %52
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2471
  %54 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgColCtx to ptr addrspace(271)), i32 200), align 8, !dbg !2472
  %55 = icmp ne i32 %54, 0, !dbg !2473
  %56 = zext i1 %55 to i32, !dbg !2474
  ret i32 %56, !dbg !2475
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgShadow_InitCtx(ptr noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !2476 {
  %5 = alloca %struct.StgColVec, align 16, !DIAssignID !2498
    #dbg_assign(i1 poison, !2496, !DIExpression(), !2498, ptr %5, !DIExpression(), !2499)
  %6 = alloca %struct.StgColVec, align 16, !DIAssignID !2500
    #dbg_assign(i1 poison, !2497, !DIExpression(), !2500, ptr %6, !DIExpression(), !2499)
    #dbg_value(ptr %0, !2492, !DIExpression(), !2499)
    #dbg_value(ptr %1, !2493, !DIExpression(), !2499)
    #dbg_value(i32 %2, !2494, !DIExpression(), !2499)
    #dbg_value(ptr %3, !2495, !DIExpression(), !2499)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2501
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2502
  %7 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 96) #9, !dbg !2503
  store i32 %2, ptr %0, align 16, !dbg !2504
  %8 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2505
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2506
  store ptr addrspace(271) %8, ptr %9, align 8, !dbg !2507
  call void @ColBox_GetCenter(ptr noundef %1, ptr noundef nonnull %5) #9, !dbg !2508
  call void @ColBox_GetHalf(ptr noundef %1, ptr noundef nonnull %6) #9, !dbg !2509
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2510
  %11 = load float, ptr %10, align 4, !dbg !2510
  %12 = fmul float %11, 2.000000e+00, !dbg !2511
  %13 = fadd float %12, 5.000000e+01, !dbg !2512
  %14 = fmul float %13, 5.000000e-01, !dbg !2513
  store float %14, ptr %10, align 4, !dbg !2514, !DIAssignID !2515
    #dbg_assign(float %14, !2497, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2515, ptr %10, !DIExpression(), !2499)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2516
  %16 = load float, ptr %15, align 4, !dbg !2516
  %17 = fadd float %16, %14, !dbg !2517
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2518
  store float %17, ptr %18, align 4, !dbg !2519, !DIAssignID !2520
    #dbg_assign(float %17, !2496, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2520, ptr %18, !DIExpression(), !2499)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2521
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %19, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2522
  store float 0x3FB9999980000000, ptr %6, align 16, !dbg !2523, !DIAssignID !2524
    #dbg_assign(float 0x3FB9999980000000, !2497, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2524, ptr %6, !DIExpression(), !2499)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2525
  store float 0x3FB9999980000000, ptr %20, align 8, !dbg !2526, !DIAssignID !2527
    #dbg_assign(float 0x3FB9999980000000, !2497, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2527, ptr %20, !DIExpression(), !2499)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2528
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %21, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2529
  %22 = load float, ptr %5, align 16, !dbg !2530
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2531
  store float %22, ptr %23, align 16, !dbg !2532
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2533
  %25 = load float, ptr %24, align 4, !dbg !2534
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2535
  store float %25, ptr %26, align 4, !dbg !2536
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2537
  %28 = load float, ptr %27, align 8, !dbg !2538
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2539
  store float %28, ptr %29, align 8, !dbg !2540
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2541
  store float 1.000000e+00, ptr %30, align 4, !dbg !2542
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2543
  %32 = load float, ptr %31, align 8, !dbg !2544
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2545
  store float %32, ptr %33, align 16, !dbg !2546
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2547
  %35 = load float, ptr %34, align 4, !dbg !2548
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2549
  store float %35, ptr %36, align 4, !dbg !2550
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2551
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2551
  ret void, !dbg !2552
}

; Function Attrs: noimplicitfloat
declare !dbg !2553 dso_local void @ColBox_GetCenter(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2554 dso_local void @ColBox_GetHalf(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @StgShadow_ProbeTri(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2) local_unnamed_addr #7 !dbg !2555 {
    #dbg_value(ptr %0, !2559, !DIExpression(), !2572)
    #dbg_value(ptr %1, !2560, !DIExpression(), !2572)
    #dbg_value(ptr %2, !2561, !DIExpression(), !2572)
    #dbg_value(i32 0, !2562, !DIExpression(), !2572)
  %4 = load float, ptr %1, align 16, !dbg !2573
    #dbg_value(float %4, !2563, !DIExpression(), !2572)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2574
  %6 = load float, ptr %5, align 8, !dbg !2575
    #dbg_value(float %6, !2564, !DIExpression(), !2572)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2576
  %8 = load float, ptr %7, align 8, !dbg !2577
    #dbg_value(float %8, !2565, !DIExpression(), !2572)
  %9 = load float, ptr %0, align 16, !dbg !2578
    #dbg_value(float %9, !2566, !DIExpression(), !2572)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2579
  %11 = load float, ptr %10, align 16, !dbg !2580
    #dbg_value(float %11, !2567, !DIExpression(), !2572)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2581
  %13 = load float, ptr %12, align 8, !dbg !2582
    #dbg_value(float %13, !2568, !DIExpression(), !2572)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2583
  %15 = load float, ptr %14, align 16, !dbg !2584
    #dbg_value(float %15, !2569, !DIExpression(), !2572)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2585
  %17 = load float, ptr %16, align 8, !dbg !2586
    #dbg_value(float %17, !2570, !DIExpression(), !2572)
  %18 = fsub float %11, %4, !dbg !2587
  %19 = fsub float %8, %6, !dbg !2588
  %20 = fmul float %19, %18, !dbg !2589
  %21 = fsub float %13, %6, !dbg !2590
  %22 = fsub float %9, %4, !dbg !2591
  %23 = fmul float %22, %21, !dbg !2592
  %24 = fsub float %20, %23, !dbg !2593
    #dbg_value(float %24, !2571, !DIExpression(), !2572)
  %25 = fcmp ugt float %24, 0x3F50624DC0000000, !dbg !2594
  br i1 %25, label %61, label %26, !dbg !2596

26:                                               ; preds = %3
  %27 = fsub float %15, %11, !dbg !2597
  %28 = fsub float %8, %13, !dbg !2600
  %29 = fmul float %28, %27, !dbg !2601
  %30 = fsub float %17, %13, !dbg !2602
  %31 = fsub float %9, %11, !dbg !2603
  %32 = fmul float %31, %30, !dbg !2604
  %33 = fsub float %29, %32, !dbg !2605
  %34 = fcmp ugt float %33, 0x3F50624DC0000000, !dbg !2606
  br i1 %34, label %61, label %35, !dbg !2607

35:                                               ; preds = %26
  %36 = fsub float %4, %15, !dbg !2608
  %37 = fsub float %8, %17, !dbg !2611
  %38 = fmul float %36, %37, !dbg !2612
  %39 = fsub float %6, %17, !dbg !2613
  %40 = fsub float %9, %15, !dbg !2614
  %41 = fmul float %40, %39, !dbg !2615
  %42 = fsub float %38, %41, !dbg !2616
  %43 = fcmp ugt float %42, 0x3F50624DC0000000, !dbg !2617
  br i1 %43, label %61, label %44, !dbg !2618

44:                                               ; preds = %35
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2619
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2621
  %47 = load float, ptr %46, align 4, !dbg !2621
  %48 = load float, ptr %45, align 16, !dbg !2622
  %49 = fmul float %9, %48, !dbg !2623
  %50 = fsub float %47, %49, !dbg !2624
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2625
  %52 = load float, ptr %51, align 8, !dbg !2625
  %53 = fmul float %8, %52, !dbg !2626
  %54 = fsub float %50, %53, !dbg !2627
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2628
  %56 = load float, ptr %55, align 4, !dbg !2628
  %57 = fdiv float %54, %56, !dbg !2629
    #dbg_value(float %57, !2571, !DIExpression(), !2572)
  %58 = load float, ptr %2, align 4, !dbg !2630
  %59 = fcmp olt float %57, %58, !dbg !2632
  br i1 %59, label %60, label %61, !dbg !2633

60:                                               ; preds = %44
  store float %57, ptr %2, align 4, !dbg !2634
  br label %61, !dbg !2636

61:                                               ; preds = %44, %60, %26, %35, %3
  %62 = phi i32 [ 0, %3 ], [ 0, %35 ], [ 0, %26 ], [ 1, %60 ], [ 1, %44 ], !dbg !2572
    #dbg_value(i32 %62, !2562, !DIExpression(), !2572)
  ret i32 %62, !dbg !2637
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @StgShadow_AddTri(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #8 !dbg !2638 {
    #dbg_value(ptr %0, !2642, !DIExpression(), !2646)
    #dbg_value(ptr %1, !2643, !DIExpression(), !2646)
    #dbg_value(i32 %2, !2644, !DIExpression(), !2646)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2647
  %5 = load i32, ptr %4, align 4, !dbg !2647
  %6 = load i32, ptr %0, align 16, !dbg !2649
  %7 = icmp slt i32 %5, %6, !dbg !2650
  br i1 %7, label %8, label %21, !dbg !2651

8:                                                ; preds = %3
  %9 = and i32 %2, 16777216, !dbg !2652
  %10 = icmp eq i32 %9, 0, !dbg !2654
  br i1 %10, label %15, label %11, !dbg !2655

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2656
  %13 = load float, ptr %12, align 4, !dbg !2656
  %14 = fcmp ult float %13, 0xBFEFF7CEC0000000, !dbg !2659
  br i1 %14, label %15, label %21, !dbg !2660

15:                                               ; preds = %11, %8
  %16 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2661
    #dbg_value(ptr addrspace(271) %16, !2645, !DIExpression(), !2646)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2662
  %18 = load ptr addrspace(271), ptr %17, align 8, !dbg !2662
  %19 = add nsw i32 %5, 1, !dbg !2663
  store i32 %19, ptr addrspace(271) %16, align 4, !dbg !2664
  %20 = getelementptr inbounds %struct.StgColTri, ptr addrspace(271) %18, i32 %5, !dbg !2665
  %p32fix.7 = addrspacecast ptr addrspace(271) %20 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(64) %p32fix.7, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !2666
  br label %21, !dbg !2667

21:                                               ; preds = %11, %3, %15
  %22 = phi i32 [ 1, %15 ], [ 0, %3 ], [ 0, %11 ], !dbg !2646
  ret i32 %22, !dbg !2668
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgShadow_Cb(ptr noundef %0, ptr noundef %1) #0 !dbg !2669 {
  %3 = alloca %struct.StgColTri, align 16, !DIAssignID !2677
    #dbg_assign(i1 poison, !2675, !DIExpression(), !2677, ptr %3, !DIExpression(), !2678)
    #dbg_value(ptr %0, !2673, !DIExpression(), !2678)
    #dbg_value(ptr %1, !2674, !DIExpression(), !2678)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2679
  %4 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !2680
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2680
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2681
  %7 = load i32, ptr %6, align 4, !dbg !2681
  %8 = tail call ptr @ColMesh_GetPoly(ptr noundef %5, i32 noundef %7) #9, !dbg !2682
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2683
    #dbg_value(ptr addrspace(271) %9, !2676, !DIExpression(), !2678)
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !2684
  %11 = and i32 %10, 167772256, !dbg !2686
  %12 = icmp eq i32 %11, 0, !dbg !2687
  br i1 %12, label %13, label %50, !dbg !2688

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !2689
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2691
  %16 = tail call float @Vec3_Dot(ptr noundef nonnull @D_002EC2E0, ptr noundef %15) #9, !dbg !2692
  %17 = fcmp olt float %16, 0.000000e+00, !dbg !2693
  br i1 %17, label %18, label %50, !dbg !2694

18:                                               ; preds = %13
  %19 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !2695
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2695
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2696
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2697
  call void @ColMesh_GetPolyVerts(ptr noundef %20, ptr noundef %8, ptr noundef nonnull %3, ptr noundef nonnull %21, ptr noundef nonnull %22) #9, !dbg !2698
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !2699
  call void @Vec4_Copy(ptr noundef nonnull %23, ptr noundef %15) #9, !dbg !2700
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2701
  %25 = call i32 @ColNode_TestBox(ptr noundef nonnull %0, ptr noundef nonnull %24) #9, !dbg !2703
  %26 = icmp eq i32 %25, 0, !dbg !2704
  br i1 %26, label %31, label %27, !dbg !2705

27:                                               ; preds = %18
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2706
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2708
  %30 = call i32 @StgShadow_ProbeTri(ptr noundef nonnull %28, ptr noundef nonnull %3, ptr noundef nonnull %29) #11, !dbg !2709
  br label %31, !dbg !2710

31:                                               ; preds = %27, %18
    #dbg_value(ptr %1, !2642, !DIExpression(), !2711)
    #dbg_value(ptr %3, !2643, !DIExpression(), !2711)
    #dbg_value(i32 poison, !2644, !DIExpression(), !2711)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2713
  %33 = load i32, ptr %32, align 4, !dbg !2713
  %34 = load i32, ptr %1, align 16, !dbg !2714
  %35 = icmp slt i32 %33, %34, !dbg !2715
  br i1 %35, label %36, label %50, !dbg !2716

36:                                               ; preds = %31
  %37 = load i32, ptr addrspace(271) %9, align 16, !dbg !2717
    #dbg_value(i32 %37, !2644, !DIExpression(), !2711)
  %38 = and i32 %37, 16777216, !dbg !2718
  %39 = icmp eq i32 %38, 0, !dbg !2719
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 52
  %41 = load float, ptr %40, align 4
  %42 = fcmp ult float %41, 0xBFEFF7CEC0000000
  %43 = select i1 %39, i1 true, i1 %42, !dbg !2720
  br i1 %43, label %44, label %50, !dbg !2720

44:                                               ; preds = %36
  %45 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !2721
    #dbg_value(ptr addrspace(271) %45, !2645, !DIExpression(), !2711)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2722
  %47 = load ptr addrspace(271), ptr %46, align 8, !dbg !2722
  %48 = add nsw i32 %33, 1, !dbg !2723
  store i32 %48, ptr addrspace(271) %45, align 4, !dbg !2724
  %49 = getelementptr inbounds %struct.StgColTri, ptr addrspace(271) %47, i32 %33, !dbg !2725
  %p32fix.8 = addrspacecast ptr addrspace(271) %49 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(64) %p32fix.8, ptr noundef nonnull readonly align 16 dereferenceable(64) %3, i64 64, i1 false), !dbg !2726
  br label %50, !dbg !2727

50:                                               ; preds = %36, %44, %31, %13, %2
  %51 = phi i32 [ 0, %2 ], [ 0, %13 ], [ 1, %44 ], [ 0, %31 ], [ 0, %36 ], !dbg !2678
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2728
  ret i32 %51, !dbg !2729
}

; Function Attrs: noimplicitfloat
declare !dbg !2730 dso_local i32 @ColNode_TestBox(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @StgShadow_CalcAlpha(float noundef %0) local_unnamed_addr #6 !dbg !2733 {
    #dbg_value(float %0, !2737, !DIExpression(), !2739)
    #dbg_value(float 1.000000e+00, !2738, !DIExpression(), !2739)
  %2 = fcmp ugt float %0, 0.000000e+00, !dbg !2740
  br i1 %2, label %3, label %11, !dbg !2742

3:                                                ; preds = %1
  %4 = fcmp ult float %0, 5.000000e+01, !dbg !2743
  br i1 %4, label %5, label %11, !dbg !2745

5:                                                ; preds = %3
  %6 = fcmp ogt float %0, 2.000000e+01, !dbg !2746
  br i1 %6, label %7, label %11, !dbg !2748

7:                                                ; preds = %5
  %8 = fadd float %0, -2.000000e+01, !dbg !2749
  %9 = fdiv float %8, 3.000000e+01, !dbg !2751
  %10 = fsub float 1.000000e+00, %9, !dbg !2752
  br label %11, !dbg !2753

11:                                               ; preds = %5, %3, %1, %7
  %12 = phi float [ 0.000000e+00, %3 ], [ 1.000000e+00, %1 ], [ %10, %7 ], [ 1.000000e+00, %5 ], !dbg !2739
  ret float %12, !dbg !2754
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgShadow_Finish(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2755 {
    #dbg_value(ptr %0, !2759, !DIExpression(), !2761)
  %2 = tail call ptr @memset(ptr noundef nonnull @gStgShadow, i32 noundef 0, i32 noundef 8) #9, !dbg !2762
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2763
  %4 = load float, ptr %3, align 16, !dbg !2763
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2764
  %6 = load float, ptr %5, align 4, !dbg !2764
  %7 = fsub float %4, %6, !dbg !2765
    #dbg_value(float %7, !2737, !DIExpression(), !2766)
    #dbg_value(float 1.000000e+00, !2738, !DIExpression(), !2766)
  %8 = fcmp ugt float %7, 0.000000e+00, !dbg !2768
  br i1 %8, label %9, label %14, !dbg !2769

9:                                                ; preds = %1
  %10 = fcmp ult float %7, 5.000000e+01, !dbg !2770
  br i1 %10, label %12, label %11, !dbg !2771

11:                                               ; preds = %9
    #dbg_value(float 0.000000e+00, !2760, !DIExpression(), !2761)
  store float 0.000000e+00, ptr @gStgShadow, align 4, !dbg !2772
  br label %23, !dbg !2773

12:                                               ; preds = %9
  %13 = fcmp ogt float %7, 2.000000e+01, !dbg !2775
  br i1 %13, label %15, label %14, !dbg !2776

14:                                               ; preds = %1, %12
    #dbg_value(float 1.000000e+00, !2760, !DIExpression(), !2761)
  store float 1.000000e+00, ptr @gStgShadow, align 4, !dbg !2777
  br label %20, !dbg !2778

15:                                               ; preds = %12
  %16 = fadd float %7, -2.000000e+01, !dbg !2779
  %17 = fdiv float %16, 3.000000e+01, !dbg !2780
  %18 = fsub float 1.000000e+00, %17, !dbg !2781
    #dbg_value(float %18, !2760, !DIExpression(), !2761)
  store float %18, ptr @gStgShadow, align 4, !dbg !2782
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !2783
  br i1 %19, label %20, label %23, !dbg !2784

20:                                               ; preds = %14, %15
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2785
  %22 = load i32, ptr %21, align 4, !dbg !2787
  br label %23

23:                                               ; preds = %11, %15, %20
  %24 = phi i32 [ %22, %20 ], [ 0, %15 ], [ 0, %11 ], !dbg !2788
  store i32 %24, ptr getelementptr inbounds nuw (i8, ptr @gStgShadow, i64 4), align 4, !dbg !2788
  ret void, !dbg !2789
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgShadow_Collect(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !2790 {
  %5 = alloca %struct.StgShadowCtx, align 16, !DIAssignID !2801
    #dbg_assign(i1 poison, !2798, !DIExpression(), !2801, ptr %5, !DIExpression(), !2802)
  %6 = alloca %struct.StgColResult, align 8, !DIAssignID !2803
    #dbg_assign(i1 poison, !2799, !DIExpression(), !2803, ptr %6, !DIExpression(), !2802)
    #dbg_value(i32 %0, !2794, !DIExpression(), !2802)
    #dbg_value(ptr %1, !2795, !DIExpression(), !2802)
    #dbg_value(i32 %2, !2796, !DIExpression(), !2802)
    #dbg_value(ptr %3, !2797, !DIExpression(), !2802)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2804
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2805
  %7 = icmp eq ptr %3, null, !dbg !2806
  %8 = icmp eq ptr %1, null
  %9 = or i1 %8, %7, !dbg !2808
  br i1 %9, label %44, label %10, !dbg !2808

10:                                               ; preds = %4
  %11 = tail call i32 @BtlStage_IsReady() #9, !dbg !2809
  %12 = icmp eq i32 %11, 0, !dbg !2811
  br i1 %12, label %44, label %13, !dbg !2812

13:                                               ; preds = %10
  call void @StgShadow_InitCtx(ptr noundef nonnull %5, ptr noundef nonnull %1, i32 noundef %2, ptr noundef nonnull %3) #11, !dbg !2813
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2814
  %15 = call i32 @BtlStage_FindZoneNear(i32 noundef %0, ptr noundef nonnull %14) #9, !dbg !2815
  %16 = call ptr @BtlStage_GetZone(i32 noundef %15) #9, !dbg !2816
    #dbg_value(ptr addrspace(271) poison, !2800, !DIExpression(), !2802)
  store i32 0, ptr @gStgColMode, align 4, !dbg !2817
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 64, !dbg !2819
  %18 = call i32 @StgCol_QueryZone(ptr noundef nonnull %6, ptr noundef %16, ptr noundef nonnull %17, ptr noundef nonnull %5, ptr addrspace(271) noundef addrspacecast (ptr @StgShadow_Cb to ptr addrspace(271))) #11, !dbg !2820
    #dbg_value(ptr %5, !2759, !DIExpression(), !2821)
  %19 = call ptr @memset(ptr noundef nonnull @gStgShadow, i32 noundef 0, i32 noundef 8) #9, !dbg !2823
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2824
  %21 = load float, ptr %20, align 16, !dbg !2824
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !2825
  %23 = load float, ptr %22, align 4, !dbg !2825
  %24 = fsub float %21, %23, !dbg !2826
    #dbg_value(float %24, !2737, !DIExpression(), !2827)
    #dbg_value(float 1.000000e+00, !2738, !DIExpression(), !2827)
  %25 = fcmp ugt float %24, 0.000000e+00, !dbg !2829
  br i1 %25, label %26, label %31, !dbg !2830

26:                                               ; preds = %13
  %27 = fcmp ult float %24, 5.000000e+01, !dbg !2831
  br i1 %27, label %29, label %28, !dbg !2832

28:                                               ; preds = %26
    #dbg_value(float 0.000000e+00, !2760, !DIExpression(), !2821)
  store float 0.000000e+00, ptr @gStgShadow, align 4, !dbg !2833
  br label %40, !dbg !2834

29:                                               ; preds = %26
  %30 = fcmp ogt float %24, 2.000000e+01, !dbg !2835
  br i1 %30, label %32, label %31, !dbg !2836

31:                                               ; preds = %29, %13
    #dbg_value(float 1.000000e+00, !2760, !DIExpression(), !2821)
  store float 1.000000e+00, ptr @gStgShadow, align 4, !dbg !2837
  br label %37, !dbg !2838

32:                                               ; preds = %29
  %33 = fadd float %24, -2.000000e+01, !dbg !2839
  %34 = fdiv float %33, 3.000000e+01, !dbg !2840
  %35 = fsub float 1.000000e+00, %34, !dbg !2841
    #dbg_value(float %35, !2760, !DIExpression(), !2821)
  store float %35, ptr @gStgShadow, align 4, !dbg !2842
  %36 = fcmp ugt float %35, 0.000000e+00, !dbg !2843
  br i1 %36, label %37, label %40, !dbg !2844

37:                                               ; preds = %32, %31
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2845
  %39 = load i32, ptr %38, align 4, !dbg !2846
  br label %40

40:                                               ; preds = %28, %32, %37
  %41 = phi i32 [ %39, %37 ], [ 0, %32 ], [ 0, %28 ], !dbg !2847
  store i32 %41, ptr getelementptr inbounds nuw (i8, ptr @gStgShadow, i64 4), align 4, !dbg !2847
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2848
  %43 = load i32, ptr %42, align 4, !dbg !2849
  br label %44, !dbg !2850

44:                                               ; preds = %10, %4, %40
  %45 = phi i32 [ 0, %10 ], [ 0, %4 ], [ %43, %40 ], !dbg !2802
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2851
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2851
  ret i32 %45, !dbg !2852
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @StgShadow_GetOut() local_unnamed_addr #6 !dbg !2853 {
  ret ptr @gStgShadow, !dbg !2862
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_TerrainSegmentMaySkip(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !2863 {
    #dbg_value(ptr %0, !2867, !DIExpression(), !2871)
    #dbg_value(ptr %1, !2868, !DIExpression(), !2871)
    #dbg_value(ptr %2, !2869, !DIExpression(), !2871)
    #dbg_value(ptr %0, !2870, !DIExpression(), !2871)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2872
  %5 = tail call i32 @Port_TerrainRayReject(ptr noundef %1, ptr noundef nonnull %4, ptr noundef %2) #9, !dbg !2873
  ret i32 %5, !dbg !2874
}

; Function Attrs: noimplicitfloat
declare !dbg !2875 dso_local i32 @Port_TerrainRayReject(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!124}
!llvm.module.flags = !{!220, !221, !222, !223, !224, !225, !226}
!llvm.ident = !{!227}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 449, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c", directory: "/tmp")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 344, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 43)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 456, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 352, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 44)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 458, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 432, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 54)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "once", scope: !19, file: !2, line: 563, type: !219, isLocal: true, isDefinition: true)
!19 = distinct !DISubprogram(name: "StgCol_UpdateFighter", scope: !2, file: !2, line: 491, type: !20, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !160, keyInstructions: true)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22, !35, !35}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColFighter", file: !24, line: 268, baseType: !25)
!24 = !DIFile(filename: "include/battle/eft_det_b.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColFighter", file: !24, line: 259, size: 45952, elements: !26)
!26 = !{!27, !34, !37, !41, !60, !64, !97, !101}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !25, file: !24, line: 260, baseType: !28, size: 128)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !30, line: 14, baseType: !31)
!30 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!31 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 16)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !25, file: !24, line: 261, baseType: !35, size: 32, offset: 128)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !30, line: 17, baseType: !36)
!36 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !25, file: !24, line: 262, baseType: !38, size: 18912, offset: 160)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 18912, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 2364)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !25, file: !24, line: 263, baseType: !42, size: 1792, offset: 19072)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColPose", file: !24, line: 240, baseType: !43)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColPose", file: !24, line: 236, size: 1792, elements: !44)
!44 = !{!45, !55, !59}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !43, file: !24, line: 237, baseType: !46, size: 128, align: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColVec", file: !24, line: 37, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColVec", file: !24, line: 32, size: 128, align: 128, elements: !48)
!48 = !{!49, !52, !53, !54}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !47, file: !24, line: 33, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !30, line: 21, baseType: !51)
!51 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !47, file: !24, line: 34, baseType: !50, size: 32, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !47, file: !24, line: 35, baseType: !50, size: 32, offset: 64)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !47, file: !24, line: 36, baseType: !50, size: 32, offset: 96)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !43, file: !24, line: 238, baseType: !56, size: 1568, offset: 128)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 1568, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 196)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "zone", scope: !43, file: !24, line: 239, baseType: !35, size: 32, offset: 1696)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unkA30", scope: !25, file: !24, line: 264, baseType: !61, size: 10496, offset: 20864)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 10496, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 1312)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !25, file: !24, line: 265, baseType: !65, size: 1536, offset: 31360)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColBody", file: !24, line: 233, baseType: !66)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColBody", file: !24, line: 223, size: 1536, elements: !67)
!67 = !{!68, !72, !84, !85, !89, !90, !94, !95, !96}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !66, file: !24, line: 224, baseType: !69, size: 640)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 640, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 80)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !66, file: !24, line: 225, baseType: !73, size: 32, offset: 640)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSphere", file: !24, line: 51, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSphere", file: !24, line: 46, size: 256, elements: !76)
!76 = !{!77, !78, !79, !80}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !75, file: !24, line: 47, baseType: !46, size: 128, align: 128)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !75, file: !24, line: 48, baseType: !50, size: 32, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !75, file: !24, line: 49, baseType: !50, size: 32, offset: 160)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !75, file: !24, line: 50, baseType: !81, size: 64, offset: 192)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 64, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 2)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !66, file: !24, line: 226, baseType: !73, size: 32, offset: 672)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !66, file: !24, line: 227, baseType: !86, size: 64, offset: 704)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 8)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "push", scope: !66, file: !24, line: 228, baseType: !46, size: 128, align: 128, offset: 768)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !66, file: !24, line: 229, baseType: !91, size: 544, offset: 896)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 544, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 68)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !66, file: !24, line: 230, baseType: !50, size: 32, offset: 1440)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "curRadius", scope: !66, file: !24, line: 231, baseType: !50, size: 32, offset: 1472)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "teleported", scope: !66, file: !24, line: 232, baseType: !35, size: 32, offset: 1504)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk1010", scope: !25, file: !24, line: 266, baseType: !98, size: 12928, offset: 32896)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 12928, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 1616)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !25, file: !24, line: 267, baseType: !102, size: 32, offset: 45824)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColObjWork", file: !24, line: 248, baseType: !104)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColObjWork", file: !24, line: 243, size: 787456, elements: !105)
!105 = !{!106, !110, !111, !115}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !104, file: !24, line: 244, baseType: !107, size: 786688)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 786688, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 98336)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !104, file: !24, line: 245, baseType: !35, size: 32, offset: 786688)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk18024", scope: !104, file: !24, line: 246, baseType: !112, size: 480, offset: 786720)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 480, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 60)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "contact", scope: !104, file: !24, line: 247, baseType: !116, size: 256, offset: 787200)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColPoly", file: !24, line: 79, baseType: !117)
!117 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColPoly", file: !24, line: 74, size: 256, elements: !118)
!118 = !{!119, !120, !121, !123}
!119 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !117, file: !24, line: 75, baseType: !35, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !117, file: !24, line: 76, baseType: !35, size: 32, offset: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !117, file: !24, line: 77, baseType: !122, size: 64, offset: 64)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 64, elements: !82)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !117, file: !24, line: 78, baseType: !46, size: 128, align: 128, offset: 128)
!124 = distinct !DICompileUnit(language: DW_LANG_C89, file: !125, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !126, globals: !154, splitDebugInlining: false, nameTableKind: None)
!125 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!126 = !{!127, !130, !131, !36, !145, !128}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 32)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !30, line: 18, baseType: !129)
!129 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColCb", file: !24, line: 150, baseType: !132)
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 32)
!133 = !DISubroutineType(types: !134)
!134 = !{!35, !135, !144}
!135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 64)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColNode", file: !24, line: 101, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColNode", file: !24, line: 98, size: 224, elements: !138)
!138 = !{!139, !143}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !137, file: !24, line: 99, baseType: !140, size: 192)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 192, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 24)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !137, file: !24, line: 100, baseType: !35, size: 32, offset: 192)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColTri", file: !24, line: 95, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColTri", file: !24, line: 92, size: 512, elements: !148)
!148 = !{!149, !153}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !147, file: !24, line: 93, baseType: !150, size: 384, align: 128)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 384, align: 128, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 3)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !147, file: !24, line: 94, baseType: !46, size: 128, align: 128, offset: 384)
!154 = !{!0, !7, !12, !17, !155}
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !2, line: 853, type: !157, isLocal: true, isDefinition: true)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 376, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 47)
!160 = !{!161, !162, !163, !164, !165, !166, !180, !181, !183, !185, !186, !187, !188, !189, !190, !191, !192, !194, !195, !218}
!161 = !DILocalVariable(name: "obj", arg: 1, scope: !19, file: !2, line: 491, type: !22)
!162 = !DILocalVariable(name: "keepSphere", arg: 2, scope: !19, file: !2, line: 491, type: !35)
!163 = !DILocalVariable(name: "grow", arg: 3, scope: !19, file: !2, line: 491, type: !35)
!164 = !DILocalVariable(name: "step", scope: !19, file: !2, line: 492, type: !46)
!165 = !DILocalVariable(name: "delta", scope: !19, file: !2, line: 493, type: !46)
!166 = !DILocalVariable(name: "ctx", scope: !19, file: !2, line: 494, type: !167)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColPushCtx", file: !24, line: 173, baseType: !168)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColPushCtx", file: !24, line: 168, size: 896, elements: !169)
!169 = !{!170, !171, !172, !179}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !168, file: !24, line: 169, baseType: !35, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !168, file: !24, line: 170, baseType: !74, size: 256, offset: 128)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !168, file: !24, line: 171, baseType: !173, size: 192, offset: 384)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColBox", file: !24, line: 43, baseType: !174)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColBox", file: !24, line: 40, size: 192, elements: !175)
!175 = !{!176, !178}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !174, file: !24, line: 41, baseType: !177, size: 96)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 96, elements: !151)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !174, file: !24, line: 42, baseType: !177, size: 96, offset: 96)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !168, file: !24, line: 172, baseType: !116, size: 256, offset: 640)
!180 = !DILocalVariable(name: "copy", scope: !19, file: !2, line: 495, type: !167)
!181 = !DILocalVariable(name: "body", scope: !19, file: !2, line: 496, type: !182)
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!183 = !DILocalVariable(name: "pose", scope: !19, file: !2, line: 497, type: !184)
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!185 = !DILocalVariable(name: "work", scope: !19, file: !2, line: 498, type: !102)
!186 = !DILocalVariable(name: "cur", scope: !19, file: !2, line: 499, type: !73)
!187 = !DILocalVariable(name: "prev", scope: !19, file: !2, line: 500, type: !73)
!188 = !DILocalVariable(name: "zone", scope: !19, file: !2, line: 501, type: !35)
!189 = !DILocalVariable(name: "steps", scope: !19, file: !2, line: 502, type: !35)
!190 = !DILocalVariable(name: "dist", scope: !19, file: !2, line: 503, type: !50)
!191 = !DILocalVariable(name: "r", scope: !19, file: !2, line: 504, type: !50)
!192 = !DILocalVariable(name: "id", scope: !193, file: !2, line: 563, type: !36)
!193 = distinct !DILexicalBlock(scope: !19, file: !2, line: 563, column: 5)
!194 = !DILocalVariable(name: "knock", scope: !193, file: !2, line: 563, type: !36)
!195 = !DILocalVariable(name: "e", scope: !196, file: !2, line: 563, type: !201)
!196 = distinct !DILexicalBlock(scope: !197, file: !2, line: 563, column: 237)
!197 = distinct !DILexicalBlock(scope: !198, file: !2, line: 563, column: 131)
!198 = distinct !DILexicalBlock(scope: !199, file: !2, line: 563, column: 105)
!199 = distinct !DILexicalBlock(scope: !200, file: !2, line: 563, column: 101)
!200 = distinct !DILexicalBlock(scope: !193, file: !2, line: 563, column: 88)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEvent", file: !202, line: 28, baseType: !203)
!202 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !202, line: 28, size: 416, elements: !204)
!204 = !{!205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !203, file: !202, line: 28, baseType: !36, size: 32)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !203, file: !202, line: 28, baseType: !36, size: 32, offset: 32)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !203, file: !202, line: 28, baseType: !36, size: 32, offset: 64)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !203, file: !202, line: 28, baseType: !36, size: 32, offset: 96)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 128)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 160)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 192)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 224)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 256)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 288)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 320)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 352)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !203, file: !202, line: 28, baseType: !51, size: 32, offset: 384)
!218 = !DILocalVariable(name: "h", scope: !196, file: !2, line: 563, type: !51)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 512, elements: !32)
!220 = !{i32 7, !"Dwarf Version", i32 4}
!221 = !{i32 2, !"Debug Info Version", i32 3}
!222 = !{i32 1, !"wchar_size", i32 2}
!223 = !{i32 8, !"PIC Level", i32 2}
!224 = !{i32 7, !"uwtable", i32 2}
!225 = !{i32 1, !"MaxTLSAlign", i32 65536}
!226 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!227 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!228 = distinct !DISubprogram(name: "Port_TerrainCollectStatic", scope: !2, file: !2, line: 106, type: !229, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !231, keyInstructions: true)
!229 = !DISubroutineType(types: !230)
!230 = !{null, !144, !144}
!231 = !{!232, !233, !234, !235}
!232 = !DILocalVariable(name: "state", arg: 1, scope: !228, file: !2, line: 106, type: !144)
!233 = !DILocalVariable(name: "input", arg: 2, scope: !228, file: !2, line: 106, type: !144)
!234 = !DILocalVariable(name: "i", scope: !228, file: !2, line: 107, type: !129)
!235 = !DILocalVariable(name: "n", scope: !228, file: !2, line: 107, type: !129)
!236 = !DILocation(line: 0, scope: !228)
!237 = !DILocation(line: 108, column: 6, scope: !238)
!238 = distinct !DILexicalBlock(scope: !228, file: !2, line: 108, column: 5)
!239 = !DILocation(line: 108, column: 6, scope: !238, atomGroup: 1, atomRank: 2)
!240 = !DILocation(line: 108, column: 5, scope: !238, atomGroup: 1, atomRank: 1)
!241 = !DILocation(line: 108, column: 25, scope: !228)
!242 = !DILocation(line: 108, column: 25, scope: !228, atomGroup: 3, atomRank: 2)
!243 = !DILocation(line: 108, column: 92, scope: !244, atomGroup: 4, atomRank: 1)
!244 = distinct !DILexicalBlock(scope: !228, file: !2, line: 108, column: 91)
!245 = !DILocation(line: 109, column: 54, scope: !246)
!246 = distinct !DILexicalBlock(scope: !228, file: !2, line: 109, column: 2)
!247 = !DILocation(line: 109, column: 65, scope: !246)
!248 = !DILocation(line: 109, column: 74, scope: !246)
!249 = !DILocation(line: 109, column: 18, scope: !246)
!250 = !DILocation(line: 109, column: 15, scope: !246, atomGroup: 9, atomRank: 2)
!251 = !DILocation(line: 109, column: 11, scope: !246, atomGroup: 7, atomRank: 1)
!252 = !DILocation(line: 109, column: 2, scope: !228, atomGroup: 8, atomRank: 1)
!253 = distinct !{!253, !254, !255}
!254 = !DILocation(line: 109, column: 2, scope: !228)
!255 = !DILocation(line: 109, column: 78, scope: !228)
!256 = !DILocation(line: 110, column: 1, scope: !228, atomGroup: 11, atomRank: 1)
!257 = !DISubprogram(name: "Port_TerrainCollectMesh", scope: !2, file: !2, line: 107, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{null, !144, !144, !144}
!260 = distinct !DISubprogram(name: "StgCol_SetModeAll", scope: !2, file: !2, line: 115, type: !261, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, keyInstructions: true)
!261 = !DISubroutineType(types: !262)
!262 = !{null}
!263 = !DILocation(line: 116, column: 17, scope: !260, atomGroup: 1, atomRank: 1)
!264 = !DILocation(line: 117, column: 1, scope: !260, atomGroup: 2, atomRank: 1)
!265 = distinct !DISubprogram(name: "StgCol_SetModeObjects", scope: !2, file: !2, line: 120, type: !261, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, keyInstructions: true)
!266 = !DILocation(line: 121, column: 17, scope: !265, atomGroup: 1, atomRank: 1)
!267 = !DILocation(line: 122, column: 1, scope: !265, atomGroup: 2, atomRank: 1)
!268 = distinct !DISubprogram(name: "StgCol_QueryZone", scope: !2, file: !2, line: 126, type: !269, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !308, keyInstructions: true)
!269 = !DISubroutineType(types: !270)
!270 = !{!35, !271, !283, !307, !144, !131}
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !272, size: 64)
!272 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColResult", file: !24, line: 148, baseType: !273)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColResult", file: !24, line: 141, size: 256, elements: !274)
!274 = !{!275, !276, !277, !278, !279, !282}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !273, file: !24, line: 142, baseType: !35, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !273, file: !24, line: 143, baseType: !35, size: 32, offset: 32)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !273, file: !24, line: 144, baseType: !35, size: 32, offset: 64)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !273, file: !24, line: 145, baseType: !35, size: 32, offset: 96)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "recMask", scope: !273, file: !24, line: 146, baseType: !280, size: 64, offset: 128)
!280 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !30, line: 20, baseType: !281)
!281 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "objMask", scope: !273, file: !24, line: 147, baseType: !280, size: 64, offset: 192)
!283 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 64)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColZone", file: !24, line: 123, baseType: !285)
!285 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColZone", file: !24, line: 112, size: 512, elements: !286)
!286 = !{!287, !288, !290, !291, !293, !294, !295, !304, !305, !306}
!287 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !285, file: !24, line: 113, baseType: !35, size: 32)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "mesh", scope: !285, file: !24, line: 114, baseType: !289, size: 32, offset: 32)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "nearCount", scope: !285, file: !24, line: 115, baseType: !35, size: 32, offset: 64)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !285, file: !24, line: 116, baseType: !292, size: 32, offset: 96)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !285, file: !24, line: 117, baseType: !35, size: 32, offset: 128)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "recCount", scope: !285, file: !24, line: 118, baseType: !35, size: 32, offset: 160)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "recs", scope: !285, file: !24, line: 119, baseType: !296, size: 32, offset: 192)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !297, size: 32)
!297 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColRec", file: !24, line: 109, baseType: !298)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColRec", file: !24, line: 104, size: 128, elements: !299)
!299 = !{!300, !301, !302, !303}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "broken", scope: !298, file: !24, line: 105, baseType: !35, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !298, file: !24, line: 106, baseType: !35, size: 32, offset: 32)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "mesh", scope: !298, file: !24, line: 107, baseType: !289, size: 32, offset: 64)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !298, file: !24, line: 108, baseType: !35, size: 32, offset: 96)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !285, file: !24, line: 120, baseType: !35, size: 32, offset: 224)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !285, file: !24, line: 121, baseType: !46, size: 128, align: 128, offset: 256)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !285, file: !24, line: 122, baseType: !46, size: 128, align: 128, offset: 384)
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 64)
!308 = !{!309, !310, !311, !312, !313, !314, !324, !325, !326, !330, !333}
!309 = !DILocalVariable(name: "res", arg: 1, scope: !268, file: !2, line: 126, type: !271)
!310 = !DILocalVariable(name: "zone", arg: 2, scope: !268, file: !2, line: 126, type: !283)
!311 = !DILocalVariable(name: "box", arg: 3, scope: !268, file: !2, line: 126, type: !307)
!312 = !DILocalVariable(name: "ctx", arg: 4, scope: !268, file: !2, line: 126, type: !144)
!313 = !DILocalVariable(name: "cb", arg: 5, scope: !268, file: !2, line: 126, type: !131)
!314 = !DILocalVariable(name: "objs", scope: !268, file: !2, line: 127, type: !315)
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !316, size: 32)
!316 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColObj", file: !24, line: 129, baseType: !317)
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColObj", file: !24, line: 126, size: 640, elements: !318)
!318 = !{!319, !320}
!319 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !317, file: !24, line: 127, baseType: !35, size: 32)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !317, file: !24, line: 128, baseType: !321, size: 608, offset: 32)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 608, elements: !322)
!322 = !{!323}
!323 = !DISubrange(count: 76)
!324 = !DILocalVariable(name: "recs", scope: !268, file: !2, line: 128, type: !296)
!325 = !DILocalVariable(name: "i", scope: !268, file: !2, line: 129, type: !35)
!326 = !DILocalVariable(name: "hit", scope: !327, file: !2, line: 134, type: !35)
!327 = distinct !DILexicalBlock(scope: !328, file: !2, line: 134, column: 9)
!328 = distinct !DILexicalBlock(scope: !329, file: !2, line: 132, column: 27)
!329 = distinct !DILexicalBlock(scope: !268, file: !2, line: 132, column: 9)
!330 = !DILocalVariable(name: "rec", scope: !331, file: !2, line: 149, type: !296)
!331 = distinct !DILexicalBlock(scope: !332, file: !2, line: 148, column: 42)
!332 = distinct !DILexicalBlock(scope: !268, file: !2, line: 148, column: 5)
!333 = !DILocalVariable(name: "touched", scope: !334, file: !2, line: 164, type: !35)
!334 = distinct !DILexicalBlock(scope: !331, file: !2, line: 164, column: 9)
!335 = !DILocation(line: 0, scope: !268)
!336 = !DILocation(line: 127, column: 39, scope: !268)
!337 = !DILocation(line: 127, column: 50, scope: !268)
!338 = !DILocation(line: 127, column: 50, scope: !268, atomGroup: 1, atomRank: 2)
!339 = !DILocation(line: 128, column: 45, scope: !268)
!340 = !DILocation(line: 128, column: 45, scope: !268, atomGroup: 2, atomRank: 2)
!341 = !DILocation(line: 131, column: 5, scope: !268)
!342 = !DILocation(line: 132, column: 9, scope: !329)
!343 = !DILocation(line: 132, column: 21, scope: !329, atomGroup: 3, atomRank: 2)
!344 = !DILocation(line: 132, column: 21, scope: !329, atomGroup: 3, atomRank: 1)
!345 = !DILocation(line: 133, column: 29, scope: !328)
!346 = !DILocation(line: 133, column: 29, scope: !328, atomGroup: 4, atomRank: 2)
!347 = !DILocation(line: 133, column: 21, scope: !328, atomGroup: 4, atomRank: 1)
!348 = !DILocation(line: 136, column: 31, scope: !327, atomGroup: 5, atomRank: 1)
!349 = !DILocation(line: 138, column: 29, scope: !327)
!350 = !DILocation(line: 138, column: 13, scope: !327, atomGroup: 6, atomRank: 2)
!351 = !DILocation(line: 0, scope: !327)
!352 = !DILocation(line: 140, column: 31, scope: !327, atomGroup: 7, atomRank: 1)
!353 = !DILocation(line: 141, column: 14, scope: !327)
!354 = !DILocation(line: 141, column: 12, scope: !327, atomGroup: 8, atomRank: 2)
!355 = !DILocation(line: 143, column: 13, scope: !356, atomGroup: 9, atomRank: 2)
!356 = distinct !DILexicalBlock(scope: !327, file: !2, line: 143, column: 13)
!357 = !DILocation(line: 143, column: 13, scope: !356, atomGroup: 9, atomRank: 1)
!358 = !DILocation(line: 144, column: 22, scope: !359, atomGroup: 10, atomRank: 1)
!359 = distinct !DILexicalBlock(scope: !356, file: !2, line: 143, column: 18)
!360 = !DILocation(line: 145, column: 18, scope: !359)
!361 = !DILocation(line: 145, column: 25, scope: !359, atomGroup: 11, atomRank: 1)
!362 = !DILocation(line: 146, column: 9, scope: !359)
!363 = !DILocation(line: 148, column: 27, scope: !332)
!364 = !DILocation(line: 148, column: 19, scope: !332, atomGroup: 68, atomRank: 1)
!365 = !DILocation(line: 148, column: 5, scope: !268, atomGroup: 69, atomRank: 1)
!366 = !DILocation(line: 149, column: 43, scope: !331, atomGroup: 15, atomRank: 2)
!367 = !DILocation(line: 0, scope: !331)
!368 = !DILocation(line: 151, column: 18, scope: !369)
!369 = distinct !DILexicalBlock(scope: !331, file: !2, line: 151, column: 13)
!370 = !DILocation(line: 151, column: 13, scope: !369, atomGroup: 16, atomRank: 2)
!371 = !DILocation(line: 0, scope: !369)
!372 = !DILocation(line: 151, column: 13, scope: !369, atomGroup: 16, atomRank: 1)
!373 = !DILocation(line: 152, column: 17, scope: !374, atomGroup: 17, atomRank: 1)
!374 = distinct !DILexicalBlock(scope: !375, file: !2, line: 152, column: 17)
!375 = distinct !DILexicalBlock(scope: !369, file: !2, line: 151, column: 26)
!376 = !DILocation(line: 159, column: 38, scope: !377, atomGroup: 21, atomRank: 1)
!377 = distinct !DILexicalBlock(scope: !378, file: !2, line: 159, column: 17)
!378 = distinct !DILexicalBlock(scope: !369, file: !2, line: 158, column: 16)
!379 = !DILocation(line: 163, column: 28, scope: !331)
!380 = !DILocation(line: 163, column: 28, scope: !331, atomGroup: 23, atomRank: 2)
!381 = !DILocation(line: 163, column: 21, scope: !331, atomGroup: 23, atomRank: 1)
!382 = !DILocation(line: 168, column: 37, scope: !334)
!383 = !DILocation(line: 168, column: 43, scope: !334, atomGroup: 24, atomRank: 3)
!384 = !DILocation(line: 168, column: 43, scope: !334, atomGroup: 24, atomRank: 2)
!385 = !DILocation(line: 168, column: 31, scope: !334, atomGroup: 24, atomRank: 1)
!386 = !DILocation(line: 170, column: 33, scope: !334)
!387 = !DILocation(line: 170, column: 17, scope: !334, atomGroup: 25, atomRank: 2)
!388 = !DILocation(line: 0, scope: !334)
!389 = !DILocation(line: 172, column: 31, scope: !334, atomGroup: 26, atomRank: 1)
!390 = !DILocation(line: 174, column: 13, scope: !391, atomGroup: 27, atomRank: 2)
!391 = distinct !DILexicalBlock(scope: !334, file: !2, line: 174, column: 13)
!392 = !DILocation(line: 174, column: 13, scope: !391, atomGroup: 27, atomRank: 1)
!393 = !DILocation(line: 175, column: 33, scope: !394)
!394 = distinct !DILexicalBlock(scope: !391, file: !2, line: 174, column: 22)
!395 = !DILocation(line: 175, column: 26, scope: !394)
!396 = !DILocation(line: 175, column: 26, scope: !394, atomGroup: 28, atomRank: 2)
!397 = !DILocation(line: 175, column: 26, scope: !394, atomGroup: 28, atomRank: 1)
!398 = !DILocation(line: 176, column: 22, scope: !394, atomGroup: 29, atomRank: 1)
!399 = !DILocation(line: 177, column: 22, scope: !394, atomGroup: 30, atomRank: 1)
!400 = !DILocation(line: 178, column: 23, scope: !401)
!401 = distinct !DILexicalBlock(scope: !394, file: !2, line: 178, column: 17)
!402 = !DILocation(line: 178, column: 18, scope: !401, atomGroup: 31, atomRank: 2)
!403 = !DILocation(line: 178, column: 17, scope: !401, atomGroup: 31, atomRank: 1)
!404 = !DILocation(line: 179, column: 26, scope: !405, atomGroup: 32, atomRank: 1)
!405 = distinct !DILexicalBlock(scope: !401, file: !2, line: 178, column: 31)
!406 = !DILocation(line: 180, column: 45, scope: !405)
!407 = !DILocation(line: 180, column: 37, scope: !405)
!408 = !DILocation(line: 180, column: 30, scope: !405)
!409 = !DILocation(line: 180, column: 30, scope: !405, atomGroup: 33, atomRank: 2)
!410 = !DILocation(line: 180, column: 30, scope: !405, atomGroup: 33, atomRank: 1)
!411 = !DILocation(line: 181, column: 13, scope: !405)
!412 = !DILocation(line: 148, column: 38, scope: !332, atomGroup: 34, atomRank: 2)
!413 = !DILocation(line: 148, column: 19, scope: !332, atomGroup: 13, atomRank: 1)
!414 = !DILocation(line: 148, column: 5, scope: !268, atomGroup: 14, atomRank: 1)
!415 = distinct !{!415, !416, !417}
!416 = !DILocation(line: 148, column: 5, scope: !268)
!417 = !DILocation(line: 184, column: 5, scope: !268)
!418 = !DILocation(line: 185, column: 17, scope: !268, atomGroup: 37, atomRank: 2)
!419 = !DILocation(line: 185, column: 5, scope: !268, atomGroup: 37, atomRank: 1)
!420 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 36, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!421 = !DISubroutineType(types: !422)
!422 = !{!144, !144, !35, !128}
!423 = !DISubprogram(name: "ColMesh_WalkBox", scope: !2, file: !2, line: 48, type: !424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubroutineType(types: !425)
!425 = !{!35, !144, !307, !144, !131}
!426 = !DISubprogram(name: "ColMesh_TerrainWalls", scope: !2, file: !2, line: 111, type: !427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubroutineType(types: !428)
!428 = !{!35, !307, !144, !131}
!429 = distinct !DISubprogram(name: "StgCol_FirstBit", scope: !2, file: !2, line: 189, type: !430, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !432, keyInstructions: true)
!430 = !DISubroutineType(types: !431)
!431 = !{!35, !280}
!432 = !{!433, !434}
!433 = !DILocalVariable(name: "mask", arg: 1, scope: !429, file: !2, line: 189, type: !280)
!434 = !DILocalVariable(name: "i", scope: !429, file: !2, line: 190, type: !35)
!435 = !DILocation(line: 0, scope: !429)
!436 = !DILocation(line: 192, column: 5, scope: !429, atomGroup: 71, atomRank: 1)
!437 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 4, atomRank: 2)
!438 = distinct !DILexicalBlock(scope: !439, file: !2, line: 193, column: 13)
!439 = distinct !DILexicalBlock(scope: !440, file: !2, line: 192, column: 30)
!440 = distinct !DILexicalBlock(scope: !429, file: !2, line: 192, column: 5)
!441 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 4, atomRank: 1)
!442 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 109, atomRank: 2)
!443 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 109, atomRank: 1)
!444 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 113, atomRank: 2)
!445 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 113, atomRank: 1)
!446 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 117, atomRank: 2)
!447 = !DILocation(line: 193, column: 25, scope: !438, atomGroup: 117, atomRank: 1)
!448 = !DILocation(line: 192, column: 26, scope: !440, atomGroup: 118, atomRank: 2)
!449 = !DILocation(line: 192, column: 19, scope: !440, atomGroup: 119, atomRank: 1)
!450 = !DILocation(line: 192, column: 5, scope: !429, atomGroup: 120, atomRank: 1)
!451 = distinct !{!451, !452, !453}
!452 = !DILocation(line: 192, column: 5, scope: !429)
!453 = !DILocation(line: 196, column: 5, scope: !429)
!454 = !DILocation(line: 198, column: 1, scope: !429, atomGroup: 9, atomRank: 1)
!455 = distinct !DISubprogram(name: "StgCol_SweepCb", scope: !2, file: !2, line: 201, type: !456, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !480, keyInstructions: true)
!456 = !DISubroutineType(types: !457)
!457 = !{!35, !135, !458}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !459, size: 64)
!459 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSweepCtx", file: !24, line: 165, baseType: !460)
!460 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSweepCtx", file: !24, line: 153, size: 1920, elements: !461)
!461 = !{!462, !470, !471, !472, !473, !474, !475, !476, !477, !478, !479}
!462 = !DIDerivedType(tag: DW_TAG_member, name: "seg", scope: !460, file: !24, line: 154, baseType: !463, size: 384)
!463 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSweep", file: !24, line: 71, baseType: !464)
!464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSweep", file: !24, line: 66, size: 384, elements: !465)
!465 = !{!466, !467, !468, !469}
!466 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !464, file: !24, line: 67, baseType: !46, size: 128, align: 128)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !464, file: !24, line: 68, baseType: !46, size: 128, align: 128, offset: 128)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !464, file: !24, line: 69, baseType: !50, size: 32, offset: 256)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !464, file: !24, line: 70, baseType: !177, size: 96, offset: 288)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !460, file: !24, line: 155, baseType: !74, size: 256, offset: 384)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !460, file: !24, line: 156, baseType: !46, size: 128, align: 128, offset: 640)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !460, file: !24, line: 157, baseType: !46, size: 128, align: 128, offset: 768)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !460, file: !24, line: 158, baseType: !50, size: 32, offset: 896)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !460, file: !24, line: 159, baseType: !177, size: 96, offset: 928)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !460, file: !24, line: 160, baseType: !50, size: 32, offset: 1024)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !460, file: !24, line: 161, baseType: !177, size: 96, offset: 1056)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !460, file: !24, line: 162, baseType: !46, size: 128, align: 128, offset: 1152)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "tri", scope: !460, file: !24, line: 163, baseType: !146, size: 512, offset: 1280)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !460, file: !24, line: 164, baseType: !35, size: 32, offset: 1792)
!480 = !{!481, !482, !483, !484, !485, !486, !488, !489}
!481 = !DILocalVariable(name: "node", arg: 1, scope: !455, file: !2, line: 201, type: !135)
!482 = !DILocalVariable(name: "ctx", arg: 2, scope: !455, file: !2, line: 201, type: !458)
!483 = !DILocalVariable(name: "tri", scope: !455, file: !2, line: 202, type: !146)
!484 = !DILocalVariable(name: "pos", scope: !455, file: !2, line: 203, type: !46)
!485 = !DILocalVariable(name: "dist", scope: !455, file: !2, line: 204, type: !50)
!486 = !DILocalVariable(name: "poly", scope: !455, file: !2, line: 205, type: !487)
!487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!488 = !DILocalVariable(name: "mesh", scope: !455, file: !2, line: 206, type: !289)
!489 = !DILocalVariable(name: "idx", scope: !455, file: !2, line: 207, type: !35)
!490 = distinct !DIAssignID()
!491 = !DILocation(line: 0, scope: !455)
!492 = distinct !DIAssignID()
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 202, column: 5, scope: !455)
!495 = !DILocation(line: 203, column: 5, scope: !455)
!496 = !DILocation(line: 204, column: 5, scope: !455)
!497 = !DILocation(line: 209, column: 5, scope: !455)
!498 = !DILocation(line: 210, column: 17, scope: !455)
!499 = !DILocation(line: 210, column: 17, scope: !455, atomGroup: 1, atomRank: 2)
!500 = !DILocation(line: 211, column: 12, scope: !455, atomGroup: 2, atomRank: 2)
!501 = !DILocation(line: 212, column: 9, scope: !455)
!502 = !DILocation(line: 212, column: 11, scope: !455, atomGroup: 3, atomRank: 1)
!503 = distinct !DIAssignID()
!504 = !DILocation(line: 213, column: 28, scope: !455)
!505 = !DILocation(line: 213, column: 12, scope: !455, atomGroup: 4, atomRank: 3)
!506 = !DILocation(line: 213, column: 12, scope: !455, atomGroup: 4, atomRank: 2)
!507 = !DILocation(line: 214, column: 15, scope: !508)
!508 = distinct !DILexicalBlock(scope: !455, file: !2, line: 214, column: 9)
!509 = !DILocation(line: 214, column: 21, scope: !508)
!510 = !DILocation(line: 214, column: 21, scope: !508, atomGroup: 5, atomRank: 2)
!511 = !DILocation(line: 214, column: 21, scope: !508, atomGroup: 5, atomRank: 1)
!512 = !DILocation(line: 217, column: 26, scope: !455)
!513 = !DILocation(line: 217, column: 57, scope: !455)
!514 = !DILocation(line: 217, column: 68, scope: !455)
!515 = !DILocation(line: 217, column: 5, scope: !455)
!516 = !DILocation(line: 218, column: 20, scope: !455)
!517 = !DILocation(line: 218, column: 32, scope: !455)
!518 = !DILocation(line: 218, column: 25, scope: !455)
!519 = !DILocation(line: 218, column: 5, scope: !455)
!520 = !DILocation(line: 219, column: 9, scope: !521)
!521 = distinct !DILexicalBlock(scope: !455, file: !2, line: 219, column: 9)
!522 = !DILocation(line: 219, column: 9, scope: !521, atomGroup: 7, atomRank: 2)
!523 = !DILocation(line: 219, column: 9, scope: !521, atomGroup: 7, atomRank: 1)
!524 = !DILocation(line: 220, column: 13, scope: !525)
!525 = distinct !DILexicalBlock(scope: !526, file: !2, line: 220, column: 13)
!526 = distinct !DILexicalBlock(scope: !521, file: !2, line: 219, column: 51)
!527 = !DILocation(line: 220, column: 25, scope: !525)
!528 = !DILocation(line: 220, column: 18, scope: !525, atomGroup: 8, atomRank: 2)
!529 = !DILocation(line: 220, column: 18, scope: !525, atomGroup: 8, atomRank: 1)
!530 = !DILocation(line: 221, column: 23, scope: !531, atomGroup: 9, atomRank: 1)
!531 = distinct !DILexicalBlock(scope: !525, file: !2, line: 220, column: 31)
!532 = !DILocation(line: 222, column: 18, scope: !531)
!533 = !DILocation(line: 222, column: 22, scope: !531, atomGroup: 10, atomRank: 1)
!534 = !DILocation(line: 223, column: 29, scope: !531)
!535 = !DILocation(line: 223, column: 13, scope: !531)
!536 = !DILocation(line: 224, column: 18, scope: !531)
!537 = !DILocation(line: 224, column: 24, scope: !531, atomGroup: 11, atomRank: 1)
!538 = !DILocation(line: 225, column: 13, scope: !531, atomGroup: 12, atomRank: 1)
!539 = !DILocation(line: 229, column: 1, scope: !455)
!540 = !DILocation(line: 229, column: 1, scope: !455, atomGroup: 14, atomRank: 1)
!541 = !DISubprogram(name: "ColMesh_GetPoly", scope: !2, file: !2, line: 49, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{!544, !144, !35}
!544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 64)
!545 = !DISubprogram(name: "ColMesh_GetPolyVerts", scope: !2, file: !2, line: 50, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!546 = !DISubroutineType(types: !547)
!547 = !{null, !144, !544, !548, !548, !548}
!548 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!549 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 40, type: !550, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubroutineType(types: !551)
!551 = !{null, !548, !548}
!552 = !DISubprogram(name: "ColSweep_TestTri", scope: !2, file: !2, line: 65, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DISubroutineType(types: !554)
!554 = !{!35, !458, !555, !548, !556}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64)
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!557 = distinct !DISubprogram(name: "StgCol_TraceSphere", scope: !2, file: !2, line: 233, type: !558, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !561, keyInstructions: true)
!558 = !DISubroutineType(types: !559)
!559 = !{!35, !35, !560, !548, !556, !555}
!560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !463, size: 64)
!561 = !{!562, !563, !564, !565, !566, !567, !568, !569, !570, !571, !573}
!562 = !DILocalVariable(name: "zoneIdx", arg: 1, scope: !557, file: !2, line: 233, type: !35)
!563 = !DILocalVariable(name: "seg", arg: 2, scope: !557, file: !2, line: 233, type: !560)
!564 = !DILocalVariable(name: "hitPos", arg: 3, scope: !557, file: !2, line: 233, type: !548)
!565 = !DILocalVariable(name: "frac", arg: 4, scope: !557, file: !2, line: 233, type: !556)
!566 = !DILocalVariable(name: "tri", arg: 5, scope: !557, file: !2, line: 233, type: !555)
!567 = !DILocalVariable(name: "box", scope: !557, file: !2, line: 234, type: !173)
!568 = !DILocalVariable(name: "ctx", scope: !557, file: !2, line: 235, type: !459)
!569 = !DILocalVariable(name: "res", scope: !557, file: !2, line: 236, type: !272)
!570 = !DILocalVariable(name: "dir", scope: !557, file: !2, line: 237, type: !46)
!571 = !DILocalVariable(name: "tmp", scope: !557, file: !2, line: 238, type: !572)
!572 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 256, align: 128, elements: !82)
!573 = !DILocalVariable(name: "zone", scope: !557, file: !2, line: 239, type: !574)
!574 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !284, size: 32)
!575 = distinct !DIAssignID()
!576 = !DILocation(line: 0, scope: !557)
!577 = distinct !DIAssignID()
!578 = distinct !DIAssignID()
!579 = distinct !DIAssignID()
!580 = distinct !DIAssignID()
!581 = !DILocation(line: 234, column: 5, scope: !557)
!582 = !DILocation(line: 235, column: 5, scope: !557)
!583 = !DILocation(line: 236, column: 5, scope: !557)
!584 = !DILocation(line: 237, column: 5, scope: !557)
!585 = !DILocation(line: 238, column: 5, scope: !557)
!586 = !DILocation(line: 239, column: 40, scope: !557, atomGroup: 1, atomRank: 3)
!587 = !DILocation(line: 241, column: 5, scope: !557)
!588 = !DILocation(line: 242, column: 5, scope: !557)
!589 = !DILocation(line: 243, column: 15, scope: !557, atomGroup: 2, atomRank: 1)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 244, column: 5, scope: !557)
!592 = !DILocation(line: 245, column: 24, scope: !557)
!593 = !DILocation(line: 245, column: 33, scope: !557)
!594 = !DILocation(line: 245, column: 26, scope: !557)
!595 = !DILocation(line: 245, column: 40, scope: !557)
!596 = !DILocation(line: 245, column: 17, scope: !557)
!597 = !DILocation(line: 245, column: 17, scope: !557, atomGroup: 3, atomRank: 2)
!598 = !DILocation(line: 245, column: 17, scope: !557, atomGroup: 3, atomRank: 1)
!599 = distinct !DIAssignID()
!600 = !DILocation(line: 246, column: 24, scope: !557)
!601 = !DILocation(line: 246, column: 26, scope: !557)
!602 = !DILocation(line: 246, column: 40, scope: !557)
!603 = !DILocation(line: 246, column: 15, scope: !557)
!604 = !DILocation(line: 246, column: 17, scope: !557)
!605 = !DILocation(line: 246, column: 17, scope: !557, atomGroup: 4, atomRank: 2)
!606 = !DILocation(line: 246, column: 17, scope: !557, atomGroup: 4, atomRank: 1)
!607 = distinct !DIAssignID()
!608 = !DILocation(line: 247, column: 24, scope: !557)
!609 = !DILocation(line: 247, column: 26, scope: !557)
!610 = !DILocation(line: 247, column: 40, scope: !557)
!611 = !DILocation(line: 247, column: 15, scope: !557)
!612 = !DILocation(line: 247, column: 17, scope: !557)
!613 = !DILocation(line: 247, column: 17, scope: !557, atomGroup: 5, atomRank: 2)
!614 = !DILocation(line: 247, column: 17, scope: !557, atomGroup: 5, atomRank: 1)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 248, column: 20, scope: !557)
!617 = !DILocation(line: 248, column: 5, scope: !557)
!618 = !DILocation(line: 249, column: 33, scope: !557)
!619 = !DILocation(line: 249, column: 33, scope: !557, atomGroup: 6, atomRank: 2)
!620 = !DILocation(line: 249, column: 16, scope: !557)
!621 = !DILocation(line: 249, column: 23, scope: !557, atomGroup: 6, atomRank: 1)
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 250, column: 42, scope: !557, atomGroup: 7, atomRank: 2)
!624 = !DILocation(line: 250, column: 16, scope: !557)
!625 = !DILocation(line: 250, column: 25, scope: !557, atomGroup: 7, atomRank: 1)
!626 = distinct !DIAssignID()
!627 = !DILocation(line: 251, column: 19, scope: !557)
!628 = !DILocation(line: 251, column: 35, scope: !557)
!629 = !DILocation(line: 251, column: 5, scope: !557)
!630 = !DILocation(line: 252, column: 29, scope: !557)
!631 = !DILocation(line: 252, column: 18, scope: !557, atomGroup: 8, atomRank: 2)
!632 = !DILocation(line: 252, column: 9, scope: !557)
!633 = !DILocation(line: 252, column: 16, scope: !557, atomGroup: 8, atomRank: 1)
!634 = distinct !DIAssignID()
!635 = !DILocation(line: 253, column: 20, scope: !636, atomGroup: 9, atomRank: 2)
!636 = distinct !DILexicalBlock(scope: !557, file: !2, line: 253, column: 9)
!637 = !DILocation(line: 0, scope: !636)
!638 = !DILocation(line: 253, column: 20, scope: !636, atomGroup: 9, atomRank: 1)
!639 = !DILocation(line: 254, column: 56, scope: !640)
!640 = distinct !DILexicalBlock(scope: !636, file: !2, line: 253, column: 30)
!641 = !DILocation(line: 254, column: 9, scope: !640)
!642 = !DILocation(line: 255, column: 5, scope: !640)
!643 = !DILocation(line: 256, column: 9, scope: !644)
!644 = distinct !DILexicalBlock(scope: !636, file: !2, line: 255, column: 12)
!645 = !DILocation(line: 258, column: 20, scope: !557, atomGroup: 10, atomRank: 2)
!646 = !DILocation(line: 258, column: 9, scope: !557)
!647 = !DILocation(line: 258, column: 14, scope: !557, atomGroup: 10, atomRank: 1)
!648 = distinct !DIAssignID()
!649 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !650, atomGroup: 1, atomRank: 1)
!650 = distinct !DILocation(line: 259, column: 5, scope: !557)
!651 = !DILocation(line: 260, column: 9, scope: !652)
!652 = distinct !DILexicalBlock(scope: !557, file: !2, line: 260, column: 9)
!653 = !DILocation(line: 260, column: 9, scope: !652, atomGroup: 11, atomRank: 2)
!654 = !DILocation(line: 260, column: 9, scope: !652, atomGroup: 11, atomRank: 1)
!655 = !DILocation(line: 261, column: 18, scope: !656, atomGroup: 12, atomRank: 2)
!656 = distinct !DILexicalBlock(scope: !657, file: !2, line: 261, column: 13)
!657 = distinct !DILexicalBlock(scope: !652, file: !2, line: 260, column: 77)
!658 = !DILocation(line: 261, column: 18, scope: !656, atomGroup: 12, atomRank: 1)
!659 = !DILocation(line: 262, column: 21, scope: !660)
!660 = distinct !DILexicalBlock(scope: !661, file: !2, line: 262, column: 17)
!661 = distinct !DILexicalBlock(scope: !656, file: !2, line: 261, column: 24)
!662 = !DILocation(line: 262, column: 28, scope: !660, atomGroup: 13, atomRank: 2)
!663 = !DILocation(line: 262, column: 28, scope: !660, atomGroup: 13, atomRank: 1)
!664 = !DILocation(line: 263, column: 29, scope: !665)
!665 = distinct !DILexicalBlock(scope: !660, file: !2, line: 262, column: 38)
!666 = !DILocation(line: 263, column: 34, scope: !665, atomGroup: 14, atomRank: 2)
!667 = !DILocation(line: 264, column: 13, scope: !665)
!668 = !DILocation(line: 0, scope: !660)
!669 = !DILocation(line: 268, column: 17, scope: !670, atomGroup: 16, atomRank: 2)
!670 = distinct !DILexicalBlock(scope: !657, file: !2, line: 268, column: 13)
!671 = !DILocation(line: 268, column: 17, scope: !670, atomGroup: 16, atomRank: 1)
!672 = !DILocation(line: 269, column: 24, scope: !673)
!673 = distinct !DILexicalBlock(scope: !670, file: !2, line: 268, column: 23)
!674 = !DILocation(line: 269, column: 24, scope: !673, atomGroup: 17, atomRank: 1)
!675 = !DILocation(line: 270, column: 9, scope: !673)
!676 = !DILocation(line: 271, column: 32, scope: !657)
!677 = !DILocation(line: 271, column: 9, scope: !657)
!678 = !DILocation(line: 272, column: 9, scope: !657, atomGroup: 18, atomRank: 1)
!679 = !DILocation(line: 275, column: 1, scope: !557)
!680 = !DILocation(line: 275, column: 1, scope: !557, atomGroup: 20, atomRank: 1)
!681 = !DISubprogram(name: "BtlStage_GetZone", scope: !2, file: !2, line: 83, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{!283, !35}
!684 = !DISubprogram(name: "ColBounds_OfCapsule", scope: !2, file: !2, line: 68, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DISubroutineType(types: !686)
!686 = !{null, !307, !560}
!687 = !DISubprogram(name: "ColCapsule_GetLongSegDir", scope: !2, file: !2, line: 72, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{null, !548, !548, !458}
!690 = !DISubprogram(name: "Vec3_Sub", scope: !2, file: !2, line: 42, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubroutineType(types: !692)
!692 = !{null, !548, !548, !548}
!693 = !DISubprogram(name: "Port_sqrtf", scope: !2, file: !2, line: 37, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{!51, !50}
!696 = !DISubprogram(name: "Vec3_Dot", scope: !2, file: !2, line: 44, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{!50, !548, !548}
!699 = !DISubprogram(name: "Vec3_Scale", scope: !2, file: !2, line: 43, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{null, !548, !548, !50}
!702 = distinct !DISubprogram(name: "StgCol_SplitStep", scope: !2, file: !2, line: 280, type: !703, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !705, keyInstructions: true)
!703 = !DISubroutineType(types: !704)
!704 = !{!35, !548, !548, !50, !50}
!705 = !{!706, !707, !708, !709, !710, !711}
!706 = !DILocalVariable(name: "out", arg: 1, scope: !702, file: !2, line: 280, type: !548)
!707 = !DILocalVariable(name: "delta", arg: 2, scope: !702, file: !2, line: 280, type: !548)
!708 = !DILocalVariable(name: "radius", arg: 3, scope: !702, file: !2, line: 280, type: !50)
!709 = !DILocalVariable(name: "dist", arg: 4, scope: !702, file: !2, line: 280, type: !50)
!710 = !DILocalVariable(name: "n", scope: !702, file: !2, line: 281, type: !35)
!711 = !DILocalVariable(name: "scale", scope: !702, file: !2, line: 282, type: !50)
!712 = !DILocation(line: 0, scope: !702)
!713 = !DILocation(line: 281, column: 28, scope: !702)
!714 = !DILocation(line: 281, column: 18, scope: !702, atomGroup: 1, atomRank: 3)
!715 = !DILocation(line: 281, column: 13, scope: !702, atomGroup: 1, atomRank: 2)
!716 = !DILocation(line: 285, column: 15, scope: !717, atomGroup: 3, atomRank: 2)
!717 = distinct !DILexicalBlock(scope: !718, file: !2, line: 285, column: 13)
!718 = distinct !DILexicalBlock(scope: !702, file: !2, line: 284, column: 8)
!719 = !DILocation(line: 285, column: 15, scope: !717, atomGroup: 3, atomRank: 1)
!720 = !DILocation(line: 286, column: 13, scope: !721)
!721 = distinct !DILexicalBlock(scope: !717, file: !2, line: 285, column: 21)
!722 = !DILocation(line: 287, column: 13, scope: !721, atomGroup: 4, atomRank: 1)
!723 = !DILocation(line: 289, column: 10, scope: !718, atomGroup: 5, atomRank: 2)
!724 = !DILocation(line: 290, column: 18, scope: !718)
!725 = !DILocation(line: 290, column: 15, scope: !718, atomGroup: 6, atomRank: 2)
!726 = !DILocation(line: 291, column: 9, scope: !718)
!727 = !DILocation(line: 293, column: 5, scope: !702, atomGroup: 7, atomRank: 1)
!728 = !DILocation(line: 294, column: 1, scope: !702, atomGroup: 8, atomRank: 1)
!729 = distinct !DISubprogram(name: "StgCol_StepSphere", scope: !2, file: !2, line: 297, type: !730, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !733, keyInstructions: true)
!730 = !DISubroutineType(types: !731)
!731 = !{null, !732, !307, !548}
!732 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!733 = !{!734, !735, !736, !737}
!734 = !DILocalVariable(name: "sphere", arg: 1, scope: !729, file: !2, line: 297, type: !732)
!735 = !DILocalVariable(name: "box", arg: 2, scope: !729, file: !2, line: 297, type: !307)
!736 = !DILocalVariable(name: "step", arg: 3, scope: !729, file: !2, line: 297, type: !548)
!737 = !DILocalVariable(name: "ext", scope: !729, file: !2, line: 298, type: !46)
!738 = distinct !DIAssignID()
!739 = !DILocation(line: 0, scope: !729)
!740 = !DILocation(line: 298, column: 5, scope: !729)
!741 = !DILocation(line: 300, column: 5, scope: !729)
!742 = !DILocation(line: 301, column: 37, scope: !729)
!743 = !DILocation(line: 301, column: 44, scope: !729, atomGroup: 1, atomRank: 2)
!744 = !DILocation(line: 301, column: 27, scope: !729, atomGroup: 3, atomRank: 1)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 301, column: 17, scope: !729)
!747 = !DILocation(line: 301, column: 19, scope: !729, atomGroup: 2, atomRank: 1)
!748 = distinct !DIAssignID()
!749 = !DILocation(line: 301, column: 9, scope: !729)
!750 = !DILocation(line: 301, column: 11, scope: !729, atomGroup: 1, atomRank: 1)
!751 = distinct !DIAssignID()
!752 = !DILocation(line: 302, column: 5, scope: !729)
!753 = !DILocation(line: 303, column: 1, scope: !729)
!754 = !DILocation(line: 303, column: 1, scope: !729, atomGroup: 4, atomRank: 1)
!755 = !DISubprogram(name: "Vec4_Add", scope: !2, file: !2, line: 41, type: !691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = !DISubprogram(name: "ColBox_SetCenterHalf", scope: !2, file: !2, line: 55, type: !757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = !DISubroutineType(types: !758)
!758 = !{null, !307, !548, !548}
!759 = distinct !DISubprogram(name: "StgCol_PushSphere", scope: !2, file: !2, line: 306, type: !730, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !760, keyInstructions: true)
!760 = !{!761, !762, !763, !764, !765, !766, !767}
!761 = !DILocalVariable(name: "sphere", arg: 1, scope: !759, file: !2, line: 306, type: !732)
!762 = !DILocalVariable(name: "box", arg: 2, scope: !759, file: !2, line: 306, type: !307)
!763 = !DILocalVariable(name: "point", arg: 3, scope: !759, file: !2, line: 306, type: !548)
!764 = !DILocalVariable(name: "d", scope: !759, file: !2, line: 307, type: !46)
!765 = !DILocalVariable(name: "push", scope: !759, file: !2, line: 308, type: !46)
!766 = !DILocalVariable(name: "ext", scope: !759, file: !2, line: 309, type: !46)
!767 = !DILocalVariable(name: "len", scope: !759, file: !2, line: 310, type: !50)
!768 = distinct !DIAssignID()
!769 = !DILocation(line: 0, scope: !759)
!770 = distinct !DIAssignID()
!771 = distinct !DIAssignID()
!772 = !DILocation(line: 307, column: 5, scope: !759)
!773 = !DILocation(line: 308, column: 5, scope: !759)
!774 = !DILocation(line: 309, column: 5, scope: !759)
!775 = !DILocation(line: 312, column: 5, scope: !759)
!776 = !DILocation(line: 313, column: 22, scope: !759)
!777 = !DILocation(line: 313, column: 11, scope: !759, atomGroup: 1, atomRank: 2)
!778 = !DILocation(line: 314, column: 36, scope: !759)
!779 = !DILocation(line: 314, column: 43, scope: !759)
!780 = !DILocation(line: 314, column: 50, scope: !759)
!781 = !DILocation(line: 314, column: 5, scope: !759)
!782 = !DILocation(line: 315, column: 5, scope: !759)
!783 = !DILocation(line: 316, column: 37, scope: !759)
!784 = !DILocation(line: 316, column: 44, scope: !759, atomGroup: 2, atomRank: 2)
!785 = !DILocation(line: 316, column: 27, scope: !759, atomGroup: 4, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 316, column: 17, scope: !759)
!788 = !DILocation(line: 316, column: 19, scope: !759, atomGroup: 3, atomRank: 1)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 316, column: 9, scope: !759)
!791 = !DILocation(line: 316, column: 11, scope: !759, atomGroup: 2, atomRank: 1)
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 317, column: 5, scope: !759)
!794 = !DILocation(line: 318, column: 1, scope: !759)
!795 = !DILocation(line: 318, column: 1, scope: !759, atomGroup: 5, atomRank: 1)
!796 = distinct !DISubprogram(name: "StgCol_PushCb", scope: !2, file: !2, line: 322, type: !797, scopeLine: 322, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !800, keyInstructions: true)
!797 = !DISubroutineType(types: !798)
!798 = !{!35, !135, !799}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 64)
!800 = !{!801, !802, !803, !804, !805, !806, !807}
!801 = !DILocalVariable(name: "node", arg: 1, scope: !796, file: !2, line: 322, type: !135)
!802 = !DILocalVariable(name: "ctx", arg: 2, scope: !796, file: !2, line: 322, type: !799)
!803 = !DILocalVariable(name: "tri", scope: !796, file: !2, line: 323, type: !146)
!804 = !DILocalVariable(name: "pos", scope: !796, file: !2, line: 324, type: !46)
!805 = !DILocalVariable(name: "poly", scope: !796, file: !2, line: 325, type: !487)
!806 = !DILocalVariable(name: "mesh", scope: !796, file: !2, line: 326, type: !289)
!807 = !DILocalVariable(name: "idx", scope: !796, file: !2, line: 327, type: !35)
!808 = distinct !DIAssignID()
!809 = !DILocation(line: 0, scope: !796)
!810 = distinct !DIAssignID()
!811 = !DILocation(line: 323, column: 5, scope: !796)
!812 = !DILocation(line: 324, column: 5, scope: !796)
!813 = !DILocation(line: 329, column: 5, scope: !796)
!814 = !DILocation(line: 330, column: 17, scope: !796)
!815 = !DILocation(line: 330, column: 17, scope: !796, atomGroup: 1, atomRank: 2)
!816 = !DILocation(line: 331, column: 12, scope: !796, atomGroup: 2, atomRank: 2)
!817 = !DILocation(line: 332, column: 9, scope: !796)
!818 = !DILocation(line: 332, column: 11, scope: !796, atomGroup: 3, atomRank: 1)
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 333, column: 28, scope: !796)
!821 = !DILocation(line: 333, column: 12, scope: !796, atomGroup: 4, atomRank: 3)
!822 = !DILocation(line: 333, column: 12, scope: !796, atomGroup: 4, atomRank: 2)
!823 = !DILocation(line: 334, column: 15, scope: !824)
!824 = distinct !DILexicalBlock(scope: !796, file: !2, line: 334, column: 9)
!825 = !DILocation(line: 334, column: 21, scope: !824)
!826 = !DILocation(line: 334, column: 21, scope: !824, atomGroup: 5, atomRank: 2)
!827 = !DILocation(line: 334, column: 21, scope: !824, atomGroup: 5, atomRank: 1)
!828 = !DILocation(line: 337, column: 26, scope: !796)
!829 = !DILocation(line: 337, column: 57, scope: !796)
!830 = !DILocation(line: 337, column: 68, scope: !796)
!831 = !DILocation(line: 337, column: 5, scope: !796)
!832 = !DILocation(line: 338, column: 20, scope: !796)
!833 = !DILocation(line: 338, column: 32, scope: !796)
!834 = !DILocation(line: 338, column: 25, scope: !796)
!835 = !DILocation(line: 338, column: 5, scope: !796)
!836 = !DILocation(line: 339, column: 39, scope: !837)
!837 = distinct !DILexicalBlock(scope: !796, file: !2, line: 339, column: 9)
!838 = !DILocation(line: 339, column: 9, scope: !837)
!839 = !DILocation(line: 339, column: 9, scope: !837, atomGroup: 7, atomRank: 2)
!840 = !DILocation(line: 339, column: 9, scope: !837, atomGroup: 7, atomRank: 1)
!841 = !DILocation(line: 340, column: 47, scope: !842)
!842 = distinct !DILexicalBlock(scope: !837, file: !2, line: 339, column: 54)
!843 = !DILocation(line: 340, column: 9, scope: !842)
!844 = !DILocation(line: 341, column: 14, scope: !842)
!845 = !DILocation(line: 341, column: 21, scope: !842, atomGroup: 8, atomRank: 1)
!846 = !DILocation(line: 342, column: 18, scope: !842, atomGroup: 9, atomRank: 1)
!847 = !DILocation(line: 343, column: 9, scope: !842, atomGroup: 10, atomRank: 1)
!848 = !DILocation(line: 346, column: 1, scope: !796)
!849 = !DILocation(line: 346, column: 1, scope: !796, atomGroup: 12, atomRank: 1)
!850 = !DISubprogram(name: "ColSphere_TestTri", scope: !2, file: !2, line: 67, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{!35, !548, !732, !555}
!853 = distinct !DISubprogram(name: "StgCol_MoveFighter", scope: !2, file: !2, line: 402, type: !854, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !856, keyInstructions: true)
!854 = !DISubroutineType(types: !855)
!855 = !{!35, !22, !799, !35, !35, !548, !548, !35, !35}
!856 = !{!857, !858, !859, !860, !861, !862, !863, !864, !865, !866, !867, !868, !869, !870, !871, !872, !874, !877, !880, !881, !884, !885, !891, !892}
!857 = !DILocalVariable(name: "obj", arg: 1, scope: !853, file: !2, line: 402, type: !22)
!858 = !DILocalVariable(name: "ctx", arg: 2, scope: !853, file: !2, line: 402, type: !799)
!859 = !DILocalVariable(name: "zoneIdx", arg: 3, scope: !853, file: !2, line: 402, type: !35)
!860 = !DILocalVariable(name: "steps", arg: 4, scope: !853, file: !2, line: 402, type: !35)
!861 = !DILocalVariable(name: "step", arg: 5, scope: !853, file: !2, line: 402, type: !548)
!862 = !DILocalVariable(name: "delta", arg: 6, scope: !853, file: !2, line: 403, type: !548)
!863 = !DILocalVariable(name: "crossZones", arg: 7, scope: !853, file: !2, line: 403, type: !35)
!864 = !DILocalVariable(name: "keepSphere", arg: 8, scope: !853, file: !2, line: 403, type: !35)
!865 = !DILocalVariable(name: "res", scope: !853, file: !2, line: 404, type: !272)
!866 = !DILocalVariable(name: "pose", scope: !853, file: !2, line: 405, type: !184)
!867 = !DILocalVariable(name: "body", scope: !853, file: !2, line: 406, type: !182)
!868 = !DILocalVariable(name: "work", scope: !853, file: !2, line: 407, type: !102)
!869 = !DILocalVariable(name: "sphere", scope: !853, file: !2, line: 408, type: !73)
!870 = !DILocalVariable(name: "zone", scope: !853, file: !2, line: 409, type: !574)
!871 = !DILocalVariable(name: "cur", scope: !853, file: !2, line: 410, type: !35)
!872 = !DILocalVariable(name: "cinematicBody", scope: !853, file: !2, line: 416, type: !873)
!873 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!874 = !DILocalVariable(name: "before", scope: !875, file: !2, line: 428, type: !876)
!875 = distinct !DILexicalBlock(scope: !853, file: !2, line: 426, column: 8)
!876 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !167)
!877 = !DILocalVariable(name: "original", scope: !878, file: !2, line: 437, type: !876)
!878 = distinct !DILexicalBlock(scope: !879, file: !2, line: 436, column: 28)
!879 = distinct !DILexicalBlock(scope: !875, file: !2, line: 436, column: 13)
!880 = !DILocalVariable(name: "changed", scope: !878, file: !2, line: 438, type: !36)
!881 = !DILocalVariable(name: "touched", scope: !882, file: !2, line: 441, type: !280)
!882 = distinct !DILexicalBlock(scope: !883, file: !2, line: 440, column: 88)
!883 = distinct !DILexicalBlock(scope: !878, file: !2, line: 440, column: 17)
!884 = !DILocalVariable(name: "idx", scope: !882, file: !2, line: 442, type: !36)
!885 = !DILocalVariable(name: "__r2l6", scope: !886, file: !2, line: 466, type: !548)
!886 = distinct !DILexicalBlock(scope: !887, file: !2, line: 466, column: 18)
!887 = distinct !DILexicalBlock(scope: !888, file: !2, line: 465, column: 26)
!888 = distinct !DILexicalBlock(scope: !889, file: !2, line: 465, column: 17)
!889 = distinct !DILexicalBlock(scope: !890, file: !2, line: 464, column: 84)
!890 = distinct !DILexicalBlock(scope: !875, file: !2, line: 464, column: 13)
!891 = !DILocalVariable(name: "__r2l7", scope: !886, file: !2, line: 466, type: !35)
!892 = !DILocalVariable(name: "__r2l8", scope: !886, file: !2, line: 466, type: !22)
!893 = distinct !DIAssignID()
!894 = distinct !DIAssignID()
!895 = !DILocalVariable(name: "contact", scope: !896, file: !2, line: 355, type: !932)
!896 = distinct !DISubprogram(name: "case06_slide_fixed", scope: !2, file: !2, line: 353, type: !897, scopeLine: 354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !902, keyInstructions: true)
!897 = !DISubroutineType(types: !898)
!898 = !{!36, !799, !899, !900}
!899 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !876, size: 64)
!900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !901, size: 64)
!901 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!902 = !{!903, !904, !905, !895, !906, !907, !909, !910, !911, !912, !913, !914, !915, !916, !919, !920, !921, !922, !925, !926, !928, !929, !930, !931}
!903 = !DILocalVariable(name: "resolved", arg: 1, scope: !896, file: !2, line: 353, type: !799)
!904 = !DILocalVariable(name: "before", arg: 2, scope: !896, file: !2, line: 353, type: !899)
!905 = !DILocalVariable(name: "step", arg: 3, scope: !896, file: !2, line: 354, type: !900)
!906 = !DILocalVariable(name: "normal", scope: !896, file: !2, line: 356, type: !901)
!907 = !DILocalVariable(name: "horizontal", scope: !896, file: !2, line: 357, type: !908)
!908 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !50)
!909 = !DILocalVariable(name: "normalXZ", scope: !896, file: !2, line: 358, type: !908)
!910 = !DILocalVariable(name: "actualX", scope: !896, file: !2, line: 359, type: !908)
!911 = !DILocalVariable(name: "actualZ", scope: !896, file: !2, line: 360, type: !908)
!912 = !DILocalVariable(name: "tx", scope: !896, file: !2, line: 361, type: !50)
!913 = !DILocalVariable(name: "tz", scope: !896, file: !2, line: 361, type: !50)
!914 = !DILocalVariable(name: "distance", scope: !896, file: !2, line: 361, type: !50)
!915 = !DILocalVariable(name: "side", scope: !896, file: !2, line: 362, type: !36)
!916 = !DILocalVariable(name: "trial", scope: !917, file: !2, line: 374, type: !167)
!917 = distinct !DILexicalBlock(scope: !918, file: !2, line: 373, column: 38)
!918 = distinct !DILexicalBlock(scope: !896, file: !2, line: 373, column: 5)
!919 = !DILocalVariable(name: "result", scope: !917, file: !2, line: 375, type: !272)
!920 = !DILocalVariable(name: "sideways", scope: !917, file: !2, line: 376, type: !46)
!921 = !DILocalVariable(name: "zone", scope: !917, file: !2, line: 377, type: !35)
!922 = !DILocalVariable(name: "dx", scope: !923, file: !2, line: 381, type: !50)
!923 = distinct !DILexicalBlock(scope: !924, file: !2, line: 380, column: 24)
!924 = distinct !DILexicalBlock(scope: !917, file: !2, line: 380, column: 13)
!925 = !DILocalVariable(name: "dz", scope: !923, file: !2, line: 381, type: !50)
!926 = !DILocalVariable(name: "__r2l1", scope: !927, file: !2, line: 383, type: !131)
!927 = distinct !DILexicalBlock(scope: !923, file: !2, line: 383, column: 14)
!928 = !DILocalVariable(name: "__r2l2", scope: !927, file: !2, line: 383, type: !799)
!929 = !DILocalVariable(name: "__r2l3", scope: !927, file: !2, line: 383, type: !307)
!930 = !DILocalVariable(name: "__r2l4", scope: !927, file: !2, line: 383, type: !283)
!931 = !DILocalVariable(name: "__r2l5", scope: !927, file: !2, line: 383, type: !271)
!932 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !116)
!933 = !DILocation(line: 0, scope: !896, inlinedAt: !934)
!934 = distinct !DILocation(line: 455, column: 17, scope: !935)
!935 = distinct !DILexicalBlock(scope: !878, file: !2, line: 454, column: 17)
!936 = distinct !DIAssignID()
!937 = !DILocation(line: 0, scope: !917, inlinedAt: !934)
!938 = distinct !DIAssignID()
!939 = distinct !DIAssignID()
!940 = distinct !DIAssignID()
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 0, scope: !853)
!943 = distinct !DIAssignID()
!944 = !DILocation(line: 0, scope: !875)
!945 = distinct !DIAssignID()
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 0, scope: !878)
!948 = !DILocation(line: 404, column: 5, scope: !853)
!949 = !DILocation(line: 405, column: 46, scope: !853, atomGroup: 1, atomRank: 3)
!950 = !DILocation(line: 405, column: 40, scope: !853, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 406, column: 46, scope: !853, atomGroup: 2, atomRank: 3)
!952 = !DILocation(line: 406, column: 40, scope: !853, atomGroup: 2, atomRank: 2)
!953 = !DILocation(line: 407, column: 48, scope: !853)
!954 = !DILocation(line: 407, column: 48, scope: !853, atomGroup: 3, atomRank: 2)
!955 = !DILocation(line: 408, column: 50, scope: !853)
!956 = !DILocation(line: 408, column: 50, scope: !853, atomGroup: 4, atomRank: 2)
!957 = !DILocation(line: 416, column: 65, scope: !853)
!958 = !DILocation(line: 416, column: 31, scope: !853, atomGroup: 5, atomRank: 2)
!959 = !DILocation(line: 419, column: 10, scope: !960, atomGroup: 6, atomRank: 2)
!960 = distinct !DILexicalBlock(scope: !853, file: !2, line: 419, column: 9)
!961 = !DILocation(line: 419, column: 9, scope: !960, atomGroup: 6, atomRank: 1)
!962 = !DILocation(line: 420, column: 16, scope: !963, atomGroup: 7, atomRank: 3)
!963 = distinct !DILexicalBlock(scope: !960, file: !2, line: 419, column: 22)
!964 = !DILocation(line: 420, column: 16, scope: !963, atomGroup: 7, atomRank: 2)
!965 = !DILocation(line: 422, column: 5, scope: !963)
!966 = !DILocation(line: 0, scope: !960)
!967 = !DILocation(line: 426, column: 5, scope: !853)
!968 = !DILocation(line: 428, column: 9, scope: !875)
!969 = !DILocation(line: 428, column: 38, scope: !875, atomGroup: 11, atomRank: 1)
!970 = distinct !DIAssignID()
!971 = distinct !DIAssignID()
!972 = !DILocation(line: 0, scope: !729, inlinedAt: !973)
!973 = distinct !DILocation(line: 430, column: 9, scope: !875)
!974 = !DILocation(line: 298, column: 5, scope: !729, inlinedAt: !973)
!975 = !DILocation(line: 300, column: 5, scope: !729, inlinedAt: !973)
!976 = !DILocation(line: 301, column: 37, scope: !729, inlinedAt: !973)
!977 = !DILocation(line: 301, column: 44, scope: !729, inlinedAt: !973, atomGroup: 1, atomRank: 2)
!978 = !DILocation(line: 301, column: 27, scope: !729, inlinedAt: !973, atomGroup: 3, atomRank: 1)
!979 = distinct !DIAssignID()
!980 = !DILocation(line: 301, column: 19, scope: !729, inlinedAt: !973, atomGroup: 2, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 301, column: 11, scope: !729, inlinedAt: !973, atomGroup: 1, atomRank: 1)
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 302, column: 5, scope: !729, inlinedAt: !973)
!985 = !DILocation(line: 303, column: 1, scope: !729, inlinedAt: !973)
!986 = !DILocation(line: 431, column: 13, scope: !987, atomGroup: 12, atomRank: 1)
!987 = distinct !DILexicalBlock(scope: !875, file: !2, line: 431, column: 13)
!988 = !DILocation(line: 432, column: 19, scope: !989, atomGroup: 13, atomRank: 2)
!989 = distinct !DILexicalBlock(scope: !987, file: !2, line: 431, column: 25)
!990 = !DILocation(line: 433, column: 20, scope: !989, atomGroup: 14, atomRank: 3)
!991 = !DILocation(line: 433, column: 20, scope: !989, atomGroup: 14, atomRank: 2)
!992 = !DILocation(line: 434, column: 9, scope: !989)
!993 = !DILocation(line: 436, column: 13, scope: !879, atomGroup: 15, atomRank: 1)
!994 = !DILocation(line: 437, column: 13, scope: !878)
!995 = !DILocation(line: 437, column: 44, scope: !878, atomGroup: 16, atomRank: 1)
!996 = distinct !DIAssignID()
!997 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !998, atomGroup: 1, atomRank: 1)
!998 = distinct !DILocation(line: 439, column: 13, scope: !878)
!999 = !DILocation(line: 440, column: 40, scope: !883)
!1000 = !DILocation(line: 440, column: 17, scope: !883)
!1001 = !DILocation(line: 440, column: 17, scope: !883, atomGroup: 18, atomRank: 2)
!1002 = !DILocation(line: 0, scope: !882)
!1003 = !DILocation(line: 440, column: 17, scope: !883, atomGroup: 18, atomRank: 1)
!1004 = !DILocation(line: 444, column: 33, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !1006, file: !2, line: 444, column: 25)
!1006 = distinct !DILexicalBlock(scope: !1007, file: !2, line: 443, column: 62)
!1007 = distinct !DILexicalBlock(scope: !882, file: !2, line: 443, column: 17)
!1008 = !DILocation(line: 444, column: 33, scope: !1005, atomGroup: 23, atomRank: 2)
!1009 = !DILocation(line: 444, column: 33, scope: !1005, atomGroup: 23, atomRank: 1)
!1010 = !DILocation(line: 445, column: 36, scope: !1005)
!1011 = !DILocation(line: 445, column: 33, scope: !1005, atomGroup: 24, atomRank: 2)
!1012 = !DILocation(line: 445, column: 25, scope: !1005)
!1013 = !DILocation(line: 443, column: 43, scope: !1007, atomGroup: 25, atomRank: 2)
!1014 = !DILocation(line: 443, column: 55, scope: !1007, atomGroup: 26, atomRank: 2)
!1015 = !DILocation(line: 443, column: 17, scope: !882, atomGroup: 21, atomRank: 1)
!1016 = !DILocation(line: 443, column: 17, scope: !882, atomGroup: 22, atomRank: 1)
!1017 = distinct !{!1017, !1018, !1019}
!1018 = !DILocation(line: 443, column: 17, scope: !882)
!1019 = !DILocation(line: 446, column: 17, scope: !882)
!1020 = !DILocation(line: 448, column: 17, scope: !1021, atomGroup: 28, atomRank: 2)
!1021 = distinct !DILexicalBlock(scope: !878, file: !2, line: 448, column: 17)
!1022 = !DILocation(line: 448, column: 17, scope: !1021, atomGroup: 28, atomRank: 1)
!1023 = !DILocation(line: 449, column: 73, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1021, file: !2, line: 448, column: 26)
!1025 = !DILocation(line: 449, column: 88, scope: !1024)
!1026 = !DILocation(line: 449, column: 17, scope: !1024)
!1027 = !DILocation(line: 450, column: 24, scope: !1024, atomGroup: 29, atomRank: 1)
!1028 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !1029, atomGroup: 1, atomRank: 1)
!1029 = distinct !DILocation(line: 451, column: 17, scope: !1024)
!1030 = !DILocation(line: 452, column: 17, scope: !1024)
!1031 = !DILocation(line: 453, column: 13, scope: !1024)
!1032 = !DILocation(line: 454, column: 22, scope: !935)
!1033 = !DILocation(line: 454, column: 17, scope: !935, atomGroup: 30, atomRank: 2)
!1034 = !DILocation(line: 454, column: 26, scope: !935, atomGroup: 30, atomRank: 1)
!1035 = !DILocation(line: 454, column: 69, scope: !935)
!1036 = !DILocation(line: 454, column: 71, scope: !935, atomGroup: 33, atomRank: 2)
!1037 = !DILocation(line: 454, column: 91, scope: !935, atomGroup: 33, atomRank: 1)
!1038 = !DILocation(line: 355, column: 5, scope: !896, inlinedAt: !934)
!1039 = !DILocation(line: 355, column: 42, scope: !896, inlinedAt: !934, atomGroup: 1, atomRank: 1)
!1040 = distinct !DIAssignID()
!1041 = !DILocation(line: 357, column: 45, scope: !896, inlinedAt: !934)
!1042 = !DILocation(line: 357, column: 47, scope: !896, inlinedAt: !934)
!1043 = !DILocation(line: 357, column: 65, scope: !896, inlinedAt: !934)
!1044 = !DILocation(line: 357, column: 67, scope: !896, inlinedAt: !934)
!1045 = !DILocation(line: 357, column: 57, scope: !896, inlinedAt: !934)
!1046 = !DILocation(line: 357, column: 28, scope: !896, inlinedAt: !934, atomGroup: 3, atomRank: 2)
!1047 = !DILocation(line: 358, column: 46, scope: !896, inlinedAt: !934)
!1048 = !DILocation(line: 358, column: 68, scope: !896, inlinedAt: !934)
!1049 = !DILocation(line: 358, column: 57, scope: !896, inlinedAt: !934)
!1050 = !DILocation(line: 358, column: 26, scope: !896, inlinedAt: !934, atomGroup: 4, atomRank: 2)
!1051 = !DILocation(line: 363, column: 20, scope: !1052, inlinedAt: !934, atomGroup: 7, atomRank: 2)
!1052 = distinct !DILexicalBlock(scope: !896, file: !2, line: 363, column: 9)
!1053 = !DILocation(line: 363, column: 36, scope: !1052, inlinedAt: !934, atomGroup: 7, atomRank: 1)
!1054 = !DILocation(line: 360, column: 46, scope: !896, inlinedAt: !934)
!1055 = !DILocation(line: 360, column: 48, scope: !896, inlinedAt: !934, atomGroup: 6, atomRank: 2)
!1056 = !DILocation(line: 359, column: 46, scope: !896, inlinedAt: !934)
!1057 = !DILocation(line: 359, column: 48, scope: !896, inlinedAt: !934, atomGroup: 5, atomRank: 2)
!1058 = !DILocation(line: 364, column: 25, scope: !1052, inlinedAt: !934)
!1059 = !DILocation(line: 364, column: 17, scope: !1052, inlinedAt: !934)
!1060 = !DILocation(line: 364, column: 45, scope: !1052, inlinedAt: !934)
!1061 = !DILocation(line: 364, column: 37, scope: !1052, inlinedAt: !934)
!1062 = !DILocation(line: 364, column: 27, scope: !1052, inlinedAt: !934)
!1063 = !DILocation(line: 364, column: 64, scope: !1052, inlinedAt: !934)
!1064 = !DILocation(line: 364, column: 77, scope: !1052, inlinedAt: !934)
!1065 = !DILocation(line: 364, column: 47, scope: !1052, inlinedAt: !934, atomGroup: 9, atomRank: 2)
!1066 = !DILocation(line: 363, column: 64, scope: !1052, inlinedAt: !934, atomGroup: 9, atomRank: 1)
!1067 = !DILocation(line: 366, column: 10, scope: !896, inlinedAt: !934)
!1068 = !DILocation(line: 366, column: 20, scope: !896, inlinedAt: !934, atomGroup: 11, atomRank: 2)
!1069 = !DILocation(line: 367, column: 19, scope: !896, inlinedAt: !934, atomGroup: 12, atomRank: 2)
!1070 = !DILocation(line: 368, column: 12, scope: !1071, inlinedAt: !934)
!1071 = distinct !DILexicalBlock(scope: !896, file: !2, line: 368, column: 9)
!1072 = !DILocation(line: 368, column: 27, scope: !1071, inlinedAt: !934)
!1073 = !DILocation(line: 368, column: 22, scope: !1071, inlinedAt: !934)
!1074 = !DILocation(line: 368, column: 37, scope: !1071, inlinedAt: !934, atomGroup: 13, atomRank: 2)
!1075 = !DILocation(line: 368, column: 37, scope: !1071, inlinedAt: !934, atomGroup: 13, atomRank: 1)
!1076 = !DILocation(line: 372, column: 27, scope: !896, inlinedAt: !934, atomGroup: 17, atomRank: 2)
!1077 = !DILocation(line: 372, column: 16, scope: !896, inlinedAt: !934, atomGroup: 17, atomRank: 1)
!1078 = !DILocation(line: 374, column: 9, scope: !917, inlinedAt: !934)
!1079 = !DILocation(line: 374, column: 31, scope: !917, inlinedAt: !934, atomGroup: 21, atomRank: 1)
!1080 = distinct !DIAssignID()
!1081 = distinct !DIAssignID()
!1082 = distinct !DIAssignID()
!1083 = distinct !DIAssignID()
!1084 = distinct !DIAssignID()
!1085 = distinct !DIAssignID()
!1086 = distinct !DIAssignID()
!1087 = distinct !DIAssignID()
!1088 = distinct !DIAssignID()
!1089 = distinct !DIAssignID()
!1090 = !DILocation(line: 375, column: 9, scope: !917, inlinedAt: !934)
!1091 = !DILocation(line: 376, column: 9, scope: !917, inlinedAt: !934)
!1092 = !DILocation(line: 376, column: 34, scope: !917, inlinedAt: !934, atomGroup: 22, atomRank: 2)
!1093 = !DILocation(line: 376, column: 30, scope: !917, inlinedAt: !934, atomGroup: 22, atomRank: 1)
!1094 = distinct !DIAssignID()
!1095 = !DILocation(line: 376, column: 52, scope: !917, inlinedAt: !934, atomGroup: 22, atomRank: 2)
!1096 = distinct !DIAssignID()
!1097 = !DILocation(line: 376, column: 58, scope: !917, inlinedAt: !934, atomGroup: 22, atomRank: 2)
!1098 = distinct !DIAssignID()
!1099 = distinct !DIAssignID()
!1100 = !DILocation(line: 0, scope: !729, inlinedAt: !1101)
!1101 = distinct !DILocation(line: 378, column: 9, scope: !917, inlinedAt: !934)
!1102 = !DILocation(line: 298, column: 5, scope: !729, inlinedAt: !1101)
!1103 = !DILocation(line: 300, column: 5, scope: !729, inlinedAt: !1101)
!1104 = !DILocation(line: 301, column: 37, scope: !729, inlinedAt: !1101)
!1105 = !DILocation(line: 301, column: 44, scope: !729, inlinedAt: !1101, atomGroup: 1, atomRank: 2)
!1106 = !DILocation(line: 301, column: 27, scope: !729, inlinedAt: !1101, atomGroup: 3, atomRank: 1)
!1107 = distinct !DIAssignID()
!1108 = !DILocation(line: 301, column: 19, scope: !729, inlinedAt: !1101, atomGroup: 2, atomRank: 1)
!1109 = distinct !DIAssignID()
!1110 = !DILocation(line: 301, column: 11, scope: !729, inlinedAt: !1101, atomGroup: 1, atomRank: 1)
!1111 = distinct !DIAssignID()
!1112 = !DILocation(line: 302, column: 5, scope: !729, inlinedAt: !1101)
!1113 = !DILocation(line: 303, column: 1, scope: !729, inlinedAt: !1101)
!1114 = !DILocation(line: 379, column: 16, scope: !917, inlinedAt: !934, atomGroup: 23, atomRank: 2)
!1115 = !DILocation(line: 380, column: 18, scope: !924, inlinedAt: !934, atomGroup: 24, atomRank: 2)
!1116 = !DILocation(line: 380, column: 18, scope: !924, inlinedAt: !934, atomGroup: 24, atomRank: 1)
!1117 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !1118, atomGroup: 1, atomRank: 1)
!1118 = distinct !DILocation(line: 382, column: 13, scope: !923, inlinedAt: !934)
!1119 = !DILocation(line: 0, scope: !927, inlinedAt: !934)
!1120 = !DILocation(line: 383, column: 152, scope: !927, inlinedAt: !934, atomGroup: 28, atomRank: 2)
!1121 = !DILocation(line: 383, column: 209, scope: !927, inlinedAt: !934)
!1122 = !DILocation(line: 384, column: 35, scope: !923, inlinedAt: !934)
!1123 = !DILocation(line: 384, column: 37, scope: !923, inlinedAt: !934, atomGroup: 30, atomRank: 2)
!1124 = !DILocation(line: 0, scope: !923, inlinedAt: !934)
!1125 = !DILocation(line: 385, column: 35, scope: !923, inlinedAt: !934)
!1126 = !DILocation(line: 385, column: 37, scope: !923, inlinedAt: !934, atomGroup: 31, atomRank: 2)
!1127 = !DILocation(line: 386, column: 25, scope: !1128, inlinedAt: !934)
!1128 = distinct !DILexicalBlock(scope: !923, file: !2, line: 386, column: 17)
!1129 = !DILocation(line: 386, column: 18, scope: !1128, inlinedAt: !934, atomGroup: 32, atomRank: 2)
!1130 = !DILocation(line: 386, column: 29, scope: !1128, inlinedAt: !934, atomGroup: 32, atomRank: 1)
!1131 = !DILocation(line: 386, column: 35, scope: !1128, inlinedAt: !934)
!1132 = !DILocation(line: 386, column: 45, scope: !1128, inlinedAt: !934)
!1133 = !DILocation(line: 386, column: 40, scope: !1128, inlinedAt: !934)
!1134 = !DILocation(line: 386, column: 50, scope: !1128, inlinedAt: !934, atomGroup: 33, atomRank: 2)
!1135 = !DILocation(line: 386, column: 78, scope: !1128, inlinedAt: !934, atomGroup: 33, atomRank: 1)
!1136 = !DILocation(line: 387, column: 20, scope: !1128, inlinedAt: !934)
!1137 = !DILocation(line: 387, column: 30, scope: !1128, inlinedAt: !934)
!1138 = !DILocation(line: 387, column: 25, scope: !1128, inlinedAt: !934)
!1139 = !DILocation(line: 387, column: 35, scope: !1128, inlinedAt: !934, atomGroup: 34, atomRank: 2)
!1140 = !DILocation(line: 386, column: 78, scope: !1128, inlinedAt: !934, atomGroup: 34, atomRank: 1)
!1141 = !DILocation(line: 394, column: 14, scope: !917, inlinedAt: !934, atomGroup: 39, atomRank: 2)
!1142 = !DILocation(line: 395, column: 14, scope: !917, inlinedAt: !934, atomGroup: 40, atomRank: 2)
!1143 = !DILocation(line: 396, column: 5, scope: !918, inlinedAt: !934)
!1144 = !DILocation(line: 374, column: 31, scope: !917, inlinedAt: !934, atomGroup: 74, atomRank: 1)
!1145 = !DILocation(line: 376, column: 34, scope: !917, inlinedAt: !934, atomGroup: 75, atomRank: 2)
!1146 = !DILocation(line: 376, column: 30, scope: !917, inlinedAt: !934, atomGroup: 75, atomRank: 1)
!1147 = !DILocation(line: 376, column: 52, scope: !917, inlinedAt: !934, atomGroup: 75, atomRank: 2)
!1148 = !DILocation(line: 376, column: 58, scope: !917, inlinedAt: !934, atomGroup: 75, atomRank: 2)
!1149 = !DILocation(line: 301, column: 44, scope: !729, inlinedAt: !1101, atomGroup: 76, atomRank: 2)
!1150 = !DILocation(line: 301, column: 27, scope: !729, inlinedAt: !1101, atomGroup: 77, atomRank: 1)
!1151 = !DILocation(line: 301, column: 19, scope: !729, inlinedAt: !1101, atomGroup: 78, atomRank: 1)
!1152 = !DILocation(line: 301, column: 11, scope: !729, inlinedAt: !1101, atomGroup: 76, atomRank: 1)
!1153 = !DILocation(line: 379, column: 16, scope: !917, inlinedAt: !934, atomGroup: 79, atomRank: 2)
!1154 = !DILocation(line: 380, column: 18, scope: !924, inlinedAt: !934, atomGroup: 80, atomRank: 2)
!1155 = !DILocation(line: 380, column: 18, scope: !924, inlinedAt: !934, atomGroup: 80, atomRank: 1)
!1156 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !1118, atomGroup: 81, atomRank: 1)
!1157 = !DILocation(line: 383, column: 152, scope: !927, inlinedAt: !934, atomGroup: 82, atomRank: 2)
!1158 = !DILocation(line: 384, column: 37, scope: !923, inlinedAt: !934, atomGroup: 83, atomRank: 2)
!1159 = !DILocation(line: 385, column: 37, scope: !923, inlinedAt: !934, atomGroup: 84, atomRank: 2)
!1160 = !DILocation(line: 386, column: 18, scope: !1128, inlinedAt: !934, atomGroup: 85, atomRank: 2)
!1161 = !DILocation(line: 386, column: 29, scope: !1128, inlinedAt: !934, atomGroup: 85, atomRank: 1)
!1162 = !DILocation(line: 386, column: 50, scope: !1128, inlinedAt: !934, atomGroup: 86, atomRank: 2)
!1163 = !DILocation(line: 386, column: 78, scope: !1128, inlinedAt: !934, atomGroup: 86, atomRank: 1)
!1164 = !DILocation(line: 387, column: 35, scope: !1128, inlinedAt: !934, atomGroup: 87, atomRank: 2)
!1165 = !DILocation(line: 386, column: 78, scope: !1128, inlinedAt: !934, atomGroup: 87, atomRank: 1)
!1166 = !DILocation(line: 454, column: 91, scope: !935, atomGroup: 94, atomRank: 1)
!1167 = !DILocation(line: 388, column: 29, scope: !1168, inlinedAt: !934, atomGroup: 35, atomRank: 1)
!1168 = distinct !DILexicalBlock(scope: !1128, file: !2, line: 387, column: 95)
!1169 = !DILocation(line: 389, column: 34, scope: !1168, inlinedAt: !934, atomGroup: 36, atomRank: 1)
!1170 = !DILocation(line: 390, column: 31, scope: !1168, inlinedAt: !934, atomGroup: 37, atomRank: 1)
!1171 = !DILocation(line: 398, column: 1, scope: !896, inlinedAt: !934)
!1172 = !DILocation(line: 456, column: 74, scope: !935)
!1173 = !DILocation(line: 456, column: 89, scope: !935)
!1174 = !DILocation(line: 456, column: 17, scope: !935)
!1175 = !DILocation(line: 457, column: 32, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !935, file: !2, line: 457, column: 22)
!1177 = !DILocation(line: 457, column: 23, scope: !1176, atomGroup: 35, atomRank: 2)
!1178 = !DILocation(line: 457, column: 36, scope: !1176, atomGroup: 35, atomRank: 1)
!1179 = !DILocation(line: 457, column: 44, scope: !1176)
!1180 = !DILocation(line: 457, column: 39, scope: !1176, atomGroup: 36, atomRank: 2)
!1181 = !DILocation(line: 457, column: 48, scope: !1176, atomGroup: 36, atomRank: 1)
!1182 = !DILocation(line: 457, column: 79, scope: !1176)
!1183 = !DILocation(line: 457, column: 81, scope: !1176, atomGroup: 38, atomRank: 2)
!1184 = !DILocation(line: 457, column: 62, scope: !1176, atomGroup: 38, atomRank: 1)
!1185 = !DILocation(line: 459, column: 27, scope: !1176)
!1186 = !DILocation(line: 459, column: 42, scope: !1176)
!1187 = !DILocation(line: 459, column: 71, scope: !1176)
!1188 = !DILocation(line: 459, column: 49, scope: !1176)
!1189 = !DILocation(line: 458, column: 17, scope: !1176)
!1190 = !DILocation(line: 461, column: 9, scope: !879)
!1191 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !1192, atomGroup: 1, atomRank: 1)
!1192 = distinct !DILocation(line: 463, column: 9, scope: !875)
!1193 = !DILocation(line: 464, column: 36, scope: !890)
!1194 = !DILocation(line: 464, column: 13, scope: !890)
!1195 = !DILocation(line: 464, column: 13, scope: !890, atomGroup: 40, atomRank: 2)
!1196 = !DILocation(line: 464, column: 13, scope: !890, atomGroup: 40, atomRank: 1)
!1197 = !DILocation(line: 0, scope: !886)
!1198 = !DILocation(line: 466, column: 92, scope: !886)
!1199 = !DILocation(line: 0, scope: !429, inlinedAt: !1200)
!1200 = distinct !DILocation(line: 466, column: 72, scope: !886)
!1201 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !1200, atomGroup: 71, atomRank: 1)
!1202 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 4, atomRank: 2)
!1203 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 4, atomRank: 1)
!1204 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 121, atomRank: 2)
!1205 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 121, atomRank: 1)
!1206 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 125, atomRank: 2)
!1207 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 125, atomRank: 1)
!1208 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 129, atomRank: 2)
!1209 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !1200, atomGroup: 129, atomRank: 1)
!1210 = !DILocation(line: 192, column: 26, scope: !440, inlinedAt: !1200, atomGroup: 130, atomRank: 2)
!1211 = !DILocation(line: 192, column: 19, scope: !440, inlinedAt: !1200, atomGroup: 131, atomRank: 1)
!1212 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !1200, atomGroup: 132, atomRank: 1)
!1213 = distinct !{!1213, !1214, !1215}
!1214 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !1200)
!1215 = !DILocation(line: 196, column: 5, scope: !429, inlinedAt: !1200)
!1216 = !DILocation(line: 198, column: 1, scope: !429, inlinedAt: !1200, atomGroup: 9, atomRank: 1)
!1217 = !DILocation(line: 466, column: 131, scope: !886)
!1218 = !DILocation(line: 467, column: 13, scope: !887)
!1219 = !DILocation(line: 469, column: 5, scope: !853)
!1220 = !DILocation(line: 469, column: 14, scope: !853, atomGroup: 45, atomRank: 2)
!1221 = !DILocation(line: 469, column: 22, scope: !853, atomGroup: 46, atomRank: 1)
!1222 = !DILocation(line: 469, column: 5, scope: !875, atomGroup: 47, atomRank: 1)
!1223 = distinct !{!1223, !967, !1224}
!1224 = !DILocation(line: 469, column: 25, scope: !853)
!1225 = !DILocation(line: 470, column: 14, scope: !1226)
!1226 = distinct !DILexicalBlock(scope: !853, file: !2, line: 470, column: 9)
!1227 = !DILocation(line: 470, column: 9, scope: !1226, atomGroup: 48, atomRank: 2)
!1228 = !DILocation(line: 470, column: 9, scope: !1226, atomGroup: 48, atomRank: 1)
!1229 = !DILocation(line: 471, column: 15, scope: !1230)
!1230 = distinct !DILexicalBlock(scope: !1226, file: !2, line: 470, column: 19)
!1231 = !DILocation(line: 471, column: 21, scope: !1230)
!1232 = !DILocation(line: 471, column: 21, scope: !1230, atomGroup: 49, atomRank: 2)
!1233 = !DILocation(line: 471, column: 21, scope: !1230, atomGroup: 49, atomRank: 1)
!1234 = !DILocation(line: 472, column: 15, scope: !1230)
!1235 = !DILocation(line: 472, column: 30, scope: !1230, atomGroup: 50, atomRank: 1)
!1236 = !DILocation(line: 473, column: 25, scope: !1230)
!1237 = !DILocation(line: 473, column: 18, scope: !1230)
!1238 = !DILocation(line: 473, column: 31, scope: !1230)
!1239 = !DILocation(line: 473, column: 9, scope: !1230)
!1240 = !DILocation(line: 474, column: 9, scope: !1230)
!1241 = !DILocation(line: 475, column: 19, scope: !1230)
!1242 = !DILocation(line: 475, column: 21, scope: !1230, atomGroup: 51, atomRank: 1)
!1243 = !DILocation(line: 476, column: 9, scope: !1230)
!1244 = !DILocation(line: 477, column: 9, scope: !1230)
!1245 = !DILocation(line: 478, column: 13, scope: !1246, atomGroup: 52, atomRank: 2)
!1246 = distinct !DILexicalBlock(scope: !1230, file: !2, line: 478, column: 13)
!1247 = !DILocation(line: 478, column: 13, scope: !1246, atomGroup: 52, atomRank: 1)
!1248 = !DILocation(line: 479, column: 13, scope: !1249)
!1249 = distinct !DILexicalBlock(scope: !1246, file: !2, line: 478, column: 25)
!1250 = !DILocation(line: 480, column: 13, scope: !1249, atomGroup: 53, atomRank: 1)
!1251 = !DILocation(line: 482, column: 9, scope: !1230)
!1252 = !DILocation(line: 483, column: 9, scope: !1230, atomGroup: 54, atomRank: 1)
!1253 = !DILocation(line: 485, column: 22, scope: !853)
!1254 = !DILocation(line: 485, column: 15, scope: !853)
!1255 = !DILocation(line: 485, column: 5, scope: !853)
!1256 = !DILocation(line: 486, column: 5, scope: !853, atomGroup: 55, atomRank: 1)
!1257 = !DILocation(line: 487, column: 1, scope: !853)
!1258 = !DILocation(line: 487, column: 1, scope: !853, atomGroup: 56, atomRank: 1)
!1259 = !DISubprogram(name: "Port_Case06TurlesBodyContact", scope: !2, file: !2, line: 412, type: !1260, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!36, !36}
!1262 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !2, file: !2, line: 82, type: !1263, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DISubroutineType(types: !1264)
!1264 = !{!35, !35, !548}
!1265 = distinct !DISubprogram(name: "Port_Case06BreakObject", scope: !2, file: !2, line: 844, type: !1266, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1268, keyInstructions: true)
!1266 = !DISubroutineType(types: !1267)
!1267 = !{!36, !36, !900}
!1268 = !{!1269, !1270, !1271, !1272, !1274, !1275, !1276, !1277}
!1269 = !DILocalVariable(name: "object", arg: 1, scope: !1265, file: !2, line: 844, type: !36)
!1270 = !DILocalVariable(name: "contact", arg: 2, scope: !1265, file: !2, line: 844, type: !900)
!1271 = !DILocalVariable(name: "point", scope: !1265, file: !2, line: 848, type: !46)
!1272 = !DILocalVariable(name: "__r2l9", scope: !1273, file: !2, line: 853, type: !35)
!1273 = distinct !DILexicalBlock(scope: !1265, file: !2, line: 853, column: 6)
!1274 = !DILocalVariable(name: "__r2l10", scope: !1273, file: !2, line: 853, type: !36)
!1275 = !DILocalVariable(name: "__r2l11", scope: !1273, file: !2, line: 853, type: !36)
!1276 = !DILocalVariable(name: "__r2l12", scope: !1273, file: !2, line: 853, type: !129)
!1277 = !DILocalVariable(name: "__r2l13", scope: !1273, file: !2, line: 853, type: !1278)
!1278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!1279 = distinct !DIAssignID()
!1280 = !DILocation(line: 0, scope: !1265)
!1281 = !DILocation(line: 848, column: 5, scope: !1265)
!1282 = !DILocation(line: 848, column: 23, scope: !1265, atomGroup: 1, atomRank: 1)
!1283 = distinct !DIAssignID()
!1284 = !DILocation(line: 849, column: 10, scope: !1285)
!1285 = distinct !DILexicalBlock(scope: !1265, file: !2, line: 849, column: 9)
!1286 = !DILocation(line: 849, column: 10, scope: !1285, atomGroup: 2, atomRank: 2)
!1287 = !DILocation(line: 849, column: 29, scope: !1285, atomGroup: 2, atomRank: 1)
!1288 = !DILocation(line: 849, column: 47, scope: !1285)
!1289 = !DILocation(line: 849, column: 58, scope: !1285)
!1290 = !DILocation(line: 849, column: 44, scope: !1285, atomGroup: 3, atomRank: 2)
!1291 = !DILocation(line: 849, column: 67, scope: !1285, atomGroup: 3, atomRank: 1)
!1292 = !DILocation(line: 850, column: 10, scope: !1285)
!1293 = !DILocation(line: 850, column: 10, scope: !1285, atomGroup: 4, atomRank: 2)
!1294 = !DILocation(line: 849, column: 67, scope: !1285, atomGroup: 4, atomRank: 1)
!1295 = !DILocation(line: 852, column: 5, scope: !1265)
!1296 = !DILocation(line: 853, column: 30, scope: !1273, atomGroup: 6, atomRank: 2)
!1297 = !DILocation(line: 0, scope: !1273)
!1298 = !DILocation(line: 853, column: 96, scope: !1273)
!1299 = !DILocation(line: 853, column: 98, scope: !1273, atomGroup: 7, atomRank: 3)
!1300 = !DILocation(line: 853, column: 84, scope: !1273, atomGroup: 7, atomRank: 2)
!1301 = !DILocation(line: 853, column: 172, scope: !1273, atomGroup: 9, atomRank: 2)
!1302 = !DILocation(line: 853, column: 257, scope: !1273)
!1303 = !DILocation(line: 854, column: 12, scope: !1265, atomGroup: 11, atomRank: 2)
!1304 = !DILocation(line: 854, column: 5, scope: !1265, atomGroup: 11, atomRank: 1)
!1305 = !DILocation(line: 855, column: 1, scope: !1265)
!1306 = !DILocation(line: 855, column: 1, scope: !1265, atomGroup: 12, atomRank: 1)
!1307 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 415, type: !1308, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1308 = !DISubroutineType(types: !1309)
!1309 = !{null, !1310, !36, !36, !36, !36}
!1310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1311, size: 64)
!1311 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!1312 = distinct !DISubprogram(name: "StgCol_FighterBreakObj", scope: !2, file: !2, line: 568, type: !1313, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1315, keyInstructions: true)
!1313 = !DISubroutineType(types: !1314)
!1314 = !{null, !22, !35, !548}
!1315 = !{!1316, !1317, !1318, !1319, !1320}
!1316 = !DILocalVariable(name: "obj", arg: 1, scope: !1312, file: !2, line: 568, type: !22)
!1317 = !DILocalVariable(name: "idx", arg: 2, scope: !1312, file: !2, line: 568, type: !35)
!1318 = !DILocalVariable(name: "hitPos", arg: 3, scope: !1312, file: !2, line: 568, type: !548)
!1319 = !DILocalVariable(name: "work", scope: !1312, file: !2, line: 569, type: !102)
!1320 = !DILocalVariable(name: "type", scope: !1312, file: !2, line: 570, type: !35)
!1321 = !DILocation(line: 0, scope: !1312)
!1322 = !DILocation(line: 569, column: 48, scope: !1312)
!1323 = !DILocation(line: 569, column: 48, scope: !1312, atomGroup: 1, atomRank: 2)
!1324 = !DILocation(line: 572, column: 13, scope: !1325, atomGroup: 2, atomRank: 2)
!1325 = distinct !DILexicalBlock(scope: !1312, file: !2, line: 572, column: 9)
!1326 = !DILocation(line: 572, column: 13, scope: !1325, atomGroup: 2, atomRank: 1)
!1327 = !DILocation(line: 578, column: 12, scope: !1312, atomGroup: 6, atomRank: 2)
!1328 = !DILocation(line: 580, column: 41, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1312, file: !2, line: 580, column: 9)
!1330 = !DILocation(line: 580, column: 9, scope: !1329)
!1331 = !DILocation(line: 580, column: 9, scope: !1329, atomGroup: 7, atomRank: 2)
!1332 = !DILocation(line: 580, column: 9, scope: !1329, atomGroup: 7, atomRank: 1)
!1333 = !DILocation(line: 581, column: 18, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1335, file: !2, line: 581, column: 13)
!1335 = distinct !DILexicalBlock(scope: !1329, file: !2, line: 580, column: 49)
!1336 = !DILocation(line: 581, column: 18, scope: !1334, atomGroup: 8, atomRank: 2)
!1337 = !DILocation(line: 581, column: 18, scope: !1334, atomGroup: 8, atomRank: 1)
!1338 = !DILocation(line: 586, column: 45, scope: !1339)
!1339 = distinct !DILexicalBlock(scope: !1340, file: !2, line: 586, column: 13)
!1340 = distinct !DILexicalBlock(scope: !1329, file: !2, line: 585, column: 12)
!1341 = !DILocation(line: 586, column: 13, scope: !1339)
!1342 = !DILocation(line: 586, column: 13, scope: !1339, atomGroup: 10, atomRank: 2)
!1343 = !DILocation(line: 586, column: 13, scope: !1339, atomGroup: 10, atomRank: 1)
!1344 = !DILocation(line: 0, scope: !1329)
!1345 = !DILocation(line: 591, column: 15, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1312, file: !2, line: 591, column: 9)
!1347 = !DILocation(line: 591, column: 21, scope: !1346)
!1348 = !DILocation(line: 591, column: 21, scope: !1346, atomGroup: 12, atomRank: 2)
!1349 = !DILocation(line: 591, column: 21, scope: !1346, atomGroup: 12, atomRank: 1)
!1350 = !DILocation(line: 592, column: 18, scope: !1351, atomGroup: 13, atomRank: 1)
!1351 = distinct !DILexicalBlock(scope: !1352, file: !2, line: 592, column: 13)
!1352 = distinct !DILexicalBlock(scope: !1346, file: !2, line: 591, column: 29)
!1353 = !DILocation(line: 595, column: 18, scope: !1354, atomGroup: 15, atomRank: 1)
!1354 = distinct !DILexicalBlock(scope: !1352, file: !2, line: 595, column: 13)
!1355 = !DILocation(line: 598, column: 18, scope: !1356, atomGroup: 17, atomRank: 1)
!1356 = distinct !DILexicalBlock(scope: !1352, file: !2, line: 598, column: 13)
!1357 = !DILocation(line: 602, column: 1, scope: !1312, atomGroup: 19, atomRank: 1)
!1358 = !DISubprogram(name: "BtlObjXf_Update", scope: !2, file: !2, line: 77, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1359 = !DISubroutineType(types: !1360)
!1360 = !{null, !22}
!1361 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !2, file: !2, line: 78, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1362 = !DISubprogram(name: "BtlObjBody_Update", scope: !2, file: !2, line: 75, type: !1363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1363 = !DISubroutineType(types: !1364)
!1364 = !{null, !22, !35}
!1365 = distinct !DIAssignID()
!1366 = !DILocation(line: 0, scope: !19)
!1367 = distinct !DIAssignID()
!1368 = distinct !DIAssignID()
!1369 = distinct !DIAssignID()
!1370 = distinct !DIAssignID()
!1371 = !DILocation(line: 0, scope: !196)
!1372 = !DILocation(line: 492, column: 5, scope: !19)
!1373 = !DILocation(line: 493, column: 5, scope: !19)
!1374 = !DILocation(line: 494, column: 5, scope: !19)
!1375 = !DILocation(line: 496, column: 46, scope: !19, atomGroup: 1, atomRank: 3)
!1376 = !DILocation(line: 496, column: 40, scope: !19, atomGroup: 1, atomRank: 2)
!1377 = !DILocation(line: 497, column: 46, scope: !19, atomGroup: 2, atomRank: 3)
!1378 = !DILocation(line: 497, column: 40, scope: !19, atomGroup: 2, atomRank: 2)
!1379 = !DILocation(line: 498, column: 48, scope: !19)
!1380 = !DILocation(line: 498, column: 48, scope: !19, atomGroup: 3, atomRank: 2)
!1381 = !DILocation(line: 506, column: 14, scope: !1382, atomGroup: 4, atomRank: 2)
!1382 = distinct !DILexicalBlock(scope: !19, file: !2, line: 506, column: 9)
!1383 = !DILocation(line: 506, column: 14, scope: !1382, atomGroup: 4, atomRank: 1)
!1384 = !DILocation(line: 509, column: 5, scope: !19)
!1385 = !DILocation(line: 510, column: 17, scope: !19)
!1386 = !DILocation(line: 510, column: 17, scope: !19, atomGroup: 6, atomRank: 2)
!1387 = !DILocation(line: 511, column: 18, scope: !19)
!1388 = !DILocation(line: 511, column: 18, scope: !19, atomGroup: 7, atomRank: 2)
!1389 = !DILocation(line: 512, column: 11, scope: !19)
!1390 = !DILocation(line: 512, column: 17, scope: !19)
!1391 = !DILocation(line: 513, column: 17, scope: !19, atomGroup: 9, atomRank: 2)
!1392 = !DILocation(line: 513, column: 17, scope: !19, atomGroup: 9, atomRank: 1)
!1393 = !DILocation(line: 514, column: 9, scope: !1394, atomGroup: 10, atomRank: 2)
!1394 = distinct !DILexicalBlock(scope: !19, file: !2, line: 514, column: 9)
!1395 = !DILocation(line: 514, column: 9, scope: !1394, atomGroup: 10, atomRank: 1)
!1396 = !DILocation(line: 515, column: 9, scope: !1397)
!1397 = distinct !DILexicalBlock(scope: !1394, file: !2, line: 514, column: 21)
!1398 = !DILocation(line: 516, column: 5, scope: !1397)
!1399 = !DILocation(line: 517, column: 19, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1394, file: !2, line: 516, column: 12)
!1401 = !DILocation(line: 517, column: 19, scope: !1400, atomGroup: 11, atomRank: 2)
!1402 = !DILocation(line: 518, column: 14, scope: !1400)
!1403 = !DILocation(line: 518, column: 21, scope: !1400, atomGroup: 12, atomRank: 1)
!1404 = !DILocation(line: 519, column: 27, scope: !1400, atomGroup: 13, atomRank: 2)
!1405 = !DILocation(line: 519, column: 14, scope: !1400)
!1406 = !DILocation(line: 519, column: 23, scope: !1400, atomGroup: 13, atomRank: 1)
!1407 = !DILocation(line: 521, column: 9, scope: !1408, atomGroup: 14, atomRank: 2)
!1408 = distinct !DILexicalBlock(scope: !19, file: !2, line: 521, column: 9)
!1409 = !DILocation(line: 521, column: 9, scope: !1408, atomGroup: 14, atomRank: 1)
!1410 = !DILocation(line: 522, column: 25, scope: !1411, atomGroup: 15, atomRank: 2)
!1411 = distinct !DILexicalBlock(scope: !1408, file: !2, line: 521, column: 15)
!1412 = !DILocation(line: 522, column: 25, scope: !1411, atomGroup: 15, atomRank: 1)
!1413 = !DILocation(line: 523, column: 19, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1411, file: !2, line: 523, column: 13)
!1415 = !DILocation(line: 523, column: 26, scope: !1414, atomGroup: 16, atomRank: 2)
!1416 = !DILocation(line: 523, column: 26, scope: !1414, atomGroup: 16, atomRank: 1)
!1417 = !DILocation(line: 524, column: 29, scope: !1418, atomGroup: 17, atomRank: 1)
!1418 = distinct !DILexicalBlock(scope: !1414, file: !2, line: 523, column: 45)
!1419 = !DILocation(line: 525, column: 9, scope: !1418)
!1420 = !DILocation(line: 527, column: 15, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !19, file: !2, line: 527, column: 9)
!1422 = !DILocation(line: 527, column: 25, scope: !1421, atomGroup: 18, atomRank: 2)
!1423 = !DILocation(line: 527, column: 25, scope: !1421, atomGroup: 18, atomRank: 1)
!1424 = !DILocation(line: 528, column: 25, scope: !1425, atomGroup: 19, atomRank: 1)
!1425 = distinct !DILexicalBlock(scope: !1421, file: !2, line: 527, column: 42)
!1426 = !DILocation(line: 529, column: 5, scope: !1425)
!1427 = !DILocation(line: 530, column: 14, scope: !1428, atomGroup: 20, atomRank: 2)
!1428 = distinct !DILexicalBlock(scope: !19, file: !2, line: 530, column: 9)
!1429 = !DILocation(line: 530, column: 14, scope: !1428, atomGroup: 20, atomRank: 1)
!1430 = !DILocation(line: 531, column: 15, scope: !1431)
!1431 = distinct !DILexicalBlock(scope: !1428, file: !2, line: 530, column: 20)
!1432 = !DILocation(line: 531, column: 22, scope: !1431, atomGroup: 21, atomRank: 1)
!1433 = !DILocation(line: 532, column: 32, scope: !1431)
!1434 = !DILocation(line: 532, column: 42, scope: !1431, atomGroup: 22, atomRank: 2)
!1435 = !DILocation(line: 532, column: 15, scope: !1431)
!1436 = !DILocation(line: 532, column: 24, scope: !1431, atomGroup: 22, atomRank: 1)
!1437 = !DILocation(line: 533, column: 5, scope: !1431)
!1438 = !DILocation(line: 534, column: 13, scope: !1439, atomGroup: 23, atomRank: 2)
!1439 = distinct !DILexicalBlock(scope: !19, file: !2, line: 534, column: 9)
!1440 = !DILocation(line: 534, column: 13, scope: !1439, atomGroup: 23, atomRank: 1)
!1441 = !DILocation(line: 535, column: 29, scope: !1442, atomGroup: 24, atomRank: 2)
!1442 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 534, column: 19)
!1443 = !DILocation(line: 535, column: 14, scope: !1442)
!1444 = !DILocation(line: 535, column: 21, scope: !1442, atomGroup: 24, atomRank: 1)
!1445 = !DILocation(line: 536, column: 41, scope: !1442, atomGroup: 25, atomRank: 2)
!1446 = !DILocation(line: 536, column: 14, scope: !1442)
!1447 = !DILocation(line: 536, column: 23, scope: !1442, atomGroup: 25, atomRank: 1)
!1448 = !DILocation(line: 537, column: 5, scope: !1442)
!1449 = !DILocation(line: 538, column: 40, scope: !19)
!1450 = !DILocation(line: 538, column: 46, scope: !19)
!1451 = !DILocation(line: 538, column: 12, scope: !19, atomGroup: 26, atomRank: 2)
!1452 = !DILocation(line: 539, column: 5, scope: !19)
!1453 = !DILocation(line: 540, column: 16, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !19, file: !2, line: 540, column: 9)
!1455 = !DILocation(line: 540, column: 10, scope: !1454, atomGroup: 27, atomRank: 2)
!1456 = !DILocation(line: 0, scope: !1454)
!1457 = !DILocation(line: 540, column: 9, scope: !1454, atomGroup: 27, atomRank: 1)
!1458 = !DILocation(line: 541, column: 22, scope: !1459, atomGroup: 28, atomRank: 1)
!1459 = distinct !DILexicalBlock(scope: !1454, file: !2, line: 540, column: 28)
!1460 = distinct !DIAssignID()
!1461 = !DILocation(line: 542, column: 37, scope: !1459)
!1462 = !DILocation(line: 542, column: 9, scope: !1459)
!1463 = !DILocation(line: 543, column: 27, scope: !1459)
!1464 = !DILocation(line: 543, column: 16, scope: !1459, atomGroup: 29, atomRank: 2)
!1465 = !DILocation(line: 544, column: 5, scope: !1459)
!1466 = !DILocation(line: 545, column: 22, scope: !1467, atomGroup: 30, atomRank: 1)
!1467 = distinct !DILexicalBlock(scope: !1454, file: !2, line: 544, column: 12)
!1468 = distinct !DIAssignID()
!1469 = !DILocation(line: 546, column: 9, scope: !1467)
!1470 = !DILocation(line: 547, column: 26, scope: !1467, atomGroup: 31, atomRank: 1)
!1471 = !DILocation(line: 550, column: 49, scope: !19)
!1472 = !DILocation(line: 550, column: 56, scope: !19)
!1473 = !DILocation(line: 0, scope: !702, inlinedAt: !1474)
!1474 = distinct !DILocation(line: 550, column: 13, scope: !19)
!1475 = !DILocation(line: 281, column: 28, scope: !702, inlinedAt: !1474)
!1476 = !DILocation(line: 281, column: 18, scope: !702, inlinedAt: !1474, atomGroup: 1, atomRank: 3)
!1477 = !DILocation(line: 281, column: 13, scope: !702, inlinedAt: !1474, atomGroup: 1, atomRank: 2)
!1478 = !DILocation(line: 285, column: 15, scope: !717, inlinedAt: !1474, atomGroup: 3, atomRank: 2)
!1479 = !DILocation(line: 285, column: 15, scope: !717, inlinedAt: !1474, atomGroup: 3, atomRank: 1)
!1480 = !DILocation(line: 286, column: 13, scope: !721, inlinedAt: !1474)
!1481 = !DILocation(line: 287, column: 13, scope: !721, inlinedAt: !1474, atomGroup: 4, atomRank: 1)
!1482 = !DILocation(line: 289, column: 10, scope: !718, inlinedAt: !1474, atomGroup: 5, atomRank: 2)
!1483 = !DILocation(line: 290, column: 18, scope: !718, inlinedAt: !1474)
!1484 = !DILocation(line: 290, column: 15, scope: !718, inlinedAt: !1474, atomGroup: 6, atomRank: 2)
!1485 = !DILocation(line: 291, column: 9, scope: !718, inlinedAt: !1474)
!1486 = !DILocation(line: 293, column: 5, scope: !702, inlinedAt: !1474, atomGroup: 7, atomRank: 1)
!1487 = distinct !DIAssignID()
!1488 = !DILocation(line: 552, column: 14, scope: !1489, atomGroup: 35, atomRank: 1)
!1489 = distinct !DILexicalBlock(scope: !19, file: !2, line: 552, column: 9)
!1490 = !DILocation(line: 553, column: 27, scope: !1491)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !2, line: 553, column: 13)
!1492 = distinct !DILexicalBlock(scope: !1489, file: !2, line: 552, column: 20)
!1493 = !DILocation(line: 553, column: 18, scope: !1491, atomGroup: 36, atomRank: 2)
!1494 = !DILocation(line: 553, column: 18, scope: !1491, atomGroup: 36, atomRank: 1)
!1495 = !DILocation(line: 554, column: 13, scope: !1496)
!1496 = distinct !DILexicalBlock(scope: !1491, file: !2, line: 553, column: 33)
!1497 = !DILocation(line: 555, column: 9, scope: !1496)
!1498 = !DILocation(line: 556, column: 13, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1491, file: !2, line: 555, column: 16)
!1500 = !DILocation(line: 559, column: 9, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1489, file: !2, line: 558, column: 12)
!1502 = !DILocation(line: 561, column: 16, scope: !19, atomGroup: 37, atomRank: 1)
!1503 = !DILocation(line: 563, column: 38, scope: !193)
!1504 = !DILocation(line: 563, column: 38, scope: !193, atomGroup: 38, atomRank: 2)
!1505 = !DILocation(line: 0, scope: !193)
!1506 = !DILocation(line: 563, column: 54, scope: !193, atomGroup: 39, atomRank: 2)
!1507 = !DILocation(line: 563, column: 93, scope: !200, atomGroup: 40, atomRank: 1)
!1508 = !DILocation(line: 563, column: 106, scope: !198, atomGroup: 42, atomRank: 2)
!1509 = !DILocation(line: 563, column: 105, scope: !198, atomGroup: 42, atomRank: 1)
!1510 = !DILocation(line: 563, column: 112, scope: !198)
!1511 = !DILocation(line: 563, column: 120, scope: !198, atomGroup: 43, atomRank: 1)
!1512 = !DILocation(line: 563, column: 131, scope: !197)
!1513 = !DILocation(line: 563, column: 131, scope: !197, atomGroup: 44, atomRank: 2)
!1514 = !DILocation(line: 563, column: 152, scope: !197, atomGroup: 44, atomRank: 1)
!1515 = !DILocation(line: 563, column: 155, scope: !197)
!1516 = !DILocation(line: 563, column: 155, scope: !197, atomGroup: 45, atomRank: 2)
!1517 = !DILocation(line: 563, column: 163, scope: !197, atomGroup: 45, atomRank: 1)
!1518 = !DILocation(line: 563, column: 172, scope: !197)
!1519 = !DILocation(line: 563, column: 177, scope: !197)
!1520 = !DILocation(line: 563, column: 177, scope: !197, atomGroup: 46, atomRank: 2)
!1521 = !DILocation(line: 563, column: 183, scope: !197, atomGroup: 46, atomRank: 1)
!1522 = !DILocation(line: 563, column: 277, scope: !196)
!1523 = !DILocation(line: 563, column: 295, scope: !196, atomGroup: 49, atomRank: 2)
!1524 = !DILocation(line: 563, column: 320, scope: !196)
!1525 = !DILocation(line: 563, column: 347, scope: !1526, atomGroup: 50, atomRank: 2)
!1526 = distinct !DILexicalBlock(scope: !196, file: !2, line: 563, column: 346)
!1527 = !DILocation(line: 563, column: 349, scope: !1526, atomGroup: 50, atomRank: 1)
!1528 = !DILocation(line: 563, column: 364, scope: !196)
!1529 = !DILocation(line: 563, column: 369, scope: !196, atomGroup: 53, atomRank: 1)
!1530 = distinct !DIAssignID()
!1531 = !DILocation(line: 563, column: 375, scope: !196)
!1532 = !DILocation(line: 563, column: 377, scope: !196, atomGroup: 54, atomRank: 1)
!1533 = distinct !DIAssignID()
!1534 = !DILocation(line: 563, column: 405, scope: !196, atomGroup: 55, atomRank: 2)
!1535 = !DILocation(line: 563, column: 387, scope: !196)
!1536 = !DILocation(line: 563, column: 389, scope: !196, atomGroup: 56, atomRank: 1)
!1537 = distinct !DIAssignID()
!1538 = !DILocation(line: 563, column: 382, scope: !196)
!1539 = !DILocation(line: 563, column: 384, scope: !196, atomGroup: 55, atomRank: 1)
!1540 = distinct !DIAssignID()
!1541 = !DILocation(line: 563, column: 432, scope: !196)
!1542 = !DILocation(line: 563, column: 432, scope: !196, atomGroup: 57, atomRank: 2)
!1543 = !DILocation(line: 563, column: 414, scope: !196)
!1544 = !DILocation(line: 563, column: 416, scope: !196, atomGroup: 58, atomRank: 1)
!1545 = distinct !DIAssignID()
!1546 = !DILocation(line: 563, column: 409, scope: !196)
!1547 = !DILocation(line: 563, column: 411, scope: !196, atomGroup: 57, atomRank: 1)
!1548 = distinct !DIAssignID()
!1549 = !DILocation(line: 563, column: 453, scope: !196)
!1550 = !DILocation(line: 563, column: 468, scope: !196)
!1551 = !DILocation(line: 563, column: 469, scope: !196)
!1552 = !DILocation(line: 563, column: 454, scope: !196)
!1553 = !DILocation(line: 563, column: 488, scope: !196)
!1554 = !DILocation(line: 563, column: 489, scope: !196)
!1555 = !DILocation(line: 563, column: 474, scope: !196)
!1556 = !DILocation(line: 563, column: 509, scope: !196)
!1557 = !DILocation(line: 563, column: 495, scope: !196, atomGroup: 59, atomRank: 2)
!1558 = !DILocation(line: 563, column: 436, scope: !196)
!1559 = !DILocation(line: 563, column: 438, scope: !196, atomGroup: 59, atomRank: 1)
!1560 = distinct !DIAssignID()
!1561 = !DILocation(line: 563, column: 516, scope: !196, atomGroup: 60, atomRank: 2)
!1562 = !DILocation(line: 563, column: 513, scope: !196)
!1563 = !DILocation(line: 563, column: 514, scope: !196, atomGroup: 60, atomRank: 1)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 563, column: 542, scope: !196, atomGroup: 61, atomRank: 2)
!1566 = !DILocation(line: 563, column: 533, scope: !196)
!1567 = !DILocation(line: 563, column: 538, scope: !196, atomGroup: 61, atomRank: 1)
!1568 = distinct !DIAssignID()
!1569 = !DILocation(line: 563, column: 562, scope: !196)
!1570 = !DILocation(line: 563, column: 577, scope: !196, atomGroup: 62, atomRank: 2)
!1571 = !DILocation(line: 563, column: 559, scope: !196)
!1572 = !DILocation(line: 563, column: 561, scope: !196, atomGroup: 62, atomRank: 1)
!1573 = distinct !DIAssignID()
!1574 = !DILocation(line: 563, column: 598, scope: !196)
!1575 = !DILocation(line: 563, column: 613, scope: !196, atomGroup: 63, atomRank: 2)
!1576 = !DILocation(line: 563, column: 595, scope: !196)
!1577 = !DILocation(line: 563, column: 597, scope: !196, atomGroup: 63, atomRank: 1)
!1578 = distinct !DIAssignID()
!1579 = !DILocation(line: 563, column: 629, scope: !196)
!1580 = !DILocation(line: 563, column: 657, scope: !196, atomGroup: 64, atomRank: 1)
!1581 = !DILocation(line: 563, column: 660, scope: !197)
!1582 = !DILocation(line: 563, column: 660, scope: !196)
!1583 = !DILocation(line: 565, column: 1, scope: !19)
!1584 = !DILocation(line: 565, column: 1, scope: !19, atomGroup: 65, atomRank: 1)
!1585 = !DISubprogram(name: "BtlObjBody_BeginFrame", scope: !2, file: !2, line: 76, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1586 = !DISubprogram(name: "BtlCharApi_TestStageBreakB", scope: !2, file: !2, line: 90, type: !1587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1587 = !DISubroutineType(types: !1588)
!1588 = !{!35, !35}
!1589 = !DISubprogram(name: "Port_TerrainEnabled", scope: !1590, file: !1590, line: 8, type: !1591, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1590 = !DIFile(filename: "port/include/mod_terrain_bridge.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1591 = !DISubroutineType(types: !1592)
!1592 = !{!36}
!1593 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 563, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1594 = !DISubroutineType(types: !1595)
!1595 = !{!51, !36}
!1596 = !DISubprogram(name: "Port_TerrainAdd", scope: !1590, file: !1590, line: 11, type: !1597, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1597 = !DISubroutineType(types: !1598)
!1598 = !{!36, !144}
!1599 = !DISubprogram(name: "BtlStage_GetObjType", scope: !2, file: !2, line: 87, type: !1587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1600 = !DISubprogram(name: "BtlCharApi_TestStageBreakA", scope: !2, file: !2, line: 89, type: !1587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1601 = !DISubprogram(name: "BtlStage_DestroyObj", scope: !2, file: !2, line: 85, type: !1602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1602 = !DISubroutineType(types: !1603)
!1603 = !{!35, !35, !35, !548}
!1604 = distinct !DISubprogram(name: "StgCol_SegCb", scope: !2, file: !2, line: 609, type: !1605, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1641, keyInstructions: true)
!1605 = !DISubroutineType(types: !1606)
!1606 = !{!35, !135, !1607}
!1607 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1608, size: 64)
!1608 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColCtx", file: !24, line: 194, baseType: !1609)
!1609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColCtx", file: !24, line: 182, size: 1664, elements: !1610)
!1610 = !{!1611, !1612, !1618, !1619, !1625, !1626, !1627, !1628, !1629, !1639, !1640}
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !1609, file: !24, line: 183, baseType: !74, size: 256)
!1612 = !DIDerivedType(tag: DW_TAG_member, name: "seg", scope: !1609, file: !24, line: 184, baseType: !1613, size: 256, offset: 256)
!1613 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSeg", file: !24, line: 57, baseType: !1614)
!1614 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSeg", file: !24, line: 54, size: 256, elements: !1615)
!1615 = !{!1616, !1617}
!1616 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1614, file: !24, line: 55, baseType: !46, size: 128, align: 128)
!1617 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1614, file: !24, line: 56, baseType: !46, size: 128, align: 128, offset: 128)
!1618 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !1609, file: !24, line: 185, baseType: !173, size: 192, offset: 512)
!1619 = !DIDerivedType(tag: DW_TAG_member, name: "ray", scope: !1609, file: !24, line: 186, baseType: !1620, size: 256, offset: 768)
!1620 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColRay", file: !24, line: 63, baseType: !1621)
!1621 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColRay", file: !24, line: 60, size: 256, elements: !1622)
!1622 = !{!1623, !1624}
!1623 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !1621, file: !24, line: 61, baseType: !46, size: 128, align: 128)
!1624 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1621, file: !24, line: 62, baseType: !46, size: 128, align: 128, offset: 128)
!1625 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !1609, file: !24, line: 187, baseType: !50, size: 32, offset: 1024)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !1609, file: !24, line: 188, baseType: !177, size: 96, offset: 1056)
!1627 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1609, file: !24, line: 189, baseType: !46, size: 128, align: 128, offset: 1152)
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !1609, file: !24, line: 190, baseType: !116, size: 256, offset: 1280)
!1629 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !1609, file: !24, line: 191, baseType: !1630, size: 32, offset: 1536)
!1630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1631, size: 32)
!1631 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColTriList", file: !24, line: 179, baseType: !1632)
!1632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColTriList", file: !24, line: 176, size: 32896, elements: !1633)
!1633 = !{!1634, !1635}
!1634 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1632, file: !24, line: 177, baseType: !128, size: 32)
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "tris", scope: !1632, file: !24, line: 178, baseType: !1636, size: 32768, offset: 128)
!1636 = !DICompositeType(tag: DW_TAG_array_type, baseType: !146, size: 32768, elements: !1637)
!1637 = !{!1638}
!1638 = !DISubrange(count: 64)
!1639 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !1609, file: !24, line: 192, baseType: !35, size: 32, offset: 1568)
!1640 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !1609, file: !24, line: 193, baseType: !35, size: 32, offset: 1600)
!1641 = !{!1642, !1643, !1644, !1645, !1646, !1647}
!1642 = !DILocalVariable(name: "node", arg: 1, scope: !1604, file: !2, line: 609, type: !135)
!1643 = !DILocalVariable(name: "ctx", arg: 2, scope: !1604, file: !2, line: 609, type: !1607)
!1644 = !DILocalVariable(name: "tri", scope: !1604, file: !2, line: 610, type: !146)
!1645 = !DILocalVariable(name: "pos", scope: !1604, file: !2, line: 611, type: !46)
!1646 = !DILocalVariable(name: "dist", scope: !1604, file: !2, line: 612, type: !50)
!1647 = !DILocalVariable(name: "poly", scope: !1604, file: !2, line: 613, type: !487)
!1648 = distinct !DIAssignID()
!1649 = !DILocation(line: 0, scope: !1604)
!1650 = distinct !DIAssignID()
!1651 = distinct !DIAssignID()
!1652 = !DILocation(line: 610, column: 5, scope: !1604)
!1653 = !DILocation(line: 611, column: 5, scope: !1604)
!1654 = !DILocation(line: 612, column: 5, scope: !1604)
!1655 = !DILocation(line: 615, column: 28, scope: !1604)
!1656 = !DILocation(line: 615, column: 47, scope: !1604)
!1657 = !DILocation(line: 615, column: 12, scope: !1604, atomGroup: 1, atomRank: 3)
!1658 = !DILocation(line: 615, column: 12, scope: !1604, atomGroup: 1, atomRank: 2)
!1659 = !DILocation(line: 616, column: 15, scope: !1660)
!1660 = distinct !DILexicalBlock(scope: !1604, file: !2, line: 616, column: 9)
!1661 = !DILocation(line: 616, column: 21, scope: !1660)
!1662 = !DILocation(line: 616, column: 21, scope: !1660, atomGroup: 2, atomRank: 2)
!1663 = !DILocation(line: 616, column: 21, scope: !1660, atomGroup: 2, atomRank: 1)
!1664 = !DILocation(line: 619, column: 26, scope: !1604)
!1665 = !DILocation(line: 619, column: 57, scope: !1604)
!1666 = !DILocation(line: 619, column: 68, scope: !1604)
!1667 = !DILocation(line: 619, column: 5, scope: !1604)
!1668 = !DILocation(line: 620, column: 20, scope: !1604)
!1669 = !DILocation(line: 620, column: 32, scope: !1604)
!1670 = !DILocation(line: 620, column: 25, scope: !1604)
!1671 = !DILocation(line: 620, column: 5, scope: !1604)
!1672 = !DILocation(line: 621, column: 30, scope: !1673)
!1673 = distinct !DILexicalBlock(scope: !1604, file: !2, line: 621, column: 9)
!1674 = !DILocation(line: 621, column: 9, scope: !1673)
!1675 = !DILocation(line: 621, column: 9, scope: !1673, atomGroup: 4, atomRank: 2)
!1676 = !DILocation(line: 621, column: 9, scope: !1673, atomGroup: 4, atomRank: 1)
!1677 = !DILocation(line: 622, column: 18, scope: !1678)
!1678 = distinct !DILexicalBlock(scope: !1679, file: !2, line: 622, column: 13)
!1679 = distinct !DILexicalBlock(scope: !1673, file: !2, line: 621, column: 55)
!1680 = !DILocation(line: 622, column: 25, scope: !1678)
!1681 = !DILocation(line: 622, column: 23, scope: !1678, atomGroup: 5, atomRank: 2)
!1682 = !DILocation(line: 622, column: 23, scope: !1678, atomGroup: 5, atomRank: 1)
!1683 = !DILocation(line: 623, column: 18, scope: !1684)
!1684 = distinct !DILexicalBlock(scope: !1678, file: !2, line: 622, column: 31)
!1685 = !DILocation(line: 623, column: 25, scope: !1684, atomGroup: 6, atomRank: 1)
!1686 = !DILocation(line: 624, column: 29, scope: !1684)
!1687 = !DILocation(line: 624, column: 13, scope: !1684)
!1688 = !DILocation(line: 625, column: 18, scope: !1684)
!1689 = !DILocation(line: 625, column: 22, scope: !1684, atomGroup: 7, atomRank: 1)
!1690 = !DILocation(line: 626, column: 25, scope: !1684, atomGroup: 8, atomRank: 2)
!1691 = !DILocation(line: 626, column: 23, scope: !1684, atomGroup: 8, atomRank: 1)
!1692 = !DILocation(line: 627, column: 13, scope: !1684, atomGroup: 9, atomRank: 1)
!1693 = !DILocation(line: 631, column: 1, scope: !1604)
!1694 = !DILocation(line: 631, column: 1, scope: !1604, atomGroup: 11, atomRank: 1)
!1695 = !DISubprogram(name: "ColSeg_TestTri", scope: !2, file: !2, line: 66, type: !1696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1696 = !DISubroutineType(types: !1697)
!1697 = !{!35, !1698, !555, !548, !556}
!1698 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1613, size: 64)
!1699 = distinct !DISubprogram(name: "StgCol_CollectCb", scope: !2, file: !2, line: 634, type: !1605, scopeLine: 634, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1700, keyInstructions: true)
!1700 = !{!1701, !1702, !1703, !1704, !1705}
!1701 = !DILocalVariable(name: "node", arg: 1, scope: !1699, file: !2, line: 634, type: !135)
!1702 = !DILocalVariable(name: "ctx", arg: 2, scope: !1699, file: !2, line: 634, type: !1607)
!1703 = !DILocalVariable(name: "tri", scope: !1699, file: !2, line: 635, type: !146)
!1704 = !DILocalVariable(name: "pos", scope: !1699, file: !2, line: 636, type: !46)
!1705 = !DILocalVariable(name: "poly", scope: !1699, file: !2, line: 637, type: !487)
!1706 = distinct !DIAssignID()
!1707 = !DILocation(line: 0, scope: !1699)
!1708 = distinct !DIAssignID()
!1709 = !DILocation(line: 635, column: 5, scope: !1699)
!1710 = !DILocation(line: 636, column: 5, scope: !1699)
!1711 = !DILocation(line: 639, column: 28, scope: !1699)
!1712 = !DILocation(line: 639, column: 47, scope: !1699)
!1713 = !DILocation(line: 639, column: 12, scope: !1699, atomGroup: 1, atomRank: 3)
!1714 = !DILocation(line: 639, column: 12, scope: !1699, atomGroup: 1, atomRank: 2)
!1715 = !DILocation(line: 640, column: 15, scope: !1716)
!1716 = distinct !DILexicalBlock(scope: !1699, file: !2, line: 640, column: 9)
!1717 = !DILocation(line: 640, column: 21, scope: !1716)
!1718 = !DILocation(line: 640, column: 21, scope: !1716, atomGroup: 2, atomRank: 2)
!1719 = !DILocation(line: 640, column: 21, scope: !1716, atomGroup: 2, atomRank: 1)
!1720 = !DILocation(line: 643, column: 26, scope: !1699)
!1721 = !DILocation(line: 643, column: 57, scope: !1699)
!1722 = !DILocation(line: 643, column: 68, scope: !1699)
!1723 = !DILocation(line: 643, column: 5, scope: !1699)
!1724 = !DILocation(line: 644, column: 20, scope: !1699)
!1725 = !DILocation(line: 644, column: 32, scope: !1699)
!1726 = !DILocation(line: 644, column: 25, scope: !1699)
!1727 = !DILocation(line: 644, column: 5, scope: !1699)
!1728 = !DILocation(line: 645, column: 9, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1699, file: !2, line: 645, column: 9)
!1730 = !DILocation(line: 645, column: 9, scope: !1729, atomGroup: 4, atomRank: 2)
!1731 = !DILocation(line: 645, column: 9, scope: !1729, atomGroup: 4, atomRank: 1)
!1732 = !DILocation(line: 646, column: 18, scope: !1733)
!1733 = distinct !DILexicalBlock(scope: !1734, file: !2, line: 646, column: 13)
!1734 = distinct !DILexicalBlock(scope: !1729, file: !2, line: 645, column: 54)
!1735 = !DILocation(line: 646, column: 23, scope: !1733, atomGroup: 5, atomRank: 2)
!1736 = !DILocation(line: 646, column: 23, scope: !1733, atomGroup: 5, atomRank: 1)
!1737 = !DILocation(line: 647, column: 28, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !2, line: 647, column: 17)
!1739 = distinct !DILexicalBlock(scope: !1733, file: !2, line: 646, column: 29)
!1740 = !DILocation(line: 647, column: 34, scope: !1738, atomGroup: 6, atomRank: 2)
!1741 = !DILocation(line: 647, column: 34, scope: !1738, atomGroup: 6, atomRank: 1)
!1742 = !DILocation(line: 648, column: 71, scope: !1743)
!1743 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 647, column: 42)
!1744 = !DILocation(line: 648, column: 17, scope: !1743)
!1745 = !DILocation(line: 648, column: 140, scope: !1743, atomGroup: 7, atomRank: 1)
!1746 = !DILocation(line: 649, column: 22, scope: !1743)
!1747 = !DILocation(line: 649, column: 33, scope: !1743)
!1748 = !DILocation(line: 649, column: 33, scope: !1743, atomGroup: 8, atomRank: 2)
!1749 = !DILocation(line: 649, column: 33, scope: !1743, atomGroup: 8, atomRank: 1)
!1750 = !DILocation(line: 650, column: 13, scope: !1743)
!1751 = !DILocation(line: 652, column: 14, scope: !1734)
!1752 = !DILocation(line: 652, column: 18, scope: !1734, atomGroup: 9, atomRank: 1)
!1753 = !DILocation(line: 653, column: 9, scope: !1734, atomGroup: 10, atomRank: 1)
!1754 = !DILocation(line: 656, column: 1, scope: !1699)
!1755 = !DILocation(line: 656, column: 1, scope: !1699, atomGroup: 12, atomRank: 1)
!1756 = distinct !DISubprogram(name: "StgCol_InitSegCtx", scope: !2, file: !2, line: 659, type: !1757, scopeLine: 659, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1759, keyInstructions: true)
!1757 = !DISubroutineType(types: !1758)
!1758 = !{null, !1607, !1698}
!1759 = !{!1760, !1761, !1762}
!1760 = !DILocalVariable(name: "ctx", arg: 1, scope: !1756, file: !2, line: 659, type: !1607)
!1761 = !DILocalVariable(name: "seg", arg: 2, scope: !1756, file: !2, line: 659, type: !1698)
!1762 = !DILocalVariable(name: "far", scope: !1756, file: !2, line: 660, type: !50)
!1763 = !DILocation(line: 0, scope: !1756)
!1764 = !DILocation(line: 662, column: 5, scope: !1756)
!1765 = !DILocation(line: 663, column: 10, scope: !1756)
!1766 = !DILocation(line: 663, column: 16, scope: !1756, atomGroup: 1, atomRank: 1)
!1767 = !DILocation(line: 664, column: 27, scope: !1756)
!1768 = !DILocation(line: 664, column: 5, scope: !1756)
!1769 = !DILocation(line: 665, column: 42, scope: !1756)
!1770 = !DILocation(line: 665, column: 17, scope: !1756, atomGroup: 2, atomRank: 2)
!1771 = !DILocation(line: 665, column: 10, scope: !1756)
!1772 = !DILocation(line: 665, column: 15, scope: !1756, atomGroup: 2, atomRank: 1)
!1773 = !DILocation(line: 666, column: 26, scope: !1756)
!1774 = !DILocation(line: 666, column: 5, scope: !1756)
!1775 = !DILocation(line: 667, column: 11, scope: !1756, atomGroup: 3, atomRank: 2)
!1776 = !DILocation(line: 668, column: 10, scope: !1756)
!1777 = !DILocation(line: 668, column: 14, scope: !1756, atomGroup: 4, atomRank: 1)
!1778 = !DILocation(line: 669, column: 15, scope: !1756, atomGroup: 5, atomRank: 1)
!1779 = !DILocation(line: 670, column: 1, scope: !1756, atomGroup: 6, atomRank: 1)
!1780 = !DISubprogram(name: "ColBounds_OfSeg", scope: !2, file: !2, line: 71, type: !1781, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1781 = !DISubroutineType(types: !1782)
!1782 = !{null, !307, !1698}
!1783 = !DISubprogram(name: "Vec3_Dist", scope: !2, file: !2, line: 45, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1784 = !DISubprogram(name: "ColRay_FromSeg", scope: !2, file: !2, line: 70, type: !1785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{null, !1787, !1698}
!1787 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1620, size: 64)
!1788 = distinct !DISubprogram(name: "StgCol_InitSphereCtx", scope: !2, file: !2, line: 673, type: !1789, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1792, keyInstructions: true)
!1789 = !DISubroutineType(types: !1790)
!1790 = !{null, !1607, !732, !1791}
!1791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1631, size: 64)
!1792 = !{!1793, !1794, !1795}
!1793 = !DILocalVariable(name: "ctx", arg: 1, scope: !1788, file: !2, line: 673, type: !1607)
!1794 = !DILocalVariable(name: "sphere", arg: 2, scope: !1788, file: !2, line: 673, type: !732)
!1795 = !DILocalVariable(name: "list", arg: 3, scope: !1788, file: !2, line: 673, type: !1791)
!1796 = !DILocation(line: 0, scope: !1788)
!1797 = !DILocation(line: 674, column: 5, scope: !1788)
!1798 = !DILocation(line: 675, column: 19, scope: !1788, atomGroup: 1, atomRank: 1)
!1799 = !DILocation(line: 676, column: 30, scope: !1788)
!1800 = !DILocation(line: 676, column: 5, scope: !1788)
!1801 = !DILocation(line: 677, column: 17, scope: !1788, atomGroup: 2, atomRank: 2)
!1802 = !DILocation(line: 677, column: 10, scope: !1788)
!1803 = !DILocation(line: 677, column: 15, scope: !1788, atomGroup: 2, atomRank: 1)
!1804 = !DILocation(line: 678, column: 14, scope: !1805, atomGroup: 3, atomRank: 2)
!1805 = distinct !DILexicalBlock(scope: !1788, file: !2, line: 678, column: 9)
!1806 = !DILocation(line: 678, column: 14, scope: !1805, atomGroup: 3, atomRank: 1)
!1807 = !DILocation(line: 679, column: 21, scope: !1808, atomGroup: 4, atomRank: 1)
!1808 = distinct !DILexicalBlock(scope: !1805, file: !2, line: 678, column: 20)
!1809 = !DILocation(line: 680, column: 5, scope: !1808)
!1810 = !DILocation(line: 681, column: 10, scope: !1788)
!1811 = !DILocation(line: 681, column: 14, scope: !1788, atomGroup: 5, atomRank: 1)
!1812 = !DILocation(line: 682, column: 1, scope: !1788, atomGroup: 6, atomRank: 1)
!1813 = !DISubprogram(name: "ColBounds_OfSphere", scope: !2, file: !2, line: 69, type: !1814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1814 = !DISubroutineType(types: !1815)
!1815 = !{null, !307, !732}
!1816 = distinct !DISubprogram(name: "StgCol_GetZoneBox", scope: !2, file: !2, line: 685, type: !1817, scopeLine: 685, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1819, keyInstructions: true)
!1817 = !DISubroutineType(types: !1818)
!1818 = !{null, !307, !35}
!1819 = !{!1820, !1821, !1822, !1823, !1824}
!1820 = !DILocalVariable(name: "box", arg: 1, scope: !1816, file: !2, line: 685, type: !307)
!1821 = !DILocalVariable(name: "zoneIdx", arg: 2, scope: !1816, file: !2, line: 685, type: !35)
!1822 = !DILocalVariable(name: "zones", scope: !1816, file: !2, line: 686, type: !574)
!1823 = !DILocalVariable(name: "lo", scope: !1816, file: !2, line: 687, type: !46)
!1824 = !DILocalVariable(name: "hi", scope: !1816, file: !2, line: 688, type: !46)
!1825 = distinct !DIAssignID()
!1826 = !DILocation(line: 0, scope: !1816)
!1827 = distinct !DIAssignID()
!1828 = !DILocation(line: 686, column: 41, scope: !1816)
!1829 = !DILocation(line: 686, column: 52, scope: !1816)
!1830 = !DILocation(line: 686, column: 52, scope: !1816, atomGroup: 1, atomRank: 2)
!1831 = !DILocation(line: 687, column: 5, scope: !1816)
!1832 = !DILocation(line: 687, column: 15, scope: !1816, atomGroup: 2, atomRank: 1)
!1833 = distinct !DIAssignID()
!1834 = !DILocation(line: 688, column: 5, scope: !1816)
!1835 = !DILocation(line: 688, column: 15, scope: !1816, atomGroup: 3, atomRank: 1)
!1836 = distinct !DIAssignID()
!1837 = !DILocation(line: 690, column: 5, scope: !1816)
!1838 = !DILocation(line: 691, column: 12, scope: !1816)
!1839 = !DILocation(line: 691, column: 27, scope: !1816)
!1840 = !DILocation(line: 691, column: 34, scope: !1816)
!1841 = !DILocation(line: 691, column: 53, scope: !1816)
!1842 = !DILocation(line: 691, column: 58, scope: !1816)
!1843 = !DILocation(line: 691, column: 36, scope: !1816, atomGroup: 4, atomRank: 2)
!1844 = !DILocation(line: 691, column: 10, scope: !1816, atomGroup: 4, atomRank: 1)
!1845 = distinct !DIAssignID()
!1846 = !DILocation(line: 692, column: 34, scope: !1816)
!1847 = !DILocation(line: 692, column: 58, scope: !1816)
!1848 = !DILocation(line: 692, column: 36, scope: !1816, atomGroup: 5, atomRank: 2)
!1849 = !DILocation(line: 692, column: 8, scope: !1816)
!1850 = !DILocation(line: 692, column: 10, scope: !1816, atomGroup: 5, atomRank: 1)
!1851 = distinct !DIAssignID()
!1852 = !DILocation(line: 693, column: 36, scope: !1816, atomGroup: 6, atomRank: 2)
!1853 = !DILocation(line: 693, column: 10, scope: !1816, atomGroup: 6, atomRank: 1)
!1854 = distinct !DIAssignID()
!1855 = !DILocation(line: 694, column: 36, scope: !1816, atomGroup: 7, atomRank: 2)
!1856 = !DILocation(line: 694, column: 8, scope: !1816)
!1857 = !DILocation(line: 694, column: 10, scope: !1816, atomGroup: 7, atomRank: 1)
!1858 = distinct !DIAssignID()
!1859 = !DILocation(line: 695, column: 5, scope: !1816)
!1860 = !DILocation(line: 696, column: 5, scope: !1816)
!1861 = !DILocation(line: 697, column: 1, scope: !1816)
!1862 = !DILocation(line: 697, column: 1, scope: !1816, atomGroup: 8, atomRank: 1)
!1863 = !DISubprogram(name: "StgAabb_SetEmpty", scope: !2, file: !2, line: 54, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1864 = !DISubroutineType(types: !1865)
!1865 = !{null, !307}
!1866 = !DISubprogram(name: "ColBox_AddPointKeepW", scope: !2, file: !2, line: 57, type: !1867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1867 = !DISubroutineType(types: !1868)
!1868 = !{null, !307, !548}
!1869 = distinct !DISubprogram(name: "StgCol_ClipSegToZone", scope: !2, file: !2, line: 702, type: !1870, scopeLine: 703, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1872, keyInstructions: true)
!1870 = !DISubroutineType(types: !1871)
!1871 = !{null, !307, !35, !35, !35, !1607, !307, !548}
!1872 = !{!1873, !1874, !1875, !1876, !1877, !1878, !1879, !1880}
!1873 = !DILocalVariable(name: "out", arg: 1, scope: !1869, file: !2, line: 702, type: !307)
!1874 = !DILocalVariable(name: "cur", arg: 2, scope: !1869, file: !2, line: 702, type: !35)
!1875 = !DILocalVariable(name: "from", arg: 3, scope: !1869, file: !2, line: 702, type: !35)
!1876 = !DILocalVariable(name: "to", arg: 4, scope: !1869, file: !2, line: 702, type: !35)
!1877 = !DILocalVariable(name: "ctx", arg: 5, scope: !1869, file: !2, line: 702, type: !1607)
!1878 = !DILocalVariable(name: "zoneBox", arg: 6, scope: !1869, file: !2, line: 702, type: !307)
!1879 = !DILocalVariable(name: "entry", arg: 7, scope: !1869, file: !2, line: 703, type: !548)
!1880 = !DILocalVariable(name: "back", scope: !1869, file: !2, line: 704, type: !1620)
!1881 = distinct !DIAssignID()
!1882 = !DILocation(line: 0, scope: !1869)
!1883 = !DILocation(line: 704, column: 5, scope: !1869)
!1884 = !DILocation(line: 706, column: 5, scope: !1869)
!1885 = !DILocation(line: 707, column: 14, scope: !1886, atomGroup: 1, atomRank: 2)
!1886 = distinct !DILexicalBlock(scope: !1869, file: !2, line: 707, column: 9)
!1887 = !DILocation(line: 707, column: 14, scope: !1886, atomGroup: 1, atomRank: 1)
!1888 = !DILocation(line: 708, column: 21, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1886, file: !2, line: 707, column: 21)
!1890 = !DILocation(line: 708, column: 21, scope: !1889, atomGroup: 2, atomRank: 1)
!1891 = !DILocation(line: 709, column: 9, scope: !1889, atomGroup: 3, atomRank: 1)
!1892 = !DILocation(line: 711, column: 13, scope: !1893, atomGroup: 4, atomRank: 2)
!1893 = distinct !DILexicalBlock(scope: !1869, file: !2, line: 711, column: 9)
!1894 = !DILocation(line: 711, column: 13, scope: !1893, atomGroup: 4, atomRank: 1)
!1895 = !DILocation(line: 712, column: 36, scope: !1896)
!1896 = distinct !DILexicalBlock(scope: !1893, file: !2, line: 711, column: 22)
!1897 = !DILocation(line: 712, column: 9, scope: !1896)
!1898 = !DILocation(line: 713, column: 21, scope: !1896)
!1899 = !DILocation(line: 713, column: 21, scope: !1896, atomGroup: 5, atomRank: 1)
!1900 = distinct !DIAssignID()
!1901 = !DILocation(line: 714, column: 43, scope: !1896)
!1902 = !DILocation(line: 714, column: 9, scope: !1896)
!1903 = !DILocation(line: 715, column: 26, scope: !1896)
!1904 = !DILocation(line: 715, column: 9, scope: !1896)
!1905 = !DILocation(line: 716, column: 13, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1896, file: !2, line: 716, column: 13)
!1907 = !DILocation(line: 716, column: 13, scope: !1906, atomGroup: 6, atomRank: 2)
!1908 = !DILocation(line: 716, column: 13, scope: !1906, atomGroup: 6, atomRank: 1)
!1909 = !DILocation(line: 717, column: 13, scope: !1910)
!1910 = distinct !DILexicalBlock(scope: !1906, file: !2, line: 716, column: 52)
!1911 = !DILocation(line: 718, column: 9, scope: !1910)
!1912 = !DILocation(line: 719, column: 20, scope: !1913, atomGroup: 7, atomRank: 2)
!1913 = distinct !DILexicalBlock(scope: !1893, file: !2, line: 719, column: 16)
!1914 = !DILocation(line: 719, column: 20, scope: !1913, atomGroup: 7, atomRank: 1)
!1915 = !DILocation(line: 720, column: 40, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1913, file: !2, line: 719, column: 27)
!1917 = !DILocation(line: 720, column: 9, scope: !1916)
!1918 = !DILocation(line: 721, column: 9, scope: !1916)
!1919 = !DILocation(line: 722, column: 5, scope: !1916)
!1920 = !DILocation(line: 723, column: 21, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1913, file: !2, line: 722, column: 12)
!1922 = !DILocation(line: 723, column: 21, scope: !1921, atomGroup: 8, atomRank: 1)
!1923 = distinct !DIAssignID()
!1924 = !DILocation(line: 724, column: 43, scope: !1921)
!1925 = !DILocation(line: 724, column: 9, scope: !1921)
!1926 = !DILocation(line: 725, column: 26, scope: !1921)
!1927 = !DILocation(line: 725, column: 9, scope: !1921)
!1928 = !DILocation(line: 726, column: 9, scope: !1921)
!1929 = !DILocation(line: 727, column: 13, scope: !1930)
!1930 = distinct !DILexicalBlock(scope: !1921, file: !2, line: 727, column: 13)
!1931 = !DILocation(line: 727, column: 13, scope: !1930, atomGroup: 9, atomRank: 2)
!1932 = !DILocation(line: 727, column: 13, scope: !1930, atomGroup: 9, atomRank: 1)
!1933 = !DILocation(line: 728, column: 13, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1930, file: !2, line: 727, column: 52)
!1935 = !DILocation(line: 729, column: 9, scope: !1934)
!1936 = !DILocation(line: 731, column: 1, scope: !1869)
!1937 = !DILocation(line: 731, column: 1, scope: !1869, atomGroup: 10, atomRank: 1)
!1938 = !DISubprogram(name: "ColBox_AddPoint", scope: !2, file: !2, line: 56, type: !1867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1939 = !DISubprogram(name: "ColBox_ClipRay", scope: !2, file: !2, line: 62, type: !1940, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1940 = !DISubroutineType(types: !1941)
!1941 = !{!35, !307, !1787, !548}
!1942 = distinct !DISubprogram(name: "StgCol_TraceZone", scope: !2, file: !2, line: 736, type: !1943, scopeLine: 736, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !1945, keyInstructions: true)
!1943 = !DISubroutineType(types: !1944)
!1944 = !{null, !35, !35, !35, !1607}
!1945 = !{!1946, !1947, !1948, !1949, !1950, !1951, !1952, !1953, !1954, !1955, !1956, !1957, !1958}
!1946 = !DILocalVariable(name: "cur", arg: 1, scope: !1942, file: !2, line: 736, type: !35)
!1947 = !DILocalVariable(name: "from", arg: 2, scope: !1942, file: !2, line: 736, type: !35)
!1948 = !DILocalVariable(name: "to", arg: 3, scope: !1942, file: !2, line: 736, type: !35)
!1949 = !DILocalVariable(name: "ctx", arg: 4, scope: !1942, file: !2, line: 736, type: !1607)
!1950 = !DILocalVariable(name: "res", scope: !1942, file: !2, line: 737, type: !272)
!1951 = !DILocalVariable(name: "zoneBox", scope: !1942, file: !2, line: 738, type: !173)
!1952 = !DILocalVariable(name: "box", scope: !1942, file: !2, line: 739, type: !173)
!1953 = !DILocalVariable(name: "entry", scope: !1942, file: !2, line: 740, type: !46)
!1954 = !DILocalVariable(name: "zones", scope: !1942, file: !2, line: 741, type: !574)
!1955 = !DILocalVariable(name: "last", scope: !1942, file: !2, line: 742, type: !35)
!1956 = !DILocalVariable(name: "obj", scope: !1942, file: !2, line: 743, type: !35)
!1957 = !DILocalVariable(name: "near", scope: !1942, file: !2, line: 744, type: !292)
!1958 = !DILocalVariable(name: "i", scope: !1942, file: !2, line: 745, type: !35)
!1959 = distinct !DIAssignID()
!1960 = !DILocation(line: 0, scope: !1816, inlinedAt: !1961)
!1961 = distinct !DILocation(line: 774, column: 17, scope: !1962)
!1962 = distinct !DILexicalBlock(scope: !1963, file: !2, line: 773, column: 56)
!1963 = distinct !DILexicalBlock(scope: !1964, file: !2, line: 773, column: 13)
!1964 = distinct !DILexicalBlock(scope: !1965, file: !2, line: 771, column: 20)
!1965 = distinct !DILexicalBlock(scope: !1966, file: !2, line: 771, column: 13)
!1966 = distinct !DILexicalBlock(scope: !1967, file: !2, line: 769, column: 12)
!1967 = distinct !DILexicalBlock(scope: !1942, file: !2, line: 762, column: 9)
!1968 = distinct !DIAssignID()
!1969 = distinct !DIAssignID()
!1970 = !DILocation(line: 0, scope: !1816, inlinedAt: !1971)
!1971 = distinct !DILocation(line: 753, column: 5, scope: !1942)
!1972 = distinct !DIAssignID()
!1973 = distinct !DIAssignID()
!1974 = !DILocation(line: 0, scope: !1942)
!1975 = distinct !DIAssignID()
!1976 = distinct !DIAssignID()
!1977 = distinct !DIAssignID()
!1978 = !DILocation(line: 737, column: 5, scope: !1942)
!1979 = !DILocation(line: 738, column: 5, scope: !1942)
!1980 = !DILocation(line: 739, column: 5, scope: !1942)
!1981 = !DILocation(line: 740, column: 5, scope: !1942)
!1982 = !DILocation(line: 741, column: 41, scope: !1942)
!1983 = !DILocation(line: 741, column: 52, scope: !1942)
!1984 = !DILocation(line: 741, column: 52, scope: !1942, atomGroup: 1, atomRank: 2)
!1985 = !DILocation(line: 747, column: 9, scope: !1986)
!1986 = distinct !DILexicalBlock(scope: !1942, file: !2, line: 747, column: 9)
!1987 = !DILocation(line: 747, column: 20, scope: !1986)
!1988 = !DILocation(line: 747, column: 25, scope: !1986)
!1989 = !DILocation(line: 747, column: 25, scope: !1986, atomGroup: 2, atomRank: 2)
!1990 = !DILocation(line: 747, column: 25, scope: !1986, atomGroup: 2, atomRank: 1)
!1991 = !DILocation(line: 750, column: 21, scope: !1942, atomGroup: 4, atomRank: 2)
!1992 = !DILocation(line: 750, column: 21, scope: !1942, atomGroup: 4, atomRank: 1)
!1993 = !DILocation(line: 751, column: 15, scope: !1942, atomGroup: 5, atomRank: 3)
!1994 = !DILocation(line: 752, column: 22, scope: !1942)
!1995 = !DILocation(line: 752, column: 22, scope: !1942, atomGroup: 6, atomRank: 2)
!1996 = !DILocation(line: 752, column: 22, scope: !1942, atomGroup: 6, atomRank: 1)
!1997 = !DILocation(line: 686, column: 41, scope: !1816, inlinedAt: !1971)
!1998 = !DILocation(line: 686, column: 52, scope: !1816, inlinedAt: !1971)
!1999 = !DILocation(line: 686, column: 52, scope: !1816, inlinedAt: !1971, atomGroup: 1, atomRank: 2)
!2000 = !DILocation(line: 687, column: 5, scope: !1816, inlinedAt: !1971)
!2001 = !DILocation(line: 687, column: 15, scope: !1816, inlinedAt: !1971, atomGroup: 2, atomRank: 1)
!2002 = distinct !DIAssignID()
!2003 = !DILocation(line: 688, column: 5, scope: !1816, inlinedAt: !1971)
!2004 = !DILocation(line: 688, column: 15, scope: !1816, inlinedAt: !1971, atomGroup: 3, atomRank: 1)
!2005 = distinct !DIAssignID()
!2006 = !DILocation(line: 690, column: 5, scope: !1816, inlinedAt: !1971)
!2007 = !DILocation(line: 691, column: 12, scope: !1816, inlinedAt: !1971)
!2008 = !DILocation(line: 691, column: 27, scope: !1816, inlinedAt: !1971)
!2009 = !DILocation(line: 691, column: 34, scope: !1816, inlinedAt: !1971)
!2010 = !DILocation(line: 691, column: 53, scope: !1816, inlinedAt: !1971)
!2011 = !DILocation(line: 691, column: 58, scope: !1816, inlinedAt: !1971)
!2012 = !DILocation(line: 691, column: 36, scope: !1816, inlinedAt: !1971, atomGroup: 4, atomRank: 2)
!2013 = !DILocation(line: 691, column: 10, scope: !1816, inlinedAt: !1971, atomGroup: 4, atomRank: 1)
!2014 = distinct !DIAssignID()
!2015 = !DILocation(line: 692, column: 34, scope: !1816, inlinedAt: !1971)
!2016 = !DILocation(line: 692, column: 58, scope: !1816, inlinedAt: !1971)
!2017 = !DILocation(line: 692, column: 36, scope: !1816, inlinedAt: !1971, atomGroup: 5, atomRank: 2)
!2018 = !DILocation(line: 692, column: 8, scope: !1816, inlinedAt: !1971)
!2019 = !DILocation(line: 692, column: 10, scope: !1816, inlinedAt: !1971, atomGroup: 5, atomRank: 1)
!2020 = distinct !DIAssignID()
!2021 = !DILocation(line: 693, column: 36, scope: !1816, inlinedAt: !1971, atomGroup: 6, atomRank: 2)
!2022 = !DILocation(line: 693, column: 10, scope: !1816, inlinedAt: !1971, atomGroup: 6, atomRank: 1)
!2023 = distinct !DIAssignID()
!2024 = !DILocation(line: 694, column: 36, scope: !1816, inlinedAt: !1971, atomGroup: 7, atomRank: 2)
!2025 = !DILocation(line: 694, column: 8, scope: !1816, inlinedAt: !1971)
!2026 = !DILocation(line: 694, column: 10, scope: !1816, inlinedAt: !1971, atomGroup: 7, atomRank: 1)
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 695, column: 5, scope: !1816, inlinedAt: !1971)
!2029 = !DILocation(line: 696, column: 5, scope: !1816, inlinedAt: !1971)
!2030 = !DILocation(line: 697, column: 1, scope: !1816, inlinedAt: !1971)
!2031 = !DILocation(line: 754, column: 42, scope: !2032)
!2032 = distinct !DILexicalBlock(scope: !1942, file: !2, line: 754, column: 9)
!2033 = !DILocation(line: 754, column: 10, scope: !2032)
!2034 = !DILocation(line: 754, column: 10, scope: !2032, atomGroup: 7, atomRank: 2)
!2035 = !DILocation(line: 754, column: 9, scope: !2032, atomGroup: 7, atomRank: 1)
!2036 = !DILocation(line: 757, column: 41, scope: !2037)
!2037 = distinct !DILexicalBlock(scope: !1942, file: !2, line: 757, column: 9)
!2038 = !DILocation(line: 757, column: 10, scope: !2037)
!2039 = !DILocation(line: 757, column: 10, scope: !2037, atomGroup: 9, atomRank: 2)
!2040 = !DILocation(line: 757, column: 9, scope: !2037, atomGroup: 9, atomRank: 1)
!2041 = !DILocation(line: 760, column: 5, scope: !1942)
!2042 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !2043, atomGroup: 1, atomRank: 1)
!2043 = distinct !DILocation(line: 761, column: 5, scope: !1942)
!2044 = !DILocation(line: 762, column: 32, scope: !1967)
!2045 = !DILocation(line: 762, column: 9, scope: !1967)
!2046 = !DILocation(line: 762, column: 9, scope: !1967, atomGroup: 11, atomRank: 2)
!2047 = !DILocation(line: 762, column: 9, scope: !1967, atomGroup: 11, atomRank: 1)
!2048 = !DILocation(line: 763, column: 36, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !1967, file: !2, line: 762, column: 81)
!2050 = !DILocation(line: 0, scope: !429, inlinedAt: !2051)
!2051 = distinct !DILocation(line: 763, column: 15, scope: !2049)
!2052 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2051, atomGroup: 71, atomRank: 1)
!2053 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 4, atomRank: 2)
!2054 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 4, atomRank: 1)
!2055 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 133, atomRank: 2)
!2056 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 133, atomRank: 1)
!2057 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 137, atomRank: 2)
!2058 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 137, atomRank: 1)
!2059 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 141, atomRank: 2)
!2060 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2051, atomGroup: 141, atomRank: 1)
!2061 = !DILocation(line: 192, column: 26, scope: !440, inlinedAt: !2051, atomGroup: 142, atomRank: 2)
!2062 = !DILocation(line: 192, column: 19, scope: !440, inlinedAt: !2051, atomGroup: 143, atomRank: 1)
!2063 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2051, atomGroup: 144, atomRank: 1)
!2064 = distinct !{!2064, !2065, !2066}
!2065 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2051)
!2066 = !DILocation(line: 196, column: 5, scope: !429, inlinedAt: !2051)
!2067 = !DILocation(line: 765, column: 18, scope: !2068)
!2068 = distinct !DILexicalBlock(scope: !2069, file: !2, line: 765, column: 17)
!2069 = distinct !DILexicalBlock(scope: !2070, file: !2, line: 764, column: 23)
!2070 = distinct !DILexicalBlock(scope: !2049, file: !2, line: 764, column: 13)
!2071 = !DILocation(line: 765, column: 18, scope: !2068, atomGroup: 14, atomRank: 2)
!2072 = !DILocation(line: 765, column: 17, scope: !2068, atomGroup: 14, atomRank: 1)
!2073 = !DILocation(line: 766, column: 22, scope: !2074)
!2074 = distinct !DILexicalBlock(scope: !2068, file: !2, line: 765, column: 45)
!2075 = !DILocation(line: 766, column: 26, scope: !2074, atomGroup: 15, atomRank: 1)
!2076 = !DILocation(line: 767, column: 13, scope: !2074)
!2077 = !DILocation(line: 770, column: 26, scope: !1966)
!2078 = !DILocation(line: 770, column: 26, scope: !1966, atomGroup: 16, atomRank: 2)
!2079 = !DILocation(line: 770, column: 26, scope: !1966, atomGroup: 16, atomRank: 1)
!2080 = !DILocation(line: 771, column: 13, scope: !1965, atomGroup: 17, atomRank: 1)
!2081 = !DILocation(line: 772, column: 31, scope: !1964)
!2082 = !DILocation(line: 772, column: 31, scope: !1964, atomGroup: 18, atomRank: 2)
!2083 = !DILocation(line: 773, column: 40, scope: !1963)
!2084 = !DILocation(line: 773, column: 27, scope: !1963, atomGroup: 98, atomRank: 1)
!2085 = !DILocation(line: 773, column: 13, scope: !1964, atomGroup: 99, atomRank: 1)
!2086 = !DILocation(line: 774, column: 45, scope: !1962)
!2087 = !DILocation(line: 686, column: 41, scope: !1816, inlinedAt: !1961)
!2088 = !DILocation(line: 686, column: 52, scope: !1816, inlinedAt: !1961)
!2089 = !DILocation(line: 686, column: 52, scope: !1816, inlinedAt: !1961, atomGroup: 1, atomRank: 2)
!2090 = !DILocation(line: 687, column: 5, scope: !1816, inlinedAt: !1961)
!2091 = !DILocation(line: 687, column: 15, scope: !1816, inlinedAt: !1961, atomGroup: 2, atomRank: 1)
!2092 = distinct !DIAssignID()
!2093 = !DILocation(line: 688, column: 5, scope: !1816, inlinedAt: !1961)
!2094 = !DILocation(line: 688, column: 15, scope: !1816, inlinedAt: !1961, atomGroup: 3, atomRank: 1)
!2095 = distinct !DIAssignID()
!2096 = !DILocation(line: 690, column: 5, scope: !1816, inlinedAt: !1961)
!2097 = !DILocation(line: 691, column: 12, scope: !1816, inlinedAt: !1961)
!2098 = !DILocation(line: 691, column: 27, scope: !1816, inlinedAt: !1961)
!2099 = !DILocation(line: 691, column: 34, scope: !1816, inlinedAt: !1961)
!2100 = !DILocation(line: 691, column: 53, scope: !1816, inlinedAt: !1961)
!2101 = !DILocation(line: 691, column: 58, scope: !1816, inlinedAt: !1961)
!2102 = !DILocation(line: 691, column: 36, scope: !1816, inlinedAt: !1961, atomGroup: 4, atomRank: 2)
!2103 = !DILocation(line: 691, column: 10, scope: !1816, inlinedAt: !1961, atomGroup: 4, atomRank: 1)
!2104 = distinct !DIAssignID()
!2105 = !DILocation(line: 692, column: 34, scope: !1816, inlinedAt: !1961)
!2106 = !DILocation(line: 692, column: 58, scope: !1816, inlinedAt: !1961)
!2107 = !DILocation(line: 692, column: 36, scope: !1816, inlinedAt: !1961, atomGroup: 5, atomRank: 2)
!2108 = !DILocation(line: 692, column: 10, scope: !1816, inlinedAt: !1961, atomGroup: 5, atomRank: 1)
!2109 = distinct !DIAssignID()
!2110 = !DILocation(line: 693, column: 36, scope: !1816, inlinedAt: !1961, atomGroup: 6, atomRank: 2)
!2111 = !DILocation(line: 693, column: 10, scope: !1816, inlinedAt: !1961, atomGroup: 6, atomRank: 1)
!2112 = distinct !DIAssignID()
!2113 = !DILocation(line: 694, column: 36, scope: !1816, inlinedAt: !1961, atomGroup: 7, atomRank: 2)
!2114 = !DILocation(line: 694, column: 10, scope: !1816, inlinedAt: !1961, atomGroup: 7, atomRank: 1)
!2115 = distinct !DIAssignID()
!2116 = !DILocation(line: 695, column: 5, scope: !1816, inlinedAt: !1961)
!2117 = !DILocation(line: 696, column: 5, scope: !1816, inlinedAt: !1961)
!2118 = !DILocation(line: 697, column: 1, scope: !1816, inlinedAt: !1961)
!2119 = !DILocation(line: 775, column: 21, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !1962, file: !2, line: 775, column: 21)
!2121 = !DILocation(line: 775, column: 21, scope: !2120, atomGroup: 22, atomRank: 2)
!2122 = !DILocation(line: 775, column: 21, scope: !2120, atomGroup: 22, atomRank: 1)
!2123 = !DILocation(line: 776, column: 38, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2120, file: !2, line: 775, column: 61)
!2125 = !DILocation(line: 776, column: 21, scope: !2124)
!2126 = !DILocation(line: 777, column: 17, scope: !2124)
!2127 = !DILocation(line: 773, column: 52, scope: !1963, atomGroup: 23, atomRank: 2)
!2128 = !DILocation(line: 773, column: 27, scope: !1963, atomGroup: 20, atomRank: 1)
!2129 = !DILocation(line: 773, column: 13, scope: !1964, atomGroup: 21, atomRank: 1)
!2130 = distinct !{!2130, !2131, !2132}
!2131 = !DILocation(line: 773, column: 13, scope: !1964)
!2132 = !DILocation(line: 778, column: 13, scope: !1964)
!2133 = !DILocation(line: 781, column: 1, scope: !1942)
!2134 = !DILocation(line: 781, column: 1, scope: !1942, atomGroup: 25, atomRank: 1)
!2135 = !DISubprogram(name: "ColBox_Overlaps", scope: !2, file: !2, line: 61, type: !2136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2136 = !DISubroutineType(types: !2137)
!2137 = !{!35, !307, !307}
!2138 = !DISubprogram(name: "BtlStage_IsObjBroken", scope: !2, file: !2, line: 86, type: !1587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2139 = !DISubprogram(name: "ColBox_ContainsPoint", scope: !2, file: !2, line: 60, type: !2140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2140 = !DISubroutineType(types: !2141)
!2141 = !{!35, !307, !548}
!2142 = distinct !DISubprogram(name: "StgCol_CollectZone", scope: !2, file: !2, line: 784, type: !2143, scopeLine: 784, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2145, keyInstructions: true)
!2143 = !DISubroutineType(types: !2144)
!2144 = !{null, !35, !1607}
!2145 = !{!2146, !2147, !2148, !2149, !2150}
!2146 = !DILocalVariable(name: "zoneIdx", arg: 1, scope: !2142, file: !2, line: 784, type: !35)
!2147 = !DILocalVariable(name: "ctx", arg: 2, scope: !2142, file: !2, line: 784, type: !1607)
!2148 = !DILocalVariable(name: "res", scope: !2142, file: !2, line: 785, type: !272)
!2149 = !DILocalVariable(name: "zones", scope: !2142, file: !2, line: 786, type: !574)
!2150 = !DILocalVariable(name: "obj", scope: !2142, file: !2, line: 787, type: !35)
!2151 = distinct !DIAssignID()
!2152 = !DILocation(line: 0, scope: !2142)
!2153 = !DILocation(line: 785, column: 5, scope: !2142)
!2154 = !DILocation(line: 786, column: 41, scope: !2142)
!2155 = !DILocation(line: 786, column: 52, scope: !2142)
!2156 = !DILocation(line: 786, column: 52, scope: !2142, atomGroup: 1, atomRank: 2)
!2157 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !2158, atomGroup: 1, atomRank: 1)
!2158 = distinct !DILocation(line: 789, column: 5, scope: !2142)
!2159 = !DILocation(line: 790, column: 34, scope: !2160)
!2160 = distinct !DILexicalBlock(scope: !2142, file: !2, line: 790, column: 9)
!2161 = !DILocation(line: 790, column: 33, scope: !2160)
!2162 = !DILocation(line: 790, column: 56, scope: !2160)
!2163 = !DILocation(line: 790, column: 10, scope: !2160)
!2164 = !DILocation(line: 790, column: 10, scope: !2160, atomGroup: 2, atomRank: 2)
!2165 = !DILocation(line: 790, column: 9, scope: !2160, atomGroup: 2, atomRank: 1)
!2166 = !DILocation(line: 793, column: 32, scope: !2142)
!2167 = !DILocation(line: 0, scope: !429, inlinedAt: !2168)
!2168 = distinct !DILocation(line: 793, column: 11, scope: !2142)
!2169 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2168, atomGroup: 71, atomRank: 1)
!2170 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 4, atomRank: 2)
!2171 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 4, atomRank: 1)
!2172 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 145, atomRank: 2)
!2173 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 145, atomRank: 1)
!2174 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 149, atomRank: 2)
!2175 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 149, atomRank: 1)
!2176 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 153, atomRank: 2)
!2177 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2168, atomGroup: 153, atomRank: 1)
!2178 = !DILocation(line: 192, column: 26, scope: !440, inlinedAt: !2168, atomGroup: 154, atomRank: 2)
!2179 = !DILocation(line: 192, column: 19, scope: !440, inlinedAt: !2168, atomGroup: 155, atomRank: 1)
!2180 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2168, atomGroup: 156, atomRank: 1)
!2181 = distinct !{!2181, !2182, !2183}
!2182 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2168)
!2183 = !DILocation(line: 196, column: 5, scope: !429, inlinedAt: !2168)
!2184 = !DILocation(line: 795, column: 14, scope: !2185)
!2185 = distinct !DILexicalBlock(scope: !2186, file: !2, line: 795, column: 13)
!2186 = distinct !DILexicalBlock(scope: !2187, file: !2, line: 794, column: 19)
!2187 = distinct !DILexicalBlock(scope: !2142, file: !2, line: 794, column: 9)
!2188 = !DILocation(line: 795, column: 14, scope: !2185, atomGroup: 6, atomRank: 2)
!2189 = !DILocation(line: 795, column: 13, scope: !2185, atomGroup: 6, atomRank: 1)
!2190 = !DILocation(line: 796, column: 18, scope: !2191)
!2191 = distinct !DILexicalBlock(scope: !2185, file: !2, line: 795, column: 41)
!2192 = !DILocation(line: 796, column: 22, scope: !2191, atomGroup: 7, atomRank: 1)
!2193 = !DILocation(line: 797, column: 9, scope: !2191)
!2194 = !DILocation(line: 799, column: 1, scope: !2142)
!2195 = !DILocation(line: 799, column: 1, scope: !2142, atomGroup: 8, atomRank: 1)
!2196 = distinct !DISubprogram(name: "StgCol_TraceSegment", scope: !2, file: !2, line: 803, type: !2197, scopeLine: 803, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2199, keyInstructions: true)
!2197 = !DISubroutineType(types: !2198)
!2198 = !{!35, !1698}
!2199 = !{!2200, !2201, !2202}
!2200 = !DILocalVariable(name: "seg", arg: 1, scope: !2196, file: !2, line: 803, type: !1698)
!2201 = !DILocalVariable(name: "from", scope: !2196, file: !2, line: 804, type: !35)
!2202 = !DILocalVariable(name: "to", scope: !2196, file: !2, line: 805, type: !35)
!2203 = !DILocation(line: 0, scope: !2196)
!2204 = !DILocation(line: 807, column: 10, scope: !2205)
!2205 = distinct !DILexicalBlock(scope: !2196, file: !2, line: 807, column: 9)
!2206 = !DILocation(line: 807, column: 10, scope: !2205, atomGroup: 1, atomRank: 2)
!2207 = !DILocation(line: 807, column: 9, scope: !2205, atomGroup: 1, atomRank: 1)
!2208 = !DILocation(line: 810, column: 5, scope: !2196)
!2209 = !DILocation(line: 811, column: 5, scope: !2196)
!2210 = !DILocation(line: 812, column: 12, scope: !2196, atomGroup: 3, atomRank: 2)
!2211 = !DILocation(line: 813, column: 42, scope: !2196)
!2212 = !DILocation(line: 813, column: 10, scope: !2196, atomGroup: 4, atomRank: 2)
!2213 = !DILocation(line: 0, scope: !1756, inlinedAt: !2214)
!2214 = distinct !DILocation(line: 814, column: 5, scope: !2196)
!2215 = !DILocation(line: 662, column: 5, scope: !1756, inlinedAt: !2214)
!2216 = !DILocation(line: 663, column: 16, scope: !1756, inlinedAt: !2214, atomGroup: 1, atomRank: 1)
!2217 = !DILocation(line: 664, column: 5, scope: !1756, inlinedAt: !2214)
!2218 = !DILocation(line: 665, column: 17, scope: !1756, inlinedAt: !2214, atomGroup: 2, atomRank: 2)
!2219 = !DILocation(line: 665, column: 15, scope: !1756, inlinedAt: !2214, atomGroup: 2, atomRank: 1)
!2220 = !DILocation(line: 666, column: 5, scope: !1756, inlinedAt: !2214)
!2221 = !DILocation(line: 667, column: 11, scope: !1756, inlinedAt: !2214, atomGroup: 3, atomRank: 2)
!2222 = !DILocation(line: 668, column: 14, scope: !1756, inlinedAt: !2214, atomGroup: 4, atomRank: 1)
!2223 = !DILocation(line: 669, column: 15, scope: !1756, inlinedAt: !2214, atomGroup: 5, atomRank: 1)
!2224 = !DILocation(line: 815, column: 23, scope: !2196, atomGroup: 5, atomRank: 1)
!2225 = !DILocation(line: 816, column: 23, scope: !2196, atomGroup: 6, atomRank: 1)
!2226 = !DILocation(line: 817, column: 5, scope: !2196)
!2227 = !DILocation(line: 818, column: 20, scope: !2228)
!2228 = distinct !DILexicalBlock(scope: !2196, file: !2, line: 818, column: 9)
!2229 = !DILocation(line: 818, column: 9, scope: !2228, atomGroup: 7, atomRank: 2)
!2230 = !DILocation(line: 818, column: 9, scope: !2228, atomGroup: 7, atomRank: 1)
!2231 = !DILocation(line: 819, column: 24, scope: !2232, atomGroup: 8, atomRank: 1)
!2232 = distinct !DILexicalBlock(scope: !2228, file: !2, line: 818, column: 25)
!2233 = !DILocation(line: 820, column: 9, scope: !2232)
!2234 = !DILocation(line: 821, column: 9, scope: !2232)
!2235 = !DILocation(line: 822, column: 37, scope: !2232, atomGroup: 9, atomRank: 2)
!2236 = !DILocation(line: 822, column: 24, scope: !2232, atomGroup: 9, atomRank: 1)
!2237 = !DILocation(line: 823, column: 9, scope: !2232, atomGroup: 10, atomRank: 1)
!2238 = !DILocation(line: 826, column: 1, scope: !2196, atomGroup: 12, atomRank: 1)
!2239 = !DISubprogram(name: "BtlStage_IsReady", scope: !2, file: !2, line: 81, type: !2240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2240 = !DISubroutineType(types: !2241)
!2241 = !{!35}
!2242 = !DISubprogram(name: "BtlStage_ClearZoneMarks", scope: !2, file: !2, line: 84, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2243 = !DISubprogram(name: "memcpy", scope: !2, file: !2, line: 38, type: !2244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2244 = !DISubroutineType(types: !2245)
!2245 = !{!144, !144, !2246, !128}
!2246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2247, size: 64)
!2247 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!2248 = distinct !DISubprogram(name: "StgCol_GetHitPos", scope: !2, file: !2, line: 829, type: !2249, scopeLine: 829, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2251, keyInstructions: true)
!2249 = !DISubroutineType(types: !2250)
!2250 = !{!35, !548}
!2251 = !{!2252}
!2252 = !DILocalVariable(name: "out", arg: 1, scope: !2248, file: !2, line: 829, type: !548)
!2253 = !DILocation(line: 0, scope: !2248)
!2254 = !DILocation(line: 830, column: 20, scope: !2255)
!2255 = distinct !DILexicalBlock(scope: !2248, file: !2, line: 830, column: 9)
!2256 = !DILocation(line: 830, column: 9, scope: !2255, atomGroup: 1, atomRank: 2)
!2257 = !DILocation(line: 830, column: 9, scope: !2255, atomGroup: 1, atomRank: 1)
!2258 = !DILocation(line: 831, column: 9, scope: !2259)
!2259 = distinct !DILexicalBlock(scope: !2255, file: !2, line: 830, column: 25)
!2260 = !DILocation(line: 832, column: 9, scope: !2259, atomGroup: 2, atomRank: 1)
!2261 = !DILocation(line: 835, column: 1, scope: !2248, atomGroup: 4, atomRank: 1)
!2262 = distinct !DISubprogram(name: "StgCol_GetHit", scope: !2, file: !2, line: 838, type: !2263, scopeLine: 838, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, keyInstructions: true)
!2263 = !DISubroutineType(types: !2264)
!2264 = !{!2265}
!2265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2266, size: 64)
!2266 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColHit", file: !24, line: 202, baseType: !2267)
!2267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColHit", file: !24, line: 197, size: 640, elements: !2268)
!2268 = !{!2269, !2270, !2271, !2272}
!2269 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !2267, file: !24, line: 198, baseType: !35, size: 32)
!2270 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2267, file: !24, line: 199, baseType: !46, size: 128, align: 128, offset: 128)
!2271 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !2267, file: !24, line: 200, baseType: !116, size: 256, offset: 256)
!2272 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !2267, file: !24, line: 201, baseType: !35, size: 32, offset: 512)
!2273 = !DILocation(line: 839, column: 5, scope: !2262, atomGroup: 1, atomRank: 1)
!2274 = !DISubprogram(name: "BtlStage_DamageObj", scope: !2, file: !2, line: 845, type: !2275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2275 = !DISubroutineType(types: !2276)
!2276 = !{!35, !35, !35}
!2277 = distinct !DISubprogram(name: "Port_Case06SphereObjectMask", scope: !2, file: !2, line: 857, type: !2278, scopeLine: 857, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2282, keyInstructions: true)
!2278 = !DISubroutineType(types: !2279)
!2279 = !{!280, !2280}
!2280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2281, size: 64)
!2281 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !74)
!2282 = !{!2283, !2284, !2285, !2286, !2287, !2288, !2289, !2290, !2291, !2292}
!2283 = !DILocalVariable(name: "sphere", arg: 1, scope: !2277, file: !2, line: 857, type: !2280)
!2284 = !DILocalVariable(name: "ctx", scope: !2277, file: !2, line: 858, type: !1608)
!2285 = !DILocalVariable(name: "result", scope: !2277, file: !2, line: 859, type: !272)
!2286 = !DILocalVariable(name: "query", scope: !2277, file: !2, line: 860, type: !74)
!2287 = !DILocalVariable(name: "mask", scope: !2277, file: !2, line: 861, type: !280)
!2288 = !DILocalVariable(name: "index", scope: !2277, file: !2, line: 862, type: !128)
!2289 = !DILocalVariable(name: "count", scope: !2277, file: !2, line: 862, type: !128)
!2290 = !DILocalVariable(name: "mode", scope: !2277, file: !2, line: 863, type: !873)
!2291 = !DILocalVariable(name: "mesh", scope: !2277, file: !2, line: 864, type: !289)
!2292 = !DILocalVariable(name: "zone", scope: !2293, file: !2, line: 871, type: !574)
!2293 = distinct !DILexicalBlock(scope: !2294, file: !2, line: 870, column: 45)
!2294 = distinct !DILexicalBlock(scope: !2277, file: !2, line: 870, column: 5)
!2295 = distinct !DIAssignID()
!2296 = !DILocation(line: 0, scope: !2277)
!2297 = distinct !DIAssignID()
!2298 = distinct !DIAssignID()
!2299 = !DILocation(line: 858, column: 5, scope: !2277)
!2300 = !DILocation(line: 859, column: 5, scope: !2277)
!2301 = !DILocation(line: 860, column: 5, scope: !2277)
!2302 = !DILocation(line: 860, column: 26, scope: !2277, atomGroup: 1, atomRank: 1)
!2303 = distinct !DIAssignID()
!2304 = !DILocation(line: 863, column: 22, scope: !2277, atomGroup: 3, atomRank: 2)
!2305 = !DILocation(line: 864, column: 40, scope: !2277, atomGroup: 4, atomRank: 2)
!2306 = !DILocation(line: 865, column: 10, scope: !2307)
!2307 = distinct !DILexicalBlock(scope: !2277, file: !2, line: 865, column: 9)
!2308 = !DILocation(line: 865, column: 10, scope: !2307, atomGroup: 5, atomRank: 2)
!2309 = !DILocation(line: 865, column: 9, scope: !2307, atomGroup: 5, atomRank: 1)
!2310 = !DILocation(line: 867, column: 61, scope: !2277)
!2311 = !DILocation(line: 867, column: 13, scope: !2277)
!2312 = !DILocation(line: 867, column: 13, scope: !2277, atomGroup: 7, atomRank: 2)
!2313 = !DILocation(line: 0, scope: !1788, inlinedAt: !2314)
!2314 = distinct !DILocation(line: 868, column: 5, scope: !2277)
!2315 = !DILocation(line: 674, column: 5, scope: !1788, inlinedAt: !2314)
!2316 = !DILocation(line: 675, column: 19, scope: !1788, inlinedAt: !2314, atomGroup: 1, atomRank: 1)
!2317 = distinct !DIAssignID()
!2318 = !DILocation(line: 676, column: 30, scope: !1788, inlinedAt: !2314)
!2319 = !DILocation(line: 676, column: 5, scope: !1788, inlinedAt: !2314)
!2320 = !DILocation(line: 677, column: 10, scope: !1788, inlinedAt: !2314)
!2321 = !DILocation(line: 677, column: 15, scope: !1788, inlinedAt: !2314, atomGroup: 2, atomRank: 1)
!2322 = distinct !DIAssignID()
!2323 = !DILocation(line: 681, column: 10, scope: !1788, inlinedAt: !2314)
!2324 = !DILocation(line: 681, column: 14, scope: !1788, inlinedAt: !2314, atomGroup: 5, atomRank: 1)
!2325 = distinct !DIAssignID()
!2326 = !DILocation(line: 121, column: 17, scope: !265, inlinedAt: !2327, atomGroup: 1, atomRank: 1)
!2327 = distinct !DILocation(line: 869, column: 5, scope: !2277)
!2328 = !DILocation(line: 870, column: 27, scope: !2294, atomGroup: 101, atomRank: 1)
!2329 = !DILocation(line: 870, column: 5, scope: !2277, atomGroup: 102, atomRank: 1)
!2330 = !DILocation(line: 871, column: 45, scope: !2293)
!2331 = !DILocation(line: 871, column: 56, scope: !2293)
!2332 = !DILocation(line: 871, column: 45, scope: !2293, atomGroup: 11, atomRank: 2)
!2333 = !DILocation(line: 0, scope: !2293)
!2334 = !DILocation(line: 872, column: 23, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2293, file: !2, line: 872, column: 13)
!2336 = !DILocation(line: 872, column: 33, scope: !2335)
!2337 = !DILocation(line: 872, column: 25, scope: !2335)
!2338 = !DILocation(line: 872, column: 48, scope: !2335)
!2339 = !DILocation(line: 872, column: 55, scope: !2335)
!2340 = !DILocation(line: 872, column: 65, scope: !2335)
!2341 = !DILocation(line: 872, column: 70, scope: !2335)
!2342 = !DILocation(line: 872, column: 57, scope: !2335)
!2343 = !DILocation(line: 872, column: 40, scope: !2335, atomGroup: 12, atomRank: 2)
!2344 = !DILocation(line: 872, column: 72, scope: !2335, atomGroup: 12, atomRank: 1)
!2345 = !DILocation(line: 873, column: 25, scope: !2335)
!2346 = !DILocation(line: 873, column: 57, scope: !2335)
!2347 = !DILocation(line: 873, column: 40, scope: !2335, atomGroup: 13, atomRank: 2)
!2348 = !DILocation(line: 873, column: 72, scope: !2335, atomGroup: 13, atomRank: 1)
!2349 = !DILocation(line: 874, column: 23, scope: !2335)
!2350 = !DILocation(line: 874, column: 25, scope: !2335)
!2351 = !DILocation(line: 874, column: 55, scope: !2335)
!2352 = !DILocation(line: 874, column: 70, scope: !2335)
!2353 = !DILocation(line: 874, column: 57, scope: !2335)
!2354 = !DILocation(line: 874, column: 40, scope: !2335, atomGroup: 14, atomRank: 2)
!2355 = !DILocation(line: 874, column: 72, scope: !2335, atomGroup: 14, atomRank: 1)
!2356 = !DILocation(line: 875, column: 25, scope: !2335)
!2357 = !DILocation(line: 875, column: 57, scope: !2335)
!2358 = !DILocation(line: 875, column: 40, scope: !2335, atomGroup: 15, atomRank: 2)
!2359 = !DILocation(line: 874, column: 72, scope: !2335, atomGroup: 15, atomRank: 1)
!2360 = !DILocation(line: 877, column: 39, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2293, file: !2, line: 877, column: 13)
!2362 = !DILocation(line: 877, column: 13, scope: !2361)
!2363 = !DILocation(line: 877, column: 13, scope: !2361, atomGroup: 17, atomRank: 2)
!2364 = !DILocation(line: 877, column: 13, scope: !2361, atomGroup: 17, atomRank: 1)
!2365 = !DILocation(line: 879, column: 5, scope: !2294)
!2366 = !DILocation(line: 870, column: 41, scope: !2294, atomGroup: 19, atomRank: 2)
!2367 = !DILocation(line: 870, column: 27, scope: !2294, atomGroup: 9, atomRank: 1)
!2368 = !DILocation(line: 870, column: 5, scope: !2277, atomGroup: 10, atomRank: 1)
!2369 = distinct !{!2369, !2370, !2371}
!2370 = !DILocation(line: 870, column: 5, scope: !2277)
!2371 = !DILocation(line: 879, column: 5, scope: !2277)
!2372 = !DILocation(line: 861, column: 9, scope: !2277, atomGroup: 2, atomRank: 1)
!2373 = !DILocation(line: 880, column: 17, scope: !2277, atomGroup: 21, atomRank: 1)
!2374 = !DILocation(line: 881, column: 17, scope: !2277, atomGroup: 22, atomRank: 1)
!2375 = !DILocation(line: 882, column: 5, scope: !2277, atomGroup: 23, atomRank: 1)
!2376 = !DILocation(line: 883, column: 1, scope: !2277)
!2377 = !DILocation(line: 883, column: 1, scope: !2277, atomGroup: 24, atomRank: 1)
!2378 = distinct !DISubprogram(name: "Port_Case06BreakSphere", scope: !2, file: !2, line: 885, type: !2379, scopeLine: 885, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2381, keyInstructions: true)
!2379 = !DISubroutineType(types: !2380)
!2380 = !{!36, !2280}
!2381 = !{!2382, !2383, !2384, !2385}
!2382 = !DILocalVariable(name: "sphere", arg: 1, scope: !2378, file: !2, line: 885, type: !2280)
!2383 = !DILocalVariable(name: "touching", scope: !2378, file: !2, line: 886, type: !280)
!2384 = !DILocalVariable(name: "object", scope: !2378, file: !2, line: 887, type: !36)
!2385 = !DILocalVariable(name: "broken", scope: !2378, file: !2, line: 887, type: !36)
!2386 = !DILocation(line: 0, scope: !2378)
!2387 = !DILocation(line: 886, column: 20, scope: !2378, atomGroup: 1, atomRank: 2)
!2388 = !DILocation(line: 888, column: 5, scope: !2378, atomGroup: 103, atomRank: 1)
!2389 = !DILocation(line: 888, column: 5, scope: !2378, atomGroup: 104, atomRank: 1)
!2390 = !DILocation(line: 889, column: 22, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2392, file: !2, line: 889, column: 13)
!2392 = distinct !DILexicalBlock(scope: !2393, file: !2, line: 888, column: 58)
!2393 = distinct !DILexicalBlock(scope: !2378, file: !2, line: 888, column: 5)
!2394 = !DILocation(line: 889, column: 22, scope: !2391, atomGroup: 6, atomRank: 2)
!2395 = !DILocation(line: 889, column: 22, scope: !2391, atomGroup: 6, atomRank: 1)
!2396 = !DILocation(line: 890, column: 23, scope: !2391)
!2397 = !DILocation(line: 890, column: 20, scope: !2391, atomGroup: 7, atomRank: 2)
!2398 = !DILocation(line: 890, column: 13, scope: !2391)
!2399 = !DILocation(line: 888, column: 38, scope: !2393, atomGroup: 8, atomRank: 2)
!2400 = !DILocation(line: 888, column: 51, scope: !2393, atomGroup: 9, atomRank: 2)
!2401 = !DILocation(line: 888, column: 5, scope: !2378, atomGroup: 4, atomRank: 1)
!2402 = !DILocation(line: 888, column: 5, scope: !2378, atomGroup: 5, atomRank: 1)
!2403 = distinct !{!2403, !2404, !2405}
!2404 = !DILocation(line: 888, column: 5, scope: !2378)
!2405 = !DILocation(line: 891, column: 5, scope: !2378)
!2406 = !DILocation(line: 892, column: 5, scope: !2378, atomGroup: 12, atomRank: 1)
!2407 = distinct !DISubprogram(name: "StgCol_CollectSphere", scope: !2, file: !2, line: 896, type: !2408, scopeLine: 896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2410, keyInstructions: true)
!2408 = !DISubroutineType(types: !2409)
!2409 = !{!35, !732, !1791}
!2410 = !{!2411, !2412, !2413, !2414}
!2411 = !DILocalVariable(name: "sphere", arg: 1, scope: !2407, file: !2, line: 896, type: !732)
!2412 = !DILocalVariable(name: "list", arg: 2, scope: !2407, file: !2, line: 896, type: !1791)
!2413 = !DILocalVariable(name: "zone", scope: !2407, file: !2, line: 897, type: !35)
!2414 = !DILocalVariable(name: "ctx", scope: !2407, file: !2, line: 898, type: !2415)
!2415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1608, size: 32)
!2416 = distinct !DIAssignID()
!2417 = !DILocation(line: 0, scope: !2407)
!2418 = !DILocation(line: 900, column: 5, scope: !2407)
!2419 = !DILocation(line: 901, column: 5, scope: !2407)
!2420 = !DILocation(line: 902, column: 12, scope: !2407, atomGroup: 1, atomRank: 2)
!2421 = !DILocation(line: 0, scope: !1788, inlinedAt: !2422)
!2422 = distinct !DILocation(line: 904, column: 5, scope: !2407)
!2423 = !DILocation(line: 674, column: 5, scope: !1788, inlinedAt: !2422)
!2424 = !DILocation(line: 675, column: 19, scope: !1788, inlinedAt: !2422, atomGroup: 1, atomRank: 1)
!2425 = !DILocation(line: 676, column: 5, scope: !1788, inlinedAt: !2422)
!2426 = !DILocation(line: 677, column: 17, scope: !1788, inlinedAt: !2422, atomGroup: 2, atomRank: 2)
!2427 = !DILocation(line: 677, column: 15, scope: !1788, inlinedAt: !2422, atomGroup: 2, atomRank: 1)
!2428 = !DILocation(line: 678, column: 14, scope: !1805, inlinedAt: !2422, atomGroup: 3, atomRank: 2)
!2429 = !DILocation(line: 678, column: 14, scope: !1805, inlinedAt: !2422, atomGroup: 3, atomRank: 1)
!2430 = !DILocation(line: 679, column: 21, scope: !1808, inlinedAt: !2422, atomGroup: 4, atomRank: 1)
!2431 = !DILocation(line: 680, column: 5, scope: !1808, inlinedAt: !2422)
!2432 = !DILocation(line: 681, column: 14, scope: !1788, inlinedAt: !2422, atomGroup: 5, atomRank: 1)
!2433 = !DILocation(line: 905, column: 23, scope: !2407, atomGroup: 3, atomRank: 1)
!2434 = !DILocation(line: 906, column: 23, scope: !2407, atomGroup: 4, atomRank: 1)
!2435 = !DILocation(line: 0, scope: !2142, inlinedAt: !2436)
!2436 = distinct !DILocation(line: 907, column: 5, scope: !2407)
!2437 = !DILocation(line: 785, column: 5, scope: !2142, inlinedAt: !2436)
!2438 = !DILocation(line: 786, column: 41, scope: !2142, inlinedAt: !2436)
!2439 = !DILocation(line: 786, column: 52, scope: !2142, inlinedAt: !2436)
!2440 = !DILocation(line: 786, column: 52, scope: !2142, inlinedAt: !2436, atomGroup: 1, atomRank: 2)
!2441 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !2442, atomGroup: 1, atomRank: 1)
!2442 = distinct !DILocation(line: 789, column: 5, scope: !2142, inlinedAt: !2436)
!2443 = !DILocation(line: 790, column: 34, scope: !2160, inlinedAt: !2436)
!2444 = !DILocation(line: 790, column: 33, scope: !2160, inlinedAt: !2436)
!2445 = !DILocation(line: 790, column: 10, scope: !2160, inlinedAt: !2436)
!2446 = !DILocation(line: 790, column: 10, scope: !2160, inlinedAt: !2436, atomGroup: 2, atomRank: 2)
!2447 = !DILocation(line: 790, column: 9, scope: !2160, inlinedAt: !2436, atomGroup: 2, atomRank: 1)
!2448 = !DILocation(line: 793, column: 32, scope: !2142, inlinedAt: !2436)
!2449 = !DILocation(line: 0, scope: !429, inlinedAt: !2450)
!2450 = distinct !DILocation(line: 793, column: 11, scope: !2142, inlinedAt: !2436)
!2451 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2450, atomGroup: 71, atomRank: 1)
!2452 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 4, atomRank: 2)
!2453 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 4, atomRank: 1)
!2454 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 157, atomRank: 2)
!2455 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 157, atomRank: 1)
!2456 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 161, atomRank: 2)
!2457 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 161, atomRank: 1)
!2458 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 165, atomRank: 2)
!2459 = !DILocation(line: 193, column: 25, scope: !438, inlinedAt: !2450, atomGroup: 165, atomRank: 1)
!2460 = !DILocation(line: 192, column: 26, scope: !440, inlinedAt: !2450, atomGroup: 166, atomRank: 2)
!2461 = !DILocation(line: 192, column: 19, scope: !440, inlinedAt: !2450, atomGroup: 167, atomRank: 1)
!2462 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2450, atomGroup: 168, atomRank: 1)
!2463 = distinct !{!2463, !2464, !2465}
!2464 = !DILocation(line: 192, column: 5, scope: !429, inlinedAt: !2450)
!2465 = !DILocation(line: 196, column: 5, scope: !429, inlinedAt: !2450)
!2466 = !DILocation(line: 795, column: 14, scope: !2185, inlinedAt: !2436)
!2467 = !DILocation(line: 795, column: 14, scope: !2185, inlinedAt: !2436, atomGroup: 6, atomRank: 2)
!2468 = !DILocation(line: 795, column: 13, scope: !2185, inlinedAt: !2436, atomGroup: 6, atomRank: 1)
!2469 = !DILocation(line: 796, column: 22, scope: !2191, inlinedAt: !2436, atomGroup: 7, atomRank: 1)
!2470 = !DILocation(line: 797, column: 9, scope: !2191, inlinedAt: !2436)
!2471 = !DILocation(line: 799, column: 1, scope: !2142, inlinedAt: !2436)
!2472 = !DILocation(line: 908, column: 17, scope: !2407)
!2473 = !DILocation(line: 908, column: 21, scope: !2407, atomGroup: 6, atomRank: 3)
!2474 = !DILocation(line: 908, column: 21, scope: !2407, atomGroup: 6, atomRank: 2)
!2475 = !DILocation(line: 908, column: 5, scope: !2407, atomGroup: 6, atomRank: 1)
!2476 = distinct !DISubprogram(name: "StgShadow_InitCtx", scope: !2, file: !2, line: 912, type: !2477, scopeLine: 912, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2491, keyInstructions: true)
!2477 = !DISubroutineType(types: !2478)
!2478 = !{null, !2479, !307, !35, !555}
!2479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2480, size: 64)
!2480 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgShadowCtx", file: !24, line: 214, baseType: !2481)
!2481 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgShadowCtx", file: !24, line: 205, size: 768, elements: !2482)
!2482 = !{!2483, !2484, !2485, !2486, !2487, !2488, !2489, !2490}
!2483 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2481, file: !24, line: 206, baseType: !35, size: 32)
!2484 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2481, file: !24, line: 207, baseType: !35, size: 32, offset: 32)
!2485 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !2481, file: !24, line: 208, baseType: !145, size: 32, offset: 64)
!2486 = !DIDerivedType(tag: DW_TAG_member, name: "pt", scope: !2481, file: !24, line: 209, baseType: !46, size: 128, align: 128, offset: 128)
!2487 = !DIDerivedType(tag: DW_TAG_member, name: "groundY", scope: !2481, file: !24, line: 210, baseType: !50, size: 32, offset: 256)
!2488 = !DIDerivedType(tag: DW_TAG_member, name: "bottomY", scope: !2481, file: !24, line: 211, baseType: !50, size: 32, offset: 288)
!2489 = !DIDerivedType(tag: DW_TAG_member, name: "probe", scope: !2481, file: !24, line: 212, baseType: !173, size: 192, offset: 320)
!2490 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !2481, file: !24, line: 213, baseType: !173, size: 192, offset: 512)
!2491 = !{!2492, !2493, !2494, !2495, !2496, !2497}
!2492 = !DILocalVariable(name: "ctx", arg: 1, scope: !2476, file: !2, line: 912, type: !2479)
!2493 = !DILocalVariable(name: "box", arg: 2, scope: !2476, file: !2, line: 912, type: !307)
!2494 = !DILocalVariable(name: "max", arg: 3, scope: !2476, file: !2, line: 912, type: !35)
!2495 = !DILocalVariable(name: "buf", arg: 4, scope: !2476, file: !2, line: 912, type: !555)
!2496 = !DILocalVariable(name: "center", scope: !2476, file: !2, line: 913, type: !46)
!2497 = !DILocalVariable(name: "half", scope: !2476, file: !2, line: 914, type: !46)
!2498 = distinct !DIAssignID()
!2499 = !DILocation(line: 0, scope: !2476)
!2500 = distinct !DIAssignID()
!2501 = !DILocation(line: 913, column: 5, scope: !2476)
!2502 = !DILocation(line: 914, column: 5, scope: !2476)
!2503 = !DILocation(line: 916, column: 5, scope: !2476)
!2504 = !DILocation(line: 917, column: 14, scope: !2476, atomGroup: 1, atomRank: 1)
!2505 = !DILocation(line: 918, column: 16, scope: !2476, atomGroup: 2, atomRank: 2)
!2506 = !DILocation(line: 918, column: 10, scope: !2476)
!2507 = !DILocation(line: 918, column: 14, scope: !2476, atomGroup: 2, atomRank: 1)
!2508 = !DILocation(line: 919, column: 5, scope: !2476)
!2509 = !DILocation(line: 920, column: 5, scope: !2476)
!2510 = !DILocation(line: 921, column: 20, scope: !2476)
!2511 = !DILocation(line: 921, column: 22, scope: !2476)
!2512 = !DILocation(line: 921, column: 38, scope: !2476)
!2513 = !DILocation(line: 921, column: 55, scope: !2476, atomGroup: 3, atomRank: 2)
!2514 = !DILocation(line: 921, column: 12, scope: !2476, atomGroup: 3, atomRank: 1)
!2515 = distinct !DIAssignID()
!2516 = !DILocation(line: 922, column: 16, scope: !2476)
!2517 = !DILocation(line: 922, column: 28, scope: !2476, atomGroup: 4, atomRank: 2)
!2518 = !DILocation(line: 922, column: 12, scope: !2476)
!2519 = !DILocation(line: 922, column: 14, scope: !2476, atomGroup: 4, atomRank: 1)
!2520 = distinct !DIAssignID()
!2521 = !DILocation(line: 923, column: 32, scope: !2476)
!2522 = !DILocation(line: 923, column: 5, scope: !2476)
!2523 = !DILocation(line: 924, column: 21, scope: !2476, atomGroup: 6, atomRank: 1)
!2524 = distinct !DIAssignID()
!2525 = !DILocation(line: 924, column: 10, scope: !2476)
!2526 = !DILocation(line: 924, column: 12, scope: !2476, atomGroup: 5, atomRank: 1)
!2527 = distinct !DIAssignID()
!2528 = !DILocation(line: 925, column: 32, scope: !2476)
!2529 = !DILocation(line: 925, column: 5, scope: !2476)
!2530 = !DILocation(line: 926, column: 24, scope: !2476, atomGroup: 7, atomRank: 2)
!2531 = !DILocation(line: 926, column: 10, scope: !2476)
!2532 = !DILocation(line: 926, column: 15, scope: !2476, atomGroup: 7, atomRank: 1)
!2533 = !DILocation(line: 927, column: 17, scope: !2476)
!2534 = !DILocation(line: 927, column: 17, scope: !2476, atomGroup: 8, atomRank: 2)
!2535 = !DILocation(line: 927, column: 13, scope: !2476)
!2536 = !DILocation(line: 927, column: 15, scope: !2476, atomGroup: 8, atomRank: 1)
!2537 = !DILocation(line: 928, column: 24, scope: !2476)
!2538 = !DILocation(line: 928, column: 24, scope: !2476, atomGroup: 9, atomRank: 2)
!2539 = !DILocation(line: 928, column: 13, scope: !2476)
!2540 = !DILocation(line: 928, column: 15, scope: !2476, atomGroup: 9, atomRank: 1)
!2541 = !DILocation(line: 929, column: 13, scope: !2476)
!2542 = !DILocation(line: 929, column: 15, scope: !2476, atomGroup: 10, atomRank: 1)
!2543 = !DILocation(line: 930, column: 20, scope: !2476)
!2544 = !DILocation(line: 930, column: 20, scope: !2476, atomGroup: 11, atomRank: 2)
!2545 = !DILocation(line: 930, column: 10, scope: !2476)
!2546 = !DILocation(line: 930, column: 18, scope: !2476, atomGroup: 11, atomRank: 1)
!2547 = !DILocation(line: 931, column: 20, scope: !2476)
!2548 = !DILocation(line: 931, column: 20, scope: !2476, atomGroup: 12, atomRank: 2)
!2549 = !DILocation(line: 931, column: 10, scope: !2476)
!2550 = !DILocation(line: 931, column: 18, scope: !2476, atomGroup: 12, atomRank: 1)
!2551 = !DILocation(line: 932, column: 1, scope: !2476)
!2552 = !DILocation(line: 932, column: 1, scope: !2476, atomGroup: 13, atomRank: 1)
!2553 = !DISubprogram(name: "ColBox_GetCenter", scope: !2, file: !2, line: 58, type: !1867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2554 = !DISubprogram(name: "ColBox_GetHalf", scope: !2, file: !2, line: 59, type: !1867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2555 = distinct !DISubprogram(name: "StgShadow_ProbeTri", scope: !2, file: !2, line: 935, type: !2556, scopeLine: 935, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2558, keyInstructions: true)
!2556 = !DISubroutineType(types: !2557)
!2557 = !{!35, !548, !555, !556}
!2558 = !{!2559, !2560, !2561, !2562, !2563, !2564, !2565, !2566, !2567, !2568, !2569, !2570, !2571}
!2559 = !DILocalVariable(name: "pt", arg: 1, scope: !2555, file: !2, line: 935, type: !548)
!2560 = !DILocalVariable(name: "tri", arg: 2, scope: !2555, file: !2, line: 935, type: !555)
!2561 = !DILocalVariable(name: "y", arg: 3, scope: !2555, file: !2, line: 935, type: !556)
!2562 = !DILocalVariable(name: "ret", scope: !2555, file: !2, line: 936, type: !35)
!2563 = !DILocalVariable(name: "x0", scope: !2555, file: !2, line: 937, type: !50)
!2564 = !DILocalVariable(name: "z0", scope: !2555, file: !2, line: 938, type: !50)
!2565 = !DILocalVariable(name: "pz", scope: !2555, file: !2, line: 939, type: !50)
!2566 = !DILocalVariable(name: "px", scope: !2555, file: !2, line: 940, type: !50)
!2567 = !DILocalVariable(name: "x2", scope: !2555, file: !2, line: 941, type: !50)
!2568 = !DILocalVariable(name: "z2", scope: !2555, file: !2, line: 942, type: !50)
!2569 = !DILocalVariable(name: "x1", scope: !2555, file: !2, line: 943, type: !50)
!2570 = !DILocalVariable(name: "z1", scope: !2555, file: !2, line: 944, type: !50)
!2571 = !DILocalVariable(name: "h", scope: !2555, file: !2, line: 945, type: !50)
!2572 = !DILocation(line: 0, scope: !2555)
!2573 = !DILocation(line: 937, column: 24, scope: !2555, atomGroup: 2, atomRank: 2)
!2574 = !DILocation(line: 938, column: 24, scope: !2555)
!2575 = !DILocation(line: 938, column: 24, scope: !2555, atomGroup: 3, atomRank: 2)
!2576 = !DILocation(line: 939, column: 18, scope: !2555)
!2577 = !DILocation(line: 939, column: 18, scope: !2555, atomGroup: 4, atomRank: 2)
!2578 = !DILocation(line: 940, column: 18, scope: !2555, atomGroup: 5, atomRank: 2)
!2579 = !DILocation(line: 941, column: 14, scope: !2555)
!2580 = !DILocation(line: 941, column: 24, scope: !2555, atomGroup: 6, atomRank: 2)
!2581 = !DILocation(line: 942, column: 24, scope: !2555)
!2582 = !DILocation(line: 942, column: 24, scope: !2555, atomGroup: 7, atomRank: 2)
!2583 = !DILocation(line: 943, column: 14, scope: !2555)
!2584 = !DILocation(line: 943, column: 24, scope: !2555, atomGroup: 8, atomRank: 2)
!2585 = !DILocation(line: 944, column: 24, scope: !2555)
!2586 = !DILocation(line: 944, column: 24, scope: !2555, atomGroup: 9, atomRank: 2)
!2587 = !DILocation(line: 947, column: 13, scope: !2555)
!2588 = !DILocation(line: 947, column: 25, scope: !2555)
!2589 = !DILocation(line: 947, column: 19, scope: !2555)
!2590 = !DILocation(line: 947, column: 37, scope: !2555)
!2591 = !DILocation(line: 947, column: 49, scope: !2555)
!2592 = !DILocation(line: 947, column: 43, scope: !2555)
!2593 = !DILocation(line: 947, column: 31, scope: !2555, atomGroup: 10, atomRank: 2)
!2594 = !DILocation(line: 948, column: 11, scope: !2595, atomGroup: 11, atomRank: 2)
!2595 = distinct !DILexicalBlock(scope: !2555, file: !2, line: 948, column: 9)
!2596 = !DILocation(line: 948, column: 11, scope: !2595, atomGroup: 11, atomRank: 1)
!2597 = !DILocation(line: 949, column: 17, scope: !2598)
!2598 = distinct !DILexicalBlock(scope: !2599, file: !2, line: 949, column: 13)
!2599 = distinct !DILexicalBlock(scope: !2595, file: !2, line: 948, column: 29)
!2600 = !DILocation(line: 949, column: 29, scope: !2598)
!2601 = !DILocation(line: 949, column: 23, scope: !2598)
!2602 = !DILocation(line: 949, column: 41, scope: !2598)
!2603 = !DILocation(line: 949, column: 53, scope: !2598)
!2604 = !DILocation(line: 949, column: 47, scope: !2598)
!2605 = !DILocation(line: 949, column: 35, scope: !2598)
!2606 = !DILocation(line: 949, column: 59, scope: !2598, atomGroup: 12, atomRank: 2)
!2607 = !DILocation(line: 949, column: 59, scope: !2598, atomGroup: 12, atomRank: 1)
!2608 = !DILocation(line: 950, column: 21, scope: !2609)
!2609 = distinct !DILexicalBlock(scope: !2610, file: !2, line: 950, column: 17)
!2610 = distinct !DILexicalBlock(scope: !2598, file: !2, line: 949, column: 77)
!2611 = !DILocation(line: 950, column: 33, scope: !2609)
!2612 = !DILocation(line: 950, column: 27, scope: !2609)
!2613 = !DILocation(line: 950, column: 45, scope: !2609)
!2614 = !DILocation(line: 950, column: 57, scope: !2609)
!2615 = !DILocation(line: 950, column: 51, scope: !2609)
!2616 = !DILocation(line: 950, column: 39, scope: !2609)
!2617 = !DILocation(line: 950, column: 63, scope: !2609, atomGroup: 13, atomRank: 2)
!2618 = !DILocation(line: 950, column: 63, scope: !2609, atomGroup: 13, atomRank: 1)
!2619 = !DILocation(line: 951, column: 27, scope: !2620)
!2620 = distinct !DILexicalBlock(scope: !2609, file: !2, line: 950, column: 81)
!2621 = !DILocation(line: 951, column: 31, scope: !2620)
!2622 = !DILocation(line: 951, column: 44, scope: !2620)
!2623 = !DILocation(line: 951, column: 46, scope: !2620)
!2624 = !DILocation(line: 951, column: 33, scope: !2620)
!2625 = !DILocation(line: 951, column: 62, scope: !2620)
!2626 = !DILocation(line: 951, column: 64, scope: !2620)
!2627 = !DILocation(line: 951, column: 51, scope: !2620)
!2628 = !DILocation(line: 951, column: 81, scope: !2620)
!2629 = !DILocation(line: 951, column: 70, scope: !2620, atomGroup: 14, atomRank: 2)
!2630 = !DILocation(line: 952, column: 25, scope: !2631)
!2631 = distinct !DILexicalBlock(scope: !2620, file: !2, line: 952, column: 21)
!2632 = !DILocation(line: 952, column: 23, scope: !2631, atomGroup: 15, atomRank: 2)
!2633 = !DILocation(line: 952, column: 23, scope: !2631, atomGroup: 15, atomRank: 1)
!2634 = !DILocation(line: 953, column: 24, scope: !2635, atomGroup: 16, atomRank: 1)
!2635 = distinct !DILexicalBlock(scope: !2631, file: !2, line: 952, column: 29)
!2636 = !DILocation(line: 954, column: 17, scope: !2635)
!2637 = !DILocation(line: 959, column: 5, scope: !2555, atomGroup: 19, atomRank: 1)
!2638 = distinct !DISubprogram(name: "StgShadow_AddTri", scope: !2, file: !2, line: 964, type: !2639, scopeLine: 964, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2641, keyInstructions: true)
!2639 = !DISubroutineType(types: !2640)
!2640 = !{!35, !2479, !555, !35}
!2641 = !{!2642, !2643, !2644, !2645}
!2642 = !DILocalVariable(name: "ctx", arg: 1, scope: !2638, file: !2, line: 964, type: !2479)
!2643 = !DILocalVariable(name: "tri", arg: 2, scope: !2638, file: !2, line: 964, type: !555)
!2644 = !DILocalVariable(name: "flags", arg: 3, scope: !2638, file: !2, line: 964, type: !35)
!2645 = !DILocalVariable(name: "count", scope: !2638, file: !2, line: 965, type: !292)
!2646 = !DILocation(line: 0, scope: !2638)
!2647 = !DILocation(line: 967, column: 14, scope: !2648)
!2648 = distinct !DILexicalBlock(scope: !2638, file: !2, line: 967, column: 9)
!2649 = !DILocation(line: 967, column: 28, scope: !2648)
!2650 = !DILocation(line: 967, column: 20, scope: !2648, atomGroup: 1, atomRank: 2)
!2651 = !DILocation(line: 967, column: 20, scope: !2648, atomGroup: 1, atomRank: 1)
!2652 = !DILocation(line: 970, column: 15, scope: !2653)
!2653 = distinct !DILexicalBlock(scope: !2638, file: !2, line: 970, column: 9)
!2654 = !DILocation(line: 970, column: 15, scope: !2653, atomGroup: 3, atomRank: 2)
!2655 = !DILocation(line: 970, column: 15, scope: !2653, atomGroup: 3, atomRank: 1)
!2656 = !DILocation(line: 971, column: 22, scope: !2657)
!2657 = distinct !DILexicalBlock(scope: !2658, file: !2, line: 971, column: 13)
!2658 = distinct !DILexicalBlock(scope: !2653, file: !2, line: 970, column: 29)
!2659 = !DILocation(line: 971, column: 24, scope: !2657, atomGroup: 4, atomRank: 2)
!2660 = !DILocation(line: 971, column: 24, scope: !2657, atomGroup: 4, atomRank: 1)
!2661 = !DILocation(line: 975, column: 13, scope: !2638, atomGroup: 6, atomRank: 2)
!2662 = !DILocation(line: 976, column: 10, scope: !2638)
!2663 = !DILocation(line: 976, column: 22, scope: !2638, atomGroup: 8, atomRank: 2)
!2664 = !DILocation(line: 976, column: 22, scope: !2638, atomGroup: 8, atomRank: 1)
!2665 = !DILocation(line: 976, column: 5, scope: !2638)
!2666 = !DILocation(line: 976, column: 28, scope: !2638, atomGroup: 7, atomRank: 1)
!2667 = !DILocation(line: 977, column: 5, scope: !2638, atomGroup: 9, atomRank: 1)
!2668 = !DILocation(line: 978, column: 1, scope: !2638, atomGroup: 10, atomRank: 1)
!2669 = distinct !DISubprogram(name: "StgShadow_Cb", scope: !2, file: !2, line: 981, type: !2670, scopeLine: 981, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2672, keyInstructions: true)
!2670 = !DISubroutineType(types: !2671)
!2671 = !{!35, !135, !2479}
!2672 = !{!2673, !2674, !2675, !2676}
!2673 = !DILocalVariable(name: "node", arg: 1, scope: !2669, file: !2, line: 981, type: !135)
!2674 = !DILocalVariable(name: "ctx", arg: 2, scope: !2669, file: !2, line: 981, type: !2479)
!2675 = !DILocalVariable(name: "tri", scope: !2669, file: !2, line: 982, type: !146)
!2676 = !DILocalVariable(name: "poly", scope: !2669, file: !2, line: 983, type: !487)
!2677 = distinct !DIAssignID()
!2678 = !DILocation(line: 0, scope: !2669)
!2679 = !DILocation(line: 982, column: 5, scope: !2669)
!2680 = !DILocation(line: 985, column: 28, scope: !2669)
!2681 = !DILocation(line: 985, column: 47, scope: !2669)
!2682 = !DILocation(line: 985, column: 12, scope: !2669, atomGroup: 1, atomRank: 3)
!2683 = !DILocation(line: 985, column: 12, scope: !2669, atomGroup: 1, atomRank: 2)
!2684 = !DILocation(line: 986, column: 15, scope: !2685)
!2685 = distinct !DILexicalBlock(scope: !2669, file: !2, line: 986, column: 9)
!2686 = !DILocation(line: 986, column: 21, scope: !2685)
!2687 = !DILocation(line: 986, column: 21, scope: !2685, atomGroup: 2, atomRank: 2)
!2688 = !DILocation(line: 986, column: 21, scope: !2685, atomGroup: 2, atomRank: 1)
!2689 = !DILocation(line: 989, column: 40, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2669, file: !2, line: 989, column: 9)
!2691 = !DILocation(line: 989, column: 33, scope: !2690)
!2692 = !DILocation(line: 989, column: 11, scope: !2690)
!2693 = !DILocation(line: 989, column: 45, scope: !2690, atomGroup: 4, atomRank: 2)
!2694 = !DILocation(line: 989, column: 9, scope: !2690, atomGroup: 4, atomRank: 1)
!2695 = !DILocation(line: 992, column: 26, scope: !2669)
!2696 = !DILocation(line: 992, column: 57, scope: !2669)
!2697 = !DILocation(line: 992, column: 68, scope: !2669)
!2698 = !DILocation(line: 992, column: 5, scope: !2669)
!2699 = !DILocation(line: 993, column: 20, scope: !2669)
!2700 = !DILocation(line: 993, column: 5, scope: !2669)
!2701 = !DILocation(line: 994, column: 37, scope: !2702)
!2702 = distinct !DILexicalBlock(scope: !2669, file: !2, line: 994, column: 9)
!2703 = !DILocation(line: 994, column: 9, scope: !2702)
!2704 = !DILocation(line: 994, column: 9, scope: !2702, atomGroup: 6, atomRank: 2)
!2705 = !DILocation(line: 994, column: 9, scope: !2702, atomGroup: 6, atomRank: 1)
!2706 = !DILocation(line: 995, column: 34, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2702, file: !2, line: 994, column: 45)
!2708 = !DILocation(line: 995, column: 50, scope: !2707)
!2709 = !DILocation(line: 995, column: 9, scope: !2707)
!2710 = !DILocation(line: 996, column: 5, scope: !2707)
!2711 = !DILocation(line: 0, scope: !2638, inlinedAt: !2712)
!2712 = distinct !DILocation(line: 997, column: 12, scope: !2669)
!2713 = !DILocation(line: 967, column: 14, scope: !2648, inlinedAt: !2712)
!2714 = !DILocation(line: 967, column: 28, scope: !2648, inlinedAt: !2712)
!2715 = !DILocation(line: 967, column: 20, scope: !2648, inlinedAt: !2712, atomGroup: 1, atomRank: 2)
!2716 = !DILocation(line: 967, column: 20, scope: !2648, inlinedAt: !2712, atomGroup: 1, atomRank: 1)
!2717 = !DILocation(line: 997, column: 46, scope: !2669)
!2718 = !DILocation(line: 970, column: 15, scope: !2653, inlinedAt: !2712)
!2719 = !DILocation(line: 970, column: 15, scope: !2653, inlinedAt: !2712, atomGroup: 3, atomRank: 2)
!2720 = !DILocation(line: 970, column: 15, scope: !2653, inlinedAt: !2712, atomGroup: 3, atomRank: 1)
!2721 = !DILocation(line: 975, column: 13, scope: !2638, inlinedAt: !2712, atomGroup: 6, atomRank: 2)
!2722 = !DILocation(line: 976, column: 10, scope: !2638, inlinedAt: !2712)
!2723 = !DILocation(line: 976, column: 22, scope: !2638, inlinedAt: !2712, atomGroup: 8, atomRank: 2)
!2724 = !DILocation(line: 976, column: 22, scope: !2638, inlinedAt: !2712, atomGroup: 8, atomRank: 1)
!2725 = !DILocation(line: 976, column: 5, scope: !2638, inlinedAt: !2712)
!2726 = !DILocation(line: 976, column: 28, scope: !2638, inlinedAt: !2712, atomGroup: 7, atomRank: 1)
!2727 = !DILocation(line: 977, column: 5, scope: !2638, inlinedAt: !2712, atomGroup: 9, atomRank: 1)
!2728 = !DILocation(line: 998, column: 1, scope: !2669)
!2729 = !DILocation(line: 998, column: 1, scope: !2669, atomGroup: 8, atomRank: 1)
!2730 = !DISubprogram(name: "ColNode_TestBox", scope: !2, file: !2, line: 51, type: !2731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2731 = !DISubroutineType(types: !2732)
!2732 = !{!35, !135, !307}
!2733 = distinct !DISubprogram(name: "StgShadow_CalcAlpha", scope: !2, file: !2, line: 1001, type: !2734, scopeLine: 1001, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2736, keyInstructions: true)
!2734 = !DISubroutineType(types: !2735)
!2735 = !{!50, !50}
!2736 = !{!2737, !2738}
!2737 = !DILocalVariable(name: "height", arg: 1, scope: !2733, file: !2, line: 1001, type: !50)
!2738 = !DILocalVariable(name: "alpha", scope: !2733, file: !2, line: 1002, type: !50)
!2739 = !DILocation(line: 0, scope: !2733)
!2740 = !DILocation(line: 1004, column: 16, scope: !2741, atomGroup: 2, atomRank: 2)
!2741 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 1004, column: 9)
!2742 = !DILocation(line: 1004, column: 16, scope: !2741, atomGroup: 2, atomRank: 1)
!2743 = !DILocation(line: 1007, column: 16, scope: !2744, atomGroup: 4, atomRank: 2)
!2744 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 1007, column: 9)
!2745 = !DILocation(line: 1007, column: 16, scope: !2744, atomGroup: 4, atomRank: 1)
!2746 = !DILocation(line: 1010, column: 16, scope: !2747, atomGroup: 6, atomRank: 2)
!2747 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 1010, column: 9)
!2748 = !DILocation(line: 1010, column: 16, scope: !2747, atomGroup: 6, atomRank: 1)
!2749 = !DILocation(line: 1011, column: 32, scope: !2750)
!2750 = distinct !DILexicalBlock(scope: !2747, file: !2, line: 1010, column: 33)
!2751 = !DILocation(line: 1011, column: 49, scope: !2750)
!2752 = !DILocation(line: 1011, column: 22, scope: !2750, atomGroup: 7, atomRank: 2)
!2753 = !DILocation(line: 1011, column: 9, scope: !2750, atomGroup: 7, atomRank: 1)
!2754 = !DILocation(line: 1014, column: 1, scope: !2733, atomGroup: 9, atomRank: 1)
!2755 = distinct !DISubprogram(name: "StgShadow_Finish", scope: !2, file: !2, line: 1017, type: !2756, scopeLine: 1017, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2758, keyInstructions: true)
!2756 = !DISubroutineType(types: !2757)
!2757 = !{null, !2479}
!2758 = !{!2759, !2760}
!2759 = !DILocalVariable(name: "ctx", arg: 1, scope: !2755, file: !2, line: 1017, type: !2479)
!2760 = !DILocalVariable(name: "alpha", scope: !2755, file: !2, line: 1018, type: !50)
!2761 = !DILocation(line: 0, scope: !2755)
!2762 = !DILocation(line: 1020, column: 5, scope: !2755)
!2763 = !DILocation(line: 1021, column: 38, scope: !2755)
!2764 = !DILocation(line: 1021, column: 53, scope: !2755)
!2765 = !DILocation(line: 1021, column: 46, scope: !2755)
!2766 = !DILocation(line: 0, scope: !2733, inlinedAt: !2767)
!2767 = distinct !DILocation(line: 1021, column: 13, scope: !2755)
!2768 = !DILocation(line: 1004, column: 16, scope: !2741, inlinedAt: !2767, atomGroup: 2, atomRank: 2)
!2769 = !DILocation(line: 1004, column: 16, scope: !2741, inlinedAt: !2767, atomGroup: 2, atomRank: 1)
!2770 = !DILocation(line: 1007, column: 16, scope: !2744, inlinedAt: !2767, atomGroup: 4, atomRank: 2)
!2771 = !DILocation(line: 1007, column: 16, scope: !2744, inlinedAt: !2767, atomGroup: 4, atomRank: 1)
!2772 = !DILocation(line: 1022, column: 26, scope: !2755, atomGroup: 107, atomRank: 1)
!2773 = !DILocation(line: 1023, column: 15, scope: !2774, atomGroup: 108, atomRank: 1)
!2774 = distinct !DILexicalBlock(scope: !2755, file: !2, line: 1023, column: 9)
!2775 = !DILocation(line: 1010, column: 16, scope: !2747, inlinedAt: !2767, atomGroup: 6, atomRank: 2)
!2776 = !DILocation(line: 1010, column: 16, scope: !2747, inlinedAt: !2767, atomGroup: 6, atomRank: 1)
!2777 = !DILocation(line: 1022, column: 26, scope: !2755, atomGroup: 105, atomRank: 1)
!2778 = !DILocation(line: 1023, column: 15, scope: !2774, atomGroup: 106, atomRank: 1)
!2779 = !DILocation(line: 1011, column: 32, scope: !2750, inlinedAt: !2767)
!2780 = !DILocation(line: 1011, column: 49, scope: !2750, inlinedAt: !2767)
!2781 = !DILocation(line: 1011, column: 22, scope: !2750, inlinedAt: !2767, atomGroup: 7, atomRank: 2)
!2782 = !DILocation(line: 1022, column: 26, scope: !2755, atomGroup: 2, atomRank: 1)
!2783 = !DILocation(line: 1023, column: 15, scope: !2774, atomGroup: 3, atomRank: 2)
!2784 = !DILocation(line: 1023, column: 15, scope: !2774, atomGroup: 3, atomRank: 1)
!2785 = !DILocation(line: 1026, column: 37, scope: !2786)
!2786 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 1025, column: 12)
!2787 = !DILocation(line: 1026, column: 37, scope: !2786, atomGroup: 5, atomRank: 2)
!2788 = !DILocation(line: 0, scope: !2774)
!2789 = !DILocation(line: 1028, column: 1, scope: !2755, atomGroup: 6, atomRank: 1)
!2790 = distinct !DISubprogram(name: "StgShadow_Collect", scope: !2, file: !2, line: 1032, type: !2791, scopeLine: 1032, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2793, keyInstructions: true)
!2791 = !DISubroutineType(types: !2792)
!2792 = !{!35, !35, !307, !35, !555}
!2793 = !{!2794, !2795, !2796, !2797, !2798, !2799, !2800}
!2794 = !DILocalVariable(name: "zoneIdx", arg: 1, scope: !2790, file: !2, line: 1032, type: !35)
!2795 = !DILocalVariable(name: "box", arg: 2, scope: !2790, file: !2, line: 1032, type: !307)
!2796 = !DILocalVariable(name: "max", arg: 3, scope: !2790, file: !2, line: 1032, type: !35)
!2797 = !DILocalVariable(name: "buf", arg: 4, scope: !2790, file: !2, line: 1032, type: !555)
!2798 = !DILocalVariable(name: "ctx", scope: !2790, file: !2, line: 1033, type: !2480)
!2799 = !DILocalVariable(name: "res", scope: !2790, file: !2, line: 1034, type: !272)
!2800 = !DILocalVariable(name: "zone", scope: !2790, file: !2, line: 1035, type: !574)
!2801 = distinct !DIAssignID()
!2802 = !DILocation(line: 0, scope: !2790)
!2803 = distinct !DIAssignID()
!2804 = !DILocation(line: 1033, column: 5, scope: !2790)
!2805 = !DILocation(line: 1034, column: 5, scope: !2790)
!2806 = !DILocation(line: 1037, column: 13, scope: !2807, atomGroup: 1, atomRank: 2)
!2807 = distinct !DILexicalBlock(scope: !2790, file: !2, line: 1037, column: 9)
!2808 = !DILocation(line: 1037, column: 13, scope: !2807, atomGroup: 1, atomRank: 1)
!2809 = !DILocation(line: 1043, column: 10, scope: !2810)
!2810 = distinct !DILexicalBlock(scope: !2790, file: !2, line: 1043, column: 9)
!2811 = !DILocation(line: 1043, column: 10, scope: !2810, atomGroup: 5, atomRank: 2)
!2812 = !DILocation(line: 1043, column: 9, scope: !2810, atomGroup: 5, atomRank: 1)
!2813 = !DILocation(line: 1046, column: 5, scope: !2790)
!2814 = !DILocation(line: 1047, column: 65, scope: !2790)
!2815 = !DILocation(line: 1047, column: 29, scope: !2790)
!2816 = !DILocation(line: 1047, column: 12, scope: !2790, atomGroup: 7, atomRank: 3)
!2817 = !DILocation(line: 116, column: 17, scope: !260, inlinedAt: !2818, atomGroup: 1, atomRank: 1)
!2818 = distinct !DILocation(line: 1048, column: 5, scope: !2790)
!2819 = !DILocation(line: 1049, column: 39, scope: !2790)
!2820 = !DILocation(line: 1049, column: 5, scope: !2790)
!2821 = !DILocation(line: 0, scope: !2755, inlinedAt: !2822)
!2822 = distinct !DILocation(line: 1050, column: 5, scope: !2790)
!2823 = !DILocation(line: 1020, column: 5, scope: !2755, inlinedAt: !2822)
!2824 = !DILocation(line: 1021, column: 38, scope: !2755, inlinedAt: !2822)
!2825 = !DILocation(line: 1021, column: 53, scope: !2755, inlinedAt: !2822)
!2826 = !DILocation(line: 1021, column: 46, scope: !2755, inlinedAt: !2822)
!2827 = !DILocation(line: 0, scope: !2733, inlinedAt: !2828)
!2828 = distinct !DILocation(line: 1021, column: 13, scope: !2755, inlinedAt: !2822)
!2829 = !DILocation(line: 1004, column: 16, scope: !2741, inlinedAt: !2828, atomGroup: 2, atomRank: 2)
!2830 = !DILocation(line: 1004, column: 16, scope: !2741, inlinedAt: !2828, atomGroup: 2, atomRank: 1)
!2831 = !DILocation(line: 1007, column: 16, scope: !2744, inlinedAt: !2828, atomGroup: 4, atomRank: 2)
!2832 = !DILocation(line: 1007, column: 16, scope: !2744, inlinedAt: !2828, atomGroup: 4, atomRank: 1)
!2833 = !DILocation(line: 1022, column: 26, scope: !2755, inlinedAt: !2822, atomGroup: 107, atomRank: 1)
!2834 = !DILocation(line: 1023, column: 15, scope: !2774, inlinedAt: !2822, atomGroup: 108, atomRank: 1)
!2835 = !DILocation(line: 1010, column: 16, scope: !2747, inlinedAt: !2828, atomGroup: 6, atomRank: 2)
!2836 = !DILocation(line: 1010, column: 16, scope: !2747, inlinedAt: !2828, atomGroup: 6, atomRank: 1)
!2837 = !DILocation(line: 1022, column: 26, scope: !2755, inlinedAt: !2822, atomGroup: 105, atomRank: 1)
!2838 = !DILocation(line: 1023, column: 15, scope: !2774, inlinedAt: !2822, atomGroup: 106, atomRank: 1)
!2839 = !DILocation(line: 1011, column: 32, scope: !2750, inlinedAt: !2828)
!2840 = !DILocation(line: 1011, column: 49, scope: !2750, inlinedAt: !2828)
!2841 = !DILocation(line: 1011, column: 22, scope: !2750, inlinedAt: !2828, atomGroup: 7, atomRank: 2)
!2842 = !DILocation(line: 1022, column: 26, scope: !2755, inlinedAt: !2822, atomGroup: 2, atomRank: 1)
!2843 = !DILocation(line: 1023, column: 15, scope: !2774, inlinedAt: !2822, atomGroup: 3, atomRank: 2)
!2844 = !DILocation(line: 1023, column: 15, scope: !2774, inlinedAt: !2822, atomGroup: 3, atomRank: 1)
!2845 = !DILocation(line: 1026, column: 37, scope: !2786, inlinedAt: !2822)
!2846 = !DILocation(line: 1026, column: 37, scope: !2786, inlinedAt: !2822, atomGroup: 5, atomRank: 2)
!2847 = !DILocation(line: 0, scope: !2774, inlinedAt: !2822)
!2848 = !DILocation(line: 1051, column: 16, scope: !2790)
!2849 = !DILocation(line: 1051, column: 16, scope: !2790, atomGroup: 8, atomRank: 2)
!2850 = !DILocation(line: 1051, column: 5, scope: !2790, atomGroup: 8, atomRank: 1)
!2851 = !DILocation(line: 1052, column: 1, scope: !2790)
!2852 = !DILocation(line: 1052, column: 1, scope: !2790, atomGroup: 9, atomRank: 1)
!2853 = distinct !DISubprogram(name: "StgShadow_GetOut", scope: !2, file: !2, line: 1055, type: !2854, scopeLine: 1055, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, keyInstructions: true)
!2854 = !DISubroutineType(types: !2855)
!2855 = !{!2856}
!2856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2857, size: 64)
!2857 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgShadowOut", file: !24, line: 220, baseType: !2858)
!2858 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgShadowOut", file: !24, line: 217, size: 64, elements: !2859)
!2859 = !{!2860, !2861}
!2860 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !2858, file: !24, line: 218, baseType: !50, size: 32)
!2861 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2858, file: !24, line: 219, baseType: !35, size: 32, offset: 32)
!2862 = !DILocation(line: 1056, column: 5, scope: !2853, atomGroup: 1, atomRank: 1)
!2863 = distinct !DISubprogram(name: "Port_TerrainSegmentMaySkip", scope: !2, file: !2, line: 1059, type: !2864, scopeLine: 1059, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !124, retainedNodes: !2866, keyInstructions: true)
!2864 = !DISubroutineType(types: !2865)
!2865 = !{!36, !144, !2246, !2246}
!2866 = !{!2867, !2868, !2869, !2870}
!2867 = !DILocalVariable(name: "context", arg: 1, scope: !2863, file: !2, line: 1059, type: !144)
!2868 = !DILocalVariable(name: "tri", arg: 2, scope: !2863, file: !2, line: 1059, type: !2246)
!2869 = !DILocalVariable(name: "bounds", arg: 3, scope: !2863, file: !2, line: 1059, type: !2246)
!2870 = !DILocalVariable(name: "ctx", scope: !2863, file: !2, line: 1061, type: !1607)
!2871 = !DILocation(line: 0, scope: !2863)
!2872 = !DILocation(line: 1061, column: 63, scope: !2863)
!2873 = !DILocation(line: 1061, column: 31, scope: !2863, atomGroup: 3, atomRank: 2)
!2874 = !DILocation(line: 1061, column: 24, scope: !2863, atomGroup: 3, atomRank: 1)
!2875 = !DISubprogram(name: "Port_TerrainRayReject", scope: !2, file: !2, line: 1060, type: !2876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2876 = !DISubroutineType(types: !2877)
!2877 = !{!36, !2246, !2246, !2246}
