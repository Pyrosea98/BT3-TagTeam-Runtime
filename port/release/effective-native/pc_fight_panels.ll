; ModuleID = '/src/port/src/fight_panels.c'
source_filename = "/src/port/src/fight_panels.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FpState = type { [16 x %struct.FpReviveRing], i32, i32, [2 x %struct.FpSide], i32, i32, i32, [16 x %struct.FpActor], [4 x %struct.FpView], [2 x %struct.FpDefuseLight] }
%struct.FpReviveRing = type { i32, i32, [4 x [25 x i32]], [4 x [25 x i32]], [4 x [25 x i32]] }
%struct.FpSide = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [5 x %struct.FpMember] }
%struct.FpMember = type { i32, i32, i32, i32, i32, [260 x i8] }
%struct.FpActor = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [4 x i32], [4 x i32], [4 x i32], [96 x i8] }
%struct.FpView = type { i32, i32, i32, i32, i32, i32, i32 }
%struct.FpDefuseLight = type { i32, [4 x i32], [4 x [48 x %struct.FpCrackSeg]] }
%struct.FpCrackSeg = type { i16, i16, i16, i16, i16, i8, i8 }
%struct.FpPoint = type { float, float, float, float }

@sSceneVisible = internal unnamed_addr global i32 0, align 4, !dbg !0
@PortPanels_GameTick.st = internal global %struct.FpState zeroinitializer, align 4, !dbg !17
@gPortResim = external local_unnamed_addr global i32, align 4
@gBtlChars = external local_unnamed_addr global i32, align 4
@gBtlSeq = external local_unnamed_addr global i32, align 4
@gHud = external local_unnamed_addr global i32, align 4
@sHudLastAlive = internal global [16 x %struct.FpActor] zeroinitializer, align 16, !dbg !187
@sPathKey = internal global [2 x [5 x i32]] zeroinitializer, align 16, !dbg !183
@sSeq = internal global i32 0, align 4, !dbg !178
@sState = internal global %struct.FpState zeroinitializer, align 4, !dbg !176
@sWritten = internal unnamed_addr global i1 false, align 4, !dbg !270
@sPath = internal global [2 x [5 x [260 x i8]]] zeroinitializer, align 16, !dbg !189
@.str = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !193
@read_revive_rings.circle = internal unnamed_addr global [25 x [2 x float]] zeroinitializer, align 16, !dbg !198
@read_revive_rings.made = internal unnamed_addr global i1 false, align 4, !dbg !271
@.str.1 = private unnamed_addr constant [15 x i8] c"revive_enabled\00", align 1, !dbg !245
@.str.2 = private unnamed_addr constant [17 x i8] c"show_revive_ring\00", align 1, !dbg !250
@.str.3 = private unnamed_addr constant [14 x i8] c"revive_radius\00", align 1, !dbg !255
@.str.4 = private unnamed_addr constant [24 x i8] c"revive_ring_wave_height\00", align 1, !dbg !260
@.str.5 = private unnamed_addr constant [31 x i8] c"revive_ring_wave_speed_percent\00", align 1, !dbg !265

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PortPanels_SetSceneVisible(i32 noundef %0) local_unnamed_addr #0 !dbg !280 {
    #dbg_value(i32 %0, !284, !DIExpression(), !285)
  %2 = icmp ne i32 %0, 0, !dbg !286
  %3 = zext i1 %2 to i32, !dbg !287
  store atomic i32 %3, ptr @sSceneVisible release, align 4, !dbg !288
  ret void, !dbg !289
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortPanels_GameTick() local_unnamed_addr #1 !dbg !19 {
  %1 = alloca i32, align 4, !DIAssignID !290
    #dbg_assign(i1 poison, !291, !DIExpression(), !290, ptr %1, !DIExpression(), !328)
  %2 = alloca i32, align 4, !DIAssignID !331
    #dbg_assign(i1 poison, !299, !DIExpression(), !331, ptr %2, !DIExpression(), !328)
  %3 = alloca [288 x i32], align 16, !DIAssignID !332
  %4 = load i32, ptr @gPortResim, align 4, !dbg !333
  %5 = icmp eq i32 %4, 0, !dbg !335
  br i1 %5, label %6, label %193, !dbg !336

6:                                                ; preds = %0
  %7 = tail call ptr @memset(ptr noundef nonnull @PortPanels_GameTick.st, i32 noundef 0, i64 noundef 31044) #8, !dbg !337
  %8 = load atomic i32, ptr @sSceneVisible acquire, align 4, !dbg !338
  %9 = icmp ne i32 %8, 0, !dbg !339
  %10 = load ptr addrspace(271), ptr @gBtlChars, align 4
  %11 = icmp ne ptr addrspace(271) %10, null
  %12 = select i1 %9, i1 %11, i1 false, !dbg !340
  %13 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %14 = icmp ne ptr addrspace(271) %13, null
  %15 = select i1 %12, i1 %14, i1 false, !dbg !340
  br i1 %15, label %16, label %181, !dbg !340

16:                                               ; preds = %6
  tail call fastcc void @read_side(i32 noundef 0) #9, !dbg !341
  tail call fastcc void @read_side(i32 noundef 1) #9, !dbg !342
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19336), align 4, !dbg !343
  %18 = icmp ne i32 %17, 0, !dbg !344
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 20788), align 4, !dbg !345
  %20 = icmp ne i32 %19, 0, !dbg !345
  %21 = select i1 %18, i1 %20, i1 false, !dbg !345
  %22 = zext i1 %21 to i32, !dbg !346
  store i32 %22, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19328), align 4, !dbg !347
  %23 = load ptr addrspace(271), ptr @gHud, align 4, !dbg !348
    #dbg_value(ptr addrspace(271) %23, !24, !DIExpression(), !349)
  %24 = icmp ne ptr addrspace(271) %23, null
  %25 = select i1 %21, i1 %24, i1 false, !dbg !350
  br i1 %25, label %26, label %49, !dbg !350

26:                                               ; preds = %16
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !352
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !352
  %29 = and i32 %28, 1, !dbg !353
  %30 = icmp eq i32 %29, 0, !dbg !354
  br i1 %30, label %49, label %31, !dbg !355

31:                                               ; preds = %26
  %32 = tail call i32 @Port_StoryAssistBlocked() #8, !dbg !356
  %33 = icmp eq i32 %32, 0, !dbg !357
  %34 = zext i1 %33 to i32, !dbg !358
  store i32 %34, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19332), align 4, !dbg !359
  br i1 %33, label %35, label %50, !dbg !360

35:                                               ; preds = %31
  %36 = tail call ptr addrspace(271) @Battle_GetWork() #8, !dbg !361
    #dbg_value(ptr addrspace(271) %36, !37, !DIExpression(), !362)
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !363
  br i1 %37, label %46, label %38, !dbg !364

38:                                               ; preds = %35
    #dbg_value(ptr addrspace(271) %36, !365, !DIExpression(), !371)
    #dbg_value(i32 6640, !370, !DIExpression(), !371)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 6640, !dbg !373
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !374
  %41 = lshr i32 %40, 8, !dbg !375
  %42 = and i32 %41, 1, !dbg !375
  store i32 %42, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22240), align 4, !dbg !376
    #dbg_value(ptr addrspace(271) %36, !365, !DIExpression(), !377)
    #dbg_value(i32 6640, !370, !DIExpression(), !377)
  %43 = load i32, ptr addrspace(271) %39, align 4, !dbg !380
  %44 = and i32 %43, 57344, !dbg !381
  %45 = icmp eq i32 %44, 0, !dbg !382
  br i1 %45, label %48, label %47, !dbg !383

46:                                               ; preds = %35
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22240), align 4, !dbg !384
  br label %47, !dbg !385

47:                                               ; preds = %46, %38
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19332), align 4, !dbg !386
  br label %50, !dbg !387

48:                                               ; preds = %38
  tail call fastcc void @read_actors() #9, !dbg !388
  tail call fastcc void @read_fusion_partners() #9, !dbg !390
  br label %50

49:                                               ; preds = %16, %26
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19332), align 4, !dbg !391
  br label %50, !dbg !360

50:                                               ; preds = %47, %48, %49, %31
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19328), align 4, !dbg !392
  %52 = icmp eq i32 %51, 0, !dbg !393
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22240), align 4
  %54 = icmp ne i32 %53, 0
  %55 = select i1 %52, i1 true, i1 %54, !dbg !394
  br i1 %55, label %183, label %56, !dbg !394

56:                                               ; preds = %50
    #dbg_assign(i1 poison, !300, !DIExpression(), !332, ptr %3, !DIExpression(), !328)
    #dbg_value(ptr @PortPanels_GameTick.st, !294, !DIExpression(), !328)
    #dbg_value(i32 0, !298, !DIExpression(), !328)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !395
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !395
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !395
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !396
  %58 = icmp eq i32 %57, 0, !dbg !397
  br i1 %58, label %59, label %94, !dbg !398

59:                                               ; preds = %56
  %60 = tail call i32 @Port_ModHudViewCount() #8, !dbg !399
    #dbg_value(i32 %60, !304, !DIExpression(), !400)
  %61 = add i32 %60, -5, !dbg !401
  %62 = icmp ult i32 %61, -4, !dbg !401
  %63 = select i1 %62, i32 1, i32 %60, !dbg !401
    #dbg_value(i32 %63, !304, !DIExpression(), !400)
  store i32 %63, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !403
    #dbg_value(i32 0, !296, !DIExpression(), !328)
  %64 = icmp sgt i32 %63, 0, !dbg !404
  br i1 %64, label %65, label %94, !dbg !405

65:                                               ; preds = %59
  %66 = icmp eq i32 %63, 1
  %67 = icmp samesign ugt i32 %63, 2
  %68 = icmp eq i32 %63, 3
  %69 = select i1 %67, i32 224, i32 448
  %70 = zext nneg i32 %63 to i64, !dbg !406
  br label %71, !dbg !405

71:                                               ; preds = %71, %65
  %72 = phi i64 [ 0, %65 ], [ %92, %71 ]
    #dbg_value(i64 %72, !296, !DIExpression(), !328)
  %73 = getelementptr inbounds nuw %struct.FpView, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 26284), i64 %72, !dbg !407
    #dbg_value(ptr %73, !307, !DIExpression(), !408)
  %74 = trunc i64 %72 to i32, !dbg !409
  %75 = shl i32 %74, 8, !dbg !409
  %76 = and i32 %75, 256, !dbg !409
  %77 = select i1 %66, i32 0, i32 %76, !dbg !409
  store i32 %77, ptr %73, align 4, !dbg !410
  %78 = icmp samesign ugt i64 %72, 1, !dbg !411
  %79 = select i1 %67, i1 %78, i1 false, !dbg !411
  %80 = select i1 %79, i32 224, i32 0, !dbg !412
  %81 = getelementptr inbounds nuw i8, ptr %73, i64 4, !dbg !413
  store i32 %80, ptr %81, align 4, !dbg !414
  %82 = icmp eq i64 %72, 2, !dbg !415
  %83 = and i1 %68, %82, !dbg !415
  %84 = or i1 %66, %83, !dbg !415
  %85 = select i1 %84, i32 512, i32 256, !dbg !415
  %86 = getelementptr inbounds nuw i8, ptr %73, i64 8, !dbg !416
  store i32 %85, ptr %86, align 4, !dbg !417
  %87 = getelementptr inbounds nuw i8, ptr %73, i64 12, !dbg !418
  store i32 %69, ptr %87, align 4, !dbg !419
  %88 = tail call i32 @Port_HudPartFighter(i32 noundef %74) #8, !dbg !420
  %89 = getelementptr inbounds nuw i8, ptr %73, i64 16, !dbg !421
  store i32 %88, ptr %89, align 4, !dbg !422
  %90 = tail call i32 @Port_CamTarget(i32 noundef %88) #8, !dbg !423
  %91 = getelementptr inbounds nuw i8, ptr %73, i64 20, !dbg !424
  store i32 %90, ptr %91, align 4, !dbg !425
  %92 = add nuw nsw i64 %72, 1, !dbg !426
    #dbg_value(i64 %92, !296, !DIExpression(), !328)
  %93 = icmp eq i64 %92, %70, !dbg !406
  br i1 %93, label %94, label %71, !dbg !427, !llvm.loop !428

94:                                               ; preds = %71, %59, %56
    #dbg_value(i32 0, !295, !DIExpression(), !328)
    #dbg_value(i32 0, !298, !DIExpression(), !328)
  %95 = tail call i32 @BtlChar_GetCount() #8, !dbg !431
  %96 = icmp sgt i32 %95, 0, !dbg !432
  br i1 %96, label %97, label %180, !dbg !433

97:                                               ; preds = %94, %173
  %98 = phi i32 [ %175, %173 ], [ 0, %94 ]
  %99 = phi i32 [ %174, %173 ], [ 0, %94 ]
    #dbg_value(i32 %98, !295, !DIExpression(), !328)
    #dbg_value(i32 %99, !298, !DIExpression(), !328)
  %100 = call ptr addrspace(271) @BtlChar_Get(i32 noundef %98) #8, !dbg !434
    #dbg_value(ptr addrspace(271) %100, !312, !DIExpression(), !435)
  %101 = icmp slt i32 %99, 2, !dbg !436
  %102 = icmp ne ptr addrspace(271) %100, null
  %103 = select i1 %101, i1 %102, i1 false, !dbg !438
  br i1 %103, label %104, label %173, !dbg !438

104:                                              ; preds = %97
  %105 = call i32 @Port_DefuseLight(ptr addrspace(271) noundef nonnull %100, ptr noundef nonnull %1, ptr noundef nonnull %2) #8, !dbg !439
  %106 = icmp eq i32 %105, 0, !dbg !440
  br i1 %106, label %173, label %107, !dbg !441

107:                                              ; preds = %104
  %108 = add nuw nsw i32 %99, 1, !dbg !442
    #dbg_value(i32 %108, !298, !DIExpression(), !328)
  %109 = zext nneg i32 %99 to i64, !dbg !443
  %110 = getelementptr inbounds nuw %struct.FpDefuseLight, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 26396), i64 %109, !dbg !444
    #dbg_value(ptr %110, !316, !DIExpression(), !435)
  store i32 1, ptr %110, align 4, !dbg !445
    #dbg_value(i32 0, !296, !DIExpression(), !328)
  %111 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !446
  %112 = icmp sgt i32 %111, 0, !dbg !447
  br i1 %112, label %113, label %173, !dbg !448

113:                                              ; preds = %107
  %114 = getelementptr inbounds nuw i8, ptr %110, i64 4
  %115 = getelementptr inbounds nuw i8, ptr %110, i64 20
  br label %116, !dbg !448

116:                                              ; preds = %166, %113
  %117 = phi i64 [ 0, %113 ], [ %167, %166 ]
    #dbg_value(i64 %117, !296, !DIExpression(), !328)
  %118 = trunc nuw nsw i64 %117 to i32, !dbg !449
  %119 = call i32 @Port_DefuseCrack(ptr addrspace(271) noundef nonnull %100, i32 noundef %118, ptr noundef nonnull %3, i32 noundef 48) #8, !dbg !449
  %120 = getelementptr inbounds nuw i32, ptr %114, i64 %117, !dbg !450
  store i32 %119, ptr %120, align 4, !dbg !451
    #dbg_value(i32 0, !297, !DIExpression(), !328)
  %121 = icmp sgt i32 %119, 0, !dbg !452
  br i1 %121, label %122, label %166, !dbg !453

122:                                              ; preds = %116
  %123 = getelementptr inbounds nuw [48 x %struct.FpCrackSeg], ptr %115, i64 %117
  %124 = zext nneg i32 %119 to i64
  br label %125, !dbg !453

125:                                              ; preds = %125, %122
  %126 = phi i64 [ 0, %122 ], [ %164, %125 ]
    #dbg_value(i64 %126, !297, !DIExpression(), !328)
  %127 = getelementptr inbounds nuw %struct.FpCrackSeg, ptr %123, i64 %126, !dbg !454
    #dbg_value(ptr %127, !318, !DIExpression(), !455)
  %128 = mul nuw nsw i64 %126, 24, !dbg !456
  %129 = getelementptr inbounds nuw i8, ptr %3, i64 %128, !dbg !456
    #dbg_value(ptr %129, !326, !DIExpression(), !455)
  %130 = load i32, ptr %129, align 8, !dbg !457
    #dbg_value(i32 %130, !458, !DIExpression(), !463)
  %131 = call i32 @llvm.smax.i32(i32 %130, i32 -32000), !dbg !465
  %132 = call i32 @llvm.smin.i32(i32 %131, i32 32000), !dbg !465
  %133 = trunc nsw i32 %132 to i16, !dbg !466
  store i16 %133, ptr %127, align 4, !dbg !467
  %134 = getelementptr inbounds nuw i8, ptr %129, i64 4, !dbg !468
  %135 = load i32, ptr %134, align 4, !dbg !468
    #dbg_value(i32 %135, !458, !DIExpression(), !469)
  %136 = call i32 @llvm.smax.i32(i32 %135, i32 -32000), !dbg !471
  %137 = call i32 @llvm.smin.i32(i32 %136, i32 32000), !dbg !471
  %138 = trunc nsw i32 %137 to i16, !dbg !472
  %139 = getelementptr inbounds nuw i8, ptr %127, i64 2, !dbg !473
  store i16 %138, ptr %139, align 2, !dbg !474
  %140 = getelementptr inbounds nuw i8, ptr %129, i64 8, !dbg !475
  %141 = load i32, ptr %140, align 8, !dbg !475
    #dbg_value(i32 %141, !458, !DIExpression(), !476)
  %142 = call i32 @llvm.smax.i32(i32 %141, i32 -32000), !dbg !478
  %143 = call i32 @llvm.smin.i32(i32 %142, i32 32000), !dbg !478
  %144 = trunc nsw i32 %143 to i16, !dbg !479
  %145 = getelementptr inbounds nuw i8, ptr %127, i64 4, !dbg !480
  store i16 %144, ptr %145, align 4, !dbg !481
  %146 = getelementptr inbounds nuw i8, ptr %129, i64 12, !dbg !482
  %147 = load i32, ptr %146, align 4, !dbg !482
    #dbg_value(i32 %147, !458, !DIExpression(), !483)
  %148 = call i32 @llvm.smax.i32(i32 %147, i32 -32000), !dbg !485
  %149 = call i32 @llvm.smin.i32(i32 %148, i32 32000), !dbg !485
  %150 = trunc nsw i32 %149 to i16, !dbg !486
  %151 = getelementptr inbounds nuw i8, ptr %127, i64 6, !dbg !487
  store i16 %150, ptr %151, align 2, !dbg !488
  %152 = getelementptr inbounds nuw i8, ptr %129, i64 16, !dbg !489
  %153 = load i32, ptr %152, align 8, !dbg !489
  %154 = call i32 @llvm.smax.i32(i32 %153, i32 0), !dbg !490
  %155 = call i32 @llvm.umin.i32(i32 %154, i32 255), !dbg !490
  %156 = trunc nuw i32 %155 to i8, !dbg !490
  %157 = getelementptr inbounds nuw i8, ptr %127, i64 10, !dbg !491
  store i8 %156, ptr %157, align 2, !dbg !492
  %158 = getelementptr inbounds nuw i8, ptr %129, i64 20, !dbg !493
  %159 = load i32, ptr %158, align 4, !dbg !493
  %160 = call i32 @llvm.smax.i32(i32 %159, i32 1), !dbg !494
  %161 = call i32 @llvm.umin.i32(i32 %160, i32 4000), !dbg !494
  %162 = trunc nuw nsw i32 %161 to i16, !dbg !494
  %163 = getelementptr inbounds nuw i8, ptr %127, i64 8, !dbg !495
  store i16 %162, ptr %163, align 4, !dbg !496
  %164 = add nuw nsw i64 %126, 1, !dbg !497
    #dbg_value(i64 %164, !297, !DIExpression(), !328)
  %165 = icmp eq i64 %164, %124, !dbg !498
  br i1 %165, label %166, label %125, !dbg !499, !llvm.loop !500

166:                                              ; preds = %125, %116
  %167 = add nuw nsw i64 %117, 1, !dbg !503
    #dbg_value(i64 %167, !296, !DIExpression(), !328)
  %168 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !446
  %169 = sext i32 %168 to i64, !dbg !504
  %170 = icmp slt i64 %167, %169, !dbg !504
  %171 = icmp samesign ult i64 %117, 3, !dbg !505
  %172 = select i1 %170, i1 %171, i1 false, !dbg !505
  br i1 %172, label %116, label %173, !dbg !506, !llvm.loop !507

173:                                              ; preds = %166, %107, %104, %97
  %174 = phi i32 [ %99, %97 ], [ %99, %104 ], [ %108, %107 ], [ %108, %166 ], !dbg !328
    #dbg_value(i32 %174, !298, !DIExpression(), !328)
  %175 = add nuw nsw i32 %98, 1, !dbg !510
    #dbg_value(i32 %175, !295, !DIExpression(), !328)
  %176 = call i32 @BtlChar_GetCount() #8, !dbg !431
  %177 = icmp slt i32 %175, %176, !dbg !511
  %178 = icmp samesign ult i32 %98, 15, !dbg !512
  %179 = select i1 %177, i1 %178, i1 false, !dbg !512
  br i1 %179, label %97, label %180, !dbg !513, !llvm.loop !514

180:                                              ; preds = %173, %94
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !517
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !517
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !517
  br label %181, !dbg !518

181:                                              ; preds = %6, %180
  %182 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19328), align 4, !dbg !519
  br label %183, !dbg !519

183:                                              ; preds = %181, %50
  %184 = phi i32 [ %182, %181 ], [ %51, %50 ], !dbg !519
  %185 = icmp eq i32 %184, 0, !dbg !521
  br i1 %185, label %186, label %189, !dbg !522

186:                                              ; preds = %183
  %187 = call ptr @memset(ptr noundef nonnull @sHudLastAlive, i32 noundef 0, i64 noundef 4032) #8, !dbg !523
  %188 = call ptr @memset(ptr noundef nonnull @sPathKey, i32 noundef 0, i64 noundef 40) #8, !dbg !525
  br label %189, !dbg !526

189:                                              ; preds = %186, %183
  %190 = atomicrmw volatile add ptr @sSeq, i32 1 acq_rel, align 4, !dbg !527
  %191 = call ptr @memcpy(ptr noundef nonnull @sState, ptr noundef nonnull @PortPanels_GameTick.st, i64 noundef 31044) #8, !dbg !528
  %192 = atomicrmw volatile add ptr @sSeq, i32 1 acq_rel, align 4, !dbg !529
  store i1 true, ptr @sWritten, align 4, !dbg !530
  br label %193, !dbg !531

193:                                              ; preds = %0, %189
  ret void, !dbg !532
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @read_side(i32 noundef range(i32 0, 2) %0) unnamed_addr #1 !dbg !540 {
    #dbg_value(ptr @PortPanels_GameTick.st, !544, !DIExpression(), !558)
    #dbg_value(i32 %0, !545, !DIExpression(), !558)
  %2 = zext nneg i32 %0 to i64, !dbg !559
  %3 = getelementptr inbounds nuw %struct.FpSide, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 19336), i64 %2, !dbg !560
    #dbg_value(ptr %3, !546, !DIExpression(), !558)
  %4 = tail call ptr addrspace(271) @BtlChar_FindBySide(i32 noundef %0) #8, !dbg !561
    #dbg_value(ptr addrspace(271) %4, !548, !DIExpression(), !558)
  %5 = xor i32 %0, 1, !dbg !562
  %6 = tail call ptr addrspace(271) @BtlChar_FindBySide(i32 noundef %5) #8, !dbg !563
    #dbg_value(ptr addrspace(271) %6, !549, !DIExpression(), !558)
  %7 = tail call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i64 noundef 1452) #8, !dbg !564
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !565
  store i32 -1, ptr %8, align 4, !dbg !566
  %9 = icmp eq ptr addrspace(271) %4, null, !dbg !567
  br i1 %9, label %153, label %10, !dbg !569

10:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !365, !DIExpression(), !570)
    #dbg_value(i32 2452, !370, !DIExpression(), !570)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2452, !dbg !572
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !573
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !574
  store i32 %12, ptr %13, align 4, !dbg !575
    #dbg_value(ptr addrspace(271) %4, !365, !DIExpression(), !576)
    #dbg_value(i32 2456, !370, !DIExpression(), !576)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2456, !dbg !578
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !579
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !580
  store i32 %15, ptr %16, align 4, !dbg !581
  %17 = add i32 %15, -1, !dbg !582
  %18 = icmp ult i32 %17, 5, !dbg !582
  %19 = icmp ult i32 %12, %15
  %20 = select i1 %18, i1 %19, i1 false, !dbg !582
  br i1 %20, label %21, label %153, !dbg !582

21:                                               ; preds = %10
  store i32 1, ptr %3, align 4, !dbg !584
    #dbg_value(ptr addrspace(271) %4, !365, !DIExpression(), !585)
    #dbg_value(i32 12, !370, !DIExpression(), !585)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !587
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !588
  %24 = tail call i32 @BtlCharApi_GetChara(i32 noundef %23) #8, !dbg !589
    #dbg_value(i32 %24, !552, !DIExpression(), !558)
    #dbg_value(i32 0, !551, !DIExpression(), !558)
  %25 = load i32, ptr %16, align 4, !dbg !590
  %26 = icmp sgt i32 %25, 0, !dbg !591
  br i1 %26, label %27, label %97, !dbg !592

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 52
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2468
  %30 = icmp ult i32 %24, 330
  %31 = getelementptr inbounds nuw [5 x i32], ptr @sPathKey, i64 %2
  %32 = getelementptr inbounds nuw [5 x [260 x i8]], ptr @sPath, i64 %2
  br label %33, !dbg !592

33:                                               ; preds = %27, %92
  %34 = phi i32 [ %25, %27 ], [ %93, %92 ]
  %35 = phi i64 [ 0, %27 ], [ %94, %92 ]
    #dbg_value(i64 %35, !551, !DIExpression(), !558)
  %36 = getelementptr inbounds nuw %struct.FpMember, ptr %28, i64 %35, !dbg !593
    #dbg_value(ptr %36, !553, !DIExpression(), !594)
  %37 = trunc i64 %35 to i32, !dbg !595
  %38 = mul i32 %37, 164, !dbg !595
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 %38, !dbg !595
    #dbg_value(ptr addrspace(271) %39, !550, !DIExpression(), !558)
    #dbg_value(ptr addrspace(271) %39, !365, !DIExpression(), !596)
    #dbg_value(i32 8, !370, !DIExpression(), !596)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !598
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !599
  %42 = icmp ne i32 %41, 0, !dbg !600
  %43 = zext i1 %42 to i32, !dbg !601
  store i32 %43, ptr %36, align 4, !dbg !602
  %44 = load i32, ptr %13, align 4, !dbg !603
  %45 = zext i32 %44 to i64, !dbg !604
  %46 = icmp eq i64 %35, %45, !dbg !604
  %47 = select i1 %46, i1 %30, i1 false, !dbg !605
  br i1 %47, label %50, label %48, !dbg !605

