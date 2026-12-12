; ModuleID = '/src/src/sys/gfx.c'
source_filename = "/src/src/sys/gfx.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }

@gGfx = external global %struct.Gfx, align 8
@gSaveData = external local_unnamed_addr global i32, align 4
@__const.Gfx_Init.pkt = private unnamed_addr constant [12 x i64] [i64 1152921504606879749, i64 14, i64 0, i64 73, i64 0, i64 34, i64 0, i64 69, i64 0, i64 8, i64 0, i64 9], align 16
@gBattleProf = external global [0 x i8], align 1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_InitDrawEnv() local_unnamed_addr #0 !dbg !38 {
  tail call void @sceGsResetGraph(i16 noundef 0, i16 noundef 1, i16 noundef 2, i16 noundef 0) #7, !dbg !42
  %1 = tail call i32 @sceGsSetDefDBuff(ptr noundef nonnull @gGfx, i16 noundef 0, i16 noundef 512, i16 noundef 448, i16 noundef 3, i16 noundef 49, i16 noundef 1) #7, !dbg !43
  store i64 1912631296, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 272), align 8, !dbg !44
  store i64 2382401536, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 288), align 8, !dbg !45
  store i64 4575657221408423936, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 256), align 8, !dbg !46
  store i64 125344325595136, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 128), align 8, !dbg !47
  store i64 125819314623152128, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 144), align 8, !dbg !48
  store i64 822083808, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 112), align 8, !dbg !49
  store i64 1912631296, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 512), align 8, !dbg !50
  store i64 2382401536, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 528), align 8, !dbg !51
  store i64 4575657221408423936, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 496), align 8, !dbg !52
  store i64 4096, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 16), align 8, !dbg !53
  store i64 524288, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 96), align 8, !dbg !54
  store i64 4208, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 56), align 8, !dbg !55
  store i64 524400, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 336), align 8, !dbg !56
  store i64 125344325595136, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 368), align 8, !dbg !57
  store i64 125819314623152128, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 384), align 8, !dbg !58
  store i64 822083808, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 352), align 8, !dbg !59
  tail call void @FlushCache(i32 noundef 0) #7, !dbg !60
  ret void, !dbg !61
}

; Function Attrs: noimplicitfloat
declare !dbg !62 dso_local void @sceGsResetGraph(i16 noundef, i16 noundef, i16 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !68 dso_local i32 @sceGsSetDefDBuff(ptr noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !127 dso_local void @FlushCache(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_SyncField() local_unnamed_addr #0 !dbg !130 {
  %1 = tail call i32 @sceGsSyncV(i32 noundef 0) #7, !dbg !131
  %2 = icmp eq i32 %1, 0, !dbg !132
  %3 = zext i1 %2 to i32, !dbg !133
  store i32 %3, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 560), align 8, !dbg !134
  ret void, !dbg !135
}

; Function Attrs: noimplicitfloat
declare !dbg !136 dso_local i32 @sceGsSyncV(i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gfx_SetDisplayRegs(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !139 {
    #dbg_value(i32 %0, !143, !DIExpression(), !279)
    #dbg_value(i32 %1, !144, !DIExpression(), !279)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !280
    #dbg_value(ptr addrspace(271) %3, !145, !DIExpression(), !279)
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !281
  %5 = and i32 %4, 1, !dbg !282
    #dbg_value(i32 %5, !273, !DIExpression(), !279)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5792, !dbg !283
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !283
  %8 = shl nsw i32 %7, 1, !dbg !284
    #dbg_value(i32 %8, !274, !DIExpression(), !279)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5788, !dbg !285
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !285
  %11 = shl nsw i32 %10, 2, !dbg !286
  %12 = add nsw i32 %11, 636, !dbg !287
    #dbg_value(i32 %12, !275, !DIExpression(), !279)
    #dbg_value(i64 7874698016718848, !276, !DIExpression(), !279)
  %13 = sext i32 %12 to i64, !dbg !288
  %14 = add nsw i32 %8, 50, !dbg !289
  %15 = sext i32 %14 to i64, !dbg !290
  %16 = shl nsw i64 %15, 12, !dbg !291
  %17 = or i64 %16, %13, !dbg !292
  %18 = or i64 %17, 7874698016718848, !dbg !292
    #dbg_value(i64 %18, !277, !DIExpression(), !279)
  %19 = add nsw i32 %8, 51, !dbg !293
  %20 = sext i32 %19 to i64, !dbg !294
  %21 = shl nsw i64 %20, 12, !dbg !295
  %22 = or i64 %21, %13, !dbg !296
  %23 = or i64 %22, 7874698016718848, !dbg !296
    #dbg_value(i64 %23, !278, !DIExpression(), !279)
  %24 = and i32 %1, 1, !dbg !297
  %25 = icmp eq i32 %24, 0, !dbg !298
  %26 = select i1 %25, i64 65315, i64 32547, !dbg !299
  store volatile i64 %26, ptr addrspace(271) inttoptr (i32 301989888 to ptr addrspace(271)), align 33554432, !dbg !300
  %27 = icmp eq i32 %5, 0, !dbg !301
  %28 = select i1 %27, i64 4208, i64 4096, !dbg !302
  store volatile i64 %28, ptr addrspace(271) inttoptr (i32 301990032 to ptr addrspace(271)), align 16, !dbg !303
  store volatile i64 %18, ptr addrspace(271) inttoptr (i32 301990048 to ptr addrspace(271)), align 32, !dbg !304
  store volatile i64 %28, ptr addrspace(271) inttoptr (i32 301990000 to ptr addrspace(271)), align 16, !dbg !305
  store volatile i64 %23, ptr addrspace(271) inttoptr (i32 301990016 to ptr addrspace(271)), align 128, !dbg !306
  store volatile i64 0, ptr addrspace(271) inttoptr (i32 301990096 to ptr addrspace(271)), align 16, !dbg !307
  ret void, !dbg !308
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_Init() local_unnamed_addr #0 !dbg !309 {
  %1 = alloca %struct.sceGsDBuff, align 8, !DIAssignID !316
    #dbg_assign(i1 poison, !311, !DIExpression(), !316, ptr %1, !DIExpression(), !317)
  %2 = alloca [12 x i64], align 16, !DIAssignID !318
    #dbg_assign(i1 poison, !312, !DIExpression(), !318, ptr %2, !DIExpression(), !317)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !319
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !320
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %2, ptr noundef nonnull align 16 dereferenceable(96) @__const.Gfx_Init.pkt, i64 96, i1 false), !dbg !321, !DIAssignID !322
    #dbg_assign(i1 poison, !312, !DIExpression(), !322, ptr %2, !DIExpression(), !317)
  %3 = tail call ptr @memset(ptr noundef nonnull @gGfx, i32 noundef 0, i32 noundef 592) #7, !dbg !323
  tail call void @sceGsResetPath() #7, !dbg !324
  tail call void @sceGsResetGraph(i16 noundef 0, i16 noundef 1, i16 noundef 2, i16 noundef 1) #7, !dbg !325
  %4 = ptrtoint ptr %2 to i64, !dbg !326
  %5 = trunc i64 %4 to i32, !dbg !326
  call void @Dma_SendGif(i32 noundef %5, i32 noundef 6) #7, !dbg !327
  call void @sceGsResetGraph(i16 noundef 0, i16 noundef 1, i16 noundef 2, i16 noundef 1) #7, !dbg !328
  %6 = call i32 @sceGsSetDefDBuff(ptr noundef nonnull %1, i16 noundef 0, i16 noundef 640, i16 noundef 448, i16 noundef 2, i16 noundef 49, i16 noundef 1) #7, !dbg !329
  call void @FlushCache(i32 noundef 0) #7, !dbg !330
  %7 = call i32 @sceGsSyncV(i32 noundef 0) #7, !dbg !331
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !332
  %9 = call i32 @sceGsPutDrawEnv(ptr noundef nonnull %8) #7, !dbg !333
  %10 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !334
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !335
  %12 = call i32 @sceGsPutDrawEnv(ptr noundef nonnull %11) #7, !dbg !336
  %13 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !337
  %14 = call i32 @sceGsSyncV(i32 noundef 0) #7, !dbg !338
  %15 = icmp eq i32 %14, 0, !dbg !340
  %16 = zext i1 %15 to i32, !dbg !341
  store i32 %16, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 560), align 8, !dbg !342
  call void @sceGsResetGraph(i16 noundef 0, i16 noundef 1, i16 noundef 2, i16 noundef 0) #7, !dbg !343
  %17 = call i32 @sceGsSetDefDBuff(ptr noundef nonnull @gGfx, i16 noundef 0, i16 noundef 512, i16 noundef 448, i16 noundef 3, i16 noundef 49, i16 noundef 1) #7, !dbg !345
  store i64 1912631296, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 272), align 8, !dbg !346
  store i64 2382401536, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 288), align 8, !dbg !347
  store i64 4575657221408423936, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 256), align 8, !dbg !348
  store i64 125344325595136, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 128), align 8, !dbg !349
  store i64 125819314623152128, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 144), align 8, !dbg !350
  store i64 822083808, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 112), align 8, !dbg !351
  store i64 1912631296, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 512), align 8, !dbg !352
  store i64 2382401536, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 528), align 8, !dbg !353
  store i64 4575657221408423936, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 496), align 8, !dbg !354
  store i64 4096, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 16), align 8, !dbg !355
  store i64 524288, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 96), align 8, !dbg !356
  store i64 4208, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 56), align 8, !dbg !357
  store i64 524400, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 336), align 8, !dbg !358
  store i64 125344325595136, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 368), align 8, !dbg !359
  store i64 125819314623152128, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 384), align 8, !dbg !360
  store i64 822083808, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 352), align 8, !dbg !361
  call void @FlushCache(i32 noundef 0) #7, !dbg !362
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !363
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !363
  ret void, !dbg !364
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !365 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @sceGsResetPath() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local void @Dma_SendGif(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local i32 @sceGsPutDrawEnv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !377 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_BeginFrame() local_unnamed_addr #0 !dbg !380 {
  tail call void @Dbg_BeginFrame() #7, !dbg !381
  tail call void @BtlObj_RebuildTable() #7, !dbg !382
  tail call void @Fade_UpdateAll() #7, !dbg !383
  ret void, !dbg !384
}