48:                                               ; preds = %33
    #dbg_value(ptr addrspace(271) %39, !365, !DIExpression(), !606)
    #dbg_value(i32 0, !370, !DIExpression(), !606)
  %49 = load i32, ptr addrspace(271) %39, align 4, !dbg !608
  br label %50, !dbg !609

50:                                               ; preds = %33, %48
  %51 = phi i32 [ %49, %48 ], [ %24, %33 ], !dbg !610
  %52 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !611
  store i32 %51, ptr %52, align 4, !dbg !612
    #dbg_value(ptr addrspace(271) %39, !365, !DIExpression(), !613)
    #dbg_value(i32 4, !370, !DIExpression(), !613)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !615
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !616
  %55 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !617
  store i32 %54, ptr %55, align 4, !dbg !618
    #dbg_value(ptr addrspace(271) %39, !365, !DIExpression(), !619)
    #dbg_value(i32 64, !370, !DIExpression(), !619)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 64, !dbg !621
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !622
  %58 = getelementptr inbounds nuw i8, ptr %36, i64 12, !dbg !623
  store i32 %57, ptr %58, align 4, !dbg !624
    #dbg_value(ptr addrspace(271) %39, !365, !DIExpression(), !625)
    #dbg_value(i32 68, !370, !DIExpression(), !625)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 68, !dbg !627
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !628
  %61 = getelementptr inbounds nuw i8, ptr %36, i64 16, !dbg !629
  store i32 %60, ptr %61, align 4, !dbg !630
  br i1 %42, label %62, label %92, !dbg !631

62:                                               ; preds = %50
    #dbg_value(i32 %0, !633, !DIExpression(), !643)
    #dbg_value(i64 %35, !638, !DIExpression(), !643)
    #dbg_value(i32 %51, !639, !DIExpression(), !643)
    #dbg_value(i32 %54, !640, !DIExpression(), !643)
  %63 = shl i32 %51, 8, !dbg !646
  %64 = and i32 %54, 255, !dbg !647
  %65 = or disjoint i32 %63, 1, !dbg !648
  %66 = add i32 %65, %64, !dbg !649
    #dbg_value(i32 %66, !641, !DIExpression(), !643)
  %67 = getelementptr inbounds nuw i32, ptr %31, i64 %35, !dbg !650
  %68 = load i32, ptr %67, align 4, !dbg !650
  %69 = icmp eq i32 %68, %66, !dbg !652
  br i1 %69, label %87, label %70, !dbg !653

70:                                               ; preds = %62
  store i32 %66, ptr %67, align 4, !dbg !654
  %71 = getelementptr inbounds nuw [260 x i8], ptr %32, i64 %35, !dbg !655
  store i8 0, ptr %71, align 4, !dbg !656
  %72 = icmp ugt i32 %51, 329, !dbg !657
  br i1 %72, label %87, label %73, !dbg !657

73:                                               ; preds = %70
  %74 = tail call i32 @Port_Beta8PortraitFileId(i32 noundef %51, i32 noundef %54) #8, !dbg !659
    #dbg_value(i32 %74, !642, !DIExpression(), !643)
  %75 = icmp sgt i32 %74, -1, !dbg !660
  br i1 %75, label %76, label %82, !dbg !662

76:                                               ; preds = %73
  %77 = lshr i32 %74, 24, !dbg !663
  %78 = and i32 %77, 15, !dbg !666
  %79 = and i32 %74, 16777215, !dbg !667
  %80 = tail call i32 @Port_FilePath(i32 noundef %78, i32 noundef %79, ptr noundef null, ptr noundef nonnull %71, i32 noundef 260) #8, !dbg !668
  %81 = icmp eq i32 %80, 0, !dbg !669
  br i1 %81, label %86, label %87, !dbg !670

82:                                               ; preds = %73
  %83 = add nuw nsw i32 %51, 760, !dbg !671
  %84 = tail call i32 @Port_FilePath(i32 noundef 1, i32 noundef %83, ptr noundef null, ptr noundef nonnull %71, i32 noundef 260) #8, !dbg !673
  %85 = icmp eq i32 %84, 0, !dbg !674
  br i1 %85, label %86, label %87, !dbg !675

86:                                               ; preds = %82, %76
  store i8 0, ptr %71, align 4, !dbg !676
  br label %87, !dbg !677

87:                                               ; preds = %62, %70, %76, %82, %86
  %88 = getelementptr inbounds nuw i8, ptr %36, i64 20, !dbg !678
  %89 = getelementptr inbounds nuw [260 x i8], ptr %32, i64 %35, !dbg !679
  %90 = tail call ptr @memcpy(ptr noundef nonnull %88, ptr noundef nonnull %89, i64 noundef 260) #8, !dbg !680
  %91 = load i32, ptr %16, align 4, !dbg !590
  br label %92, !dbg !681

92:                                               ; preds = %87, %50
  %93 = phi i32 [ %91, %87 ], [ %34, %50 ], !dbg !590
  %94 = add nuw nsw i64 %35, 1, !dbg !682
    #dbg_value(i64 %94, !551, !DIExpression(), !558)
  %95 = sext i32 %93 to i64, !dbg !683
  %96 = icmp slt i64 %94, %95, !dbg !683
  br i1 %96, label %33, label %97, !dbg !684, !llvm.loop !685

97:                                               ; preds = %92, %21
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2468, !dbg !688
  %99 = load i32, ptr %13, align 4, !dbg !689
  %100 = mul nsw i32 %99, 164, !dbg !690
  %101 = getelementptr inbounds i8, ptr addrspace(271) %98, i32 %100, !dbg !691
    #dbg_value(ptr addrspace(271) %101, !550, !DIExpression(), !558)
    #dbg_value(ptr addrspace(271) %101, !365, !DIExpression(), !692)
    #dbg_value(i32 76, !370, !DIExpression(), !692)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 76, !dbg !694
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !695
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !696
  store i32 %103, ptr %104, align 4, !dbg !697
    #dbg_value(ptr addrspace(271) %101, !365, !DIExpression(), !698)
    #dbg_value(i32 80, !370, !DIExpression(), !698)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 80, !dbg !700
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !701
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !702
  store i32 %106, ptr %107, align 4, !dbg !703
    #dbg_value(ptr addrspace(271) %101, !365, !DIExpression(), !704)
    #dbg_value(i32 84, !370, !DIExpression(), !704)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 84, !dbg !706
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !707
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !708
  store i32 %109, ptr %110, align 4, !dbg !709
    #dbg_value(ptr addrspace(271) %101, !365, !DIExpression(), !710)
    #dbg_value(i32 88, !370, !DIExpression(), !710)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 88, !dbg !712
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !713
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !714
  store i32 %112, ptr %113, align 4, !dbg !715
    #dbg_value(ptr addrspace(271) %101, !365, !DIExpression(), !716)
    #dbg_value(i32 92, !370, !DIExpression(), !716)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 92, !dbg !718
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !719
  %116 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !720
  store i32 %115, ptr %116, align 4, !dbg !721
  %117 = tail call i32 @BtlChar_TestFlag(ptr addrspace(271) noundef nonnull %4, i32 noundef 6) #8, !dbg !722
  %118 = icmp ne i32 %117, 0, !dbg !723
  %119 = zext i1 %118 to i32, !dbg !724
  %120 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !725
  store i32 %119, ptr %120, align 4, !dbg !726
    #dbg_value(ptr addrspace(271) %4, !365, !DIExpression(), !727)
    #dbg_value(i32 2464, !370, !DIExpression(), !727)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2464, !dbg !729
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !730
    #dbg_value(i32 %122, !551, !DIExpression(), !558)
  %123 = icmp sgt i32 %122, -1, !dbg !731
  br i1 %123, label %124, label %141, !dbg !733

124:                                              ; preds = %97
  %125 = load i32, ptr %16, align 4, !dbg !734
  %126 = icmp slt i32 %122, %125, !dbg !735
  br i1 %126, label %127, label %141, !dbg !736

127:                                              ; preds = %124
  %128 = load i32, ptr %13, align 4, !dbg !737
  %129 = icmp eq i32 %122, %128, !dbg !738
  br i1 %129, label %141, label %130, !dbg !739

130:                                              ; preds = %127
  %131 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !740
  %132 = zext nneg i32 %122 to i64, !dbg !741
  %133 = getelementptr inbounds nuw %struct.FpMember, ptr %131, i64 %132, !dbg !741
  %134 = load i32, ptr %133, align 4, !dbg !742
  %135 = icmp eq i32 %134, 0, !dbg !743
  br i1 %135, label %141, label %136, !dbg !744

136:                                              ; preds = %130
  %137 = getelementptr inbounds nuw i8, ptr %133, i64 12, !dbg !745
  %138 = load i32, ptr %137, align 4, !dbg !745
  %139 = icmp sgt i32 %138, 0, !dbg !746
  br i1 %139, label %140, label %141, !dbg !747

140:                                              ; preds = %136
  store i32 %122, ptr %8, align 4, !dbg !748
  br label %141, !dbg !750

141:                                              ; preds = %140, %136, %130, %127, %124, %97
  %142 = icmp eq ptr addrspace(271) %6, null, !dbg !751
  br i1 %142, label %153, label %143, !dbg !753

143:                                              ; preds = %141
    #dbg_value(ptr addrspace(271) %6, !365, !DIExpression(), !754)
    #dbg_value(i32 3392, !370, !DIExpression(), !754)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3392, !dbg !757
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !758
  %146 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !759
  store i32 %145, ptr %146, align 4, !dbg !760
    #dbg_value(ptr addrspace(271) %6, !365, !DIExpression(), !761)
    #dbg_value(i32 3396, !370, !DIExpression(), !761)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3396, !dbg !763
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !764
  %149 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !765
  store i32 %148, ptr %149, align 4, !dbg !766
    #dbg_value(ptr addrspace(271) %6, !365, !DIExpression(), !767)
    #dbg_value(i32 3400, !370, !DIExpression(), !767)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3400, !dbg !769
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !770
  %152 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !771
  store i32 %151, ptr %152, align 4, !dbg !772
  br label %153, !dbg !773

153:                                              ; preds = %141, %143, %10, %1
  ret void, !dbg !774
}

; Function Attrs: noimplicitfloat
declare !dbg !775 dso_local i32 @Port_StoryAssistBlocked() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !778 dso_local ptr addrspace(271) @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @read_actors() unnamed_addr #1 !dbg !782 {
  %1 = alloca %struct.FpPoint, align 16, !DIAssignID !802
  %2 = alloca %struct.FpPoint, align 16, !DIAssignID !803
    #dbg_assign(i1 poison, !790, !DIExpression(), !803, ptr %2, !DIExpression(), !804)
    #dbg_value(ptr @PortPanels_GameTick.st, !785, !DIExpression(), !804)
  %3 = tail call i32 @Port_ModHudViewCount() #8, !dbg !805
    #dbg_value(i32 %3, !788, !DIExpression(), !804)
  %4 = tail call i32 @Port_QuadMode() #8, !dbg !806
    #dbg_value(i32 %4, !789, !DIExpression(), !804)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !807
  %5 = add i32 %3, -5, !dbg !808
  %6 = icmp ult i32 %5, -4, !dbg !808
  %7 = select i1 %6, i32 1, i32 %3, !dbg !808
    #dbg_value(i32 %7, !788, !DIExpression(), !804)
  store i32 %7, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !810
  %8 = tail call i32 @BtlChar_GetCount() #8, !dbg !811
  %9 = tail call i32 @llvm.smin.i32(i32 %8, i32 16), !dbg !812
  store i32 %9, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !814
    #dbg_value(i32 0, !787, !DIExpression(), !804)
  %10 = icmp sgt i32 %7, 0, !dbg !815
  br i1 %10, label %11, label %19, !dbg !816

11:                                               ; preds = %0
  %12 = icmp eq i32 %7, 1
  %13 = icmp samesign ugt i32 %7, 2
  %14 = icmp eq i32 %7, 3
  %15 = select i1 %13, i32 224, i32 448
  %16 = zext nneg i32 %7 to i64, !dbg !817
  br label %24, !dbg !816

17:                                               ; preds = %52
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !818
  br label %19, !dbg !818

19:                                               ; preds = %17, %0
  %20 = phi i32 [ %18, %17 ], [ %9, %0 ], !dbg !818
    #dbg_value(i32 0, !786, !DIExpression(), !804)
  %21 = icmp sgt i32 %20, 0, !dbg !819
  br i1 %21, label %22, label %168, !dbg !820

22:                                               ; preds = %19
  %23 = zext nneg i32 %7 to i64
  br label %55, !dbg !820

24:                                               ; preds = %11, %52
  %25 = phi i64 [ 0, %11 ], [ %53, %52 ]
    #dbg_value(i64 %25, !787, !DIExpression(), !804)
  %26 = getelementptr inbounds nuw %struct.FpView, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 26284), i64 %25, !dbg !821
    #dbg_value(ptr %26, !791, !DIExpression(), !822)
  %27 = trunc i64 %25 to i32, !dbg !823
  %28 = shl i32 %27, 8, !dbg !823
  %29 = and i32 %28, 256, !dbg !823
  %30 = select i1 %12, i32 0, i32 %29, !dbg !823
  store i32 %30, ptr %26, align 4, !dbg !824
  %31 = icmp samesign ugt i64 %25, 1, !dbg !825
  %32 = select i1 %13, i1 %31, i1 false, !dbg !825
  %33 = select i1 %32, i32 224, i32 0, !dbg !826
  %34 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !827
  store i32 %33, ptr %34, align 4, !dbg !828
  %35 = icmp eq i64 %25, 2, !dbg !829
  %36 = and i1 %14, %35, !dbg !829
  %37 = or i1 %12, %36, !dbg !829
  %38 = select i1 %37, i32 512, i32 256, !dbg !829
  %39 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !830
  store i32 %38, ptr %39, align 4, !dbg !831
  %40 = getelementptr inbounds nuw i8, ptr %26, i64 12, !dbg !832
  store i32 %15, ptr %40, align 4, !dbg !833
  %41 = trunc nuw nsw i64 %25 to i32, !dbg !834
  %42 = tail call i32 @Port_HudPartFighter(i32 noundef %41) #8, !dbg !834
  %43 = getelementptr inbounds nuw i8, ptr %26, i64 16, !dbg !835
  store i32 %42, ptr %43, align 4, !dbg !836
  %44 = tail call i32 @Port_CamTarget(i32 noundef %42) #8, !dbg !837
  %45 = getelementptr inbounds nuw i8, ptr %26, i64 20, !dbg !838
  store i32 %44, ptr %45, align 4, !dbg !839
  %46 = load i32, ptr %43, align 4, !dbg !840
  %47 = tail call i32 @Port_TakeoverHud(i32 noundef %46) #8, !dbg !842
  %48 = getelementptr inbounds nuw i8, ptr %26, i64 24, !dbg !843
  store i32 %47, ptr %48, align 4, !dbg !844
  %49 = tail call i32 @Port_StoryActive() #8, !dbg !845
  %50 = icmp eq i32 %49, 0, !dbg !848
  br i1 %50, label %52, label %51, !dbg !849

51:                                               ; preds = %24
  store i32 0, ptr %48, align 4, !dbg !850
  br label %52, !dbg !851

52:                                               ; preds = %51, %24
  %53 = add nuw nsw i64 %25, 1, !dbg !852
    #dbg_value(i64 %53, !787, !DIExpression(), !804)
  %54 = icmp eq i64 %53, %16, !dbg !817
  br i1 %54, label %17, label %24, !dbg !853, !llvm.loop !854

55:                                               ; preds = %22, %163
  %56 = phi i64 [ 0, %22 ], [ %164, %163 ]
    #dbg_value(i64 %56, !786, !DIExpression(), !804)
  %57 = trunc nuw nsw i64 %56 to i32, !dbg !857
  %58 = call ptr addrspace(271) @BtlChar_Get(i32 noundef %57) #8, !dbg !857
    #dbg_value(ptr addrspace(271) %58, !795, !DIExpression(), !858)
  %59 = getelementptr inbounds nuw %struct.FpActor, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22252), i64 %56, !dbg !859
    #dbg_value(ptr %59, !800, !DIExpression(), !858)
  %60 = call i32 @Port_Team(i32 noundef %57) #8, !dbg !860
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 88, !dbg !861
  store i32 %60, ptr %61, align 4, !dbg !862
  %62 = icmp eq ptr addrspace(271) %58, null, !dbg !863
  br i1 %62, label %163, label %63, !dbg !865

63:                                               ; preds = %55
  %64 = icmp samesign ugt i64 %56, 1, !dbg !866
  br i1 %64, label %65, label %70, !dbg !867

65:                                               ; preds = %63
  %66 = trunc i64 %56 to i32, !dbg !868
  %67 = add i32 %66, -2, !dbg !868
  %68 = call i32 @Port_FightConsumed(i32 noundef %67) #8, !dbg !868
  %69 = icmp eq i32 %68, 0, !dbg !869
  br i1 %69, label %70, label %163, !dbg !870

70:                                               ; preds = %65, %63
  %71 = call ptr addrspace(271) @BtlMember_GetActive(ptr addrspace(271) noundef nonnull %58) #8, !dbg !871
    #dbg_value(ptr addrspace(271) %71, !799, !DIExpression(), !858)
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !872
  br i1 %72, label %163, label %73, !dbg !874

73:                                               ; preds = %70
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !875)
    #dbg_value(i32 8, !370, !DIExpression(), !875)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !877
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !878
  %76 = icmp eq i32 %75, 0, !dbg !879
  br i1 %76, label %163, label %77, !dbg !880

77:                                               ; preds = %73
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !881)
    #dbg_value(i32 64, !370, !DIExpression(), !881)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64, !dbg !883
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !884
  %80 = icmp slt i32 %79, 1, !dbg !885
  br i1 %80, label %163, label %81, !dbg !886

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr %59, i64 40, !dbg !887
  store i32 1, ptr %82, align 4, !dbg !888
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !889)
    #dbg_value(i32 0, !370, !DIExpression(), !889)
  %83 = load i32, ptr addrspace(271) %71, align 4, !dbg !891
  %84 = getelementptr inbounds nuw i8, ptr %59, i64 44, !dbg !892
  store i32 %83, ptr %84, align 4, !dbg !893
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !894)
    #dbg_value(i32 4, !370, !DIExpression(), !894)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !896
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !897
  %87 = getelementptr inbounds nuw i8, ptr %59, i64 48, !dbg !898
  store i32 %86, ptr %87, align 4, !dbg !899
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !900)
    #dbg_value(i32 64, !370, !DIExpression(), !900)
  %88 = load i32, ptr addrspace(271) %78, align 4, !dbg !902
  %89 = getelementptr inbounds nuw i8, ptr %59, i64 52, !dbg !903
  store i32 %88, ptr %89, align 4, !dbg !904
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !905)
    #dbg_value(i32 68, !370, !DIExpression(), !905)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 68, !dbg !907
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !908
  %92 = getelementptr inbounds nuw i8, ptr %59, i64 56, !dbg !909
  store i32 %91, ptr %92, align 4, !dbg !910
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !911)
    #dbg_value(i32 76, !370, !DIExpression(), !911)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 76, !dbg !913
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !914
  %95 = getelementptr inbounds nuw i8, ptr %59, i64 60, !dbg !915
  store i32 %94, ptr %95, align 4, !dbg !916
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !917)
    #dbg_value(i32 80, !370, !DIExpression(), !917)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 80, !dbg !919
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !920
  %98 = getelementptr inbounds nuw i8, ptr %59, i64 64, !dbg !921
  store i32 %97, ptr %98, align 4, !dbg !922
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !923)
    #dbg_value(i32 84, !370, !DIExpression(), !923)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 84, !dbg !925
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !926
  %101 = getelementptr inbounds nuw i8, ptr %59, i64 68, !dbg !927
  store i32 %100, ptr %101, align 4, !dbg !928
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !929)
    #dbg_value(i32 88, !370, !DIExpression(), !929)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 88, !dbg !931
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !932
  %104 = getelementptr inbounds nuw i8, ptr %59, i64 72, !dbg !933
  store i32 %103, ptr %104, align 4, !dbg !934
    #dbg_value(ptr addrspace(271) %71, !365, !DIExpression(), !935)
    #dbg_value(i32 92, !370, !DIExpression(), !935)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 92, !dbg !937
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !938
  %107 = getelementptr inbounds nuw i8, ptr %59, i64 76, !dbg !939
  store i32 %106, ptr %107, align 4, !dbg !940
  %108 = call i32 @BtlChar_TestFlag(ptr addrspace(271) noundef nonnull %58, i32 noundef 6) #8, !dbg !941
  %109 = getelementptr inbounds nuw i8, ptr %59, i64 80, !dbg !942
  store i32 %108, ptr %109, align 4, !dbg !943
  %110 = call i32 @Port_TargetHuman(i32 noundef %57) #8, !dbg !944
  %111 = icmp eq i32 %110, 0, !dbg !945
  br i1 %111, label %116, label %112, !dbg !946

112:                                              ; preds = %81
    #dbg_value(ptr addrspace(271) %58, !365, !DIExpression(), !947)
    #dbg_value(i32 4, !370, !DIExpression(), !947)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !949
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !950
  %115 = add nsw i32 %114, 1, !dbg !951
  br label %116, !dbg !944

116:                                              ; preds = %81, %112
  %117 = phi i32 [ %115, %112 ], [ 0, %81 ], !dbg !952
  %118 = getelementptr inbounds nuw i8, ptr %59, i64 84, !dbg !953
  store i32 %117, ptr %118, align 4, !dbg !954
  %119 = call i32 @Port_Team(i32 noundef %57) #8, !dbg !955
  store i32 %119, ptr %61, align 4, !dbg !956
  %120 = call i32 @Port_FusionClockSeconds(i32 noundef %57) #8, !dbg !957
  %121 = getelementptr inbounds nuw i8, ptr %59, i64 92, !dbg !958
  store i32 %120, ptr %121, align 4, !dbg !959
  %122 = getelementptr inbounds nuw i8, ptr %59, i64 100, !dbg !960
  store i32 -1, ptr %122, align 4, !dbg !961
  %123 = getelementptr inbounds nuw i8, ptr %59, i64 96, !dbg !962
  store i32 -1, ptr %123, align 4, !dbg !963
  %124 = getelementptr inbounds nuw i8, ptr %59, i64 104, !dbg !964
  store i32 0, ptr %124, align 4, !dbg !965
  %125 = call i32 @Port_FusionControlPads(i32 noundef %57, ptr noundef nonnull %123, ptr noundef nonnull %122) #8, !dbg !966
  %126 = icmp eq i32 %125, 0, !dbg !969
  br i1 %126, label %131, label %127, !dbg !970

127:                                              ; preds = %116
  %128 = load i32, ptr %122, align 4, !dbg !971
  %129 = add nsw i32 %128, 1, !dbg !973
  store i32 %129, ptr %118, align 4, !dbg !974
  %130 = call i32 @Port_FusionControlSeconds(i32 noundef %57) #8, !dbg !975
  store i32 %130, ptr %124, align 4, !dbg !976
  br label %131, !dbg !977

131:                                              ; preds = %127, %116
  %132 = getelementptr inbounds nuw i8, ptr %59, i64 156, !dbg !978
  %133 = load i32, ptr %84, align 4, !dbg !979
  %134 = call ptr @Port_CharaName(i32 noundef %133) #8, !dbg !980
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %132, i64 poison, ptr poison, ptr noundef %134) #9, !dbg !981
  %135 = getelementptr inbounds nuw i8, ptr %59, i64 24, !dbg !982
  %136 = getelementptr inbounds nuw i8, ptr %59, i64 28, !dbg !984
  %137 = getelementptr inbounds nuw i8, ptr %59, i64 32, !dbg !985
  %138 = getelementptr inbounds nuw i8, ptr %59, i64 36, !dbg !986
  call void @Port_ReviveHud(i32 noundef %57, ptr noundef nonnull %135, ptr noundef nonnull %136, ptr noundef nonnull %137, ptr noundef nonnull %138) #8, !dbg !987
  %139 = getelementptr inbounds nuw i8, ptr %59, i64 4, !dbg !988
  %140 = getelementptr inbounds nuw i8, ptr %59, i64 8, !dbg !990
  call void @Port_AssistHud(i32 noundef %57, ptr noundef nonnull %59, ptr noundef nonnull %139, ptr noundef nonnull %140) #8, !dbg !991
  %141 = call i32 @Port_FusionReadyMask(ptr addrspace(271) noundef nonnull %58) #8, !dbg !992
  %142 = getelementptr inbounds nuw i8, ptr %59, i64 12, !dbg !994
  store i32 %141, ptr %142, align 4, !dbg !995
  %143 = call i32 @Port_FusionConsentHud(i32 noundef %57) #8, !dbg !996
  %144 = getelementptr inbounds nuw i8, ptr %59, i64 16, !dbg !997
  store i32 %143, ptr %144, align 4, !dbg !998
  %145 = call i32 @Port_FusionClockProgress(i32 noundef %57) #8, !dbg !999
  %146 = getelementptr inbounds nuw i8, ptr %59, i64 20, !dbg !1000
  store i32 %145, ptr %146, align 4, !dbg !1001
  %147 = getelementptr inbounds nuw %struct.FpActor, ptr @sHudLastAlive, i64 %56, !dbg !1002
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(252) %147, ptr noundef nonnull align 4 dereferenceable(252) %59, i64 252, i1 false), !dbg !1003
    #dbg_value(ptr addrspace(271) %58, !365, !DIExpression(), !1004)
    #dbg_value(i32 12, !370, !DIExpression(), !1004)
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !1006
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1007
  call void @BtlCharApi_GetNodePos(i32 noundef %149, i32 noundef 48, ptr noundef nonnull %2) #8, !dbg !1008
    #dbg_value(i32 0, !787, !DIExpression(), !804)
  br i1 %10, label %150, label %163, !dbg !1009

150:                                              ; preds = %131
  %151 = getelementptr inbounds nuw i8, ptr %59, i64 124
  %152 = getelementptr inbounds nuw i8, ptr %59, i64 140
  %153 = getelementptr inbounds nuw i8, ptr %59, i64 108
  br label %154, !dbg !1009

154:                                              ; preds = %150, %154
  %155 = phi i64 [ 0, %150 ], [ %161, %154 ]
    #dbg_value(i64 %155, !787, !DIExpression(), !804)
  %156 = getelementptr inbounds nuw i32, ptr %151, i64 %155, !dbg !1011
  %157 = getelementptr inbounds nuw i32, ptr %152, i64 %155, !dbg !1013
  %158 = trunc nuw nsw i64 %155 to i32, !dbg !1014
  %159 = call i32 @Port_ModHudProject(i32 noundef %158, ptr noundef nonnull %2, ptr noundef nonnull %156, ptr noundef nonnull %157) #8, !dbg !1014
  %160 = getelementptr inbounds nuw i32, ptr %153, i64 %155, !dbg !1015
  store i32 %159, ptr %160, align 4, !dbg !1016
  %161 = add nuw nsw i64 %155, 1, !dbg !1017
    #dbg_value(i64 %161, !787, !DIExpression(), !804)
  %162 = icmp eq i64 %161, %23, !dbg !1018
  br i1 %162, label %163, label %154, !dbg !1019, !llvm.loop !1020