; Function Attrs: noimplicitfloat
declare !dbg !385 dso_local void @Dbg_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !387 dso_local void @BtlObj_RebuildTable() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !388 dso_local void @Fade_UpdateAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_EndFrame(i32 noundef %0) local_unnamed_addr #0 !dbg !389 {
    #dbg_value(i32 %0, !391, !DIExpression(), !392)
  tail call void @Fade_DrawScreen() #7, !dbg !393
  tail call void @PortQuit_Draw(i32 noundef %0) #7, !dbg !394
  tail call void @FontIcon_Tick(i32 noundef %0) #7, !dbg !395
  tail call void @PadWatch_Update() #7, !dbg !396
  tail call void @PadWatch_Draw() #7, !dbg !397
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272896) #7, !dbg !398
  tail call void @Dbg_EndFrame() #7, !dbg !399
  tail call void @Vu0_CheckState() #7, !dbg !400
  %2 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !401
  tail call void @Vsync_Wait(i32 noundef %0) #7, !dbg !402
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !403
  %4 = add nsw i32 %3, 1, !dbg !404
  store i32 %4, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !405
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 560), align 8, !dbg !406
  %6 = icmp eq i32 %5, 0, !dbg !407
  %7 = zext i1 %6 to i32, !dbg !408
  store i32 %7, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 560), align 8, !dbg !409
  tail call void @sceGsSwapDBuff(ptr noundef nonnull @gGfx, i32 noundef %4) #7, !dbg !410
    #dbg_value(i32 poison, !143, !DIExpression(), !411)
    #dbg_value(i32 1, !144, !DIExpression(), !411)
  %8 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !413
    #dbg_value(ptr addrspace(271) %8, !145, !DIExpression(), !411)
  %9 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !414
  %10 = and i32 %9, 1, !dbg !415
    #dbg_value(i32 %10, !273, !DIExpression(), !411)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5792, !dbg !416
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !416
  %13 = shl nsw i32 %12, 1, !dbg !417
    #dbg_value(i32 %13, !274, !DIExpression(), !411)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5788, !dbg !418
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !418
  %16 = shl nsw i32 %15, 2, !dbg !419
  %17 = add nsw i32 %16, 636, !dbg !420
    #dbg_value(i32 %17, !275, !DIExpression(), !411)
    #dbg_value(i64 7874698016718848, !276, !DIExpression(), !411)
  %18 = sext i32 %17 to i64, !dbg !421
  %19 = add nsw i32 %13, 50, !dbg !422
  %20 = sext i32 %19 to i64, !dbg !423
  %21 = shl nsw i64 %20, 12, !dbg !424
  %22 = or i64 %21, %18, !dbg !425
  %23 = or i64 %22, 7874698016718848, !dbg !425
    #dbg_value(i64 %23, !277, !DIExpression(), !411)
  %24 = add nsw i32 %13, 51, !dbg !426
  %25 = sext i32 %24 to i64, !dbg !427
  %26 = shl nsw i64 %25, 12, !dbg !428
  %27 = or i64 %26, %18, !dbg !429
  %28 = or i64 %27, 7874698016718848, !dbg !429
    #dbg_value(i64 %28, !278, !DIExpression(), !411)
  store volatile i64 32547, ptr addrspace(271) inttoptr (i32 301989888 to ptr addrspace(271)), align 33554432, !dbg !430
  %29 = icmp eq i32 %10, 0, !dbg !431
  %30 = select i1 %29, i64 4208, i64 4096, !dbg !432
  store volatile i64 %30, ptr addrspace(271) inttoptr (i32 301990032 to ptr addrspace(271)), align 16, !dbg !433
  store volatile i64 %23, ptr addrspace(271) inttoptr (i32 301990048 to ptr addrspace(271)), align 32, !dbg !434
  store volatile i64 %30, ptr addrspace(271) inttoptr (i32 301990000 to ptr addrspace(271)), align 16, !dbg !435
  store volatile i64 %28, ptr addrspace(271) inttoptr (i32 301990016 to ptr addrspace(271)), align 128, !dbg !436
  store volatile i64 0, ptr addrspace(271) inttoptr (i32 301990096 to ptr addrspace(271)), align 16, !dbg !437
  %31 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !438
  ret void, !dbg !439
}

; Function Attrs: noimplicitfloat
declare !dbg !440 dso_local void @Fade_DrawScreen() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local void @PortQuit_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local void @FontIcon_Tick(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !445 dso_local void @PadWatch_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local void @PadWatch_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local void @Dbg_ProfColor(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !450 dso_local void @Dbg_EndFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !451 dso_local void @Vu0_CheckState() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local void @Vsync_Wait(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !456 dso_local void @sceGsSwapDBuff(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Gfx_Stub102118() local_unnamed_addr #5 !dbg !459 {
  ret i32 1, !dbg !462
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_ClearScreen(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !463 {
    #dbg_value(i32 %0, !467, !DIExpression(), !469)
    #dbg_value(i32 %1, !468, !DIExpression(), !469)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !470
  %4 = and i32 %3, 1, !dbg !471
  %5 = icmp eq i32 %4, 0, !dbg !472
  %6 = select i1 %5, i32 112, i32 0, !dbg !472
  tail call void @Dma_AddFrame(i32 noundef %6, i32 noundef 8, i32 noundef %0) #7, !dbg !473
  tail call void @Dma_AddScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #7, !dbg !474
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #7, !dbg !475
  tail call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef %1) #7, !dbg !476
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #7, !dbg !477
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !478
  %8 = and i32 %7, 1, !dbg !479
  %9 = icmp eq i32 %8, 0, !dbg !480
  %10 = select i1 %9, i32 112, i32 0, !dbg !480
  tail call void @Dma_AddFrame(i32 noundef %10, i32 noundef 8, i32 noundef 0) #7, !dbg !481
  ret void, !dbg !482
}

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local void @Dma_AddFrame(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local void @Dma_AddScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local void @Dma_AddFillRect(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #0 !dbg !493 {
  %1 = tail call ptr @Dma_BeginDirect() #7, !dbg !496
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !497
    #dbg_value(ptr addrspace(271) %2, !495, !DIExpression(), !498)
    #dbg_value(ptr poison, !499, !DIExpression(), !505)
  store i64 1152921504606879756, ptr addrspace(271) %2, align 16, !dbg !507
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !508
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !509
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !510
    #dbg_value(ptr addrspace(271) %4, !495, !DIExpression(), !498)
  store i64 549755813888, ptr addrspace(271) %4, align 16, !dbg !511
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !512
  store i64 59, ptr addrspace(271) %5, align 8, !dbg !513
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !514
    #dbg_value(ptr addrspace(271) %6, !495, !DIExpression(), !498)
  store i64 125344325595136, ptr addrspace(271) %6, align 16, !dbg !515
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !516
  store i64 24, ptr addrspace(271) %7, align 8, !dbg !517
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !518
    #dbg_value(ptr addrspace(271) %8, !495, !DIExpression(), !498)
  store i64 125819314623152128, ptr addrspace(271) %8, align 16, !dbg !519
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !520
  store i64 64, ptr addrspace(271) %9, align 8, !dbg !521
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !522
    #dbg_value(ptr addrspace(271) %10, !495, !DIExpression(), !498)
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !523
  %12 = and i32 %11, 1, !dbg !524
  %13 = icmp eq i32 %12, 0, !dbg !525
  %14 = select i1 %13, i64 524400, i64 524288, !dbg !526
  store i64 %14, ptr addrspace(271) %10, align 16, !dbg !527
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !528
  store i64 76, ptr addrspace(271) %15, align 8, !dbg !529
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !530
    #dbg_value(ptr addrspace(271) %16, !495, !DIExpression(), !498)
  store i64 327680, ptr addrspace(271) %16, align 16, !dbg !531
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !532
  store i64 71, ptr addrspace(271) %17, align 8, !dbg !533
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !534
    #dbg_value(ptr addrspace(271) %18, !495, !DIExpression(), !498)
  store i64 0, ptr addrspace(271) %18, align 16, !dbg !535
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !536
  store i64 74, ptr addrspace(271) %19, align 8, !dbg !537
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !538
    #dbg_value(ptr addrspace(271) %20, !495, !DIExpression(), !498)
  store i64 822083808, ptr addrspace(271) %20, align 16, !dbg !539
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !540
  store i64 78, ptr addrspace(271) %21, align 8, !dbg !541
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !542
    #dbg_value(ptr addrspace(271) %22, !495, !DIExpression(), !498)
  store i64 68, ptr addrspace(271) %22, align 16, !dbg !543
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !544
  store i64 66, ptr addrspace(271) %23, align 8, !dbg !545
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !546
    #dbg_value(ptr addrspace(271) %24, !495, !DIExpression(), !498)
  store i64 5, ptr addrspace(271) %24, align 16, !dbg !547
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 152, !dbg !548
  store i64 8, ptr addrspace(271) %25, align 8, !dbg !549
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 160, !dbg !550
    #dbg_value(ptr addrspace(271) %26, !495, !DIExpression(), !498)
  store i64 1, ptr addrspace(271) %26, align 16, !dbg !551
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !552
  store i64 26, ptr addrspace(271) %27, align 8, !dbg !553
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !554
    #dbg_value(ptr addrspace(271) %28, !495, !DIExpression(), !498)
  store i64 1, ptr addrspace(271) %28, align 16, !dbg !555
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184, !dbg !556
  store i64 70, ptr addrspace(271) %29, align 8, !dbg !557
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !558
    #dbg_value(ptr addrspace(271) %30, !495, !DIExpression(), !498)
  store i64 96, ptr addrspace(271) %30, align 16, !dbg !559
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !560
  store i64 20, ptr addrspace(271) %31, align 8, !dbg !561
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !562
    #dbg_value(ptr addrspace(271) %32, !495, !DIExpression(), !498)
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !563
  tail call void @Dma_EndDirect(ptr noundef %33) #7, !dbg !564
  ret void, !dbg !565
}

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gfx_PutDefaultEnv(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !500 {
    #dbg_value(ptr %0, !499, !DIExpression(), !569)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !570
  store i64 1152921504606879756, ptr addrspace(271) %2, align 16, !dbg !571
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !572
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !573
  store i64 14, ptr addrspace(271) %4, align 8, !dbg !574
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !575
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !576
  store ptr addrspace(271) %6, ptr %0, align 4, !dbg !577
  store i64 549755813888, ptr addrspace(271) %6, align 16, !dbg !578
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !579
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !580
  store i64 59, ptr addrspace(271) %8, align 8, !dbg !581
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !582
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !583
  store ptr addrspace(271) %10, ptr %0, align 4, !dbg !584
  store i64 125344325595136, ptr addrspace(271) %10, align 16, !dbg !585
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !586
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !587
  store i64 24, ptr addrspace(271) %12, align 8, !dbg !588
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !589
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !590
  store ptr addrspace(271) %14, ptr %0, align 4, !dbg !591
  store i64 125819314623152128, ptr addrspace(271) %14, align 16, !dbg !592
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !593
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !594
  store i64 64, ptr addrspace(271) %16, align 8, !dbg !595
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !596
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !597
  store ptr addrspace(271) %18, ptr %0, align 4, !dbg !598
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !599
  %20 = and i32 %19, 1, !dbg !600
  %21 = icmp eq i32 %20, 0, !dbg !601
  %22 = select i1 %21, i64 524400, i64 524288, !dbg !602
  store i64 %22, ptr addrspace(271) %18, align 16, !dbg !603
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !604
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !605
  store i64 76, ptr addrspace(271) %24, align 8, !dbg !606
  %25 = load ptr addrspace(271), ptr %0, align 4, !dbg !607
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !608
  store ptr addrspace(271) %26, ptr %0, align 4, !dbg !609
  store i64 327680, ptr addrspace(271) %26, align 16, !dbg !610
  %27 = load ptr addrspace(271), ptr %0, align 4, !dbg !611
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !612
  store i64 71, ptr addrspace(271) %28, align 8, !dbg !613
  %29 = load ptr addrspace(271), ptr %0, align 4, !dbg !614
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !615
  store ptr addrspace(271) %30, ptr %0, align 4, !dbg !616
  store i64 0, ptr addrspace(271) %30, align 16, !dbg !617
  %31 = load ptr addrspace(271), ptr %0, align 4, !dbg !618
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !619
  store i64 74, ptr addrspace(271) %32, align 8, !dbg !620
  %33 = load ptr addrspace(271), ptr %0, align 4, !dbg !621
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !622
  store ptr addrspace(271) %34, ptr %0, align 4, !dbg !623
  store i64 822083808, ptr addrspace(271) %34, align 16, !dbg !624
  %35 = load ptr addrspace(271), ptr %0, align 4, !dbg !625
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !626
  store i64 78, ptr addrspace(271) %36, align 8, !dbg !627
  %37 = load ptr addrspace(271), ptr %0, align 4, !dbg !628
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !629
  store ptr addrspace(271) %38, ptr %0, align 4, !dbg !630
  store i64 68, ptr addrspace(271) %38, align 16, !dbg !631
  %39 = load ptr addrspace(271), ptr %0, align 4, !dbg !632
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !633
  store i64 66, ptr addrspace(271) %40, align 8, !dbg !634
  %41 = load ptr addrspace(271), ptr %0, align 4, !dbg !635
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !636
  store ptr addrspace(271) %42, ptr %0, align 4, !dbg !637
  store i64 5, ptr addrspace(271) %42, align 16, !dbg !638
  %43 = load ptr addrspace(271), ptr %0, align 4, !dbg !639
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !640
  store i64 8, ptr addrspace(271) %44, align 8, !dbg !641
  %45 = load ptr addrspace(271), ptr %0, align 4, !dbg !642
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !643
  store ptr addrspace(271) %46, ptr %0, align 4, !dbg !644
  store i64 1, ptr addrspace(271) %46, align 16, !dbg !645
  %47 = load ptr addrspace(271), ptr %0, align 4, !dbg !646
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !647
  store i64 26, ptr addrspace(271) %48, align 8, !dbg !648
  %49 = load ptr addrspace(271), ptr %0, align 4, !dbg !649
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !650
  store ptr addrspace(271) %50, ptr %0, align 4, !dbg !651
  store i64 1, ptr addrspace(271) %50, align 16, !dbg !652
  %51 = load ptr addrspace(271), ptr %0, align 4, !dbg !653
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !654
  store i64 70, ptr addrspace(271) %52, align 8, !dbg !655
  %53 = load ptr addrspace(271), ptr %0, align 4, !dbg !656
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !657
  store ptr addrspace(271) %54, ptr %0, align 4, !dbg !658
  store i64 96, ptr addrspace(271) %54, align 16, !dbg !659
  %55 = load ptr addrspace(271), ptr %0, align 4, !dbg !660
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !661
  store i64 20, ptr addrspace(271) %56, align 8, !dbg !662
  %57 = load ptr addrspace(271), ptr %0, align 4, !dbg !663
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !664
  store ptr addrspace(271) %58, ptr %0, align 4, !dbg !665
  ret void, !dbg !666
}

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Gfx_Stub102438() local_unnamed_addr #5 !dbg !670 {
  ret void, !dbg !671
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Gfx_Stub102440() local_unnamed_addr #5 !dbg !672 {
  ret void, !dbg !673
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Gfx_MarkPass(i32 noundef %0) local_unnamed_addr #5 !dbg !674 {
    #dbg_value(i32 %0, !676, !DIExpression(), !677)
  ret void, !dbg !678
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Gfx_Stub102450() local_unnamed_addr #5 !dbg !679 {
  ret void, !dbg !680
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!30, !31, !32, !33, !34, !35, !36}
!llvm.ident = !{!37}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfx.c", directory: "/src")
!2 = !{!3, !6, !8, !10, !29}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !3)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !9)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "GsQword", file: !12, line: 109, baseType: !13)
!12 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!13 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "GsQword", file: !12, line: 105, size: 128, elements: !14)
!14 = !{!15, !21, !25}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !13, file: !12, line: 106, baseType: !16, size: 128, align: 128)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !12, line: 9, baseType: !17)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !12, line: 9, size: 128, align: 128, elements: !18)
!18 = !{!19, !20}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !17, file: !12, line: 9, baseType: !3, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !17, file: !12, line: 9, baseType: !3, size: 64, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !13, file: !12, line: 107, baseType: !22, size: 128)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 128, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 2)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !13, file: !12, line: 108, baseType: !26, size: 128)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 4)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!30 = !{i32 7, !"Dwarf Version", i32 4}
!31 = !{i32 2, !"Debug Info Version", i32 3}
!32 = !{i32 1, !"wchar_size", i32 2}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 2}
!35 = !{i32 1, !"MaxTLSAlign", i32 65536}
!36 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!37 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!38 = distinct !DISubprogram(name: "Gfx_InitDrawEnv", scope: !39, file: !39, line: 92, type: !40, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!39 = !DIFile(filename: "src/sys/gfx.c", directory: "/src")
!40 = !DISubroutineType(types: !41)
!41 = !{null}
!42 = !DILocation(line: 93, column: 5, scope: !38)
!43 = !DILocation(line: 94, column: 5, scope: !38)
!44 = !DILocation(line: 95, column: 26, scope: !38, atomGroup: 1, atomRank: 1)
!45 = !DILocation(line: 96, column: 26, scope: !38, atomGroup: 2, atomRank: 1)
!46 = !DILocation(line: 97, column: 26, scope: !38, atomGroup: 3, atomRank: 1)
!47 = !DILocation(line: 98, column: 29, scope: !38, atomGroup: 4, atomRank: 1)
!48 = !DILocation(line: 99, column: 28, scope: !38, atomGroup: 5, atomRank: 1)
!49 = !DILocation(line: 100, column: 25, scope: !38, atomGroup: 6, atomRank: 1)
!50 = !DILocation(line: 101, column: 26, scope: !38, atomGroup: 7, atomRank: 1)
!51 = !DILocation(line: 102, column: 26, scope: !38, atomGroup: 8, atomRank: 1)
!52 = !DILocation(line: 103, column: 26, scope: !38, atomGroup: 9, atomRank: 1)
!53 = !DILocation(line: 104, column: 28, scope: !38, atomGroup: 10, atomRank: 1)
!54 = !DILocation(line: 105, column: 26, scope: !38, atomGroup: 11, atomRank: 1)
!55 = !DILocation(line: 106, column: 28, scope: !38, atomGroup: 12, atomRank: 1)
!56 = !DILocation(line: 107, column: 26, scope: !38, atomGroup: 13, atomRank: 1)
!57 = !DILocation(line: 108, column: 29, scope: !38, atomGroup: 14, atomRank: 1)
!58 = !DILocation(line: 109, column: 28, scope: !38, atomGroup: 15, atomRank: 1)
!59 = !DILocation(line: 110, column: 25, scope: !38, atomGroup: 16, atomRank: 1)
!60 = !DILocation(line: 111, column: 5, scope: !38)
!61 = !DILocation(line: 112, column: 1, scope: !38, atomGroup: 17, atomRank: 1)
!62 = !DISubprogram(name: "sceGsResetGraph", scope: !63, file: !63, line: 105, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!63 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!64 = !DISubroutineType(types: !65)
!65 = !{null, !66, !66, !66, !66}
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !67)
!67 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!68 = !DISubprogram(name: "sceGsSetDefDBuff", scope: !63, file: !63, line: 107, type: !69, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!69 = !DISubroutineType(types: !70)
!70 = !{!71, !73, !66, !66, !66, !66, !66, !66}
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !72)
!72 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceGsDBuff", file: !63, line: 85, baseType: !75)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceGsDBuff", file: !63, line: 77, size: 4480, elements: !76)
!76 = !{!77, !87, !88, !108, !124, !125, !126}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "disp", scope: !75, file: !63, line: 78, baseType: !78, size: 640)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 640, elements: !23)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceGsDispEnv", file: !63, line: 39, baseType: !80)
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceGsDispEnv", file: !63, line: 33, size: 320, elements: !81)
!81 = !{!82, !83, !84, !85, !86}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "pmode", scope: !80, file: !63, line: 34, baseType: !3, size: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "smode2", scope: !80, file: !63, line: 35, baseType: !3, size: 64, offset: 64)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "dispfb", scope: !80, file: !63, line: 36, baseType: !3, size: 64, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "display", scope: !80, file: !63, line: 37, baseType: !3, size: 64, offset: 192)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "bgcolor", scope: !80, file: !63, line: 38, baseType: !3, size: 64, offset: 256)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "giftag0", scope: !75, file: !63, line: 79, baseType: !22, size: 128, offset: 640)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "draw0", scope: !75, file: !63, line: 80, baseType: !89, size: 1024, offset: 768)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceGsDrawEnv1", file: !63, line: 58, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceGsDrawEnv1", file: !63, line: 41, size: 1024, elements: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "frame1", scope: !90, file: !63, line: 42, baseType: !3, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "frame1addr", scope: !90, file: !63, line: 43, baseType: !3, size: 64, offset: 64)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "zbuf1", scope: !90, file: !63, line: 44, baseType: !3, size: 64, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "zbuf1addr", scope: !90, file: !63, line: 45, baseType: !3, size: 64, offset: 192)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "xyoffset1", scope: !90, file: !63, line: 46, baseType: !3, size: 64, offset: 256)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "xyoffset1addr", scope: !90, file: !63, line: 47, baseType: !3, size: 64, offset: 320)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "scissor1", scope: !90, file: !63, line: 48, baseType: !3, size: 64, offset: 384)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "scissor1addr", scope: !90, file: !63, line: 49, baseType: !3, size: 64, offset: 448)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "prmodecont", scope: !90, file: !63, line: 50, baseType: !3, size: 64, offset: 512)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "prmodecontaddr", scope: !90, file: !63, line: 51, baseType: !3, size: 64, offset: 576)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "colclamp", scope: !90, file: !63, line: 52, baseType: !3, size: 64, offset: 640)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "colclampaddr", scope: !90, file: !63, line: 53, baseType: !3, size: 64, offset: 704)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "dthe", scope: !90, file: !63, line: 54, baseType: !3, size: 64, offset: 768)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "dtheaddr", scope: !90, file: !63, line: 55, baseType: !3, size: 64, offset: 832)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "test1", scope: !90, file: !63, line: 56, baseType: !3, size: 64, offset: 896)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "test1addr", scope: !90, file: !63, line: 57, baseType: !3, size: 64, offset: 960)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "clear0", scope: !75, file: !63, line: 81, baseType: !109, size: 768, offset: 1792)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceGsClear", file: !63, line: 74, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceGsClear", file: !63, line: 61, size: 768, elements: !111)
!111 = !{!112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "testa", scope: !110, file: !63, line: 62, baseType: !3, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "testaaddr", scope: !110, file: !63, line: 63, baseType: !3, size: 64, offset: 64)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !110, file: !63, line: 64, baseType: !3, size: 64, offset: 128)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "primaddr", scope: !110, file: !63, line: 65, baseType: !3, size: 64, offset: 192)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !110, file: !63, line: 66, baseType: !3, size: 64, offset: 256)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaqaddr", scope: !110, file: !63, line: 67, baseType: !3, size: 64, offset: 320)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2a", scope: !110, file: !63, line: 68, baseType: !3, size: 64, offset: 384)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2aaddr", scope: !110, file: !63, line: 69, baseType: !3, size: 64, offset: 448)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2b", scope: !110, file: !63, line: 70, baseType: !3, size: 64, offset: 512)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2baddr", scope: !110, file: !63, line: 71, baseType: !3, size: 64, offset: 576)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "testb", scope: !110, file: !63, line: 72, baseType: !3, size: 64, offset: 640)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "testbaddr", scope: !110, file: !63, line: 73, baseType: !3, size: 64, offset: 704)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "giftag1", scope: !75, file: !63, line: 82, baseType: !22, size: 128, offset: 2560)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "draw1", scope: !75, file: !63, line: 83, baseType: !89, size: 1024, offset: 2688)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "clear1", scope: !75, file: !63, line: 84, baseType: !109, size: 768, offset: 3712)
!127 = !DISubprogram(name: "FlushCache", scope: !39, file: !39, line: 70, type: !128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !71}
!130 = distinct !DISubprogram(name: "Gfx_SyncField", scope: !39, file: !39, line: 115, type: !40, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!131 = !DILocation(line: 116, column: 18, scope: !130)
!132 = !DILocation(line: 116, column: 32, scope: !130, atomGroup: 1, atomRank: 3)
!133 = !DILocation(line: 116, column: 32, scope: !130, atomGroup: 1, atomRank: 2)
!134 = !DILocation(line: 116, column: 16, scope: !130, atomGroup: 1, atomRank: 1)
!135 = !DILocation(line: 117, column: 1, scope: !130, atomGroup: 2, atomRank: 1)
!136 = !DISubprogram(name: "sceGsSyncV", scope: !63, file: !63, line: 109, type: !137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!137 = !DISubroutineType(types: !138)
!138 = !{!71, !71}
!139 = distinct !DISubprogram(name: "Gfx_SetDisplayRegs", scope: !39, file: !39, line: 124, type: !140, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !142, keyInstructions: true)
!140 = !DISubroutineType(types: !141)
!141 = !{null, !71, !71}
!142 = !{!143, !144, !145, !273, !274, !275, !276, !277, !278}
!143 = !DILocalVariable(name: "field", arg: 1, scope: !139, file: !39, line: 124, type: !71)
!144 = !DILocalVariable(name: "blend", arg: 2, scope: !139, file: !39, line: 124, type: !71)
!145 = !DILocalVariable(name: "save", scope: !139, file: !39, line: 125, type: !146)
!146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 32)
!147 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveData", file: !148, line: 124, baseType: !149)
!148 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveData", file: !148, line: 80, size: 131072, elements: !150)
!150 = !{!151, !152, !153, !154, !155, !167, !173, !174, !175, !179, !180, !184, !185, !186, !187, !191, !193, !194, !195, !199, !203, !204, !205, !209, !210, !214, !215, !219, !220, !222, !223, !224, !225, !226, !227, !228, !229, !233, !248, !262, !266, !268, !269}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !149, file: !148, line: 81, baseType: !71, size: 32)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !149, file: !148, line: 82, baseType: !71, size: 32, offset: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unlockFlags", scope: !149, file: !148, line: 83, baseType: !71, size: 32, offset: 64)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !149, file: !148, line: 84, baseType: !71, size: 32, offset: 96)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !149, file: !148, line: 85, baseType: !156, size: 1152, offset: 128)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !157, size: 1152, elements: !165)
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !148, line: 62, baseType: !158)
!158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !148, line: 59, size: 128, elements: !159)
!159 = !{!160, !161}
!160 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !158, file: !148, line: 60, baseType: !71, size: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !158, file: !148, line: 61, baseType: !162, size: 96, offset: 32)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 96, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 3)
!165 = !{!166}
!166 = !DISubrange(count: 9)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !149, file: !148, line: 86, baseType: !168, size: 2880, offset: 1280)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 2880, elements: !171)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !170)
!170 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!171 = !{!172}
!172 = !DISubrange(count: 360)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk208", scope: !149, file: !148, line: 87, baseType: !71, size: 32, offset: 4160)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !149, file: !148, line: 88, baseType: !71, size: 32, offset: 4192)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !149, file: !148, line: 89, baseType: !176, size: 11104, offset: 4224)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 11104, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 1388)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unk77C", scope: !149, file: !148, line: 90, baseType: !71, size: 32, offset: 15328)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unk780", scope: !149, file: !148, line: 91, baseType: !181, size: 5184, offset: 15360)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 5184, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 648)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unkA08", scope: !149, file: !148, line: 92, baseType: !71, size: 32, offset: 20544)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0C", scope: !149, file: !148, line: 93, baseType: !71, size: 32, offset: 20576)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unkA10", scope: !149, file: !148, line: 94, baseType: !71, size: 32, offset: 20608)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unkA14", scope: !149, file: !148, line: 95, baseType: !188, size: 4064, offset: 20640)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 4064, elements: !189)
!189 = !{!190}
!190 = !DISubrange(count: 508)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !149, file: !148, line: 96, baseType: !192, size: 192, offset: 24704)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 192, elements: !163)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "stageBits", scope: !149, file: !148, line: 97, baseType: !3, size: 64, offset: 24896)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "bgmBits", scope: !149, file: !148, line: 98, baseType: !8, size: 32, offset: 24960)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !149, file: !148, line: 99, baseType: !196, size: 192, offset: 24992)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 192, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 6)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4C", scope: !149, file: !148, line: 100, baseType: !200, size: 7648, offset: 25184)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 7648, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 956)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unk1008", scope: !149, file: !148, line: 101, baseType: !71, size: 32, offset: 32832)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk100C", scope: !149, file: !148, line: 102, baseType: !71, size: 32, offset: 32864)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk1010", scope: !149, file: !148, line: 103, baseType: !206, size: 4032, offset: 32896)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 4032, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 504)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk1208", scope: !149, file: !148, line: 104, baseType: !71, size: 32, offset: 36928)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk120C", scope: !149, file: !148, line: 105, baseType: !211, size: 8160, offset: 36960)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 8160, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 1020)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !149, file: !148, line: 106, baseType: !71, size: 32, offset: 45120)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !149, file: !148, line: 107, baseType: !216, size: 512, offset: 45152)
!216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 512, elements: !217)
!217 = !{!24, !218}
!218 = !DISubrange(count: 8)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "keyEdit", scope: !149, file: !148, line: 108, baseType: !216, size: 512, offset: 45664)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "unk168C", scope: !149, file: !148, line: 109, baseType: !221, size: 64, offset: 46176)
!221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 64, elements: !23)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk1694", scope: !149, file: !148, line: 110, baseType: !71, size: 32, offset: 46240)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk1698", scope: !149, file: !148, line: 111, baseType: !71, size: 32, offset: 46272)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "screenX", scope: !149, file: !148, line: 112, baseType: !71, size: 32, offset: 46304)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "screenY", scope: !149, file: !148, line: 113, baseType: !71, size: 32, offset: 46336)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "soundMode", scope: !149, file: !148, line: 114, baseType: !71, size: 32, offset: 46368)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "bgmVolume", scope: !149, file: !148, line: 115, baseType: !71, size: 32, offset: 46400)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "seVolume", scope: !149, file: !148, line: 116, baseType: !71, size: 32, offset: 46432)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unk16B0", scope: !149, file: !148, line: 117, baseType: !230, size: 2752, offset: 46464)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 2752, elements: !231)
!231 = !{!232}
!232 = !DISubrange(count: 344)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "custom", scope: !149, file: !148, line: 118, baseType: !234, size: 43456, offset: 49216)
!234 = !DICompositeType(tag: DW_TAG_array_type, baseType: !235, size: 43456, elements: !246)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveCustom", file: !148, line: 70, baseType: !236)
!236 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveCustom", file: !148, line: 65, size: 448, elements: !237)
!237 = !{!238, !243, !244, !245}
!238 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !236, file: !148, line: 66, baseType: !239, size: 384)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !240, size: 384, elements: !242)
!240 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !241)
!241 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!242 = !{!164, !218}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !236, file: !148, line: 67, baseType: !71, size: 32, offset: 384)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !236, file: !148, line: 68, baseType: !240, size: 16, offset: 416)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "unk36", scope: !236, file: !148, line: 69, baseType: !240, size: 16, offset: 432)
!246 = !{!247}
!247 = !DISubrange(count: 97)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !149, file: !148, line: 119, baseType: !249, size: 3136, offset: 92672)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !250, size: 3136, elements: !260)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveRec", file: !148, line: 78, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveRec", file: !148, line: 73, size: 224, elements: !252)
!252 = !{!253, !257, !258, !259}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !251, file: !148, line: 74, baseType: !254, size: 160)
!254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 160, elements: !255)
!255 = !{!256}
!256 = !DISubrange(count: 20)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !251, file: !148, line: 75, baseType: !240, size: 16, offset: 160)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !251, file: !148, line: 76, baseType: !240, size: 16, offset: 176)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !251, file: !148, line: 77, baseType: !71, size: 32, offset: 192)
!260 = !{!261}
!261 = !DISubrange(count: 14)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !149, file: !148, line: 120, baseType: !263, size: 2800, offset: 95808)
!263 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 2800, elements: !264)
!264 = !{!265}
!265 = !DISubrange(count: 350)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk3026", scope: !149, file: !148, line: 121, baseType: !267, size: 16, offset: 98608)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 16, elements: !23)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !149, file: !148, line: 122, baseType: !71, size: 32, offset: 98624)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unk302C", scope: !149, file: !148, line: 123, baseType: !270, size: 32416, offset: 98656)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 32416, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 4052)
!273 = !DILocalVariable(name: "odd", scope: !139, file: !39, line: 126, type: !71)
!274 = !DILocalVariable(name: "dy", scope: !139, file: !39, line: 127, type: !71)
!275 = !DILocalVariable(name: "dx", scope: !139, file: !39, line: 128, type: !71)
!276 = !DILocalVariable(name: "size", scope: !139, file: !39, line: 129, type: !3)
!277 = !DILocalVariable(name: "display2", scope: !139, file: !39, line: 130, type: !3)
!278 = !DILocalVariable(name: "display1", scope: !139, file: !39, line: 131, type: !3)
!279 = !DILocation(line: 0, scope: !139)
!280 = !DILocation(line: 125, column: 38, scope: !139, atomGroup: 1, atomRank: 2)
!281 = !DILocation(line: 126, column: 20, scope: !139)
!282 = !DILocation(line: 126, column: 26, scope: !139, atomGroup: 2, atomRank: 2)
!283 = !DILocation(line: 127, column: 20, scope: !139)
!284 = !DILocation(line: 127, column: 28, scope: !139, atomGroup: 3, atomRank: 2)
!285 = !DILocation(line: 128, column: 20, scope: !139)
!286 = !DILocation(line: 128, column: 28, scope: !139)
!287 = !DILocation(line: 128, column: 32, scope: !139, atomGroup: 4, atomRank: 2)
!288 = !DILocation(line: 130, column: 20, scope: !139)
!289 = !DILocation(line: 130, column: 35, scope: !139)
!290 = !DILocation(line: 130, column: 26, scope: !139)
!291 = !DILocation(line: 130, column: 43, scope: !139)
!292 = !DILocation(line: 130, column: 50, scope: !139, atomGroup: 6, atomRank: 2)
!293 = !DILocation(line: 131, column: 35, scope: !139)
!294 = !DILocation(line: 131, column: 26, scope: !139)
!295 = !DILocation(line: 131, column: 43, scope: !139)
!296 = !DILocation(line: 131, column: 50, scope: !139, atomGroup: 7, atomRank: 2)
!297 = !DILocation(line: 133, column: 60, scope: !139)
!298 = !DILocation(line: 133, column: 53, scope: !139)
!299 = !DILocation(line: 133, column: 53, scope: !139, atomGroup: 8, atomRank: 3)
!300 = !DILocation(line: 133, column: 51, scope: !139, atomGroup: 8, atomRank: 1)
!301 = !DILocation(line: 134, column: 53, scope: !139)
!302 = !DILocation(line: 134, column: 53, scope: !139, atomGroup: 9, atomRank: 3)
!303 = !DILocation(line: 134, column: 51, scope: !139, atomGroup: 9, atomRank: 1)
!304 = !DILocation(line: 135, column: 51, scope: !139, atomGroup: 10, atomRank: 1)
!305 = !DILocation(line: 136, column: 51, scope: !139, atomGroup: 11, atomRank: 1)
!306 = !DILocation(line: 137, column: 51, scope: !139, atomGroup: 12, atomRank: 1)
!307 = !DILocation(line: 138, column: 51, scope: !139, atomGroup: 13, atomRank: 1)
!308 = !DILocation(line: 139, column: 1, scope: !139, atomGroup: 14, atomRank: 1)
!309 = distinct !DISubprogram(name: "Gfx_Init", scope: !39, file: !39, line: 142, type: !40, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !310, keyInstructions: true)
!310 = !{!311, !312}
!311 = !DILocalVariable(name: "db", scope: !309, file: !39, line: 143, type: !74)
!312 = !DILocalVariable(name: "pkt", scope: !309, file: !39, line: 144, type: !313)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 768, elements: !314)
!314 = !{!315}
!315 = !DISubrange(count: 12)
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 0, scope: !309)
!318 = distinct !DIAssignID()
!319 = !DILocation(line: 143, column: 5, scope: !309)
!320 = !DILocation(line: 144, column: 5, scope: !309)
!321 = !DILocation(line: 144, column: 9, scope: !309, atomGroup: 1, atomRank: 1)
!322 = distinct !DIAssignID()
!323 = !DILocation(line: 153, column: 5, scope: !309)
!324 = !DILocation(line: 154, column: 5, scope: !309)
!325 = !DILocation(line: 155, column: 5, scope: !309)
!326 = !DILocation(line: 156, column: 17, scope: !309)
!327 = !DILocation(line: 156, column: 5, scope: !309)
!328 = !DILocation(line: 157, column: 5, scope: !309)
!329 = !DILocation(line: 158, column: 5, scope: !309)
!330 = !DILocation(line: 159, column: 5, scope: !309)
!331 = !DILocation(line: 160, column: 5, scope: !309)
!332 = !DILocation(line: 161, column: 24, scope: !309)
!333 = !DILocation(line: 161, column: 5, scope: !309)
!334 = !DILocation(line: 162, column: 5, scope: !309)
!335 = !DILocation(line: 163, column: 24, scope: !309)
!336 = !DILocation(line: 163, column: 5, scope: !309)
!337 = !DILocation(line: 164, column: 5, scope: !309)
!338 = !DILocation(line: 116, column: 18, scope: !130, inlinedAt: !339)
!339 = distinct !DILocation(line: 165, column: 5, scope: !309)
!340 = !DILocation(line: 116, column: 32, scope: !130, inlinedAt: !339, atomGroup: 1, atomRank: 3)
!341 = !DILocation(line: 116, column: 32, scope: !130, inlinedAt: !339, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 116, column: 16, scope: !130, inlinedAt: !339, atomGroup: 1, atomRank: 1)
!343 = !DILocation(line: 93, column: 5, scope: !38, inlinedAt: !344)
!344 = distinct !DILocation(line: 166, column: 5, scope: !309)
!345 = !DILocation(line: 94, column: 5, scope: !38, inlinedAt: !344)
!346 = !DILocation(line: 95, column: 26, scope: !38, inlinedAt: !344, atomGroup: 1, atomRank: 1)
!347 = !DILocation(line: 96, column: 26, scope: !38, inlinedAt: !344, atomGroup: 2, atomRank: 1)
!348 = !DILocation(line: 97, column: 26, scope: !38, inlinedAt: !344, atomGroup: 3, atomRank: 1)
!349 = !DILocation(line: 98, column: 29, scope: !38, inlinedAt: !344, atomGroup: 4, atomRank: 1)
!350 = !DILocation(line: 99, column: 28, scope: !38, inlinedAt: !344, atomGroup: 5, atomRank: 1)
!351 = !DILocation(line: 100, column: 25, scope: !38, inlinedAt: !344, atomGroup: 6, atomRank: 1)
!352 = !DILocation(line: 101, column: 26, scope: !38, inlinedAt: !344, atomGroup: 7, atomRank: 1)
!353 = !DILocation(line: 102, column: 26, scope: !38, inlinedAt: !344, atomGroup: 8, atomRank: 1)
!354 = !DILocation(line: 103, column: 26, scope: !38, inlinedAt: !344, atomGroup: 9, atomRank: 1)
!355 = !DILocation(line: 104, column: 28, scope: !38, inlinedAt: !344, atomGroup: 10, atomRank: 1)
!356 = !DILocation(line: 105, column: 26, scope: !38, inlinedAt: !344, atomGroup: 11, atomRank: 1)
!357 = !DILocation(line: 106, column: 28, scope: !38, inlinedAt: !344, atomGroup: 12, atomRank: 1)
!358 = !DILocation(line: 107, column: 26, scope: !38, inlinedAt: !344, atomGroup: 13, atomRank: 1)
!359 = !DILocation(line: 108, column: 29, scope: !38, inlinedAt: !344, atomGroup: 14, atomRank: 1)
!360 = !DILocation(line: 109, column: 28, scope: !38, inlinedAt: !344, atomGroup: 15, atomRank: 1)
!361 = !DILocation(line: 110, column: 25, scope: !38, inlinedAt: !344, atomGroup: 16, atomRank: 1)
!362 = !DILocation(line: 111, column: 5, scope: !38, inlinedAt: !344)
!363 = !DILocation(line: 167, column: 1, scope: !309)
!364 = !DILocation(line: 167, column: 1, scope: !309, atomGroup: 2, atomRank: 1)
!365 = !DISubprogram(name: "memset", scope: !39, file: !39, line: 69, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubroutineType(types: !367)
!367 = !{!368, !368, !71, !8}
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!369 = !DISubprogram(name: "sceGsResetPath", scope: !63, file: !63, line: 106, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubprogram(name: "Dma_SendGif", scope: !12, file: !12, line: 143, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !8, !8}
!373 = !DISubprogram(name: "sceGsPutDrawEnv", scope: !63, file: !63, line: 111, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{!71, !376}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!377 = !DISubprogram(name: "sceGsSyncPath", scope: !63, file: !63, line: 110, type: !378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubroutineType(types: !379)
!379 = !{!71, !71, !240}
!380 = distinct !DISubprogram(name: "Gfx_BeginFrame", scope: !39, file: !39, line: 170, type: !40, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!381 = !DILocation(line: 171, column: 5, scope: !380)
!382 = !DILocation(line: 172, column: 5, scope: !380)
!383 = !DILocation(line: 173, column: 5, scope: !380)
!384 = !DILocation(line: 174, column: 1, scope: !380, atomGroup: 1, atomRank: 1)
!385 = !DISubprogram(name: "Dbg_BeginFrame", scope: !386, file: !386, line: 10, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!386 = !DIFile(filename: "include/sys/debug.h", directory: "/src")
!387 = !DISubprogram(name: "BtlObj_RebuildTable", scope: !39, file: !39, line: 75, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!388 = !DISubprogram(name: "Fade_UpdateAll", scope: !39, file: !39, line: 76, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!389 = distinct !DISubprogram(name: "Gfx_EndFrame", scope: !39, file: !39, line: 180, type: !128, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !390, keyInstructions: true)
!390 = !{!391}
!391 = !DILocalVariable(name: "vsyncs", arg: 1, scope: !389, file: !39, line: 180, type: !71)
!392 = !DILocation(line: 0, scope: !389)
!393 = !DILocation(line: 181, column: 5, scope: !389)
!394 = !DILocation(line: 185, column: 5, scope: !389)
!395 = !DILocation(line: 187, column: 5, scope: !389)
!396 = !DILocation(line: 188, column: 5, scope: !389)
!397 = !DILocation(line: 189, column: 5, scope: !389)
!398 = !DILocation(line: 190, column: 5, scope: !389)
!399 = !DILocation(line: 191, column: 5, scope: !389)
!400 = !DILocation(line: 192, column: 5, scope: !389)
!401 = !DILocation(line: 193, column: 5, scope: !389)
!402 = !DILocation(line: 194, column: 5, scope: !389)
!403 = !DILocation(line: 195, column: 15, scope: !389)
!404 = !DILocation(line: 195, column: 15, scope: !389, atomGroup: 1, atomRank: 2)
!405 = !DILocation(line: 195, column: 15, scope: !389, atomGroup: 1, atomRank: 1)
!406 = !DILocation(line: 196, column: 23, scope: !389)
!407 = !DILocation(line: 196, column: 29, scope: !389, atomGroup: 2, atomRank: 3)
!408 = !DILocation(line: 196, column: 29, scope: !389, atomGroup: 2, atomRank: 2)
!409 = !DILocation(line: 196, column: 16, scope: !389, atomGroup: 2, atomRank: 1)
!410 = !DILocation(line: 197, column: 5, scope: !389)
!411 = !DILocation(line: 0, scope: !139, inlinedAt: !412)
!412 = distinct !DILocation(line: 198, column: 5, scope: !389)
!413 = !DILocation(line: 125, column: 38, scope: !139, inlinedAt: !412, atomGroup: 1, atomRank: 2)
!414 = !DILocation(line: 126, column: 20, scope: !139, inlinedAt: !412)
!415 = !DILocation(line: 126, column: 26, scope: !139, inlinedAt: !412, atomGroup: 2, atomRank: 2)
!416 = !DILocation(line: 127, column: 20, scope: !139, inlinedAt: !412)
!417 = !DILocation(line: 127, column: 28, scope: !139, inlinedAt: !412, atomGroup: 3, atomRank: 2)
!418 = !DILocation(line: 128, column: 20, scope: !139, inlinedAt: !412)
!419 = !DILocation(line: 128, column: 28, scope: !139, inlinedAt: !412)
!420 = !DILocation(line: 128, column: 32, scope: !139, inlinedAt: !412, atomGroup: 4, atomRank: 2)
!421 = !DILocation(line: 130, column: 20, scope: !139, inlinedAt: !412)
!422 = !DILocation(line: 130, column: 35, scope: !139, inlinedAt: !412)
!423 = !DILocation(line: 130, column: 26, scope: !139, inlinedAt: !412)
!424 = !DILocation(line: 130, column: 43, scope: !139, inlinedAt: !412)
!425 = !DILocation(line: 130, column: 50, scope: !139, inlinedAt: !412, atomGroup: 6, atomRank: 2)
!426 = !DILocation(line: 131, column: 35, scope: !139, inlinedAt: !412)
!427 = !DILocation(line: 131, column: 26, scope: !139, inlinedAt: !412)
!428 = !DILocation(line: 131, column: 43, scope: !139, inlinedAt: !412)
!429 = !DILocation(line: 131, column: 50, scope: !139, inlinedAt: !412, atomGroup: 7, atomRank: 2)
!430 = !DILocation(line: 133, column: 51, scope: !139, inlinedAt: !412, atomGroup: 8, atomRank: 1)
!431 = !DILocation(line: 134, column: 53, scope: !139, inlinedAt: !412)
!432 = !DILocation(line: 134, column: 53, scope: !139, inlinedAt: !412, atomGroup: 9, atomRank: 3)
!433 = !DILocation(line: 134, column: 51, scope: !139, inlinedAt: !412, atomGroup: 9, atomRank: 1)
!434 = !DILocation(line: 135, column: 51, scope: !139, inlinedAt: !412, atomGroup: 10, atomRank: 1)
!435 = !DILocation(line: 136, column: 51, scope: !139, inlinedAt: !412, atomGroup: 11, atomRank: 1)
!436 = !DILocation(line: 137, column: 51, scope: !139, inlinedAt: !412, atomGroup: 12, atomRank: 1)
!437 = !DILocation(line: 138, column: 51, scope: !139, inlinedAt: !412, atomGroup: 13, atomRank: 1)
!438 = !DILocation(line: 199, column: 5, scope: !389)
!439 = !DILocation(line: 200, column: 1, scope: !389, atomGroup: 3, atomRank: 1)
!440 = !DISubprogram(name: "Fade_DrawScreen", scope: !39, file: !39, line: 77, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!441 = !DISubprogram(name: "PortQuit_Draw", scope: !39, file: !39, line: 184, type: !442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DISubroutineType(types: !443)
!443 = !{null, !72}
!444 = !DISubprogram(name: "FontIcon_Tick", scope: !39, file: !39, line: 78, type: !128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubprogram(name: "PadWatch_Update", scope: !39, file: !39, line: 79, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!446 = !DISubprogram(name: "PadWatch_Draw", scope: !39, file: !39, line: 80, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubprogram(name: "Dbg_ProfColor", scope: !39, file: !39, line: 73, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{null, !368, !8}
!450 = !DISubprogram(name: "Dbg_EndFrame", scope: !386, file: !386, line: 8, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!451 = !DISubprogram(name: "Vu0_CheckState", scope: !39, file: !39, line: 81, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!452 = !DISubprogram(name: "Vsync_Wait", scope: !453, file: !453, line: 87, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!453 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!454 = !DISubroutineType(types: !455)
!455 = !{null, !8}
!456 = !DISubprogram(name: "sceGsSwapDBuff", scope: !63, file: !63, line: 108, type: !457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!457 = !DISubroutineType(types: !458)
!458 = !{null, !73, !71}
!459 = distinct !DISubprogram(name: "Gfx_Stub102118", scope: !39, file: !39, line: 203, type: !460, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!460 = !DISubroutineType(types: !461)
!461 = !{!71}
!462 = !DILocation(line: 204, column: 5, scope: !459, atomGroup: 1, atomRank: 1)
!463 = distinct !DISubprogram(name: "Gfx_ClearScreen", scope: !39, file: !39, line: 208, type: !464, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !466, keyInstructions: true)
!464 = !DISubroutineType(types: !465)
!465 = !{null, !71, !8}
!466 = !{!467, !468}
!467 = !DILocalVariable(name: "fbmsk", arg: 1, scope: !463, file: !39, line: 208, type: !71)
!468 = !DILocalVariable(name: "rgba", arg: 2, scope: !463, file: !39, line: 208, type: !8)
!469 = !DILocation(line: 0, scope: !463)
!470 = !DILocation(line: 209, column: 25, scope: !463)
!471 = !DILocation(line: 209, column: 31, scope: !463)
!472 = !DILocation(line: 209, column: 19, scope: !463)
!473 = !DILocation(line: 209, column: 5, scope: !463)
!474 = !DILocation(line: 210, column: 5, scope: !463)
!475 = !DILocation(line: 211, column: 5, scope: !463)
!476 = !DILocation(line: 212, column: 5, scope: !463)
!477 = !DILocation(line: 213, column: 5, scope: !463)
!478 = !DILocation(line: 214, column: 25, scope: !463)
!479 = !DILocation(line: 214, column: 31, scope: !463)
!480 = !DILocation(line: 214, column: 19, scope: !463)
!481 = !DILocation(line: 214, column: 5, scope: !463)
!482 = !DILocation(line: 215, column: 1, scope: !463, atomGroup: 1, atomRank: 1)
!483 = !DISubprogram(name: "Dma_AddFrame", scope: !12, file: !12, line: 147, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !71, !71, !71}
!486 = !DISubprogram(name: "Dma_AddScissor", scope: !12, file: !12, line: 149, type: !487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubroutineType(types: !488)
!488 = !{null, !71, !71, !71, !71}
!489 = !DISubprogram(name: "Dma_AddZbuf", scope: !12, file: !12, line: 155, type: !140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubprogram(name: "Dma_AddFillRect", scope: !12, file: !12, line: 158, type: !491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = !DISubroutineType(types: !492)
!492 = !{null, !71, !71, !71, !71, !8}
!493 = distinct !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !39, file: !39, line: 218, type: !40, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !494, keyInstructions: true)
!494 = !{!495}
!495 = !DILocalVariable(name: "p", scope: !493, file: !39, line: 219, type: !10)
!496 = !DILocation(line: 219, column: 61, scope: !493, atomGroup: 1, atomRank: 3)
!497 = !DILocation(line: 219, column: 34, scope: !493, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 0, scope: !493)
!499 = !DILocalVariable(name: "pp", arg: 1, scope: !500, file: !39, line: 226, type: !503)
!500 = distinct !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !39, file: !39, line: 226, type: !501, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !504, keyInstructions: true)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !503}
!503 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!504 = !{!499}
!505 = !DILocation(line: 0, scope: !500, inlinedAt: !506)
!506 = distinct !DILocation(line: 221, column: 5, scope: !493)
!507 = !DILocation(line: 227, column: 17, scope: !500, inlinedAt: !506, atomGroup: 1, atomRank: 1)
!508 = !DILocation(line: 228, column: 5, scope: !500, inlinedAt: !506)
!509 = !DILocation(line: 228, column: 17, scope: !500, inlinedAt: !506, atomGroup: 2, atomRank: 1)
!510 = !DILocation(line: 229, column: 10, scope: !500, inlinedAt: !506, atomGroup: 3, atomRank: 2)
!511 = !DILocation(line: 230, column: 17, scope: !500, inlinedAt: !506, atomGroup: 4, atomRank: 1)
!512 = !DILocation(line: 231, column: 5, scope: !500, inlinedAt: !506)
!513 = !DILocation(line: 231, column: 17, scope: !500, inlinedAt: !506, atomGroup: 5, atomRank: 1)
!514 = !DILocation(line: 232, column: 10, scope: !500, inlinedAt: !506, atomGroup: 6, atomRank: 2)
!515 = !DILocation(line: 233, column: 17, scope: !500, inlinedAt: !506, atomGroup: 7, atomRank: 1)
!516 = !DILocation(line: 234, column: 5, scope: !500, inlinedAt: !506)
!517 = !DILocation(line: 234, column: 17, scope: !500, inlinedAt: !506, atomGroup: 8, atomRank: 1)
!518 = !DILocation(line: 235, column: 10, scope: !500, inlinedAt: !506, atomGroup: 9, atomRank: 2)
!519 = !DILocation(line: 236, column: 17, scope: !500, inlinedAt: !506, atomGroup: 10, atomRank: 1)
!520 = !DILocation(line: 237, column: 5, scope: !500, inlinedAt: !506)
!521 = !DILocation(line: 237, column: 17, scope: !500, inlinedAt: !506, atomGroup: 11, atomRank: 1)
!522 = !DILocation(line: 238, column: 10, scope: !500, inlinedAt: !506, atomGroup: 12, atomRank: 2)
!523 = !DILocation(line: 239, column: 27, scope: !500, inlinedAt: !506)
!524 = !DILocation(line: 239, column: 33, scope: !500, inlinedAt: !506)
!525 = !DILocation(line: 239, column: 20, scope: !500, inlinedAt: !506)
!526 = !DILocation(line: 239, column: 20, scope: !500, inlinedAt: !506, atomGroup: 13, atomRank: 2)
!527 = !DILocation(line: 239, column: 17, scope: !500, inlinedAt: !506, atomGroup: 13, atomRank: 1)
!528 = !DILocation(line: 240, column: 5, scope: !500, inlinedAt: !506)
!529 = !DILocation(line: 240, column: 17, scope: !500, inlinedAt: !506, atomGroup: 14, atomRank: 1)
!530 = !DILocation(line: 241, column: 10, scope: !500, inlinedAt: !506, atomGroup: 15, atomRank: 2)
!531 = !DILocation(line: 242, column: 17, scope: !500, inlinedAt: !506, atomGroup: 16, atomRank: 1)
!532 = !DILocation(line: 243, column: 5, scope: !500, inlinedAt: !506)
!533 = !DILocation(line: 243, column: 17, scope: !500, inlinedAt: !506, atomGroup: 17, atomRank: 1)
!534 = !DILocation(line: 244, column: 10, scope: !500, inlinedAt: !506, atomGroup: 18, atomRank: 2)
!535 = !DILocation(line: 245, column: 17, scope: !500, inlinedAt: !506, atomGroup: 19, atomRank: 1)
!536 = !DILocation(line: 246, column: 5, scope: !500, inlinedAt: !506)
!537 = !DILocation(line: 246, column: 17, scope: !500, inlinedAt: !506, atomGroup: 20, atomRank: 1)
!538 = !DILocation(line: 247, column: 10, scope: !500, inlinedAt: !506, atomGroup: 21, atomRank: 2)
!539 = !DILocation(line: 248, column: 17, scope: !500, inlinedAt: !506, atomGroup: 22, atomRank: 1)
!540 = !DILocation(line: 249, column: 5, scope: !500, inlinedAt: !506)
!541 = !DILocation(line: 249, column: 17, scope: !500, inlinedAt: !506, atomGroup: 23, atomRank: 1)
!542 = !DILocation(line: 250, column: 10, scope: !500, inlinedAt: !506, atomGroup: 24, atomRank: 2)
!543 = !DILocation(line: 251, column: 17, scope: !500, inlinedAt: !506, atomGroup: 25, atomRank: 1)
!544 = !DILocation(line: 252, column: 5, scope: !500, inlinedAt: !506)
!545 = !DILocation(line: 252, column: 17, scope: !500, inlinedAt: !506, atomGroup: 26, atomRank: 1)
!546 = !DILocation(line: 253, column: 10, scope: !500, inlinedAt: !506, atomGroup: 27, atomRank: 2)
!547 = !DILocation(line: 254, column: 17, scope: !500, inlinedAt: !506, atomGroup: 28, atomRank: 1)
!548 = !DILocation(line: 255, column: 5, scope: !500, inlinedAt: !506)
!549 = !DILocation(line: 255, column: 17, scope: !500, inlinedAt: !506, atomGroup: 29, atomRank: 1)
!550 = !DILocation(line: 256, column: 10, scope: !500, inlinedAt: !506, atomGroup: 30, atomRank: 2)
!551 = !DILocation(line: 257, column: 17, scope: !500, inlinedAt: !506, atomGroup: 31, atomRank: 1)
!552 = !DILocation(line: 258, column: 5, scope: !500, inlinedAt: !506)
!553 = !DILocation(line: 258, column: 17, scope: !500, inlinedAt: !506, atomGroup: 32, atomRank: 1)
!554 = !DILocation(line: 259, column: 10, scope: !500, inlinedAt: !506, atomGroup: 33, atomRank: 2)
!555 = !DILocation(line: 260, column: 17, scope: !500, inlinedAt: !506, atomGroup: 34, atomRank: 1)
!556 = !DILocation(line: 261, column: 5, scope: !500, inlinedAt: !506)
!557 = !DILocation(line: 261, column: 17, scope: !500, inlinedAt: !506, atomGroup: 35, atomRank: 1)
!558 = !DILocation(line: 262, column: 10, scope: !500, inlinedAt: !506, atomGroup: 36, atomRank: 2)
!559 = !DILocation(line: 263, column: 17, scope: !500, inlinedAt: !506, atomGroup: 37, atomRank: 1)
!560 = !DILocation(line: 264, column: 5, scope: !500, inlinedAt: !506)
!561 = !DILocation(line: 264, column: 17, scope: !500, inlinedAt: !506, atomGroup: 38, atomRank: 1)
!562 = !DILocation(line: 265, column: 10, scope: !500, inlinedAt: !506, atomGroup: 39, atomRank: 2)
!563 = !DILocation(line: 222, column: 19, scope: !493)
!564 = !DILocation(line: 222, column: 5, scope: !493)
!565 = !DILocation(line: 223, column: 1, scope: !493, atomGroup: 2, atomRank: 1)
!566 = !DISubprogram(name: "Dma_BeginDirect", scope: !12, file: !12, line: 125, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{!376}
!569 = !DILocation(line: 0, scope: !500)
!570 = !DILocation(line: 227, column: 6, scope: !500)
!571 = !DILocation(line: 227, column: 17, scope: !500, atomGroup: 1, atomRank: 1)
!572 = !DILocation(line: 228, column: 6, scope: !500)
!573 = !DILocation(line: 228, column: 5, scope: !500)
!574 = !DILocation(line: 228, column: 17, scope: !500, atomGroup: 2, atomRank: 1)
!575 = !DILocation(line: 229, column: 10, scope: !500)
!576 = !DILocation(line: 229, column: 10, scope: !500, atomGroup: 3, atomRank: 2)
!577 = !DILocation(line: 229, column: 10, scope: !500, atomGroup: 3, atomRank: 1)
!578 = !DILocation(line: 230, column: 17, scope: !500, atomGroup: 4, atomRank: 1)
!579 = !DILocation(line: 231, column: 6, scope: !500)
!580 = !DILocation(line: 231, column: 5, scope: !500)
!581 = !DILocation(line: 231, column: 17, scope: !500, atomGroup: 5, atomRank: 1)
!582 = !DILocation(line: 232, column: 10, scope: !500)
!583 = !DILocation(line: 232, column: 10, scope: !500, atomGroup: 6, atomRank: 2)
!584 = !DILocation(line: 232, column: 10, scope: !500, atomGroup: 6, atomRank: 1)
!585 = !DILocation(line: 233, column: 17, scope: !500, atomGroup: 7, atomRank: 1)
!586 = !DILocation(line: 234, column: 6, scope: !500)
!587 = !DILocation(line: 234, column: 5, scope: !500)
!588 = !DILocation(line: 234, column: 17, scope: !500, atomGroup: 8, atomRank: 1)
!589 = !DILocation(line: 235, column: 10, scope: !500)
!590 = !DILocation(line: 235, column: 10, scope: !500, atomGroup: 9, atomRank: 2)
!591 = !DILocation(line: 235, column: 10, scope: !500, atomGroup: 9, atomRank: 1)
!592 = !DILocation(line: 236, column: 17, scope: !500, atomGroup: 10, atomRank: 1)
!593 = !DILocation(line: 237, column: 6, scope: !500)
!594 = !DILocation(line: 237, column: 5, scope: !500)
!595 = !DILocation(line: 237, column: 17, scope: !500, atomGroup: 11, atomRank: 1)
!596 = !DILocation(line: 238, column: 10, scope: !500)
!597 = !DILocation(line: 238, column: 10, scope: !500, atomGroup: 12, atomRank: 2)
!598 = !DILocation(line: 238, column: 10, scope: !500, atomGroup: 12, atomRank: 1)
!599 = !DILocation(line: 239, column: 27, scope: !500)
!600 = !DILocation(line: 239, column: 33, scope: !500)
!601 = !DILocation(line: 239, column: 20, scope: !500)
!602 = !DILocation(line: 239, column: 20, scope: !500, atomGroup: 13, atomRank: 2)
!603 = !DILocation(line: 239, column: 17, scope: !500, atomGroup: 13, atomRank: 1)
!604 = !DILocation(line: 240, column: 6, scope: !500)
!605 = !DILocation(line: 240, column: 5, scope: !500)
!606 = !DILocation(line: 240, column: 17, scope: !500, atomGroup: 14, atomRank: 1)
!607 = !DILocation(line: 241, column: 10, scope: !500)
!608 = !DILocation(line: 241, column: 10, scope: !500, atomGroup: 15, atomRank: 2)
!609 = !DILocation(line: 241, column: 10, scope: !500, atomGroup: 15, atomRank: 1)
!610 = !DILocation(line: 242, column: 17, scope: !500, atomGroup: 16, atomRank: 1)
!611 = !DILocation(line: 243, column: 6, scope: !500)
!612 = !DILocation(line: 243, column: 5, scope: !500)
!613 = !DILocation(line: 243, column: 17, scope: !500, atomGroup: 17, atomRank: 1)
!614 = !DILocation(line: 244, column: 10, scope: !500)
!615 = !DILocation(line: 244, column: 10, scope: !500, atomGroup: 18, atomRank: 2)
!616 = !DILocation(line: 244, column: 10, scope: !500, atomGroup: 18, atomRank: 1)
!617 = !DILocation(line: 245, column: 17, scope: !500, atomGroup: 19, atomRank: 1)
!618 = !DILocation(line: 246, column: 6, scope: !500)
!619 = !DILocation(line: 246, column: 5, scope: !500)
!620 = !DILocation(line: 246, column: 17, scope: !500, atomGroup: 20, atomRank: 1)
!621 = !DILocation(line: 247, column: 10, scope: !500)
!622 = !DILocation(line: 247, column: 10, scope: !500, atomGroup: 21, atomRank: 2)
!623 = !DILocation(line: 247, column: 10, scope: !500, atomGroup: 21, atomRank: 1)
!624 = !DILocation(line: 248, column: 17, scope: !500, atomGroup: 22, atomRank: 1)
!625 = !DILocation(line: 249, column: 6, scope: !500)
!626 = !DILocation(line: 249, column: 5, scope: !500)
!627 = !DILocation(line: 249, column: 17, scope: !500, atomGroup: 23, atomRank: 1)
!628 = !DILocation(line: 250, column: 10, scope: !500)
!629 = !DILocation(line: 250, column: 10, scope: !500, atomGroup: 24, atomRank: 2)
!630 = !DILocation(line: 250, column: 10, scope: !500, atomGroup: 24, atomRank: 1)
!631 = !DILocation(line: 251, column: 17, scope: !500, atomGroup: 25, atomRank: 1)
!632 = !DILocation(line: 252, column: 6, scope: !500)
!633 = !DILocation(line: 252, column: 5, scope: !500)
!634 = !DILocation(line: 252, column: 17, scope: !500, atomGroup: 26, atomRank: 1)
!635 = !DILocation(line: 253, column: 10, scope: !500)
!636 = !DILocation(line: 253, column: 10, scope: !500, atomGroup: 27, atomRank: 2)
!637 = !DILocation(line: 253, column: 10, scope: !500, atomGroup: 27, atomRank: 1)
!638 = !DILocation(line: 254, column: 17, scope: !500, atomGroup: 28, atomRank: 1)
!639 = !DILocation(line: 255, column: 6, scope: !500)
!640 = !DILocation(line: 255, column: 5, scope: !500)
!641 = !DILocation(line: 255, column: 17, scope: !500, atomGroup: 29, atomRank: 1)
!642 = !DILocation(line: 256, column: 10, scope: !500)
!643 = !DILocation(line: 256, column: 10, scope: !500, atomGroup: 30, atomRank: 2)
!644 = !DILocation(line: 256, column: 10, scope: !500, atomGroup: 30, atomRank: 1)
!645 = !DILocation(line: 257, column: 17, scope: !500, atomGroup: 31, atomRank: 1)
!646 = !DILocation(line: 258, column: 6, scope: !500)
!647 = !DILocation(line: 258, column: 5, scope: !500)
!648 = !DILocation(line: 258, column: 17, scope: !500, atomGroup: 32, atomRank: 1)
!649 = !DILocation(line: 259, column: 10, scope: !500)
!650 = !DILocation(line: 259, column: 10, scope: !500, atomGroup: 33, atomRank: 2)
!651 = !DILocation(line: 259, column: 10, scope: !500, atomGroup: 33, atomRank: 1)
!652 = !DILocation(line: 260, column: 17, scope: !500, atomGroup: 34, atomRank: 1)
!653 = !DILocation(line: 261, column: 6, scope: !500)
!654 = !DILocation(line: 261, column: 5, scope: !500)
!655 = !DILocation(line: 261, column: 17, scope: !500, atomGroup: 35, atomRank: 1)
!656 = !DILocation(line: 262, column: 10, scope: !500)
!657 = !DILocation(line: 262, column: 10, scope: !500, atomGroup: 36, atomRank: 2)
!658 = !DILocation(line: 262, column: 10, scope: !500, atomGroup: 36, atomRank: 1)
!659 = !DILocation(line: 263, column: 17, scope: !500, atomGroup: 37, atomRank: 1)
!660 = !DILocation(line: 264, column: 6, scope: !500)
!661 = !DILocation(line: 264, column: 5, scope: !500)
!662 = !DILocation(line: 264, column: 17, scope: !500, atomGroup: 38, atomRank: 1)
!663 = !DILocation(line: 265, column: 10, scope: !500)
!664 = !DILocation(line: 265, column: 10, scope: !500, atomGroup: 39, atomRank: 2)
!665 = !DILocation(line: 265, column: 10, scope: !500, atomGroup: 39, atomRank: 1)
!666 = !DILocation(line: 266, column: 1, scope: !500, atomGroup: 40, atomRank: 1)
!667 = !DISubprogram(name: "Dma_EndDirect", scope: !12, file: !12, line: 126, type: !668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !376}
!670 = distinct !DISubprogram(name: "Gfx_Stub102438", scope: !39, file: !39, line: 269, type: !40, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!671 = !DILocation(line: 270, column: 1, scope: !670, atomGroup: 1, atomRank: 1)
!672 = distinct !DISubprogram(name: "Gfx_Stub102440", scope: !39, file: !39, line: 273, type: !40, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!673 = !DILocation(line: 274, column: 1, scope: !672, atomGroup: 1, atomRank: 1)
!674 = distinct !DISubprogram(name: "Gfx_MarkPass", scope: !39, file: !39, line: 277, type: !128, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !675, keyInstructions: true)
!675 = !{!676}
!676 = !DILocalVariable(name: "pass", arg: 1, scope: !674, file: !39, line: 277, type: !71)
!677 = !DILocation(line: 0, scope: !674)
!678 = !DILocation(line: 278, column: 1, scope: !674, atomGroup: 1, atomRank: 1)
!679 = distinct !DISubprogram(name: "Gfx_Stub102450", scope: !39, file: !39, line: 281, type: !40, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!680 = !DILocation(line: 282, column: 1, scope: !679, atomGroup: 1, atomRank: 1)