163:                                              ; preds = %154, %131, %70, %73, %77, %55, %65
  %164 = add nuw nsw i64 %56, 1, !dbg !1023
    #dbg_value(i64 %164, !786, !DIExpression(), !804)
  %165 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !818
  %166 = sext i32 %165 to i64, !dbg !1024
  %167 = icmp slt i64 %164, %166, !dbg !1024
  br i1 %167, label %55, label %168, !dbg !1025, !llvm.loop !1026

168:                                              ; preds = %163, %19
    #dbg_assign(i1 poison, !230, !DIExpression(), !802, ptr %1, !DIExpression(), !1029)
    #dbg_value(ptr @PortPanels_GameTick.st, !205, !DIExpression(), !1031)
  %169 = call i32 @Port_StoryActive() #8, !dbg !1032
  %170 = icmp eq i32 %169, 0, !dbg !1035
  br i1 %170, label %171, label %332, !dbg !1036

171:                                              ; preds = %168
  %172 = call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 1) #8, !dbg !1037
  %173 = icmp eq i32 %172, 0, !dbg !1039
  br i1 %173, label %332, label %174, !dbg !1040

174:                                              ; preds = %171
  %175 = call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 1) #8, !dbg !1041
  %176 = icmp eq i32 %175, 0, !dbg !1042
  br i1 %176, label %332, label %177, !dbg !1043

177:                                              ; preds = %174
  %178 = call i32 @Port_NetActive() #8, !dbg !1044
  %179 = icmp eq i32 %178, 0, !dbg !1045
  br i1 %179, label %180, label %332, !dbg !1046

180:                                              ; preds = %177
  %181 = call i32 @BattleReplay_IsActive() #8, !dbg !1047
  %182 = icmp eq i32 %181, 0, !dbg !1048
  br i1 %182, label %183, label %332, !dbg !1049

183:                                              ; preds = %180
  %184 = load i1, ptr @read_revive_rings.made, align 4, !dbg !1050
  br i1 %184, label %198, label %185, !dbg !1051

185:                                              ; preds = %183, %185
  %186 = phi i64 [ %195, %185 ], [ 0, %183 ]
    #dbg_value(i64 %186, !207, !DIExpression(), !1031)
  %187 = trunc nuw nsw i64 %186 to i32, !dbg !1052
  %188 = uitofp nneg i32 %187 to float, !dbg !1052
  %189 = fmul float %188, 0x401921FB40000000, !dbg !1053
  %190 = fdiv float %189, 2.400000e+01, !dbg !1054
    #dbg_value(float %190, !214, !DIExpression(), !1055)
  %191 = call float @Port_cosf(float noundef %190) #8, !dbg !1056
  %192 = getelementptr inbounds nuw [2 x float], ptr @read_revive_rings.circle, i64 %186, !dbg !1057
  store float %191, ptr %192, align 8, !dbg !1058
  %193 = call float @Port_sinf(float noundef %190) #8, !dbg !1059
  %194 = getelementptr inbounds nuw i8, ptr %192, i64 4, !dbg !1060
  store float %193, ptr %194, align 4, !dbg !1061
  %195 = add nuw nsw i64 %186, 1, !dbg !1062
    #dbg_value(i64 %195, !207, !DIExpression(), !1031)
  %196 = icmp eq i64 %195, 25, !dbg !1063
  br i1 %196, label %197, label %185, !dbg !1064, !llvm.loop !1065

197:                                              ; preds = %185
  store i1 true, ptr @read_revive_rings.made, align 4, !dbg !1068
  br label %198, !dbg !1069

198:                                              ; preds = %197, %183
  %199 = call i32 @Port_Setting(ptr noundef nonnull @.str.3, i32 noundef 80) #8, !dbg !1070
    #dbg_value(i32 poison, !209, !DIExpression(), !1031)
  %200 = call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 8) #8, !dbg !1071
    #dbg_value(i32 poison, !210, !DIExpression(), !1031)
  %201 = call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 100) #8, !dbg !1072
    #dbg_value(i32 %201, !211, !DIExpression(), !1031)
  %202 = call i32 @llvm.smax.i32(i32 %201, i32 10), !dbg !1073
    #dbg_value(i32 %202, !211, !DIExpression(), !1031)
  %203 = call i32 @llvm.umin.i32(i32 %202, i32 400), !dbg !1075
    #dbg_value(i32 %203, !211, !DIExpression(), !1031)
  %204 = call i32 @BtlChar_FrameMod(i32 noundef 30000) #8, !dbg !1077
  %205 = mul nsw i32 %203, %204, !dbg !1078
  %206 = sitofp i32 %205 to float, !dbg !1077
  %207 = fmul float %206, 0x3F35D86780000000, !dbg !1079
    #dbg_value(float %207, !212, !DIExpression(), !1031)
  %208 = fmul float %207, 0x401921FB40000000, !dbg !1080
  %209 = call float @Port_sinf(float noundef %208) #8, !dbg !1081
    #dbg_value(float poison, !213, !DIExpression(), !1031)
    #dbg_value(i32 0, !206, !DIExpression(), !1031)
  %210 = call i32 @BtlChar_GetCount() #8, !dbg !1082
  %211 = icmp sgt i32 %210, 0, !dbg !1083
  br i1 %211, label %212, label %332, !dbg !1084

212:                                              ; preds = %198
  %213 = fmul float %209, 5.000000e-01, !dbg !1085
  %214 = fadd float %213, 5.000000e-01, !dbg !1086
    #dbg_value(float %214, !213, !DIExpression(), !1031)
  %215 = call i32 @llvm.smax.i32(i32 %200, i32 0), !dbg !1087
    #dbg_value(i32 %215, !210, !DIExpression(), !1031)
  %216 = call i32 @llvm.umin.i32(i32 %215, i32 40), !dbg !1089
    #dbg_value(i32 %216, !210, !DIExpression(), !1031)
  %217 = call i32 @llvm.smax.i32(i32 %199, i32 5), !dbg !1091
    #dbg_value(i32 %217, !209, !DIExpression(), !1031)
  %218 = call i32 @llvm.umin.i32(i32 %217, i32 400), !dbg !1093
    #dbg_value(i32 %218, !209, !DIExpression(), !1031)
  %219 = uitofp nneg i32 %218 to float
  %220 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %221 = uitofp nneg i32 %216 to float
  %222 = fmul float %214, %221
  %223 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %224 = getelementptr inbounds nuw i8, ptr %1, i64 12
  br label %225, !dbg !1084

225:                                              ; preds = %325, %212
  %226 = phi i64 [ 0, %212 ], [ %326, %325 ]
    #dbg_value(i64 %226, !206, !DIExpression(), !1031)
  %227 = trunc nuw nsw i64 %226 to i32, !dbg !1095
  %228 = call ptr addrspace(271) @BtlChar_Get(i32 noundef %227) #8, !dbg !1095
  %229 = addrspacecast ptr addrspace(271) %228 to ptr, !dbg !1096
    #dbg_value(ptr %229, !220, !DIExpression(), !1097)
  %230 = icmp eq ptr %229, null, !dbg !1098
  br i1 %230, label %233, label %231, !dbg !1099

231:                                              ; preds = %225
  %232 = call ptr addrspace(271) @BtlMember_GetActive(ptr addrspace(271) noundef %228) #8, !dbg !1100
  br label %233, !dbg !1101

233:                                              ; preds = %231, %225
  %234 = phi ptr addrspace(271) [ %232, %231 ], [ null, %225 ], !dbg !1102
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !1103
    #dbg_value(ptr %235, !225, !DIExpression(), !1097)
  %236 = getelementptr inbounds nuw %struct.FpReviveRing, ptr @PortPanels_GameTick.st, i64 %226, !dbg !1104
    #dbg_value(ptr %236, !228, !DIExpression(), !1097)
  %237 = call i32 @Port_StoryNoRevive(i32 noundef %227) #8, !dbg !1105
  %238 = icmp eq i32 %237, 0, !dbg !1108
  br i1 %238, label %239, label %325, !dbg !1109

239:                                              ; preds = %233
  %240 = call i32 @Port_StorySceneParked(i32 noundef %227) #8, !dbg !1110
  %241 = icmp eq i32 %240, 0, !dbg !1111
  br i1 %241, label %242, label %325, !dbg !1112

242:                                              ; preds = %239
  %243 = call i32 @Port_FusionConsumedActor(i32 noundef %227) #8, !dbg !1113
  %244 = icmp eq i32 %243, 0, !dbg !1114
  br i1 %244, label %245, label %325, !dbg !1115

245:                                              ; preds = %242
  %246 = call i32 @Port_TagTourActive() #8, !dbg !1116
  %247 = icmp eq i32 %246, 0, !dbg !1119
  br i1 %247, label %253, label %248, !dbg !1120

248:                                              ; preds = %245
  %249 = call i32 @BtlCtrl_TestFlag7(i32 noundef %227) #8, !dbg !1121
  %250 = icmp ne i32 %249, 0, !dbg !1122
  %251 = icmp eq ptr %235, null
  %252 = select i1 %250, i1 true, i1 %251, !dbg !1123
  br i1 %252, label %325, label %255, !dbg !1123

253:                                              ; preds = %245
  %254 = icmp eq ptr %235, null, !dbg !1124
  br i1 %254, label %325, label %255, !dbg !1126

255:                                              ; preds = %253, %248
    #dbg_value(ptr addrspace(271) %234, !365, !DIExpression(), !1127)
    #dbg_value(i32 8, !370, !DIExpression(), !1127)
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8, !dbg !1129
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !1130
  %258 = icmp eq i32 %257, 0, !dbg !1131
  br i1 %258, label %325, label %259, !dbg !1132

259:                                              ; preds = %255
    #dbg_value(ptr addrspace(271) %234, !365, !DIExpression(), !1133)
    #dbg_value(i32 64, !370, !DIExpression(), !1133)
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 64, !dbg !1135
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !1136
  %262 = icmp sgt i32 %261, 0, !dbg !1137
  br i1 %262, label %325, label %263, !dbg !1138

263:                                              ; preds = %259
    #dbg_value(ptr addrspace(271) %234, !365, !DIExpression(), !1139)
    #dbg_value(i32 68, !370, !DIExpression(), !1139)
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 68, !dbg !1141
  %265 = load i32, ptr addrspace(271) %264, align 4, !dbg !1142
  %266 = icmp slt i32 %265, 1, !dbg !1143
  br i1 %266, label %325, label %267, !dbg !1144

267:                                              ; preds = %263
  %268 = icmp samesign ugt i64 %226, 1, !dbg !1145
  br i1 %268, label %269, label %273, !dbg !1146

269:                                              ; preds = %267
  %270 = add nsw i32 %227, -2, !dbg !1147
  %271 = call i32 @Port_FightConsumed(i32 noundef %270) #8, !dbg !1147
  %272 = icmp eq i32 %271, 0, !dbg !1148
  br i1 %272, label %273, label %325, !dbg !1149

273:                                              ; preds = %269, %267
  %274 = call ptr @BtlChar_GetPos(ptr noundef %229) #8, !dbg !1150
    #dbg_value(ptr %274, !226, !DIExpression(), !1097)
  %275 = icmp eq ptr %274, null, !dbg !1151
  br i1 %275, label %325, label %276, !dbg !1153

276:                                              ; preds = %273
    #dbg_value(ptr addrspace(271) %228, !365, !DIExpression(), !1154)
    #dbg_value(i32 12, !370, !DIExpression(), !1154)
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 12, !dbg !1156
  %278 = load i32, ptr addrspace(271) %277, align 4, !dbg !1157
  %279 = call float @BtlCharApi_GetGroundY(i32 noundef %278) #8, !dbg !1158
    #dbg_value(float %279, !227, !DIExpression(), !1097)
  %280 = call float @llvm.fabs.f32(float %279), !dbg !1159
  %281 = fcmp ugt float %280, 1.000000e+06, !dbg !1159
  br i1 %281, label %325, label %282, !dbg !1159

282:                                              ; preds = %276
  store i32 1, ptr %236, align 4, !dbg !1161
  %283 = call i32 @Port_Team(i32 noundef %227) #8, !dbg !1162
  %284 = getelementptr inbounds nuw i8, ptr %236, i64 4, !dbg !1163
  store i32 %283, ptr %284, align 4, !dbg !1164
    #dbg_value(i32 0, !207, !DIExpression(), !1031)
  %285 = fadd float %279, -1.000000e+00
  %286 = fsub float %285, %222
  %287 = getelementptr inbounds nuw i8, ptr %274, i64 8
  %288 = getelementptr inbounds nuw i8, ptr %236, i64 408
  %289 = getelementptr inbounds nuw i8, ptr %236, i64 808
  %290 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %291 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !1165
  br label %292, !dbg !1168

292:                                              ; preds = %321, %282
  %293 = phi i32 [ %291, %282 ], [ %322, %321 ], !dbg !1165
  %294 = phi i64 [ 0, %282 ], [ %323, %321 ]
    #dbg_value(i64 %294, !207, !DIExpression(), !1031)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !1169
  %295 = load float, ptr %274, align 4, !dbg !1170
  %296 = getelementptr inbounds nuw [2 x float], ptr @read_revive_rings.circle, i64 %294, !dbg !1171
  %297 = load float, ptr %296, align 8, !dbg !1171
  %298 = fmul float %297, %219, !dbg !1172
  %299 = fadd float %295, %298, !dbg !1173
  store float %299, ptr %1, align 16, !dbg !1174, !DIAssignID !1175
    #dbg_assign(float %299, !230, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1175, ptr %1, !DIExpression(), !1029)
  store float %286, ptr %220, align 4, !dbg !1174, !DIAssignID !1176
    #dbg_assign(float %286, !230, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1176, ptr %220, !DIExpression(), !1029)
  %300 = load float, ptr %287, align 4, !dbg !1177
  %301 = getelementptr inbounds nuw i8, ptr %296, i64 4, !dbg !1178
  %302 = load float, ptr %301, align 4, !dbg !1178
  %303 = fmul float %302, %219, !dbg !1179
  %304 = fadd float %300, %303, !dbg !1180
  store float %304, ptr %223, align 8, !dbg !1174, !DIAssignID !1181
    #dbg_assign(float %304, !230, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1181, ptr %223, !DIExpression(), !1029)
  store float 1.000000e+00, ptr %224, align 4, !dbg !1174, !DIAssignID !1182
    #dbg_assign(float 1.000000e+00, !230, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1182, ptr %224, !DIExpression(), !1029)
    #dbg_value(i32 0, !208, !DIExpression(), !1031)
  %305 = icmp sgt i32 %293, 0, !dbg !1183
  br i1 %305, label %306, label %321, !dbg !1184

306:                                              ; preds = %292
  %307 = getelementptr inbounds nuw i32, ptr %288, i64 %294, !dbg !1184
  %308 = getelementptr inbounds nuw i32, ptr %289, i64 %294, !dbg !1184
  %309 = getelementptr inbounds nuw i32, ptr %290, i64 %294, !dbg !1184
  br label %310, !dbg !1184

310:                                              ; preds = %310, %306
  %311 = phi i64 [ 0, %306 ], [ %317, %310 ]
    #dbg_value(i64 %311, !208, !DIExpression(), !1031)
  %312 = getelementptr inbounds nuw [25 x i32], ptr %307, i64 %311, !dbg !1185
  %313 = getelementptr inbounds nuw [25 x i32], ptr %308, i64 %311, !dbg !1186
  %314 = trunc nuw nsw i64 %311 to i32, !dbg !1187
  %315 = call i32 @Port_ModHudProject(i32 noundef %314, ptr noundef nonnull %1, ptr noundef nonnull %312, ptr noundef nonnull %313) #8, !dbg !1187
  %316 = getelementptr inbounds nuw [25 x i32], ptr %309, i64 %311, !dbg !1188
  store i32 %315, ptr %316, align 4, !dbg !1189
  %317 = add nuw nsw i64 %311, 1, !dbg !1190
    #dbg_value(i64 %317, !208, !DIExpression(), !1031)
  %318 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !1165
  %319 = sext i32 %318 to i64, !dbg !1191
  %320 = icmp slt i64 %317, %319, !dbg !1191
  br i1 %320, label %310, label %321, !dbg !1192, !llvm.loop !1193

321:                                              ; preds = %310, %292
  %322 = phi i32 [ %293, %292 ], [ %318, %310 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !1196
  %323 = add nuw nsw i64 %294, 1, !dbg !1197
    #dbg_value(i64 %323, !207, !DIExpression(), !1031)
  %324 = icmp eq i64 %323, 25, !dbg !1198
  br i1 %324, label %325, label %292, !dbg !1199, !llvm.loop !1200

325:                                              ; preds = %321, %276, %273, %269, %263, %259, %255, %253, %248, %242, %239, %233
  %326 = add nuw nsw i64 %226, 1, !dbg !1203
    #dbg_value(i64 %326, !206, !DIExpression(), !1031)
  %327 = call i32 @BtlChar_GetCount() #8, !dbg !1082
  %328 = sext i32 %327 to i64, !dbg !1204
  %329 = icmp slt i64 %326, %328, !dbg !1204
  %330 = icmp samesign ult i64 %226, 15, !dbg !1205
  %331 = select i1 %329, i1 %330, i1 false, !dbg !1205
  br i1 %331, label %225, label %332, !dbg !1206, !llvm.loop !1207

332:                                              ; preds = %325, %168, %171, %174, %177, %180, %198
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1210
  ret void, !dbg !1211
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @read_fusion_partners() unnamed_addr #1 !dbg !1212 {
  %1 = alloca i32, align 4, !DIAssignID !1229
    #dbg_assign(i1 poison, !1222, !DIExpression(), !1229, ptr %1, !DIExpression(), !1230)
  %2 = alloca i32, align 4, !DIAssignID !1231
    #dbg_assign(i1 poison, !1223, !DIExpression(), !1231, ptr %2, !DIExpression(), !1230)
  %3 = alloca i32, align 4, !DIAssignID !1232
    #dbg_assign(i1 poison, !1224, !DIExpression(), !1232, ptr %3, !DIExpression(), !1230)
  %4 = alloca %struct.FpPoint, align 16, !DIAssignID !1233
    #dbg_assign(i1 poison, !1228, !DIExpression(), !1233, ptr %4, !DIExpression(), !1230)
    #dbg_value(ptr @PortPanels_GameTick.st, !1214, !DIExpression(), !1234)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !1235
    #dbg_value(i32 %5, !1217, !DIExpression(), !1234)
    #dbg_value(i32 0, !1215, !DIExpression(), !1234)
  %6 = icmp sgt i32 %5, 0, !dbg !1236
  br i1 %6, label %7, label %115, !dbg !1237

7:                                                ; preds = %0, %112
  %8 = phi i32 [ %113, %112 ], [ 0, %0 ]
    #dbg_value(i32 %8, !1215, !DIExpression(), !1234)
  %9 = call ptr addrspace(271) @BtlChar_Get(i32 noundef %8) #8, !dbg !1238
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1239
    #dbg_value(ptr %10, !1218, !DIExpression(), !1230)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !1240
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1240
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1240
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1241
  %11 = icmp eq ptr %10, null, !dbg !1242
  br i1 %11, label %112, label %12, !dbg !1244

12:                                               ; preds = %7
  %13 = call i32 @Port_FusionPartnerInfo(ptr noundef nonnull %10, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !1245
  %14 = icmp eq i32 %13, 0, !dbg !1246
  br i1 %14, label %112, label %15, !dbg !1247

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !1248
  %17 = call ptr @BtlMember_Get(ptr noundef nonnull %10, i32 noundef %16) #8, !dbg !1249
    #dbg_value(ptr %17, !1226, !DIExpression(), !1230)
  %18 = icmp eq ptr %17, null, !dbg !1250
  br i1 %18, label %112, label %19, !dbg !1252

19:                                               ; preds = %15
  %20 = load i32, ptr %1, align 4, !dbg !1253
  %21 = icmp ult i32 %20, %5, !dbg !1254
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !1254
  %23 = select i1 %21, i32 %20, i32 %22, !dbg !1254
    #dbg_value(i32 %23, !1225, !DIExpression(), !1230)
  %24 = icmp sgt i32 %23, 15, !dbg !1255
  br i1 %24, label %112, label %25, !dbg !1257

25:                                               ; preds = %19
  %26 = icmp sgt i32 %20, -1, !dbg !1258
  %27 = sext i32 %23 to i64, !dbg !1259
  %28 = getelementptr inbounds %struct.FpActor, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22252), i64 %27, !dbg !1260
    #dbg_value(ptr %28, !1227, !DIExpression(), !1230)
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 40, !dbg !1261
  %30 = load i32, ptr %29, align 4, !dbg !1261
  %31 = icmp eq i32 %30, 0, !dbg !1263
  %32 = and i1 %26, %31, !dbg !1264
  br i1 %32, label %33, label %49, !dbg !1264

33:                                               ; preds = %25
  %34 = zext nneg i32 %20 to i64, !dbg !1265
  %35 = getelementptr inbounds nuw %struct.FpActor, ptr @sHudLastAlive, i64 %34, !dbg !1265
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 44, !dbg !1266
  %37 = load i32, ptr %36, align 4, !dbg !1266
  %38 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1267
    #dbg_value(ptr addrspace(271) %38, !365, !DIExpression(), !1268)
    #dbg_value(i32 0, !370, !DIExpression(), !1268)
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1270
  %40 = icmp eq i32 %37, %39, !dbg !1271
  br i1 %40, label %41, label %52, !dbg !1272

41:                                               ; preds = %33
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 48, !dbg !1273
  %43 = load i32, ptr %42, align 4, !dbg !1273
    #dbg_value(ptr addrspace(271) %38, !365, !DIExpression(), !1274)
    #dbg_value(i32 4, !370, !DIExpression(), !1274)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !1276
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1277
  %46 = icmp eq i32 %43, %45, !dbg !1278
  br i1 %46, label %47, label %52, !dbg !1279

47:                                               ; preds = %41
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(252) %28, ptr noundef nonnull align 4 dereferenceable(252) %35, i64 252, i1 false), !dbg !1280
  %48 = load i32, ptr %29, align 4, !dbg !1281
  br label %49, !dbg !1283

49:                                               ; preds = %47, %25
  %50 = phi i32 [ %30, %25 ], [ %48, %47 ], !dbg !1281
  %51 = icmp eq i32 %50, 0, !dbg !1284
  br i1 %51, label %52, label %88, !dbg !1285

52:                                               ; preds = %41, %33, %49
  %53 = call ptr @memset(ptr noundef nonnull %28, i32 noundef 0, i64 noundef 252) #8, !dbg !1286
  store i32 1, ptr %29, align 4, !dbg !1288
  %54 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1289
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1290)
    #dbg_value(i32 0, !370, !DIExpression(), !1290)
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1292
  %56 = getelementptr inbounds nuw i8, ptr %28, i64 44, !dbg !1293
  store i32 %55, ptr %56, align 4, !dbg !1294
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1295)
    #dbg_value(i32 4, !370, !DIExpression(), !1295)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !1297
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1298
  %59 = getelementptr inbounds nuw i8, ptr %28, i64 48, !dbg !1299
  store i32 %58, ptr %59, align 4, !dbg !1300
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1301)
    #dbg_value(i32 64, !370, !DIExpression(), !1301)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 64, !dbg !1303
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1304
  %62 = getelementptr inbounds nuw i8, ptr %28, i64 52, !dbg !1305
  store i32 %61, ptr %62, align 4, !dbg !1306
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1307)
    #dbg_value(i32 68, !370, !DIExpression(), !1307)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 68, !dbg !1309
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1310
  %65 = getelementptr inbounds nuw i8, ptr %28, i64 56, !dbg !1311
  store i32 %64, ptr %65, align 4, !dbg !1312
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1313)
    #dbg_value(i32 76, !370, !DIExpression(), !1313)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 76, !dbg !1315
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1316
  %68 = getelementptr inbounds nuw i8, ptr %28, i64 60, !dbg !1317
  store i32 %67, ptr %68, align 4, !dbg !1318
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1319)
    #dbg_value(i32 80, !370, !DIExpression(), !1319)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 80, !dbg !1321
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1322
  %71 = getelementptr inbounds nuw i8, ptr %28, i64 64, !dbg !1323
  store i32 %70, ptr %71, align 4, !dbg !1324
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1325)
    #dbg_value(i32 84, !370, !DIExpression(), !1325)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 84, !dbg !1327
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1328
  %74 = getelementptr inbounds nuw i8, ptr %28, i64 68, !dbg !1329
  store i32 %73, ptr %74, align 4, !dbg !1330
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1331)
    #dbg_value(i32 88, !370, !DIExpression(), !1331)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 88, !dbg !1333
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1334
  %77 = getelementptr inbounds nuw i8, ptr %28, i64 72, !dbg !1335
  store i32 %76, ptr %77, align 4, !dbg !1336
    #dbg_value(ptr addrspace(271) %54, !365, !DIExpression(), !1337)
    #dbg_value(i32 92, !370, !DIExpression(), !1337)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 92, !dbg !1339
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1340
  %80 = getelementptr inbounds nuw i8, ptr %28, i64 76, !dbg !1341
  store i32 %79, ptr %80, align 4, !dbg !1342
  %81 = call i32 @Port_Team(i32 noundef %8) #8, !dbg !1343
  %82 = getelementptr inbounds nuw i8, ptr %28, i64 88, !dbg !1344
  store i32 %81, ptr %82, align 4, !dbg !1345
  %83 = getelementptr inbounds nuw i8, ptr %28, i64 100, !dbg !1346
  store i32 -1, ptr %83, align 4, !dbg !1347
  %84 = getelementptr inbounds nuw i8, ptr %28, i64 96, !dbg !1348
  store i32 -1, ptr %84, align 4, !dbg !1349
  %85 = getelementptr inbounds nuw i8, ptr %28, i64 156, !dbg !1350
  %86 = load i32, ptr %56, align 4, !dbg !1351
  %87 = call ptr @Port_CharaName(i32 noundef %86) #8, !dbg !1352
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %85, i64 poison, ptr poison, ptr noundef %87) #9, !dbg !1353
  br label %88, !dbg !1354

88:                                               ; preds = %52, %49
  %89 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !1355
  %90 = icmp eq i32 %23, %89, !dbg !1357
  br i1 %90, label %91, label %93, !dbg !1358

91:                                               ; preds = %88
  %92 = add nsw i32 %23, 1, !dbg !1359
  store i32 %92, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22244), align 4, !dbg !1360
  br label %93, !dbg !1361

93:                                               ; preds = %91, %88
  %94 = load i32, ptr %2, align 4, !dbg !1362
  call void @BtlCharApi_GetNodePos(i32 noundef %94, i32 noundef 48, ptr noundef nonnull %4) #8, !dbg !1363
    #dbg_value(i32 0, !1216, !DIExpression(), !1234)
  %95 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !1364
  %96 = icmp sgt i32 %95, 0, !dbg !1367
  br i1 %96, label %97, label %112, !dbg !1368

97:                                               ; preds = %93
  %98 = getelementptr inbounds nuw i8, ptr %28, i64 124
  %99 = getelementptr inbounds nuw i8, ptr %28, i64 140
  %100 = getelementptr inbounds nuw i8, ptr %28, i64 108
  br label %101, !dbg !1368

101:                                              ; preds = %97, %101
  %102 = phi i64 [ 0, %97 ], [ %108, %101 ]
    #dbg_value(i64 %102, !1216, !DIExpression(), !1234)
  %103 = getelementptr inbounds nuw i32, ptr %98, i64 %102, !dbg !1369
  %104 = getelementptr inbounds nuw i32, ptr %99, i64 %102, !dbg !1370
  %105 = trunc nuw nsw i64 %102 to i32, !dbg !1371
  %106 = call i32 @Port_ModHudProject(i32 noundef %105, ptr noundef nonnull %4, ptr noundef nonnull %103, ptr noundef nonnull %104) #8, !dbg !1371
  %107 = getelementptr inbounds nuw i32, ptr %100, i64 %102, !dbg !1372
  store i32 %106, ptr %107, align 4, !dbg !1373
  %108 = add nuw nsw i64 %102, 1, !dbg !1374
    #dbg_value(i64 %108, !1216, !DIExpression(), !1234)
  %109 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PortPanels_GameTick.st, i64 22248), align 4, !dbg !1364
  %110 = sext i32 %109 to i64, !dbg !1375
  %111 = icmp slt i64 %108, %110, !dbg !1375
  br i1 %111, label %101, label %112, !dbg !1376, !llvm.loop !1377

112:                                              ; preds = %101, %93, %19, %15, %7, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1380
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1380
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1380
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !1380
  %113 = add nuw nsw i32 %8, 1, !dbg !1381
    #dbg_value(i32 %113, !1215, !DIExpression(), !1234)
  %114 = icmp eq i32 %113, %5, !dbg !1382
  br i1 %114, label %115, label %7, !dbg !1383, !llvm.loop !1384

115:                                              ; preds = %112, %0
  ret void, !dbg !1387
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !1388 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PortPanels_Read(ptr noundef %0) local_unnamed_addr #1 !dbg !1395 {
    #dbg_value(ptr %0, !1399, !DIExpression(), !1403)
  %2 = load atomic i32, ptr @sSceneVisible acquire, align 4, !dbg !1404
  %3 = icmp eq i32 %2, 0, !dbg !1406
  br i1 %3, label %4, label %6, !dbg !1407

4:                                                ; preds = %1
  %5 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i64 noundef 31044) #8, !dbg !1408
  br label %20, !dbg !1410

6:                                                ; preds = %1
  %7 = load i1, ptr @sWritten, align 4, !dbg !1411
  br i1 %7, label %8, label %20, !dbg !1413

8:                                                ; preds = %6, %17
  %9 = phi i32 [ %18, %17 ], [ 0, %6 ]
    #dbg_value(i32 %9, !1402, !DIExpression(), !1403)
  %10 = load atomic volatile i32, ptr @sSeq acquire, align 4, !dbg !1414
    #dbg_value(i32 %10, !1400, !DIExpression(), !1403)
  %11 = and i32 %10, 1, !dbg !1418
  %12 = icmp eq i32 %11, 0, !dbg !1420
  br i1 %12, label %13, label %17, !dbg !1421

13:                                               ; preds = %8
  %14 = tail call ptr @memcpy(ptr noundef %0, ptr noundef nonnull @sState, i64 noundef 31044) #8, !dbg !1422
  fence acquire, !dbg !1423
  %15 = load atomic volatile i32, ptr @sSeq acquire, align 4, !dbg !1424
    #dbg_value(i32 %15, !1401, !DIExpression(), !1403)
  %16 = icmp eq i32 %10, %15, !dbg !1425
  br i1 %16, label %20, label %17, !dbg !1427

17:                                               ; preds = %13, %8
  %18 = add nuw nsw i32 %9, 1, !dbg !1428
    #dbg_value(i32 %18, !1402, !DIExpression(), !1403)
  %19 = icmp eq i32 %18, 64, !dbg !1429
  br i1 %19, label %20, label %8, !dbg !1430, !llvm.loop !1431

20:                                               ; preds = %13, %17, %6, %4
  %21 = phi i32 [ 1, %4 ], [ 0, %6 ], [ 0, %17 ], [ 1, %13 ], !dbg !1403
  ret i32 %21, !dbg !1434
}

; Function Attrs: noimplicitfloat
declare !dbg !1435 dso_local ptr addrspace(271) @BtlChar_FindBySide(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1438 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1441 dso_local i32 @BtlChar_TestFlag(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1444 dso_local i32 @Port_Beta8PortraitFileId(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local i32 @Port_FilePath(i32 noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1454 dso_local i32 @Port_ModHudViewCount() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local i32 @Port_QuadMode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1457 dso_local i32 @Port_HudPartFighter(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1458 dso_local i32 @Port_CamTarget(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local i32 @Port_TakeoverHud(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1460 dso_local i32 @Port_StoryActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1461 dso_local ptr addrspace(271) @BtlChar_Get(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local i32 @Port_Team(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1463 dso_local i32 @Port_FightConsumed(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1464 dso_local ptr addrspace(271) @BtlMember_GetActive(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local i32 @Port_TargetHuman(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1468 dso_local i32 @Port_FusionClockSeconds(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1469 dso_local i32 @Port_FusionControlPads(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1472 dso_local i32 @Port_FusionControlSeconds(i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 %1, ptr nonnull readnone captures(none) %2, ...) unnamed_addr #4 !dbg !1473 {
  %4 = alloca ptr, align 8, !DIAssignID !1484
    #dbg_assign(i1 poison, !1482, !DIExpression(), !1484, ptr %4, !DIExpression(), !1485)
    #dbg_value(ptr %0, !1478, !DIExpression(), !1485)
    #dbg_value(i64 96, !1479, !DIExpression(), !1485)
    #dbg_value(ptr @.str, !1480, !DIExpression(), !1485)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1486
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !1487
  %5 = load ptr, ptr %4, align 8, !dbg !1488
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef 96, ptr noundef nonnull @.str, ptr noundef %5) #8, !dbg !1489
    #dbg_value(i32 %6, !1481, !DIExpression(), !1485)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !1490
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1491
  ret void, !dbg !1492
}

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local ptr @Port_CharaName(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1496 dso_local void @Port_ReviveHud(i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1499 dso_local void @Port_AssistHud(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1502 dso_local i32 @Port_FusionReadyMask(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local i32 @Port_FusionConsentHud(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local i32 @Port_FusionClockProgress(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1507 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1511 dso_local i32 @Port_ModHudProject(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #6

; Function Attrs: noimplicitfloat
declare !dbg !1514 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #6

; Function Attrs: noimplicitfloat
declare !dbg !1522 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1525 dso_local i32 @Port_NetActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1526 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1527 dso_local float @Port_cosf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1531 dso_local float @Port_sinf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1532 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1533 dso_local i32 @Port_StoryNoRevive(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1534 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1535 dso_local i32 @Port_FusionConsumedActor(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1536 dso_local i32 @Port_TagTourActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1537 dso_local i32 @BtlCtrl_TestFlag7(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1538 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1541 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1544 dso_local i32 @Port_FusionPartnerInfo(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1547 dso_local ptr @BtlMember_Get(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1550 dso_local i32 @Port_DefuseLight(ptr addrspace(271) noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local i32 @Port_DefuseCrack(ptr addrspace(271) noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #7

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!272, !273, !274, !275, !276, !277, !278}
!llvm.ident = !{!279}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sSceneVisible", scope: !2, file: !20, line: 29, type: !10, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/fight_panels.c", directory: "/src")
!4 = !{!5, !9, !11, !13, !8, !14, !15}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !7, line: 36, baseType: !8)
!7 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!8 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!14 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!15 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!16 = !{!17, !0, !176, !178, !181, !183, !187, !189, !193, !198, !243, !245, !250, !255, !260, !265}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "st", scope: !19, file: !20, line: 242, type: !42, isLocal: true, isDefinition: true)
!19 = distinct !DISubprogram(name: "PortPanels_GameTick", scope: !20, file: !20, line: 241, type: !21, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !23, keyInstructions: true)
!20 = !DIFile(filename: "port/src/fight_panels.c", directory: "/src")
!21 = !DISubroutineType(types: !22)
!22 = !{null}
!23 = !{!24, !37}
!24 = !DILocalVariable(name: "h", scope: !19, file: !20, line: 243, type: !25)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpHud", file: !20, line: 41, baseType: !27)
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !20, line: 38, size: 416, elements: !28)
!28 = !{!29, !34}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !27, file: !20, line: 39, baseType: !30, size: 384)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 384, elements: !32)
!31 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!32 = !{!33}
!33 = !DISubrange(count: 48)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !27, file: !20, line: 40, baseType: !35, size: 32, offset: 384)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !7, line: 40, baseType: !36)
!36 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!37 = !DILocalVariable(name: "work", scope: !38, file: !20, line: 255, type: !5)
!38 = distinct !DILexicalBlock(scope: !39, file: !20, line: 255, column: 22)
!39 = distinct !DILexicalBlock(scope: !40, file: !20, line: 255, column: 12)
!40 = distinct !DILexicalBlock(scope: !41, file: !20, line: 249, column: 96)
!41 = distinct !DILexicalBlock(scope: !19, file: !20, line: 249, column: 9)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpState", file: !43, line: 57, baseType: !44)
!43 = !DIFile(filename: "port/src/gs/fight_panels.h", directory: "/src")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpState", file: !43, line: 50, size: 248352, elements: !45)
!45 = !{!46, !62, !63, !64, !100, !101, !102, !103, !144, !156}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "reviveRing", scope: !44, file: !43, line: 51, baseType: !47, size: 154624)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 154624, elements: !60)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpReviveRing", file: !43, line: 43, baseType: !49)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpReviveRing", file: !43, line: 43, size: 9664, elements: !50)
!50 = !{!51, !52, !53, !58, !59}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !49, file: !43, line: 43, baseType: !10, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !49, file: !43, line: 43, baseType: !10, size: 32, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !49, file: !43, line: 43, baseType: !54, size: 3200, offset: 64)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 3200, elements: !55)
!55 = !{!56, !57}
!56 = !DISubrange(count: 4)
!57 = !DISubrange(count: 25)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !49, file: !43, line: 43, baseType: !54, size: 3200, offset: 3264)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !49, file: !43, line: 43, baseType: !54, size: 3200, offset: 6464)
!60 = !{!61}
!61 = !DISubrange(count: 16)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "battle", scope: !44, file: !43, line: 52, baseType: !10, size: 32, offset: 154624)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "gauges", scope: !44, file: !43, line: 53, baseType: !10, size: 32, offset: 154656)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !44, file: !43, line: 54, baseType: !65, size: 23232, offset: 154688)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 23232, elements: !98)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpSide", file: !43, line: 31, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpSide", file: !43, line: 20, size: 11616, elements: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "found", scope: !67, file: !43, line: 21, baseType: !10, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !67, file: !43, line: 22, baseType: !10, size: 32, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !67, file: !43, line: 23, baseType: !10, size: 32, offset: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !67, file: !43, line: 24, baseType: !10, size: 32, offset: 96)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !67, file: !43, line: 25, baseType: !10, size: 32, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !67, file: !43, line: 25, baseType: !10, size: 32, offset: 160)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !67, file: !43, line: 26, baseType: !10, size: 32, offset: 192)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !67, file: !43, line: 26, baseType: !10, size: 32, offset: 224)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !67, file: !43, line: 27, baseType: !10, size: 32, offset: 256)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "poweredUp", scope: !67, file: !43, line: 28, baseType: !10, size: 32, offset: 288)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "comboHits", scope: !67, file: !43, line: 29, baseType: !10, size: 32, offset: 320)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "comboDamage", scope: !67, file: !43, line: 29, baseType: !10, size: 32, offset: 352)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "comboTimer", scope: !67, file: !43, line: 29, baseType: !10, size: 32, offset: 384)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !67, file: !43, line: 30, baseType: !83, size: 11200, offset: 416)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 11200, elements: !96)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpMember", file: !43, line: 18, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpMember", file: !43, line: 12, size: 2240, elements: !86)
!86 = !{!87, !88, !89, !90, !91, !92}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !85, file: !43, line: 13, baseType: !10, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !85, file: !43, line: 14, baseType: !10, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !85, file: !43, line: 15, baseType: !10, size: 32, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !85, file: !43, line: 16, baseType: !10, size: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !85, file: !43, line: 16, baseType: !10, size: 32, offset: 128)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !85, file: !43, line: 17, baseType: !93, size: 2080, offset: 160)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 2080, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 260)
!96 = !{!97}
!97 = !DISubrange(count: 5)
!98 = !{!99}
!99 = !DISubrange(count: 2)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "paused", scope: !44, file: !43, line: 55, baseType: !10, size: 32, offset: 177920)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "actorCount", scope: !44, file: !43, line: 55, baseType: !10, size: 32, offset: 177952)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "viewCount", scope: !44, file: !43, line: 55, baseType: !10, size: 32, offset: 177984)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "actor", scope: !44, file: !43, line: 55, baseType: !104, size: 32256, offset: 178016)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 32256, elements: !60)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpActor", file: !43, line: 41, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpActor", file: !43, line: 35, size: 2016, elements: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !138, !139, !140}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "assistKind", scope: !106, file: !43, line: 36, baseType: !10, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "assistState", scope: !106, file: !43, line: 36, baseType: !10, size: 32, offset: 32)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "assistHelpers", scope: !106, file: !43, line: 36, baseType: !10, size: 32, offset: 64)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "fusionReadyMask", scope: !106, file: !43, line: 37, baseType: !10, size: 32, offset: 96)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "fusionAccept", scope: !106, file: !43, line: 37, baseType: !10, size: 32, offset: 128)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "fusionProgress", scope: !106, file: !43, line: 37, baseType: !10, size: 32, offset: 160)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "reviveTarget", scope: !106, file: !43, line: 38, baseType: !10, size: 32, offset: 192)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "reviveProgress", scope: !106, file: !43, line: 38, baseType: !10, size: 32, offset: 224)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "reviveRecovering", scope: !106, file: !43, line: 38, baseType: !10, size: 32, offset: 256)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "reviveInsufficient", scope: !106, file: !43, line: 38, baseType: !10, size: 32, offset: 288)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 320)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 352)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 384)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 416)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 448)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 480)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 512)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 544)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 576)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 608)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "poweredUp", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 640)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 672)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 704)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "fusionSeconds", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 736)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "fusionMove", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 768)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "fusionAttack", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 800)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "fusionSwap", scope: !106, file: !43, line: 39, baseType: !10, size: 32, offset: 832)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !106, file: !43, line: 40, baseType: !136, size: 128, offset: 864)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !137)
!137 = !{!56}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !106, file: !43, line: 40, baseType: !136, size: 128, offset: 992)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !106, file: !43, line: 40, baseType: !136, size: 128, offset: 1120)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !106, file: !43, line: 40, baseType: !141, size: 768, offset: 1248)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 768, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 96)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !44, file: !43, line: 55, baseType: !145, size: 896, offset: 210272)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !146, size: 896, elements: !137)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpView", file: !43, line: 42, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpView", file: !43, line: 42, size: 224, elements: !148)
!148 = !{!149, !150, !151, !152, !153, !154, !155}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !147, file: !43, line: 42, baseType: !10, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 64)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 96)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "me", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 128)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 160)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "takeover", scope: !147, file: !43, line: 42, baseType: !10, size: 32, offset: 192)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "defuse", scope: !44, file: !43, line: 56, baseType: !157, size: 37184, offset: 211168)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 37184, elements: !98)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpDefuseLight", file: !43, line: 49, baseType: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpDefuseLight", file: !43, line: 49, size: 18592, elements: !160)
!160 = !{!161, !162, !163}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !159, file: !43, line: 49, baseType: !10, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !159, file: !43, line: 49, baseType: !136, size: 128, offset: 32)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "seg", scope: !159, file: !43, line: 49, baseType: !164, size: 18432, offset: 160)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !165, size: 18432, elements: !175)
!165 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpCrackSeg", file: !43, line: 48, baseType: !166)
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpCrackSeg", file: !43, line: 48, size: 96, elements: !167)
!167 = !{!168, !169, !170, !171, !172, !173, !174}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !166, file: !43, line: 48, baseType: !15, size: 16)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !166, file: !43, line: 48, baseType: !15, size: 16, offset: 16)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !166, file: !43, line: 48, baseType: !15, size: 16, offset: 32)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !166, file: !43, line: 48, baseType: !15, size: 16, offset: 48)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !166, file: !43, line: 48, baseType: !14, size: 16, offset: 64)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !166, file: !43, line: 48, baseType: !8, size: 8, offset: 80)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !166, file: !43, line: 48, baseType: !8, size: 8, offset: 88)
!175 = !{!56, !33}
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(name: "sState", scope: !2, file: !20, line: 66, type: !42, isLocal: true, isDefinition: true)
!178 = !DIGlobalVariableExpression(var: !179, expr: !DIExpression())
!179 = distinct !DIGlobalVariable(name: "sSeq", scope: !2, file: !20, line: 67, type: !180, isLocal: true, isDefinition: true)
!180 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !36)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(name: "sWritten", scope: !2, file: !20, line: 68, type: !10, isLocal: true, isDefinition: true)
!183 = !DIGlobalVariableExpression(var: !184, expr: !DIExpression())
!184 = distinct !DIGlobalVariable(name: "sPathKey", scope: !2, file: !20, line: 71, type: !185, isLocal: true, isDefinition: true)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320, elements: !186)
!186 = !{!99, !97}
!187 = !DIGlobalVariableExpression(var: !188, expr: !DIExpression())
!188 = distinct !DIGlobalVariable(name: "sHudLastAlive", scope: !2, file: !20, line: 153, type: !104, isLocal: true, isDefinition: true)
!189 = !DIGlobalVariableExpression(var: !190, expr: !DIExpression())
!190 = distinct !DIGlobalVariable(name: "sPath", scope: !2, file: !20, line: 72, type: !191, isLocal: true, isDefinition: true)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 20800, elements: !192)
!192 = !{!99, !97, !95}
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !20, line: 210, type: !195, isLocal: true, isDefinition: true)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 24, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 3)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(name: "circle", scope: !200, file: !20, line: 175, type: !241, isLocal: true, isDefinition: true)
!200 = distinct !DISubprogram(name: "read_revive_rings", scope: !20, file: !20, line: 172, type: !201, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !204, keyInstructions: true)
!201 = !DISubroutineType(types: !202)
!202 = !{null, !203}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!204 = !{!205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !220, !225, !226, !227, !228, !230}
!205 = !DILocalVariable(name: "st", arg: 1, scope: !200, file: !20, line: 172, type: !203)
!206 = !DILocalVariable(name: "i", scope: !200, file: !20, line: 175, type: !10)
!207 = !DILocalVariable(name: "j", scope: !200, file: !20, line: 175, type: !10)
!208 = !DILocalVariable(name: "q", scope: !200, file: !20, line: 175, type: !10)
!209 = !DILocalVariable(name: "radius", scope: !200, file: !20, line: 175, type: !10)
!210 = !DILocalVariable(name: "height", scope: !200, file: !20, line: 175, type: !10)
!211 = !DILocalVariable(name: "speed", scope: !200, file: !20, line: 175, type: !10)
!212 = !DILocalVariable(name: "phase", scope: !200, file: !20, line: 175, type: !12)
!213 = !DILocalVariable(name: "wave", scope: !200, file: !20, line: 175, type: !12)
!214 = !DILocalVariable(name: "angle", scope: !215, file: !20, line: 178, type: !12)
!215 = distinct !DILexicalBlock(scope: !216, file: !20, line: 178, column: 29)
!216 = distinct !DILexicalBlock(scope: !217, file: !20, line: 178, column: 12)
!217 = distinct !DILexicalBlock(scope: !218, file: !20, line: 178, column: 12)
!218 = distinct !DILexicalBlock(scope: !219, file: !20, line: 178, column: 11)
!219 = distinct !DILexicalBlock(scope: !200, file: !20, line: 178, column: 5)
!220 = !DILocalVariable(name: "c", scope: !221, file: !20, line: 184, type: !224)
!221 = distinct !DILexicalBlock(scope: !222, file: !20, line: 183, column: 41)
!222 = distinct !DILexicalBlock(scope: !223, file: !20, line: 183, column: 2)
!223 = distinct !DILexicalBlock(scope: !200, file: !20, line: 183, column: 2)
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!225 = !DILocalVariable(name: "m", scope: !221, file: !20, line: 184, type: !224)
!226 = !DILocalVariable(name: "p", scope: !221, file: !20, line: 184, type: !11)
!227 = !DILocalVariable(name: "y", scope: !221, file: !20, line: 184, type: !12)
!228 = !DILocalVariable(name: "ring", scope: !221, file: !20, line: 184, type: !229)
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!230 = !DILocalVariable(name: "point", scope: !231, file: !20, line: 190, type: !234)
!231 = distinct !DILexicalBlock(scope: !232, file: !20, line: 190, column: 20)
!232 = distinct !DILexicalBlock(scope: !233, file: !20, line: 190, column: 3)
!233 = distinct !DILexicalBlock(scope: !221, file: !20, line: 190, column: 3)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "FpPoint", file: !20, line: 145, baseType: !235)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FpPoint", file: !20, line: 145, size: 128, align: 128, elements: !236)
!236 = !{!237, !238, !239, !240}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !235, file: !20, line: 145, baseType: !12, size: 32)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !235, file: !20, line: 145, baseType: !12, size: 32, offset: 32)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !235, file: !20, line: 145, baseType: !12, size: 32, offset: 64)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !235, file: !20, line: 145, baseType: !12, size: 32, offset: 96)
!241 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 1600, elements: !242)
!242 = !{!57, !99}
!243 = !DIGlobalVariableExpression(var: !244, expr: !DIExpression())
!244 = distinct !DIGlobalVariable(name: "made", scope: !200, file: !20, line: 175, type: !10, isLocal: true, isDefinition: true)
!245 = !DIGlobalVariableExpression(var: !246, expr: !DIExpression())
!246 = distinct !DIGlobalVariable(scope: null, file: !20, line: 177, type: !247, isLocal: true, isDefinition: true)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 120, elements: !248)
!248 = !{!249}
!249 = !DISubrange(count: 15)
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(scope: null, file: !20, line: 177, type: !252, isLocal: true, isDefinition: true)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 136, elements: !253)
!253 = !{!254}
!254 = !DISubrange(count: 17)
!255 = !DIGlobalVariableExpression(var: !256, expr: !DIExpression())
!256 = distinct !DIGlobalVariable(scope: null, file: !20, line: 179, type: !257, isLocal: true, isDefinition: true)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 112, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 14)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(scope: null, file: !20, line: 180, type: !262, isLocal: true, isDefinition: true)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 192, elements: !263)
!263 = !{!264}
!264 = !DISubrange(count: 24)
!265 = !DIGlobalVariableExpression(var: !266, expr: !DIExpression())
!266 = distinct !DIGlobalVariable(scope: null, file: !20, line: 181, type: !267, isLocal: true, isDefinition: true)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 248, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 31)
!270 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!271 = !DIGlobalVariableExpression(var: !244, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!272 = !{i32 7, !"Dwarf Version", i32 4}
!273 = !{i32 2, !"Debug Info Version", i32 3}
!274 = !{i32 1, !"wchar_size", i32 2}
!275 = !{i32 8, !"PIC Level", i32 2}
!276 = !{i32 7, !"uwtable", i32 2}
!277 = !{i32 1, !"MaxTLSAlign", i32 65536}
!278 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!279 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!280 = distinct !DISubprogram(name: "PortPanels_SetSceneVisible", scope: !20, file: !20, line: 30, type: !281, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !283, keyInstructions: true)
!281 = !DISubroutineType(types: !282)
!282 = !{null, !10}
!283 = !{!284}
!284 = !DILocalVariable(name: "visible", arg: 1, scope: !280, file: !20, line: 30, type: !10)
!285 = !DILocation(line: 0, scope: !280)
!286 = !DILocation(line: 30, column: 87, scope: !280, atomGroup: 1, atomRank: 3)
!287 = !DILocation(line: 30, column: 87, scope: !280, atomGroup: 1, atomRank: 2)
!288 = !DILocation(line: 30, column: 48, scope: !280, atomGroup: 1, atomRank: 1)
!289 = !DILocation(line: 30, column: 95, scope: !280, atomGroup: 2, atomRank: 1)
!290 = distinct !DIAssignID()
!291 = !DILocalVariable(name: "grow", scope: !292, file: !20, line: 225, type: !10)
!292 = distinct !DISubprogram(name: "read_defuse_lights", scope: !20, file: !20, line: 223, type: !201, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !293, keyInstructions: true)
!293 = !{!294, !295, !296, !297, !298, !291, !299, !300, !304, !307, !312, !316, !318, !326}
!294 = !DILocalVariable(name: "st", arg: 1, scope: !292, file: !20, line: 223, type: !203)
!295 = !DILocalVariable(name: "i", scope: !292, file: !20, line: 225, type: !10)
!296 = !DILocalVariable(name: "q", scope: !292, file: !20, line: 225, type: !10)
!297 = !DILocalVariable(name: "k", scope: !292, file: !20, line: 225, type: !10)
!298 = !DILocalVariable(name: "n", scope: !292, file: !20, line: 225, type: !10)
!299 = !DILocalVariable(name: "white", scope: !292, file: !20, line: 225, type: !10)
!300 = !DILocalVariable(name: "buf", scope: !292, file: !20, line: 225, type: !301)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 9216, elements: !302)
!302 = !{!303}
!303 = !DISubrange(count: 288)
!304 = !DILocalVariable(name: "n", scope: !305, file: !20, line: 226, type: !10)
!305 = distinct !DILexicalBlock(scope: !306, file: !20, line: 226, column: 20)
!306 = distinct !DILexicalBlock(scope: !292, file: !20, line: 226, column: 5)
!307 = !DILocalVariable(name: "v", scope: !308, file: !20, line: 227, type: !311)
!308 = distinct !DILexicalBlock(scope: !309, file: !20, line: 227, column: 19)
!309 = distinct !DILexicalBlock(scope: !310, file: !20, line: 227, column: 3)
!310 = distinct !DILexicalBlock(scope: !305, file: !20, line: 227, column: 3)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64)
!312 = !DILocalVariable(name: "c", scope: !313, file: !20, line: 229, type: !5)
!313 = distinct !DILexicalBlock(scope: !314, file: !20, line: 228, column: 41)
!314 = distinct !DILexicalBlock(scope: !315, file: !20, line: 228, column: 2)
!315 = distinct !DILexicalBlock(scope: !292, file: !20, line: 228, column: 2)
!316 = !DILocalVariable(name: "l", scope: !313, file: !20, line: 229, type: !317)
!317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!318 = !DILocalVariable(name: "s", scope: !319, file: !20, line: 234, type: !325)
!319 = distinct !DILexicalBlock(scope: !320, file: !20, line: 234, column: 30)
!320 = distinct !DILexicalBlock(scope: !321, file: !20, line: 234, column: 4)
!321 = distinct !DILexicalBlock(scope: !322, file: !20, line: 234, column: 4)
!322 = distinct !DILexicalBlock(scope: !323, file: !20, line: 232, column: 36)
!323 = distinct !DILexicalBlock(scope: !324, file: !20, line: 232, column: 3)
!324 = distinct !DILexicalBlock(scope: !313, file: !20, line: 232, column: 3)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 64)
!326 = !DILocalVariable(name: "b", scope: !319, file: !20, line: 234, type: !327)
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!328 = !DILocation(line: 0, scope: !292, inlinedAt: !329)
!329 = distinct !DILocation(line: 256, column: 38, scope: !330)
!330 = distinct !DILexicalBlock(scope: !40, file: !20, line: 256, column: 13)
!331 = distinct !DIAssignID()
!332 = distinct !DIAssignID()
!333 = !DILocation(line: 245, column: 9, scope: !334)
!334 = distinct !DILexicalBlock(scope: !19, file: !20, line: 245, column: 9)
!335 = !DILocation(line: 245, column: 9, scope: !334, atomGroup: 1, atomRank: 2)
!336 = !DILocation(line: 245, column: 9, scope: !334, atomGroup: 1, atomRank: 1)
!337 = !DILocation(line: 248, column: 5, scope: !19)
!338 = !DILocation(line: 249, column: 9, scope: !41, atomGroup: 3, atomRank: 2)
!339 = !DILocation(line: 249, column: 9, scope: !41, atomGroup: 4, atomRank: 2)
!340 = !DILocation(line: 249, column: 43, scope: !41, atomGroup: 4, atomRank: 1)
!341 = !DILocation(line: 250, column: 9, scope: !40)
!342 = !DILocation(line: 251, column: 9, scope: !40)
!343 = !DILocation(line: 252, column: 32, scope: !40)
!344 = !DILocation(line: 252, column: 21, scope: !40, atomGroup: 8, atomRank: 2)
!345 = !DILocation(line: 252, column: 38, scope: !40, atomGroup: 8, atomRank: 1)
!346 = !DILocation(line: 252, column: 38, scope: !40, atomGroup: 7, atomRank: 2)
!347 = !DILocation(line: 252, column: 19, scope: !40, atomGroup: 7, atomRank: 1)
!348 = !DILocation(line: 253, column: 13, scope: !40, atomGroup: 9, atomRank: 2)
!349 = !DILocation(line: 0, scope: !19)
!350 = !DILocation(line: 254, column: 73, scope: !351, atomGroup: 11, atomRank: 1)
!351 = distinct !DILexicalBlock(scope: !40, file: !20, line: 254, column: 9)
!352 = !DILocation(line: 254, column: 99, scope: !351)
!353 = !DILocation(line: 254, column: 105, scope: !351)
!354 = !DILocation(line: 254, column: 113, scope: !351, atomGroup: 13, atomRank: 2)
!355 = !DILocation(line: 254, column: 118, scope: !351, atomGroup: 13, atomRank: 1)
!356 = !DILocation(line: 254, column: 122, scope: !351)
!357 = !DILocation(line: 254, column: 121, scope: !351)
!358 = !DILocation(line: 254, column: 118, scope: !351, atomGroup: 10, atomRank: 2)
!359 = !DILocation(line: 254, column: 61, scope: !351, atomGroup: 10, atomRank: 1)
!360 = !DILocation(line: 255, column: 12, scope: !39, atomGroup: 14, atomRank: 1)
!361 = !DILocation(line: 255, column: 77, scope: !38, atomGroup: 15, atomRank: 2)
!362 = !DILocation(line: 0, scope: !38)
!363 = !DILocation(line: 255, column: 104, scope: !38, atomGroup: 17, atomRank: 2)
!364 = !DILocation(line: 255, column: 108, scope: !38, atomGroup: 17, atomRank: 1)
!365 = !DILocalVariable(name: "p", arg: 1, scope: !366, file: !20, line: 74, type: !5)
!366 = distinct !DISubprogram(name: "rd", scope: !20, file: !20, line: 74, type: !367, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !369, keyInstructions: true)
!367 = !DISubroutineType(types: !368)
!368 = !{!10, !5, !10}
!369 = !{!365, !370}
!370 = !DILocalVariable(name: "off", arg: 2, scope: !366, file: !20, line: 74, type: !10)
!371 = !DILocation(line: 0, scope: !366, inlinedAt: !372)
!372 = distinct !DILocation(line: 255, column: 111, scope: !38)
!373 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !372)
!374 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !372, atomGroup: 1, atomRank: 2)
!375 = !DILocation(line: 255, column: 108, scope: !38, atomGroup: 16, atomRank: 2)
!376 = !DILocation(line: 255, column: 103, scope: !38, atomGroup: 16, atomRank: 1)
!377 = !DILocation(line: 0, scope: !366, inlinedAt: !378)
!378 = distinct !DILocation(line: 255, column: 148, scope: !379)
!379 = distinct !DILexicalBlock(scope: !38, file: !20, line: 255, column: 140)
!380 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !378, atomGroup: 1, atomRank: 2)
!381 = !DILocation(line: 255, column: 163, scope: !379)
!382 = !DILocation(line: 255, column: 163, scope: !379, atomGroup: 19, atomRank: 2)
!383 = !DILocation(line: 255, column: 145, scope: !379, atomGroup: 19, atomRank: 1)
!384 = !DILocation(line: 255, column: 103, scope: !38, atomGroup: 81, atomRank: 1)
!385 = !DILocation(line: 255, column: 145, scope: !379, atomGroup: 18, atomRank: 1)
!386 = !DILocation(line: 255, column: 197, scope: !379, atomGroup: 20, atomRank: 1)
!387 = !DILocation(line: 255, column: 188, scope: !379)
!388 = !DILocation(line: 255, column: 206, scope: !389)
!389 = distinct !DILexicalBlock(scope: !379, file: !20, line: 255, column: 205)
!390 = !DILocation(line: 255, column: 223, scope: !389)
!391 = !DILocation(line: 254, column: 61, scope: !351, atomGroup: 80, atomRank: 1)
!392 = !DILocation(line: 256, column: 16, scope: !330)
!393 = !DILocation(line: 256, column: 13, scope: !330, atomGroup: 21, atomRank: 2)
!394 = !DILocation(line: 256, column: 23, scope: !330, atomGroup: 21, atomRank: 1)
!395 = !DILocation(line: 225, column: 2, scope: !292, inlinedAt: !329)
!396 = !DILocation(line: 226, column: 10, scope: !306, inlinedAt: !329)
!397 = !DILocation(line: 226, column: 6, scope: !306, inlinedAt: !329, atomGroup: 2, atomRank: 2)
!398 = !DILocation(line: 226, column: 5, scope: !306, inlinedAt: !329, atomGroup: 2, atomRank: 1)
!399 = !DILocation(line: 226, column: 27, scope: !305, inlinedAt: !329, atomGroup: 3, atomRank: 2)
!400 = !DILocation(line: 0, scope: !305, inlinedAt: !329)
!401 = !DILocation(line: 226, column: 56, scope: !402, inlinedAt: !329, atomGroup: 4, atomRank: 1)
!402 = distinct !DILexicalBlock(scope: !305, file: !20, line: 226, column: 53)
!403 = !DILocation(line: 226, column: 79, scope: !305, inlinedAt: !329, atomGroup: 7, atomRank: 1)
!404 = !DILocation(line: 227, column: 12, scope: !309, inlinedAt: !329, atomGroup: 103, atomRank: 1)
!405 = !DILocation(line: 227, column: 3, scope: !310, inlinedAt: !329, atomGroup: 104, atomRank: 1)
!406 = !DILocation(line: 227, column: 12, scope: !309, inlinedAt: !329, atomGroup: 9, atomRank: 1)
!407 = !DILocation(line: 227, column: 31, scope: !308, inlinedAt: !329, atomGroup: 11, atomRank: 2)
!408 = !DILocation(line: 0, scope: !308, inlinedAt: !329)
!409 = !DILocation(line: 227, column: 48, scope: !308, inlinedAt: !329, atomGroup: 13, atomRank: 1)
!410 = !DILocation(line: 227, column: 47, scope: !308, inlinedAt: !329, atomGroup: 12, atomRank: 1)
!411 = !DILocation(line: 227, column: 73, scope: !308, inlinedAt: !329, atomGroup: 15, atomRank: 1)
!412 = !DILocation(line: 227, column: 70, scope: !308, inlinedAt: !329, atomGroup: 14, atomRank: 2)
!413 = !DILocation(line: 227, column: 68, scope: !308, inlinedAt: !329)
!414 = !DILocation(line: 227, column: 69, scope: !308, inlinedAt: !329, atomGroup: 14, atomRank: 1)
!415 = !DILocation(line: 227, column: 95, scope: !308, inlinedAt: !329, atomGroup: 17, atomRank: 1)
!416 = !DILocation(line: 227, column: 89, scope: !308, inlinedAt: !329)
!417 = !DILocation(line: 227, column: 90, scope: !308, inlinedAt: !329, atomGroup: 16, atomRank: 1)
!418 = !DILocation(line: 227, column: 121, scope: !308, inlinedAt: !329)
!419 = !DILocation(line: 227, column: 122, scope: !308, inlinedAt: !329, atomGroup: 19, atomRank: 1)
!420 = !DILocation(line: 227, column: 141, scope: !308, inlinedAt: !329, atomGroup: 20, atomRank: 2)
!421 = !DILocation(line: 227, column: 138, scope: !308, inlinedAt: !329)
!422 = !DILocation(line: 227, column: 140, scope: !308, inlinedAt: !329, atomGroup: 20, atomRank: 1)
!423 = !DILocation(line: 227, column: 174, scope: !308, inlinedAt: !329, atomGroup: 21, atomRank: 2)
!424 = !DILocation(line: 227, column: 167, scope: !308, inlinedAt: !329)
!425 = !DILocation(line: 227, column: 173, scope: !308, inlinedAt: !329, atomGroup: 21, atomRank: 1)
!426 = !DILocation(line: 227, column: 16, scope: !309, inlinedAt: !329, atomGroup: 22, atomRank: 2)
!427 = !DILocation(line: 227, column: 3, scope: !310, inlinedAt: !329, atomGroup: 10, atomRank: 1)
!428 = distinct !{!428, !429, !430}
!429 = !DILocation(line: 227, column: 3, scope: !310, inlinedAt: !329)
!430 = !DILocation(line: 227, column: 196, scope: !310, inlinedAt: !329)
!431 = !DILocation(line: 228, column: 12, scope: !314, inlinedAt: !329)
!432 = !DILocation(line: 228, column: 11, scope: !314, inlinedAt: !329, atomGroup: 109, atomRank: 2)
!433 = !DILocation(line: 228, column: 2, scope: !315, inlinedAt: !329, atomGroup: 110, atomRank: 1)
!434 = !DILocation(line: 229, column: 54, scope: !313, inlinedAt: !329, atomGroup: 27, atomRank: 2)
!435 = !DILocation(line: 0, scope: !313, inlinedAt: !329)
!436 = !DILocation(line: 230, column: 7, scope: !437, inlinedAt: !329, atomGroup: 28, atomRank: 2)
!437 = distinct !DILexicalBlock(scope: !313, file: !20, line: 230, column: 6)
!438 = !DILocation(line: 230, column: 10, scope: !437, inlinedAt: !329, atomGroup: 28, atomRank: 1)
!439 = !DILocation(line: 230, column: 17, scope: !437, inlinedAt: !329)
!440 = !DILocation(line: 230, column: 17, scope: !437, inlinedAt: !329, atomGroup: 30, atomRank: 2)
!441 = !DILocation(line: 230, column: 14, scope: !437, inlinedAt: !329, atomGroup: 30, atomRank: 1)
!442 = !DILocation(line: 231, column: 18, scope: !313, inlinedAt: !329, atomGroup: 33, atomRank: 2)
!443 = !DILocation(line: 231, column: 6, scope: !313, inlinedAt: !329)
!444 = !DILocation(line: 231, column: 6, scope: !313, inlinedAt: !329, atomGroup: 32, atomRank: 2)
!445 = !DILocation(line: 231, column: 31, scope: !313, inlinedAt: !329, atomGroup: 34, atomRank: 1)
!446 = !DILocation(line: 232, column: 17, scope: !323, inlinedAt: !329)
!447 = !DILocation(line: 232, column: 12, scope: !323, inlinedAt: !329, atomGroup: 107, atomRank: 2)
!448 = !DILocation(line: 232, column: 3, scope: !324, inlinedAt: !329, atomGroup: 108, atomRank: 1)
!449 = !DILocation(line: 233, column: 16, scope: !322, inlinedAt: !329, atomGroup: 38, atomRank: 2)
!450 = !DILocation(line: 233, column: 4, scope: !322, inlinedAt: !329)
!451 = !DILocation(line: 233, column: 15, scope: !322, inlinedAt: !329, atomGroup: 38, atomRank: 1)
!452 = !DILocation(line: 234, column: 13, scope: !320, inlinedAt: !329, atomGroup: 105, atomRank: 1)
!453 = !DILocation(line: 234, column: 4, scope: !321, inlinedAt: !329, atomGroup: 106, atomRank: 1)
!454 = !DILocation(line: 234, column: 46, scope: !319, inlinedAt: !329, atomGroup: 42, atomRank: 2)
!455 = !DILocation(line: 0, scope: !319, inlinedAt: !329)
!456 = !DILocation(line: 234, column: 69, scope: !319, inlinedAt: !329, atomGroup: 43, atomRank: 2)
!457 = !DILocation(line: 235, column: 23, scope: !319, inlinedAt: !329)
!458 = !DILocalVariable(name: "v", arg: 1, scope: !459, file: !20, line: 222, type: !10)
!459 = distinct !DISubprogram(name: "crack_clamp", scope: !20, file: !20, line: 222, type: !460, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !462, keyInstructions: true)
!460 = !DISubroutineType(types: !461)
!461 = !{!15, !10}
!462 = !{!458}
!463 = !DILocation(line: 0, scope: !459, inlinedAt: !464)
!464 = distinct !DILocation(line: 235, column: 11, scope: !319, inlinedAt: !329)
!465 = !DILocation(line: 222, column: 48, scope: !459, inlinedAt: !464, atomGroup: 2, atomRank: 1)
!466 = !DILocation(line: 222, column: 40, scope: !459, inlinedAt: !464, atomGroup: 1, atomRank: 2)
!467 = !DILocation(line: 235, column: 10, scope: !319, inlinedAt: !329, atomGroup: 44, atomRank: 1)
!468 = !DILocation(line: 235, column: 47, scope: !319, inlinedAt: !329)
!469 = !DILocation(line: 0, scope: !459, inlinedAt: !470)
!470 = distinct !DILocation(line: 235, column: 35, scope: !319, inlinedAt: !329)
!471 = !DILocation(line: 222, column: 48, scope: !459, inlinedAt: !470, atomGroup: 2, atomRank: 1)
!472 = !DILocation(line: 222, column: 40, scope: !459, inlinedAt: !470, atomGroup: 1, atomRank: 2)
!473 = !DILocation(line: 235, column: 32, scope: !319, inlinedAt: !329)
!474 = !DILocation(line: 235, column: 34, scope: !319, inlinedAt: !329, atomGroup: 45, atomRank: 1)
!475 = !DILocation(line: 235, column: 71, scope: !319, inlinedAt: !329)
!476 = !DILocation(line: 0, scope: !459, inlinedAt: !477)
!477 = distinct !DILocation(line: 235, column: 59, scope: !319, inlinedAt: !329)
!478 = !DILocation(line: 222, column: 48, scope: !459, inlinedAt: !477, atomGroup: 2, atomRank: 1)
!479 = !DILocation(line: 222, column: 40, scope: !459, inlinedAt: !477, atomGroup: 1, atomRank: 2)
!480 = !DILocation(line: 235, column: 56, scope: !319, inlinedAt: !329)
!481 = !DILocation(line: 235, column: 58, scope: !319, inlinedAt: !329, atomGroup: 46, atomRank: 1)
!482 = !DILocation(line: 235, column: 95, scope: !319, inlinedAt: !329)
!483 = !DILocation(line: 0, scope: !459, inlinedAt: !484)
!484 = distinct !DILocation(line: 235, column: 83, scope: !319, inlinedAt: !329)
!485 = !DILocation(line: 222, column: 48, scope: !459, inlinedAt: !484, atomGroup: 2, atomRank: 1)
!486 = !DILocation(line: 222, column: 40, scope: !459, inlinedAt: !484, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 235, column: 80, scope: !319, inlinedAt: !329)
!488 = !DILocation(line: 235, column: 82, scope: !319, inlinedAt: !329, atomGroup: 47, atomRank: 1)
!489 = !DILocation(line: 236, column: 30, scope: !319, inlinedAt: !329)
!490 = !DILocation(line: 236, column: 30, scope: !319, inlinedAt: !329, atomGroup: 49, atomRank: 1)
!491 = !DILocation(line: 236, column: 8, scope: !319, inlinedAt: !329)
!492 = !DILocation(line: 236, column: 13, scope: !319, inlinedAt: !329, atomGroup: 48, atomRank: 1)
!493 = !DILocation(line: 236, column: 84, scope: !319, inlinedAt: !329)
!494 = !DILocation(line: 236, column: 84, scope: !319, inlinedAt: !329, atomGroup: 52, atomRank: 1)
!495 = !DILocation(line: 236, column: 61, scope: !319, inlinedAt: !329)
!496 = !DILocation(line: 236, column: 66, scope: !319, inlinedAt: !329, atomGroup: 51, atomRank: 1)
!497 = !DILocation(line: 234, column: 27, scope: !320, inlinedAt: !329, atomGroup: 54, atomRank: 2)
!498 = !DILocation(line: 234, column: 13, scope: !320, inlinedAt: !329, atomGroup: 40, atomRank: 1)
!499 = !DILocation(line: 234, column: 4, scope: !321, inlinedAt: !329, atomGroup: 41, atomRank: 1)
!500 = distinct !{!500, !501, !502}
!501 = !DILocation(line: 234, column: 4, scope: !321, inlinedAt: !329)
!502 = !DILocation(line: 236, column: 114, scope: !321, inlinedAt: !329)
!503 = !DILocation(line: 232, column: 33, scope: !323, inlinedAt: !329, atomGroup: 56, atomRank: 2)
!504 = !DILocation(line: 232, column: 12, scope: !323, inlinedAt: !329, atomGroup: 36, atomRank: 2)
!505 = !DILocation(line: 232, column: 26, scope: !323, inlinedAt: !329, atomGroup: 36, atomRank: 1)
!506 = !DILocation(line: 232, column: 3, scope: !324, inlinedAt: !329, atomGroup: 37, atomRank: 1)
!507 = distinct !{!507, !508, !509}
!508 = !DILocation(line: 232, column: 3, scope: !324, inlinedAt: !329)
!509 = !DILocation(line: 237, column: 3, scope: !324, inlinedAt: !329)
!510 = !DILocation(line: 228, column: 38, scope: !314, inlinedAt: !329, atomGroup: 58, atomRank: 2)
!511 = !DILocation(line: 228, column: 11, scope: !314, inlinedAt: !329, atomGroup: 25, atomRank: 2)
!512 = !DILocation(line: 228, column: 30, scope: !314, inlinedAt: !329, atomGroup: 25, atomRank: 1)
!513 = !DILocation(line: 228, column: 2, scope: !315, inlinedAt: !329, atomGroup: 26, atomRank: 1)
!514 = distinct !{!514, !515, !516}
!515 = !DILocation(line: 228, column: 2, scope: !315, inlinedAt: !329)
!516 = !DILocation(line: 238, column: 2, scope: !315, inlinedAt: !329)
!517 = !DILocation(line: 239, column: 1, scope: !292, inlinedAt: !329)
!518 = !DILocation(line: 256, column: 38, scope: !330)
!519 = !DILocation(line: 258, column: 13, scope: !520)
!520 = distinct !DILexicalBlock(scope: !19, file: !20, line: 258, column: 9)
!521 = !DILocation(line: 258, column: 10, scope: !520, atomGroup: 23, atomRank: 2)
!522 = !DILocation(line: 258, column: 9, scope: !520, atomGroup: 23, atomRank: 1)
!523 = !DILocation(line: 259, column: 9, scope: !524)
!524 = distinct !DILexicalBlock(scope: !520, file: !20, line: 258, column: 21)
!525 = !DILocation(line: 260, column: 9, scope: !524)
!526 = !DILocation(line: 261, column: 5, scope: !524)
!527 = !DILocation(line: 262, column: 5, scope: !19)
!528 = !DILocation(line: 263, column: 5, scope: !19)
!529 = !DILocation(line: 264, column: 5, scope: !19)
!530 = !DILocation(line: 265, column: 14, scope: !19, atomGroup: 26, atomRank: 1)
!531 = !DILocation(line: 266, column: 1, scope: !19)
!532 = !DILocation(line: 266, column: 1, scope: !19, atomGroup: 27, atomRank: 1)
!533 = !DISubprogram(name: "memset", scope: !534, file: !534, line: 53, type: !535, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!535 = !DISubroutineType(types: !536)
!536 = !{!224, !224, !10, !537}
!537 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !538, line: 18, baseType: !539)
!538 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "")
!539 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!540 = distinct !DISubprogram(name: "read_side", scope: !20, file: !20, line: 95, type: !541, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !543, keyInstructions: true)
!541 = !DISubroutineType(cc: DW_CC_nocall, types: !542)
!542 = !{null, !203, !10}
!543 = !{!544, !545, !546, !548, !549, !550, !551, !552, !553}
!544 = !DILocalVariable(name: "st", arg: 1, scope: !540, file: !20, line: 95, type: !203)
!545 = !DILocalVariable(name: "side", arg: 2, scope: !540, file: !20, line: 95, type: !10)
!546 = !DILocalVariable(name: "s", scope: !540, file: !20, line: 96, type: !547)
!547 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!548 = !DILocalVariable(name: "chr", scope: !540, file: !20, line: 97, type: !5)
!549 = !DILocalVariable(name: "foe", scope: !540, file: !20, line: 98, type: !5)
!550 = !DILocalVariable(name: "m", scope: !540, file: !20, line: 99, type: !5)
!551 = !DILocalVariable(name: "i", scope: !540, file: !20, line: 100, type: !10)
!552 = !DILocalVariable(name: "objChara", scope: !540, file: !20, line: 100, type: !10)
!553 = !DILocalVariable(name: "o", scope: !554, file: !20, line: 115, type: !557)
!554 = distinct !DILexicalBlock(scope: !555, file: !20, line: 114, column: 36)
!555 = distinct !DILexicalBlock(scope: !556, file: !20, line: 114, column: 5)
!556 = distinct !DILexicalBlock(scope: !540, file: !20, line: 114, column: 5)
!557 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 64)
!558 = !DILocation(line: 0, scope: !540)
!559 = !DILocation(line: 96, column: 18, scope: !540)
!560 = !DILocation(line: 96, column: 18, scope: !540, atomGroup: 1, atomRank: 2)
!561 = !DILocation(line: 97, column: 60, scope: !540, atomGroup: 2, atomRank: 2)
!562 = !DILocation(line: 98, column: 84, scope: !540)
!563 = !DILocation(line: 98, column: 60, scope: !540, atomGroup: 3, atomRank: 2)
!564 = !DILocation(line: 102, column: 5, scope: !540)
!565 = !DILocation(line: 103, column: 8, scope: !540)
!566 = !DILocation(line: 103, column: 13, scope: !540, atomGroup: 4, atomRank: 1)
!567 = !DILocation(line: 104, column: 13, scope: !568, atomGroup: 5, atomRank: 2)
!568 = distinct !DILexicalBlock(scope: !540, file: !20, line: 104, column: 9)
!569 = !DILocation(line: 104, column: 13, scope: !568, atomGroup: 5, atomRank: 1)
!570 = !DILocation(line: 0, scope: !366, inlinedAt: !571)
!571 = distinct !DILocation(line: 107, column: 17, scope: !540)
!572 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !571)
!573 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !571, atomGroup: 1, atomRank: 2)
!574 = !DILocation(line: 107, column: 8, scope: !540)
!575 = !DILocation(line: 107, column: 15, scope: !540, atomGroup: 7, atomRank: 1)
!576 = !DILocation(line: 0, scope: !366, inlinedAt: !577)
!577 = distinct !DILocation(line: 108, column: 16, scope: !540)
!578 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !577)
!579 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !577, atomGroup: 1, atomRank: 2)
!580 = !DILocation(line: 108, column: 8, scope: !540)
!581 = !DILocation(line: 108, column: 14, scope: !540, atomGroup: 8, atomRank: 1)
!582 = !DILocation(line: 109, column: 22, scope: !583, atomGroup: 9, atomRank: 1)
!583 = distinct !DILexicalBlock(scope: !540, file: !20, line: 109, column: 9)
!584 = !DILocation(line: 112, column: 14, scope: !540, atomGroup: 14, atomRank: 1)
!585 = !DILocation(line: 0, scope: !366, inlinedAt: !586)
!586 = distinct !DILocation(line: 113, column: 36, scope: !540)
!587 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !586)
!588 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !586, atomGroup: 1, atomRank: 2)
!589 = !DILocation(line: 113, column: 16, scope: !540, atomGroup: 15, atomRank: 2)
!590 = !DILocation(line: 114, column: 24, scope: !555)
!591 = !DILocation(line: 114, column: 19, scope: !555, atomGroup: 82, atomRank: 1)
!592 = !DILocation(line: 114, column: 5, scope: !556, atomGroup: 83, atomRank: 1)
!593 = !DILocation(line: 115, column: 24, scope: !554, atomGroup: 19, atomRank: 2)
!594 = !DILocation(line: 0, scope: !554)
!595 = !DILocation(line: 116, column: 25, scope: !554, atomGroup: 20, atomRank: 2)
!596 = !DILocation(line: 0, scope: !366, inlinedAt: !597)
!597 = distinct !DILocation(line: 117, column: 22, scope: !554)
!598 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !597)
!599 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !597, atomGroup: 1, atomRank: 2)
!600 = !DILocation(line: 117, column: 34, scope: !554, atomGroup: 21, atomRank: 3)
!601 = !DILocation(line: 117, column: 34, scope: !554, atomGroup: 21, atomRank: 2)
!602 = !DILocation(line: 117, column: 20, scope: !554, atomGroup: 21, atomRank: 1)
!603 = !DILocation(line: 118, column: 28, scope: !554)
!604 = !DILocation(line: 118, column: 22, scope: !554, atomGroup: 23, atomRank: 2)
!605 = !DILocation(line: 118, column: 35, scope: !554, atomGroup: 23, atomRank: 1)
!606 = !DILocation(line: 0, scope: !366, inlinedAt: !607)
!607 = distinct !DILocation(line: 118, column: 83, scope: !554)
!608 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !607, atomGroup: 1, atomRank: 2)
!609 = !DILocation(line: 118, column: 20, scope: !554)
!610 = !DILocation(line: 118, column: 20, scope: !554, atomGroup: 22, atomRank: 2)
!611 = !DILocation(line: 118, column: 12, scope: !554)
!612 = !DILocation(line: 118, column: 18, scope: !554, atomGroup: 22, atomRank: 1)
!613 = !DILocation(line: 0, scope: !366, inlinedAt: !614)
!614 = distinct !DILocation(line: 119, column: 22, scope: !554)
!615 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !614)
!616 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !614, atomGroup: 1, atomRank: 2)
!617 = !DILocation(line: 119, column: 12, scope: !554)
!618 = !DILocation(line: 119, column: 20, scope: !554, atomGroup: 26, atomRank: 1)
!619 = !DILocation(line: 0, scope: !366, inlinedAt: !620)
!620 = distinct !DILocation(line: 120, column: 17, scope: !554)
!621 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !620)
!622 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !620, atomGroup: 1, atomRank: 2)
!623 = !DILocation(line: 120, column: 12, scope: !554)
!624 = !DILocation(line: 120, column: 15, scope: !554, atomGroup: 27, atomRank: 1)
!625 = !DILocation(line: 0, scope: !366, inlinedAt: !626)
!626 = distinct !DILocation(line: 121, column: 20, scope: !554)
!627 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !626)
!628 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !626, atomGroup: 1, atomRank: 2)
!629 = !DILocation(line: 121, column: 12, scope: !554)
!630 = !DILocation(line: 121, column: 18, scope: !554, atomGroup: 28, atomRank: 1)
!631 = !DILocation(line: 122, column: 13, scope: !632, atomGroup: 29, atomRank: 1)
!632 = distinct !DILexicalBlock(scope: !554, file: !20, line: 122, column: 13)
!633 = !DILocalVariable(name: "side", arg: 1, scope: !634, file: !20, line: 78, type: !10)
!634 = distinct !DISubprogram(name: "portrait_path", scope: !20, file: !20, line: 78, type: !635, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !10, !10, !10, !10}
!637 = !{!633, !638, !639, !640, !641, !642}
!638 = !DILocalVariable(name: "slot", arg: 2, scope: !634, file: !20, line: 78, type: !10)
!639 = !DILocalVariable(name: "chara", arg: 3, scope: !634, file: !20, line: 78, type: !10)
!640 = !DILocalVariable(name: "costume", arg: 4, scope: !634, file: !20, line: 78, type: !10)
!641 = !DILocalVariable(name: "key", scope: !634, file: !20, line: 79, type: !10)
!642 = !DILocalVariable(name: "id", scope: !634, file: !20, line: 79, type: !10)
!643 = !DILocation(line: 0, scope: !634, inlinedAt: !644)
!644 = distinct !DILocation(line: 123, column: 13, scope: !645)
!645 = distinct !DILexicalBlock(scope: !632, file: !20, line: 122, column: 25)
!646 = !DILocation(line: 79, column: 22, scope: !634, inlinedAt: !644)
!647 = !DILocation(line: 79, column: 38, scope: !634, inlinedAt: !644)
!648 = !DILocation(line: 79, column: 27, scope: !634, inlinedAt: !644)
!649 = !DILocation(line: 79, column: 47, scope: !634, inlinedAt: !644, atomGroup: 1, atomRank: 2)
!650 = !DILocation(line: 81, column: 9, scope: !651, inlinedAt: !644)
!651 = distinct !DILexicalBlock(scope: !634, file: !20, line: 81, column: 9)
!652 = !DILocation(line: 81, column: 30, scope: !651, inlinedAt: !644, atomGroup: 2, atomRank: 2)
!653 = !DILocation(line: 81, column: 30, scope: !651, inlinedAt: !644, atomGroup: 2, atomRank: 1)
!654 = !DILocation(line: 84, column: 26, scope: !634, inlinedAt: !644, atomGroup: 4, atomRank: 1)
!655 = !DILocation(line: 85, column: 5, scope: !634, inlinedAt: !644)
!656 = !DILocation(line: 85, column: 26, scope: !634, inlinedAt: !644, atomGroup: 5, atomRank: 1)
!657 = !DILocation(line: 86, column: 19, scope: !658, inlinedAt: !644, atomGroup: 6, atomRank: 1)
!658 = distinct !DILexicalBlock(scope: !634, file: !20, line: 86, column: 9)
!659 = !DILocation(line: 89, column: 8, scope: !634, inlinedAt: !644, atomGroup: 9, atomRank: 2)
!660 = !DILocation(line: 90, column: 10, scope: !661, inlinedAt: !644, atomGroup: 10, atomRank: 2)
!661 = distinct !DILexicalBlock(scope: !634, file: !20, line: 90, column: 8)
!662 = !DILocation(line: 90, column: 10, scope: !661, inlinedAt: !644, atomGroup: 10, atomRank: 1)
!663 = !DILocation(line: 90, column: 36, scope: !664, inlinedAt: !644)
!664 = distinct !DILexicalBlock(scope: !665, file: !20, line: 90, column: 18)
!665 = distinct !DILexicalBlock(scope: !661, file: !20, line: 90, column: 14)
!666 = !DILocation(line: 90, column: 41, scope: !664, inlinedAt: !644)
!667 = !DILocation(line: 90, column: 47, scope: !664, inlinedAt: !644)
!668 = !DILocation(line: 90, column: 19, scope: !664, inlinedAt: !644)
!669 = !DILocation(line: 90, column: 19, scope: !664, inlinedAt: !644, atomGroup: 11, atomRank: 2)
!670 = !DILocation(line: 90, column: 18, scope: !664, inlinedAt: !644, atomGroup: 11, atomRank: 1)
!671 = !DILocation(line: 91, column: 42, scope: !672, inlinedAt: !644)
!672 = distinct !DILexicalBlock(scope: !661, file: !20, line: 91, column: 13)
!673 = !DILocation(line: 91, column: 14, scope: !672, inlinedAt: !644)
!674 = !DILocation(line: 91, column: 14, scope: !672, inlinedAt: !644, atomGroup: 13, atomRank: 2)
!675 = !DILocation(line: 91, column: 13, scope: !672, inlinedAt: !644, atomGroup: 13, atomRank: 1)
!676 = !DILocation(line: 0, scope: !661, inlinedAt: !644)
!677 = !DILocation(line: 93, column: 1, scope: !634, inlinedAt: !644, atomGroup: 15, atomRank: 1)
!678 = !DILocation(line: 124, column: 23, scope: !645)
!679 = !DILocation(line: 124, column: 29, scope: !645)
!680 = !DILocation(line: 124, column: 13, scope: !645)
!681 = !DILocation(line: 125, column: 9, scope: !645)
!682 = !DILocation(line: 114, column: 32, scope: !555, atomGroup: 30, atomRank: 2)
!683 = !DILocation(line: 114, column: 19, scope: !555, atomGroup: 17, atomRank: 1)
!684 = !DILocation(line: 114, column: 5, scope: !556, atomGroup: 18, atomRank: 1)
!685 = distinct !{!685, !686, !687}
!686 = !DILocation(line: 114, column: 5, scope: !556)
!687 = !DILocation(line: 126, column: 5, scope: !556)
!688 = !DILocation(line: 127, column: 13, scope: !540)
!689 = !DILocation(line: 127, column: 26, scope: !540)
!690 = !DILocation(line: 127, column: 33, scope: !540)
!691 = !DILocation(line: 127, column: 21, scope: !540, atomGroup: 32, atomRank: 2)
!692 = !DILocation(line: 0, scope: !366, inlinedAt: !693)
!693 = distinct !DILocation(line: 128, column: 13, scope: !540)
!694 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !693)
!695 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !693, atomGroup: 1, atomRank: 2)
!696 = !DILocation(line: 128, column: 8, scope: !540)
!697 = !DILocation(line: 128, column: 11, scope: !540, atomGroup: 33, atomRank: 1)
!698 = !DILocation(line: 0, scope: !366, inlinedAt: !699)
!699 = distinct !DILocation(line: 129, column: 16, scope: !540)
!700 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !699)
!701 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !699, atomGroup: 1, atomRank: 2)
!702 = !DILocation(line: 129, column: 8, scope: !540)
!703 = !DILocation(line: 129, column: 14, scope: !540, atomGroup: 34, atomRank: 1)
!704 = !DILocation(line: 0, scope: !366, inlinedAt: !705)
!705 = distinct !DILocation(line: 130, column: 16, scope: !540)
!706 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !705)
!707 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !705, atomGroup: 1, atomRank: 2)
!708 = !DILocation(line: 130, column: 8, scope: !540)
!709 = !DILocation(line: 130, column: 14, scope: !540, atomGroup: 35, atomRank: 1)
!710 = !DILocation(line: 0, scope: !366, inlinedAt: !711)
!711 = distinct !DILocation(line: 131, column: 19, scope: !540)
!712 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !711)
!713 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !711, atomGroup: 1, atomRank: 2)
!714 = !DILocation(line: 131, column: 8, scope: !540)
!715 = !DILocation(line: 131, column: 17, scope: !540, atomGroup: 36, atomRank: 1)
!716 = !DILocation(line: 0, scope: !366, inlinedAt: !717)
!717 = distinct !DILocation(line: 132, column: 19, scope: !540)
!718 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !717)
!719 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !717, atomGroup: 1, atomRank: 2)
!720 = !DILocation(line: 132, column: 8, scope: !540)
!721 = !DILocation(line: 132, column: 17, scope: !540, atomGroup: 37, atomRank: 1)
!722 = !DILocation(line: 133, column: 20, scope: !540)
!723 = !DILocation(line: 133, column: 45, scope: !540, atomGroup: 38, atomRank: 3)
!724 = !DILocation(line: 133, column: 45, scope: !540, atomGroup: 38, atomRank: 2)
!725 = !DILocation(line: 133, column: 8, scope: !540)
!726 = !DILocation(line: 133, column: 18, scope: !540, atomGroup: 38, atomRank: 1)
!727 = !DILocation(line: 0, scope: !366, inlinedAt: !728)
!728 = distinct !DILocation(line: 134, column: 9, scope: !540)
!729 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !728)
!730 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !728, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 135, column: 11, scope: !732, atomGroup: 40, atomRank: 2)
!732 = distinct !DILexicalBlock(scope: !540, file: !20, line: 135, column: 9)
!733 = !DILocation(line: 135, column: 16, scope: !732, atomGroup: 40, atomRank: 1)
!734 = !DILocation(line: 135, column: 26, scope: !732)
!735 = !DILocation(line: 135, column: 21, scope: !732, atomGroup: 41, atomRank: 2)
!736 = !DILocation(line: 135, column: 32, scope: !732, atomGroup: 41, atomRank: 1)
!737 = !DILocation(line: 135, column: 43, scope: !732)
!738 = !DILocation(line: 135, column: 37, scope: !732, atomGroup: 42, atomRank: 2)
!739 = !DILocation(line: 135, column: 50, scope: !732, atomGroup: 42, atomRank: 1)
!740 = !DILocation(line: 135, column: 56, scope: !732)
!741 = !DILocation(line: 135, column: 53, scope: !732)
!742 = !DILocation(line: 135, column: 61, scope: !732)
!743 = !DILocation(line: 135, column: 53, scope: !732, atomGroup: 43, atomRank: 2)
!744 = !DILocation(line: 135, column: 69, scope: !732, atomGroup: 43, atomRank: 1)
!745 = !DILocation(line: 135, column: 80, scope: !732)
!746 = !DILocation(line: 135, column: 83, scope: !732, atomGroup: 44, atomRank: 2)
!747 = !DILocation(line: 135, column: 69, scope: !732, atomGroup: 44, atomRank: 1)
!748 = !DILocation(line: 136, column: 17, scope: !749, atomGroup: 45, atomRank: 1)
!749 = distinct !DILexicalBlock(scope: !732, file: !20, line: 135, column: 88)
!750 = !DILocation(line: 137, column: 5, scope: !749)
!751 = !DILocation(line: 138, column: 13, scope: !752, atomGroup: 46, atomRank: 2)
!752 = distinct !DILexicalBlock(scope: !540, file: !20, line: 138, column: 9)
!753 = !DILocation(line: 138, column: 13, scope: !752, atomGroup: 46, atomRank: 1)
!754 = !DILocation(line: 0, scope: !366, inlinedAt: !755)
!755 = distinct !DILocation(line: 139, column: 26, scope: !756)
!756 = distinct !DILexicalBlock(scope: !752, file: !20, line: 138, column: 28)
!757 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !755)
!758 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !755, atomGroup: 1, atomRank: 2)
!759 = !DILocation(line: 139, column: 12, scope: !756)
!760 = !DILocation(line: 139, column: 24, scope: !756, atomGroup: 47, atomRank: 1)
!761 = !DILocation(line: 0, scope: !366, inlinedAt: !762)
!762 = distinct !DILocation(line: 140, column: 24, scope: !756)
!763 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !762)
!764 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !762, atomGroup: 1, atomRank: 2)
!765 = !DILocation(line: 140, column: 12, scope: !756)
!766 = !DILocation(line: 140, column: 22, scope: !756, atomGroup: 48, atomRank: 1)
!767 = !DILocation(line: 0, scope: !366, inlinedAt: !768)
!768 = distinct !DILocation(line: 141, column: 25, scope: !756)
!769 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !768)
!770 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !768, atomGroup: 1, atomRank: 2)
!771 = !DILocation(line: 141, column: 12, scope: !756)
!772 = !DILocation(line: 141, column: 23, scope: !756, atomGroup: 49, atomRank: 1)
!773 = !DILocation(line: 142, column: 5, scope: !756)
!774 = !DILocation(line: 143, column: 1, scope: !540, atomGroup: 50, atomRank: 1)
!775 = !DISubprogram(name: "Port_StoryAssistBlocked", scope: !20, file: !20, line: 254, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!776 = !DISubroutineType(types: !777)
!777 = !{!10}
!778 = !DISubprogram(name: "Battle_GetWork", scope: !20, file: !20, line: 37, type: !779, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!779 = !DISubroutineType(types: !780)
!780 = !{!781}
!781 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!782 = distinct !DISubprogram(name: "read_actors", scope: !20, file: !20, line: 195, type: !783, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !784, keyInstructions: true)
!783 = !DISubroutineType(cc: DW_CC_nocall, types: !202)
!784 = !{!785, !786, !787, !788, !789, !790, !791, !795, !799, !800}
!785 = !DILocalVariable(name: "st", arg: 1, scope: !782, file: !20, line: 195, type: !203)
!786 = !DILocalVariable(name: "i", scope: !782, file: !20, line: 196, type: !10)
!787 = !DILocalVariable(name: "q", scope: !782, file: !20, line: 196, type: !10)
!788 = !DILocalVariable(name: "n", scope: !782, file: !20, line: 196, type: !10)
!789 = !DILocalVariable(name: "quad", scope: !782, file: !20, line: 196, type: !10)
!790 = !DILocalVariable(name: "head", scope: !782, file: !20, line: 196, type: !234)
!791 = !DILocalVariable(name: "v", scope: !792, file: !20, line: 199, type: !311)
!792 = distinct !DILexicalBlock(scope: !793, file: !20, line: 198, column: 18)
!793 = distinct !DILexicalBlock(scope: !794, file: !20, line: 198, column: 2)
!794 = distinct !DILexicalBlock(scope: !782, file: !20, line: 198, column: 2)
!795 = !DILocalVariable(name: "c", scope: !796, file: !20, line: 203, type: !5)
!796 = distinct !DILexicalBlock(scope: !797, file: !20, line: 202, column: 31)
!797 = distinct !DILexicalBlock(scope: !798, file: !20, line: 202, column: 2)
!798 = distinct !DILexicalBlock(scope: !782, file: !20, line: 202, column: 2)
!799 = !DILocalVariable(name: "m", scope: !796, file: !20, line: 203, type: !5)
!800 = !DILocalVariable(name: "a", scope: !796, file: !20, line: 203, type: !801)
!801 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!802 = distinct !DIAssignID()
!803 = distinct !DIAssignID()
!804 = !DILocation(line: 0, scope: !782)
!805 = !DILocation(line: 196, column: 12, scope: !782, atomGroup: 1, atomRank: 2)
!806 = !DILocation(line: 196, column: 40, scope: !782, atomGroup: 2, atomRank: 2)
!807 = !DILocation(line: 196, column: 56, scope: !782)
!808 = !DILocation(line: 197, column: 8, scope: !809, atomGroup: 3, atomRank: 1)
!809 = distinct !DILexicalBlock(scope: !782, file: !20, line: 197, column: 5)
!810 = !DILocation(line: 197, column: 31, scope: !782, atomGroup: 6, atomRank: 1)
!811 = !DILocation(line: 197, column: 49, scope: !782, atomGroup: 7, atomRank: 2)
!812 = !DILocation(line: 197, column: 85, scope: !813, atomGroup: 8, atomRank: 1)
!813 = distinct !DILexicalBlock(scope: !782, file: !20, line: 197, column: 71)
!814 = !DILocation(line: 197, scope: !782, atomGroup: 7, atomRank: 1)
!815 = !DILocation(line: 198, column: 11, scope: !793, atomGroup: 92, atomRank: 1)
!816 = !DILocation(line: 198, column: 2, scope: !794, atomGroup: 93, atomRank: 1)
!817 = !DILocation(line: 198, column: 11, scope: !793, atomGroup: 11, atomRank: 1)
!818 = !DILocation(line: 202, column: 16, scope: !797)
!819 = !DILocation(line: 202, column: 11, scope: !797, atomGroup: 96, atomRank: 1)
!820 = !DILocation(line: 202, column: 2, scope: !798, atomGroup: 97, atomRank: 1)
!821 = !DILocation(line: 199, column: 14, scope: !792, atomGroup: 13, atomRank: 2)
!822 = !DILocation(line: 0, scope: !792)
!823 = !DILocation(line: 199, column: 31, scope: !792, atomGroup: 15, atomRank: 1)
!824 = !DILocation(line: 199, column: 30, scope: !792, atomGroup: 14, atomRank: 1)
!825 = !DILocation(line: 199, column: 56, scope: !792, atomGroup: 17, atomRank: 1)
!826 = !DILocation(line: 199, column: 53, scope: !792, atomGroup: 16, atomRank: 2)
!827 = !DILocation(line: 199, column: 51, scope: !792)
!828 = !DILocation(line: 199, column: 52, scope: !792, atomGroup: 16, atomRank: 1)
!829 = !DILocation(line: 200, column: 12, scope: !792, atomGroup: 19, atomRank: 1)
!830 = !DILocation(line: 200, column: 6, scope: !792)
!831 = !DILocation(line: 200, column: 7, scope: !792, atomGroup: 18, atomRank: 1)
!832 = !DILocation(line: 200, column: 38, scope: !792)
!833 = !DILocation(line: 200, column: 39, scope: !792, atomGroup: 21, atomRank: 1)
!834 = !DILocation(line: 200, column: 58, scope: !792, atomGroup: 22, atomRank: 2)
!835 = !DILocation(line: 200, column: 55, scope: !792)
!836 = !DILocation(line: 200, column: 57, scope: !792, atomGroup: 22, atomRank: 1)
!837 = !DILocation(line: 200, column: 91, scope: !792, atomGroup: 23, atomRank: 2)
!838 = !DILocation(line: 200, column: 84, scope: !792)
!839 = !DILocation(line: 200, column: 90, scope: !792, atomGroup: 23, atomRank: 1)
!840 = !DILocation(line: 200, column: 179, scope: !841)
!841 = distinct !DILexicalBlock(scope: !792, file: !20, line: 200, column: 113)
!842 = !DILocation(line: 200, column: 159, scope: !841, atomGroup: 24, atomRank: 2)
!843 = !DILocation(line: 200, column: 150, scope: !841)
!844 = !DILocation(line: 200, column: 158, scope: !841, atomGroup: 24, atomRank: 1)
!845 = !DILocation(line: 200, column: 221, scope: !846)
!846 = distinct !DILexicalBlock(scope: !847, file: !20, line: 200, column: 221)
!847 = distinct !DILexicalBlock(scope: !841, file: !20, line: 200, column: 183)
!848 = !DILocation(line: 200, column: 221, scope: !846, atomGroup: 25, atomRank: 2)
!849 = !DILocation(line: 200, column: 221, scope: !846, atomGroup: 25, atomRank: 1)
!850 = !DILocation(line: 200, column: 251, scope: !846, atomGroup: 26, atomRank: 1)
!851 = !DILocation(line: 200, column: 240, scope: !846)
!852 = !DILocation(line: 198, column: 15, scope: !793, atomGroup: 27, atomRank: 2)
!853 = !DILocation(line: 198, column: 2, scope: !794, atomGroup: 12, atomRank: 1)
!854 = distinct !{!854, !855, !856}
!855 = !DILocation(line: 198, column: 2, scope: !794)
!856 = !DILocation(line: 201, column: 2, scope: !794)
!857 = !DILocation(line: 203, column: 54, scope: !796, atomGroup: 32, atomRank: 2)
!858 = !DILocation(line: 0, scope: !796)
!859 = !DILocation(line: 203, column: 107, scope: !796, atomGroup: 33, atomRank: 2)
!860 = !DILocation(line: 204, column: 11, scope: !796, atomGroup: 34, atomRank: 2)
!861 = !DILocation(line: 204, column: 6, scope: !796)
!862 = !DILocation(line: 204, column: 10, scope: !796, atomGroup: 34, atomRank: 1)
!863 = !DILocation(line: 205, column: 7, scope: !864, atomGroup: 35, atomRank: 2)
!864 = distinct !DILexicalBlock(scope: !796, file: !20, line: 205, column: 6)
!865 = !DILocation(line: 205, column: 8, scope: !864, atomGroup: 35, atomRank: 1)
!866 = !DILocation(line: 205, column: 12, scope: !864, atomGroup: 36, atomRank: 2)
!867 = !DILocation(line: 205, column: 15, scope: !864, atomGroup: 36, atomRank: 1)
!868 = !DILocation(line: 205, column: 17, scope: !864)
!869 = !DILocation(line: 205, column: 17, scope: !864, atomGroup: 37, atomRank: 2)
!870 = !DILocation(line: 205, column: 8, scope: !864, atomGroup: 37, atomRank: 1)
!871 = !DILocation(line: 205, column: 78, scope: !796, atomGroup: 39, atomRank: 2)
!872 = !DILocation(line: 205, column: 105, scope: !873, atomGroup: 40, atomRank: 2)
!873 = distinct !DILexicalBlock(scope: !796, file: !20, line: 205, column: 104)
!874 = !DILocation(line: 205, column: 106, scope: !873, atomGroup: 40, atomRank: 1)
!875 = !DILocation(line: 0, scope: !366, inlinedAt: !876)
!876 = distinct !DILocation(line: 205, column: 109, scope: !873)
!877 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !876)
!878 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !876, atomGroup: 1, atomRank: 2)
!879 = !DILocation(line: 205, column: 109, scope: !873, atomGroup: 41, atomRank: 2)
!880 = !DILocation(line: 205, column: 116, scope: !873, atomGroup: 41, atomRank: 1)
!881 = !DILocation(line: 0, scope: !366, inlinedAt: !882)
!882 = distinct !DILocation(line: 205, column: 118, scope: !873)
!883 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !882)
!884 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !882, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 205, column: 128, scope: !873, atomGroup: 42, atomRank: 2)
!886 = !DILocation(line: 205, column: 116, scope: !873, atomGroup: 42, atomRank: 1)
!887 = !DILocation(line: 206, column: 6, scope: !796)
!888 = !DILocation(line: 206, column: 13, scope: !796, atomGroup: 44, atomRank: 1)
!889 = !DILocation(line: 0, scope: !366, inlinedAt: !890)
!890 = distinct !DILocation(line: 206, column: 25, scope: !796)
!891 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !890, atomGroup: 1, atomRank: 2)
!892 = !DILocation(line: 206, column: 19, scope: !796)
!893 = !DILocation(line: 206, column: 24, scope: !796, atomGroup: 45, atomRank: 1)
!894 = !DILocation(line: 0, scope: !366, inlinedAt: !895)
!895 = distinct !DILocation(line: 206, column: 44, scope: !796)
!896 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !895)
!897 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !895, atomGroup: 1, atomRank: 2)
!898 = !DILocation(line: 206, column: 36, scope: !796)
!899 = !DILocation(line: 206, column: 43, scope: !796, atomGroup: 46, atomRank: 1)
!900 = !DILocation(line: 0, scope: !366, inlinedAt: !901)
!901 = distinct !DILocation(line: 206, column: 58, scope: !796)
!902 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !901, atomGroup: 1, atomRank: 2)
!903 = !DILocation(line: 206, column: 55, scope: !796)
!904 = !DILocation(line: 206, column: 57, scope: !796, atomGroup: 47, atomRank: 1)
!905 = !DILocation(line: 0, scope: !366, inlinedAt: !906)
!906 = distinct !DILocation(line: 206, column: 78, scope: !796)
!907 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !906)
!908 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !906, atomGroup: 1, atomRank: 2)
!909 = !DILocation(line: 206, column: 72, scope: !796)
!910 = !DILocation(line: 206, column: 77, scope: !796, atomGroup: 48, atomRank: 1)
!911 = !DILocation(line: 0, scope: !366, inlinedAt: !912)
!912 = distinct !DILocation(line: 206, column: 95, scope: !796)
!913 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !912)
!914 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !912, atomGroup: 1, atomRank: 2)
!915 = !DILocation(line: 206, column: 92, scope: !796)
!916 = !DILocation(line: 206, column: 94, scope: !796, atomGroup: 49, atomRank: 1)
!917 = !DILocation(line: 0, scope: !366, inlinedAt: !918)
!918 = distinct !DILocation(line: 206, column: 115, scope: !796)
!919 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !918)
!920 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !918, atomGroup: 1, atomRank: 2)
!921 = !DILocation(line: 206, column: 109, scope: !796)
!922 = !DILocation(line: 206, column: 114, scope: !796, atomGroup: 50, atomRank: 1)
!923 = !DILocation(line: 0, scope: !366, inlinedAt: !924)
!924 = distinct !DILocation(line: 207, column: 12, scope: !796)
!925 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !924)
!926 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !924, atomGroup: 1, atomRank: 2)
!927 = !DILocation(line: 207, column: 6, scope: !796)
!928 = !DILocation(line: 207, column: 11, scope: !796, atomGroup: 51, atomRank: 1)
!929 = !DILocation(line: 0, scope: !366, inlinedAt: !930)
!930 = distinct !DILocation(line: 207, column: 35, scope: !796)
!931 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !930)
!932 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !930, atomGroup: 1, atomRank: 2)
!933 = !DILocation(line: 207, column: 26, scope: !796)
!934 = !DILocation(line: 207, column: 34, scope: !796, atomGroup: 52, atomRank: 1)
!935 = !DILocation(line: 0, scope: !366, inlinedAt: !936)
!936 = distinct !DILocation(line: 207, column: 58, scope: !796)
!937 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !936)
!938 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !936, atomGroup: 1, atomRank: 2)
!939 = !DILocation(line: 207, column: 49, scope: !796)
!940 = !DILocation(line: 207, column: 57, scope: !796, atomGroup: 53, atomRank: 1)
!941 = !DILocation(line: 207, column: 82, scope: !796, atomGroup: 54, atomRank: 2)
!942 = !DILocation(line: 207, column: 72, scope: !796)
!943 = !DILocation(line: 207, column: 81, scope: !796, atomGroup: 54, atomRank: 1)
!944 = !DILocation(line: 207, column: 114, scope: !796)
!945 = !DILocation(line: 207, column: 114, scope: !796, atomGroup: 56, atomRank: 2)
!946 = !DILocation(line: 207, column: 114, scope: !796, atomGroup: 56, atomRank: 1)
!947 = !DILocation(line: 0, scope: !366, inlinedAt: !948)
!948 = distinct !DILocation(line: 207, column: 134, scope: !796)
!949 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !948)
!950 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !948, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 207, column: 141, scope: !796)
!952 = !DILocation(line: 207, column: 114, scope: !796, atomGroup: 55, atomRank: 2)
!953 = !DILocation(line: 207, column: 107, scope: !796)
!954 = !DILocation(line: 207, column: 113, scope: !796, atomGroup: 55, atomRank: 1)
!955 = !DILocation(line: 207, column: 154, scope: !796, atomGroup: 57, atomRank: 2)
!956 = !DILocation(line: 207, column: 153, scope: !796, atomGroup: 57, atomRank: 1)
!957 = !DILocation(line: 207, column: 184, scope: !796, atomGroup: 58, atomRank: 2)
!958 = !DILocation(line: 207, column: 170, scope: !796)
!959 = !DILocation(line: 207, column: 183, scope: !796, atomGroup: 58, atomRank: 1)
!960 = !DILocation(line: 207, column: 228, scope: !796)
!961 = !DILocation(line: 207, column: 240, scope: !796, atomGroup: 60, atomRank: 1)
!962 = !DILocation(line: 207, column: 214, scope: !796)
!963 = !DILocation(line: 207, column: 224, scope: !796, atomGroup: 59, atomRank: 1)
!964 = !DILocation(line: 207, column: 247, scope: !796)
!965 = !DILocation(line: 207, column: 257, scope: !796, atomGroup: 61, atomRank: 1)
!966 = !DILocation(line: 208, column: 87, scope: !967)
!967 = distinct !DILexicalBlock(scope: !968, file: !20, line: 208, column: 87)
!968 = distinct !DILexicalBlock(scope: !796, file: !20, line: 208, column: 3)
!969 = !DILocation(line: 208, column: 87, scope: !967, atomGroup: 62, atomRank: 2)
!970 = !DILocation(line: 208, column: 87, scope: !967, atomGroup: 62, atomRank: 1)
!971 = !DILocation(line: 208, column: 159, scope: !972)
!972 = distinct !DILexicalBlock(scope: !967, file: !20, line: 208, column: 145)
!973 = !DILocation(line: 208, column: 171, scope: !972, atomGroup: 63, atomRank: 2)
!974 = !DILocation(line: 208, column: 155, scope: !972, atomGroup: 63, atomRank: 1)
!975 = !DILocation(line: 208, column: 188, scope: !972, atomGroup: 64, atomRank: 2)
!976 = !DILocation(line: 208, column: 187, scope: !972, atomGroup: 64, atomRank: 1)
!977 = !DILocation(line: 208, column: 217, scope: !972)
!978 = !DILocation(line: 210, column: 15, scope: !796)
!979 = !DILocation(line: 210, column: 59, scope: !796)
!980 = !DILocation(line: 210, column: 41, scope: !796)
!981 = !DILocation(line: 210, column: 3, scope: !796)
!982 = !DILocation(line: 211, column: 77, scope: !983)
!983 = distinct !DILexicalBlock(scope: !796, file: !20, line: 211, column: 3)
!984 = !DILocation(line: 211, column: 94, scope: !983)
!985 = !DILocation(line: 211, column: 113, scope: !983)
!986 = !DILocation(line: 211, column: 134, scope: !983)
!987 = !DILocation(line: 211, column: 56, scope: !983)
!988 = !DILocation(line: 212, column: 87, scope: !989)
!989 = distinct !DILexicalBlock(scope: !796, file: !20, line: 212, column: 3)
!990 = !DILocation(line: 212, column: 103, scope: !989)
!991 = !DILocation(line: 212, column: 51, scope: !989)
!992 = !DILocation(line: 213, column: 134, scope: !993, atomGroup: 65, atomRank: 2)
!993 = distinct !DILexicalBlock(scope: !796, file: !20, line: 213, column: 3)
!994 = !DILocation(line: 213, column: 118, scope: !993)
!995 = !DILocation(line: 213, column: 133, scope: !993, atomGroup: 65, atomRank: 1)
!996 = !DILocation(line: 213, column: 174, scope: !993, atomGroup: 66, atomRank: 2)
!997 = !DILocation(line: 213, column: 161, scope: !993)
!998 = !DILocation(line: 213, column: 173, scope: !993, atomGroup: 66, atomRank: 1)
!999 = !DILocation(line: 213, column: 217, scope: !993, atomGroup: 67, atomRank: 2)
!1000 = !DILocation(line: 213, column: 202, scope: !993)
!1001 = !DILocation(line: 213, column: 216, scope: !993, atomGroup: 67, atomRank: 1)
!1002 = !DILocation(line: 214, column: 3, scope: !796)
!1003 = !DILocation(line: 214, column: 20, scope: !796, atomGroup: 68, atomRank: 1)
!1004 = !DILocation(line: 0, scope: !366, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 215, column: 25, scope: !796)
!1006 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1005)
!1007 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1005, atomGroup: 1, atomRank: 2)
!1008 = !DILocation(line: 215, column: 3, scope: !796)
!1009 = !DILocation(line: 216, column: 3, scope: !1010, atomGroup: 95, atomRank: 1)
!1010 = distinct !DILexicalBlock(scope: !796, file: !20, line: 216, column: 3)
!1011 = !DILocation(line: 216, column: 61, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1010, file: !20, line: 216, column: 3)
!1013 = !DILocation(line: 216, column: 70, scope: !1012)
!1014 = !DILocation(line: 216, column: 33, scope: !1012, atomGroup: 72, atomRank: 2)
!1015 = !DILocation(line: 216, column: 19, scope: !1012)
!1016 = !DILocation(line: 216, column: 32, scope: !1012, atomGroup: 72, atomRank: 1)
!1017 = !DILocation(line: 216, column: 16, scope: !1012, atomGroup: 73, atomRank: 2)
!1018 = !DILocation(line: 216, column: 12, scope: !1012, atomGroup: 70, atomRank: 1)
!1019 = !DILocation(line: 216, column: 3, scope: !1010, atomGroup: 71, atomRank: 1)
!1020 = distinct !{!1020, !1021, !1022}
!1021 = !DILocation(line: 216, column: 3, scope: !1010)
!1022 = !DILocation(line: 216, column: 77, scope: !1010)
!1023 = !DILocation(line: 202, column: 28, scope: !797, atomGroup: 75, atomRank: 2)
!1024 = !DILocation(line: 202, column: 11, scope: !797, atomGroup: 30, atomRank: 1)
!1025 = !DILocation(line: 202, column: 2, scope: !798, atomGroup: 31, atomRank: 1)
!1026 = distinct !{!1026, !1027, !1028}
!1027 = !DILocation(line: 202, column: 2, scope: !798)
!1028 = !DILocation(line: 217, column: 2, scope: !798)
!1029 = !DILocation(line: 0, scope: !231, inlinedAt: !1030)
!1030 = distinct !DILocation(line: 218, column: 2, scope: !782)
!1031 = !DILocation(line: 0, scope: !200, inlinedAt: !1030)
!1032 = !DILocation(line: 176, column: 40, scope: !1033, inlinedAt: !1030)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !20, line: 176, column: 40)
!1034 = distinct !DILexicalBlock(scope: !200, file: !20, line: 176, column: 2)
!1035 = !DILocation(line: 176, column: 40, scope: !1033, inlinedAt: !1030, atomGroup: 1, atomRank: 2)
!1036 = !DILocation(line: 176, column: 40, scope: !1033, inlinedAt: !1030, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 177, column: 6, scope: !1038, inlinedAt: !1030)
!1038 = distinct !DILexicalBlock(scope: !200, file: !20, line: 177, column: 5)
!1039 = !DILocation(line: 177, column: 6, scope: !1038, inlinedAt: !1030, atomGroup: 3, atomRank: 2)
!1040 = !DILocation(line: 177, column: 38, scope: !1038, inlinedAt: !1030, atomGroup: 3, atomRank: 1)
!1041 = !DILocation(line: 177, column: 41, scope: !1038, inlinedAt: !1030)
!1042 = !DILocation(line: 177, column: 41, scope: !1038, inlinedAt: !1030, atomGroup: 4, atomRank: 2)
!1043 = !DILocation(line: 177, column: 75, scope: !1038, inlinedAt: !1030, atomGroup: 4, atomRank: 1)
!1044 = !DILocation(line: 177, column: 77, scope: !1038, inlinedAt: !1030)
!1045 = !DILocation(line: 177, column: 77, scope: !1038, inlinedAt: !1030, atomGroup: 5, atomRank: 2)
!1046 = !DILocation(line: 177, column: 93, scope: !1038, inlinedAt: !1030, atomGroup: 5, atomRank: 1)
!1047 = !DILocation(line: 177, column: 95, scope: !1038, inlinedAt: !1030)
!1048 = !DILocation(line: 177, column: 95, scope: !1038, inlinedAt: !1030, atomGroup: 6, atomRank: 2)
!1049 = !DILocation(line: 177, column: 93, scope: !1038, inlinedAt: !1030, atomGroup: 6, atomRank: 1)
!1050 = !DILocation(line: 178, column: 6, scope: !219, inlinedAt: !1030)
!1051 = !DILocation(line: 178, column: 5, scope: !219, inlinedAt: !1030, atomGroup: 8, atomRank: 1)
!1052 = !DILocation(line: 178, column: 42, scope: !215, inlinedAt: !1030)
!1053 = !DILocation(line: 178, column: 43, scope: !215, inlinedAt: !1030)
!1054 = !DILocation(line: 178, column: 57, scope: !215, inlinedAt: !1030, atomGroup: 12, atomRank: 2)
!1055 = !DILocation(line: 0, scope: !215, inlinedAt: !1030)
!1056 = !DILocation(line: 178, column: 74, scope: !215, inlinedAt: !1030, atomGroup: 13, atomRank: 2)
!1057 = !DILocation(line: 178, column: 61, scope: !215, inlinedAt: !1030)
!1058 = !DILocation(line: 178, column: 73, scope: !215, inlinedAt: !1030, atomGroup: 13, atomRank: 1)
!1059 = !DILocation(line: 178, column: 104, scope: !215, inlinedAt: !1030, atomGroup: 14, atomRank: 2)
!1060 = !DILocation(line: 178, column: 91, scope: !215, inlinedAt: !1030)
!1061 = !DILocation(line: 178, column: 103, scope: !215, inlinedAt: !1030, atomGroup: 14, atomRank: 1)
!1062 = !DILocation(line: 178, column: 26, scope: !216, inlinedAt: !1030, atomGroup: 15, atomRank: 2)
!1063 = !DILocation(line: 178, column: 21, scope: !216, inlinedAt: !1030, atomGroup: 10, atomRank: 1)
!1064 = !DILocation(line: 178, column: 12, scope: !217, inlinedAt: !1030, atomGroup: 11, atomRank: 1)
!1065 = distinct !{!1065, !1066, !1067}
!1066 = !DILocation(line: 178, column: 12, scope: !217, inlinedAt: !1030)
!1067 = !DILocation(line: 178, column: 121, scope: !217, inlinedAt: !1030)
!1068 = !DILocation(line: 178, column: 126, scope: !218, inlinedAt: !1030, atomGroup: 17, atomRank: 1)
!1069 = !DILocation(line: 178, column: 129, scope: !218, inlinedAt: !1030)
!1070 = !DILocation(line: 179, column: 9, scope: !200, inlinedAt: !1030, atomGroup: 18, atomRank: 2)
!1071 = !DILocation(line: 180, column: 9, scope: !200, inlinedAt: !1030, atomGroup: 23, atomRank: 2)
!1072 = !DILocation(line: 181, column: 8, scope: !200, inlinedAt: !1030, atomGroup: 28, atomRank: 2)
!1073 = !DILocation(line: 181, column: 67, scope: !1074, inlinedAt: !1030, atomGroup: 29, atomRank: 1)
!1074 = distinct !DILexicalBlock(scope: !200, file: !20, line: 181, column: 62)
!1075 = !DILocation(line: 181, column: 88, scope: !1076, inlinedAt: !1030, atomGroup: 31, atomRank: 1)
!1076 = distinct !DILexicalBlock(scope: !200, file: !20, line: 181, column: 83)
!1077 = !DILocation(line: 182, column: 8, scope: !200, inlinedAt: !1030)
!1078 = !DILocation(line: 182, column: 31, scope: !200, inlinedAt: !1030)
!1079 = !DILocation(line: 182, column: 37, scope: !200, inlinedAt: !1030, atomGroup: 33, atomRank: 2)
!1080 = !DILocation(line: 182, column: 100, scope: !200, inlinedAt: !1030)
!1081 = !DILocation(line: 182, column: 85, scope: !200, inlinedAt: !1030)
!1082 = !DILocation(line: 183, column: 12, scope: !222, inlinedAt: !1030)
!1083 = !DILocation(line: 183, column: 11, scope: !222, inlinedAt: !1030, atomGroup: 90, atomRank: 2)
!1084 = !DILocation(line: 183, column: 2, scope: !223, inlinedAt: !1030, atomGroup: 91, atomRank: 1)
!1085 = !DILocation(line: 182, column: 84, scope: !200, inlinedAt: !1030)
!1086 = !DILocation(line: 182, column: 70, scope: !200, inlinedAt: !1030, atomGroup: 34, atomRank: 2)
!1087 = !DILocation(line: 180, column: 60, scope: !1088, inlinedAt: !1030, atomGroup: 24, atomRank: 1)
!1088 = distinct !DILexicalBlock(scope: !200, file: !20, line: 180, column: 54)
!1089 = !DILocation(line: 180, column: 81, scope: !1090, inlinedAt: !1030, atomGroup: 26, atomRank: 1)
!1090 = distinct !DILexicalBlock(scope: !200, file: !20, line: 180, column: 75)
!1091 = !DILocation(line: 179, column: 51, scope: !1092, inlinedAt: !1030, atomGroup: 19, atomRank: 1)
!1092 = distinct !DILexicalBlock(scope: !200, file: !20, line: 179, column: 45)
!1093 = !DILocation(line: 179, column: 72, scope: !1094, inlinedAt: !1030, atomGroup: 21, atomRank: 1)
!1094 = distinct !DILexicalBlock(scope: !200, file: !20, line: 179, column: 66)
!1095 = !DILocation(line: 184, column: 10, scope: !221, inlinedAt: !1030, atomGroup: 38, atomRank: 3)
!1096 = !DILocation(line: 184, column: 10, scope: !221, inlinedAt: !1030, atomGroup: 38, atomRank: 2)
!1097 = !DILocation(line: 0, scope: !221, inlinedAt: !1030)
!1098 = !DILocation(line: 184, column: 28, scope: !221, inlinedAt: !1030, atomGroup: 40, atomRank: 2)
!1099 = !DILocation(line: 184, column: 28, scope: !221, inlinedAt: !1030, atomGroup: 40, atomRank: 1)
!1100 = !DILocation(line: 184, column: 30, scope: !221, inlinedAt: !1030)
!1101 = !DILocation(line: 184, column: 28, scope: !221, inlinedAt: !1030)
!1102 = !DILocation(line: 184, column: 28, scope: !221, inlinedAt: !1030, atomGroup: 39, atomRank: 3)
!1103 = !DILocation(line: 184, column: 28, scope: !221, inlinedAt: !1030, atomGroup: 39, atomRank: 2)
!1104 = !DILocation(line: 184, column: 84, scope: !221, inlinedAt: !1030, atomGroup: 41, atomRank: 2)
!1105 = !DILocation(line: 185, column: 99, scope: !1106, inlinedAt: !1030)
!1106 = distinct !DILexicalBlock(scope: !1107, file: !20, line: 185, column: 99)
!1107 = distinct !DILexicalBlock(scope: !221, file: !20, line: 185, column: 3)
!1108 = !DILocation(line: 185, column: 99, scope: !1106, inlinedAt: !1030, atomGroup: 42, atomRank: 2)
!1109 = !DILocation(line: 185, column: 120, scope: !1106, inlinedAt: !1030, atomGroup: 42, atomRank: 1)
!1110 = !DILocation(line: 185, column: 122, scope: !1106, inlinedAt: !1030)
!1111 = !DILocation(line: 185, column: 122, scope: !1106, inlinedAt: !1030, atomGroup: 43, atomRank: 2)
!1112 = !DILocation(line: 185, column: 146, scope: !1106, inlinedAt: !1030, atomGroup: 43, atomRank: 1)
!1113 = !DILocation(line: 185, column: 148, scope: !1106, inlinedAt: !1030)
!1114 = !DILocation(line: 185, column: 148, scope: !1106, inlinedAt: !1030, atomGroup: 44, atomRank: 2)
!1115 = !DILocation(line: 185, column: 146, scope: !1106, inlinedAt: !1030, atomGroup: 44, atomRank: 1)
!1116 = !DILocation(line: 186, column: 67, scope: !1117, inlinedAt: !1030)
!1117 = distinct !DILexicalBlock(scope: !1118, file: !20, line: 186, column: 67)
!1118 = distinct !DILexicalBlock(scope: !1107, file: !20, line: 186, column: 4)
!1119 = !DILocation(line: 186, column: 67, scope: !1117, inlinedAt: !1030, atomGroup: 46, atomRank: 2)
!1120 = !DILocation(line: 186, column: 87, scope: !1117, inlinedAt: !1030, atomGroup: 46, atomRank: 1)
!1121 = !DILocation(line: 186, column: 89, scope: !1117, inlinedAt: !1030)
!1122 = !DILocation(line: 186, column: 89, scope: !1117, inlinedAt: !1030, atomGroup: 47, atomRank: 2)
!1123 = !DILocation(line: 186, column: 87, scope: !1117, inlinedAt: !1030, atomGroup: 47, atomRank: 1)
!1124 = !DILocation(line: 187, column: 7, scope: !1125, inlinedAt: !1030, atomGroup: 49, atomRank: 2)
!1125 = distinct !DILexicalBlock(scope: !221, file: !20, line: 187, column: 6)
!1126 = !DILocation(line: 187, column: 8, scope: !1125, inlinedAt: !1030, atomGroup: 49, atomRank: 1)
!1127 = !DILocation(line: 0, scope: !366, inlinedAt: !1128)
!1128 = distinct !DILocation(line: 187, column: 11, scope: !1125, inlinedAt: !1030)
!1129 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1128)
!1130 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1128, atomGroup: 1, atomRank: 2)
!1131 = !DILocation(line: 187, column: 11, scope: !1125, inlinedAt: !1030, atomGroup: 50, atomRank: 2)
!1132 = !DILocation(line: 187, column: 18, scope: !1125, inlinedAt: !1030, atomGroup: 50, atomRank: 1)
!1133 = !DILocation(line: 0, scope: !366, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 187, column: 20, scope: !1125, inlinedAt: !1030)
!1135 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1134)
!1136 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1134, atomGroup: 1, atomRank: 2)
!1137 = !DILocation(line: 187, column: 30, scope: !1125, inlinedAt: !1030, atomGroup: 51, atomRank: 2)
!1138 = !DILocation(line: 187, column: 32, scope: !1125, inlinedAt: !1030, atomGroup: 51, atomRank: 1)
!1139 = !DILocation(line: 0, scope: !366, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 187, column: 34, scope: !1125, inlinedAt: !1030)
!1141 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1140)
!1142 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1140, atomGroup: 1, atomRank: 2)
!1143 = !DILocation(line: 187, column: 44, scope: !1125, inlinedAt: !1030, atomGroup: 52, atomRank: 2)
!1144 = !DILocation(line: 187, column: 47, scope: !1125, inlinedAt: !1030, atomGroup: 52, atomRank: 1)
!1145 = !DILocation(line: 187, column: 51, scope: !1125, inlinedAt: !1030, atomGroup: 53, atomRank: 2)
!1146 = !DILocation(line: 187, column: 54, scope: !1125, inlinedAt: !1030, atomGroup: 53, atomRank: 1)
!1147 = !DILocation(line: 187, column: 56, scope: !1125, inlinedAt: !1030)
!1148 = !DILocation(line: 187, column: 56, scope: !1125, inlinedAt: !1030, atomGroup: 54, atomRank: 2)
!1149 = !DILocation(line: 187, column: 47, scope: !1125, inlinedAt: !1030, atomGroup: 54, atomRank: 1)
!1150 = !DILocation(line: 188, column: 13, scope: !221, inlinedAt: !1030, atomGroup: 56, atomRank: 2)
!1151 = !DILocation(line: 188, column: 35, scope: !1152, inlinedAt: !1030, atomGroup: 57, atomRank: 2)
!1152 = distinct !DILexicalBlock(scope: !221, file: !20, line: 188, column: 34)
!1153 = !DILocation(line: 188, column: 34, scope: !1152, inlinedAt: !1030, atomGroup: 57, atomRank: 1)
!1154 = !DILocation(line: 0, scope: !366, inlinedAt: !1155)
!1155 = distinct !DILocation(line: 188, column: 70, scope: !221, inlinedAt: !1030)
!1156 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1155)
!1157 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1155, atomGroup: 1, atomRank: 2)
!1158 = !DILocation(line: 188, column: 48, scope: !221, inlinedAt: !1030, atomGroup: 59, atomRank: 2)
!1159 = !DILocation(line: 188, column: 96, scope: !1160, inlinedAt: !1030, atomGroup: 60, atomRank: 1)
!1160 = distinct !DILexicalBlock(scope: !221, file: !20, line: 188, column: 83)
!1161 = !DILocation(line: 189, column: 15, scope: !221, inlinedAt: !1030, atomGroup: 63, atomRank: 1)
!1162 = !DILocation(line: 189, column: 29, scope: !221, inlinedAt: !1030, atomGroup: 64, atomRank: 2)
!1163 = !DILocation(line: 189, column: 24, scope: !221, inlinedAt: !1030)
!1164 = !DILocation(line: 189, column: 28, scope: !221, inlinedAt: !1030, atomGroup: 64, atomRank: 1)
!1165 = !DILocation(line: 191, column: 18, scope: !1166, inlinedAt: !1030)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !20, line: 191, column: 4)
!1167 = distinct !DILexicalBlock(scope: !231, file: !20, line: 191, column: 4)
!1168 = !DILocation(line: 190, column: 3, scope: !233, inlinedAt: !1030, atomGroup: 89, atomRank: 1)
!1169 = !DILocation(line: 190, column: 21, scope: !231, inlinedAt: !1030)
!1170 = !DILocation(line: 190, column: 36, scope: !231, inlinedAt: !1030)
!1171 = !DILocation(line: 190, column: 41, scope: !231, inlinedAt: !1030)
!1172 = !DILocation(line: 190, column: 53, scope: !231, inlinedAt: !1030)
!1173 = !DILocation(line: 190, column: 40, scope: !231, inlinedAt: !1030, atomGroup: 68, atomRank: 2)
!1174 = !DILocation(line: 190, column: 35, scope: !231, inlinedAt: !1030, atomGroup: 68, atomRank: 1)
!1175 = distinct !DIAssignID()
!1176 = distinct !DIAssignID()
!1177 = !DILocation(line: 190, column: 77, scope: !231, inlinedAt: !1030)
!1178 = !DILocation(line: 190, column: 82, scope: !231, inlinedAt: !1030)
!1179 = !DILocation(line: 190, column: 94, scope: !231, inlinedAt: !1030)
!1180 = !DILocation(line: 190, column: 81, scope: !231, inlinedAt: !1030, atomGroup: 68, atomRank: 2)
!1181 = distinct !DIAssignID()
!1182 = distinct !DIAssignID()
!1183 = !DILocation(line: 191, column: 13, scope: !1166, inlinedAt: !1030, atomGroup: 86, atomRank: 1)
!1184 = !DILocation(line: 191, column: 4, scope: !1167, inlinedAt: !1030, atomGroup: 87, atomRank: 1)
!1185 = !DILocation(line: 191, column: 81, scope: !1166, inlinedAt: !1030)
!1186 = !DILocation(line: 191, column: 96, scope: !1166, inlinedAt: !1030)
!1187 = !DILocation(line: 191, column: 52, scope: !1166, inlinedAt: !1030, atomGroup: 72, atomRank: 2)
!1188 = !DILocation(line: 191, column: 32, scope: !1166, inlinedAt: !1030)
!1189 = !DILocation(line: 191, column: 51, scope: !1166, inlinedAt: !1030, atomGroup: 72, atomRank: 1)
!1190 = !DILocation(line: 191, column: 29, scope: !1166, inlinedAt: !1030, atomGroup: 73, atomRank: 2)
!1191 = !DILocation(line: 191, column: 13, scope: !1166, inlinedAt: !1030, atomGroup: 70, atomRank: 1)
!1192 = !DILocation(line: 191, column: 4, scope: !1167, inlinedAt: !1030, atomGroup: 71, atomRank: 1)
!1193 = distinct !{!1193, !1194, !1195}
!1194 = !DILocation(line: 191, column: 4, scope: !1167, inlinedAt: !1030)
!1195 = !DILocation(line: 191, column: 109, scope: !1167, inlinedAt: !1030)
!1196 = !DILocation(line: 192, column: 3, scope: !232, inlinedAt: !1030)
!1197 = !DILocation(line: 190, column: 17, scope: !232, inlinedAt: !1030, atomGroup: 75, atomRank: 2)
!1198 = !DILocation(line: 190, column: 12, scope: !232, inlinedAt: !1030, atomGroup: 66, atomRank: 1)
!1199 = !DILocation(line: 190, column: 3, scope: !233, inlinedAt: !1030, atomGroup: 67, atomRank: 1)
!1200 = distinct !{!1200, !1201, !1202}
!1201 = !DILocation(line: 190, column: 3, scope: !233, inlinedAt: !1030)
!1202 = !DILocation(line: 192, column: 3, scope: !233, inlinedAt: !1030)
!1203 = !DILocation(line: 183, column: 38, scope: !222, inlinedAt: !1030, atomGroup: 77, atomRank: 2)
!1204 = !DILocation(line: 183, column: 11, scope: !222, inlinedAt: !1030, atomGroup: 36, atomRank: 2)
!1205 = !DILocation(line: 183, column: 30, scope: !222, inlinedAt: !1030, atomGroup: 36, atomRank: 1)
!1206 = !DILocation(line: 183, column: 2, scope: !223, inlinedAt: !1030, atomGroup: 37, atomRank: 1)
!1207 = distinct !{!1207, !1208, !1209}
!1208 = !DILocation(line: 183, column: 2, scope: !223, inlinedAt: !1030)
!1209 = !DILocation(line: 193, column: 2, scope: !223, inlinedAt: !1030)
!1210 = !DILocation(line: 219, column: 1, scope: !782)
!1211 = !DILocation(line: 219, column: 1, scope: !782, atomGroup: 77, atomRank: 1)
!1212 = distinct !DISubprogram(name: "read_fusion_partners", scope: !20, file: !20, line: 154, type: !783, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1213, keyInstructions: true)
!1213 = !{!1214, !1215, !1216, !1217, !1218, !1222, !1223, !1224, !1225, !1226, !1227, !1228}
!1214 = !DILocalVariable(name: "st", arg: 1, scope: !1212, file: !20, line: 154, type: !203)
!1215 = !DILocalVariable(name: "i", scope: !1212, file: !20, line: 157, type: !10)
!1216 = !DILocalVariable(name: "q", scope: !1212, file: !20, line: 157, type: !10)
!1217 = !DILocalVariable(name: "realCount", scope: !1212, file: !20, line: 157, type: !10)
!1218 = !DILocalVariable(name: "c", scope: !1219, file: !20, line: 159, type: !224)
!1219 = distinct !DILexicalBlock(scope: !1220, file: !20, line: 158, column: 26)
!1220 = distinct !DILexicalBlock(scope: !1221, file: !20, line: 158, column: 2)
!1221 = distinct !DILexicalBlock(scope: !1212, file: !20, line: 158, column: 2)
!1222 = !DILocalVariable(name: "source", scope: !1219, file: !20, line: 159, type: !10)
!1223 = !DILocalVariable(name: "obj", scope: !1219, file: !20, line: 159, type: !10)
!1224 = !DILocalVariable(name: "member", scope: !1219, file: !20, line: 159, type: !10)
!1225 = !DILocalVariable(name: "slot", scope: !1219, file: !20, line: 159, type: !10)
!1226 = !DILocalVariable(name: "m", scope: !1219, file: !20, line: 159, type: !13)
!1227 = !DILocalVariable(name: "a", scope: !1219, file: !20, line: 159, type: !801)
!1228 = !DILocalVariable(name: "head", scope: !1219, file: !20, line: 159, type: !234)
!1229 = distinct !DIAssignID()
!1230 = !DILocation(line: 0, scope: !1219)
!1231 = distinct !DIAssignID()
!1232 = distinct !DIAssignID()
!1233 = distinct !DIAssignID()
!1234 = !DILocation(line: 0, scope: !1212)
!1235 = !DILocation(line: 157, column: 24, scope: !1212, atomGroup: 1, atomRank: 2)
!1236 = !DILocation(line: 158, column: 11, scope: !1220, atomGroup: 100, atomRank: 1)
!1237 = !DILocation(line: 158, column: 2, scope: !1221, atomGroup: 101, atomRank: 1)
!1238 = !DILocation(line: 159, column: 11, scope: !1219, atomGroup: 5, atomRank: 3)
!1239 = !DILocation(line: 159, column: 11, scope: !1219, atomGroup: 5, atomRank: 2)
!1240 = !DILocation(line: 159, column: 26, scope: !1219)
!1241 = !DILocation(line: 159, column: 81, scope: !1219)
!1242 = !DILocation(line: 160, column: 7, scope: !1243, atomGroup: 6, atomRank: 2)
!1243 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 160, column: 6)
!1244 = !DILocation(line: 160, column: 8, scope: !1243, atomGroup: 6, atomRank: 1)
!1245 = !DILocation(line: 160, column: 11, scope: !1243)
!1246 = !DILocation(line: 160, column: 11, scope: !1243, atomGroup: 7, atomRank: 2)
!1247 = !DILocation(line: 160, column: 8, scope: !1243, atomGroup: 7, atomRank: 1)
!1248 = !DILocation(line: 161, column: 37, scope: !1219)
!1249 = !DILocation(line: 161, column: 21, scope: !1219, atomGroup: 9, atomRank: 2)
!1250 = !DILocation(line: 161, column: 49, scope: !1251, atomGroup: 10, atomRank: 2)
!1251 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 161, column: 48)
!1252 = !DILocation(line: 161, column: 48, scope: !1251, atomGroup: 10, atomRank: 1)
!1253 = !DILocation(line: 162, column: 8, scope: !1219)
!1254 = !DILocation(line: 162, column: 17, scope: !1219, atomGroup: 13, atomRank: 1)
!1255 = !DILocation(line: 163, column: 10, scope: !1256, atomGroup: 15, atomRank: 2)
!1256 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 163, column: 6)
!1257 = !DILocation(line: 163, column: 10, scope: !1256, atomGroup: 15, atomRank: 1)
!1258 = !DILocation(line: 162, column: 14, scope: !1219, atomGroup: 13, atomRank: 2)
!1259 = !DILocation(line: 164, column: 6, scope: !1219)
!1260 = !DILocation(line: 164, column: 6, scope: !1219, atomGroup: 17, atomRank: 2)
!1261 = !DILocation(line: 165, column: 10, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 165, column: 6)
!1263 = !DILocation(line: 165, column: 7, scope: !1262, atomGroup: 18, atomRank: 2)
!1264 = !DILocation(line: 165, column: 17, scope: !1262, atomGroup: 18, atomRank: 1)
!1265 = !DILocation(line: 165, column: 30, scope: !1262)
!1266 = !DILocation(line: 165, column: 52, scope: !1262)
!1267 = !DILocation(line: 165, column: 62, scope: !1262)
!1268 = !DILocation(line: 0, scope: !366, inlinedAt: !1269)
!1269 = distinct !DILocation(line: 165, column: 59, scope: !1262)
!1270 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1269, atomGroup: 1, atomRank: 2)
!1271 = !DILocation(line: 165, column: 57, scope: !1262, atomGroup: 20, atomRank: 2)
!1272 = !DILocation(line: 165, column: 66, scope: !1262, atomGroup: 20, atomRank: 1)
!1273 = !DILocation(line: 165, column: 90, scope: !1262)
!1274 = !DILocation(line: 0, scope: !366, inlinedAt: !1275)
!1275 = distinct !DILocation(line: 165, column: 99, scope: !1262)
!1276 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1275)
!1277 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1275, atomGroup: 1, atomRank: 2)
!1278 = !DILocation(line: 165, column: 97, scope: !1262, atomGroup: 21, atomRank: 2)
!1279 = !DILocation(line: 165, column: 66, scope: !1262, atomGroup: 21, atomRank: 1)
!1280 = !DILocation(line: 165, column: 110, scope: !1262, atomGroup: 22, atomRank: 1)
!1281 = !DILocation(line: 166, column: 10, scope: !1282)
!1282 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 166, column: 6)
!1283 = !DILocation(line: 165, column: 107, scope: !1262)
!1284 = !DILocation(line: 166, column: 7, scope: !1282, atomGroup: 23, atomRank: 2)
!1285 = !DILocation(line: 166, column: 6, scope: !1282, atomGroup: 23, atomRank: 1)
!1286 = !DILocation(line: 166, column: 19, scope: !1287)
!1287 = distinct !DILexicalBlock(scope: !1282, file: !20, line: 166, column: 18)
!1288 = !DILocation(line: 166, column: 52, scope: !1287, atomGroup: 24, atomRank: 1)
!1289 = !DILocation(line: 166, column: 67, scope: !1287)
!1290 = !DILocation(line: 0, scope: !366, inlinedAt: !1291)
!1291 = distinct !DILocation(line: 166, column: 64, scope: !1287)
!1292 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1291, atomGroup: 1, atomRank: 2)
!1293 = !DILocation(line: 166, column: 58, scope: !1287)
!1294 = !DILocation(line: 166, column: 63, scope: !1287, atomGroup: 25, atomRank: 1)
!1295 = !DILocation(line: 0, scope: !366, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 166, column: 83, scope: !1287)
!1297 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1296)
!1298 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1296, atomGroup: 1, atomRank: 2)
!1299 = !DILocation(line: 166, column: 75, scope: !1287)
!1300 = !DILocation(line: 166, column: 82, scope: !1287, atomGroup: 26, atomRank: 1)
!1301 = !DILocation(line: 0, scope: !366, inlinedAt: !1302)
!1302 = distinct !DILocation(line: 166, column: 97, scope: !1287)
!1303 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1302)
!1304 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1302, atomGroup: 1, atomRank: 2)
!1305 = !DILocation(line: 166, column: 94, scope: !1287)
!1306 = !DILocation(line: 166, column: 96, scope: !1287, atomGroup: 27, atomRank: 1)
!1307 = !DILocation(line: 0, scope: !366, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 166, column: 117, scope: !1287)
!1309 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1308)
!1310 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1308, atomGroup: 1, atomRank: 2)
!1311 = !DILocation(line: 166, column: 111, scope: !1287)
!1312 = !DILocation(line: 166, column: 116, scope: !1287, atomGroup: 28, atomRank: 1)
!1313 = !DILocation(line: 0, scope: !366, inlinedAt: !1314)
!1314 = distinct !DILocation(line: 166, column: 134, scope: !1287)
!1315 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1314)
!1316 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1314, atomGroup: 1, atomRank: 2)
!1317 = !DILocation(line: 166, column: 131, scope: !1287)
!1318 = !DILocation(line: 166, column: 133, scope: !1287, atomGroup: 29, atomRank: 1)
!1319 = !DILocation(line: 0, scope: !366, inlinedAt: !1320)
!1320 = distinct !DILocation(line: 166, column: 154, scope: !1287)
!1321 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1320)
!1322 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1320, atomGroup: 1, atomRank: 2)
!1323 = !DILocation(line: 166, column: 148, scope: !1287)
!1324 = !DILocation(line: 166, column: 153, scope: !1287, atomGroup: 30, atomRank: 1)
!1325 = !DILocation(line: 0, scope: !366, inlinedAt: !1326)
!1326 = distinct !DILocation(line: 166, column: 174, scope: !1287)
!1327 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1326)
!1328 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1326, atomGroup: 1, atomRank: 2)
!1329 = !DILocation(line: 166, column: 168, scope: !1287)
!1330 = !DILocation(line: 166, column: 173, scope: !1287, atomGroup: 31, atomRank: 1)
!1331 = !DILocation(line: 0, scope: !366, inlinedAt: !1332)
!1332 = distinct !DILocation(line: 166, column: 197, scope: !1287)
!1333 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1332)
!1334 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1332, atomGroup: 1, atomRank: 2)
!1335 = !DILocation(line: 166, column: 188, scope: !1287)
!1336 = !DILocation(line: 166, column: 196, scope: !1287, atomGroup: 32, atomRank: 1)
!1337 = !DILocation(line: 0, scope: !366, inlinedAt: !1338)
!1338 = distinct !DILocation(line: 166, column: 220, scope: !1287)
!1339 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1338)
!1340 = !DILocation(line: 75, column: 12, scope: !366, inlinedAt: !1338, atomGroup: 1, atomRank: 2)
!1341 = !DILocation(line: 166, column: 211, scope: !1287)
!1342 = !DILocation(line: 166, column: 219, scope: !1287, atomGroup: 33, atomRank: 1)
!1343 = !DILocation(line: 166, column: 239, scope: !1287, atomGroup: 34, atomRank: 2)
!1344 = !DILocation(line: 166, column: 234, scope: !1287)
!1345 = !DILocation(line: 166, column: 238, scope: !1287, atomGroup: 34, atomRank: 1)
!1346 = !DILocation(line: 166, column: 269, scope: !1287)
!1347 = !DILocation(line: 166, column: 281, scope: !1287, atomGroup: 36, atomRank: 1)
!1348 = !DILocation(line: 166, column: 255, scope: !1287)
!1349 = !DILocation(line: 166, column: 265, scope: !1287, atomGroup: 35, atomRank: 1)
!1350 = !DILocation(line: 166, column: 297, scope: !1287)
!1351 = !DILocation(line: 166, column: 341, scope: !1287)
!1352 = !DILocation(line: 166, column: 323, scope: !1287)
!1353 = !DILocation(line: 166, column: 285, scope: !1287)
!1354 = !DILocation(line: 166, column: 349, scope: !1287)
!1355 = !DILocation(line: 167, column: 16, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 167, column: 6)
!1357 = !DILocation(line: 167, column: 10, scope: !1356, atomGroup: 37, atomRank: 2)
!1358 = !DILocation(line: 167, column: 10, scope: !1356, atomGroup: 37, atomRank: 1)
!1359 = !DILocation(line: 167, column: 41, scope: !1356, atomGroup: 38, atomRank: 2)
!1360 = !DILocation(line: 167, column: 41, scope: !1356, atomGroup: 38, atomRank: 1)
!1361 = !DILocation(line: 167, column: 27, scope: !1356)
!1362 = !DILocation(line: 168, column: 25, scope: !1219)
!1363 = !DILocation(line: 168, column: 3, scope: !1219)
!1364 = !DILocation(line: 169, column: 17, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !20, line: 169, column: 3)
!1366 = distinct !DILexicalBlock(scope: !1219, file: !20, line: 169, column: 3)
!1367 = !DILocation(line: 169, column: 12, scope: !1365, atomGroup: 98, atomRank: 1)
!1368 = !DILocation(line: 169, column: 3, scope: !1366, atomGroup: 99, atomRank: 1)
!1369 = !DILocation(line: 169, column: 73, scope: !1365)
!1370 = !DILocation(line: 169, column: 82, scope: !1365)
!1371 = !DILocation(line: 169, column: 45, scope: !1365, atomGroup: 42, atomRank: 2)
!1372 = !DILocation(line: 169, column: 31, scope: !1365)
!1373 = !DILocation(line: 169, column: 44, scope: !1365, atomGroup: 42, atomRank: 1)
!1374 = !DILocation(line: 169, column: 28, scope: !1365, atomGroup: 43, atomRank: 2)
!1375 = !DILocation(line: 169, column: 12, scope: !1365, atomGroup: 40, atomRank: 1)
!1376 = !DILocation(line: 169, column: 3, scope: !1366, atomGroup: 41, atomRank: 1)
!1377 = distinct !{!1377, !1378, !1379}
!1378 = !DILocation(line: 169, column: 3, scope: !1366)
!1379 = !DILocation(line: 169, column: 89, scope: !1366)
!1380 = !DILocation(line: 170, column: 2, scope: !1220)
!1381 = !DILocation(line: 158, column: 23, scope: !1220, atomGroup: 45, atomRank: 2)
!1382 = !DILocation(line: 158, column: 11, scope: !1220, atomGroup: 3, atomRank: 1)
!1383 = !DILocation(line: 158, column: 2, scope: !1221, atomGroup: 4, atomRank: 1)
!1384 = distinct !{!1384, !1385, !1386}
!1385 = !DILocation(line: 158, column: 2, scope: !1221)
!1386 = !DILocation(line: 170, column: 2, scope: !1221)
!1387 = !DILocation(line: 171, column: 1, scope: !1212, atomGroup: 47, atomRank: 1)
!1388 = !DISubprogram(name: "memcpy", scope: !534, file: !534, line: 50, type: !1389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1389 = !DISubroutineType(types: !1390)
!1390 = !{!224, !1391, !1392, !537}
!1391 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !224)
!1392 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1393)
!1393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1394, size: 64)
!1394 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1395 = distinct !DISubprogram(name: "PortPanels_Read", scope: !20, file: !20, line: 268, type: !1396, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1398, keyInstructions: true)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{!10, !203}
!1398 = !{!1399, !1400, !1401, !1402}
!1399 = !DILocalVariable(name: "out", arg: 1, scope: !1395, file: !20, line: 268, type: !203)
!1400 = !DILocalVariable(name: "a", scope: !1395, file: !20, line: 270, type: !36)
!1401 = !DILocalVariable(name: "b", scope: !1395, file: !20, line: 270, type: !36)
!1402 = !DILocalVariable(name: "tries", scope: !1395, file: !20, line: 271, type: !10)
!1403 = !DILocation(line: 0, scope: !1395)
!1404 = !DILocation(line: 269, column: 10, scope: !1405, atomGroup: 1, atomRank: 2)
!1405 = distinct !DILexicalBlock(scope: !1395, file: !20, line: 269, column: 9)
!1406 = !DILocation(line: 269, column: 10, scope: !1405, atomGroup: 2, atomRank: 2)
!1407 = !DILocation(line: 269, column: 9, scope: !1405, atomGroup: 2, atomRank: 1)
!1408 = !DILocation(line: 269, column: 47, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1405, file: !20, line: 269, column: 45)
!1410 = !DILocation(line: 269, column: 75, scope: !1409, atomGroup: 3, atomRank: 1)
!1411 = !DILocation(line: 273, column: 10, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !1395, file: !20, line: 273, column: 9)
!1413 = !DILocation(line: 273, column: 9, scope: !1412, atomGroup: 4, atomRank: 1)
!1414 = !DILocation(line: 277, column: 13, scope: !1415, atomGroup: 10, atomRank: 2)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !20, line: 276, column: 42)
!1416 = distinct !DILexicalBlock(scope: !1417, file: !20, line: 276, column: 5)
!1417 = distinct !DILexicalBlock(scope: !1395, file: !20, line: 276, column: 5)
!1418 = !DILocation(line: 278, column: 15, scope: !1419)
!1419 = distinct !DILexicalBlock(scope: !1415, file: !20, line: 278, column: 13)
!1420 = !DILocation(line: 278, column: 15, scope: !1419, atomGroup: 11, atomRank: 2)
!1421 = !DILocation(line: 278, column: 15, scope: !1419, atomGroup: 11, atomRank: 1)
!1422 = !DILocation(line: 281, column: 9, scope: !1415)
!1423 = !DILocation(line: 282, column: 9, scope: !1415)
!1424 = !DILocation(line: 283, column: 13, scope: !1415, atomGroup: 14, atomRank: 2)
!1425 = !DILocation(line: 284, column: 15, scope: !1426, atomGroup: 15, atomRank: 2)
!1426 = distinct !DILexicalBlock(scope: !1415, file: !20, line: 284, column: 13)
!1427 = !DILocation(line: 284, column: 15, scope: !1426, atomGroup: 15, atomRank: 1)
!1428 = !DILocation(line: 276, column: 38, scope: !1416, atomGroup: 17, atomRank: 2)
!1429 = !DILocation(line: 276, column: 27, scope: !1416, atomGroup: 7, atomRank: 1)
!1430 = !DILocation(line: 276, column: 5, scope: !1417, atomGroup: 8, atomRank: 1)
!1431 = distinct !{!1431, !1432, !1433}
!1432 = !DILocation(line: 276, column: 5, scope: !1417)
!1433 = !DILocation(line: 287, column: 5, scope: !1417)
!1434 = !DILocation(line: 289, column: 1, scope: !1395, atomGroup: 20, atomRank: 1)
!1435 = !DISubprogram(name: "BtlChar_FindBySide", scope: !20, file: !20, line: 45, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{!781, !10}
!1438 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !20, file: !20, line: 46, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1439 = !DISubroutineType(types: !1440)
!1440 = !{!10, !10}
!1441 = !DISubprogram(name: "BtlChar_TestFlag", scope: !20, file: !20, line: 47, type: !1442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1442 = !DISubroutineType(types: !1443)
!1443 = !{!10, !781, !36}
!1444 = !DISubprogram(name: "Port_Beta8PortraitFileId", scope: !1445, file: !1445, line: 15, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1445 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/src")
!1446 = !DISubroutineType(types: !1447)
!1447 = !{!10, !10, !10}
!1448 = !DISubprogram(name: "Port_FilePath", scope: !20, file: !20, line: 50, type: !1449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{!10, !10, !10, !1451, !1453, !10}
!1451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1452, size: 64)
!1452 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !31)
!1453 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!1454 = !DISubprogram(name: "Port_ModHudViewCount", scope: !20, file: !20, line: 149, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1455 = !DISubprogram(name: "Port_QuadMode", scope: !20, file: !20, line: 149, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "BtlChar_GetCount", scope: !20, file: !20, line: 148, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubprogram(name: "Port_HudPartFighter", scope: !20, file: !20, line: 149, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1458 = !DISubprogram(name: "Port_CamTarget", scope: !20, file: !20, line: 149, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1459 = !DISubprogram(name: "Port_TakeoverHud", scope: !20, file: !20, line: 200, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubprogram(name: "Port_StoryActive", scope: !20, file: !20, line: 200, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1461 = !DISubprogram(name: "BtlChar_Get", scope: !20, file: !20, line: 146, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1462 = !DISubprogram(name: "Port_Team", scope: !20, file: !20, line: 148, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubprogram(name: "Port_FightConsumed", scope: !20, file: !20, line: 148, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1464 = !DISubprogram(name: "BtlMember_GetActive", scope: !20, file: !20, line: 147, type: !1465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1465 = !DISubroutineType(types: !1466)
!1466 = !{!781, !781}
!1467 = !DISubprogram(name: "Port_TargetHuman", scope: !20, file: !20, line: 148, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = !DISubprogram(name: "Port_FusionClockSeconds", scope: !20, file: !20, line: 148, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1469 = !DISubprogram(name: "Port_FusionControlPads", scope: !20, file: !20, line: 208, type: !1470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1470 = !DISubroutineType(types: !1471)
!1471 = !{!10, !10, !327, !327}
!1472 = !DISubprogram(name: "Port_FusionControlSeconds", scope: !20, file: !20, line: 208, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1473 = distinct !DISubprogram(name: "snprintf", scope: !1474, file: !1474, line: 437, type: !1475, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1477, keyInstructions: true)
!1474 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!1475 = !DISubroutineType(cc: DW_CC_nocall, types: !1476)
!1476 = !{!10, !1453, !537, !1451, null}
!1477 = !{!1478, !1479, !1480, !1481, !1482}
!1478 = !DILocalVariable(name: "__stream", arg: 1, scope: !1473, file: !1474, line: 437, type: !1453)
!1479 = !DILocalVariable(name: "__n", arg: 2, scope: !1473, file: !1474, line: 437, type: !537)
!1480 = !DILocalVariable(name: "__format", arg: 3, scope: !1473, file: !1474, line: 437, type: !1451)
!1481 = !DILocalVariable(name: "__retval", scope: !1473, file: !1474, line: 439, type: !10)
!1482 = !DILocalVariable(name: "__local_argv", scope: !1473, file: !1474, line: 440, type: !1483)
!1483 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !20, baseType: !1453)
!1484 = distinct !DIAssignID()
!1485 = !DILocation(line: 0, scope: !1473)
!1486 = !DILocation(line: 440, column: 3, scope: !1473)
!1487 = !DILocation(line: 440, column: 35, scope: !1473)
!1488 = !DILocation(line: 441, column: 58, scope: !1473)
!1489 = !DILocation(line: 441, column: 14, scope: !1473, atomGroup: 1, atomRank: 2)
!1490 = !DILocation(line: 442, column: 3, scope: !1473)
!1491 = !DILocation(line: 444, column: 1, scope: !1473)
!1492 = !DILocation(line: 443, column: 3, scope: !1473, atomGroup: 3, atomRank: 1)
!1493 = !DISubprogram(name: "Port_CharaName", scope: !20, file: !20, line: 151, type: !1494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{!1451, !10}
!1496 = !DISubprogram(name: "Port_ReviveHud", scope: !20, file: !20, line: 211, type: !1497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{null, !10, !327, !327, !327, !327}
!1499 = !DISubprogram(name: "Port_AssistHud", scope: !20, file: !20, line: 212, type: !1500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1500 = !DISubroutineType(types: !1501)
!1501 = !{null, !10, !327, !327, !327}
!1502 = !DISubprogram(name: "Port_FusionReadyMask", scope: !20, file: !20, line: 213, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1503 = !DISubroutineType(types: !1504)
!1504 = !{!10, !781}
!1505 = !DISubprogram(name: "Port_FusionConsentHud", scope: !20, file: !20, line: 213, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubprogram(name: "Port_FusionClockProgress", scope: !20, file: !20, line: 213, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !20, file: !20, line: 150, type: !1508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1508 = !DISubroutineType(types: !1509)
!1509 = !{null, !10, !10, !1510}
!1510 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 64)
!1511 = !DISubprogram(name: "Port_ModHudProject", scope: !20, file: !20, line: 149, type: !1512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{!10, !10, !1510, !327, !327}
!1514 = !DISubprogram(name: "__mingw_vsnprintf", scope: !1474, file: !1474, line: 163, type: !1515, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1515 = !DISubroutineType(types: !1516)
!1516 = !{!10, !1517, !537, !1518, !1519}
!1517 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1453)
!1518 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1451)
!1519 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !1520, line: 31, baseType: !1521)
!1520 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!1521 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1520, line: 24, baseType: !1483)
!1522 = !DISubprogram(name: "Port_Setting", scope: !20, file: !20, line: 173, type: !1523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1523 = !DISubroutineType(types: !1524)
!1524 = !{!10, !1451, !10}
!1525 = !DISubprogram(name: "Port_NetActive", scope: !20, file: !20, line: 173, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1526 = !DISubprogram(name: "BattleReplay_IsActive", scope: !20, file: !20, line: 173, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1527 = !DISubprogram(name: "Port_cosf", scope: !1528, file: !1528, line: 6, type: !1529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1528 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!1529 = !DISubroutineType(types: !1530)
!1530 = !{!12, !12}
!1531 = !DISubprogram(name: "Port_sinf", scope: !1528, file: !1528, line: 5, type: !1529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1532 = !DISubprogram(name: "BtlChar_FrameMod", scope: !20, file: !20, line: 173, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1533 = !DISubprogram(name: "Port_StoryNoRevive", scope: !20, file: !20, line: 185, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1534 = !DISubprogram(name: "Port_StorySceneParked", scope: !20, file: !20, line: 185, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1535 = !DISubprogram(name: "Port_FusionConsumedActor", scope: !20, file: !20, line: 185, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1536 = !DISubprogram(name: "Port_TagTourActive", scope: !20, file: !20, line: 186, type: !776, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1537 = !DISubprogram(name: "BtlCtrl_TestFlag7", scope: !20, file: !20, line: 186, type: !1439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1538 = !DISubprogram(name: "BtlChar_GetPos", scope: !20, file: !20, line: 174, type: !1539, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1539 = !DISubroutineType(types: !1540)
!1540 = !{!224, !224}
!1541 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !20, file: !20, line: 174, type: !1542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1542 = !DISubroutineType(types: !1543)
!1543 = !{!12, !10}
!1544 = !DISubprogram(name: "Port_FusionPartnerInfo", scope: !20, file: !20, line: 155, type: !1545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1545 = !DISubroutineType(types: !1546)
!1546 = !{!10, !224, !327, !327, !327}
!1547 = !DISubprogram(name: "BtlMember_Get", scope: !20, file: !20, line: 156, type: !1548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1548 = !DISubroutineType(types: !1549)
!1549 = !{!224, !224, !10}
!1550 = !DISubprogram(name: "Port_DefuseLight", scope: !20, file: !20, line: 224, type: !1551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1551 = !DISubroutineType(types: !1552)
!1552 = !{!10, !781, !327, !327}
!1553 = !DISubprogram(name: "Port_DefuseCrack", scope: !20, file: !20, line: 224, type: !1554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = !DISubroutineType(types: !1555)
!1555 = !{!10, !781, !10, !327, !10}
