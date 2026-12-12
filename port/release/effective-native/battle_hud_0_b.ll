; ModuleID = '/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c'
source_filename = "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.BtlMenuTex = type { [32 x i8], i32, i32, [8 x i8], i64, [8 x i8] }
%struct.BtlMenuItem = type { [2 x i16], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BtlMenuList = type { i32, [10 x i32], i32, [10 x i32], [10 x i32] }
%struct.EsenciaSkillPage = type { [160 x i8], [7 x [160 x i8]], [5 x [160 x i8]], i32, i32, [7 x i32], [7 x i32], i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BtlMenuEvent = type { i32, i32, i32, i32, i32 }

@gBtlMenu = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@BtlMenu_GetItemText.line = internal global [32 x i16] zeroinitializer, align 16, !dbg !0
@gPortTboSpar = external local_unnamed_addr global i32, align 4
@sEsenciaPauseSkin = internal unnamed_addr global i32 0, align 4, !dbg !160
@.str = private unnamed_addr constant [13 x i8] c"mod_language\00", align 1, !dbg !140
@.str.1 = private unnamed_addr constant [6 x i8] c"PAUSA\00", align 1, !dbg !145
@.str.2 = private unnamed_addr constant [7 x i8] c"PAUSED\00", align 1, !dbg !150
@.str.3 = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !155
@gPauseMenuWhich = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gPauseMenuCpuLevelCursor = external global [0 x i32], align 4
@.str.4 = private unnamed_addr constant [9 x i8] c"Continue\00", align 1, !dbg !162
@.str.5 = private unnamed_addr constant [10 x i8] c"Continuar\00", align 1, !dbg !167
@.str.6 = private unnamed_addr constant [12 x i8] c"View skills\00", align 1, !dbg !172
@.str.7 = private unnamed_addr constant [16 x i8] c"Ver habilidades\00", align 1, !dbg !177
@.str.8 = private unnamed_addr constant [17 x i8] c"Leave tournament\00", align 1, !dbg !180
@.str.9 = private unnamed_addr constant [17 x i8] c"Salir del torneo\00", align 1, !dbg !185
@.str.10 = private unnamed_addr constant [20 x i8] c"Surrender and leave\00", align 1, !dbg !187
@.str.11 = private unnamed_addr constant [17 x i8] c"Rendirse y salir\00", align 1, !dbg !192
@.str.12 = private unnamed_addr constant [20 x i8] c"Guardar repetici\C3\B3n\00", align 1, !dbg !194
@BtlMenu_EnglishLabel.labels = internal unnamed_addr constant [26 x i32] [i32 ptrtoint (ptr @.str.13 to i32), i32 ptrtoint (ptr @.str.14 to i32), i32 ptrtoint (ptr @.str.15 to i32), i32 ptrtoint (ptr @.str.16 to i32), i32 ptrtoint (ptr @.str.17 to i32), i32 ptrtoint (ptr @.str.18 to i32), i32 ptrtoint (ptr @.str.19 to i32), i32 ptrtoint (ptr @.str.20 to i32), i32 ptrtoint (ptr @.str.21 to i32), i32 ptrtoint (ptr @.str.22 to i32), i32 ptrtoint (ptr @.str.23 to i32), i32 0, i32 ptrtoint (ptr @.str.24 to i32), i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 ptrtoint (ptr @.str.25 to i32), i32 ptrtoint (ptr @.str.26 to i32), i32 ptrtoint (ptr @.str.27 to i32), i32 ptrtoint (ptr @.str.28 to i32), i32 ptrtoint (ptr @.str.29 to i32), i32 ptrtoint (ptr @.str.30 to i32), i32 ptrtoint (ptr @.str.31 to i32)], align 16, !dbg !245
@.str.13 = private unnamed_addr constant [4 x i8] c"Yes\00", align 1, !dbg !196
@.str.14 = private unnamed_addr constant [3 x i8] c"No\00", align 1, !dbg !201
@.str.15 = private unnamed_addr constant [7 x i8] c"Resume\00", align 1, !dbg !206
@.str.16 = private unnamed_addr constant [12 x i8] c"Fight again\00", align 1, !dbg !208
@.str.17 = private unnamed_addr constant [7 x i8] c"Skills\00", align 1, !dbg !210
@.str.18 = private unnamed_addr constant [27 x i8] c"Return to character select\00", align 1, !dbg !212
@.str.19 = private unnamed_addr constant [20 x i8] c"Return to main menu\00", align 1, !dbg !215
@.str.20 = private unnamed_addr constant [22 x i8] c"Return to versus menu\00", align 1, !dbg !217
@.str.21 = private unnamed_addr constant [8 x i8] c"Give up\00", align 1, !dbg !219
@.str.22 = private unnamed_addr constant [9 x i8] c"Controls\00", align 1, !dbg !222
@.str.23 = private unnamed_addr constant [16 x i8] c"Resume training\00", align 1, !dbg !224
@.str.24 = private unnamed_addr constant [10 x i8] c"CPU level\00", align 1, !dbg !226
@.str.25 = private unnamed_addr constant [16 x i8] c"Reset positions\00", align 1, !dbg !228
@.str.26 = private unnamed_addr constant [12 x i8] c"Exit battle\00", align 1, !dbg !230
@.str.27 = private unnamed_addr constant [12 x i8] c"Save replay\00", align 1, !dbg !232
@.str.28 = private unnamed_addr constant [12 x i8] c"View replay\00", align 1, !dbg !234
@.str.29 = private unnamed_addr constant [14 x i8] c"Resume replay\00", align 1, !dbg !236
@.str.30 = private unnamed_addr constant [12 x i8] c"Exit replay\00", align 1, !dbg !241
@.str.31 = private unnamed_addr constant [13 x i8] c"Replay again\00", align 1, !dbg !243
@BtlText_EsenciaLine.labels = internal unnamed_addr constant [2 x [4 x i32]] [[4 x i32] [i32 ptrtoint (ptr @.str.32 to i32), i32 ptrtoint (ptr @.str.33 to i32), i32 ptrtoint (ptr @.str.34 to i32), i32 ptrtoint (ptr @.str.35 to i32)], [4 x i32] [i32 ptrtoint (ptr @.str.36 to i32), i32 ptrtoint (ptr @.str.37 to i32), i32 ptrtoint (ptr @.str.38 to i32), i32 ptrtoint (ptr @.str.39 to i32)]], align 16, !dbg !276
@.str.32 = private unnamed_addr constant [5 x i8] c"Left\00", align 1, !dbg !257
@.str.33 = private unnamed_addr constant [3 x i8] c"Up\00", align 1, !dbg !262
@.str.34 = private unnamed_addr constant [6 x i8] c"Right\00", align 1, !dbg !264
@.str.35 = private unnamed_addr constant [5 x i8] c"Down\00", align 1, !dbg !266
@.str.36 = private unnamed_addr constant [5 x i8] c"Izq.\00", align 1, !dbg !268
@.str.37 = private unnamed_addr constant [7 x i8] c"Arriba\00", align 1, !dbg !270
@.str.38 = private unnamed_addr constant [5 x i8] c"Der.\00", align 1, !dbg !272
@.str.39 = private unnamed_addr constant [6 x i8] c"Abajo\00", align 1, !dbg !274

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_BeginDraw(ptr noundef initializes((0, 4)) %0) local_unnamed_addr #0 !dbg !321 {
    #dbg_value(ptr %0, !327, !DIExpression(), !328)
  %2 = tail call ptr @Dma_BeginDirect() #16, !dbg !329
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !330
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !331
  tail call void @Gfx_PutDefaultEnv(ptr noundef nonnull %0) #16, !dbg !332
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !333
  store i64 1152921504606879746, ptr addrspace(271) %4, align 8, !dbg !334
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !335
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !336
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !337
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !338
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !339
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !340
  store i64 0, ptr addrspace(271) %8, align 8, !dbg !341
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !342
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !343
  store i64 71, ptr addrspace(271) %10, align 8, !dbg !344
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !345
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !346
  store ptr addrspace(271) %12, ptr %0, align 4, !dbg !347
  store i64 5117051104, ptr addrspace(271) %12, align 8, !dbg !348
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !349
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !350
  store i64 78, ptr addrspace(271) %14, align 8, !dbg !351
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !352
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !353
  store ptr addrspace(271) %16, ptr %0, align 4, !dbg !354
  ret void, !dbg !355
}

; Function Attrs: noimplicitfloat
declare !dbg !356 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !360 dso_local void @Gfx_PutDefaultEnv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_EndDraw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !361 {
    #dbg_value(ptr %0, !363, !DIExpression(), !364)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !365
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !365
  tail call void @Dma_EndDirect(ptr noundef %3) #16, !dbg !366
  ret void, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_PutSprite(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #2 !dbg !371 {
    #dbg_value(ptr %0, !375, !DIExpression(), !387)
    #dbg_value(i32 %1, !376, !DIExpression(), !387)
    #dbg_value(i32 %2, !377, !DIExpression(), !387)
    #dbg_value(i32 %3, !378, !DIExpression(), !387)
    #dbg_value(i32 %4, !379, !DIExpression(), !387)
    #dbg_value(i32 %5, !380, !DIExpression(), !387)
    #dbg_value(i32 %6, !381, !DIExpression(), !387)
    #dbg_value(i32 %7, !382, !DIExpression(), !387)
    #dbg_value(i32 %8, !383, !DIExpression(), !387)
    #dbg_value(i32 %9, !384, !DIExpression(), !387)
    #dbg_value(i32 %10, !385, !DIExpression(), !387)
    #dbg_value(i32 %11, !386, !DIExpression(), !387)
  %13 = add nsw i32 %1, 1792, !dbg !388
    #dbg_value(i32 %13, !376, !DIExpression(), !387)
  %14 = add nsw i32 %2, 1824, !dbg !389
    #dbg_value(i32 %14, !377, !DIExpression(), !387)
  %15 = add nsw i32 %3, 1792, !dbg !390
    #dbg_value(i32 %15, !378, !DIExpression(), !387)
  %16 = add nsw i32 %4, 1824, !dbg !391
    #dbg_value(i32 %16, !379, !DIExpression(), !387)
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !392
  store i64 -8935141660703031295, ptr addrspace(271) %17, align 8, !dbg !393
  %18 = load ptr addrspace(271), ptr %0, align 4, !dbg !394
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !395
  store i64 1397954288, ptr addrspace(271) %19, align 8, !dbg !396
  %20 = load ptr addrspace(271), ptr %0, align 4, !dbg !397
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !398
  store ptr addrspace(271) %21, ptr %0, align 4, !dbg !399
  store i64 342, ptr addrspace(271) %21, align 8, !dbg !400
  %22 = load ptr addrspace(271), ptr %0, align 4, !dbg !401
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !402
  store i64 0, ptr addrspace(271) %23, align 8, !dbg !403
  %24 = load ptr addrspace(271), ptr %0, align 4, !dbg !404
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !405
  store ptr addrspace(271) %25, ptr %0, align 4, !dbg !406
    #dbg_value(i32 %10, !407, !DIExpression(), !418)
    #dbg_value(i32 %11, !412, !DIExpression(), !418)
  %26 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !420
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !421
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !422
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !422
  %30 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %29, i32 %11, !dbg !423
    #dbg_value(ptr addrspace(271) %30, !413, !DIExpression(), !418)
  %31 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %29, i32 %10, !dbg !424
    #dbg_value(ptr addrspace(271) %31, !414, !DIExpression(), !418)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 36, !dbg !425
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !426
    #dbg_value(i32 %33, !415, !DIExpression(), !418)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !427
  %35 = load i32, ptr addrspace(271) %34, align 8, !dbg !428
    #dbg_value(i32 %35, !416, !DIExpression(), !418)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 48, !dbg !429
  %37 = load i64, ptr addrspace(271) %36, align 8, !dbg !430
    #dbg_value(i64 %37, !417, !DIExpression(), !418)
  %38 = add nsw i32 %33, 10752, !dbg !431
  %39 = zext i32 %38 to i64, !dbg !432
  %40 = shl i64 %39, 37, !dbg !433
    #dbg_value(i64 poison, !417, !DIExpression(), !418)
  %41 = add nsw i32 %35, 10816, !dbg !434
  %42 = sext i32 %41 to i64, !dbg !435
    #dbg_value(i64 poison, !417, !DIExpression(), !418)
  %43 = or i64 %37, %40, !dbg !436
  %44 = or i64 %43, %42, !dbg !436
  %45 = or i64 %44, 17179869184, !dbg !436
    #dbg_value(i64 %45, !417, !DIExpression(), !418)
  store i64 %45, ptr addrspace(271) %25, align 8, !dbg !437
  %46 = zext i32 %9 to i64, !dbg !438
  %47 = or disjoint i64 %46, 4575657221408423936, !dbg !439
  %48 = load ptr addrspace(271), ptr %0, align 4, !dbg !440
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !441
  store i64 %47, ptr addrspace(271) %49, align 8, !dbg !442
  %50 = load ptr addrspace(271), ptr %0, align 4, !dbg !443
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !444
  store ptr addrspace(271) %51, ptr %0, align 4, !dbg !445
  %52 = sext i32 %5 to i64, !dbg !446
  %53 = shl nsw i64 %52, 4, !dbg !447
  %54 = sext i32 %6 to i64, !dbg !448
  %55 = shl nsw i64 %54, 20, !dbg !449
  %56 = or i64 %55, %53, !dbg !450
  store i64 %56, ptr addrspace(271) %51, align 8, !dbg !451
  %57 = sext i32 %13 to i64, !dbg !452
  %58 = shl nsw i64 %57, 4, !dbg !453
  %59 = sext i32 %14 to i64, !dbg !454
  %60 = shl nsw i64 %59, 20, !dbg !455
  %61 = or i64 %58, %60, !dbg !456
  %62 = or i64 %61, -68719476736, !dbg !456
  %63 = load ptr addrspace(271), ptr %0, align 4, !dbg !457
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !458
  store i64 %62, ptr addrspace(271) %64, align 8, !dbg !459
  %65 = load ptr addrspace(271), ptr %0, align 4, !dbg !460
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !461
  store ptr addrspace(271) %66, ptr %0, align 4, !dbg !462
  %67 = sext i32 %7 to i64, !dbg !463
  %68 = shl nsw i64 %67, 4, !dbg !464
  %69 = sext i32 %8 to i64, !dbg !465
  %70 = shl nsw i64 %69, 20, !dbg !466
  %71 = or i64 %70, %68, !dbg !467
  store i64 %71, ptr addrspace(271) %66, align 8, !dbg !468
  %72 = sext i32 %15 to i64, !dbg !469
  %73 = shl nsw i64 %72, 4, !dbg !470
  %74 = sext i32 %16 to i64, !dbg !471
  %75 = shl nsw i64 %74, 20, !dbg !472
  %76 = or i64 %73, %75, !dbg !473
  %77 = or i64 %76, -68719476736, !dbg !473
  %78 = load ptr addrspace(271), ptr %0, align 4, !dbg !474
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !475
  store i64 %77, ptr addrspace(271) %79, align 8, !dbg !476
  %80 = load ptr addrspace(271), ptr %0, align 4, !dbg !477
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !478
  store ptr addrspace(271) %81, ptr %0, align 4, !dbg !479
  ret void, !dbg !480
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 17179869184, 0) i64 @BtlMenu_GetTex0(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !408 {
    #dbg_value(i32 %0, !407, !DIExpression(), !481)
    #dbg_value(i32 %1, !412, !DIExpression(), !481)
  %3 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !482
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !483
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !484
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !484
  %7 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %6, i32 %1, !dbg !485
    #dbg_value(ptr addrspace(271) %7, !413, !DIExpression(), !481)
  %8 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %6, i32 %0, !dbg !486
    #dbg_value(ptr addrspace(271) %8, !414, !DIExpression(), !481)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !487
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !488
    #dbg_value(i32 %10, !415, !DIExpression(), !481)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !489
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !490
    #dbg_value(i32 %12, !416, !DIExpression(), !481)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !491
  %14 = load i64, ptr addrspace(271) %13, align 8, !dbg !492
    #dbg_value(i64 %14, !417, !DIExpression(), !481)
  %15 = add nsw i32 %10, 10752, !dbg !493
  %16 = zext i32 %15 to i64, !dbg !494
  %17 = shl i64 %16, 37, !dbg !495
    #dbg_value(i64 poison, !417, !DIExpression(), !481)
  %18 = add nsw i32 %12, 10816, !dbg !496
  %19 = sext i32 %18 to i64, !dbg !497
    #dbg_value(i64 poison, !417, !DIExpression(), !481)
  %20 = or i64 %14, %17, !dbg !498
  %21 = or i64 %20, %19, !dbg !499
  %22 = or i64 %21, 17179869184, !dbg !499
    #dbg_value(i64 %22, !417, !DIExpression(), !481)
  ret i64 %22, !dbg !500
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_PutMirrored(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #2 !dbg !501 {
    #dbg_value(ptr %0, !505, !DIExpression(), !520)
    #dbg_value(i32 %1, !506, !DIExpression(), !520)
    #dbg_value(i32 %2, !507, !DIExpression(), !520)
    #dbg_value(i32 %3, !508, !DIExpression(), !520)
    #dbg_value(i32 %4, !509, !DIExpression(), !520)
    #dbg_value(i32 %5, !510, !DIExpression(), !520)
    #dbg_value(i32 %6, !511, !DIExpression(), !520)
    #dbg_value(i32 %7, !512, !DIExpression(), !520)
    #dbg_value(i32 %8, !513, !DIExpression(), !520)
  %10 = sub nsw i32 %2, %1, !dbg !521
  %11 = sdiv i32 %10, 2, !dbg !522
    #dbg_value(i32 %11, !514, !DIExpression(), !520)
  %12 = sub nsw i32 %4, %3, !dbg !523
  %13 = sdiv i32 %12, 2, !dbg !524
    #dbg_value(i32 %13, !515, !DIExpression(), !520)
    #dbg_value(i32 poison, !516, !DIExpression(), !520)
    #dbg_value(i32 poison, !517, !DIExpression(), !520)
  %14 = add i32 %1, 1792, !dbg !525
  %15 = add i32 %14, %11, !dbg !526
    #dbg_value(i32 %15, !516, !DIExpression(), !520)
  %16 = add i32 %3, 1824, !dbg !527
  %17 = add i32 %16, %13, !dbg !528
    #dbg_value(i32 %17, !517, !DIExpression(), !520)
  %18 = load ptr addrspace(271), ptr %0, align 4, !dbg !529
  store i64 4899916394579132417, ptr addrspace(271) %18, align 8, !dbg !530
  %19 = load ptr addrspace(271), ptr %0, align 4, !dbg !531
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !532
  store i64 5872, ptr addrspace(271) %20, align 8, !dbg !533
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !534
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !535
  store ptr addrspace(271) %22, ptr %0, align 4, !dbg !536
  store i64 342, ptr addrspace(271) %22, align 8, !dbg !537
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !538
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !539
  store i64 0, ptr addrspace(271) %24, align 8, !dbg !540
  %25 = load ptr addrspace(271), ptr %0, align 4, !dbg !541
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !542
  store ptr addrspace(271) %26, ptr %0, align 4, !dbg !543
    #dbg_value(i32 %6, !407, !DIExpression(), !544)
    #dbg_value(i32 %7, !412, !DIExpression(), !544)
  %27 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !546
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !547
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !548
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !548
  %31 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %30, i32 %7, !dbg !549
    #dbg_value(ptr addrspace(271) %31, !413, !DIExpression(), !544)
  %32 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %30, i32 %6, !dbg !550
    #dbg_value(ptr addrspace(271) %32, !414, !DIExpression(), !544)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !551
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !552
    #dbg_value(i32 %34, !415, !DIExpression(), !544)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 32, !dbg !553
  %36 = load i32, ptr addrspace(271) %35, align 8, !dbg !554
    #dbg_value(i32 %36, !416, !DIExpression(), !544)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 48, !dbg !555
  %38 = load i64, ptr addrspace(271) %37, align 8, !dbg !556
    #dbg_value(i64 %38, !417, !DIExpression(), !544)
  %39 = add nsw i32 %34, 10752, !dbg !557
  %40 = zext i32 %39 to i64, !dbg !558
  %41 = shl i64 %40, 37, !dbg !559
    #dbg_value(i64 poison, !417, !DIExpression(), !544)
  %42 = add nsw i32 %36, 10816, !dbg !560
  %43 = sext i32 %42 to i64, !dbg !561
    #dbg_value(i64 poison, !417, !DIExpression(), !544)
  %44 = or i64 %38, %41, !dbg !562
  %45 = or i64 %44, %43, !dbg !562
  %46 = or i64 %45, 17179869184, !dbg !562
    #dbg_value(i64 %46, !417, !DIExpression(), !544)
  store i64 %46, ptr addrspace(271) %26, align 8, !dbg !563
  %47 = zext i32 %5 to i64, !dbg !564
  %48 = or disjoint i64 %47, 4575657221408423936, !dbg !565
  %49 = load ptr addrspace(271), ptr %0, align 4, !dbg !566
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !567
  store i64 %48, ptr addrspace(271) %50, align 8, !dbg !568
  %51 = load ptr addrspace(271), ptr %0, align 4, !dbg !569
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !570
  store ptr addrspace(271) %52, ptr %0, align 4, !dbg !571
  %53 = icmp eq i32 %8, 1, !dbg !572
  br i1 %53, label %54, label %91, !dbg !574

54:                                               ; preds = %9
  store i64 4899916394579132418, ptr addrspace(271) %52, align 8, !dbg !575
  %55 = load ptr addrspace(271), ptr %0, align 4, !dbg !577
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !578
  store i64 21331, ptr addrspace(271) %56, align 8, !dbg !579
  %57 = load ptr addrspace(271), ptr %0, align 4, !dbg !580
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !581
  store ptr addrspace(271) %58, ptr %0, align 4, !dbg !582
  %59 = shl nsw i32 %11, 1, !dbg !583
    #dbg_value(i32 %59, !518, !DIExpression(), !520)
  %60 = shl nsw i32 %13, 1, !dbg !584
    #dbg_value(i32 %60, !519, !DIExpression(), !520)
  store i64 0, ptr addrspace(271) %58, align 8, !dbg !585
  %61 = sext i32 %14 to i64, !dbg !586
  %62 = shl nsw i64 %61, 4, !dbg !587
  %63 = sext i32 %16 to i64, !dbg !588
  %64 = shl nsw i64 %63, 20, !dbg !589
  %65 = or i64 %64, %62, !dbg !590
  %66 = or i64 %65, -68719476736, !dbg !590
  %67 = load ptr addrspace(271), ptr %0, align 4, !dbg !591
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !592
  store i64 %66, ptr addrspace(271) %68, align 8, !dbg !593
  %69 = load ptr addrspace(271), ptr %0, align 4, !dbg !594
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !595
  store ptr addrspace(271) %70, ptr %0, align 4, !dbg !596
  %71 = sext i32 %59 to i64, !dbg !597
  %72 = shl nsw i64 %71, 4, !dbg !598
  %73 = sext i32 %60 to i64, !dbg !599
  %74 = shl nsw i64 %73, 20, !dbg !600
  %75 = or i64 %74, %72, !dbg !601
  store i64 %75, ptr addrspace(271) %70, align 8, !dbg !602
  %76 = sext i32 %15 to i64, !dbg !603
  %77 = shl nsw i64 %76, 4, !dbg !604
  %78 = add nsw i32 %17, %13, !dbg !605
  %79 = sext i32 %78 to i64, !dbg !606
  %80 = shl nsw i64 %79, 20, !dbg !607
  %81 = or i64 %77, %80, !dbg !608
  %82 = or i64 %81, -68719476736, !dbg !608
  %83 = load ptr addrspace(271), ptr %0, align 4, !dbg !609
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8, !dbg !610
  store i64 %82, ptr addrspace(271) %84, align 8, !dbg !611
  %85 = load ptr addrspace(271), ptr %0, align 4, !dbg !612
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !613
  store ptr addrspace(271) %86, ptr %0, align 4, !dbg !614
  store i64 0, ptr addrspace(271) %86, align 8, !dbg !615
  %87 = add nsw i32 %15, %11, !dbg !616
  %88 = sext i32 %87 to i64, !dbg !617
  %89 = shl nsw i64 %88, 4, !dbg !618
  %90 = or i64 %64, %89, !dbg !619
  br label %148, !dbg !620

91:                                               ; preds = %9
  store i64 4899916394579132420, ptr addrspace(271) %52, align 8, !dbg !621
  %92 = load ptr addrspace(271), ptr %0, align 4, !dbg !623
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !624
  store i64 21331, ptr addrspace(271) %93, align 8, !dbg !625
  %94 = load ptr addrspace(271), ptr %0, align 4, !dbg !626
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !627
  store ptr addrspace(271) %95, ptr %0, align 4, !dbg !628
    #dbg_value(i32 %11, !518, !DIExpression(), !520)
    #dbg_value(i32 %13, !519, !DIExpression(), !520)
  store i64 0, ptr addrspace(271) %95, align 8, !dbg !629
  %96 = sext i32 %14 to i64, !dbg !630
  %97 = shl nsw i64 %96, 4, !dbg !631
  %98 = sext i32 %16 to i64, !dbg !632
  %99 = shl nsw i64 %98, 20, !dbg !633
  %100 = or i64 %97, %99, !dbg !634
  %101 = or i64 %100, -68719476736, !dbg !634
  %102 = load ptr addrspace(271), ptr %0, align 4, !dbg !635
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 8, !dbg !636
  store i64 %101, ptr addrspace(271) %103, align 8, !dbg !637
  %104 = load ptr addrspace(271), ptr %0, align 4, !dbg !638
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !639
  store ptr addrspace(271) %105, ptr %0, align 4, !dbg !640
  %106 = sext i32 %11 to i64, !dbg !641
  %107 = shl nsw i64 %106, 4, !dbg !642
  %108 = sext i32 %13 to i64, !dbg !643
  %109 = shl nsw i64 %108, 20, !dbg !644
  %110 = or i64 %109, %107, !dbg !645
  store i64 %110, ptr addrspace(271) %105, align 8, !dbg !646
  %111 = sext i32 %15 to i64, !dbg !647
  %112 = shl nsw i64 %111, 4, !dbg !648
  %113 = sext i32 %17 to i64, !dbg !649
  %114 = shl nsw i64 %113, 20, !dbg !650
  %115 = or i64 %112, %114, !dbg !651
  %116 = or i64 %115, -68719476736, !dbg !651
  %117 = load ptr addrspace(271), ptr %0, align 4, !dbg !652
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 8, !dbg !653
  store i64 %116, ptr addrspace(271) %118, align 8, !dbg !654
  %119 = load ptr addrspace(271), ptr %0, align 4, !dbg !655
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 16, !dbg !656
  store ptr addrspace(271) %120, ptr %0, align 4, !dbg !657
  store i64 0, ptr addrspace(271) %120, align 8, !dbg !658
  %121 = add nsw i32 %15, %11, !dbg !659
  %122 = sext i32 %121 to i64, !dbg !660
  %123 = shl nsw i64 %122, 4, !dbg !661
  %124 = or i64 %123, %99, !dbg !662
  %125 = or i64 %124, -68719476736, !dbg !662
  %126 = load ptr addrspace(271), ptr %0, align 4, !dbg !663
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 8, !dbg !664
  store i64 %125, ptr addrspace(271) %127, align 8, !dbg !665
  %128 = load ptr addrspace(271), ptr %0, align 4, !dbg !666
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !667
  store ptr addrspace(271) %129, ptr %0, align 4, !dbg !668
  store i64 %110, ptr addrspace(271) %129, align 8, !dbg !669
  %130 = load ptr addrspace(271), ptr %0, align 4, !dbg !670
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 8, !dbg !671
  store i64 %116, ptr addrspace(271) %131, align 8, !dbg !672
  %132 = load ptr addrspace(271), ptr %0, align 4, !dbg !673
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !674
  store ptr addrspace(271) %133, ptr %0, align 4, !dbg !675
  store i64 0, ptr addrspace(271) %133, align 8, !dbg !676
  %134 = add nsw i32 %17, %13, !dbg !677
  %135 = sext i32 %134 to i64, !dbg !678
  %136 = shl nsw i64 %135, 20, !dbg !679
  %137 = or i64 %97, %136, !dbg !680
  %138 = or i64 %137, -68719476736, !dbg !680
  %139 = load ptr addrspace(271), ptr %0, align 4, !dbg !681
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 8, !dbg !682
  store i64 %138, ptr addrspace(271) %140, align 8, !dbg !683
  %141 = load ptr addrspace(271), ptr %0, align 4, !dbg !684
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 16, !dbg !685
  store ptr addrspace(271) %142, ptr %0, align 4, !dbg !686
  store i64 %110, ptr addrspace(271) %142, align 8, !dbg !687
  %143 = load ptr addrspace(271), ptr %0, align 4, !dbg !688
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 8, !dbg !689
  store i64 %116, ptr addrspace(271) %144, align 8, !dbg !690
  %145 = load ptr addrspace(271), ptr %0, align 4, !dbg !691
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 16, !dbg !692
  store ptr addrspace(271) %146, ptr %0, align 4, !dbg !693
  store i64 0, ptr addrspace(271) %146, align 8, !dbg !694
  %147 = or i64 %123, %136, !dbg !695
  br label %148

148:                                              ; preds = %91, %54
  %149 = phi i64 [ %147, %91 ], [ %90, %54 ]
  %150 = phi i64 [ %110, %91 ], [ %75, %54 ]
  %151 = phi i64 [ %116, %91 ], [ %82, %54 ]
  %152 = or i64 %149, -68719476736, !dbg !696
  %153 = load ptr addrspace(271), ptr %0, align 4, !dbg !696
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 8, !dbg !696
  store i64 %152, ptr addrspace(271) %154, align 8, !dbg !696
  %155 = load ptr addrspace(271), ptr %0, align 4, !dbg !696
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 16, !dbg !696
  store ptr addrspace(271) %156, ptr %0, align 4, !dbg !696
  store i64 %150, ptr addrspace(271) %156, align 8, !dbg !696
  %157 = load ptr addrspace(271), ptr %0, align 4, !dbg !696
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 8, !dbg !696
  store i64 %151, ptr addrspace(271) %158, align 8, !dbg !696
  %159 = load ptr addrspace(271), ptr %0, align 4, !dbg !696
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !696
  store ptr addrspace(271) %160, ptr %0, align 4, !dbg !696
  ret void, !dbg !697
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_UploadTex() local_unnamed_addr #0 !dbg !698 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !701
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !702
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !701
  tail call void @TexFile_UploadAll(ptr noundef %3, i32 noundef 10816, i32 noundef 10752) #16, !dbg !703
  ret void, !dbg !704
}

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @TexFile_UploadAll(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlMenu_GetDefaultPadType() local_unnamed_addr #5 !dbg !709 {
  ret i32 0, !dbg !712
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlMenu_IsSkillList(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !713 {
    #dbg_value(ptr %0, !718, !DIExpression(), !719)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !720
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !721
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !721
  %5 = icmp eq i32 %4, 3, !dbg !722
  %6 = zext i1 %5 to i32, !dbg !723
  ret i32 %6, !dbg !724
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlMenu_IsControls(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !725 {
    #dbg_value(ptr %0, !727, !DIExpression(), !728)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !729
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !730
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !730
  %5 = icmp eq i32 %4, 4, !dbg !731
  %6 = zext i1 %5 to i32, !dbg !732
  ret i32 %6, !dbg !733
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetText(i32 noundef %0) local_unnamed_addr #3 !dbg !734 {
    #dbg_value(i32 %0, !736, !DIExpression(), !738)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !739
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !740
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !741
    #dbg_value(ptr addrspace(271) %4, !737, !DIExpression(), !738)
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !742
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !742
  %7 = lshr i32 %6, 2, !dbg !743
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %7, !dbg !744
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !745
  ret ptr %9, !dbg !746
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetItemText(i32 noundef %0) local_unnamed_addr #6 !dbg !2 {
    #dbg_value(i32 %0, !303, !DIExpression(), !747)
    #dbg_value(i32 %0, !736, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !748)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !750
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !751
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !752
    #dbg_value(ptr addrspace(271) %4, !737, !DIExpression(), !748)
  %5 = getelementptr i32, ptr addrspace(271) %4, i32 %0, !dbg !753
  %6 = getelementptr i8, ptr addrspace(271) %5, i32 32, !dbg !753
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !753
  %8 = lshr i32 %7, 2, !dbg !754
  %9 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %8, !dbg !755
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !756
    #dbg_value(ptr addrspace(271) %9, !304, !DIExpression(), !747)
  %11 = load i32, ptr @gPortTboSpar, align 4, !dbg !757
  %12 = icmp eq i32 %11, 0, !dbg !758
  br i1 %12, label %150, label %13, !dbg !759

13:                                               ; preds = %1
  %14 = load i16, ptr addrspace(271) %9, align 2, !dbg !760
  %15 = icmp eq i16 %14, -257, !dbg !761
  %16 = select i1 %15, i32 2, i32 0, !dbg !762
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %16, !dbg !762
    #dbg_value(ptr addrspace(271) %17, !305, !DIExpression(), !763)
    #dbg_value(i64 0, !308, !DIExpression(), !763)
  %18 = load i16, ptr addrspace(271) %17, align 2, !dbg !764
  %19 = icmp eq i16 %18, 82, !dbg !766
  br i1 %19, label %20, label %150, !dbg !767

20:                                               ; preds = %13
    #dbg_value(i64 1, !308, !DIExpression(), !763)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2, !dbg !764
  %22 = load i16, ptr addrspace(271) %21, align 2, !dbg !764
  %23 = icmp eq i16 %22, 101, !dbg !766
  br i1 %23, label %24, label %150, !dbg !768

24:                                               ; preds = %20
    #dbg_value(i64 2, !308, !DIExpression(), !763)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !764
  %26 = load i16, ptr addrspace(271) %25, align 2, !dbg !764
  %27 = icmp eq i16 %26, 116, !dbg !766
  br i1 %27, label %28, label %150, !dbg !769

28:                                               ; preds = %24
    #dbg_value(i64 3, !308, !DIExpression(), !763)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 6, !dbg !764
  %30 = load i16, ptr addrspace(271) %29, align 2, !dbg !764
  %31 = icmp eq i16 %30, 117, !dbg !766
  br i1 %31, label %32, label %150, !dbg !770

32:                                               ; preds = %28
    #dbg_value(i64 4, !308, !DIExpression(), !763)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !764
  %34 = load i16, ptr addrspace(271) %33, align 2, !dbg !764
  %35 = icmp eq i16 %34, 114, !dbg !766
  br i1 %35, label %36, label %150, !dbg !771

36:                                               ; preds = %32
    #dbg_value(i64 5, !308, !DIExpression(), !763)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 10, !dbg !764
  %38 = load i16, ptr addrspace(271) %37, align 2, !dbg !764
  %39 = icmp eq i16 %38, 110, !dbg !766
  br i1 %39, label %40, label %150, !dbg !772

40:                                               ; preds = %36
    #dbg_value(i64 6, !308, !DIExpression(), !763)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !764
  %42 = load i16, ptr addrspace(271) %41, align 2, !dbg !764
  %43 = icmp eq i16 %42, 32, !dbg !766
  br i1 %43, label %44, label %150, !dbg !773

44:                                               ; preds = %40
    #dbg_value(i64 7, !308, !DIExpression(), !763)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 14, !dbg !764
  %46 = load i16, ptr addrspace(271) %45, align 2, !dbg !764
  %47 = icmp eq i16 %46, 116, !dbg !766
  br i1 %47, label %48, label %150, !dbg !774

48:                                               ; preds = %44
    #dbg_value(i64 8, !308, !DIExpression(), !763)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !764
  %50 = load i16, ptr addrspace(271) %49, align 2, !dbg !764
  %51 = icmp eq i16 %50, 111, !dbg !766
  br i1 %51, label %52, label %150, !dbg !775

52:                                               ; preds = %48
    #dbg_value(i64 9, !308, !DIExpression(), !763)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 18, !dbg !764
  %54 = load i16, ptr addrspace(271) %53, align 2, !dbg !764
  %55 = icmp eq i16 %54, 32, !dbg !766
  br i1 %55, label %56, label %150, !dbg !776

56:                                               ; preds = %52
    #dbg_value(i64 10, !308, !DIExpression(), !763)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !764
  %58 = load i16, ptr addrspace(271) %57, align 2, !dbg !764
  %59 = icmp eq i16 %58, 67, !dbg !766
  br i1 %59, label %60, label %150, !dbg !777

60:                                               ; preds = %56
    #dbg_value(i64 11, !308, !DIExpression(), !763)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 22, !dbg !764
  %62 = load i16, ptr addrspace(271) %61, align 2, !dbg !764
  %63 = icmp eq i16 %62, 104, !dbg !766
  br i1 %63, label %64, label %150, !dbg !778

64:                                               ; preds = %60
    #dbg_value(i64 12, !308, !DIExpression(), !763)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !764
  %66 = load i16, ptr addrspace(271) %65, align 2, !dbg !764
  %67 = icmp eq i16 %66, 97, !dbg !766
  br i1 %67, label %68, label %150, !dbg !779

68:                                               ; preds = %64
    #dbg_value(i64 13, !308, !DIExpression(), !763)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 26, !dbg !764
  %70 = load i16, ptr addrspace(271) %69, align 2, !dbg !764
  %71 = icmp eq i16 %70, 114, !dbg !766
  br i1 %71, label %72, label %150, !dbg !780

72:                                               ; preds = %68
    #dbg_value(i64 14, !308, !DIExpression(), !763)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 28, !dbg !764
  %74 = load i16, ptr addrspace(271) %73, align 2, !dbg !764
  %75 = icmp eq i16 %74, 97, !dbg !766
  br i1 %75, label %76, label %150, !dbg !781

76:                                               ; preds = %72
    #dbg_value(i64 15, !308, !DIExpression(), !763)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 30, !dbg !764
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !764
  %79 = icmp eq i16 %78, 99, !dbg !766
  br i1 %79, label %80, label %150, !dbg !782

80:                                               ; preds = %76
    #dbg_value(i64 16, !308, !DIExpression(), !763)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !764
  %82 = load i16, ptr addrspace(271) %81, align 2, !dbg !764
  %83 = icmp eq i16 %82, 116, !dbg !766
  br i1 %83, label %84, label %150, !dbg !783

84:                                               ; preds = %80
    #dbg_value(i64 17, !308, !DIExpression(), !763)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 34, !dbg !764
  %86 = load i16, ptr addrspace(271) %85, align 2, !dbg !764
  %87 = icmp eq i16 %86, 101, !dbg !766
  br i1 %87, label %88, label %150, !dbg !784

88:                                               ; preds = %84
    #dbg_value(i64 18, !308, !DIExpression(), !763)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !764
  %90 = load i16, ptr addrspace(271) %89, align 2, !dbg !764
  %91 = icmp eq i16 %90, 114, !dbg !766
  br i1 %91, label %92, label %150, !dbg !785

92:                                               ; preds = %88
    #dbg_value(i64 19, !308, !DIExpression(), !763)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 38, !dbg !764
  %94 = load i16, ptr addrspace(271) %93, align 2, !dbg !764
  %95 = icmp eq i16 %94, 32, !dbg !766
  br i1 %95, label %96, label %150, !dbg !786

96:                                               ; preds = %92
    #dbg_value(i64 20, !308, !DIExpression(), !763)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !764
  %98 = load i16, ptr addrspace(271) %97, align 2, !dbg !764
  %99 = icmp eq i16 %98, 83, !dbg !766
  br i1 %99, label %100, label %150, !dbg !787

100:                                              ; preds = %96
    #dbg_value(i64 21, !308, !DIExpression(), !763)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 42, !dbg !764
  %102 = load i16, ptr addrspace(271) %101, align 2, !dbg !764
  %103 = icmp eq i16 %102, 101, !dbg !766
  br i1 %103, label %104, label %150, !dbg !788

104:                                              ; preds = %100
    #dbg_value(i64 22, !308, !DIExpression(), !763)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 44, !dbg !764
  %106 = load i16, ptr addrspace(271) %105, align 2, !dbg !764
  %107 = icmp eq i16 %106, 108, !dbg !766
  br i1 %107, label %108, label %150, !dbg !789

108:                                              ; preds = %104
    #dbg_value(i64 23, !308, !DIExpression(), !763)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 46, !dbg !764
  %110 = load i16, ptr addrspace(271) %109, align 2, !dbg !764
  %111 = icmp eq i16 %110, 101, !dbg !766
  br i1 %111, label %112, label %150, !dbg !790

112:                                              ; preds = %108
    #dbg_value(i64 24, !308, !DIExpression(), !763)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !764
  %114 = load i16, ptr addrspace(271) %113, align 2, !dbg !764
  %115 = icmp eq i16 %114, 99, !dbg !766
  br i1 %115, label %116, label %150, !dbg !791

116:                                              ; preds = %112
    #dbg_value(i64 25, !308, !DIExpression(), !763)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 50, !dbg !764
  %118 = load i16, ptr addrspace(271) %117, align 2, !dbg !764
  %119 = icmp eq i16 %118, 116, !dbg !766
  br i1 %119, label %120, label %150, !dbg !792

120:                                              ; preds = %116
    #dbg_value(i64 26, !308, !DIExpression(), !763)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 52, !dbg !793
  %122 = load i16, ptr addrspace(271) %121, align 2, !dbg !793
  %123 = icmp eq i16 %122, 0, !dbg !794
  br i1 %123, label %124, label %150, !dbg !795

124:                                              ; preds = %120
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @BtlMenu_GetItemText.line to ptr addrspace(271)), !309, !DIExpression(), !796)
  br i1 %15, label %125, label %126, !dbg !797

125:                                              ; preds = %124
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @BtlMenu_GetItemText.line to ptr addrspace(271)), i32 2), !309, !DIExpression(), !796)
  store i16 -257, ptr addrspace(271) addrspacecast (ptr @BtlMenu_GetItemText.line to ptr addrspace(271)), align 2, !dbg !799
  br label %126, !dbg !801

126:                                              ; preds = %125, %124
  %127 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @BtlMenu_GetItemText.line to ptr addrspace(271)), i32 2), %125 ], [ addrspacecast (ptr @BtlMenu_GetItemText.line to ptr addrspace(271)), %124 ], !dbg !796
    #dbg_value(ptr addrspace(271) %127, !309, !DIExpression(), !796)
    #dbg_value(i64 0, !308, !DIExpression(), !763)
  store i16 66, ptr addrspace(271) %127, align 2, !dbg !802
    #dbg_value(i64 1, !308, !DIExpression(), !763)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 2, !dbg !805
  store i16 97, ptr addrspace(271) %128, align 2, !dbg !806
    #dbg_value(i64 2, !308, !DIExpression(), !763)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 4, !dbg !805
  store i16 99, ptr addrspace(271) %129, align 2, !dbg !807
    #dbg_value(i64 3, !308, !DIExpression(), !763)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 6, !dbg !805
  store i16 107, ptr addrspace(271) %130, align 2, !dbg !808
    #dbg_value(i64 4, !308, !DIExpression(), !763)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 8, !dbg !805
  store i16 32, ptr addrspace(271) %131, align 2, !dbg !809
    #dbg_value(i64 5, !308, !DIExpression(), !763)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 10, !dbg !805
  store i16 116, ptr addrspace(271) %132, align 2, !dbg !810
    #dbg_value(i64 6, !308, !DIExpression(), !763)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 12, !dbg !805
  store i16 111, ptr addrspace(271) %133, align 2, !dbg !811
    #dbg_value(i64 7, !308, !DIExpression(), !763)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 14, !dbg !805
  store i16 32, ptr addrspace(271) %134, align 2, !dbg !812
    #dbg_value(i64 8, !308, !DIExpression(), !763)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 16, !dbg !805
  store i16 66, ptr addrspace(271) %135, align 2, !dbg !813
    #dbg_value(i64 9, !308, !DIExpression(), !763)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 18, !dbg !805
  store i16 117, ptr addrspace(271) %136, align 2, !dbg !814
    #dbg_value(i64 10, !308, !DIExpression(), !763)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 20, !dbg !805
  store i16 100, ptr addrspace(271) %137, align 2, !dbg !815
    #dbg_value(i64 11, !308, !DIExpression(), !763)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 22, !dbg !805
  store i16 111, ptr addrspace(271) %138, align 2, !dbg !816
    #dbg_value(i64 12, !308, !DIExpression(), !763)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 24, !dbg !805
  store i16 107, ptr addrspace(271) %139, align 2, !dbg !817
    #dbg_value(i64 13, !308, !DIExpression(), !763)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 26, !dbg !805
  store i16 97, ptr addrspace(271) %140, align 2, !dbg !818
    #dbg_value(i64 14, !308, !DIExpression(), !763)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 28, !dbg !805
  store i16 105, ptr addrspace(271) %141, align 2, !dbg !819
    #dbg_value(i64 15, !308, !DIExpression(), !763)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 30, !dbg !805
  store i16 32, ptr addrspace(271) %142, align 2, !dbg !820
    #dbg_value(i64 16, !308, !DIExpression(), !763)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 32, !dbg !805
  store i16 79, ptr addrspace(271) %143, align 2, !dbg !821
    #dbg_value(i64 17, !308, !DIExpression(), !763)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 34, !dbg !805
  store i16 110, ptr addrspace(271) %144, align 2, !dbg !822
    #dbg_value(i64 18, !308, !DIExpression(), !763)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 36, !dbg !805
  store i16 108, ptr addrspace(271) %145, align 2, !dbg !823
    #dbg_value(i64 19, !308, !DIExpression(), !763)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 38, !dbg !805
  store i16 105, ptr addrspace(271) %146, align 2, !dbg !824
    #dbg_value(i64 20, !308, !DIExpression(), !763)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 40, !dbg !805
  store i16 110, ptr addrspace(271) %147, align 2, !dbg !825
    #dbg_value(i64 21, !308, !DIExpression(), !763)
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 42, !dbg !805
  store i16 101, ptr addrspace(271) %148, align 2, !dbg !826
    #dbg_value(i64 22, !308, !DIExpression(), !763)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 44, !dbg !827
  store i16 0, ptr addrspace(271) %149, align 2, !dbg !828
  br label %150

150:                                              ; preds = %13, %20, %24, %28, %32, %36, %40, %44, %48, %52, %56, %60, %64, %68, %72, %76, %80, %84, %88, %92, %96, %100, %104, %108, %112, %116, %1, %120, %126
  %151 = phi ptr [ @BtlMenu_GetItemText.line, %126 ], [ %10, %120 ], [ %10, %1 ], [ %10, %116 ], [ %10, %112 ], [ %10, %108 ], [ %10, %104 ], [ %10, %100 ], [ %10, %96 ], [ %10, %92 ], [ %10, %88 ], [ %10, %84 ], [ %10, %80 ], [ %10, %76 ], [ %10, %72 ], [ %10, %68 ], [ %10, %64 ], [ %10, %60 ], [ %10, %56 ], [ %10, %52 ], [ %10, %48 ], [ %10, %44 ], [ %10, %40 ], [ %10, %36 ], [ %10, %32 ], [ %10, %28 ], [ %10, %24 ], [ %10, %20 ], [ %10, %13 ], !dbg !747
  ret ptr %151, !dbg !829
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetControlsText(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !830 {
    #dbg_value(i32 %0, !834, !DIExpression(), !837)
    #dbg_value(i32 %1, !835, !DIExpression(), !837)
  %3 = icmp ult i32 %0, 3, !dbg !838
  %4 = mul nsw i32 %0, 40, !dbg !838
  %5 = add nsw i32 %4, 38, !dbg !838
  %6 = select i1 %3, i32 %5, i32 158, !dbg !838
    #dbg_value(i32 %6, !836, !DIExpression(), !837)
    #dbg_value(!DIArgList(i32 %6, i32 %1), !736, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !840)
  %7 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !842
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !843
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !844
    #dbg_value(ptr addrspace(271) %9, !737, !DIExpression(), !840)
  %10 = getelementptr i32, ptr addrspace(271) %9, i32 %6, !dbg !845
  %11 = getelementptr i32, ptr addrspace(271) %10, i32 %1, !dbg !845
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !845
  %13 = lshr i32 %12, 2, !dbg !846
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %13, !dbg !847
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !848
  ret ptr %15, !dbg !849
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_FindItem(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !850 {
    #dbg_value(ptr %0, !855, !DIExpression(), !859)
    #dbg_value(i32 %1, !856, !DIExpression(), !859)
    #dbg_value(ptr addrspace(271) null, !857, !DIExpression(), !859)
    #dbg_value(i32 0, !858, !DIExpression(), !859)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !860
  br i1 %5, label %6, label %26, !dbg !862

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr %0, align 4
  br label %8, !dbg !862

8:                                                ; preds = %6, %23
  %9 = phi i32 [ 0, %6 ], [ %24, %23 ]
    #dbg_value(i32 %9, !858, !DIExpression(), !859)
  %10 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %7, i32 %9, !dbg !863
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !866
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !866
  %13 = icmp eq i32 %1, %12, !dbg !867
  br i1 %13, label %26, label %14, !dbg !868

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !869
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !869
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !871
  br i1 %17, label %23, label %18, !dbg !872

18:                                               ; preds = %14
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !873
  %20 = tail call ptr @BtlMenu_FindItem(ptr noundef %19, i32 noundef %1) #17, !dbg !875
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !876
    #dbg_value(ptr addrspace(271) %21, !857, !DIExpression(), !859)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !877
  br i1 %22, label %23, label %26, !dbg !879

23:                                               ; preds = %14, %18
    #dbg_value(ptr addrspace(271) null, !857, !DIExpression(), !859)
  %24 = add nuw nsw i32 %9, 1, !dbg !880
    #dbg_value(i32 %24, !858, !DIExpression(), !859)
  %25 = icmp eq i32 %24, %4, !dbg !881
  br i1 %25, label %26, label %8, !dbg !882, !llvm.loop !883

26:                                               ; preds = %23, %18, %8, %2
  %27 = phi ptr addrspace(271) [ null, %2 ], [ %21, %18 ], [ %10, %8 ], [ null, %23 ], !dbg !859
    #dbg_value(ptr addrspace(271) %27, !857, !DIExpression(), !859)
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !886
  ret ptr %28, !dbg !887
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_FindOwner(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !888 {
    #dbg_value(ptr %0, !892, !DIExpression(), !896)
    #dbg_value(i32 %1, !893, !DIExpression(), !896)
    #dbg_value(ptr addrspace(271) null, !894, !DIExpression(), !896)
    #dbg_value(i32 0, !895, !DIExpression(), !896)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !897
  br i1 %5, label %6, label %28, !dbg !899

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr %0, align 4
  br label %8, !dbg !899

8:                                                ; preds = %6, %25
  %9 = phi i32 [ 0, %6 ], [ %26, %25 ]
    #dbg_value(i32 %9, !895, !DIExpression(), !896)
  %10 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %7, i32 %9, !dbg !900
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !903
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !903
  %13 = icmp eq i32 %1, %12, !dbg !904
  br i1 %13, label %14, label %16, !dbg !905

14:                                               ; preds = %8
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !906
    #dbg_value(ptr addrspace(271) %15, !894, !DIExpression(), !896)
  br label %28, !dbg !908

16:                                               ; preds = %8
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !909
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !909
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !911
  br i1 %19, label %25, label %20, !dbg !912

20:                                               ; preds = %16
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !913
  %22 = tail call ptr @BtlMenu_FindOwner(ptr noundef %21, i32 noundef %1) #17, !dbg !915
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !916
    #dbg_value(ptr addrspace(271) %23, !894, !DIExpression(), !896)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !917
  br i1 %24, label %25, label %28, !dbg !919

25:                                               ; preds = %16, %20
    #dbg_value(ptr addrspace(271) null, !894, !DIExpression(), !896)
  %26 = add nuw nsw i32 %9, 1, !dbg !920
    #dbg_value(i32 %26, !895, !DIExpression(), !896)
  %27 = icmp eq i32 %26, %4, !dbg !921
  br i1 %27, label %28, label %8, !dbg !922, !llvm.loop !923

28:                                               ; preds = %25, %20, %2, %14
  %29 = phi ptr addrspace(271) [ %15, %14 ], [ null, %2 ], [ null, %25 ], [ %23, %20 ], !dbg !896
    #dbg_value(ptr addrspace(271) %29, !894, !DIExpression(), !896)
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !926
  ret ptr %30, !dbg !927
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMenu_GetWidth(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !928 {
    #dbg_value(ptr %0, !930, !DIExpression(), !940)
  %2 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !941
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !942
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !943
    #dbg_value(i32 %4, !931, !DIExpression(), !940)
    #dbg_value(i32 0, !932, !DIExpression(), !940)
  %5 = icmp eq ptr %0, null, !dbg !944
  br i1 %5, label %48, label %6, !dbg !946

6:                                                ; preds = %1
    #dbg_value(ptr %0, !718, !DIExpression(), !947)
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !949
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !950
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !950
  switch i32 %9, label %10 [
    i32 3, label %14
    i32 4, label %17
  ], !dbg !951

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 0, !933, !DIExpression(), !940)
    #dbg_value(i32 0, !932, !DIExpression(), !940)
  %12 = load i32, ptr %11, align 4, !dbg !952
  %13 = icmp sgt i32 %12, 0, !dbg !953
  br i1 %13, label %20, label %36, !dbg !954

14:                                               ; preds = %6
  %15 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !955
  %16 = mul nsw i32 %15, 20, !dbg !957
    #dbg_value(i32 %16, !932, !DIExpression(), !940)
  br label %36, !dbg !958

17:                                               ; preds = %6
  %18 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !959
  %19 = mul nsw i32 %18, 22, !dbg !961
    #dbg_value(i32 %19, !932, !DIExpression(), !940)
  br label %36, !dbg !962

20:                                               ; preds = %10, %20
  %21 = phi i32 [ %31, %20 ], [ 0, %10 ]
  %22 = phi i32 [ %30, %20 ], [ 0, %10 ]
    #dbg_value(i32 %21, !933, !DIExpression(), !940)
    #dbg_value(i32 %22, !932, !DIExpression(), !940)
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !963
  %24 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %23, i32 %21, !dbg !964
  %25 = getelementptr inbounds i16, ptr addrspace(271) %24, i32 %4, !dbg !964
  %26 = load i16, ptr addrspace(271) %25, align 2, !dbg !964
  %27 = sext i16 %26 to i32, !dbg !964
  %28 = tail call ptr @BtlMenu_GetItemText(i32 noundef %27) #17, !dbg !965
  %29 = tail call i32 @Font_GetWidth(ptr noundef %28) #16, !dbg !966
    #dbg_value(i32 %29, !934, !DIExpression(), !967)
  %30 = tail call i32 @llvm.smax.i32(i32 %22, i32 %29), !dbg !968
    #dbg_value(i32 %30, !932, !DIExpression(), !940)
  %31 = add nuw nsw i32 %21, 1, !dbg !970
    #dbg_value(i32 %31, !933, !DIExpression(), !940)
  %32 = load i32, ptr %11, align 4, !dbg !952
  %33 = icmp slt i32 %31, %32, !dbg !971
  br i1 %33, label %20, label %34, !dbg !972, !llvm.loop !973

34:                                               ; preds = %20
  %35 = tail call i32 @llvm.smax.i32(i32 %30, i32 128), !dbg !976
  br label %36, !dbg !976

36:                                               ; preds = %10, %34, %17, %14
  %37 = phi i32 [ %16, %14 ], [ %19, %17 ], [ 128, %10 ], [ %35, %34 ], !dbg !978
    #dbg_value(i32 %37, !932, !DIExpression(), !940)
  %38 = sitofp i32 %37 to float, !dbg !979
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !980
  %40 = load float, ptr %39, align 4, !dbg !980
  %41 = fmul float %40, %38, !dbg !981
  %42 = fptosi float %41 to i32, !dbg !982
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !983
  %44 = load i16, ptr %43, align 4, !dbg !983
  %45 = sext i16 %44 to i32, !dbg !984
  %46 = shl nsw i32 %45, 1, !dbg !985
  %47 = add nsw i32 %46, %42, !dbg !986
  br label %48, !dbg !987

48:                                               ; preds = %1, %36
  %49 = phi i32 [ %47, %36 ], [ 0, %1 ], !dbg !940
  ret i32 %49, !dbg !988
}

; Function Attrs: noimplicitfloat
declare !dbg !989 dso_local i32 @Font_GetGlyphHeight() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !990 dso_local i32 @Font_GetWidth(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMenu_GetHeight(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !993 {
    #dbg_value(ptr %0, !995, !DIExpression(), !997)
  %2 = icmp eq ptr %0, null, !dbg !998
  br i1 %2, label %29, label %3, !dbg !1000

3:                                                ; preds = %1
    #dbg_value(ptr %0, !718, !DIExpression(), !1001)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1004
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1005
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1005
  switch i32 %6, label %13 [
    i32 3, label %7
    i32 4, label %10
  ], !dbg !1006

7:                                                ; preds = %3
  %8 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1007
  %9 = mul nsw i32 %8, 18, !dbg !1009
    #dbg_value(i32 %9, !996, !DIExpression(), !997)
  br label %17, !dbg !1010

10:                                               ; preds = %3
  %11 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1011
  %12 = mul nsw i32 %11, 15, !dbg !1014
    #dbg_value(i32 %12, !996, !DIExpression(), !997)
  br label %17, !dbg !1015

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1016
  %15 = load i32, ptr %14, align 4, !dbg !1016
  %16 = mul nsw i32 %15, 28, !dbg !1018
    #dbg_value(i32 %16, !996, !DIExpression(), !997)
  br label %17

17:                                               ; preds = %10, %13, %7
  %18 = phi i32 [ %9, %7 ], [ %12, %10 ], [ %16, %13 ], !dbg !1019
    #dbg_value(i32 %18, !996, !DIExpression(), !997)
  %19 = sitofp i32 %18 to float, !dbg !1020
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1021
  %21 = load float, ptr %20, align 4, !dbg !1021
  %22 = fmul float %21, %19, !dbg !1022
  %23 = fptosi float %22 to i32, !dbg !1023
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !1024
  %25 = load i16, ptr %24, align 2, !dbg !1024
  %26 = sext i16 %25 to i32, !dbg !1025
  %27 = shl nsw i32 %26, 1, !dbg !1026
  %28 = add nsw i32 %27, %23, !dbg !1027
  br label %29, !dbg !1028

29:                                               ; preds = %1, %17
  %30 = phi i32 [ %28, %17 ], [ 0, %1 ], !dbg !997
  ret i32 %30, !dbg !1029
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlMenu_HasOpenSub(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !1030 {
    #dbg_value(ptr %0, !1032, !DIExpression(), !1035)
    #dbg_value(i32 0, !1033, !DIExpression(), !1035)
    #dbg_value(i32 0, !1034, !DIExpression(), !1035)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1036
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !1040
  br i1 %5, label %6, label %20, !dbg !1041

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr %0, align 4
  br label %8, !dbg !1041

8:                                                ; preds = %6, %17
  %9 = phi i32 [ 0, %6 ], [ %18, %17 ]
    #dbg_value(i32 %9, !1034, !DIExpression(), !1035)
  %10 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %7, i32 %9, !dbg !1042
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1043
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1043
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1044
  br i1 %13, label %17, label %14, !dbg !1045

14:                                               ; preds = %8
  %15 = load i32, ptr %2, align 4, !dbg !1036
  %16 = icmp eq i32 %15, %9, !dbg !1046
  br i1 %16, label %20, label %17, !dbg !1047

17:                                               ; preds = %8, %14
  %18 = add nuw nsw i32 %9, 1, !dbg !1048
    #dbg_value(i32 %18, !1034, !DIExpression(), !1035)
  %19 = icmp eq i32 %18, %4, !dbg !1049
  br i1 %19, label %20, label %8, !dbg !1050, !llvm.loop !1051

20:                                               ; preds = %17, %14, %1
  %21 = phi i32 [ 0, %1 ], [ 1, %14 ], [ 0, %17 ], !dbg !1035
    #dbg_value(i32 %21, !1033, !DIExpression(), !1035)
  ret i32 %21, !dbg !1054
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_DrawPart(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #2 !dbg !1055 {
    #dbg_value(ptr %0, !1059, !DIExpression(), !1071)
    #dbg_value(i32 %1, !1060, !DIExpression(), !1071)
    #dbg_value(i32 %2, !1061, !DIExpression(), !1071)
    #dbg_value(i32 %3, !1062, !DIExpression(), !1071)
    #dbg_value(i32 %4, !1063, !DIExpression(), !1071)
    #dbg_value(i32 %5, !1064, !DIExpression(), !1071)
    #dbg_value(i32 %6, !1065, !DIExpression(), !1071)
    #dbg_value(i32 %7, !1066, !DIExpression(), !1071)
  %9 = icmp eq i32 %7, 0, !dbg !1072
  br i1 %9, label %15, label %10, !dbg !1074

10:                                               ; preds = %8
  %11 = ashr i32 %3, 1, !dbg !1075
  %12 = sub nsw i32 %1, %11, !dbg !1077
    #dbg_value(i32 %12, !1067, !DIExpression(), !1071)
  %13 = ashr i32 %4, 1, !dbg !1078
  %14 = sub nsw i32 %2, %13, !dbg !1079
    #dbg_value(i32 %14, !1068, !DIExpression(), !1071)
    #dbg_value(!DIArgList(i32 %1, i32 %11), !1069, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1071)
    #dbg_value(!DIArgList(i32 %2, i32 %13), !1070, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1071)
  br label %15

15:                                               ; preds = %8, %10
  %16 = phi i32 [ %12, %10 ], [ %1, %8 ], !dbg !1080
  %17 = phi i32 [ %14, %10 ], [ %2, %8 ], !dbg !1080
  %18 = phi i32 [ %11, %10 ], [ %3, %8 ]
  %19 = phi i32 [ %13, %10 ], [ %4, %8 ]
    #dbg_value(i32 poison, !1070, !DIExpression(), !1071)
    #dbg_value(i32 poison, !1069, !DIExpression(), !1071)
    #dbg_value(i32 %17, !1068, !DIExpression(), !1071)
    #dbg_value(i32 %16, !1067, !DIExpression(), !1071)
  %20 = mul nsw i32 %6, %4, !dbg !1081
  %21 = add nsw i32 %6, 1, !dbg !1082
  %22 = mul nsw i32 %21, %4, !dbg !1083
    #dbg_value(ptr %0, !375, !DIExpression(), !1084)
    #dbg_value(i32 %16, !376, !DIExpression(), !1084)
    #dbg_value(i32 %17, !377, !DIExpression(), !1084)
    #dbg_value(i32 poison, !378, !DIExpression(), !1084)
    #dbg_value(i32 poison, !379, !DIExpression(), !1084)
    #dbg_value(i32 0, !380, !DIExpression(), !1084)
    #dbg_value(i32 %20, !381, !DIExpression(), !1084)
    #dbg_value(i32 %3, !382, !DIExpression(), !1084)
    #dbg_value(i32 %22, !383, !DIExpression(), !1084)
    #dbg_value(i32 -2139062144, !384, !DIExpression(), !1084)
    #dbg_value(i32 %5, !385, !DIExpression(), !1084)
    #dbg_value(i32 %5, !386, !DIExpression(), !1084)
  %23 = add nsw i32 %16, 1792, !dbg !1086
    #dbg_value(i32 %23, !376, !DIExpression(), !1084)
  %24 = add nsw i32 %17, 1824, !dbg !1087
    #dbg_value(i32 %24, !377, !DIExpression(), !1084)
  %25 = add i32 %1, 1792, !dbg !1080
  %26 = add i32 %25, %18, !dbg !1088
    #dbg_value(i32 %26, !378, !DIExpression(), !1084)
  %27 = add i32 %2, 1824, !dbg !1080
  %28 = add i32 %27, %19, !dbg !1089
    #dbg_value(i32 %28, !379, !DIExpression(), !1084)
  %29 = load ptr addrspace(271), ptr %0, align 4, !dbg !1090
  store i64 -8935141660703031295, ptr addrspace(271) %29, align 8, !dbg !1091
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !1092
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !1093
  store i64 1397954288, ptr addrspace(271) %31, align 8, !dbg !1094
  %32 = load ptr addrspace(271), ptr %0, align 4, !dbg !1095
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !1096
  store ptr addrspace(271) %33, ptr %0, align 4, !dbg !1097
  store i64 342, ptr addrspace(271) %33, align 8, !dbg !1098
  %34 = load ptr addrspace(271), ptr %0, align 4, !dbg !1099
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1100
  store i64 0, ptr addrspace(271) %35, align 8, !dbg !1101
  %36 = load ptr addrspace(271), ptr %0, align 4, !dbg !1102
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 16, !dbg !1103
  store ptr addrspace(271) %37, ptr %0, align 4, !dbg !1104
    #dbg_value(i32 %5, !407, !DIExpression(), !1105)
    #dbg_value(i32 %5, !412, !DIExpression(), !1105)
  %38 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !1107
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1108
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !1109
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1109
  %42 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %41, i32 %5, !dbg !1110
    #dbg_value(ptr addrspace(271) %42, !413, !DIExpression(), !1105)
    #dbg_value(ptr addrspace(271) %42, !414, !DIExpression(), !1105)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 36, !dbg !1111
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1112
    #dbg_value(i32 %44, !415, !DIExpression(), !1105)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !1113
  %46 = load i32, ptr addrspace(271) %45, align 8, !dbg !1114
    #dbg_value(i32 %46, !416, !DIExpression(), !1105)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !1115
  %48 = load i64, ptr addrspace(271) %47, align 8, !dbg !1116
    #dbg_value(i64 %48, !417, !DIExpression(), !1105)
  %49 = add nsw i32 %44, 10752, !dbg !1117
  %50 = zext i32 %49 to i64, !dbg !1118
  %51 = shl i64 %50, 37, !dbg !1119
    #dbg_value(i64 poison, !417, !DIExpression(), !1105)
  %52 = add nsw i32 %46, 10816, !dbg !1120
  %53 = sext i32 %52 to i64, !dbg !1121
    #dbg_value(i64 poison, !417, !DIExpression(), !1105)
  %54 = or i64 %48, %51, !dbg !1122
  %55 = or i64 %54, %53, !dbg !1122
  %56 = or i64 %55, 17179869184, !dbg !1122
    #dbg_value(i64 %56, !417, !DIExpression(), !1105)
  store i64 %56, ptr addrspace(271) %37, align 8, !dbg !1123
  %57 = load ptr addrspace(271), ptr %0, align 4, !dbg !1124
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8, !dbg !1125
  store i64 4575657223564329088, ptr addrspace(271) %58, align 8, !dbg !1126
  %59 = load ptr addrspace(271), ptr %0, align 4, !dbg !1127
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !1128
  store ptr addrspace(271) %60, ptr %0, align 4, !dbg !1129
  %61 = sext i32 %20 to i64, !dbg !1130
  %62 = shl nsw i64 %61, 20, !dbg !1131
  store i64 %62, ptr addrspace(271) %60, align 8, !dbg !1132
  %63 = sext i32 %23 to i64, !dbg !1133
  %64 = shl nsw i64 %63, 4, !dbg !1134
  %65 = sext i32 %24 to i64, !dbg !1135
  %66 = shl nsw i64 %65, 20, !dbg !1136
  %67 = or i64 %64, %66, !dbg !1137
  %68 = or i64 %67, -68719476736, !dbg !1137
  %69 = load ptr addrspace(271), ptr %0, align 4, !dbg !1138
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 8, !dbg !1139
  store i64 %68, ptr addrspace(271) %70, align 8, !dbg !1140
  %71 = load ptr addrspace(271), ptr %0, align 4, !dbg !1141
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 16, !dbg !1142
  store ptr addrspace(271) %72, ptr %0, align 4, !dbg !1143
  %73 = sext i32 %3 to i64, !dbg !1144
  %74 = shl nsw i64 %73, 4, !dbg !1145
  %75 = sext i32 %22 to i64, !dbg !1146
  %76 = shl nsw i64 %75, 20, !dbg !1147
  %77 = or i64 %76, %74, !dbg !1148
  store i64 %77, ptr addrspace(271) %72, align 8, !dbg !1149
  %78 = sext i32 %26 to i64, !dbg !1150
  %79 = shl nsw i64 %78, 4, !dbg !1151
  %80 = sext i32 %28 to i64, !dbg !1152
  %81 = shl nsw i64 %80, 20, !dbg !1153
  %82 = or i64 %79, %81, !dbg !1154
  %83 = or i64 %82, -68719476736, !dbg !1154
  %84 = load ptr addrspace(271), ptr %0, align 4, !dbg !1155
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 8, !dbg !1156
  store i64 %83, ptr addrspace(271) %85, align 8, !dbg !1157
  %86 = load ptr addrspace(271), ptr %0, align 4, !dbg !1158
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !1159
  store ptr addrspace(271) %87, ptr %0, align 4, !dbg !1160
  ret void, !dbg !1161
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_DrawFrame(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !1162 {
    #dbg_value(ptr %0, !1166, !DIExpression(), !1172)
    #dbg_value(i32 %1, !1167, !DIExpression(), !1172)
    #dbg_value(i32 %2, !1168, !DIExpression(), !1172)
    #dbg_value(i32 %3, !1169, !DIExpression(), !1172)
    #dbg_value(i32 %4, !1170, !DIExpression(), !1172)
    #dbg_value(i32 %5, !1171, !DIExpression(), !1172)
  %7 = load i32, ptr @sEsenciaPauseSkin, align 4, !dbg !1173
  %8 = icmp eq i32 %7, 0, !dbg !1175
  br i1 %8, label %159, label %9, !dbg !1176

9:                                                ; preds = %6
    #dbg_value(ptr %0, !1177, !DIExpression(), !1188)
    #dbg_value(i32 %1, !1182, !DIExpression(), !1188)
    #dbg_value(i32 %3, !1183, !DIExpression(), !1188)
    #dbg_value(i32 %2, !1184, !DIExpression(), !1188)
    #dbg_value(i32 %4, !1185, !DIExpression(), !1188)
    #dbg_value(i32 -2145579502, !1186, !DIExpression(), !1188)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1188)
  %10 = icmp sgt i32 %2, %1, !dbg !1191
  %11 = icmp sgt i32 %4, %3
  %12 = and i1 %10, %11, !dbg !1193
  br i1 %12, label %13, label %37, !dbg !1193

13:                                               ; preds = %9
  %14 = load ptr addrspace(271), ptr %0, align 4, !dbg !1194
    #dbg_value(ptr addrspace(271) %14, !1187, !DIExpression(), !1188)
  store i64 4899916394579132417, ptr addrspace(271) %14, align 8, !dbg !1195
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !1196
  store i64 21776, ptr addrspace(271) %15, align 8, !dbg !1197
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1198
  store i64 70, ptr addrspace(271) %16, align 8, !dbg !1199
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !1200
  store i64 4575657223557811730, ptr addrspace(271) %17, align 8, !dbg !1201
  %18 = add nsw i32 %1, 1792, !dbg !1202
  %19 = sext i32 %18 to i64, !dbg !1203
  %20 = shl nsw i64 %19, 4, !dbg !1204
  %21 = add nsw i32 %3, 1824, !dbg !1205
  %22 = sext i32 %21 to i64, !dbg !1206
  %23 = shl nsw i64 %22, 20, !dbg !1207
  %24 = or i64 %20, %23, !dbg !1208
  %25 = or i64 %24, -68719476736, !dbg !1208
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !1209
  store i64 %25, ptr addrspace(271) %26, align 8, !dbg !1210
  %27 = add nsw i32 %2, 1792, !dbg !1211
  %28 = sext i32 %27 to i64, !dbg !1212
  %29 = shl nsw i64 %28, 4, !dbg !1213
  %30 = add nsw i32 %4, 1824, !dbg !1214
  %31 = sext i32 %30 to i64, !dbg !1215
  %32 = shl nsw i64 %31, 20, !dbg !1216
  %33 = or i64 %29, %32, !dbg !1217
  %34 = or i64 %33, -68719476736, !dbg !1217
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !1218
  store i64 %34, ptr addrspace(271) %35, align 8, !dbg !1219
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !1220
  store ptr addrspace(271) %36, ptr %0, align 4, !dbg !1221
  br label %37, !dbg !1222

37:                                               ; preds = %9, %13
  %38 = add nsw i32 %1, 2, !dbg !1223
  %39 = add nsw i32 %3, 2, !dbg !1224
  %40 = add nsw i32 %2, -2, !dbg !1225
  %41 = add nsw i32 %4, -2, !dbg !1226
    #dbg_value(ptr %0, !1177, !DIExpression(), !1227)
    #dbg_value(i32 %38, !1182, !DIExpression(), !1227)
    #dbg_value(i32 %39, !1183, !DIExpression(), !1227)
    #dbg_value(i32 %40, !1184, !DIExpression(), !1227)
    #dbg_value(i32 %41, !1185, !DIExpression(), !1227)
    #dbg_value(i32 poison, !1186, !DIExpression(), !1227)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1227)
  %42 = icmp sgt i32 %40, %38, !dbg !1229
  %43 = icmp sgt i32 %41, %39
  %44 = and i1 %42, %43, !dbg !1230
  br i1 %44, label %45, label %71, !dbg !1230

45:                                               ; preds = %37
  %46 = icmp eq i32 %5, 0, !dbg !1231
    #dbg_value(i32 poison, !1186, !DIExpression(), !1227)
  %47 = load ptr addrspace(271), ptr %0, align 4, !dbg !1232
    #dbg_value(ptr addrspace(271) %47, !1187, !DIExpression(), !1227)
  store i64 4899916394579132417, ptr addrspace(271) %47, align 8, !dbg !1233
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !1234
  store i64 21776, ptr addrspace(271) %48, align 8, !dbg !1235
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !1236
  store i64 70, ptr addrspace(271) %49, align 8, !dbg !1237
  %50 = select i1 %46, i64 4575657223558666016, i64 4575657223559454762, !dbg !1238
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 24, !dbg !1239
  store i64 %50, ptr addrspace(271) %51, align 8, !dbg !1240
  %52 = add nsw i32 %1, 1794, !dbg !1241
  %53 = sext i32 %52 to i64, !dbg !1242
  %54 = shl nsw i64 %53, 4, !dbg !1243
  %55 = add nsw i32 %3, 1826, !dbg !1244
  %56 = sext i32 %55 to i64, !dbg !1245
  %57 = shl nsw i64 %56, 20, !dbg !1246
  %58 = or i64 %54, %57, !dbg !1247
  %59 = or i64 %58, -68719476736, !dbg !1247
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 32, !dbg !1248
  store i64 %59, ptr addrspace(271) %60, align 8, !dbg !1249
  %61 = add nsw i32 %2, 1790, !dbg !1250
  %62 = sext i32 %61 to i64, !dbg !1251
  %63 = shl nsw i64 %62, 4, !dbg !1252
  %64 = add nsw i32 %4, 1822, !dbg !1253
  %65 = sext i32 %64 to i64, !dbg !1254
  %66 = shl nsw i64 %65, 20, !dbg !1255
  %67 = or i64 %63, %66, !dbg !1256
  %68 = or i64 %67, -68719476736, !dbg !1256
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 40, !dbg !1257
  store i64 %68, ptr addrspace(271) %69, align 8, !dbg !1258
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 48, !dbg !1259
  store ptr addrspace(271) %70, ptr %0, align 4, !dbg !1260
  br label %71, !dbg !1261

71:                                               ; preds = %37, %45
  %72 = add nsw i32 %1, 1, !dbg !1262
  %73 = add nsw i32 %3, 1, !dbg !1263
  %74 = add nsw i32 %2, -1, !dbg !1264
    #dbg_value(ptr %0, !1177, !DIExpression(), !1265)
    #dbg_value(i32 %72, !1182, !DIExpression(), !1265)
    #dbg_value(i32 %73, !1183, !DIExpression(), !1265)
    #dbg_value(i32 %74, !1184, !DIExpression(), !1265)
    #dbg_value(i32 %39, !1185, !DIExpression(), !1265)
    #dbg_value(i32 -2139570208, !1186, !DIExpression(), !1265)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1265)
  %75 = icmp sgt i32 %74, %72, !dbg !1267
  br i1 %75, label %76, label %116, !dbg !1268

76:                                               ; preds = %71
  %77 = load ptr addrspace(271), ptr %0, align 4, !dbg !1269
    #dbg_value(ptr addrspace(271) %77, !1187, !DIExpression(), !1265)
  store i64 4899916394579132417, ptr addrspace(271) %77, align 8, !dbg !1270
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 8, !dbg !1271
  store i64 21776, ptr addrspace(271) %78, align 8, !dbg !1272
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !1273
  store i64 70, ptr addrspace(271) %79, align 8, !dbg !1274
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 24, !dbg !1275
  store i64 4575657223563821024, ptr addrspace(271) %80, align 8, !dbg !1276
  %81 = add nsw i32 %1, 1793, !dbg !1277
  %82 = sext i32 %81 to i64, !dbg !1278
  %83 = shl nsw i64 %82, 4, !dbg !1279
  %84 = add nsw i32 %3, 1825, !dbg !1280
  %85 = sext i32 %84 to i64, !dbg !1281
  %86 = shl nsw i64 %85, 20, !dbg !1282
  %87 = or i64 %83, %86, !dbg !1283
  %88 = or i64 %87, -68719476736, !dbg !1283
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 32, !dbg !1284
  store i64 %88, ptr addrspace(271) %89, align 8, !dbg !1285
  %90 = add nsw i32 %2, 1791, !dbg !1286
  %91 = sext i32 %90 to i64, !dbg !1287
  %92 = shl nsw i64 %91, 4, !dbg !1288
  %93 = add nsw i32 %3, 1826, !dbg !1289
  %94 = sext i32 %93 to i64, !dbg !1290
  %95 = shl nsw i64 %94, 20, !dbg !1291
  %96 = or i64 %92, %95, !dbg !1292
  %97 = or i64 %96, -68719476736, !dbg !1292
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 40, !dbg !1293
  store i64 %97, ptr addrspace(271) %98, align 8, !dbg !1294
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 48, !dbg !1295
    #dbg_value(ptr %0, !1177, !DIExpression(), !1296)
    #dbg_value(i32 %72, !1182, !DIExpression(), !1296)
    #dbg_value(i32 %41, !1183, !DIExpression(), !1296)
    #dbg_value(i32 %74, !1184, !DIExpression(), !1296)
    #dbg_value(i32 %4, !1185, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1296)
    #dbg_value(i32 -2140844679, !1186, !DIExpression(), !1296)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1296)
    #dbg_value(ptr addrspace(271) %99, !1187, !DIExpression(), !1296)
  store i64 4899916394579132417, ptr addrspace(271) %99, align 8, !dbg !1298
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 56, !dbg !1299
  store i64 21776, ptr addrspace(271) %100, align 8, !dbg !1300
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 64, !dbg !1301
  store i64 70, ptr addrspace(271) %101, align 8, !dbg !1302
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 72, !dbg !1303
  store i64 4575657223562546553, ptr addrspace(271) %102, align 8, !dbg !1304
  %103 = add nsw i32 %4, 1822, !dbg !1305
  %104 = sext i32 %103 to i64, !dbg !1306
  %105 = shl nsw i64 %104, 20, !dbg !1307
  %106 = or i64 %83, %105, !dbg !1308
  %107 = or i64 %106, -68719476736, !dbg !1308
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 80, !dbg !1309
  store i64 %107, ptr addrspace(271) %108, align 8, !dbg !1310
  %109 = add nsw i32 %4, 1823, !dbg !1311
  %110 = sext i32 %109 to i64, !dbg !1312
  %111 = shl nsw i64 %110, 20, !dbg !1313
  %112 = or i64 %92, %111, !dbg !1314
  %113 = or i64 %112, -68719476736, !dbg !1314
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 88, !dbg !1315
  store i64 %113, ptr addrspace(271) %114, align 8, !dbg !1316
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 96, !dbg !1317
  store ptr addrspace(271) %115, ptr %0, align 4, !dbg !1318
  br label %116, !dbg !1319

116:                                              ; preds = %71, %76
  %117 = add nsw i32 %4, -1, !dbg !1320
    #dbg_value(ptr %0, !1177, !DIExpression(), !1321)
    #dbg_value(i32 %1, !1182, !DIExpression(), !1321)
    #dbg_value(i32 %73, !1183, !DIExpression(), !1321)
    #dbg_value(i32 %72, !1184, !DIExpression(), !1321)
    #dbg_value(i32 %117, !1185, !DIExpression(), !1321)
    #dbg_value(i32 -2141632918, !1186, !DIExpression(), !1321)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1321)
  %118 = icmp sgt i32 %117, %73
  br i1 %118, label %119, label %161, !dbg !1323

119:                                              ; preds = %116
  %120 = load ptr addrspace(271), ptr %0, align 4, !dbg !1324
    #dbg_value(ptr addrspace(271) %120, !1187, !DIExpression(), !1321)
  store i64 4899916394579132417, ptr addrspace(271) %120, align 8, !dbg !1325
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 8, !dbg !1326
  store i64 21776, ptr addrspace(271) %121, align 8, !dbg !1327
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !1328
  store i64 70, ptr addrspace(271) %122, align 8, !dbg !1329
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 24, !dbg !1330
  store i64 4575657223561758314, ptr addrspace(271) %123, align 8, !dbg !1331
  %124 = add nsw i32 %1, 1792, !dbg !1332
  %125 = sext i32 %124 to i64, !dbg !1333
  %126 = shl nsw i64 %125, 4, !dbg !1334
  %127 = add nsw i32 %3, 1825, !dbg !1335
  %128 = sext i32 %127 to i64, !dbg !1336
  %129 = shl nsw i64 %128, 20, !dbg !1337
  %130 = or i64 %126, %129, !dbg !1338
  %131 = or i64 %130, -68719476736, !dbg !1338
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 32, !dbg !1339
  store i64 %131, ptr addrspace(271) %132, align 8, !dbg !1340
  %133 = add nsw i32 %1, 1793, !dbg !1341
  %134 = sext i32 %133 to i64, !dbg !1342
  %135 = shl nsw i64 %134, 4, !dbg !1343
  %136 = add nsw i32 %4, 1823, !dbg !1344
  %137 = sext i32 %136 to i64, !dbg !1345
  %138 = shl nsw i64 %137, 20, !dbg !1346
  %139 = or i64 %135, %138, !dbg !1347
  %140 = or i64 %139, -68719476736, !dbg !1347
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 40, !dbg !1348
  store i64 %140, ptr addrspace(271) %141, align 8, !dbg !1349
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 48, !dbg !1350
    #dbg_value(ptr %0, !1177, !DIExpression(), !1351)
    #dbg_value(i32 %74, !1182, !DIExpression(), !1351)
    #dbg_value(i32 %73, !1183, !DIExpression(), !1351)
    #dbg_value(i32 %2, !1184, !DIExpression(), !1351)
    #dbg_value(i32 %117, !1185, !DIExpression(), !1351)
    #dbg_value(i32 -2141632918, !1186, !DIExpression(), !1351)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1351)
    #dbg_value(ptr addrspace(271) %142, !1187, !DIExpression(), !1351)
  store i64 4899916394579132417, ptr addrspace(271) %142, align 8, !dbg !1353
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 56, !dbg !1354
  store i64 21776, ptr addrspace(271) %143, align 8, !dbg !1355
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 64, !dbg !1356
  store i64 70, ptr addrspace(271) %144, align 8, !dbg !1357
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 72, !dbg !1358
  store i64 4575657223561758314, ptr addrspace(271) %145, align 8, !dbg !1359
  %146 = add nsw i32 %2, 1791, !dbg !1360
  %147 = sext i32 %146 to i64, !dbg !1361
  %148 = shl nsw i64 %147, 4, !dbg !1362
  %149 = or i64 %148, %129, !dbg !1363
  %150 = or i64 %149, -68719476736, !dbg !1363
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 80, !dbg !1364
  store i64 %150, ptr addrspace(271) %151, align 8, !dbg !1365
  %152 = add nsw i32 %2, 1792, !dbg !1366
  %153 = sext i32 %152 to i64, !dbg !1367
  %154 = shl nsw i64 %153, 4, !dbg !1368
  %155 = or i64 %154, %138, !dbg !1369
  %156 = or i64 %155, -68719476736, !dbg !1369
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 88, !dbg !1370
  store i64 %156, ptr addrspace(271) %157, align 8, !dbg !1371
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 96, !dbg !1372
  store ptr addrspace(271) %158, ptr %0, align 4, !dbg !1373
  br label %161, !dbg !1374

159:                                              ; preds = %6
  %160 = add nsw i32 %5, 1, !dbg !1375
  tail call void @BtlMenu_PutMirrored(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef -2139062144, i32 noundef %160, i32 noundef %160, i32 noundef 0) #17, !dbg !1376
  br label %161, !dbg !1377

161:                                              ; preds = %119, %116, %159
  ret void, !dbg !1378
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @BtlMenu_PauseFill(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef range(i32 -2145579502, -2139532666) %5) unnamed_addr #9 !dbg !1178 {
    #dbg_value(ptr %0, !1177, !DIExpression(), !1379)
    #dbg_value(i32 %1, !1182, !DIExpression(), !1379)
    #dbg_value(i32 %2, !1183, !DIExpression(), !1379)
    #dbg_value(i32 %3, !1184, !DIExpression(), !1379)
    #dbg_value(i32 %4, !1185, !DIExpression(), !1379)
    #dbg_value(i32 %5, !1186, !DIExpression(), !1379)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1379)
  %7 = icmp sgt i32 %3, %1, !dbg !1380
  %8 = icmp sgt i32 %4, %2
  %9 = and i1 %7, %8, !dbg !1381
  br i1 %9, label %10, label %36, !dbg !1381

10:                                               ; preds = %6
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !1382
    #dbg_value(ptr addrspace(271) %11, !1187, !DIExpression(), !1379)
  store i64 4899916394579132417, ptr addrspace(271) %11, align 8, !dbg !1383
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1384
  store i64 21776, ptr addrspace(271) %12, align 8, !dbg !1385
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1386
  store i64 70, ptr addrspace(271) %13, align 8, !dbg !1387
  %14 = zext i32 %5 to i64, !dbg !1388
  %15 = or disjoint i64 %14, 4575657221408423936, !dbg !1389
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !1390
  store i64 %15, ptr addrspace(271) %16, align 8, !dbg !1391
  %17 = add nsw i32 %1, 1792, !dbg !1392
  %18 = sext i32 %17 to i64, !dbg !1393
  %19 = shl nsw i64 %18, 4, !dbg !1394
  %20 = add nsw i32 %2, 1824, !dbg !1395
  %21 = sext i32 %20 to i64, !dbg !1396
  %22 = shl nsw i64 %21, 20, !dbg !1397
  %23 = or i64 %19, %22, !dbg !1398
  %24 = or i64 %23, -68719476736, !dbg !1398
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !1399
  store i64 %24, ptr addrspace(271) %25, align 8, !dbg !1400
  %26 = add nsw i32 %3, 1792, !dbg !1401
  %27 = sext i32 %26 to i64, !dbg !1402
  %28 = shl nsw i64 %27, 4, !dbg !1403
  %29 = add nsw i32 %4, 1824, !dbg !1404
  %30 = sext i32 %29 to i64, !dbg !1405
  %31 = shl nsw i64 %30, 20, !dbg !1406
  %32 = or i64 %28, %31, !dbg !1407
  %33 = or i64 %32, -68719476736, !dbg !1407
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !1408
  store i64 %33, ptr addrspace(271) %34, align 8, !dbg !1409
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !1410
  store ptr addrspace(271) %35, ptr %0, align 4, !dbg !1411
  br label %36, !dbg !1412

36:                                               ; preds = %6, %10
  ret void, !dbg !1413
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_DrawPageBar(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !1414 {
    #dbg_value(ptr %0, !1416, !DIExpression(), !1422)
    #dbg_value(i32 %1, !1417, !DIExpression(), !1422)
    #dbg_value(i32 %2, !1418, !DIExpression(), !1422)
    #dbg_value(i32 %3, !1419, !DIExpression(), !1422)
    #dbg_value(i32 %4, !1420, !DIExpression(), !1422)
    #dbg_value(i32 %5, !1421, !DIExpression(), !1422)
  %7 = add nsw i32 %1, 4, !dbg !1423
  %8 = add nsw i32 %2, -3, !dbg !1424
  %9 = add nsw i32 %5, 38, !dbg !1425
  tail call void @BtlMenu_PutMirrored(ptr noundef %0, i32 noundef %7, i32 noundef %8, i32 noundef %3, i32 noundef %4, i32 noundef -2139062144, i32 noundef 4, i32 noundef %9, i32 noundef 0) #17, !dbg !1426
  ret void, !dbg !1427
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_DrawPageTab(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !1428 {
    #dbg_value(ptr %0, !1432, !DIExpression(), !1438)
    #dbg_value(i32 %1, !1433, !DIExpression(), !1438)
    #dbg_value(i32 %2, !1434, !DIExpression(), !1438)
    #dbg_value(i32 %3, !1435, !DIExpression(), !1438)
    #dbg_value(i32 50, !1436, !DIExpression(), !1438)
  %5 = mul nsw i32 %3, 50, !dbg !1439
    #dbg_value(i32 poison, !1437, !DIExpression(), !1438)
  %6 = add i32 %1, 20, !dbg !1440
  %7 = add i32 %6, %5, !dbg !1441
    #dbg_value(i32 %7, !1433, !DIExpression(), !1438)
  %8 = add nsw i32 %7, 50, !dbg !1442
  %9 = add nsw i32 %2, 6, !dbg !1443
  %10 = add nsw i32 %2, 25, !dbg !1444
  %11 = add nsw i32 %3, 38, !dbg !1445
  tail call void @BtlMenu_PutMirrored(ptr noundef %0, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef -2139062144, i32 noundef 3, i32 noundef %11, i32 noundef 1) #17, !dbg !1446
  ret void, !dbg !1447
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_Draw(ptr noundef %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #0 !dbg !1448 {
    #dbg_value(ptr %0, !1452, !DIExpression(), !1509)
    #dbg_value(ptr %1, !1453, !DIExpression(), !1509)
  %3 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !1510
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1511
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1512
    #dbg_value(i32 %5, !1454, !DIExpression(), !1509)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1513
  %7 = getelementptr inbounds %struct.BtlMenuList, ptr addrspace(271) %6, i32 %5, !dbg !1514
    #dbg_value(ptr addrspace(271) %7, !1455, !DIExpression(), !1509)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1515
  %9 = load i16, ptr %8, align 4, !dbg !1516
  %10 = sext i16 %9 to i32, !dbg !1517
    #dbg_value(i32 %10, !1466, !DIExpression(), !1509)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !1518
  %12 = load i16, ptr %11, align 2, !dbg !1519
  %13 = sext i16 %12 to i32, !dbg !1520
    #dbg_value(i32 %13, !1467, !DIExpression(), !1509)
    #dbg_value(ptr %1, !718, !DIExpression(), !1521)
  %14 = load ptr addrspace(271), ptr %1, align 4, !dbg !1523
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !1524
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1524
  %17 = icmp eq i32 %16, 3, !dbg !1525
    #dbg_value(i1 %17, !1468, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1509)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1526
  %19 = load i32, ptr %18, align 4, !dbg !1527
  switch i32 %19, label %452 [
    i32 0, label %20
    i32 1, label %20
    i32 2, label %20
    i32 3, label %20
    i32 4, label %40
  ], !dbg !1528

20:                                               ; preds = %2, %2, %2, %2
  %21 = zext i1 %17 to i32, !dbg !1529
    #dbg_value(i32 %21, !1468, !DIExpression(), !1509)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1530
  %23 = load float, ptr %22, align 4, !dbg !1531
  %24 = fptosi float %23 to i32, !dbg !1532
    #dbg_value(i32 %24, !1470, !DIExpression(), !1509)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1533
  %26 = load float, ptr %25, align 4, !dbg !1534
  %27 = fptosi float %26 to i32, !dbg !1535
    #dbg_value(i32 %27, !1471, !DIExpression(), !1509)
  %28 = icmp sgt i32 %27, 3
  %29 = tail call i32 @llvm.smax.i32(i32 %24, i32 4), !dbg !1536
  %30 = select i1 %28, i32 %29, i32 %24, !dbg !1536
    #dbg_value(i32 %30, !1470, !DIExpression(), !1509)
  %31 = icmp sgt i32 %30, 3
  %32 = tail call i32 @llvm.smax.i32(i32 %27, i32 4), !dbg !1538
  %33 = select i1 %31, i32 %32, i32 %27, !dbg !1538
    #dbg_value(i32 %33, !1471, !DIExpression(), !1509)
  %34 = sub nsw i32 512, %30, !dbg !1540
  %35 = ashr i32 %34, 1, !dbg !1541
    #dbg_value(i32 %35, !1472, !DIExpression(), !1509)
  %36 = sub nsw i32 448, %33, !dbg !1542
  %37 = ashr i32 %36, 1, !dbg !1543
    #dbg_value(i32 %37, !1473, !DIExpression(), !1509)
  %38 = add nsw i32 %35, %30, !dbg !1544
  %39 = add nsw i32 %37, %33, !dbg !1545
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %35, i32 noundef %38, i32 noundef %37, i32 noundef %39, i32 noundef %21) #17, !dbg !1546
  br label %452, !dbg !1547

40:                                               ; preds = %2
    #dbg_value(ptr %1, !1032, !DIExpression(), !1548)
    #dbg_value(i32 0, !1033, !DIExpression(), !1548)
    #dbg_value(i32 0, !1034, !DIExpression(), !1548)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1550
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %43 = load i32, ptr %42, align 4
  %44 = icmp sgt i32 %43, 0, !dbg !1551
  br i1 %44, label %45, label %57, !dbg !1552

45:                                               ; preds = %40, %54
  %46 = phi i32 [ %55, %54 ], [ 0, %40 ]
    #dbg_value(i32 %46, !1034, !DIExpression(), !1548)
  %47 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %14, i32 %46, !dbg !1553
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !1554
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !1554
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !1555
  br i1 %50, label %54, label %51, !dbg !1556

51:                                               ; preds = %45
  %52 = load i32, ptr %41, align 4, !dbg !1550
  %53 = icmp eq i32 %52, %46, !dbg !1557
  br i1 %53, label %431, label %54, !dbg !1558

54:                                               ; preds = %51, %45
  %55 = add nuw nsw i32 %46, 1, !dbg !1559
    #dbg_value(i32 %55, !1034, !DIExpression(), !1548)
  %56 = icmp eq i32 %55, %43, !dbg !1560
  br i1 %56, label %57, label %45, !dbg !1561, !llvm.loop !1562

57:                                               ; preds = %54, %40
    #dbg_value(i32 0, !1033, !DIExpression(), !1548)
  %58 = load i32, ptr @sEsenciaPauseSkin, align 4, !dbg !1565
  %59 = freeze i32 %58, !dbg !1567
  %60 = icmp ne i32 %59, 0, !dbg !1569
  %61 = select i1 %60, i1 %17, i1 false, !dbg !1570
  br i1 %61, label %62, label %63, !dbg !1570

62:                                               ; preds = %57
  tail call void @Port_EsenciaPauseClear() #16, !dbg !1571
  br label %71, !dbg !1573

63:                                               ; preds = %57
  %64 = icmp eq i32 %59, 0, !dbg !1567
    #dbg_value(ptr %1, !727, !DIExpression(), !1574)
  %65 = add i32 %16, -3, !dbg !1576
  %66 = icmp ult i32 %65, 2, !dbg !1576
  %67 = select i1 %64, i1 true, i1 %66, !dbg !1577
  br i1 %67, label %71, label %68, !dbg !1576

68:                                               ; preds = %63
  %69 = tail call fastcc i32 @BtlMenu_DrawPauseHd(ptr noundef nonnull %1, i32 noundef %5) #17, !dbg !1578
  %70 = icmp eq i32 %69, 0, !dbg !1579
  br i1 %70, label %71, label %452, !dbg !1580

71:                                               ; preds = %63, %68, %62
  %72 = tail call i32 @BtlMenu_GetWidth(ptr noundef nonnull %1) #17, !dbg !1581
    #dbg_value(i32 %72, !1470, !DIExpression(), !1509)
    #dbg_value(ptr %1, !995, !DIExpression(), !1582)
    #dbg_value(ptr %1, !718, !DIExpression(), !1584)
  %73 = load ptr addrspace(271), ptr %1, align 4, !dbg !1586
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 20, !dbg !1587
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1587
  switch i32 %75, label %82 [
    i32 3, label %76
    i32 4, label %79
  ], !dbg !1588

76:                                               ; preds = %71
  %77 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1589
  %78 = mul nsw i32 %77, 18, !dbg !1590
    #dbg_value(i32 %78, !996, !DIExpression(), !1582)
  br label %85, !dbg !1591

79:                                               ; preds = %71
  %80 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1592
  %81 = mul nsw i32 %80, 15, !dbg !1593
    #dbg_value(i32 %81, !996, !DIExpression(), !1582)
  br label %85, !dbg !1594

82:                                               ; preds = %71
  %83 = load i32, ptr %42, align 4, !dbg !1595
  %84 = mul nsw i32 %83, 28, !dbg !1596
    #dbg_value(i32 %84, !996, !DIExpression(), !1582)
  br label %85

85:                                               ; preds = %82, %79, %76
  %86 = phi i32 [ %78, %76 ], [ %81, %79 ], [ %84, %82 ], !dbg !1597
    #dbg_value(i32 %86, !996, !DIExpression(), !1582)
  %87 = sitofp i32 %86 to float, !dbg !1598
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1599
  %89 = load float, ptr %88, align 4, !dbg !1599
  %90 = fmul float %89, %87, !dbg !1600
  %91 = fptosi float %90 to i32, !dbg !1601
  %92 = load i16, ptr %11, align 2, !dbg !1602
  %93 = sext i16 %92 to i32, !dbg !1603
  %94 = shl nsw i32 %93, 1, !dbg !1604
  %95 = add nsw i32 %94, %91, !dbg !1605
    #dbg_value(i32 %95, !1471, !DIExpression(), !1509)
  %96 = tail call i32 @BtlMenu_GetWidth(ptr noundef nonnull %1) #17, !dbg !1606
  %97 = sub nsw i32 512, %96, !dbg !1607
  %98 = ashr i32 %97, 1, !dbg !1608
    #dbg_value(i32 %98, !1472, !DIExpression(), !1509)
    #dbg_value(ptr %1, !995, !DIExpression(), !1609)
    #dbg_value(ptr %1, !718, !DIExpression(), !1611)
  %99 = load ptr addrspace(271), ptr %1, align 4, !dbg !1613
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 20, !dbg !1614
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1614
  switch i32 %101, label %108 [
    i32 3, label %102
    i32 4, label %105
  ], !dbg !1615

102:                                              ; preds = %85
  %103 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1616
  %104 = mul nsw i32 %103, 18, !dbg !1617
    #dbg_value(i32 %104, !996, !DIExpression(), !1609)
  br label %111, !dbg !1618

105:                                              ; preds = %85
  %106 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1619
  %107 = mul nsw i32 %106, 15, !dbg !1620
    #dbg_value(i32 %107, !996, !DIExpression(), !1609)
  br label %111, !dbg !1621

108:                                              ; preds = %85
  %109 = load i32, ptr %42, align 4, !dbg !1622
  %110 = mul nsw i32 %109, 28, !dbg !1623
    #dbg_value(i32 %110, !996, !DIExpression(), !1609)
  br label %111

111:                                              ; preds = %102, %105, %108
  %112 = phi i32 [ %104, %102 ], [ %107, %105 ], [ %110, %108 ], !dbg !1624
    #dbg_value(i32 %112, !996, !DIExpression(), !1609)
  %113 = sitofp i32 %112 to float, !dbg !1625
  %114 = load float, ptr %88, align 4, !dbg !1626
  %115 = fmul float %114, %113, !dbg !1627
  %116 = fptosi float %115 to i32, !dbg !1628
  %117 = load i16, ptr %11, align 2, !dbg !1629
  %118 = sext i16 %117 to i32, !dbg !1630
  %119 = mul nsw i32 %118, -2, !dbg !1631
  %120 = sub i32 %119, %116, !dbg !1631
  %121 = add i32 %120, 448, !dbg !1631
  %122 = ashr i32 %121, 1, !dbg !1632
    #dbg_value(i32 %122, !1473, !DIExpression(), !1509)
  %123 = load i32, ptr @sEsenciaPauseSkin, align 4
  %124 = icmp ne i32 %123, 0
  %125 = select i1 %17, i1 %124, i1 false, !dbg !1633
  br i1 %125, label %126, label %129, !dbg !1633

126:                                              ; preds = %111
  %127 = tail call fastcc i32 @BtlText_PublishEsencia(i32 noundef %98, i32 noundef %122, i32 noundef %72) #17, !dbg !1635
  %128 = icmp eq i32 %127, 0, !dbg !1636
  br i1 %128, label %130, label %452, !dbg !1637

129:                                              ; preds = %111
  br i1 %17, label %130, label %187, !dbg !1638

130:                                              ; preds = %126, %129
  %131 = add nsw i32 %98, %72, !dbg !1639
    #dbg_value(i32 %131, !1474, !DIExpression(), !1640)
  %132 = load i32, ptr addrspace(271) %7, align 4, !dbg !1641
  %133 = icmp sgt i32 %132, 0, !dbg !1643
  br i1 %133, label %136, label %134, !dbg !1644

134:                                              ; preds = %130
  %135 = add nsw i32 %122, %95, !dbg !1645
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %98, i32 noundef %131, i32 noundef %122, i32 noundef %135, i32 noundef 1) #17, !dbg !1647
  br label %452

136:                                              ; preds = %130
  %137 = load i32, ptr @sEsenciaPauseSkin, align 4, !dbg !1648
  %138 = icmp eq i32 %137, 0, !dbg !1650
  br i1 %138, label %147, label %139, !dbg !1651

139:                                              ; preds = %136
  %140 = add nsw i32 %122, %95, !dbg !1652
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %98, i32 noundef %131, i32 noundef %122, i32 noundef %140, i32 noundef 0) #17, !dbg !1654
  %141 = add nsw i32 %98, 10, !dbg !1655
  %142 = add nsw i32 %122, 57, !dbg !1656
  %143 = add nsw i32 %131, -10, !dbg !1657
  %144 = add nsw i32 %122, 58, !dbg !1658
  tail call fastcc void @BtlMenu_PauseFill(ptr noundef %0, i32 noundef %141, i32 noundef %142, i32 noundef %143, i32 noundef %144, i32 noundef -2139532667) #17, !dbg !1659
  %145 = add nsw i32 %122, 268, !dbg !1660
  %146 = add nsw i32 %122, 269, !dbg !1661
  tail call fastcc void @BtlMenu_PauseFill(ptr noundef %0, i32 noundef %141, i32 noundef %145, i32 noundef %143, i32 noundef %146, i32 noundef -2139532667) #17, !dbg !1662
  br label %151, !dbg !1663

147:                                              ; preds = %136
  %148 = add nsw i32 %122, 268, !dbg !1664
  %149 = add nsw i32 %122, %95, !dbg !1666
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %98, i32 noundef %131, i32 noundef %148, i32 noundef %149, i32 noundef 1) #17, !dbg !1667
  %150 = add nsw i32 %122, 273, !dbg !1668
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %98, i32 noundef %131, i32 noundef %122, i32 noundef %150, i32 noundef 1) #17, !dbg !1669
  br label %151

151:                                              ; preds = %147, %139
  %152 = load i32, ptr addrspace(271) %7, align 4, !dbg !1670
    #dbg_value(i32 %152, !1469, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1509)
  %153 = icmp sgt i32 %152, 0, !dbg !1671
  br i1 %153, label %154, label %166, !dbg !1673

154:                                              ; preds = %151
  %155 = add nsw i32 %98, 20
  %156 = add nsw i32 %122, 6
  %157 = add nsw i32 %122, 25
  br label %158, !dbg !1673

158:                                              ; preds = %154, %158
  %159 = phi i32 [ %152, %154 ], [ %160, %158 ]
    #dbg_value(i32 %159, !1469, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1509)
  %160 = add nsw i32 %159, -1, !dbg !1674
    #dbg_value(i32 %160, !1469, !DIExpression(), !1509)
    #dbg_value(ptr %0, !1432, !DIExpression(), !1675)
    #dbg_value(i32 %98, !1433, !DIExpression(), !1675)
    #dbg_value(i32 %122, !1434, !DIExpression(), !1675)
    #dbg_value(i32 %160, !1435, !DIExpression(), !1675)
    #dbg_value(i32 50, !1436, !DIExpression(), !1675)
  %161 = mul nsw i32 %160, 50, !dbg !1678
    #dbg_value(i32 poison, !1437, !DIExpression(), !1675)
  %162 = add i32 %155, %161, !dbg !1679
    #dbg_value(i32 %162, !1433, !DIExpression(), !1675)
  %163 = add nsw i32 %162, 50, !dbg !1680
  %164 = add nuw nsw i32 %159, 37, !dbg !1681
  tail call void @BtlMenu_PutMirrored(ptr noundef %0, i32 noundef %162, i32 noundef %163, i32 noundef %156, i32 noundef %157, i32 noundef -2139062144, i32 noundef 3, i32 noundef %164, i32 noundef 1) #17, !dbg !1682
    #dbg_value(i32 %160, !1469, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1509)
  %165 = icmp samesign ugt i32 %159, 1, !dbg !1683
  br i1 %165, label %158, label %166, !dbg !1684, !llvm.loop !1685

166:                                              ; preds = %158, %151
  br i1 %138, label %167, label %175, !dbg !1688

167:                                              ; preds = %166
  %168 = add nsw i32 %122, 20, !dbg !1690
  %169 = add nsw i32 %122, 57, !dbg !1691
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !1692
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1692
    #dbg_value(ptr %0, !1416, !DIExpression(), !1693)
    #dbg_value(i32 %98, !1417, !DIExpression(), !1693)
    #dbg_value(i32 %131, !1418, !DIExpression(), !1693)
    #dbg_value(i32 %168, !1419, !DIExpression(), !1693)
    #dbg_value(i32 %169, !1420, !DIExpression(), !1693)
    #dbg_value(i32 %171, !1421, !DIExpression(), !1693)
  %172 = add nsw i32 %98, 4, !dbg !1695
  %173 = add nsw i32 %131, -3, !dbg !1696
  %174 = add nsw i32 %171, 38, !dbg !1697
  tail call void @BtlMenu_PutMirrored(ptr noundef %0, i32 noundef %172, i32 noundef %173, i32 noundef %168, i32 noundef %169, i32 noundef -2139062144, i32 noundef 4, i32 noundef %174, i32 noundef 0) #17, !dbg !1698
  br label %175, !dbg !1699

175:                                              ; preds = %167, %166
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !1700
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1700
  tail call void @BtlMenu_DrawPageTab(ptr noundef %0, i32 noundef %98, i32 noundef %122, i32 noundef %177) #17, !dbg !1701
  %178 = add nsw i32 %98, %10, !dbg !1702
  %179 = sub nsw i32 %98, %10, !dbg !1704
  %180 = add nsw i32 %179, %72, !dbg !1705
  %181 = add nsw i32 %122, 62, !dbg !1706
  %182 = add nsw i32 %122, 258, !dbg !1707
  tail call void @BtlText_DrawList(ptr noundef %0, i32 noundef %178, i32 noundef %180, i32 noundef %181, i32 noundef %182, i32 noundef 0) #16, !dbg !1708
  %183 = add nsw i32 %122, 283, !dbg !1709
  %184 = sub i32 %95, %13, !dbg !1710
  %185 = add i32 %184, %122, !dbg !1711
  tail call void @BtlText_DrawList(ptr noundef %0, i32 noundef %178, i32 noundef %180, i32 noundef %183, i32 noundef %185, i32 noundef 1) #16, !dbg !1712
  %186 = add nsw i32 %122, 256, !dbg !1713
  tail call void @BtlText_DrawScrollBar(ptr noundef %0, i32 noundef %178, i32 noundef %180, i32 noundef %181, i32 noundef %186) #16, !dbg !1714
  br label %431, !dbg !1715

187:                                              ; preds = %129
  %188 = add nsw i32 %98, %72, !dbg !1717
  %189 = add nsw i32 %122, %95, !dbg !1719
  tail call void @BtlMenu_DrawFrame(ptr noundef %0, i32 noundef %98, i32 noundef %188, i32 noundef %122, i32 noundef %189, i32 noundef 0) #17, !dbg !1720
    #dbg_value(ptr %1, !727, !DIExpression(), !1721)
  %190 = load ptr addrspace(271), ptr %1, align 4, !dbg !1723
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 20, !dbg !1724
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !1724
  %193 = icmp eq i32 %192, 4, !dbg !1725
  br i1 %193, label %194, label %201, !dbg !1726

194:                                              ; preds = %187
  %195 = add nsw i32 %98, %10, !dbg !1727
  %196 = sub i32 %72, %10, !dbg !1729
  %197 = add i32 %196, %98, !dbg !1730
  %198 = add nsw i32 %122, %13, !dbg !1731
  %199 = sub i32 %95, %13, !dbg !1732
  %200 = add i32 %199, %122, !dbg !1733
  tail call void @BtlText_DrawControls(ptr noundef %0, i32 noundef %195, i32 noundef %197, i32 noundef %198, i32 noundef %200) #16, !dbg !1734
  br label %425, !dbg !1715

201:                                              ; preds = %187
  %202 = add nsw i32 %122, %13, !dbg !1735
    #dbg_value(i32 %202, !1480, !DIExpression(), !1736)
  %203 = tail call i32 @Port_StoryActive() #16, !dbg !1737
  %204 = icmp eq i32 %203, 0, !dbg !1738
  br i1 %204, label %209, label %205, !dbg !1739

205:                                              ; preds = %201
  %206 = tail call ptr @PauseMenu_GetMenu(i32 noundef 0) #16, !dbg !1740
  %207 = icmp eq ptr %1, %206, !dbg !1741
  %208 = select i1 %207, i32 14, i32 42, !dbg !1742
  br label %209

209:                                              ; preds = %205, %201
  %210 = phi i32 [ 42, %201 ], [ %208, %205 ], !dbg !1736
    #dbg_value(i32 %210, !1484, !DIExpression(), !1736)
    #dbg_value(i32 0, !1486, !DIExpression(), !1736)
    #dbg_value(i32 0, !1469, !DIExpression(), !1509)
  tail call void @Font_PushStyle() #16, !dbg !1743
  tail call void @Font_PushCursor() #16, !dbg !1744
  %211 = add nsw i32 %210, %202, !dbg !1745
  tail call void @Font_SetHome(i32 noundef 256, i32 noundef %211) #16, !dbg !1746
  %212 = load float, ptr %88, align 4, !dbg !1747
  tail call void @Font_SetScale(float noundef %212) #16, !dbg !1748
  %213 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !1749
  %214 = sub nsw i32 28, %213, !dbg !1750
    #dbg_value(i32 %214, !1487, !DIExpression(), !1751)
  tail call void @Font_SetSpacing(i32 noundef 0, i32 noundef %214) #16, !dbg !1752
  tail call void @Font_SetAlign(i32 noundef 1) #16, !dbg !1753
  tail call void @Font_SetShadowMode(i32 noundef 2) #16, !dbg !1754
  tail call void @Font_SetShadowColorRGBA(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 64) #16, !dbg !1755
  tail call void @Font_SetShadowOffset(i32 noundef 1, i32 noundef 2) #16, !dbg !1756
  %215 = load i32, ptr @sEsenciaPauseSkin, align 4, !dbg !1757
  %216 = icmp eq i32 %215, 0, !dbg !1758
  br i1 %216, label %230, label %217, !dbg !1759

217:                                              ; preds = %209
  %218 = tail call ptr @PauseMenu_GetMenu(i32 noundef 0) #16, !dbg !1760
  %219 = icmp eq ptr %1, %218, !dbg !1761
  br i1 %219, label %220, label %230, !dbg !1762

220:                                              ; preds = %217
  %221 = load ptr addrspace(271), ptr %1, align 4, !dbg !1763
  %222 = getelementptr inbounds i16, ptr addrspace(271) %221, i32 %5, !dbg !1764
  %223 = load i16, ptr addrspace(271) %222, align 2, !dbg !1764
  %224 = icmp sgt i16 %223, -1, !dbg !1765
  br i1 %224, label %225, label %230, !dbg !1766

225:                                              ; preds = %220
  tail call void @Font_PushCursor() #16, !dbg !1767
  tail call void @Font_SetColorRGBA(i32 noundef 240, i32 noundef 194, i32 noundef 117, i32 noundef 128) #16, !dbg !1768
  %226 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #16, !dbg !1769
  %227 = icmp eq i32 %226, 1, !dbg !1770
  %228 = select i1 %227, ptr @.str.1, ptr @.str.2, !dbg !1771
    #dbg_value(ptr %228, !1489, !DIExpression(), !1772)
  %229 = add nsw i32 %122, 6, !dbg !1773
    #dbg_value(i32 %229, !1493, !DIExpression(), !1772)
  tail call void @Font_PrintAsciiAt(i32 noundef 256, i32 noundef %229, ptr noundef nonnull %228) #16, !dbg !1774
  tail call void @Font_PopCursor() #16, !dbg !1775
  br label %230, !dbg !1776

230:                                              ; preds = %225, %220, %217, %209
    #dbg_value(i32 0, !1469, !DIExpression(), !1509)
    #dbg_value(i32 0, !1486, !DIExpression(), !1736)
  %231 = load i32, ptr %42, align 4, !dbg !1777
  %232 = icmp sgt i32 %231, 0, !dbg !1778
  br i1 %232, label %233, label %424, !dbg !1779

233:                                              ; preds = %230
  %234 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %235 = add nsw i32 %211, -3
  %236 = add nsw i32 %98, 7
  %237 = add nsw i32 %98, %72
  %238 = add nsw i32 %237, -7
  %239 = icmp sgt i32 %238, %236
  %240 = add nsw i32 %98, 1799
  %241 = sext i32 %240 to i64
  %242 = shl nsw i64 %241, 4
  %243 = add nsw i32 %237, 1785
  %244 = sext i32 %243 to i64
  %245 = shl nsw i64 %244, 4
  %246 = add nsw i32 %98, 1800
  %247 = sext i32 %246 to i64
  %248 = shl nsw i64 %247, 4
  %249 = add nsw i32 %98, 1802
  %250 = sext i32 %249 to i64
  %251 = shl nsw i64 %250, 4
  %252 = sdiv i32 %72, 2
  %253 = add nsw i32 %98, %252
  %254 = add nsw i32 %253, 1664
  %255 = add nsw i32 %202, 1822
  %256 = add i32 %253, 1920
  %257 = add nsw i32 %202, 1854
  %258 = sext i32 %254 to i64
  %259 = shl nsw i64 %258, 4
  %260 = sext i32 %255 to i64
  %261 = shl nsw i64 %260, 20
  %262 = or i64 %259, %261
  %263 = or i64 %262, -68719476736
  %264 = sext i32 %256 to i64
  %265 = shl nsw i64 %264, 4
  %266 = sext i32 %257 to i64
  %267 = shl nsw i64 %266, 20
  %268 = or i64 %265, %267
  %269 = or i64 %268, -68719476736
  %270 = add nsw i32 %202, 4
  %271 = or i64 %242, -68719476736, !dbg !1779
  %272 = or i64 %245, -68719476736, !dbg !1779
  %273 = or i64 %248, -68719476736, !dbg !1779
  %274 = or i64 %251, -68719476736, !dbg !1779
  br label %275, !dbg !1779

275:                                              ; preds = %233, %419
  %276 = phi i32 [ 0, %233 ], [ %421, %419 ]
  %277 = phi i32 [ 0, %233 ], [ %420, %419 ]
    #dbg_value(i32 %276, !1469, !DIExpression(), !1509)
    #dbg_value(i32 %277, !1486, !DIExpression(), !1736)
  %278 = load i32, ptr @sEsenciaPauseSkin, align 4, !dbg !1780
  %279 = icmp eq i32 %278, 0, !dbg !1781
  %280 = load i32, ptr %234, align 4, !dbg !1782
  %281 = icmp eq i32 %280, %276, !dbg !1782
  br i1 %279, label %346, label %282, !dbg !1783

282:                                              ; preds = %275
  %283 = select i1 %281, i32 252, i32 238, !dbg !1784
  %284 = select i1 %281, i32 211, i32 225, !dbg !1785
  %285 = select i1 %281, i32 141, i32 247, !dbg !1786
  tail call void @Font_SetColorRGBA(i32 noundef %283, i32 noundef %284, i32 noundef %285, i32 noundef 128) #16, !dbg !1787
  %286 = load i32, ptr %234, align 4, !dbg !1788
  %287 = icmp eq i32 %286, %276, !dbg !1789
  br i1 %287, label %288, label %349, !dbg !1790

288:                                              ; preds = %282
  %289 = load ptr addrspace(271), ptr %1, align 4, !dbg !1791
  %290 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %289, i32 %276, !dbg !1792
  %291 = getelementptr inbounds i16, ptr addrspace(271) %290, i32 %5, !dbg !1792
  %292 = load i16, ptr addrspace(271) %291, align 2, !dbg !1792
  %293 = icmp sgt i16 %292, -1, !dbg !1793
  br i1 %293, label %294, label %349, !dbg !1794

294:                                              ; preds = %288
  %295 = mul nsw i32 %277, 28, !dbg !1795
  %296 = sitofp i32 %295 to float, !dbg !1796
  %297 = load float, ptr %88, align 4, !dbg !1797
  %298 = fmul float %297, %296, !dbg !1798
  %299 = fptosi float %298 to i32, !dbg !1799
  %300 = add nsw i32 %235, %299, !dbg !1800
    #dbg_value(i32 %300, !1497, !DIExpression(), !1801)
  %301 = fmul float %297, 2.400000e+01, !dbg !1802
  %302 = fptosi float %301 to i32, !dbg !1803
    #dbg_value(ptr %0, !1177, !DIExpression(), !1804)
    #dbg_value(i32 %236, !1182, !DIExpression(), !1804)
    #dbg_value(i32 %300, !1183, !DIExpression(), !1804)
    #dbg_value(i32 %238, !1184, !DIExpression(), !1804)
    #dbg_value(!DIArgList(i32 %300, i32 %302), !1185, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1804)
    #dbg_value(i32 -2140981174, !1186, !DIExpression(), !1804)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1804)
  %303 = icmp sgt i32 %302, 0
  %304 = and i1 %239, %303, !dbg !1806
  br i1 %304, label %305, label %324, !dbg !1806

305:                                              ; preds = %294
    #dbg_value(i32 poison, !1185, !DIExpression(), !1804)
  %306 = load ptr addrspace(271), ptr %0, align 4, !dbg !1807
    #dbg_value(ptr addrspace(271) %306, !1187, !DIExpression(), !1804)
  store i64 4899916394579132417, ptr addrspace(271) %306, align 8, !dbg !1808
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 8, !dbg !1809
  store i64 21776, ptr addrspace(271) %307, align 8, !dbg !1810
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 16, !dbg !1811
  store i64 70, ptr addrspace(271) %308, align 8, !dbg !1812
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 24, !dbg !1813
  store i64 4575657223562410058, ptr addrspace(271) %309, align 8, !dbg !1814
  %310 = add i32 %300, 1824, !dbg !1815
  %311 = sext i32 %310 to i64, !dbg !1816
  %312 = shl nsw i64 %311, 20, !dbg !1817
  %313 = or i64 %312, %271
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 32, !dbg !1818
  store i64 %313, ptr addrspace(271) %314, align 8, !dbg !1819
  %315 = add i32 %310, %302, !dbg !1820
  %316 = sext i32 %315 to i64, !dbg !1821
  %317 = shl nsw i64 %316, 20, !dbg !1822
  %318 = or i64 %317, %272
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 40, !dbg !1823
  store i64 %318, ptr addrspace(271) %319, align 8, !dbg !1824
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 48, !dbg !1825
  store ptr addrspace(271) %320, ptr %0, align 4, !dbg !1826
  %321 = load float, ptr %88, align 4, !dbg !1827
  %322 = fmul float %321, 2.400000e+01, !dbg !1828
  %323 = fptosi float %322 to i32, !dbg !1829
  br label %324, !dbg !1830

324:                                              ; preds = %294, %305
  %325 = phi i32 [ %302, %294 ], [ %323, %305 ], !dbg !1829
  %326 = add nsw i32 %300, 2, !dbg !1831
  %327 = add nsw i32 %300, %325, !dbg !1832
  %328 = add nsw i32 %327, -2, !dbg !1833
    #dbg_value(ptr %0, !1177, !DIExpression(), !1834)
    #dbg_value(i32 %98, !1182, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1834)
    #dbg_value(i32 %326, !1183, !DIExpression(), !1834)
    #dbg_value(i32 %98, !1184, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !1834)
    #dbg_value(i32 %328, !1185, !DIExpression(), !1834)
    #dbg_value(i32 -2139570208, !1186, !DIExpression(), !1834)
    #dbg_value(ptr addrspace(271) poison, !1187, !DIExpression(), !1834)
  %329 = icmp sgt i32 %328, %326
  br i1 %329, label %330, label %349, !dbg !1836

330:                                              ; preds = %324
    #dbg_value(i32 %98, !1184, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !1834)
    #dbg_value(i32 %98, !1182, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1834)
  %331 = load ptr addrspace(271), ptr %0, align 4, !dbg !1837
    #dbg_value(ptr addrspace(271) %331, !1187, !DIExpression(), !1834)
  store i64 4899916394579132417, ptr addrspace(271) %331, align 8, !dbg !1838
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 8, !dbg !1839
  store i64 21776, ptr addrspace(271) %332, align 8, !dbg !1840
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 16, !dbg !1841
  store i64 70, ptr addrspace(271) %333, align 8, !dbg !1842
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 24, !dbg !1843
  store i64 4575657223563821024, ptr addrspace(271) %334, align 8, !dbg !1844
  %335 = add nsw i32 %300, 1826, !dbg !1845
  %336 = sext i32 %335 to i64, !dbg !1846
  %337 = shl nsw i64 %336, 20, !dbg !1847
  %338 = or i64 %337, %273
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 32, !dbg !1848
  store i64 %338, ptr addrspace(271) %339, align 8, !dbg !1849
  %340 = add nsw i32 %327, 1822, !dbg !1850
  %341 = sext i32 %340 to i64, !dbg !1851
  %342 = shl nsw i64 %341, 20, !dbg !1852
  %343 = or i64 %342, %274
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 40, !dbg !1853
  store i64 %343, ptr addrspace(271) %344, align 8, !dbg !1854
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 48, !dbg !1855
  store ptr addrspace(271) %345, ptr %0, align 4, !dbg !1856
  br label %349, !dbg !1857

346:                                              ; preds = %275
  br i1 %281, label %347, label %348, !dbg !1858

347:                                              ; preds = %346
  tail call void @Font_SetColorRGBA(i32 noundef 244, i32 noundef 255, i32 noundef 63, i32 noundef 128) #16, !dbg !1860
  br label %349, !dbg !1862

348:                                              ; preds = %346
  tail call void @Font_SetColorRGBA(i32 noundef 137, i32 noundef 195, i32 noundef 229, i32 noundef 128) #16, !dbg !1863
  br label %349

349:                                              ; preds = %330, %324, %347, %348, %282, %288
  %350 = load ptr addrspace(271), ptr %1, align 4, !dbg !1865
  %351 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %350, i32 %276, !dbg !1866
  %352 = getelementptr inbounds i16, ptr addrspace(271) %351, i32 %5, !dbg !1866
  %353 = load i16, ptr addrspace(271) %352, align 2, !dbg !1867
  %354 = sext i16 %353 to i32, !dbg !1868
    #dbg_value(i32 %354, !1494, !DIExpression(), !1869)
  %355 = icmp sgt i16 %353, -1, !dbg !1870
  br i1 %355, label %356, label %359, !dbg !1871

356:                                              ; preds = %349
  %357 = tail call ptr @BtlMenu_GetItemText(i32 noundef %354) #17, !dbg !1872
  tail call void @Font_Print(ptr noundef %357) #16, !dbg !1874
  tail call void @Font_NewLine() #16, !dbg !1875
  %358 = add nsw i32 %277, 1, !dbg !1876
    #dbg_value(i32 %358, !1486, !DIExpression(), !1736)
  br label %419, !dbg !1877

359:                                              ; preds = %349
  %360 = icmp eq i32 %276, 0, !dbg !1878
  %361 = load i32, ptr @sEsenciaPauseSkin, align 4
  %362 = icmp ne i32 %361, 0
  %363 = select i1 %360, i1 %362, i1 false, !dbg !1879
  br i1 %363, label %364, label %371, !dbg !1879

364:                                              ; preds = %359
  %365 = tail call ptr @PauseMenu_GetMenu(i32 noundef 0) #16, !dbg !1880
  %366 = icmp eq ptr %1, %365, !dbg !1881
  br i1 %366, label %367, label %371, !dbg !1882

367:                                              ; preds = %364
  tail call void @Font_PushCursor() #16, !dbg !1883
  tail call void @Font_SetColorRGBA(i32 noundef 240, i32 noundef 194, i32 noundef 117, i32 noundef 128) #16, !dbg !1884
  %368 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #16, !dbg !1885
  %369 = icmp eq i32 %368, 1, !dbg !1886
  %370 = select i1 %369, ptr @.str.1, ptr @.str.2, !dbg !1887
    #dbg_value(ptr %370, !1502, !DIExpression(), !1888)
    #dbg_value(i32 %270, !1508, !DIExpression(), !1888)
  tail call void @Font_PrintAsciiAt(i32 noundef 256, i32 noundef %270, ptr noundef nonnull %370) #16, !dbg !1889
  tail call void @Font_PopCursor() #16, !dbg !1890
  br label %419, !dbg !1891

371:                                              ; preds = %364, %359
  %372 = xor i32 %354, -1, !dbg !1892
    #dbg_value(ptr %0, !1059, !DIExpression(), !1893)
    #dbg_value(i32 %253, !1060, !DIExpression(), !1893)
    #dbg_value(i32 %202, !1061, !DIExpression(DW_OP_plus_uconst, 14, DW_OP_stack_value), !1893)
    #dbg_value(i32 256, !1062, !DIExpression(), !1893)
    #dbg_value(i32 32, !1063, !DIExpression(), !1893)
    #dbg_value(i32 0, !1064, !DIExpression(), !1893)
    #dbg_value(i32 %372, !1065, !DIExpression(), !1893)
    #dbg_value(i32 1, !1066, !DIExpression(), !1893)
    #dbg_value(i32 %253, !1067, !DIExpression(DW_OP_constu, 128, DW_OP_minus, DW_OP_stack_value), !1893)
    #dbg_value(i32 poison, !1070, !DIExpression(), !1893)
    #dbg_value(i32 poison, !1069, !DIExpression(), !1893)
    #dbg_value(i32 %202, !1068, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !1893)
  %373 = shl nuw nsw i32 %372, 5, !dbg !1895
  %374 = mul nsw i32 %354, -32, !dbg !1896
    #dbg_value(ptr %0, !375, !DIExpression(), !1897)
    #dbg_value(i32 0, !380, !DIExpression(), !1897)
    #dbg_value(i32 %373, !381, !DIExpression(), !1897)
    #dbg_value(i32 256, !382, !DIExpression(), !1897)
    #dbg_value(i32 %374, !383, !DIExpression(), !1897)
    #dbg_value(i32 -2139062144, !384, !DIExpression(), !1897)
    #dbg_value(i32 0, !385, !DIExpression(), !1897)
    #dbg_value(i32 0, !386, !DIExpression(), !1897)
    #dbg_value(i32 %254, !376, !DIExpression(), !1897)
    #dbg_value(i32 %255, !377, !DIExpression(), !1897)
    #dbg_value(i32 %256, !378, !DIExpression(), !1897)
    #dbg_value(i32 %257, !379, !DIExpression(), !1897)
  %375 = load ptr addrspace(271), ptr %0, align 4, !dbg !1899
  store i64 -8935141660703031295, ptr addrspace(271) %375, align 8, !dbg !1900
  %376 = load ptr addrspace(271), ptr %0, align 4, !dbg !1901
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 8, !dbg !1902
  store i64 1397954288, ptr addrspace(271) %377, align 8, !dbg !1903
  %378 = load ptr addrspace(271), ptr %0, align 4, !dbg !1904
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 16, !dbg !1905
  store ptr addrspace(271) %379, ptr %0, align 4, !dbg !1906
  store i64 342, ptr addrspace(271) %379, align 8, !dbg !1907
  %380 = load ptr addrspace(271), ptr %0, align 4, !dbg !1908
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 8, !dbg !1909
  store i64 0, ptr addrspace(271) %381, align 8, !dbg !1910
  %382 = load ptr addrspace(271), ptr %0, align 4, !dbg !1911
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 16, !dbg !1912
  store ptr addrspace(271) %383, ptr %0, align 4, !dbg !1913
    #dbg_value(i32 0, !407, !DIExpression(), !1914)
    #dbg_value(i32 0, !412, !DIExpression(), !1914)
  %384 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !1916
  %385 = load ptr addrspace(271), ptr addrspace(271) %384, align 4, !dbg !1917
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 16, !dbg !1918
  %387 = load ptr addrspace(271), ptr addrspace(271) %386, align 4, !dbg !1918
    #dbg_value(ptr addrspace(271) %387, !413, !DIExpression(), !1914)
    #dbg_value(ptr addrspace(271) %387, !414, !DIExpression(), !1914)
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 36, !dbg !1919
  %389 = load i32, ptr addrspace(271) %388, align 4, !dbg !1920
    #dbg_value(i32 %389, !415, !DIExpression(), !1914)
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 32, !dbg !1921
  %391 = load i32, ptr addrspace(271) %390, align 8, !dbg !1922
    #dbg_value(i32 %391, !416, !DIExpression(), !1914)
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 48, !dbg !1923
  %393 = load i64, ptr addrspace(271) %392, align 8, !dbg !1924
    #dbg_value(i64 %393, !417, !DIExpression(), !1914)
  %394 = add nsw i32 %389, 10752, !dbg !1925
  %395 = zext i32 %394 to i64, !dbg !1926
  %396 = shl i64 %395, 37, !dbg !1927
    #dbg_value(i64 poison, !417, !DIExpression(), !1914)
  %397 = add nsw i32 %391, 10816, !dbg !1928
  %398 = sext i32 %397 to i64, !dbg !1929
  %399 = or i64 %393, %396, !dbg !1930
  %400 = or i64 %399, %398, !dbg !1930
  %401 = or i64 %400, 17179869184, !dbg !1930
    #dbg_value(i64 %401, !417, !DIExpression(), !1914)
  store i64 %401, ptr addrspace(271) %383, align 8, !dbg !1931
  %402 = load ptr addrspace(271), ptr %0, align 4, !dbg !1932
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %402, i32 8, !dbg !1933
  store i64 4575657223564329088, ptr addrspace(271) %403, align 8, !dbg !1934
  %404 = load ptr addrspace(271), ptr %0, align 4, !dbg !1935
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 16, !dbg !1936
  store ptr addrspace(271) %405, ptr %0, align 4, !dbg !1937
  %406 = zext nneg i32 %373 to i64, !dbg !1938
  %407 = shl nuw nsw i64 %406, 20, !dbg !1939
  store i64 %407, ptr addrspace(271) %405, align 8, !dbg !1940
  %408 = load ptr addrspace(271), ptr %0, align 4, !dbg !1941
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 8, !dbg !1942
  store i64 %263, ptr addrspace(271) %409, align 8, !dbg !1943
  %410 = load ptr addrspace(271), ptr %0, align 4, !dbg !1944
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 16, !dbg !1945
  store ptr addrspace(271) %411, ptr %0, align 4, !dbg !1946
  %412 = zext nneg i32 %374 to i64, !dbg !1947
  %413 = shl nuw nsw i64 %412, 20, !dbg !1948
  %414 = or disjoint i64 %413, 4096, !dbg !1949
  store i64 %414, ptr addrspace(271) %411, align 8, !dbg !1950
  %415 = load ptr addrspace(271), ptr %0, align 4, !dbg !1951
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 8, !dbg !1952
  store i64 %269, ptr addrspace(271) %416, align 8, !dbg !1953
  %417 = load ptr addrspace(271), ptr %0, align 4, !dbg !1954
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 16, !dbg !1955
  store ptr addrspace(271) %418, ptr %0, align 4, !dbg !1956
  br label %419

419:                                              ; preds = %367, %371, %356
  %420 = phi i32 [ %358, %356 ], [ %277, %367 ], [ %277, %371 ], !dbg !1736
    #dbg_value(i32 %420, !1486, !DIExpression(), !1736)
  %421 = add nuw nsw i32 %276, 1, !dbg !1957
    #dbg_value(i32 %421, !1469, !DIExpression(), !1509)
  %422 = load i32, ptr %42, align 4, !dbg !1777
  %423 = icmp slt i32 %421, %422, !dbg !1958
  br i1 %423, label %275, label %424, !dbg !1959, !llvm.loop !1960

424:                                              ; preds = %419, %230
  tail call void @Font_PopCursor() #16, !dbg !1963
  tail call void @Font_PopStyle() #16, !dbg !1964
  br label %425, !dbg !1715

425:                                              ; preds = %424, %194
    #dbg_value(ptr %1, !727, !DIExpression(), !1965)
  %426 = load ptr addrspace(271), ptr %1, align 4, !dbg !1967
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 20, !dbg !1968
  %428 = load i32, ptr addrspace(271) %427, align 4, !dbg !1968
  %429 = icmp eq i32 %428, 4, !dbg !1969
  br i1 %429, label %431, label %430, !dbg !1970

430:                                              ; preds = %425
  tail call void @FontIcon_ResetAnim() #16, !dbg !1971
  br label %431, !dbg !1973

431:                                              ; preds = %51, %175, %425, %430
    #dbg_value(i32 0, !1469, !DIExpression(), !1509)
  %432 = load i32, ptr %42, align 4, !dbg !1974
  %433 = icmp sgt i32 %432, 0, !dbg !1976
  br i1 %433, label %434, label %452, !dbg !1977

434:                                              ; preds = %431, %448
  %435 = phi i32 [ %449, %448 ], [ %432, %431 ]
  %436 = phi i32 [ %450, %448 ], [ 0, %431 ]
    #dbg_value(i32 %436, !1469, !DIExpression(), !1509)
  %437 = load ptr addrspace(271), ptr %1, align 4, !dbg !1978
  %438 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %437, i32 %436, !dbg !1981
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 8, !dbg !1982
  %440 = load ptr addrspace(271), ptr addrspace(271) %439, align 4, !dbg !1982
  %441 = icmp eq ptr addrspace(271) %440, null, !dbg !1983
  br i1 %441, label %448, label %442, !dbg !1984

442:                                              ; preds = %434
  %443 = load i32, ptr %41, align 4, !dbg !1985
  %444 = icmp eq i32 %443, %436, !dbg !1986
  br i1 %444, label %445, label %448, !dbg !1987

445:                                              ; preds = %442
  %446 = addrspacecast ptr addrspace(271) %440 to ptr, !dbg !1988
  tail call void @BtlMenu_Draw(ptr noundef %0, ptr noundef %446) #17, !dbg !1990
  %447 = load i32, ptr %42, align 4, !dbg !1974
  br label %448, !dbg !1991

448:                                              ; preds = %434, %442, %445
  %449 = phi i32 [ %435, %434 ], [ %435, %442 ], [ %447, %445 ], !dbg !1974
  %450 = add nuw nsw i32 %436, 1, !dbg !1992
    #dbg_value(i32 %450, !1469, !DIExpression(), !1509)
  %451 = icmp slt i32 %450, %449, !dbg !1993
  br i1 %451, label %434, label %452, !dbg !1994, !llvm.loop !1995

452:                                              ; preds = %448, %431, %134, %2, %126, %68, %20
  ret void, !dbg !1998
}

; Function Attrs: noimplicitfloat
declare !dbg !1999 dso_local void @Port_EsenciaPauseClear() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @BtlMenu_DrawPauseHd(ptr noundef readonly captures(address) %0, i32 noundef %1) unnamed_addr #0 !dbg !2001 {
  %3 = alloca [12 x [160 x i8]], align 16, !DIAssignID !2040
    #dbg_assign(i1 poison, !2007, !DIExpression(), !2040, ptr %3, !DIExpression(), !2041)
    #dbg_value(ptr %0, !2005, !DIExpression(), !2041)
    #dbg_value(i32 %1, !2006, !DIExpression(), !2041)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #18, !dbg !2042
    #dbg_value(i32 0, !2010, !DIExpression(), !2041)
    #dbg_value(i32 -1, !2012, !DIExpression(), !2041)
    #dbg_value(i32 0, !2013, !DIExpression(), !2041)
  %4 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !2043
  %5 = tail call ptr @PauseMenu_GetMenu(i32 noundef %4) #16, !dbg !2044
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2045
    #dbg_value(ptr addrspace(271) %6, !2014, !DIExpression(), !2041)
  %7 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #16, !dbg !2046
  %8 = icmp eq i32 %7, 1, !dbg !2047
    #dbg_value(i1 %8, !2017, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  %9 = icmp eq ptr %0, %5, !dbg !2048
  %10 = zext i1 %9 to i32, !dbg !2049
    #dbg_value(i32 %10, !2018, !DIExpression(), !2041)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2050
  %12 = icmp eq ptr %11, @gPauseMenuCpuLevelCursor, !dbg !2051
    #dbg_value(i1 %12, !2019, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  %13 = tail call i32 @Port_TagTourActive() #16, !dbg !2052
    #dbg_value(i32 %13, !2020, !DIExpression(), !2041)
  br i1 %9, label %14, label %19, !dbg !2053

14:                                               ; preds = %2
    #dbg_value(i1 false, !2021, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  %15 = icmp ugt i32 %1, 1
    #dbg_value(i1 false, !2022, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  br i1 %15, label %229, label %16, !dbg !2054

16:                                               ; preds = %14
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %18 = load i32, ptr %17, align 4, !dbg !2056
  br label %79, !dbg !2054

19:                                               ; preds = %2
  %20 = tail call i32 @Port_StoryActive() #16, !dbg !2057
  %21 = icmp ne i32 %20, 0, !dbg !2058
  %22 = icmp ne i32 %13, 0
  %23 = select i1 %21, i1 true, i1 %22, !dbg !2059
  br i1 %23, label %24, label %52, !dbg !2059

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !2060
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2060
  %27 = icmp sgt i32 %26, -1, !dbg !2061
  br i1 %27, label %28, label %52, !dbg !2062

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2063
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2063
  %31 = icmp slt i32 %26, %30, !dbg !2064
  br i1 %31, label %32, label %52, !dbg !2065

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2066
  %34 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %33, i32 %26, !dbg !2067
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !2068
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2068
  %37 = icmp eq i32 %36, 20, !dbg !2069
  br i1 %37, label %38, label %52, !dbg !2070

38:                                               ; preds = %32
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !2071
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2071
  %41 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2072
  %42 = icmp eq ptr addrspace(271) %40, %41, !dbg !2073
  br i1 %42, label %43, label %52, !dbg !2074

43:                                               ; preds = %38
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2075
  %45 = load i32, ptr %44, align 4, !dbg !2075
  %46 = icmp eq i32 %45, 3, !dbg !2076
  br i1 %46, label %47, label %52, !dbg !2077

47:                                               ; preds = %43
  %48 = load ptr addrspace(271), ptr %0, align 4, !dbg !2078
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 28, !dbg !2079
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2079
  %51 = icmp ne i32 %50, 0, !dbg !2080
  br label %52

52:                                               ; preds = %19, %47, %43, %38, %32, %28, %24
  %53 = phi i1 [ false, %43 ], [ false, %38 ], [ false, %32 ], [ false, %28 ], [ false, %24 ], [ false, %19 ], [ %51, %47 ], !dbg !2041
    #dbg_value(i1 %53, !2021, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  %54 = icmp ugt i32 %1, 1
  br i1 %54, label %229, label %55, !dbg !2081

55:                                               ; preds = %52
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2082
  %57 = load i32, ptr %56, align 4, !dbg !2082
  %58 = icmp eq i32 %57, 3, !dbg !2083
  br i1 %58, label %59, label %79, !dbg !2084

59:                                               ; preds = %55
  %60 = load ptr addrspace(271), ptr %0, align 4, !dbg !2085
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 28, !dbg !2086
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !2086
  %63 = icmp eq i32 %62, 0, !dbg !2087
  br i1 %63, label %85, label %64, !dbg !2088

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i16, ptr addrspace(271) %60, i32 %1, !dbg !2089
  %66 = load i16, ptr addrspace(271) %65, align 2, !dbg !2089
  %67 = icmp slt i16 %66, 0, !dbg !2090
  br i1 %67, label %68, label %85, !dbg !2091

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 48, !dbg !2092
  %70 = getelementptr inbounds nuw i16, ptr addrspace(271) %69, i32 %1, !dbg !2092
  %71 = load i16, ptr addrspace(271) %70, align 2, !dbg !2092
  %72 = icmp sgt i16 %71, -1, !dbg !2093
  br i1 %72, label %73, label %85, !dbg !2094

73:                                               ; preds = %68
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 96, !dbg !2095
  %75 = getelementptr inbounds nuw i16, ptr addrspace(271) %74, i32 %1, !dbg !2095
  %76 = load i16, ptr addrspace(271) %75, align 2, !dbg !2095
  %77 = icmp sgt i16 %76, -1, !dbg !2096
    #dbg_value(i1 %77, !2022, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2041)
  %78 = select i1 %77, i1 true, i1 %12
  br label %85, !dbg !2097

79:                                               ; preds = %16, %55
  %80 = phi i32 [ %57, %55 ], [ %18, %16 ], !dbg !2056
  %81 = phi i1 [ %12, %55 ], [ true, %16 ]
  %82 = phi i1 [ %53, %55 ], [ false, %16 ]
  %83 = add i32 %80, -13, !dbg !2098
  %84 = icmp ult i32 %83, -12, !dbg !2098
  br i1 %84, label %229, label %85, !dbg !2098

85:                                               ; preds = %59, %64, %68, %73, %79
  %86 = phi i1 [ %82, %79 ], [ %53, %73 ], [ %53, %68 ], [ %53, %64 ], [ %53, %59 ]
  %87 = phi i1 [ false, %79 ], [ %77, %73 ], [ false, %68 ], [ false, %64 ], [ false, %59 ]
  %88 = phi i1 [ %81, %79 ], [ %78, %73 ], [ %12, %68 ], [ %12, %64 ], [ %12, %59 ]
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2056
  %90 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 1920) #16, !dbg !2099
    #dbg_value(i32 0, !2011, !DIExpression(), !2041)
    #dbg_value(i32 0, !2010, !DIExpression(), !2041)
    #dbg_value(i32 -1, !2012, !DIExpression(), !2041)
    #dbg_value(i32 0, !2013, !DIExpression(), !2041)
  %91 = load i32, ptr %89, align 4, !dbg !2100
  %92 = icmp sgt i32 %91, 0, !dbg !2101
  br i1 %92, label %93, label %229, !dbg !2102

93:                                               ; preds = %85
  %94 = icmp ne i32 %13, 0
  %95 = select i1 %94, i1 %9, i1 false
  %96 = select i1 %8, ptr @.str.9, ptr @.str.8
  %97 = select i1 %8, ptr @.str.11, ptr @.str.10
  %98 = select i1 %8, ptr addrspace(271) addrspacecast (ptr @.str.7 to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @.str.6 to ptr addrspace(271))
  %99 = select i1 %8, ptr addrspace(271) addrspacecast (ptr @.str.5 to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @.str.4 to ptr addrspace(271))
  %100 = load ptr addrspace(271), ptr %0, align 4, !dbg !2103
  br label %101, !dbg !2102

101:                                              ; preds = %93, %203
  %102 = phi i32 [ %91, %93 ], [ %204, %203 ]
  %103 = phi ptr addrspace(271) [ %100, %93 ], [ %205, %203 ], !dbg !2103
  %104 = phi i32 [ 0, %93 ], [ %208, %203 ]
  %105 = phi i32 [ 0, %93 ], [ %209, %203 ]
  %106 = phi i32 [ -1, %93 ], [ %207, %203 ]
  %107 = phi i32 [ 0, %93 ], [ %206, %203 ]
    #dbg_value(i32 %104, !2010, !DIExpression(), !2041)
    #dbg_value(i32 %105, !2011, !DIExpression(), !2041)
    #dbg_value(i32 %106, !2012, !DIExpression(), !2041)
    #dbg_value(i32 %107, !2013, !DIExpression(), !2041)
  %108 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %103, i32 %105, !dbg !2104
  %109 = getelementptr inbounds nuw i16, ptr addrspace(271) %108, i32 %1, !dbg !2104
  %110 = load i16, ptr addrspace(271) %109, align 2, !dbg !2105
  %111 = sext i16 %110 to i32, !dbg !2106
    #dbg_value(i32 %111, !2023, !DIExpression(), !2107)
  %112 = icmp slt i16 %110, 0, !dbg !2108
  br i1 %112, label %113, label %116, !dbg !2110

113:                                              ; preds = %101
  %114 = icmp eq i32 %105, 0, !dbg !2111
  %115 = select i1 %114, i1 %88, i1 false, !dbg !2114
  br i1 %115, label %203, label %229, !dbg !2114

116:                                              ; preds = %101
  br i1 %8, label %126, label %117, !dbg !2115

117:                                              ; preds = %116
    #dbg_value(i32 %111, !252, !DIExpression(), !2116)
  %118 = icmp samesign ult i16 %110, 26, !dbg !2118
  br i1 %118, label %119, label %123, !dbg !2119

119:                                              ; preds = %117
  %120 = zext nneg i32 %111 to i64, !dbg !2120
  %121 = getelementptr inbounds nuw ptr addrspace(271), ptr @BtlMenu_EnglishLabel.labels, i64 %120, !dbg !2120
  %122 = load ptr addrspace(271), ptr %121, align 4, !dbg !2120
  br label %123, !dbg !2121

123:                                              ; preds = %117, %119
  %124 = phi ptr addrspace(271) [ %122, %119 ], [ null, %117 ], !dbg !2122
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !2123
  br label %126, !dbg !2124

126:                                              ; preds = %116, %123
  %127 = phi ptr [ %125, %123 ], [ null, %116 ], !dbg !2125
  %128 = addrspacecast ptr %127 to ptr addrspace(271), !dbg !2126
    #dbg_value(ptr addrspace(271) %128, !2026, !DIExpression(), !2107)
  %129 = load i32, ptr @gPauseMenuWhich, align 4
  %130 = icmp eq i32 %129, 0
  %131 = select i1 %95, i1 %130, i1 false, !dbg !2127
  br i1 %131, label %132, label %150, !dbg !2127

132:                                              ; preds = %126
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 20, !dbg !2129
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !2129
  %135 = icmp eq i32 %134, 2, !dbg !2132
  br i1 %135, label %163, label %136, !dbg !2133

136:                                              ; preds = %132
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 12, !dbg !2134
  %138 = load ptr addrspace(271), ptr addrspace(271) %137, align 4, !dbg !2134
  %139 = icmp eq ptr addrspace(271) %138, addrspacecast (ptr @PauseMenu_SkillListFunc to ptr addrspace(271)), !dbg !2136
  br i1 %139, label %163, label %140, !dbg !2137

140:                                              ; preds = %136
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4, !dbg !2138
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !2138
  %143 = icmp eq i32 %142, 20, !dbg !2140
  br i1 %143, label %144, label %163, !dbg !2141

144:                                              ; preds = %140
  %145 = call i32 @Port_TagTourObserving() #16, !dbg !2142
  %146 = icmp eq i32 %145, 0, !dbg !2143
  %147 = select i1 %146, ptr %97, ptr %96, !dbg !2144
  %148 = addrspacecast ptr %147 to ptr addrspace(271), !dbg !2145
    #dbg_value(ptr addrspace(271) %148, !2026, !DIExpression(), !2107)
  %149 = load i32, ptr @gPauseMenuWhich, align 4
  br label %150, !dbg !2146

150:                                              ; preds = %144, %126
  %151 = phi i32 [ %129, %126 ], [ %149, %144 ]
  %152 = phi ptr addrspace(271) [ %128, %126 ], [ %148, %144 ], !dbg !2107
    #dbg_value(ptr addrspace(271) %152, !2026, !DIExpression(), !2107)
  %153 = icmp eq ptr addrspace(271) %152, null, !dbg !2147
  %154 = icmp eq i32 %151, 1
  %155 = select i1 %153, i1 %154, i1 false, !dbg !2149
  %156 = select i1 %155, i1 %9, i1 false, !dbg !2149
  br i1 %156, label %157, label %163, !dbg !2149

157:                                              ; preds = %150
  %158 = load ptr addrspace(271), ptr %0, align 4, !dbg !2150
  %159 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %158, i32 %105, !dbg !2151
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 4, !dbg !2152
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !2152
  %162 = icmp eq i32 %161, 23, !dbg !2153
  br i1 %162, label %163, label %183, !dbg !2154

163:                                              ; preds = %136, %140, %132, %157, %150
  %164 = phi ptr addrspace(271) [ %152, %150 ], [ addrspacecast (ptr @.str.12 to ptr addrspace(271)), %157 ], [ %98, %136 ], [ %128, %140 ], [ %99, %132 ], !dbg !2107
    #dbg_value(ptr addrspace(271) %164, !2026, !DIExpression(), !2107)
  %165 = icmp eq ptr addrspace(271) %164, null, !dbg !2155
  br i1 %165, label %183, label %166, !dbg !2156

166:                                              ; preds = %163
    #dbg_value(i32 0, !2027, !DIExpression(), !2157)
  %167 = load i8, ptr addrspace(271) %164, align 1, !dbg !2158
  %168 = icmp eq i8 %167, 0, !dbg !2160
  br i1 %168, label %189, label %169, !dbg !2161

169:                                              ; preds = %166
  %170 = sext i32 %104 to i64
  %171 = getelementptr inbounds [160 x i8], ptr %3, i64 %170
  br label %172, !dbg !2161

172:                                              ; preds = %169, %172
  %173 = phi i64 [ 0, %169 ], [ %175, %172 ]
  %174 = phi i8 [ %167, %169 ], [ %179, %172 ]
    #dbg_value(i64 %173, !2027, !DIExpression(), !2157)
  %175 = add nuw nsw i64 %173, 1, !dbg !2162
  %176 = getelementptr inbounds nuw i8, ptr %171, i64 %173, !dbg !2163
  store i8 %174, ptr %176, align 1, !dbg !2164
    #dbg_value(i64 %175, !2027, !DIExpression(), !2157)
  %177 = trunc nuw nsw i64 %175 to i32, !dbg !2158
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 %177, !dbg !2158
  %179 = load i8, ptr addrspace(271) %178, align 1, !dbg !2158
  %180 = icmp ne i8 %179, 0, !dbg !2165
  %181 = icmp samesign ult i64 %173, 158, !dbg !2162
  %182 = select i1 %180, i1 %181, i1 false, !dbg !2162
  br i1 %182, label %172, label %189, !dbg !2166, !llvm.loop !2167

183:                                              ; preds = %157, %163
  %184 = call ptr @BtlMenu_GetItemText(i32 noundef %111) #17, !dbg !2170
    #dbg_value(ptr %184, !2030, !DIExpression(), !2171)
  %185 = sext i32 %104 to i64, !dbg !2172
  %186 = getelementptr inbounds [160 x i8], ptr %3, i64 %185, !dbg !2172
    #dbg_value(ptr %186, !2033, !DIExpression(), !2171)
  %187 = call i32 @PortA11y_Utf8(ptr noundef nonnull %186, i32 noundef 160, ptr noundef %184) #16, !dbg !2173
  %188 = icmp slt i32 %187, 1, !dbg !2174
  br i1 %188, label %229, label %189, !dbg !2175

189:                                              ; preds = %172, %166, %183
  %190 = load i32, ptr %11, align 4, !dbg !2176
  %191 = icmp eq i32 %190, %105, !dbg !2178
  %192 = select i1 %191, i32 %104, i32 %106, !dbg !2179
    #dbg_value(i32 %192, !2012, !DIExpression(), !2041)
  %193 = load ptr addrspace(271), ptr %0, align 4, !dbg !2180
  %194 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %193, i32 %105, !dbg !2182
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 28, !dbg !2183
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !2183
  %197 = icmp eq i32 %196, 0, !dbg !2184
  %198 = shl nuw i32 1, %104, !dbg !2185
  %199 = select i1 %197, i32 0, i32 %198, !dbg !2185
  %200 = or i32 %199, %107, !dbg !2185
    #dbg_value(i32 %200, !2013, !DIExpression(), !2041)
  %201 = add nsw i32 %104, 1, !dbg !2186
    #dbg_value(i32 %201, !2010, !DIExpression(), !2041)
  %202 = load i32, ptr %89, align 4, !dbg !2100
  br label %203, !dbg !2187

203:                                              ; preds = %113, %189
  %204 = phi i32 [ %202, %189 ], [ %102, %113 ], !dbg !2100
  %205 = phi ptr addrspace(271) [ %193, %189 ], [ %103, %113 ]
  %206 = phi i32 [ %200, %189 ], [ %107, %113 ], !dbg !2041
  %207 = phi i32 [ %192, %189 ], [ %106, %113 ], !dbg !2041
  %208 = phi i32 [ %201, %189 ], [ %104, %113 ], !dbg !2041
    #dbg_value(i32 %208, !2010, !DIExpression(), !2041)
    #dbg_value(i32 %207, !2012, !DIExpression(), !2041)
    #dbg_value(i32 %206, !2013, !DIExpression(), !2041)
  %209 = add nuw nsw i32 %105, 1, !dbg !2188
    #dbg_value(i32 %209, !2011, !DIExpression(), !2041)
  %210 = icmp slt i32 %209, %204, !dbg !2189
  br i1 %210, label %101, label %211, !dbg !2190, !llvm.loop !2191

211:                                              ; preds = %203
  %212 = icmp eq i32 %208, 0, !dbg !2194
  br i1 %212, label %229, label %213, !dbg !2196

213:                                              ; preds = %211
  br i1 %86, label %214, label %220, !dbg !2197

214:                                              ; preds = %213
  %215 = icmp eq i32 %13, 0, !dbg !2198
  br i1 %215, label %227, label %216, !dbg !2199

216:                                              ; preds = %214
  %217 = call i32 @Port_TagTourObserving() #16, !dbg !2200
  %218 = icmp eq i32 %217, 0, !dbg !2201
  %219 = select i1 %218, i32 2, i32 6, !dbg !2202
  br label %227

220:                                              ; preds = %213
  %221 = select i1 %12, i1 true, i1 %87, !dbg !2203
  %222 = select i1 %12, i32 3, i32 4, !dbg !2203
  br i1 %221, label %227, label %223, !dbg !2203

223:                                              ; preds = %220
  %224 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !2204
  %225 = icmp eq i32 %224, 0, !dbg !2205
  %226 = select i1 %225, i32 %10, i32 5, !dbg !2206
  br label %227, !dbg !2207

227:                                              ; preds = %220, %214, %216, %223
  %228 = phi i32 [ %219, %216 ], [ %222, %220 ], [ %226, %223 ], [ 2, %214 ], !dbg !2208
    #dbg_value(i32 %228, !2034, !DIExpression(), !2209)
    #dbg_value(i32 %207, !2036, !DIExpression(), !2209)
    #dbg_value(i32 %206, !2037, !DIExpression(), !2209)
    #dbg_value(i32 %208, !2038, !DIExpression(), !2209)
    #dbg_value(ptr %3, !2039, !DIExpression(), !2209)
  call void @Port_EsenciaPausePublish(ptr noundef nonnull %3, i32 noundef %208, i32 noundef %206, i32 noundef %207, i32 noundef %228) #16, !dbg !2210
  br label %229, !dbg !2211

229:                                              ; preds = %183, %113, %85, %52, %14, %211, %79, %227
  %230 = phi i32 [ 0, %52 ], [ 0, %14 ], [ 1, %227 ], [ 0, %79 ], [ 0, %211 ], [ 0, %85 ], [ 0, %113 ], [ 0, %183 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #18, !dbg !2212
  ret i32 %230, !dbg !2213
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @BtlText_PublishEsencia(i32 noundef range(i32 -1073741568, 1073741824) %0, i32 noundef range(i32 -1073741600, 1073741824) %1, i32 noundef %2) unnamed_addr #0 !dbg !2214 {
  %4 = alloca %struct.EsenciaSkillPage, align 4, !DIAssignID !2276
    #dbg_assign(i1 poison, !2238, !DIExpression(), !2276, ptr %4, !DIExpression(), !2277)
  %5 = alloca ptr addrspace(271), align 4, !DIAssignID !2278
    #dbg_assign(i1 poison, !2267, !DIExpression(), !2278, ptr %5, !DIExpression(), !2279)
  %6 = alloca [160 x i16], align 16, !DIAssignID !2280
    #dbg_assign(i1 poison, !2274, !DIExpression(), !2280, ptr %6, !DIExpression(), !2281)
    #dbg_value(i32 %0, !2218, !DIExpression(), !2277)
    #dbg_value(i32 %1, !2219, !DIExpression(), !2277)
    #dbg_value(i32 %2, !2220, !DIExpression(), !2277)
  %7 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2282
    #dbg_value(ptr addrspace(271) %7, !2221, !DIExpression(), !2277)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !2288
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !2289
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2289
  %11 = getelementptr inbounds %struct.BtlMenuList, ptr addrspace(271) %8, i32 %10, !dbg !2290
    #dbg_value(ptr addrspace(271) %11, !2236, !DIExpression(), !2277)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !2291
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2296
    #dbg_value(ptr addrspace(271) %13, !2237, !DIExpression(), !2277)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #18, !dbg !2297
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(2180) %4, i8 0, i64 2160, i1 false), !dbg !2298, !DIAssignID !2299
    #dbg_assign(i8 0, !2238, !DIExpression(), !2299, ptr %4, !DIExpression(), !2277)
    #dbg_assign(i8 0, !2238, !DIExpression(DW_OP_LLVM_fragment, 17280, 160), !2300, ptr poison, !DIExpression(), !2277)
    #dbg_value(i32 -1, !2264, !DIExpression(), !2277)
    #dbg_value(i32 -1, !2265, !DIExpression(), !2277)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2301
  br i1 %14, label %205, label %15, !dbg !2303

15:                                               ; preds = %3
  %16 = load i32, ptr addrspace(271) %11, align 4, !dbg !2304
  %17 = icmp slt i32 %16, 1, !dbg !2305
  br i1 %17, label %205, label %18, !dbg !2306

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !2307
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2307
  %21 = icmp ugt i32 %20, 9, !dbg !2308
  br i1 %21, label %205, label %22, !dbg !2309

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 2144, !dbg !2310
  store i32 %0, ptr %23, align 4, !dbg !2311, !DIAssignID !2312
    #dbg_assign(i32 %0, !2238, !DIExpression(DW_OP_LLVM_fragment, 17152, 32), !2312, ptr %23, !DIExpression(), !2277)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 2148, !dbg !2313
  store i32 %1, ptr %24, align 4, !dbg !2314, !DIAssignID !2315
    #dbg_assign(i32 %1, !2238, !DIExpression(DW_OP_LLVM_fragment, 17184, 32), !2315, ptr %24, !DIExpression(), !2277)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 2152, !dbg !2316
  store i32 %2, ptr %25, align 4, !dbg !2317, !DIAssignID !2318
    #dbg_assign(i32 %2, !2238, !DIExpression(DW_OP_LLVM_fragment, 17216, 32), !2318, ptr %25, !DIExpression(), !2277)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 2164, !dbg !2319
  store i32 %20, ptr %26, align 4, !dbg !2320, !DIAssignID !2321
    #dbg_assign(i32 %20, !2238, !DIExpression(DW_OP_LLVM_fragment, 17312, 32), !2321, ptr %26, !DIExpression(), !2277)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 2168, !dbg !2322
  store i32 %16, ptr %27, align 4, !dbg !2323, !DIAssignID !2324
    #dbg_assign(i32 %16, !2238, !DIExpression(DW_OP_LLVM_fragment, 17344, 32), !2324, ptr %27, !DIExpression(), !2277)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !2325
  %29 = getelementptr inbounds nuw i32, ptr addrspace(271) %28, i32 %20, !dbg !2326
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2327
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 2172, !dbg !2328
  store i32 %30, ptr %31, align 4, !dbg !2329, !DIAssignID !2330
    #dbg_assign(i32 %30, !2238, !DIExpression(DW_OP_LLVM_fragment, 17376, 32), !2330, ptr %31, !DIExpression(), !2277)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !2331
  %33 = getelementptr inbounds nuw i32, ptr addrspace(271) %32, i32 %20, !dbg !2332
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2333
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 2176, !dbg !2334
  store i32 %34, ptr %35, align 4, !dbg !2335, !DIAssignID !2336
    #dbg_assign(i32 %34, !2238, !DIExpression(DW_OP_LLVM_fragment, 17408, 32), !2336, ptr %35, !DIExpression(), !2277)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 88, !dbg !2337
  %37 = getelementptr inbounds nuw i32, ptr addrspace(271) %36, i32 %20, !dbg !2338
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2338
  %39 = sub nsw i32 %38, %30, !dbg !2339
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 2160, !dbg !2340
  store i32 %39, ptr %40, align 4, !dbg !2341, !DIAssignID !2342
    #dbg_assign(i32 %39, !2238, !DIExpression(DW_OP_LLVM_fragment, 17280, 32), !2342, ptr %40, !DIExpression(), !2277)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2, !dbg !2343
    #dbg_value(ptr addrspace(271) %41, !2266, !DIExpression(), !2277)
    #dbg_value(i32 -1, !2264, !DIExpression(), !2277)
    #dbg_value(i32 -1, !2265, !DIExpression(), !2277)
  %42 = load i16, ptr addrspace(271) %41, align 2, !dbg !2344
  %43 = icmp eq i16 %42, 0, !dbg !2345
  br i1 %43, label %201, label %44, !dbg !2346

44:                                               ; preds = %22
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 2080
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 1280
  %47 = getelementptr inbounds nuw i8, ptr %4, i64 2156
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 2084
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 2088
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 2116
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 160
  br label %52, !dbg !2346

52:                                               ; preds = %44, %193
  %53 = phi i32 [ -1, %44 ], [ %195, %193 ]
  %54 = phi ptr addrspace(271) [ %41, %44 ], [ %198, %193 ]
  %55 = phi i32 [ -1, %44 ], [ %194, %193 ]
    #dbg_value(i32 %53, !2264, !DIExpression(), !2277)
    #dbg_value(ptr addrspace(271) %54, !2266, !DIExpression(), !2277)
    #dbg_value(i32 %55, !2265, !DIExpression(), !2277)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #18, !dbg !2347
  store ptr addrspace(271) %54, ptr %5, align 4, !dbg !2348, !DIAssignID !2349
    #dbg_assign(ptr addrspace(271) %54, !2267, !DIExpression(), !2349, ptr %5, !DIExpression(), !2279)
  %56 = load i32, ptr addrspace(271) %9, align 4, !dbg !2350
  %57 = call i32 @BtlText_CheckLineMask(ptr noundef nonnull %5, i32 noundef %56) #16, !dbg !2352
  %58 = icmp eq i32 %57, 0, !dbg !2353
  br i1 %58, label %193, label %59, !dbg !2354

59:                                               ; preds = %52
  %60 = call i32 @BtlText_CheckUnlock(ptr noundef nonnull %5) #16, !dbg !2355
    #dbg_value(i32 %60, !2270, !DIExpression(), !2279)
  %61 = load ptr addrspace(271), ptr %5, align 4, !dbg !2356
  %62 = load i16, ptr addrspace(271) %61, align 2, !dbg !2358
  switch i16 %62, label %73 [
    i16 64, label %192
    i16 36, label %63
  ], !dbg !2359

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 2, !dbg !2360
  %65 = load i16, ptr addrspace(271) %64, align 2, !dbg !2360
  %66 = zext i16 %65 to i32, !dbg !2360
  %67 = add nsw i32 %66, -48, !dbg !2363
    #dbg_value(i32 %67, !2264, !DIExpression(), !2277)
    #dbg_value(i32 -1, !2265, !DIExpression(), !2277)
  %68 = load i32, ptr %26, align 4, !dbg !2364
  %69 = icmp eq i32 %67, %68, !dbg !2366
  br i1 %69, label %70, label %193, !dbg !2367

70:                                               ; preds = %63
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !2368
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2369
  call fastcc void @BtlText_EsenciaLine(ptr noundef %4, ptr noundef %72) #17, !dbg !2370
  br label %193, !dbg !2370

73:                                               ; preds = %59
  %74 = load i32, ptr %26, align 4, !dbg !2371
  %75 = icmp eq i32 %53, %74, !dbg !2373
  br i1 %75, label %76, label %193, !dbg !2374

76:                                               ; preds = %73
  switch i16 %62, label %138 [
    i16 35, label %77
    i16 37, label %77
  ], !dbg !2375

77:                                               ; preds = %76, %76
  %78 = load i32, ptr addrspace(271) %19, align 4, !dbg !2376
  %79 = getelementptr inbounds i32, ptr addrspace(271) %36, i32 %78, !dbg !2377
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !2377
  %81 = icmp eq i32 %55, %80, !dbg !2378
  %82 = load i32, ptr %45, align 4
  %83 = icmp slt i32 %82, 5
  %84 = select i1 %81, i1 %83, i1 false, !dbg !2379
  br i1 %84, label %85, label %193, !dbg !2379

85:                                               ; preds = %77
  %86 = icmp eq i16 %62, 35, !dbg !2380
  %87 = select i1 %86, i32 1, i32 2, !dbg !2381
  %88 = getelementptr inbounds nuw i16, ptr addrspace(271) %61, i32 %87, !dbg !2382
    #dbg_value(ptr addrspace(271) %88, !2271, !DIExpression(), !2281)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #18, !dbg !2383
    #dbg_value(i32 0, !2275, !DIExpression(), !2281)
  br label %89, !dbg !2384

89:                                               ; preds = %114, %85
  %90 = phi i64 [ 0, %85 ], [ %115, %114 ], !dbg !2281
    #dbg_value(i64 %90, !2275, !DIExpression(), !2281)
  %91 = trunc nuw nsw i64 %90 to i32, !dbg !2385
  %92 = getelementptr inbounds nuw i16, ptr addrspace(271) %88, i32 %91, !dbg !2385
  %93 = load i16, ptr addrspace(271) %92, align 2, !dbg !2385
  switch i16 %93, label %94 [
    i16 0, label %117
    i16 10, label %117
    i16 13, label %117
  ], !dbg !2386

94:                                               ; preds = %89
  %95 = or disjoint i64 %90, 1, !dbg !2387
  %96 = getelementptr inbounds nuw i16, ptr %6, i64 %90, !dbg !2388
  store i16 %93, ptr %96, align 8, !dbg !2390
    #dbg_value(i64 %95, !2275, !DIExpression(), !2281)
  %97 = trunc nuw nsw i64 %95 to i32, !dbg !2385
  %98 = getelementptr inbounds nuw i16, ptr addrspace(271) %88, i32 %97, !dbg !2385
  %99 = load i16, ptr addrspace(271) %98, align 2, !dbg !2385
  switch i16 %99, label %100 [
    i16 0, label %117
    i16 10, label %117
    i16 13, label %117
  ], !dbg !2391

100:                                              ; preds = %94
  %101 = or disjoint i64 %90, 2, !dbg !2387
  %102 = getelementptr inbounds nuw i16, ptr %6, i64 %95, !dbg !2388
  store i16 %99, ptr %102, align 2, !dbg !2392
    #dbg_value(i64 %101, !2275, !DIExpression(), !2281)
  %103 = trunc nuw nsw i64 %101 to i32, !dbg !2385
  %104 = getelementptr inbounds nuw i16, ptr addrspace(271) %88, i32 %103, !dbg !2385
  %105 = load i16, ptr addrspace(271) %104, align 2, !dbg !2385
  switch i16 %105, label %106 [
    i16 0, label %117
    i16 10, label %117
    i16 13, label %117
  ], !dbg !2393

106:                                              ; preds = %100
  %107 = or disjoint i64 %90, 3, !dbg !2387
  %108 = getelementptr inbounds nuw i16, ptr %6, i64 %101, !dbg !2388
  store i16 %105, ptr %108, align 4, !dbg !2394
    #dbg_value(i64 %107, !2275, !DIExpression(), !2281)
  %109 = trunc nuw nsw i64 %107 to i32, !dbg !2385
  %110 = getelementptr inbounds nuw i16, ptr addrspace(271) %88, i32 %109, !dbg !2385
  %111 = load i16, ptr addrspace(271) %110, align 2, !dbg !2385
  switch i16 %111, label %112 [
    i16 0, label %117
    i16 10, label %117
    i16 13, label %117
  ], !dbg !2395

112:                                              ; preds = %106
  %113 = icmp eq i64 %90, 156, !dbg !2396
  br i1 %113, label %117, label %114, !dbg !2397

114:                                              ; preds = %112
  %115 = add nuw nsw i64 %90, 4, !dbg !2387
  %116 = getelementptr inbounds nuw i16, ptr %6, i64 %107, !dbg !2388
  store i16 %111, ptr %116, align 2, !dbg !2398
    #dbg_value(i64 %115, !2275, !DIExpression(), !2281)
  br label %89, !dbg !2384, !llvm.loop !2399

117:                                              ; preds = %112, %106, %106, %106, %100, %100, %100, %94, %94, %94, %89, %89, %89
  %118 = phi i64 [ %90, %89 ], [ %90, %89 ], [ %90, %89 ], [ %107, %112 ], [ %95, %94 ], [ %95, %94 ], [ %95, %94 ], [ %107, %106 ], [ %101, %100 ], [ %101, %100 ], [ %101, %100 ], [ %107, %106 ], [ %107, %106 ], !dbg !2281
  %119 = getelementptr inbounds nuw i16, ptr %6, i64 %118, !dbg !2401
  store i16 0, ptr %119, align 2, !dbg !2402
  %120 = load i16, ptr addrspace(271) %61, align 2, !dbg !2403
  %121 = icmp eq i16 %120, 37, !dbg !2405
  %122 = sext i32 %82 to i64, !dbg !2406
  %123 = getelementptr inbounds [160 x i8], ptr %46, i64 %122, !dbg !2406
  br i1 %121, label %124, label %125, !dbg !2407

124:                                              ; preds = %117
  call fastcc void @BtlText_EsenciaLine(ptr noundef %123, ptr noundef nonnull %6) #17, !dbg !2408
  br label %127, !dbg !2408

125:                                              ; preds = %117
  %126 = call i32 @PortA11y_Utf8(ptr noundef nonnull %123, i32 noundef 160, ptr noundef nonnull %6) #16, !dbg !2409
  br label %127

127:                                              ; preds = %125, %124
  %128 = load i32, ptr %45, align 4, !dbg !2410
  %129 = sext i32 %128 to i64, !dbg !2412
  %130 = getelementptr inbounds [160 x i8], ptr %46, i64 %129, !dbg !2412
  %131 = load i8, ptr %130, align 4, !dbg !2412
  %132 = icmp eq i8 %131, 0, !dbg !2413
  br i1 %132, label %135, label %133, !dbg !2414

133:                                              ; preds = %127
  %134 = add nsw i32 %128, 1, !dbg !2415
  store i32 %134, ptr %45, align 4, !dbg !2416, !DIAssignID !2417
    #dbg_assign(i32 %134, !2238, !DIExpression(DW_OP_LLVM_fragment, 16640, 32), !2417, ptr %45, !DIExpression(), !2277)
  br label %135, !dbg !2418

135:                                              ; preds = %133, %127
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #18, !dbg !2419
  %136 = load ptr addrspace(271), ptr %5, align 4, !dbg !2420
  %137 = load i16, ptr addrspace(271) %136, align 2, !dbg !2422
  br label %138, !dbg !2423

138:                                              ; preds = %76, %135
  %139 = phi i16 [ %62, %76 ], [ %137, %135 ], !dbg !2422
  %140 = phi ptr addrspace(271) [ %61, %76 ], [ %136, %135 ], !dbg !2420
  %141 = icmp eq i16 %139, 42, !dbg !2424
  br i1 %141, label %142, label %193, !dbg !2425

142:                                              ; preds = %138
  %143 = add nsw i32 %55, 1, !dbg !2426
    #dbg_value(i32 %143, !2265, !DIExpression(), !2277)
  %144 = load i32, ptr %31, align 4, !dbg !2427
  %145 = icmp slt i32 %143, %144, !dbg !2429
  %146 = load i32, ptr %47, align 4
  %147 = icmp sgt i32 %146, 6
  %148 = select i1 %145, i1 true, i1 %147, !dbg !2430
  br i1 %148, label %193, label %149, !dbg !2430

149:                                              ; preds = %142
  %150 = icmp eq i32 %60, 0, !dbg !2431
  br i1 %150, label %151, label %155, !dbg !2433

151:                                              ; preds = %149
  %152 = shl nuw nsw i32 1, %146, !dbg !2434
  %153 = load i32, ptr %48, align 4, !dbg !2435
  %154 = or i32 %153, %152, !dbg !2436
  store i32 %154, ptr %48, align 4, !dbg !2437, !DIAssignID !2438
    #dbg_assign(i32 %154, !2238, !DIExpression(DW_OP_LLVM_fragment, 16672, 32), !2438, ptr %48, !DIExpression(), !2277)
  br label %155, !dbg !2439

155:                                              ; preds = %151, %149
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 2, !dbg !2440
  %157 = load i16, ptr addrspace(271) %156, align 2, !dbg !2440
  %158 = icmp ugt i16 %157, 48, !dbg !2441
  br i1 %158, label %168, label %159, !dbg !2442

159:                                              ; preds = %155
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 4, !dbg !2443
  %161 = load i16, ptr addrspace(271) %160, align 2, !dbg !2443
  %162 = icmp ugt i16 %161, 48, !dbg !2444
  br i1 %162, label %168, label %163, !dbg !2445

163:                                              ; preds = %159
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 6, !dbg !2446
  %165 = load i16, ptr addrspace(271) %164, align 2, !dbg !2446
  %166 = icmp ugt i16 %165, 48, !dbg !2447
  %167 = zext i1 %166 to i32, !dbg !2446
  br label %168, !dbg !2443

168:                                              ; preds = %163, %159, %155
  %169 = phi i32 [ 3, %155 ], [ %167, %163 ], [ 2, %159 ], !dbg !2448
  %170 = sext i32 %146 to i64, !dbg !2449
  %171 = getelementptr inbounds i32, ptr %49, i64 %170, !dbg !2449
  store i32 %169, ptr %171, align 4, !dbg !2450
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 6, !dbg !2451
  %173 = load i16, ptr addrspace(271) %172, align 2, !dbg !2451
  %174 = icmp ugt i16 %173, 48, !dbg !2452
  br i1 %174, label %178, label %175, !dbg !2453

175:                                              ; preds = %168
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 4, !dbg !2454
  %177 = load i16, ptr addrspace(271) %176, align 2, !dbg !2454
  br label %178, !dbg !2451

178:                                              ; preds = %168, %175
  %179 = phi i16 [ %177, %175 ], [ %173, %168 ]
  %180 = zext i16 %179 to i32, !dbg !2455
  %181 = add nsw i32 %180, -48, !dbg !2456
  %182 = load i32, ptr %47, align 4, !dbg !2457
  %183 = sext i32 %182 to i64, !dbg !2458
  %184 = getelementptr inbounds i32, ptr %50, i64 %183, !dbg !2458
  store i32 %181, ptr %184, align 4, !dbg !2459
  %185 = load i32, ptr %47, align 4, !dbg !2460
  %186 = sext i32 %185 to i64, !dbg !2461
  %187 = getelementptr inbounds [160 x i8], ptr %51, i64 %186, !dbg !2461
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 8, !dbg !2462
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !2463
  call fastcc void @BtlText_EsenciaLine(ptr noundef %187, ptr noundef %189) #17, !dbg !2464
  %190 = load i32, ptr %47, align 4, !dbg !2465
  %191 = add nsw i32 %190, 1, !dbg !2466
  store i32 %191, ptr %47, align 4, !dbg !2467, !DIAssignID !2468
    #dbg_assign(i32 %191, !2238, !DIExpression(DW_OP_LLVM_fragment, 17248, 32), !2468, ptr %47, !DIExpression(), !2277)
  br label %193, !dbg !2469

192:                                              ; preds = %59
    #dbg_value(i32 poison, !2264, !DIExpression(), !2277)
    #dbg_value(i32 poison, !2265, !DIExpression(), !2277)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #18, !dbg !2469
  br label %201

193:                                              ; preds = %77, %52, %63, %73, %138, %178, %70, %142
  %194 = phi i32 [ %143, %142 ], [ -1, %70 ], [ %143, %178 ], [ %55, %138 ], [ %55, %73 ], [ -1, %63 ], [ %55, %52 ], [ %55, %77 ]
  %195 = phi i32 [ %53, %142 ], [ %67, %70 ], [ %53, %178 ], [ %53, %138 ], [ %53, %73 ], [ %67, %63 ], [ %53, %52 ], [ %53, %77 ]
    #dbg_value(i32 %195, !2264, !DIExpression(), !2277)
    #dbg_value(i32 %194, !2265, !DIExpression(), !2277)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #18, !dbg !2469
  %196 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !2470
  %197 = call ptr @BtlText_NextLine(ptr noundef %196) #16, !dbg !2471
  %198 = addrspacecast ptr %197 to ptr addrspace(271), !dbg !2472
    #dbg_value(ptr addrspace(271) %198, !2266, !DIExpression(), !2277)
  %199 = load i16, ptr addrspace(271) %198, align 2, !dbg !2344
  %200 = icmp eq i16 %199, 0, !dbg !2473
  br i1 %200, label %201, label %52, !dbg !2474, !llvm.loop !2475

201:                                              ; preds = %193, %22, %192
  %202 = load i8, ptr %4, align 4, !dbg !2478
  %203 = icmp eq i8 %202, 0, !dbg !2480
  br i1 %203, label %205, label %204, !dbg !2481

204:                                              ; preds = %201
  call void @Port_EsenciaSkillPublish(ptr noundef nonnull %4) #16, !dbg !2482
  br label %205, !dbg !2483

205:                                              ; preds = %201, %3, %15, %18, %204
  %206 = phi i32 [ 0, %3 ], [ 1, %204 ], [ 0, %18 ], [ 0, %15 ], [ 0, %201 ], !dbg !2277
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #18, !dbg !2484
  ret i32 %206, !dbg !2485
}

; Function Attrs: noimplicitfloat
declare !dbg !2486 dso_local void @BtlText_DrawList(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2487 dso_local void @BtlText_DrawScrollBar(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2490 dso_local void @BtlText_DrawControls(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2491 dso_local i32 @Port_StoryActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2494 dso_local ptr @PauseMenu_GetMenu(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2497 dso_local void @Font_PushStyle() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2498 dso_local void @Font_PushCursor() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2499 dso_local void @Font_SetHome(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2502 dso_local void @Font_SetScale(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2505 dso_local void @Font_SetSpacing(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2506 dso_local void @Font_SetAlign(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2509 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2510 dso_local void @Font_SetShadowColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2513 dso_local void @Font_SetShadowOffset(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2514 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2515 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2518 dso_local void @Font_PrintAsciiAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2521 dso_local void @Font_PopCursor() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2522 dso_local void @Font_Print(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2525 dso_local void @Font_NewLine() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2526 dso_local void @Font_PopStyle() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2527 dso_local void @FontIcon_ResetAnim() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_CallItem(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2528 {
  %4 = alloca %struct.BtlMenuEvent, align 4, !DIAssignID !2538
    #dbg_assign(i1 poison, !2536, !DIExpression(), !2538, ptr %4, !DIExpression(), !2539)
    #dbg_value(ptr %0, !2532, !DIExpression(), !2539)
    #dbg_value(i32 %1, !2533, !DIExpression(), !2539)
    #dbg_value(i32 %2, !2534, !DIExpression(), !2539)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !2540
  %6 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %5, i32 %1, !dbg !2541
    #dbg_value(ptr addrspace(271) %6, !2535, !DIExpression(), !2539)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #18, !dbg !2542
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !2543
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2543
  %9 = icmp eq i32 %8, 0, !dbg !2545
  br i1 %9, label %38, label %10, !dbg !2546

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !2547
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2547
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2548
  br i1 %13, label %38, label %14, !dbg !2549

14:                                               ; preds = %10
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2550
  store ptr addrspace(271) %15, ptr %4, align 4, !dbg !2552, !DIAssignID !2553
    #dbg_assign(ptr addrspace(271) %15, !2536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2553, ptr %4, !DIExpression(), !2539)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2554
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2555
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2556
  store i32 %17, ptr %18, align 4, !dbg !2557, !DIAssignID !2558
    #dbg_assign(i32 %17, !2536, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2558, ptr %18, !DIExpression(), !2539)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2559
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2560
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2561
  store i32 %20, ptr %21, align 4, !dbg !2562, !DIAssignID !2563
    #dbg_assign(i32 %20, !2536, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2563, ptr %21, !DIExpression(), !2539)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !2564
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2564
  %24 = icmp eq i32 %23, 0, !dbg !2565
  %25 = zext i1 %24 to i32, !dbg !2566
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2567
  store i32 %25, ptr %26, align 4, !dbg !2568, !DIAssignID !2569
    #dbg_assign(i32 %25, !2536, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2569, ptr %26, !DIExpression(), !2539)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !2570
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2571
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2572
  store i32 %28, ptr %29, align 4, !dbg !2573, !DIAssignID !2574
    #dbg_assign(i32 %28, !2536, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2574, ptr %29, !DIExpression(), !2539)
  %p32fix.1 = addrspacecast ptr addrspace(271) %12 to ptr
  %30 = call i32 %p32fix.1(ptr noundef nonnull %4) #16, !dbg !2575
    #dbg_value(i32 %30, !2537, !DIExpression(), !2539)
  %31 = icmp eq i32 %30, 0, !dbg !2576
  br i1 %31, label %33, label %32, !dbg !2578

32:                                               ; preds = %14
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !2579
  br label %33, !dbg !2581

33:                                               ; preds = %32, %14
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !2582
  store i32 1, ptr addrspace(271) %22, align 4, !dbg !2583
  %34 = icmp eq i32 %2, 0, !dbg !2584
  br i1 %34, label %38, label %35, !dbg !2586

35:                                               ; preds = %33
  %36 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2587
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !2589
  store i32 %30, ptr addrspace(271) %37, align 4, !dbg !2590
  br label %38, !dbg !2591

38:                                               ; preds = %33, %35, %10, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #18, !dbg !2592
  ret void, !dbg !2593
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_FixCursor(ptr noundef captures(none) %0) local_unnamed_addr #10 !dbg !2594 {
    #dbg_value(ptr %0, !2598, !DIExpression(), !2604)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2605
  %3 = load i32, ptr %2, align 4, !dbg !2606
    #dbg_value(i32 %3, !2599, !DIExpression(), !2604)
    #dbg_value(ptr %0, !718, !DIExpression(), !2607)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !2609
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2610
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2610
  %7 = add i32 %6, -3, !dbg !2611
  %8 = icmp ult i32 %7, 2, !dbg !2611
  br i1 %8, label %29, label %9, !dbg !2611

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %11 = load i32, ptr %10, align 4
  %12 = add nsw i32 %11, -1
  br label %13, !dbg !2612

13:                                               ; preds = %9, %26
  %14 = phi i32 [ %3, %9 ], [ %27, %26 ], !dbg !2612
    #dbg_value(i32 %14, !2600, !DIExpression(), !2614)
  %15 = icmp slt i32 %14, 0, !dbg !2615
  br i1 %15, label %18, label %16, !dbg !2617

16:                                               ; preds = %13
    #dbg_value(i32 %14, !2600, !DIExpression(), !2614)
  %17 = icmp slt i32 %14, %11, !dbg !2618
  br i1 %17, label %20, label %18, !dbg !2620

18:                                               ; preds = %16, %13
  %19 = phi i32 [ %12, %13 ], [ 0, %16 ]
  store i32 %19, ptr %2, align 4, !dbg !2621
  br label %20, !dbg !2622

20:                                               ; preds = %18, %16
  %21 = phi i32 [ %14, %16 ], [ %19, %18 ], !dbg !2621
    #dbg_value(i32 %21, !2600, !DIExpression(), !2614)
  %22 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %4, i32 %21, !dbg !2622
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 28, !dbg !2624
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2624
  %25 = icmp eq i32 %24, 0, !dbg !2625
  br i1 %25, label %29, label %26, !dbg !2626

26:                                               ; preds = %20
  %27 = add nsw i32 %21, 1, !dbg !2627
    #dbg_value(i32 %27, !2603, !DIExpression(), !2614)
  store i32 %27, ptr %2, align 4, !dbg !2628
  %28 = icmp eq i32 %27, %3, !dbg !2629
  br i1 %28, label %29, label %13, !dbg !2630, !llvm.loop !2631

29:                                               ; preds = %26, %20, %1
  ret void, !dbg !2634
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetActive() local_unnamed_addr #11 !dbg !2635 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2636
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !2637
  store i32 1, ptr addrspace(271) %2, align 4, !dbg !2638
  ret void, !dbg !2639
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_ClearActive() local_unnamed_addr #11 !dbg !2640 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2641
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !2642
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !2643
  ret void, !dbg !2644
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_Init() local_unnamed_addr #0 !dbg !2645 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 288, i32 noundef 32, i32 noundef 0, i32 noundef 2) #16, !dbg !2648
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2649
  store ptr addrspace(271) %2, ptr @gBtlMenu, align 4, !dbg !2650
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 288) #16, !dbg !2651
  %4 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2652
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2654
  store i32 1, ptr addrspace(271) %5, align 4, !dbg !2655
  %6 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2656
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !2657
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2658
    #dbg_value(ptr addrspace(271) %8, !2647, !DIExpression(), !2659)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !2660
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2660
  %11 = lshr i32 %10, 2, !dbg !2661
  %12 = getelementptr inbounds nuw i32, ptr addrspace(271) %8, i32 %11, !dbg !2662
  %13 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2663
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !2664
  %14 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2665
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2666
  %16 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2667
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2668
  tail call void @Res_RelocateOffsets(ptr noundef %15, ptr noundef %17, ptr noundef %17) #16, !dbg !2669
  ret void, !dbg !2670
}

; Function Attrs: noimplicitfloat
declare !dbg !2671 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2676 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2679 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_Term() local_unnamed_addr #0 !dbg !2683 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2684
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2684
  tail call void @Heap_Free(ptr noundef %2) #16, !dbg !2685
  store ptr addrspace(271) null, ptr @gBtlMenu, align 4, !dbg !2686
  ret void, !dbg !2687
}

; Function Attrs: noimplicitfloat
declare !dbg !2688 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_DrawAll() local_unnamed_addr #0 !dbg !2691 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !2695
    #dbg_assign(i1 poison, !2693, !DIExpression(), !2695, ptr %1, !DIExpression(), !2696)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #18, !dbg !2697
  %2 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2698
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !2700
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2700
  %5 = icmp eq i32 %4, 0, !dbg !2701
  br i1 %5, label %43, label %6, !dbg !2702

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !2703
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2703
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2704
  br i1 %9, label %43, label %10, !dbg !2705

10:                                               ; preds = %6
  %11 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #16, !dbg !2706
  %12 = icmp eq ptr %11, null, !dbg !2708
  br i1 %12, label %22, label %13, !dbg !2709

13:                                               ; preds = %10
  %14 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2710
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !2711
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2711
  %17 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !2712
  %18 = tail call ptr @PauseMenu_GetMenu(i32 noundef %17) #16, !dbg !2713
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !2713
  %20 = icmp eq ptr addrspace(271) %16, %19, !dbg !2714
  %21 = zext i1 %20 to i32, !dbg !2715
  br label %22

22:                                               ; preds = %13, %10
  %23 = phi i32 [ 0, %10 ], [ %21, %13 ], !dbg !2716
  store i32 %23, ptr @sEsenciaPauseSkin, align 4, !dbg !2717
  %24 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2718
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !2720
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2718
  tail call void @TexFile_UploadAll(ptr noundef %26, i32 noundef 10816, i32 noundef 10752) #16, !dbg !2721
  %27 = tail call i32 @Font_GetCmdCount() #16, !dbg !2722
    #dbg_value(i32 %27, !2694, !DIExpression(), !2696)
    #dbg_value(ptr %1, !327, !DIExpression(), !2723)
  %28 = tail call ptr @Dma_BeginDirect() #16, !dbg !2725
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !2726
  store ptr addrspace(271) %29, ptr %1, align 4, !dbg !2727, !DIAssignID !2728
    #dbg_assign(ptr addrspace(271) %29, !2693, !DIExpression(), !2728, ptr %1, !DIExpression(), !2696)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %1) #16, !dbg !2729
  %30 = load ptr addrspace(271), ptr %1, align 4, !dbg !2730
  store i64 1152921504606879746, ptr addrspace(271) %30, align 8, !dbg !2731
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !2732
  store i64 14, ptr addrspace(271) %31, align 8, !dbg !2733
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2734
    #dbg_assign(ptr addrspace(271) %32, !2693, !DIExpression(), !2735, ptr %1, !DIExpression(), !2696)
  store i64 0, ptr addrspace(271) %32, align 8, !dbg !2736
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2737
  store i64 71, ptr addrspace(271) %33, align 8, !dbg !2738
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !2739
    #dbg_assign(ptr addrspace(271) %34, !2693, !DIExpression(), !2740, ptr %1, !DIExpression(), !2696)
  store i64 5117051104, ptr addrspace(271) %34, align 8, !dbg !2741
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 40, !dbg !2742
  store i64 78, ptr addrspace(271) %35, align 8, !dbg !2743
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 48, !dbg !2744
  store ptr addrspace(271) %36, ptr %1, align 4, !dbg !2745, !DIAssignID !2746
    #dbg_assign(ptr addrspace(271) %36, !2693, !DIExpression(), !2746, ptr %1, !DIExpression(), !2696)
  %37 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2747
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 20, !dbg !2748
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2748
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2747
  call void @BtlMenu_Draw(ptr noundef nonnull %1, ptr noundef %40) #17, !dbg !2749
    #dbg_value(ptr %1, !363, !DIExpression(), !2750)
  %41 = load ptr addrspace(271), ptr %1, align 4, !dbg !2752
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2752
  call void @Dma_EndDirect(ptr noundef %42) #16, !dbg !2753
  call void @Font_Flush(i32 noundef %27) #16, !dbg !2754
  store i32 0, ptr @sEsenciaPauseSkin, align 4, !dbg !2755
  br label %43, !dbg !2756

43:                                               ; preds = %22, %6, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #18, !dbg !2757
  ret void, !dbg !2758
}

; Function Attrs: noimplicitfloat
declare !dbg !2759 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2762 dso_local i32 @Font_GetCmdCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2763 dso_local void @Font_Flush(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetWork() local_unnamed_addr #12 !dbg !2283 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2764
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2765
  ret ptr %2, !dbg !2766
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetTop(ptr noundef %0) local_unnamed_addr #11 !dbg !2767 {
    #dbg_value(ptr %0, !2769, !DIExpression(), !2770)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2771
  %3 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2772
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !2773
  store ptr addrspace(271) %2, ptr addrspace(271) %4, align 4, !dbg !2774
  ret void, !dbg !2775
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMenu_Update(i32 noundef %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2776 {
  %5 = alloca %struct.BtlMenuEvent, align 4, !DIAssignID !2805
  %6 = alloca %struct.BtlMenuEvent, align 4, !DIAssignID !2806
    #dbg_value(i32 %0, !2780, !DIExpression(), !2807)
    #dbg_value(ptr %1, !2781, !DIExpression(), !2807)
    #dbg_value(ptr %2, !2782, !DIExpression(), !2807)
    #dbg_value(i32 %3, !2783, !DIExpression(), !2807)
  %7 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2808
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !2809
  store i32 1, ptr addrspace(271) %8, align 4, !dbg !2810
  %9 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2811
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2812
  store i32 %3, ptr addrspace(271) %10, align 4, !dbg !2813
  %11 = tail call i32 @Battle_GetMode() #16, !dbg !2814
  %12 = icmp eq i32 %11, 5, !dbg !2816
  br i1 %12, label %15, label %13, !dbg !2817

13:                                               ; preds = %4
  %14 = tail call i32 @Pad_GetLastStatus(i32 noundef %3) #16, !dbg !2818
  br label %15

15:                                               ; preds = %4, %13
  %16 = phi i32 [ %14, %13 ], [ 0, %4 ]
  %17 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2820
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !2820
  store i32 %16, ptr addrspace(271) %18, align 4, !dbg !2820
  %19 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2821
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !2822
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2822
  tail call void @FontIcon_SetPadType(i32 noundef %21) #16, !dbg !2823
  tail call void @BtlText_CountEntries() #16, !dbg !2824
  %22 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2825
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !2826
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !2827
    #dbg_value(ptr %2, !2598, !DIExpression(), !2828)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2830
  %25 = load i32, ptr %24, align 4, !dbg !2831
    #dbg_value(i32 %25, !2599, !DIExpression(), !2828)
    #dbg_value(ptr %2, !718, !DIExpression(), !2832)
  %26 = load ptr addrspace(271), ptr %2, align 4, !dbg !2834
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 20, !dbg !2835
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2835
  %29 = add i32 %28, -3, !dbg !2836
  %30 = icmp ult i32 %29, 2, !dbg !2836
  br i1 %30, label %51, label %31, !dbg !2836

31:                                               ; preds = %15
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %33 = load i32, ptr %32, align 4
  %34 = add nsw i32 %33, -1
  br label %35, !dbg !2837

35:                                               ; preds = %48, %31
  %36 = phi i32 [ %25, %31 ], [ %49, %48 ], !dbg !2837
    #dbg_value(i32 %36, !2600, !DIExpression(), !2838)
  %37 = icmp slt i32 %36, 0, !dbg !2839
  br i1 %37, label %40, label %38, !dbg !2840

38:                                               ; preds = %35
    #dbg_value(i32 %36, !2600, !DIExpression(), !2838)
  %39 = icmp slt i32 %36, %33, !dbg !2841
  br i1 %39, label %42, label %40, !dbg !2842

40:                                               ; preds = %38, %35
  %41 = phi i32 [ %34, %35 ], [ 0, %38 ]
  store i32 %41, ptr %24, align 4, !dbg !2843
  br label %42, !dbg !2844

42:                                               ; preds = %40, %38
  %43 = phi i32 [ %36, %38 ], [ %41, %40 ], !dbg !2843
    #dbg_value(i32 %43, !2600, !DIExpression(), !2838)
  %44 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %26, i32 %43, !dbg !2844
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 28, !dbg !2845
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2845
  %47 = icmp eq i32 %46, 0, !dbg !2846
  br i1 %47, label %51, label %48, !dbg !2847

48:                                               ; preds = %42
  %49 = add nsw i32 %43, 1, !dbg !2848
    #dbg_value(i32 %49, !2603, !DIExpression(), !2838)
  store i32 %49, ptr %24, align 4, !dbg !2849
  %50 = icmp eq i32 %49, %25, !dbg !2850
  br i1 %50, label %51, label %35, !dbg !2851, !llvm.loop !2852

51:                                               ; preds = %42, %48, %15
  %52 = phi i32 [ %25, %15 ], [ %43, %42 ], [ %25, %48 ]
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2855
  %54 = load i32, ptr %53, align 4, !dbg !2855
  %55 = icmp sgt i32 %54, -1, !dbg !2857
  br i1 %55, label %56, label %106, !dbg !2858

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %26, i32 %54, !dbg !2859
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 8, !dbg !2862
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2862
  %60 = icmp eq ptr addrspace(271) %59, null, !dbg !2863
  br i1 %60, label %105, label %61, !dbg !2864

61:                                               ; preds = %56
    #dbg_assign(i1 poison, !2536, !DIExpression(), !2806, ptr %6, !DIExpression(), !2865)
    #dbg_value(ptr %2, !2532, !DIExpression(), !2865)
    #dbg_value(i32 %54, !2533, !DIExpression(), !2865)
    #dbg_value(i32 0, !2534, !DIExpression(), !2865)
    #dbg_value(ptr addrspace(271) %57, !2535, !DIExpression(), !2865)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #18, !dbg !2868
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32, !dbg !2869
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !2869
  %64 = icmp eq i32 %63, 0, !dbg !2870
  br i1 %64, label %91, label %65, !dbg !2871

65:                                               ; preds = %61
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !2872
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2872
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !2873
  br i1 %68, label %91, label %69, !dbg !2874

69:                                               ; preds = %65
  %70 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2875
  store ptr addrspace(271) %70, ptr %6, align 4, !dbg !2876, !DIAssignID !2877
    #dbg_assign(ptr addrspace(271) %70, !2536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2877, ptr %6, !DIExpression(), !2865)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !2878
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !2879
  %73 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2880
  store i32 %72, ptr %73, align 4, !dbg !2881, !DIAssignID !2882
    #dbg_assign(i32 %72, !2536, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2882, ptr %73, !DIExpression(), !2865)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !2883
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !2884
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2885
  store i32 %75, ptr %76, align 4, !dbg !2886, !DIAssignID !2887
    #dbg_assign(i32 %75, !2536, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2887, ptr %76, !DIExpression(), !2865)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 36, !dbg !2888
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !2888
  %79 = icmp eq i32 %78, 0, !dbg !2889
  %80 = zext i1 %79 to i32, !dbg !2890
  %81 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2891
  store i32 %80, ptr %81, align 4, !dbg !2892, !DIAssignID !2893
    #dbg_assign(i32 %80, !2536, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2893, ptr %81, !DIExpression(), !2865)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 40, !dbg !2894
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !2895
  %84 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !2896
  store i32 %83, ptr %84, align 4, !dbg !2897, !DIAssignID !2898
    #dbg_assign(i32 %83, !2536, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2898, ptr %84, !DIExpression(), !2865)
  %p32fix.2 = addrspacecast ptr addrspace(271) %67 to ptr
  %85 = call i32 %p32fix.2(ptr noundef nonnull %6) #16, !dbg !2899
    #dbg_value(i32 %85, !2537, !DIExpression(), !2865)
  %86 = icmp eq i32 %85, 0, !dbg !2900
  br i1 %86, label %88, label %87, !dbg !2901

87:                                               ; preds = %69
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !2902
  br label %88, !dbg !2903

88:                                               ; preds = %87, %69
  store i32 0, ptr addrspace(271) %82, align 4, !dbg !2904
  store i32 1, ptr addrspace(271) %77, align 4, !dbg !2905
  %89 = load ptr addrspace(271), ptr %2, align 4, !dbg !2906
  %90 = load i32, ptr %53, align 4, !dbg !2908
  br label %91, !dbg !2909

91:                                               ; preds = %61, %65, %88
  %92 = phi i32 [ %54, %61 ], [ %54, %65 ], [ %90, %88 ], !dbg !2908
  %93 = phi ptr addrspace(271) [ %26, %61 ], [ %26, %65 ], [ %89, %88 ], !dbg !2906
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #18, !dbg !2910
  %94 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %93, i32 %92, !dbg !2911
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8, !dbg !2912
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !2912
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2911
  %98 = call i32 @BtlMenu_Update(i32 noundef %0, ptr noundef nonnull %2, ptr noundef %97, i32 noundef %3) #17, !dbg !2913
  %99 = icmp eq i32 %98, 0, !dbg !2914
  br i1 %99, label %558, label %100, !dbg !2915

100:                                              ; preds = %91
  %101 = load ptr addrspace(271), ptr %2, align 4, !dbg !2916
  %102 = load i32, ptr %53, align 4, !dbg !2918
  %103 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %101, i32 %102, !dbg !2919
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 32, !dbg !2920
  store i32 0, ptr addrspace(271) %104, align 4, !dbg !2921
  store i32 -1, ptr %53, align 4, !dbg !2922
  br label %558, !dbg !2923

105:                                              ; preds = %56
  store i32 -1, ptr %53, align 4, !dbg !2924
  br label %106, !dbg !2925

106:                                              ; preds = %105, %51
  %107 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %26, i32 %52, !dbg !2926
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 32, !dbg !2928
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !2928
  %110 = icmp eq i32 %109, 0, !dbg !2929
  br i1 %110, label %115, label %111, !dbg !2930

111:                                              ; preds = %106
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 12, !dbg !2931
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !2931
  %114 = icmp eq ptr addrspace(271) %113, null, !dbg !2932
  br i1 %114, label %115, label %520, !dbg !2933

115:                                              ; preds = %111, %106
  %116 = sext i32 %3 to i64, !dbg !2934
  %117 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %116, !dbg !2934
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 396, !dbg !2935
  %119 = load i32, ptr %118, align 4, !dbg !2936
    #dbg_value(i32 %119, !2784, !DIExpression(), !2807)
    #dbg_value(ptr %2, !718, !DIExpression(), !2937)
  %120 = freeze i32 %119, !dbg !2940
  %121 = load i32, ptr addrspace(271) %27, align 4, !dbg !2944
  %122 = icmp eq i32 %121, 3, !dbg !2945
  br i1 %122, label %123, label %129, !dbg !2946

123:                                              ; preds = %115
  %124 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !2947
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 4, !dbg !2949
  store i32 1, ptr addrspace(271) %125, align 4, !dbg !2950
  %126 = load ptr addrspace(271), ptr %2, align 4, !dbg !2951
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 20
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !2954
  br label %129, !dbg !2955

129:                                              ; preds = %123, %115
  %130 = phi i32 [ %128, %123 ], [ %121, %115 ], !dbg !2954
    #dbg_value(ptr %2, !718, !DIExpression(), !2956)
    #dbg_value(i32 poison, !2785, !DIExpression(), !2807)
  %131 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !2957
  %132 = load i32, ptr %131, align 4, !dbg !2958
  switch i32 %132, label %520 [
    i32 0, label %155
    i32 1, label %133
    i32 2, label %266
    i32 3, label %144
    i32 4, label %380
  ], !dbg !2959

133:                                              ; preds = %129
  %134 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %135 = load float, ptr %134, align 4, !dbg !2960
  %136 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %137 = load float, ptr %136, align 4, !dbg !2961
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %139 = load float, ptr %138, align 4, !dbg !2962
  %140 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %141 = load float, ptr %140, align 4, !dbg !2963
  %142 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %143 = load i32, ptr %142, align 4, !dbg !2964
  br label %224, !dbg !2959

144:                                              ; preds = %129
  %145 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %146 = load float, ptr %145, align 4, !dbg !2965
  %147 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %148 = load float, ptr %147, align 4, !dbg !2966
  %149 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %150 = load float, ptr %149, align 4, !dbg !2967
  %151 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %152 = load float, ptr %151, align 4, !dbg !2968
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %154 = load i32, ptr %153, align 4, !dbg !2969
  br label %334, !dbg !2959

155:                                              ; preds = %129
  %156 = icmp eq ptr %1, null, !dbg !2970
  %157 = select i1 %156, i32 4, i32 1, !dbg !2971
  %158 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %157) #16, !dbg !2972
  store i32 1, ptr %131, align 4, !dbg !2973
  %159 = tail call i32 @BtlMenu_GetWidth(ptr noundef %1) #17, !dbg !2974
    #dbg_value(i32 %159, !2786, !DIExpression(), !2807)
    #dbg_value(ptr %1, !995, !DIExpression(), !2975)
  br i1 %156, label %186, label %160, !dbg !2977

160:                                              ; preds = %155
    #dbg_value(ptr %1, !718, !DIExpression(), !2978)
  %161 = load ptr addrspace(271), ptr %1, align 4, !dbg !2980
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 20, !dbg !2981
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !2981
  switch i32 %163, label %170 [
    i32 3, label %164
    i32 4, label %167
  ], !dbg !2982

164:                                              ; preds = %160
  %165 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !2983
  %166 = mul nsw i32 %165, 18, !dbg !2984
    #dbg_value(i32 %166, !996, !DIExpression(), !2975)
  br label %174, !dbg !2985

167:                                              ; preds = %160
  %168 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !2986
  %169 = mul nsw i32 %168, 15, !dbg !2987
    #dbg_value(i32 %169, !996, !DIExpression(), !2975)
  br label %174, !dbg !2988

170:                                              ; preds = %160
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2989
  %172 = load i32, ptr %171, align 4, !dbg !2989
  %173 = mul nsw i32 %172, 28, !dbg !2990
    #dbg_value(i32 %173, !996, !DIExpression(), !2975)
  br label %174

174:                                              ; preds = %170, %167, %164
  %175 = phi i32 [ %166, %164 ], [ %169, %167 ], [ %173, %170 ], !dbg !2991
    #dbg_value(i32 %175, !996, !DIExpression(), !2975)
  %176 = sitofp i32 %175 to float, !dbg !2992
  %177 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2993
  %178 = load float, ptr %177, align 4, !dbg !2993
  %179 = fmul float %178, %176, !dbg !2994
  %180 = fptosi float %179 to i32, !dbg !2995
  %181 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !2996
  %182 = load i16, ptr %181, align 2, !dbg !2996
  %183 = sext i16 %182 to i32, !dbg !2997
  %184 = shl nsw i32 %183, 1, !dbg !2998
  %185 = add nsw i32 %184, %180, !dbg !2999
  br label %186, !dbg !3000

186:                                              ; preds = %174, %155
  %187 = phi i32 [ %185, %174 ], [ 0, %155 ], !dbg !2975
    #dbg_value(i32 %187, !2787, !DIExpression(), !2807)
  %188 = tail call i32 @BtlMenu_GetWidth(ptr noundef nonnull %2) #17, !dbg !3001
    #dbg_value(i32 %188, !2788, !DIExpression(), !2807)
    #dbg_value(ptr %2, !995, !DIExpression(), !3002)
    #dbg_value(ptr %2, !718, !DIExpression(), !3004)
  %189 = load ptr addrspace(271), ptr %2, align 4, !dbg !3006
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 20, !dbg !3007
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !3007
  switch i32 %191, label %198 [
    i32 3, label %192
    i32 4, label %195
  ], !dbg !3008

192:                                              ; preds = %186
  %193 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3009
  %194 = mul nsw i32 %193, 18, !dbg !3010
    #dbg_value(i32 %194, !996, !DIExpression(), !3002)
  br label %202, !dbg !3011

195:                                              ; preds = %186
  %196 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3012
  %197 = mul nsw i32 %196, 15, !dbg !3013
    #dbg_value(i32 %197, !996, !DIExpression(), !3002)
  br label %202, !dbg !3014

198:                                              ; preds = %186
  %199 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3015
  %200 = load i32, ptr %199, align 4, !dbg !3015
  %201 = mul nsw i32 %200, 28, !dbg !3016
    #dbg_value(i32 %201, !996, !DIExpression(), !3002)
  br label %202

202:                                              ; preds = %192, %195, %198
  %203 = phi i32 [ %194, %192 ], [ %197, %195 ], [ %201, %198 ], !dbg !3017
    #dbg_value(i32 %203, !996, !DIExpression(), !3002)
  %204 = sitofp i32 %203 to float, !dbg !3018
  %205 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3019
  %206 = load float, ptr %205, align 4, !dbg !3019
  %207 = fmul float %206, %204, !dbg !3020
  %208 = fptosi float %207 to i32, !dbg !3021
  %209 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !3022
  %210 = load i16, ptr %209, align 2, !dbg !3022
  %211 = sext i16 %210 to i32, !dbg !3023
  %212 = shl nsw i32 %211, 1, !dbg !3024
    #dbg_value(i32 poison, !2789, !DIExpression(), !2807)
  %213 = sitofp i32 %159 to float, !dbg !3025
  %214 = sitofp i32 %187 to float, !dbg !3026
  %215 = sub nsw i32 %188, %159, !dbg !3027
  %216 = sitofp i32 %215 to float, !dbg !3028
  %217 = fdiv float %216, 6.000000e+00, !dbg !3029
  %218 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !3030
  store float %217, ptr %218, align 4, !dbg !3031
  %219 = sub i32 %208, %187, !dbg !3032
  %220 = add i32 %219, %212, !dbg !3033
  %221 = sitofp i32 %220 to float, !dbg !3034
  %222 = fdiv float %221, 6.000000e+00, !dbg !3035
  %223 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !3036
  store float %222, ptr %223, align 4, !dbg !3037
  br label %224, !dbg !3038

224:                                              ; preds = %133, %202
  %225 = phi i32 [ %143, %133 ], [ 0, %202 ], !dbg !2964
  %226 = phi float [ %141, %133 ], [ %214, %202 ], !dbg !2963
  %227 = phi float [ %139, %133 ], [ %222, %202 ], !dbg !2962
  %228 = phi float [ %137, %133 ], [ %213, %202 ], !dbg !2961
  %229 = phi float [ %135, %133 ], [ %217, %202 ], !dbg !2960
  %230 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3039
  %231 = fadd float %229, %228, !dbg !3040
  store float %231, ptr %230, align 4, !dbg !3041
  %232 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3042
  %233 = fadd float %227, %226, !dbg !3043
  store float %233, ptr %232, align 4, !dbg !3044
  %234 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !3045
  %235 = add nsw i32 %225, 1, !dbg !3046
  store i32 %235, ptr %234, align 4, !dbg !3047
  %236 = icmp sgt i32 %225, 4, !dbg !3048
  br i1 %236, label %237, label %520, !dbg !3050

237:                                              ; preds = %224
  %238 = tail call i32 @BtlMenu_GetWidth(ptr noundef nonnull %2) #17, !dbg !3051
  %239 = sitofp i32 %238 to float, !dbg !3053
  store float %239, ptr %230, align 4, !dbg !3054
    #dbg_value(ptr %2, !995, !DIExpression(), !3055)
    #dbg_value(ptr %2, !718, !DIExpression(), !3057)
  %240 = load ptr addrspace(271), ptr %2, align 4, !dbg !3059
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 20, !dbg !3060
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !3060
  switch i32 %242, label %249 [
    i32 3, label %243
    i32 4, label %246
  ], !dbg !3061

243:                                              ; preds = %237
  %244 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3062
  %245 = mul nsw i32 %244, 18, !dbg !3063
    #dbg_value(i32 %245, !996, !DIExpression(), !3055)
  br label %253, !dbg !3064

246:                                              ; preds = %237
  %247 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3065
  %248 = mul nsw i32 %247, 15, !dbg !3066
    #dbg_value(i32 %248, !996, !DIExpression(), !3055)
  br label %253, !dbg !3067

249:                                              ; preds = %237
  %250 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3068
  %251 = load i32, ptr %250, align 4, !dbg !3068
  %252 = mul nsw i32 %251, 28, !dbg !3069
    #dbg_value(i32 %252, !996, !DIExpression(), !3055)
  br label %253

253:                                              ; preds = %243, %246, %249
  %254 = phi i32 [ %245, %243 ], [ %248, %246 ], [ %252, %249 ], !dbg !3070
    #dbg_value(i32 %254, !996, !DIExpression(), !3055)
  %255 = sitofp i32 %254 to float, !dbg !3071
  %256 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3072
  %257 = load float, ptr %256, align 4, !dbg !3072
  %258 = fmul float %257, %255, !dbg !3073
  %259 = fptosi float %258 to i32, !dbg !3074
  %260 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !3075
  %261 = load i16, ptr %260, align 2, !dbg !3075
  %262 = sext i16 %261 to i32, !dbg !3076
  %263 = shl nsw i32 %262, 1, !dbg !3077
  %264 = add nsw i32 %263, %259, !dbg !3078
  %265 = sitofp i32 %264 to float, !dbg !3079
  store float %265, ptr %232, align 4, !dbg !3080
  store i32 4, ptr %131, align 4, !dbg !3081
  br label %520, !dbg !3082

266:                                              ; preds = %129
  %267 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #16, !dbg !3083
  store i32 3, ptr %131, align 4, !dbg !3084
  %268 = tail call i32 @BtlMenu_GetWidth(ptr noundef %1) #17, !dbg !3085
    #dbg_value(i32 %268, !2786, !DIExpression(), !2807)
    #dbg_value(ptr %1, !995, !DIExpression(), !3086)
  %269 = icmp eq ptr %1, null, !dbg !3088
  br i1 %269, label %296, label %270, !dbg !3089

270:                                              ; preds = %266
    #dbg_value(ptr %1, !718, !DIExpression(), !3090)
  %271 = load ptr addrspace(271), ptr %1, align 4, !dbg !3092
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 20, !dbg !3093
  %273 = load i32, ptr addrspace(271) %272, align 4, !dbg !3093
  switch i32 %273, label %280 [
    i32 3, label %274
    i32 4, label %277
  ], !dbg !3094

274:                                              ; preds = %270
  %275 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3095
  %276 = mul nsw i32 %275, 18, !dbg !3096
    #dbg_value(i32 %276, !996, !DIExpression(), !3086)
  br label %284, !dbg !3097

277:                                              ; preds = %270
  %278 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3098
  %279 = mul nsw i32 %278, 15, !dbg !3099
    #dbg_value(i32 %279, !996, !DIExpression(), !3086)
  br label %284, !dbg !3100

280:                                              ; preds = %270
  %281 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3101
  %282 = load i32, ptr %281, align 4, !dbg !3101
  %283 = mul nsw i32 %282, 28, !dbg !3102
    #dbg_value(i32 %283, !996, !DIExpression(), !3086)
  br label %284

284:                                              ; preds = %280, %277, %274
  %285 = phi i32 [ %276, %274 ], [ %279, %277 ], [ %283, %280 ], !dbg !3103
    #dbg_value(i32 %285, !996, !DIExpression(), !3086)
  %286 = sitofp i32 %285 to float, !dbg !3104
  %287 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3105
  %288 = load float, ptr %287, align 4, !dbg !3105
  %289 = fmul float %288, %286, !dbg !3106
  %290 = fptosi float %289 to i32, !dbg !3107
  %291 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !3108
  %292 = load i16, ptr %291, align 2, !dbg !3108
  %293 = sext i16 %292 to i32, !dbg !3109
  %294 = shl nsw i32 %293, 1, !dbg !3110
  %295 = add nsw i32 %294, %290, !dbg !3111
  br label %296, !dbg !3112

296:                                              ; preds = %284, %266
  %297 = phi i32 [ %295, %284 ], [ 0, %266 ], !dbg !3086
    #dbg_value(i32 %297, !2787, !DIExpression(), !2807)
  %298 = tail call i32 @BtlMenu_GetWidth(ptr noundef nonnull %2) #17, !dbg !3113
    #dbg_value(i32 %298, !2788, !DIExpression(), !2807)
    #dbg_value(ptr %2, !995, !DIExpression(), !3114)
    #dbg_value(ptr %2, !718, !DIExpression(), !3116)
  %299 = load ptr addrspace(271), ptr %2, align 4, !dbg !3118
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 20, !dbg !3119
  %301 = load i32, ptr addrspace(271) %300, align 4, !dbg !3119
  switch i32 %301, label %308 [
    i32 3, label %302
    i32 4, label %305
  ], !dbg !3120

302:                                              ; preds = %296
  %303 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3121
  %304 = mul nsw i32 %303, 18, !dbg !3122
    #dbg_value(i32 %304, !996, !DIExpression(), !3114)
  br label %312, !dbg !3123

305:                                              ; preds = %296
  %306 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3124
  %307 = mul nsw i32 %306, 15, !dbg !3125
    #dbg_value(i32 %307, !996, !DIExpression(), !3114)
  br label %312, !dbg !3126

308:                                              ; preds = %296
  %309 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3127
  %310 = load i32, ptr %309, align 4, !dbg !3127
  %311 = mul nsw i32 %310, 28, !dbg !3128
    #dbg_value(i32 %311, !996, !DIExpression(), !3114)
  br label %312

312:                                              ; preds = %302, %305, %308
  %313 = phi i32 [ %304, %302 ], [ %307, %305 ], [ %311, %308 ], !dbg !3129
    #dbg_value(i32 %313, !996, !DIExpression(), !3114)
  %314 = sitofp i32 %313 to float, !dbg !3130
  %315 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3131
  %316 = load float, ptr %315, align 4, !dbg !3131
  %317 = fmul float %316, %314, !dbg !3132
  %318 = fptosi float %317 to i32, !dbg !3133
  %319 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !3134
  %320 = load i16, ptr %319, align 2, !dbg !3134
  %321 = sext i16 %320 to i32, !dbg !3135
  %322 = shl nsw i32 %321, 1, !dbg !3136
  %323 = add nsw i32 %322, %318, !dbg !3137
    #dbg_value(i32 %323, !2789, !DIExpression(), !2807)
  %324 = sitofp i32 %298 to float, !dbg !3138
  %325 = sitofp i32 %323 to float, !dbg !3139
  %326 = sub nsw i32 %268, %298, !dbg !3140
  %327 = sitofp i32 %326 to float, !dbg !3141
  %328 = fdiv float %327, 6.000000e+00, !dbg !3142
  %329 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !3143
  store float %328, ptr %329, align 4, !dbg !3144
  %330 = sub nsw i32 %297, %323, !dbg !3145
  %331 = sitofp i32 %330 to float, !dbg !3146
  %332 = fdiv float %331, 6.000000e+00, !dbg !3147
  %333 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !3148
  store float %332, ptr %333, align 4, !dbg !3149
  br label %334, !dbg !3150

334:                                              ; preds = %144, %312
  %335 = phi i32 [ %154, %144 ], [ 0, %312 ], !dbg !2969
  %336 = phi float [ %152, %144 ], [ %325, %312 ], !dbg !2968
  %337 = phi float [ %150, %144 ], [ %332, %312 ], !dbg !2967
  %338 = phi float [ %148, %144 ], [ %324, %312 ], !dbg !2966
  %339 = phi float [ %146, %144 ], [ %328, %312 ], !dbg !2965
  %340 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3151
  %341 = fadd float %339, %338, !dbg !3152
  store float %341, ptr %340, align 4, !dbg !3153
  %342 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3154
  %343 = fadd float %337, %336, !dbg !3155
  store float %343, ptr %342, align 4, !dbg !3156
  %344 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !3157
  %345 = add nsw i32 %335, 1, !dbg !3158
  store i32 %345, ptr %344, align 4, !dbg !3159
  %346 = icmp sgt i32 %335, 4, !dbg !3160
  br i1 %346, label %347, label %520, !dbg !3162

347:                                              ; preds = %334
  %348 = tail call i32 @BtlMenu_GetWidth(ptr noundef %1) #17, !dbg !3163
  %349 = sitofp i32 %348 to float, !dbg !3165
  store float %349, ptr %340, align 4, !dbg !3166
    #dbg_value(ptr %1, !995, !DIExpression(), !3167)
  %350 = icmp eq ptr %1, null, !dbg !3169
  br i1 %350, label %378, label %351, !dbg !3170

351:                                              ; preds = %347
    #dbg_value(ptr %1, !718, !DIExpression(), !3171)
  %352 = load ptr addrspace(271), ptr %1, align 4, !dbg !3173
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 20, !dbg !3174
  %354 = load i32, ptr addrspace(271) %353, align 4, !dbg !3174
  switch i32 %354, label %361 [
    i32 3, label %355
    i32 4, label %358
  ], !dbg !3175

355:                                              ; preds = %351
  %356 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3176
  %357 = mul nsw i32 %356, 18, !dbg !3177
    #dbg_value(i32 %357, !996, !DIExpression(), !3167)
  br label %365, !dbg !3178

358:                                              ; preds = %351
  %359 = tail call i32 @Font_GetGlyphHeight() #16, !dbg !3179
  %360 = mul nsw i32 %359, 15, !dbg !3180
    #dbg_value(i32 %360, !996, !DIExpression(), !3167)
  br label %365, !dbg !3181

361:                                              ; preds = %351
  %362 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3182
  %363 = load i32, ptr %362, align 4, !dbg !3182
  %364 = mul nsw i32 %363, 28, !dbg !3183
    #dbg_value(i32 %364, !996, !DIExpression(), !3167)
  br label %365

365:                                              ; preds = %361, %358, %355
  %366 = phi i32 [ %357, %355 ], [ %360, %358 ], [ %364, %361 ], !dbg !3184
    #dbg_value(i32 %366, !996, !DIExpression(), !3167)
  %367 = sitofp i32 %366 to float, !dbg !3185
  %368 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3186
  %369 = load float, ptr %368, align 4, !dbg !3186
  %370 = fmul float %369, %367, !dbg !3187
  %371 = fptosi float %370 to i32, !dbg !3188
  %372 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !3189
  %373 = load i16, ptr %372, align 2, !dbg !3189
  %374 = sext i16 %373 to i32, !dbg !3190
  %375 = shl nsw i32 %374, 1, !dbg !3191
  %376 = add nsw i32 %375, %371, !dbg !3192
  %377 = sitofp i32 %376 to float, !dbg !3193
  br label %378, !dbg !3194

378:                                              ; preds = %347, %365
  %379 = phi float [ %377, %365 ], [ 0.000000e+00, %347 ], !dbg !3167
  store float %379, ptr %342, align 4, !dbg !3195
  store i32 0, ptr %131, align 4, !dbg !3196
  br label %558, !dbg !3197

380:                                              ; preds = %129
  %381 = icmp sgt i32 %3, -1, !dbg !3198
  br i1 %381, label %382, label %520, !dbg !3200

382:                                              ; preds = %380
  %383 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3201
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 20, !dbg !3204
  %385 = load ptr addrspace(271), ptr addrspace(271) %384, align 4, !dbg !3204
  %386 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3205
  %387 = icmp eq ptr addrspace(271) %385, %386, !dbg !3206
  br i1 %387, label %392, label %388, !dbg !3207

388:                                              ; preds = %382
  %389 = and i32 %120, 1024, !dbg !3208
  %390 = icmp eq i32 %389, 0, !dbg !3211
  br i1 %390, label %398, label %391, !dbg !3212

391:                                              ; preds = %388
  store i32 2, ptr %131, align 4, !dbg !3213
  br label %520, !dbg !3215

392:                                              ; preds = %382
  %393 = and i32 %120, 5120, !dbg !3216
  %394 = icmp ne i32 %393, 0, !dbg !3218
  %395 = icmp eq i32 %0, 0
  %396 = and i1 %395, %394, !dbg !3219
  br i1 %396, label %397, label %398, !dbg !3219

397:                                              ; preds = %392
  store i32 2, ptr %131, align 4, !dbg !3220
  br label %520, !dbg !3222

398:                                              ; preds = %388, %392
    #dbg_value(i32 0, !2790, !DIExpression(), !3223)
  %399 = load i32, ptr %24, align 4, !dbg !3224
    #dbg_value(i32 %399, !2793, !DIExpression(), !3223)
  %400 = and i32 %120, 8, !dbg !2940
  %401 = icmp eq i32 %400, 0, !dbg !3225
  %402 = xor i1 %401, true, !dbg !3226
  %403 = sext i1 %402 to i32, !dbg !3226
  %404 = add i32 %130, -3, !dbg !3227
  %405 = icmp ult i32 %404, 2, !dbg !3227
  %406 = select i1 %401, i1 true, i1 %405, !dbg !2940
  br i1 %406, label %409, label %407, !dbg !3227

407:                                              ; preds = %398
  %408 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #16, !dbg !3228
  br label %409, !dbg !3232

409:                                              ; preds = %398, %407
  %410 = phi i32 [ %403, %398 ], [ -1, %407 ], !dbg !3223
    #dbg_value(i32 %410, !2790, !DIExpression(), !3223)
  %411 = and i32 %120, 4, !dbg !3233
  %412 = icmp eq i32 %411, 0, !dbg !3235
  %413 = select i1 %412, i1 true, i1 %405, !dbg !3233
  br i1 %413, label %417, label %414, !dbg !3236

414:                                              ; preds = %409
  %415 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #16, !dbg !3237
    #dbg_value(i32 1, !2790, !DIExpression(), !3223)
  %416 = load i32, ptr %24, align 4, !dbg !3241
  br label %421, !dbg !3243

417:                                              ; preds = %409
  %418 = select i1 %412, i32 %410, i32 1, !dbg !3244
    #dbg_value(i32 %418, !2790, !DIExpression(), !3223)
  %419 = icmp eq i32 %418, 0, !dbg !3245
  %420 = load i32, ptr %24, align 4, !dbg !3241
  br i1 %419, label %441, label %421, !dbg !3246

421:                                              ; preds = %414, %417
  %422 = phi i32 [ %416, %414 ], [ %420, %417 ], !dbg !3241
  %423 = phi i32 [ 1, %414 ], [ %418, %417 ]
  %424 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %425 = load i32, ptr %424, align 4
  %426 = add nsw i32 %425, -1
  br label %427, !dbg !3247

427:                                              ; preds = %435, %421
  %428 = phi i32 [ %422, %421 ], [ %433, %435 ]
  %429 = add nsw i32 %428, %423, !dbg !3248
  %430 = icmp slt i32 %429, 0, !dbg !3249
  %431 = icmp slt i32 %429, %425, !dbg !3253
  %432 = select i1 %431, i32 %429, i32 0, !dbg !3253
  %433 = select i1 %430, i32 %426, i32 %432, !dbg !3253
  store i32 %433, ptr %24, align 4, !dbg !3248
  %434 = icmp eq i32 %433, %399, !dbg !3254
  br i1 %434, label %520, label %435, !dbg !3256

435:                                              ; preds = %427
  %436 = load ptr addrspace(271), ptr %2, align 4, !dbg !3257
  %437 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %436, i32 %433, !dbg !3259
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 28, !dbg !3260
  %439 = load i32, ptr addrspace(271) %438, align 4, !dbg !3260
  %440 = icmp eq i32 %439, 0, !dbg !3261
  br i1 %440, label %520, label %427, !dbg !3262

441:                                              ; preds = %417
  %442 = load ptr addrspace(271), ptr %2, align 4, !dbg !3263
  %443 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %442, i32 %420, !dbg !3264
    #dbg_value(ptr addrspace(271) %443, !2794, !DIExpression(), !3265)
  %444 = and i32 %120, 512, !dbg !3266
  %445 = icmp eq i32 %444, 0, !dbg !3267
  br i1 %445, label %520, label %446, !dbg !3268

446:                                              ; preds = %441
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 44, !dbg !3269
  store i32 1, ptr addrspace(271) %447, align 4, !dbg !3270
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 8, !dbg !3271
  %449 = load ptr addrspace(271), ptr addrspace(271) %448, align 4, !dbg !3271
  %450 = icmp eq ptr addrspace(271) %449, null, !dbg !3272
  br i1 %450, label %465, label %451, !dbg !3273

451:                                              ; preds = %446
  %452 = load i32, ptr %24, align 4, !dbg !3274
  store i32 %452, ptr %53, align 4, !dbg !3276
  %453 = load ptr addrspace(271), ptr %2, align 4, !dbg !3277
  %454 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %453, i32 %452, !dbg !3278
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %454, i32 8, !dbg !3279
  %456 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3279
  %457 = addrspacecast ptr addrspace(271) %456 to ptr, !dbg !3278
  %458 = tail call i32 @BtlMenu_Update(i32 noundef %0, ptr noundef nonnull %2, ptr noundef %457, i32 noundef %3) #17, !dbg !3280
  %459 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 12, !dbg !3281
  %460 = load ptr addrspace(271), ptr addrspace(271) %459, align 4, !dbg !3281
  %461 = icmp eq ptr addrspace(271) %460, null, !dbg !3283
  br i1 %461, label %520, label %462, !dbg !3284

462:                                              ; preds = %451
  %463 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 32, !dbg !3285
  store i32 1, ptr addrspace(271) %463, align 4, !dbg !3287
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 40, !dbg !3288
  store i32 1, ptr addrspace(271) %464, align 4, !dbg !3289
  br label %520, !dbg !3290

465:                                              ; preds = %446
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 12, !dbg !3291
  %467 = load ptr addrspace(271), ptr addrspace(271) %466, align 4, !dbg !3291
  %468 = icmp eq ptr addrspace(271) %467, null, !dbg !3292
  br i1 %468, label %472, label %469, !dbg !3293

469:                                              ; preds = %465
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 32, !dbg !3294
  store i32 1, ptr addrspace(271) %470, align 4, !dbg !3296
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 40, !dbg !3297
  store i32 1, ptr addrspace(271) %471, align 4, !dbg !3298
  br label %520, !dbg !3299

472:                                              ; preds = %465
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 20, !dbg !3300
  %474 = load i32, ptr addrspace(271) %473, align 4, !dbg !3301
  switch i32 %474, label %520 [
    i32 2, label %475
    i32 0, label %476
  ], !dbg !3302

475:                                              ; preds = %472
  store i32 2, ptr %131, align 4, !dbg !3303
  br label %520, !dbg !3305

476:                                              ; preds = %472
  %477 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3306
  %478 = load i32, ptr %477, align 4, !dbg !3306
  switch i32 %478, label %520 [
    i32 1, label %479
    i32 2, label %493
    i32 0, label %516
  ], !dbg !3308

479:                                              ; preds = %476
  %480 = getelementptr inbounds nuw i8, ptr %2, i64 4
    #dbg_value(i32 0, !2798, !DIExpression(), !3309)
  %481 = load i32, ptr %480, align 4, !dbg !3310
  %482 = icmp sgt i32 %481, 0, !dbg !3313
  br i1 %482, label %483, label %491, !dbg !3314

483:                                              ; preds = %479, %483
  %484 = phi i32 [ %488, %483 ], [ 0, %479 ]
    #dbg_value(i32 %484, !2798, !DIExpression(), !3309)
  %485 = load ptr addrspace(271), ptr %2, align 4, !dbg !3315
  %486 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %485, i32 %484, !dbg !3317
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 24, !dbg !3318
  store i32 0, ptr addrspace(271) %487, align 4, !dbg !3319
  %488 = add nuw nsw i32 %484, 1, !dbg !3320
    #dbg_value(i32 %488, !2798, !DIExpression(), !3309)
  %489 = load i32, ptr %480, align 4, !dbg !3310
  %490 = icmp slt i32 %488, %489, !dbg !3321
  br i1 %490, label %483, label %491, !dbg !3322, !llvm.loop !3323

491:                                              ; preds = %483, %479
  %492 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 24, !dbg !3326
  store i32 1, ptr addrspace(271) %492, align 4, !dbg !3327
  br label %520, !dbg !3328

493:                                              ; preds = %476
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 24, !dbg !3329
  %495 = load i32, ptr addrspace(271) %494, align 4, !dbg !3332
  %496 = xor i32 %495, 1, !dbg !3333
  store i32 %496, ptr addrspace(271) %494, align 4, !dbg !3334
  %497 = icmp eq i32 %495, 1, !dbg !3335
  br i1 %497, label %520, label %498, !dbg !3337

498:                                              ; preds = %493
  %499 = getelementptr inbounds nuw i8, ptr %2, i64 4
    #dbg_value(i32 0, !2798, !DIExpression(), !3309)
  %500 = load i32, ptr %499, align 4, !dbg !3338
  %501 = icmp sgt i32 %500, 0, !dbg !3341
  br i1 %501, label %502, label %520, !dbg !3342

502:                                              ; preds = %498, %512
  %503 = phi i32 [ %513, %512 ], [ %500, %498 ]
  %504 = phi i32 [ %514, %512 ], [ 0, %498 ]
    #dbg_value(i32 %504, !2798, !DIExpression(), !3309)
  %505 = load i32, ptr %24, align 4, !dbg !3343
  %506 = icmp eq i32 %504, %505, !dbg !3346
  br i1 %506, label %512, label %507, !dbg !3347

507:                                              ; preds = %502
  %508 = load ptr addrspace(271), ptr %2, align 4, !dbg !3348
  %509 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %508, i32 %504, !dbg !3350
  %510 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 24, !dbg !3351
  store i32 0, ptr addrspace(271) %510, align 4, !dbg !3352
  %511 = load i32, ptr %499, align 4, !dbg !3338
  br label %512, !dbg !3353

512:                                              ; preds = %502, %507
  %513 = phi i32 [ %503, %502 ], [ %511, %507 ], !dbg !3338
  %514 = add nuw nsw i32 %504, 1, !dbg !3354
    #dbg_value(i32 %514, !2798, !DIExpression(), !3309)
  %515 = icmp slt i32 %514, %513, !dbg !3355
  br i1 %515, label %502, label %520, !dbg !3356, !llvm.loop !3357

516:                                              ; preds = %476
  %517 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 24, !dbg !3360
  %518 = load i32, ptr addrspace(271) %517, align 4, !dbg !3363
  %519 = xor i32 %518, 1, !dbg !3364
  store i32 %519, ptr addrspace(271) %517, align 4, !dbg !3365
  br label %520, !dbg !3366

520:                                              ; preds = %427, %435, %512, %498, %380, %391, %397, %441, %469, %451, %462, %476, %491, %516, %493, %472, %475, %129, %253, %224, %334, %111
    #dbg_label(!2804, !3367)
  %521 = load ptr addrspace(271), ptr %2, align 4, !dbg !3368
  %522 = load i32, ptr %24, align 4, !dbg !3370
  %523 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %521, i32 %522, !dbg !3371
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 8, !dbg !3372
  %525 = load ptr addrspace(271), ptr addrspace(271) %524, align 4, !dbg !3372
  %526 = icmp eq ptr addrspace(271) %525, null, !dbg !3373
  br i1 %526, label %527, label %558, !dbg !3374

527:                                              ; preds = %520
    #dbg_assign(i1 poison, !2536, !DIExpression(), !2805, ptr %5, !DIExpression(), !3375)
    #dbg_value(ptr %2, !2532, !DIExpression(), !3375)
    #dbg_value(i32 %522, !2533, !DIExpression(), !3375)
    #dbg_value(i32 1, !2534, !DIExpression(), !3375)
    #dbg_value(ptr addrspace(271) %523, !2535, !DIExpression(), !3375)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #18, !dbg !3378
  %528 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 32, !dbg !3379
  %529 = load i32, ptr addrspace(271) %528, align 4, !dbg !3379
  %530 = icmp eq i32 %529, 0, !dbg !3380
  br i1 %530, label %557, label %531, !dbg !3381

531:                                              ; preds = %527
  %532 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 12, !dbg !3382
  %533 = load ptr addrspace(271), ptr addrspace(271) %532, align 4, !dbg !3382
  %534 = icmp eq ptr addrspace(271) %533, null, !dbg !3383
  br i1 %534, label %557, label %535, !dbg !3384

535:                                              ; preds = %531
  %536 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3385
  store ptr addrspace(271) %536, ptr %5, align 4, !dbg !3386, !DIAssignID !3387
    #dbg_assign(ptr addrspace(271) %536, !2536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3387, ptr %5, !DIExpression(), !3375)
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 4, !dbg !3388
  %538 = load i32, ptr addrspace(271) %537, align 4, !dbg !3389
  %539 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3390
  store i32 %538, ptr %539, align 4, !dbg !3391, !DIAssignID !3392
    #dbg_assign(i32 %538, !2536, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3392, ptr %539, !DIExpression(), !3375)
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 16, !dbg !3393
  %541 = load i32, ptr addrspace(271) %540, align 4, !dbg !3394
  %542 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3395
  store i32 %541, ptr %542, align 4, !dbg !3396, !DIAssignID !3397
    #dbg_assign(i32 %541, !2536, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3397, ptr %542, !DIExpression(), !3375)
  %543 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 36, !dbg !3398
  %544 = load i32, ptr addrspace(271) %543, align 4, !dbg !3398
  %545 = icmp eq i32 %544, 0, !dbg !3399
  %546 = zext i1 %545 to i32, !dbg !3400
  %547 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3401
  store i32 %546, ptr %547, align 4, !dbg !3402, !DIAssignID !3403
    #dbg_assign(i32 %546, !2536, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3403, ptr %547, !DIExpression(), !3375)
  %548 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 40, !dbg !3404
  %549 = load i32, ptr addrspace(271) %548, align 4, !dbg !3405
  %550 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !3406
  store i32 %549, ptr %550, align 4, !dbg !3407, !DIAssignID !3408
    #dbg_assign(i32 %549, !2536, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3408, ptr %550, !DIExpression(), !3375)
  %p32fix.3 = addrspacecast ptr addrspace(271) %533 to ptr
  %551 = call i32 %p32fix.3(ptr noundef nonnull %5) #16, !dbg !3409
    #dbg_value(i32 %551, !2537, !DIExpression(), !3375)
  %552 = icmp eq i32 %551, 0, !dbg !3410
  br i1 %552, label %554, label %553, !dbg !3411

553:                                              ; preds = %535
  store i32 0, ptr addrspace(271) %528, align 4, !dbg !3412
  br label %554, !dbg !3413

554:                                              ; preds = %553, %535
  store i32 0, ptr addrspace(271) %548, align 4, !dbg !3414
  store i32 1, ptr addrspace(271) %543, align 4, !dbg !3415
  %555 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3416
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %555, i32 8, !dbg !3417
  store i32 %551, ptr addrspace(271) %556, align 4, !dbg !3418
  br label %557, !dbg !3419

557:                                              ; preds = %527, %531, %554
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #18, !dbg !3420
  br label %558, !dbg !3421

558:                                              ; preds = %520, %557, %91, %100, %378
  %559 = phi i32 [ 1, %378 ], [ 0, %91 ], [ 0, %100 ], [ 0, %557 ], [ 0, %520 ], !dbg !2807
  ret i32 %559, !dbg !3422
}

; Function Attrs: noimplicitfloat
declare !dbg !3423 dso_local i32 @Battle_GetMode() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3424 dso_local i32 @Pad_GetLastStatus(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3427 dso_local void @FontIcon_SetPadType(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3428 dso_local void @BtlText_CountEntries() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3429 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlMenu_GetValue(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3432 {
    #dbg_value(ptr %0, !3434, !DIExpression(), !3437)
    #dbg_value(i32 %1, !3435, !DIExpression(), !3437)
  %3 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3438
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3439
    #dbg_value(ptr addrspace(271) %4, !3436, !DIExpression(), !3437)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3440
  br i1 %5, label %9, label %6, !dbg !3442

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !3443
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3445
  br label %9, !dbg !3446

9:                                                ; preds = %2, %6
  %10 = phi i32 [ %8, %6 ], [ 0, %2 ], !dbg !3437
  ret i32 %10, !dbg !3447
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetValue(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #13 !dbg !3448 {
    #dbg_value(ptr %0, !3450, !DIExpression(), !3454)
    #dbg_value(i32 %1, !3451, !DIExpression(), !3454)
    #dbg_value(i32 %2, !3452, !DIExpression(), !3454)
  %4 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3455
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3456
    #dbg_value(ptr addrspace(271) %5, !3453, !DIExpression(), !3454)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3457
  br i1 %6, label %9, label %7, !dbg !3459

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !3460
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !3462
  br label %9, !dbg !3463

9:                                                ; preds = %7, %3
  ret void, !dbg !3464
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlMenu_GetPicked(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3465 {
    #dbg_value(ptr %0, !3467, !DIExpression(), !3470)
    #dbg_value(i32 %1, !3468, !DIExpression(), !3470)
  %3 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3471
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3472
    #dbg_value(ptr addrspace(271) %4, !3469, !DIExpression(), !3470)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3473
  br i1 %5, label %9, label %6, !dbg !3475

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !3476
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3478
  br label %9, !dbg !3479

9:                                                ; preds = %2, %6
  %10 = phi i32 [ %8, %6 ], [ 0, %2 ], !dbg !3470
  ret i32 %10, !dbg !3480
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetPicked(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #13 !dbg !3481 {
    #dbg_value(ptr %0, !3483, !DIExpression(), !3487)
    #dbg_value(i32 %1, !3484, !DIExpression(), !3487)
    #dbg_value(i32 %2, !3485, !DIExpression(), !3487)
  %4 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3488
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3489
    #dbg_value(ptr addrspace(271) %5, !3486, !DIExpression(), !3487)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3490
  br i1 %6, label %9, label %7, !dbg !3492

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !3493
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !3495
  br label %9, !dbg !3496

9:                                                ; preds = %7, %3
  ret void, !dbg !3497
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetDisabled(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #13 !dbg !3498 {
    #dbg_value(ptr %0, !3500, !DIExpression(), !3504)
    #dbg_value(i32 %1, !3501, !DIExpression(), !3504)
    #dbg_value(i32 %2, !3502, !DIExpression(), !3504)
  %4 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3505
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3506
    #dbg_value(ptr addrspace(271) %5, !3503, !DIExpression(), !3504)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3507
  br i1 %6, label %9, label %7, !dbg !3509

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !3510
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !3512
  br label %9, !dbg !3513

9:                                                ; preds = %7, %3
  ret void, !dbg !3514
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_Reset(ptr noundef captures(address_is_null) %0) local_unnamed_addr #13 !dbg !3515 {
    #dbg_value(ptr %0, !3517, !DIExpression(), !3519)
  %2 = icmp eq ptr %0, null, !dbg !3520
  br i1 %2, label %39, label %3, !dbg !3522

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3523
  store i32 -1, ptr %4, align 4, !dbg !3525
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3526
  store i32 0, ptr %5, align 4, !dbg !3527
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3528
  store i32 0, ptr %6, align 4, !dbg !3529
    #dbg_value(i32 0, !3518, !DIExpression(), !3519)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %8 = load i32, ptr %7, align 4, !dbg !3530
  %9 = icmp sgt i32 %8, 0, !dbg !3532
  br i1 %9, label %10, label %36, !dbg !3533

10:                                               ; preds = %3
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !3534
  br label %12, !dbg !3536

12:                                               ; preds = %10, %31
  %13 = phi ptr addrspace(271) [ %32, %31 ], [ %11, %10 ], !dbg !3534
  %14 = phi i32 [ %33, %31 ], [ 0, %10 ]
    #dbg_value(i32 %14, !3518, !DIExpression(), !3519)
  %15 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %13, i32 %14, !dbg !3537
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !3538
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !3539
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !3540
  %18 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %17, i32 %14, !dbg !3541
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !3542
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !3543
  %20 = load ptr addrspace(271), ptr %0, align 4, !dbg !3544
  %21 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %20, i32 %14, !dbg !3545
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !3546
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !3547
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !3548
  %24 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %23, i32 %14, !dbg !3550
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !3551
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !3551
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !3552
  br i1 %27, label %31, label %28, !dbg !3553

28:                                               ; preds = %12
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3554
  tail call void @BtlMenu_Reset(ptr noundef %29) #17, !dbg !3556
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !3534
  br label %31, !dbg !3557

31:                                               ; preds = %12, %28
  %32 = phi ptr addrspace(271) [ %23, %12 ], [ %30, %28 ]
  %33 = add nuw nsw i32 %14, 1, !dbg !3558
    #dbg_value(i32 %33, !3518, !DIExpression(), !3519)
  %34 = load i32, ptr %7, align 4, !dbg !3530
  %35 = icmp slt i32 %33, %34, !dbg !3559
  br i1 %35, label %12, label %36, !dbg !3560, !llvm.loop !3561

36:                                               ; preds = %31, %3
  %37 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3563
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !3564
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !3565
  br label %39, !dbg !3566

39:                                               ; preds = %36, %1
  ret void, !dbg !3567
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_FindResult(ptr noundef readonly captures(address) %0, ptr noundef %1) local_unnamed_addr #7 !dbg !3568 {
    #dbg_value(ptr %0, !3572, !DIExpression(), !3576)
    #dbg_value(ptr %1, !3573, !DIExpression(), !3576)
    #dbg_value(ptr addrspace(271) null, !3574, !DIExpression(), !3576)
    #dbg_value(i32 0, !3575, !DIExpression(), !3576)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !3577
  br i1 %5, label %6, label %41, !dbg !3579

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr %1, align 4
  br label %8, !dbg !3579

8:                                                ; preds = %6, %37
  %9 = phi i32 [ 0, %6 ], [ %39, %37 ]
  %10 = phi ptr [ %0, %6 ], [ %38, %37 ]
    #dbg_value(i32 %9, !3575, !DIExpression(), !3576)
    #dbg_value(ptr %10, !3572, !DIExpression(), !3576)
  %11 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %7, i32 %9, !dbg !3580
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !3583
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3583
  %14 = icmp eq i32 %13, 1, !dbg !3584
  br i1 %14, label %15, label %26, !dbg !3585

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !3586
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3586
  %18 = icmp eq i32 %17, 0, !dbg !3587
  br i1 %18, label %26, label %19, !dbg !3588

19:                                               ; preds = %15
  %20 = icmp eq ptr %10, null, !dbg !3589
  br i1 %20, label %41, label %21, !dbg !3592

21:                                               ; preds = %19
  %22 = load ptr addrspace(271), ptr %10, align 4, !dbg !3593
  %23 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !3595
  %24 = load i32, ptr %23, align 4, !dbg !3595
  %25 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %22, i32 %24, !dbg !3596
    #dbg_value(ptr addrspace(271) %25, !3574, !DIExpression(), !3576)
  br label %41

26:                                               ; preds = %15, %8
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !3597
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !3597
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !3599
  br i1 %29, label %37, label %30, !dbg !3600

30:                                               ; preds = %26
  %31 = icmp eq ptr %10, null, !dbg !3601
  %32 = select i1 %31, ptr %1, ptr %10, !dbg !3604
    #dbg_value(ptr %32, !3572, !DIExpression(), !3576)
  %33 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3605
  %34 = tail call ptr @BtlMenu_FindResult(ptr noundef nonnull %32, ptr noundef %33) #17, !dbg !3606
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !3607
    #dbg_value(ptr addrspace(271) %35, !3574, !DIExpression(), !3576)
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !3608
  br i1 %36, label %37, label %41, !dbg !3610

37:                                               ; preds = %26, %30
  %38 = phi ptr [ %32, %30 ], [ %10, %26 ]
    #dbg_value(ptr addrspace(271) null, !3574, !DIExpression(), !3576)
    #dbg_value(ptr %38, !3572, !DIExpression(), !3576)
  %39 = add nuw nsw i32 %9, 1, !dbg !3611
    #dbg_value(i32 %39, !3575, !DIExpression(), !3576)
  %40 = icmp eq i32 %39, %4, !dbg !3612
  br i1 %40, label %41, label %8, !dbg !3613, !llvm.loop !3614

41:                                               ; preds = %37, %30, %2, %19, %21
  %42 = phi ptr addrspace(271) [ %11, %19 ], [ %25, %21 ], [ null, %2 ], [ null, %37 ], [ %35, %30 ], !dbg !3576
    #dbg_value(ptr addrspace(271) %42, !3574, !DIExpression(), !3576)
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !3617
  ret ptr %43, !dbg !3618
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlMenu_IsSubOpen(ptr noundef readonly captures(address) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3619 {
    #dbg_value(ptr %0, !3621, !DIExpression(), !3625)
    #dbg_value(i32 %1, !3622, !DIExpression(), !3625)
  %3 = tail call ptr @BtlMenu_FindItem(ptr noundef %0, i32 noundef %1) #17, !dbg !3626
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3627
    #dbg_value(ptr addrspace(271) %4, !3623, !DIExpression(), !3625)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3628
  br i1 %5, label %23, label %6, !dbg !3630

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3631
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3631
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3633
  br i1 %9, label %23, label %10, !dbg !3634

10:                                               ; preds = %6
  %11 = tail call ptr @BtlMenu_FindOwner(ptr noundef %0, i32 noundef %1) #17, !dbg !3635
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3636
    #dbg_value(ptr addrspace(271) %12, !3624, !DIExpression(), !3625)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3637
  br i1 %13, label %23, label %14, !dbg !3639

14:                                               ; preds = %10
  %15 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3640
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !3641
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3641
  %18 = getelementptr inbounds %struct.BtlMenuItem, ptr addrspace(271) %15, i32 %17, !dbg !3642
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !3643
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3643
  %21 = icmp eq i32 %20, %1, !dbg !3644
  %22 = zext i1 %21 to i32, !dbg !3645
  br label %23, !dbg !3646

23:                                               ; preds = %10, %6, %2, %14
  %24 = phi i32 [ %22, %14 ], [ 0, %2 ], [ 0, %6 ], [ 0, %10 ], !dbg !3625
  ret i32 %24, !dbg !3647
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMenu_SetScript(ptr noundef %0) local_unnamed_addr #0 !dbg !3648 {
    #dbg_value(ptr %0, !3650, !DIExpression(), !3651)
  %2 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3652
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !3654
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3654
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3655
  %6 = icmp ne ptr addrspace(271) %4, %5, !dbg !3656
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !3657
  br i1 %8, label %9, label %14, !dbg !3657

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !3658
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3660
  %12 = tail call ptr @memset(ptr noundef %11, i32 noundef 0, i32 noundef 256) #16, !dbg !3661
  %13 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3662
  br label %14, !dbg !3663

14:                                               ; preds = %1, %9
  %15 = phi ptr addrspace(271) [ %2, %1 ], [ %13, %9 ], !dbg !3662
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !3664
  store ptr addrspace(271) %5, ptr addrspace(271) %16, align 4, !dbg !3665
  ret void, !dbg !3666
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlMenu_SetScript2(ptr noundef %0) local_unnamed_addr #11 !dbg !3667 {
    #dbg_value(ptr %0, !3669, !DIExpression(), !3670)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3671
  %3 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3672
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !3673
  store ptr addrspace(271) %2, ptr addrspace(271) %4, align 4, !dbg !3674
  ret void, !dbg !3675
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetScript() local_unnamed_addr #3 !dbg !2292 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3676
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !3677
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3678
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3679
  ret ptr %4, !dbg !3680
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlMenu_GetScript2() local_unnamed_addr #3 !dbg !3681 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3682
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !3683
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3684
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3685
  ret ptr %4, !dbg !3686
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlMenu_IsActive() local_unnamed_addr #3 !dbg !3687 {
  %1 = load ptr addrspace(271), ptr @gBtlMenu, align 4, !dbg !3688
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !3689
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !3690
  ret i32 %3, !dbg !3691
}

; Function Attrs: noimplicitfloat
declare !dbg !3692 dso_local i32 @Port_TagTourActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local i32 @PauseMenu_SkillListFunc(ptr noundef) #1

; Function Attrs: noimplicitfloat
declare !dbg !3693 dso_local i32 @Port_TagTourObserving() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3694 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3697 dso_local void @Port_EsenciaPausePublish(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #14

; Function Attrs: noimplicitfloat
declare !dbg !3700 dso_local i32 @BtlText_CheckLineMask(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3704 dso_local i32 @BtlText_CheckUnlock(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @BtlText_EsenciaLine(ptr noundef nonnull %0, ptr noundef readonly captures(none) %1) unnamed_addr #0 !dbg !278 {
  %3 = alloca [160 x i16], align 16, !DIAssignID !3707
    #dbg_assign(i1 poison, !287, !DIExpression(), !3707, ptr %3, !DIExpression(), !3708)
    #dbg_value(ptr %0, !285, !DIExpression(), !3708)
    #dbg_value(ptr %1, !286, !DIExpression(), !3708)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #18, !dbg !3709
    #dbg_value(i32 0, !291, !DIExpression(), !3708)
  br label %4, !dbg !3710

4:                                                ; preds = %61, %2
  %5 = phi ptr [ %63, %61 ], [ %1, %2 ]
  %6 = phi i32 [ %62, %61 ], [ 0, %2 ]
  %7 = icmp slt i32 %6, 159
  br label %8, !dbg !3711

8:                                                ; preds = %4, %22
  %9 = phi ptr [ %25, %22 ], [ %5, %4 ]
    #dbg_value(i32 %6, !291, !DIExpression(), !3708)
    #dbg_value(ptr %9, !286, !DIExpression(), !3708)
  %10 = load i16, ptr %9, align 2, !dbg !3712
  switch i16 %10, label %11 [
    i16 0, label %64
    i16 10, label %64
    i16 13, label %64
  ], !dbg !3711

11:                                               ; preds = %8
  br i1 %7, label %12, label %64, !dbg !3713

12:                                               ; preds = %11
  %13 = icmp eq i16 %10, 60, !dbg !3714
  br i1 %13, label %14, label %26, !dbg !3715

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr %9, i64 2, !dbg !3716
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !3717
    #dbg_value(ptr addrspace(271) %16, !292, !DIExpression(), !3718)
  br label %17, !dbg !3719

17:                                               ; preds = %20, %14
  %18 = phi ptr addrspace(271) [ %16, %14 ], [ %21, %20 ], !dbg !3718
    #dbg_value(ptr addrspace(271) %18, !292, !DIExpression(), !3718)
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !3720
  switch i16 %19, label %20 [
    i16 0, label %22
    i16 62, label %22
    i16 10, label %22
    i16 13, label %22
  ], !dbg !3721

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2, !dbg !3722
    #dbg_value(ptr addrspace(271) %21, !292, !DIExpression(), !3718)
  br label %17, !dbg !3719, !llvm.loop !3723

22:                                               ; preds = %17, %17, %17, %17
  %23 = icmp eq i16 %19, 62, !dbg !3725
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2, !dbg !3727
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3727
    #dbg_value(ptr poison, !286, !DIExpression(), !3708)
  br i1 %23, label %8, label %26

26:                                               ; preds = %22, %12
    #dbg_value(ptr %9, !286, !DIExpression(), !3708)
  %27 = and i16 %10, -4, !dbg !3728
  %28 = icmp eq i16 %27, 8592, !dbg !3728
  br i1 %28, label %29, label %55, !dbg !3728

29:                                               ; preds = %26
  %30 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #16, !dbg !3729
  %31 = icmp eq i32 %30, 1, !dbg !3730
  %32 = zext i1 %31 to i64, !dbg !3731
  %33 = getelementptr inbounds nuw [4 x ptr addrspace(271)], ptr @BtlText_EsenciaLine.labels, i64 %32, !dbg !3731
    #dbg_value(ptr %9, !286, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3708)
  %34 = load i16, ptr %9, align 2, !dbg !3732
  %35 = zext i16 %34 to i64, !dbg !3732
  %36 = getelementptr ptr addrspace(271), ptr %33, i64 %35, !dbg !3731
  %37 = getelementptr i8, ptr %36, i64 -34368, !dbg !3731
  %38 = load ptr addrspace(271), ptr %37, align 4, !dbg !3733
    #dbg_value(ptr addrspace(271) %38, !297, !DIExpression(), !3734)
    #dbg_value(i32 %6, !291, !DIExpression(), !3708)
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !3735
  %40 = icmp eq i8 %39, 0, !dbg !3736
  br i1 %40, label %61, label %41, !dbg !3737

41:                                               ; preds = %29
  %42 = sext i32 %6 to i64, !dbg !3738
  br label %43, !dbg !3738

43:                                               ; preds = %41, %43
  %44 = phi i64 [ %42, %41 ], [ %47, %43 ]
  %45 = phi i8 [ %39, %41 ], [ %51, %43 ]
  %46 = phi ptr addrspace(271) [ %38, %41 ], [ %48, %43 ]
    #dbg_value(ptr addrspace(271) %46, !297, !DIExpression(), !3734)
    #dbg_value(i64 %44, !291, !DIExpression(), !3708)
  %47 = add nsw i64 %44, 1, !dbg !3739
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1, !dbg !3740
    #dbg_value(ptr addrspace(271) %48, !297, !DIExpression(), !3734)
  %49 = zext i8 %45 to i16, !dbg !3741
    #dbg_value(i64 %47, !291, !DIExpression(), !3708)
  %50 = getelementptr inbounds i16, ptr %3, i64 %44, !dbg !3742
  store i16 %49, ptr %50, align 2, !dbg !3743
  %51 = load i8, ptr addrspace(271) %48, align 1, !dbg !3735
  %52 = icmp ne i8 %51, 0, !dbg !3744
  %53 = icmp slt i64 %44, 158, !dbg !3739
  %54 = and i1 %52, %53, !dbg !3739
  br i1 %54, label %43, label %59, !dbg !3745, !llvm.loop !3746

55:                                               ; preds = %26
  %56 = add nsw i32 %6, 1
    #dbg_value(ptr %9, !286, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !3708)
    #dbg_value(i32 %56, !291, !DIExpression(), !3708)
  %57 = sext i32 %6 to i64, !dbg !3748
  %58 = getelementptr inbounds i16, ptr %3, i64 %57, !dbg !3748
  store i16 %10, ptr %58, align 2, !dbg !3750
  br label %61

59:                                               ; preds = %43
  %60 = trunc nsw i64 %47 to i32, !dbg !3751
  br label %61, !dbg !3751

61:                                               ; preds = %59, %29, %55
  %62 = phi i32 [ %56, %55 ], [ %6, %29 ], [ %60, %59 ], !dbg !3708
  %63 = getelementptr inbounds nuw i8, ptr %9, i64 2, !dbg !3751
    #dbg_value(i32 %62, !291, !DIExpression(), !3708)
    #dbg_value(ptr %63, !286, !DIExpression(), !3708)
  br label %4, !dbg !3710, !llvm.loop !3752

64:                                               ; preds = %8, %8, %8, %11
  %65 = sext i32 %6 to i64, !dbg !3754
  %66 = getelementptr inbounds i16, ptr %3, i64 %65, !dbg !3754
  store i16 0, ptr %66, align 2, !dbg !3755
  %67 = call i32 @PortA11y_Utf8(ptr noundef nonnull %0, i32 noundef 160, ptr noundef nonnull %3) #16, !dbg !3756
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #18, !dbg !3757
  ret void, !dbg !3758
}

; Function Attrs: noimplicitfloat
declare !dbg !3759 dso_local ptr @BtlText_NextLine(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3762 dso_local void @Port_EsenciaSkillPublish(ptr noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #15

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #17 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #18 = { nounwind }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!313, !314, !315, !316, !317, !318, !319}
!llvm.ident = !{!320}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "line", scope: !2, file: !3, line: 346, type: !312, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "BtlMenu_GetItemText", scope: !3, file: !3, line: 341, type: !4, scopeLine: 341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !302, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/hud_0_b.c", directory: "/tmp/bt3-regresiones-010510")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !10}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 16, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-010510")
!9 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !11)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = distinct !DICompileUnit(language: DW_LANG_C89, file: !13, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !14, retainedTypes: !36, globals: !127, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "/tmp/bt3-regresiones-010510/src/battle/hud_0_b.c", directory: "/tmp/bt3-regresiones-010510")
!14 = !{!15, !24, !31}
!15 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !16, line: 35, baseType: !17, size: 32, elements: !18)
!16 = !DIFile(filename: "include/battle/hud_0.h", directory: "/tmp/bt3-regresiones-010510")
!17 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!18 = !{!19, !20, !21, !22, !23}
!19 = !DIEnumerator(name: "BTL_MENU_ITEM_VALUE", value: 0)
!20 = !DIEnumerator(name: "BTL_MENU_ITEM_RESULT", value: 1)
!21 = !DIEnumerator(name: "BTL_MENU_ITEM_BACK", value: 2)
!22 = !DIEnumerator(name: "BTL_MENU_ITEM_SKILLS", value: 3)
!23 = !DIEnumerator(name: "BTL_MENU_ITEM_CONTROLS", value: 4)
!24 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !16, line: 51, baseType: !17, size: 32, elements: !25)
!25 = !{!26, !27, !28, !29, !30}
!26 = !DIEnumerator(name: "BTL_MENU_STATE_OPEN", value: 0)
!27 = !DIEnumerator(name: "BTL_MENU_STATE_OPENING", value: 1)
!28 = !DIEnumerator(name: "BTL_MENU_STATE_CLOSE", value: 2)
!29 = !DIEnumerator(name: "BTL_MENU_STATE_CLOSING", value: 3)
!30 = !DIEnumerator(name: "BTL_MENU_STATE_ACTIVE", value: 4)
!31 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !16, line: 44, baseType: !17, size: 32, elements: !32)
!32 = !{!33, !34, !35}
!33 = !DIEnumerator(name: "BTL_MENU_MODE_TOGGLE", value: 0)
!34 = !DIEnumerator(name: "BTL_MENU_MODE_RADIO", value: 1)
!35 = !DIEnumerator(name: "BTL_MENU_MODE_SINGLE", value: 2)
!36 = !{!37, !39, !41, !44, !47, !45, !10, !48, !102, !43}
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !8, line: 20, baseType: !38)
!38 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !8, line: 19, baseType: !40)
!40 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !17)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !46)
!46 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!49 = !DISubroutineType(types: !50)
!50 = !{!10, !51}
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuEvent", file: !16, line: 30, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuEvent", file: !16, line: 24, size: 160, elements: !54)
!54 = !{!55, !98, !99, !100, !101}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "menu", scope: !53, file: !16, line: 25, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenu", file: !16, line: 21, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenu", file: !16, line: 74, size: 416, elements: !59)
!59 = !{!60, !83, !84, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !58, file: !16, line: 75, baseType: !61, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuItem", file: !16, line: 72, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuItem", file: !16, line: 59, size: 384, elements: !64)
!64 = !{!65, !71, !72, !73, !75, !76, !77, !78, !79, !80, !81, !82}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !63, file: !16, line: 60, baseType: !66, size: 32)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 32, elements: !69)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !8, line: 15, baseType: !68)
!68 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!69 = !{!70}
!70 = !DISubrange(count: 2)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !63, file: !16, line: 61, baseType: !10, size: 32, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !63, file: !16, line: 62, baseType: !56, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !63, file: !16, line: 63, baseType: !74, size: 32, offset: 96)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuFunc", file: !16, line: 32, baseType: !48)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !63, file: !16, line: 64, baseType: !10, size: 32, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !63, file: !16, line: 65, baseType: !10, size: 32, offset: 160)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !63, file: !16, line: 66, baseType: !10, size: 32, offset: 192)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "disabled", scope: !63, file: !16, line: 67, baseType: !10, size: 32, offset: 224)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !63, file: !16, line: 68, baseType: !10, size: 32, offset: 256)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "called", scope: !63, file: !16, line: 69, baseType: !10, size: 32, offset: 288)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !63, file: !16, line: 70, baseType: !10, size: 32, offset: 320)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "picked", scope: !63, file: !16, line: 71, baseType: !10, size: 32, offset: 352)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !58, file: !16, line: 76, baseType: !10, size: 32, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !58, file: !16, line: 77, baseType: !85, size: 32, offset: 64)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !8, line: 21, baseType: !86)
!86 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "padX", scope: !58, file: !16, line: 78, baseType: !67, size: 16, offset: 96)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "padY", scope: !58, file: !16, line: 79, baseType: !67, size: 16, offset: 112)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !58, file: !16, line: 80, baseType: !10, size: 32, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !58, file: !16, line: 81, baseType: !10, size: 32, offset: 160)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !58, file: !16, line: 82, baseType: !10, size: 32, offset: 192)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !58, file: !16, line: 83, baseType: !10, size: 32, offset: 224)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !58, file: !16, line: 84, baseType: !85, size: 32, offset: 256)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !58, file: !16, line: 85, baseType: !85, size: 32, offset: 288)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "dw", scope: !58, file: !16, line: 86, baseType: !85, size: 32, offset: 320)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "dh", scope: !58, file: !16, line: 87, baseType: !85, size: 32, offset: 352)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !58, file: !16, line: 88, baseType: !10, size: 32, offset: 384)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !53, file: !16, line: 26, baseType: !10, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !53, file: !16, line: 27, baseType: !10, size: 32, offset: 64)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !53, file: !16, line: 28, baseType: !10, size: 32, offset: 96)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !53, file: !16, line: 29, baseType: !10, size: 32, offset: 128)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTexFile", file: !16, line: 105, baseType: !104)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTexFile", file: !16, line: 102, size: 160, elements: !105)
!105 = !{!106, !110}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !104, file: !16, line: 103, baseType: !107, size: 128)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 128, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 16)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !104, file: !16, line: 104, baseType: !111, size: 32, offset: 128)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTex", file: !16, line: 99, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTex", file: !16, line: 92, size: 512, elements: !114)
!114 = !{!115, !119, !120, !121, !125, !126}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !113, file: !16, line: 93, baseType: !116, size: 256)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 256, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !113, file: !16, line: 94, baseType: !10, size: 32, offset: 256)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !113, file: !16, line: 95, baseType: !10, size: 32, offset: 288)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !113, file: !16, line: 96, baseType: !122, size: 64, offset: 320)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 64, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 8)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !113, file: !16, line: 97, baseType: !37, size: 64, offset: 384)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !113, file: !16, line: 98, baseType: !122, size: 64, offset: 448)
!127 = !{!128, !135, !0, !140, !145, !150, !155, !160, !162, !167, !172, !177, !180, !185, !187, !192, !194, !196, !201, !206, !208, !210, !212, !215, !217, !219, !222, !224, !226, !228, !230, !232, !234, !236, !241, !243, !245, !257, !262, !264, !266, !268, !270, !272, !274, !276}
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(name: "from", scope: !2, file: !3, line: 344, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 216, elements: !133)
!131 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !132)
!132 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!133 = !{!134}
!134 = !DISubrange(count: 27)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "to", scope: !2, file: !3, line: 345, type: !137, isLocal: true, isDefinition: true)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 184, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 23)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !3, line: 720, type: !142, isLocal: true, isDefinition: true)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 104, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 13)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !3, line: 720, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 48, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 6)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !3, line: 720, type: !152, isLocal: true, isDefinition: true)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 56, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 7)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !3, line: 868, type: !157, isLocal: true, isDefinition: true)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 176, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 22)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "sEsenciaPauseSkin", scope: !12, file: !3, line: 78, type: !10, isLocal: true, isDefinition: true)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !3, line: 534, type: !164, isLocal: true, isDefinition: true)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 72, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 9)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !3, line: 534, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 80, elements: !170)
!170 = !{!171}
!171 = !DISubrange(count: 10)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !3, line: 535, type: !174, isLocal: true, isDefinition: true)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 96, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 12)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !3, line: 535, type: !179, isLocal: true, isDefinition: true)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 128, elements: !108)
!180 = !DIGlobalVariableExpression(var: !181, expr: !DIExpression())
!181 = distinct !DIGlobalVariable(scope: null, file: !3, line: 536, type: !182, isLocal: true, isDefinition: true)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 136, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 17)
!185 = !DIGlobalVariableExpression(var: !186, expr: !DIExpression())
!186 = distinct !DIGlobalVariable(scope: null, file: !3, line: 536, type: !182, isLocal: true, isDefinition: true)
!187 = !DIGlobalVariableExpression(var: !188, expr: !DIExpression())
!188 = distinct !DIGlobalVariable(scope: null, file: !3, line: 536, type: !189, isLocal: true, isDefinition: true)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 160, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 20)
!192 = !DIGlobalVariableExpression(var: !193, expr: !DIExpression())
!193 = distinct !DIGlobalVariable(scope: null, file: !3, line: 536, type: !182, isLocal: true, isDefinition: true)
!194 = !DIGlobalVariableExpression(var: !195, expr: !DIExpression())
!195 = distinct !DIGlobalVariable(scope: null, file: !3, line: 539, type: !189, isLocal: true, isDefinition: true)
!196 = !DIGlobalVariableExpression(var: !197, expr: !DIExpression())
!197 = distinct !DIGlobalVariable(scope: null, file: !3, line: 496, type: !198, isLocal: true, isDefinition: true)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 32, elements: !199)
!199 = !{!200}
!200 = !DISubrange(count: 4)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !3, line: 496, type: !203, isLocal: true, isDefinition: true)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 24, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 3)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !3, line: 496, type: !152, isLocal: true, isDefinition: true)
!208 = !DIGlobalVariableExpression(var: !209, expr: !DIExpression())
!209 = distinct !DIGlobalVariable(scope: null, file: !3, line: 496, type: !174, isLocal: true, isDefinition: true)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(scope: null, file: !3, line: 496, type: !152, isLocal: true, isDefinition: true)
!212 = !DIGlobalVariableExpression(var: !213, expr: !DIExpression())
!213 = distinct !DIGlobalVariable(scope: null, file: !3, line: 497, type: !214, isLocal: true, isDefinition: true)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 216, elements: !133)
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !3, line: 497, type: !189, isLocal: true, isDefinition: true)
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !3, line: 498, type: !157, isLocal: true, isDefinition: true)
!219 = !DIGlobalVariableExpression(var: !220, expr: !DIExpression())
!220 = distinct !DIGlobalVariable(scope: null, file: !3, line: 498, type: !221, isLocal: true, isDefinition: true)
!221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 64, elements: !123)
!222 = !DIGlobalVariableExpression(var: !223, expr: !DIExpression())
!223 = distinct !DIGlobalVariable(scope: null, file: !3, line: 498, type: !164, isLocal: true, isDefinition: true)
!224 = !DIGlobalVariableExpression(var: !225, expr: !DIExpression())
!225 = distinct !DIGlobalVariable(scope: null, file: !3, line: 499, type: !179, isLocal: true, isDefinition: true)
!226 = !DIGlobalVariableExpression(var: !227, expr: !DIExpression())
!227 = distinct !DIGlobalVariable(scope: null, file: !3, line: 499, type: !169, isLocal: true, isDefinition: true)
!228 = !DIGlobalVariableExpression(var: !229, expr: !DIExpression())
!229 = distinct !DIGlobalVariable(scope: null, file: !3, line: 500, type: !179, isLocal: true, isDefinition: true)
!230 = !DIGlobalVariableExpression(var: !231, expr: !DIExpression())
!231 = distinct !DIGlobalVariable(scope: null, file: !3, line: 500, type: !174, isLocal: true, isDefinition: true)
!232 = !DIGlobalVariableExpression(var: !233, expr: !DIExpression())
!233 = distinct !DIGlobalVariable(scope: null, file: !3, line: 500, type: !174, isLocal: true, isDefinition: true)
!234 = !DIGlobalVariableExpression(var: !235, expr: !DIExpression())
!235 = distinct !DIGlobalVariable(scope: null, file: !3, line: 501, type: !174, isLocal: true, isDefinition: true)
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(scope: null, file: !3, line: 501, type: !238, isLocal: true, isDefinition: true)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 112, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 14)
!241 = !DIGlobalVariableExpression(var: !242, expr: !DIExpression())
!242 = distinct !DIGlobalVariable(scope: null, file: !3, line: 501, type: !174, isLocal: true, isDefinition: true)
!243 = !DIGlobalVariableExpression(var: !244, expr: !DIExpression())
!244 = distinct !DIGlobalVariable(scope: null, file: !3, line: 502, type: !142, isLocal: true, isDefinition: true)
!245 = !DIGlobalVariableExpression(var: !246, expr: !DIExpression())
!246 = distinct !DIGlobalVariable(name: "labels", scope: !247, file: !3, line: 495, type: !253, isLocal: true, isDefinition: true)
!247 = distinct !DISubprogram(name: "BtlMenu_EnglishLabel", scope: !3, file: !3, line: 494, type: !248, scopeLine: 494, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !251, keyInstructions: true)
!248 = !DISubroutineType(types: !249)
!249 = !{!250, !10}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!251 = !{!252}
!252 = !DILocalVariable(name: "index", arg: 1, scope: !247, file: !3, line: 494, type: !10)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 832, elements: !255)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 32)
!255 = !{!256}
!256 = !DISubrange(count: 26)
!257 = !DIGlobalVariableExpression(var: !258, expr: !DIExpression())
!258 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !259, isLocal: true, isDefinition: true)
!259 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 40, elements: !260)
!260 = !{!261}
!261 = !DISubrange(count: 5)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !203, isLocal: true, isDefinition: true)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !147, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !259, isLocal: true, isDefinition: true)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !259, isLocal: true, isDefinition: true)
!270 = !DIGlobalVariableExpression(var: !271, expr: !DIExpression())
!271 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !152, isLocal: true, isDefinition: true)
!272 = !DIGlobalVariableExpression(var: !273, expr: !DIExpression())
!273 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !259, isLocal: true, isDefinition: true)
!274 = !DIGlobalVariableExpression(var: !275, expr: !DIExpression())
!275 = distinct !DIGlobalVariable(scope: null, file: !3, line: 97, type: !147, isLocal: true, isDefinition: true)
!276 = !DIGlobalVariableExpression(var: !277, expr: !DIExpression())
!277 = distinct !DIGlobalVariable(name: "labels", scope: !278, file: !3, line: 96, type: !300, isLocal: true, isDefinition: true)
!278 = distinct !DISubprogram(name: "BtlText_EsenciaLine", scope: !3, file: !3, line: 81, type: !279, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !284, keyInstructions: true)
!279 = !DISubroutineType(types: !280)
!280 = !{null, !281, !282}
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 64)
!283 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!284 = !{!285, !286, !287, !291, !292, !297}
!285 = !DILocalVariable(name: "out", arg: 1, scope: !278, file: !3, line: 81, type: !281)
!286 = !DILocalVariable(name: "text", arg: 2, scope: !278, file: !3, line: 81, type: !282)
!287 = !DILocalVariable(name: "buffer", scope: !278, file: !3, line: 83, type: !288)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 2560, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 160)
!291 = !DILocalVariable(name: "n", scope: !278, file: !3, line: 84, type: !10)
!292 = !DILocalVariable(name: "end", scope: !293, file: !3, line: 87, type: !296)
!293 = distinct !DILexicalBlock(scope: !294, file: !3, line: 86, column: 27)
!294 = distinct !DILexicalBlock(scope: !295, file: !3, line: 86, column: 13)
!295 = distinct !DILexicalBlock(scope: !278, file: !3, line: 85, column: 68)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 32)
!297 = !DILocalVariable(name: "label", scope: !298, file: !3, line: 99, type: !254)
!298 = distinct !DILexicalBlock(scope: !299, file: !3, line: 94, column: 49)
!299 = distinct !DILexicalBlock(scope: !295, file: !3, line: 94, column: 13)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 256, elements: !301)
!301 = !{!70, !200}
!302 = !{!303, !304, !305, !308, !309}
!303 = !DILocalVariable(name: "n", arg: 1, scope: !2, file: !3, line: 341, type: !10)
!304 = !DILocalVariable(name: "s", scope: !2, file: !3, line: 348, type: !47)
!305 = !DILocalVariable(name: "t", scope: !306, file: !3, line: 351, type: !47)
!306 = distinct !DILexicalBlock(scope: !307, file: !3, line: 350, column: 23)
!307 = distinct !DILexicalBlock(scope: !2, file: !3, line: 350, column: 9)
!308 = !DILocalVariable(name: "i", scope: !306, file: !3, line: 352, type: !10)
!309 = !DILocalVariable(name: "d", scope: !310, file: !3, line: 357, type: !47)
!310 = distinct !DILexicalBlock(scope: !311, file: !3, line: 356, column: 40)
!311 = distinct !DILexicalBlock(scope: !306, file: !3, line: 356, column: 13)
!312 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 512, elements: !117)
!313 = !{i32 7, !"Dwarf Version", i32 4}
!314 = !{i32 2, !"Debug Info Version", i32 3}
!315 = !{i32 1, !"wchar_size", i32 2}
!316 = !{i32 8, !"PIC Level", i32 2}
!317 = !{i32 7, !"uwtable", i32 2}
!318 = !{i32 1, !"MaxTLSAlign", i32 65536}
!319 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!320 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!321 = distinct !DISubprogram(name: "BtlMenu_BeginDraw", scope: !3, file: !3, line: 182, type: !322, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !326, keyInstructions: true)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !324}
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!326 = !{!327}
!327 = !DILocalVariable(name: "pkt", arg: 1, scope: !321, file: !3, line: 182, type: !324)
!328 = !DILocation(line: 0, scope: !321)
!329 = !DILocation(line: 183, column: 12, scope: !321, atomGroup: 1, atomRank: 3)
!330 = !DILocation(line: 183, column: 12, scope: !321, atomGroup: 1, atomRank: 2)
!331 = !DILocation(line: 183, column: 10, scope: !321, atomGroup: 1, atomRank: 1)
!332 = !DILocation(line: 184, column: 5, scope: !321)
!333 = !DILocation(line: 185, column: 6, scope: !321)
!334 = !DILocation(line: 185, column: 15, scope: !321, atomGroup: 2, atomRank: 1)
!335 = !DILocation(line: 186, column: 6, scope: !321)
!336 = !DILocation(line: 186, column: 5, scope: !321)
!337 = !DILocation(line: 186, column: 15, scope: !321, atomGroup: 3, atomRank: 1)
!338 = !DILocation(line: 187, column: 10, scope: !321)
!339 = !DILocation(line: 187, column: 10, scope: !321, atomGroup: 4, atomRank: 2)
!340 = !DILocation(line: 187, column: 10, scope: !321, atomGroup: 4, atomRank: 1)
!341 = !DILocation(line: 188, column: 15, scope: !321, atomGroup: 5, atomRank: 1)
!342 = !DILocation(line: 189, column: 6, scope: !321)
!343 = !DILocation(line: 189, column: 5, scope: !321)
!344 = !DILocation(line: 189, column: 15, scope: !321, atomGroup: 6, atomRank: 1)
!345 = !DILocation(line: 190, column: 10, scope: !321)
!346 = !DILocation(line: 190, column: 10, scope: !321, atomGroup: 7, atomRank: 2)
!347 = !DILocation(line: 190, column: 10, scope: !321, atomGroup: 7, atomRank: 1)
!348 = !DILocation(line: 191, column: 15, scope: !321, atomGroup: 8, atomRank: 1)
!349 = !DILocation(line: 192, column: 6, scope: !321)
!350 = !DILocation(line: 192, column: 5, scope: !321)
!351 = !DILocation(line: 192, column: 15, scope: !321, atomGroup: 9, atomRank: 1)
!352 = !DILocation(line: 193, column: 10, scope: !321)
!353 = !DILocation(line: 193, column: 10, scope: !321, atomGroup: 10, atomRank: 2)
!354 = !DILocation(line: 193, column: 10, scope: !321, atomGroup: 10, atomRank: 1)
!355 = !DILocation(line: 194, column: 1, scope: !321, atomGroup: 11, atomRank: 1)
!356 = !DISubprogram(name: "Dma_BeginDirect", scope: !3, file: !3, line: 40, type: !357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!357 = !DISubroutineType(types: !358)
!358 = !{!359}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!360 = !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !3, file: !3, line: 42, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!361 = distinct !DISubprogram(name: "BtlMenu_EndDraw", scope: !3, file: !3, line: 197, type: !322, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !362, keyInstructions: true)
!362 = !{!363}
!363 = !DILocalVariable(name: "pkt", arg: 1, scope: !361, file: !3, line: 197, type: !324)
!364 = !DILocation(line: 0, scope: !361)
!365 = !DILocation(line: 198, column: 19, scope: !361)
!366 = !DILocation(line: 198, column: 5, scope: !361)
!367 = !DILocation(line: 199, column: 1, scope: !361, atomGroup: 1, atomRank: 1)
!368 = !DISubprogram(name: "Dma_EndDirect", scope: !3, file: !3, line: 41, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !359}
!371 = distinct !DISubprogram(name: "BtlMenu_PutSprite", scope: !3, file: !3, line: 204, type: !372, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !374, keyInstructions: true)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !324, !10, !10, !10, !10, !10, !10, !10, !10, !43, !10, !10}
!374 = !{!375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!375 = !DILocalVariable(name: "pkt", arg: 1, scope: !371, file: !3, line: 204, type: !324)
!376 = !DILocalVariable(name: "x0", arg: 2, scope: !371, file: !3, line: 204, type: !10)
!377 = !DILocalVariable(name: "y0", arg: 3, scope: !371, file: !3, line: 204, type: !10)
!378 = !DILocalVariable(name: "x1", arg: 4, scope: !371, file: !3, line: 204, type: !10)
!379 = !DILocalVariable(name: "y1", arg: 5, scope: !371, file: !3, line: 204, type: !10)
!380 = !DILocalVariable(name: "u0", arg: 6, scope: !371, file: !3, line: 204, type: !10)
!381 = !DILocalVariable(name: "v0", arg: 7, scope: !371, file: !3, line: 204, type: !10)
!382 = !DILocalVariable(name: "u1", arg: 8, scope: !371, file: !3, line: 204, type: !10)
!383 = !DILocalVariable(name: "v1", arg: 9, scope: !371, file: !3, line: 204, type: !10)
!384 = !DILocalVariable(name: "color", arg: 10, scope: !371, file: !3, line: 204, type: !43)
!385 = !DILocalVariable(name: "tex", arg: 11, scope: !371, file: !3, line: 205, type: !10)
!386 = !DILocalVariable(name: "clut", arg: 12, scope: !371, file: !3, line: 205, type: !10)
!387 = !DILocation(line: 0, scope: !371)
!388 = !DILocation(line: 206, column: 8, scope: !371, atomGroup: 1, atomRank: 2)
!389 = !DILocation(line: 207, column: 8, scope: !371, atomGroup: 2, atomRank: 2)
!390 = !DILocation(line: 208, column: 8, scope: !371, atomGroup: 3, atomRank: 2)
!391 = !DILocation(line: 209, column: 8, scope: !371, atomGroup: 4, atomRank: 2)
!392 = !DILocation(line: 210, column: 6, scope: !371)
!393 = !DILocation(line: 210, column: 15, scope: !371, atomGroup: 5, atomRank: 1)
!394 = !DILocation(line: 211, column: 6, scope: !371)
!395 = !DILocation(line: 211, column: 5, scope: !371)
!396 = !DILocation(line: 211, column: 15, scope: !371, atomGroup: 6, atomRank: 1)
!397 = !DILocation(line: 212, column: 10, scope: !371)
!398 = !DILocation(line: 212, column: 10, scope: !371, atomGroup: 7, atomRank: 2)
!399 = !DILocation(line: 212, column: 10, scope: !371, atomGroup: 7, atomRank: 1)
!400 = !DILocation(line: 213, column: 15, scope: !371, atomGroup: 8, atomRank: 1)
!401 = !DILocation(line: 214, column: 6, scope: !371)
!402 = !DILocation(line: 214, column: 5, scope: !371)
!403 = !DILocation(line: 214, column: 15, scope: !371, atomGroup: 9, atomRank: 1)
!404 = !DILocation(line: 215, column: 10, scope: !371)
!405 = !DILocation(line: 215, column: 10, scope: !371, atomGroup: 10, atomRank: 2)
!406 = !DILocation(line: 215, column: 10, scope: !371, atomGroup: 10, atomRank: 1)
!407 = !DILocalVariable(name: "tex", arg: 1, scope: !408, file: !3, line: 300, type: !10)
!408 = distinct !DISubprogram(name: "BtlMenu_GetTex0", scope: !3, file: !3, line: 300, type: !409, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !411, keyInstructions: true)
!409 = !DISubroutineType(types: !410)
!410 = !{!37, !10, !10}
!411 = !{!407, !412, !413, !414, !415, !416, !417}
!412 = !DILocalVariable(name: "clut", arg: 2, scope: !408, file: !3, line: 300, type: !10)
!413 = !DILocalVariable(name: "c", scope: !408, file: !3, line: 301, type: !111)
!414 = !DILocalVariable(name: "t", scope: !408, file: !3, line: 302, type: !111)
!415 = !DILocalVariable(name: "cbp", scope: !408, file: !3, line: 303, type: !10)
!416 = !DILocalVariable(name: "tbp", scope: !408, file: !3, line: 304, type: !10)
!417 = !DILocalVariable(name: "tex0", scope: !408, file: !3, line: 305, type: !37)
!418 = !DILocation(line: 0, scope: !408, inlinedAt: !419)
!419 = distinct !DILocation(line: 216, column: 17, scope: !371)
!420 = !DILocation(line: 301, column: 44, scope: !408, inlinedAt: !419)
!421 = !DILocation(line: 301, column: 54, scope: !408, inlinedAt: !419)
!422 = !DILocation(line: 301, column: 59, scope: !408, inlinedAt: !419)
!423 = !DILocation(line: 301, column: 42, scope: !408, inlinedAt: !419, atomGroup: 1, atomRank: 2)
!424 = !DILocation(line: 302, column: 41, scope: !408, inlinedAt: !419, atomGroup: 2, atomRank: 2)
!425 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !419)
!426 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !419, atomGroup: 3, atomRank: 2)
!427 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !419)
!428 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !419, atomGroup: 4, atomRank: 2)
!429 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !419)
!430 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !419, atomGroup: 5, atomRank: 2)
!431 = !DILocation(line: 307, column: 23, scope: !408, inlinedAt: !419)
!432 = !DILocation(line: 307, column: 13, scope: !408, inlinedAt: !419)
!433 = !DILocation(line: 307, column: 33, scope: !408, inlinedAt: !419)
!434 = !DILocation(line: 308, column: 17, scope: !408, inlinedAt: !419)
!435 = !DILocation(line: 308, column: 13, scope: !408, inlinedAt: !419)
!436 = !DILocation(line: 309, column: 10, scope: !408, inlinedAt: !419, atomGroup: 8, atomRank: 2)
!437 = !DILocation(line: 216, column: 15, scope: !371, atomGroup: 11, atomRank: 1)
!438 = !DILocation(line: 217, column: 17, scope: !371)
!439 = !DILocation(line: 217, column: 28, scope: !371, atomGroup: 12, atomRank: 2)
!440 = !DILocation(line: 217, column: 6, scope: !371)
!441 = !DILocation(line: 217, column: 5, scope: !371)
!442 = !DILocation(line: 217, column: 15, scope: !371, atomGroup: 12, atomRank: 1)
!443 = !DILocation(line: 218, column: 10, scope: !371)
!444 = !DILocation(line: 218, column: 10, scope: !371, atomGroup: 13, atomRank: 2)
!445 = !DILocation(line: 218, column: 10, scope: !371, atomGroup: 13, atomRank: 1)
!446 = !DILocation(line: 219, column: 18, scope: !371)
!447 = !DILocation(line: 219, column: 26, scope: !371)
!448 = !DILocation(line: 219, column: 35, scope: !371)
!449 = !DILocation(line: 219, column: 43, scope: !371)
!450 = !DILocation(line: 219, column: 32, scope: !371, atomGroup: 14, atomRank: 2)
!451 = !DILocation(line: 219, column: 15, scope: !371, atomGroup: 14, atomRank: 1)
!452 = !DILocation(line: 220, column: 18, scope: !371)
!453 = !DILocation(line: 220, column: 26, scope: !371)
!454 = !DILocation(line: 220, column: 35, scope: !371)
!455 = !DILocation(line: 220, column: 43, scope: !371)
!456 = !DILocation(line: 220, column: 50, scope: !371, atomGroup: 15, atomRank: 2)
!457 = !DILocation(line: 220, column: 6, scope: !371)
!458 = !DILocation(line: 220, column: 5, scope: !371)
!459 = !DILocation(line: 220, column: 15, scope: !371, atomGroup: 15, atomRank: 1)
!460 = !DILocation(line: 221, column: 10, scope: !371)
!461 = !DILocation(line: 221, column: 10, scope: !371, atomGroup: 16, atomRank: 2)
!462 = !DILocation(line: 221, column: 10, scope: !371, atomGroup: 16, atomRank: 1)
!463 = !DILocation(line: 222, column: 18, scope: !371)
!464 = !DILocation(line: 222, column: 26, scope: !371)
!465 = !DILocation(line: 222, column: 35, scope: !371)
!466 = !DILocation(line: 222, column: 43, scope: !371)
!467 = !DILocation(line: 222, column: 32, scope: !371, atomGroup: 17, atomRank: 2)
!468 = !DILocation(line: 222, column: 15, scope: !371, atomGroup: 17, atomRank: 1)
!469 = !DILocation(line: 223, column: 18, scope: !371)
!470 = !DILocation(line: 223, column: 26, scope: !371)
!471 = !DILocation(line: 223, column: 35, scope: !371)
!472 = !DILocation(line: 223, column: 43, scope: !371)
!473 = !DILocation(line: 223, column: 50, scope: !371, atomGroup: 18, atomRank: 2)
!474 = !DILocation(line: 223, column: 6, scope: !371)
!475 = !DILocation(line: 223, column: 5, scope: !371)
!476 = !DILocation(line: 223, column: 15, scope: !371, atomGroup: 18, atomRank: 1)
!477 = !DILocation(line: 224, column: 10, scope: !371)
!478 = !DILocation(line: 224, column: 10, scope: !371, atomGroup: 19, atomRank: 2)
!479 = !DILocation(line: 224, column: 10, scope: !371, atomGroup: 19, atomRank: 1)
!480 = !DILocation(line: 225, column: 1, scope: !371, atomGroup: 20, atomRank: 1)
!481 = !DILocation(line: 0, scope: !408)
!482 = !DILocation(line: 301, column: 44, scope: !408)
!483 = !DILocation(line: 301, column: 54, scope: !408)
!484 = !DILocation(line: 301, column: 59, scope: !408)
!485 = !DILocation(line: 301, column: 42, scope: !408, atomGroup: 1, atomRank: 2)
!486 = !DILocation(line: 302, column: 41, scope: !408, atomGroup: 2, atomRank: 2)
!487 = !DILocation(line: 303, column: 18, scope: !408)
!488 = !DILocation(line: 303, column: 18, scope: !408, atomGroup: 3, atomRank: 2)
!489 = !DILocation(line: 304, column: 18, scope: !408)
!490 = !DILocation(line: 304, column: 18, scope: !408, atomGroup: 4, atomRank: 2)
!491 = !DILocation(line: 305, column: 19, scope: !408)
!492 = !DILocation(line: 305, column: 19, scope: !408, atomGroup: 5, atomRank: 2)
!493 = !DILocation(line: 307, column: 23, scope: !408)
!494 = !DILocation(line: 307, column: 13, scope: !408)
!495 = !DILocation(line: 307, column: 33, scope: !408)
!496 = !DILocation(line: 308, column: 17, scope: !408)
!497 = !DILocation(line: 308, column: 13, scope: !408)
!498 = !DILocation(line: 308, column: 10, scope: !408, atomGroup: 7, atomRank: 2)
!499 = !DILocation(line: 309, column: 10, scope: !408, atomGroup: 8, atomRank: 2)
!500 = !DILocation(line: 310, column: 5, scope: !408, atomGroup: 10, atomRank: 1)
!501 = distinct !DISubprogram(name: "BtlMenu_PutMirrored", scope: !3, file: !3, line: 229, type: !502, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !504, keyInstructions: true)
!502 = !DISubroutineType(types: !503)
!503 = !{null, !324, !10, !10, !10, !10, !43, !10, !10, !10}
!504 = !{!505, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515, !516, !517, !518, !519}
!505 = !DILocalVariable(name: "pkt", arg: 1, scope: !501, file: !3, line: 229, type: !324)
!506 = !DILocalVariable(name: "x0", arg: 2, scope: !501, file: !3, line: 229, type: !10)
!507 = !DILocalVariable(name: "x1", arg: 3, scope: !501, file: !3, line: 229, type: !10)
!508 = !DILocalVariable(name: "y0", arg: 4, scope: !501, file: !3, line: 229, type: !10)
!509 = !DILocalVariable(name: "y1", arg: 5, scope: !501, file: !3, line: 229, type: !10)
!510 = !DILocalVariable(name: "color", arg: 6, scope: !501, file: !3, line: 229, type: !43)
!511 = !DILocalVariable(name: "tex", arg: 7, scope: !501, file: !3, line: 229, type: !10)
!512 = !DILocalVariable(name: "clut", arg: 8, scope: !501, file: !3, line: 229, type: !10)
!513 = !DILocalVariable(name: "halves", arg: 9, scope: !501, file: !3, line: 229, type: !10)
!514 = !DILocalVariable(name: "hw", scope: !501, file: !3, line: 230, type: !10)
!515 = !DILocalVariable(name: "hh", scope: !501, file: !3, line: 231, type: !10)
!516 = !DILocalVariable(name: "cx", scope: !501, file: !3, line: 232, type: !10)
!517 = !DILocalVariable(name: "cy", scope: !501, file: !3, line: 233, type: !10)
!518 = !DILocalVariable(name: "w", scope: !501, file: !3, line: 234, type: !10)
!519 = !DILocalVariable(name: "h", scope: !501, file: !3, line: 235, type: !10)
!520 = !DILocation(line: 0, scope: !501)
!521 = !DILocation(line: 230, column: 18, scope: !501)
!522 = !DILocation(line: 230, column: 24, scope: !501, atomGroup: 1, atomRank: 2)
!523 = !DILocation(line: 231, column: 18, scope: !501)
!524 = !DILocation(line: 231, column: 24, scope: !501, atomGroup: 2, atomRank: 2)
!525 = !DILocation(line: 232, column: 17, scope: !501, atomGroup: 3, atomRank: 2)
!526 = !DILocation(line: 237, column: 8, scope: !501, atomGroup: 5, atomRank: 2)
!527 = !DILocation(line: 233, column: 17, scope: !501, atomGroup: 4, atomRank: 2)
!528 = !DILocation(line: 238, column: 8, scope: !501, atomGroup: 6, atomRank: 2)
!529 = !DILocation(line: 239, column: 6, scope: !501)
!530 = !DILocation(line: 239, column: 15, scope: !501, atomGroup: 7, atomRank: 1)
!531 = !DILocation(line: 240, column: 6, scope: !501)
!532 = !DILocation(line: 240, column: 5, scope: !501)
!533 = !DILocation(line: 240, column: 15, scope: !501, atomGroup: 8, atomRank: 1)
!534 = !DILocation(line: 241, column: 10, scope: !501)
!535 = !DILocation(line: 241, column: 10, scope: !501, atomGroup: 9, atomRank: 2)
!536 = !DILocation(line: 241, column: 10, scope: !501, atomGroup: 9, atomRank: 1)
!537 = !DILocation(line: 242, column: 15, scope: !501, atomGroup: 10, atomRank: 1)
!538 = !DILocation(line: 243, column: 6, scope: !501)
!539 = !DILocation(line: 243, column: 5, scope: !501)
!540 = !DILocation(line: 243, column: 15, scope: !501, atomGroup: 11, atomRank: 1)
!541 = !DILocation(line: 244, column: 10, scope: !501)
!542 = !DILocation(line: 244, column: 10, scope: !501, atomGroup: 12, atomRank: 2)
!543 = !DILocation(line: 244, column: 10, scope: !501, atomGroup: 12, atomRank: 1)
!544 = !DILocation(line: 0, scope: !408, inlinedAt: !545)
!545 = distinct !DILocation(line: 245, column: 17, scope: !501)
!546 = !DILocation(line: 301, column: 44, scope: !408, inlinedAt: !545)
!547 = !DILocation(line: 301, column: 54, scope: !408, inlinedAt: !545)
!548 = !DILocation(line: 301, column: 59, scope: !408, inlinedAt: !545)
!549 = !DILocation(line: 301, column: 42, scope: !408, inlinedAt: !545, atomGroup: 1, atomRank: 2)
!550 = !DILocation(line: 302, column: 41, scope: !408, inlinedAt: !545, atomGroup: 2, atomRank: 2)
!551 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !545)
!552 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !545, atomGroup: 3, atomRank: 2)
!553 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !545)
!554 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !545, atomGroup: 4, atomRank: 2)
!555 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !545)
!556 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !545, atomGroup: 5, atomRank: 2)
!557 = !DILocation(line: 307, column: 23, scope: !408, inlinedAt: !545)
!558 = !DILocation(line: 307, column: 13, scope: !408, inlinedAt: !545)
!559 = !DILocation(line: 307, column: 33, scope: !408, inlinedAt: !545)
!560 = !DILocation(line: 308, column: 17, scope: !408, inlinedAt: !545)
!561 = !DILocation(line: 308, column: 13, scope: !408, inlinedAt: !545)
!562 = !DILocation(line: 309, column: 10, scope: !408, inlinedAt: !545, atomGroup: 8, atomRank: 2)
!563 = !DILocation(line: 245, column: 15, scope: !501, atomGroup: 13, atomRank: 1)
!564 = !DILocation(line: 246, column: 17, scope: !501)
!565 = !DILocation(line: 246, column: 28, scope: !501, atomGroup: 14, atomRank: 2)
!566 = !DILocation(line: 246, column: 6, scope: !501)
!567 = !DILocation(line: 246, column: 5, scope: !501)
!568 = !DILocation(line: 246, column: 15, scope: !501, atomGroup: 14, atomRank: 1)
!569 = !DILocation(line: 247, column: 10, scope: !501)
!570 = !DILocation(line: 247, column: 10, scope: !501, atomGroup: 15, atomRank: 2)
!571 = !DILocation(line: 247, column: 10, scope: !501, atomGroup: 15, atomRank: 1)
!572 = !DILocation(line: 248, column: 16, scope: !573, atomGroup: 16, atomRank: 2)
!573 = distinct !DILexicalBlock(scope: !501, file: !3, line: 248, column: 9)
!574 = !DILocation(line: 248, column: 16, scope: !573, atomGroup: 16, atomRank: 1)
!575 = !DILocation(line: 249, column: 19, scope: !576, atomGroup: 17, atomRank: 1)
!576 = distinct !DILexicalBlock(scope: !573, file: !3, line: 248, column: 22)
!577 = !DILocation(line: 250, column: 10, scope: !576)
!578 = !DILocation(line: 250, column: 9, scope: !576)
!579 = !DILocation(line: 250, column: 19, scope: !576, atomGroup: 18, atomRank: 1)
!580 = !DILocation(line: 251, column: 14, scope: !576)
!581 = !DILocation(line: 251, column: 14, scope: !576, atomGroup: 19, atomRank: 2)
!582 = !DILocation(line: 251, column: 14, scope: !576, atomGroup: 19, atomRank: 1)
!583 = !DILocation(line: 252, column: 16, scope: !576, atomGroup: 20, atomRank: 2)
!584 = !DILocation(line: 253, column: 16, scope: !576, atomGroup: 21, atomRank: 2)
!585 = !DILocation(line: 254, column: 19, scope: !576, atomGroup: 22, atomRank: 1)
!586 = !DILocation(line: 255, column: 22, scope: !576)
!587 = !DILocation(line: 255, column: 37, scope: !576)
!588 = !DILocation(line: 255, column: 46, scope: !576)
!589 = !DILocation(line: 255, column: 61, scope: !576)
!590 = !DILocation(line: 255, column: 68, scope: !576, atomGroup: 23, atomRank: 2)
!591 = !DILocation(line: 255, column: 10, scope: !576)
!592 = !DILocation(line: 255, column: 9, scope: !576)
!593 = !DILocation(line: 255, column: 19, scope: !576, atomGroup: 23, atomRank: 1)
!594 = !DILocation(line: 256, column: 14, scope: !576)
!595 = !DILocation(line: 256, column: 14, scope: !576, atomGroup: 24, atomRank: 2)
!596 = !DILocation(line: 256, column: 14, scope: !576, atomGroup: 24, atomRank: 1)
!597 = !DILocation(line: 257, column: 22, scope: !576)
!598 = !DILocation(line: 257, column: 29, scope: !576)
!599 = !DILocation(line: 257, column: 38, scope: !576)
!600 = !DILocation(line: 257, column: 45, scope: !576)
!601 = !DILocation(line: 257, column: 35, scope: !576, atomGroup: 25, atomRank: 2)
!602 = !DILocation(line: 257, column: 19, scope: !576, atomGroup: 25, atomRank: 1)
!603 = !DILocation(line: 258, column: 22, scope: !576)
!604 = !DILocation(line: 258, column: 30, scope: !576)
!605 = !DILocation(line: 258, column: 48, scope: !576)
!606 = !DILocation(line: 258, column: 39, scope: !576)
!607 = !DILocation(line: 258, column: 54, scope: !576)
!608 = !DILocation(line: 258, column: 61, scope: !576, atomGroup: 26, atomRank: 2)
!609 = !DILocation(line: 258, column: 10, scope: !576)
!610 = !DILocation(line: 258, column: 9, scope: !576)
!611 = !DILocation(line: 258, column: 19, scope: !576, atomGroup: 26, atomRank: 1)
!612 = !DILocation(line: 259, column: 14, scope: !576)
!613 = !DILocation(line: 259, column: 14, scope: !576, atomGroup: 27, atomRank: 2)
!614 = !DILocation(line: 259, column: 14, scope: !576, atomGroup: 27, atomRank: 1)
!615 = !DILocation(line: 260, column: 19, scope: !576, atomGroup: 28, atomRank: 1)
!616 = !DILocation(line: 261, column: 31, scope: !576)
!617 = !DILocation(line: 261, column: 22, scope: !576)
!618 = !DILocation(line: 261, column: 37, scope: !576)
!619 = !DILocation(line: 261, column: 68, scope: !576, atomGroup: 29, atomRank: 2)
!620 = !DILocation(line: 266, column: 5, scope: !576)
!621 = !DILocation(line: 267, column: 19, scope: !622, atomGroup: 34, atomRank: 1)
!622 = distinct !DILexicalBlock(scope: !573, file: !3, line: 266, column: 12)
!623 = !DILocation(line: 268, column: 10, scope: !622)
!624 = !DILocation(line: 268, column: 9, scope: !622)
!625 = !DILocation(line: 268, column: 19, scope: !622, atomGroup: 35, atomRank: 1)
!626 = !DILocation(line: 269, column: 14, scope: !622)
!627 = !DILocation(line: 269, column: 14, scope: !622, atomGroup: 36, atomRank: 2)
!628 = !DILocation(line: 269, column: 14, scope: !622, atomGroup: 36, atomRank: 1)
!629 = !DILocation(line: 272, column: 19, scope: !622, atomGroup: 39, atomRank: 1)
!630 = !DILocation(line: 273, column: 22, scope: !622)
!631 = !DILocation(line: 273, column: 36, scope: !622)
!632 = !DILocation(line: 273, column: 45, scope: !622)
!633 = !DILocation(line: 273, column: 59, scope: !622)
!634 = !DILocation(line: 273, column: 66, scope: !622, atomGroup: 40, atomRank: 2)
!635 = !DILocation(line: 273, column: 10, scope: !622)
!636 = !DILocation(line: 273, column: 9, scope: !622)
!637 = !DILocation(line: 273, column: 19, scope: !622, atomGroup: 40, atomRank: 1)
!638 = !DILocation(line: 274, column: 14, scope: !622)
!639 = !DILocation(line: 274, column: 14, scope: !622, atomGroup: 41, atomRank: 2)
!640 = !DILocation(line: 274, column: 14, scope: !622, atomGroup: 41, atomRank: 1)
!641 = !DILocation(line: 275, column: 22, scope: !622)
!642 = !DILocation(line: 275, column: 29, scope: !622)
!643 = !DILocation(line: 275, column: 38, scope: !622)
!644 = !DILocation(line: 275, column: 45, scope: !622)
!645 = !DILocation(line: 275, column: 35, scope: !622, atomGroup: 42, atomRank: 2)
!646 = !DILocation(line: 275, column: 19, scope: !622, atomGroup: 42, atomRank: 1)
!647 = !DILocation(line: 276, column: 22, scope: !622)
!648 = !DILocation(line: 276, column: 30, scope: !622)
!649 = !DILocation(line: 276, column: 39, scope: !622)
!650 = !DILocation(line: 276, column: 47, scope: !622)
!651 = !DILocation(line: 276, column: 54, scope: !622, atomGroup: 43, atomRank: 2)
!652 = !DILocation(line: 276, column: 10, scope: !622)
!653 = !DILocation(line: 276, column: 9, scope: !622)
!654 = !DILocation(line: 276, column: 19, scope: !622, atomGroup: 43, atomRank: 1)
!655 = !DILocation(line: 277, column: 14, scope: !622)
!656 = !DILocation(line: 277, column: 14, scope: !622, atomGroup: 44, atomRank: 2)
!657 = !DILocation(line: 277, column: 14, scope: !622, atomGroup: 44, atomRank: 1)
!658 = !DILocation(line: 278, column: 19, scope: !622, atomGroup: 45, atomRank: 1)
!659 = !DILocation(line: 279, column: 31, scope: !622)
!660 = !DILocation(line: 279, column: 22, scope: !622)
!661 = !DILocation(line: 279, column: 36, scope: !622)
!662 = !DILocation(line: 279, column: 66, scope: !622, atomGroup: 46, atomRank: 2)
!663 = !DILocation(line: 279, column: 10, scope: !622)
!664 = !DILocation(line: 279, column: 9, scope: !622)
!665 = !DILocation(line: 279, column: 19, scope: !622, atomGroup: 46, atomRank: 1)
!666 = !DILocation(line: 280, column: 14, scope: !622)
!667 = !DILocation(line: 280, column: 14, scope: !622, atomGroup: 47, atomRank: 2)
!668 = !DILocation(line: 280, column: 14, scope: !622, atomGroup: 47, atomRank: 1)
!669 = !DILocation(line: 281, column: 19, scope: !622, atomGroup: 48, atomRank: 1)
!670 = !DILocation(line: 282, column: 10, scope: !622)
!671 = !DILocation(line: 282, column: 9, scope: !622)
!672 = !DILocation(line: 282, column: 19, scope: !622, atomGroup: 49, atomRank: 1)
!673 = !DILocation(line: 283, column: 14, scope: !622)
!674 = !DILocation(line: 283, column: 14, scope: !622, atomGroup: 50, atomRank: 2)
!675 = !DILocation(line: 283, column: 14, scope: !622, atomGroup: 50, atomRank: 1)
!676 = !DILocation(line: 284, column: 19, scope: !622, atomGroup: 51, atomRank: 1)
!677 = !DILocation(line: 285, column: 54, scope: !622)
!678 = !DILocation(line: 285, column: 45, scope: !622)
!679 = !DILocation(line: 285, column: 59, scope: !622)
!680 = !DILocation(line: 285, column: 66, scope: !622, atomGroup: 52, atomRank: 2)
!681 = !DILocation(line: 285, column: 10, scope: !622)
!682 = !DILocation(line: 285, column: 9, scope: !622)
!683 = !DILocation(line: 285, column: 19, scope: !622, atomGroup: 52, atomRank: 1)
!684 = !DILocation(line: 286, column: 14, scope: !622)
!685 = !DILocation(line: 286, column: 14, scope: !622, atomGroup: 53, atomRank: 2)
!686 = !DILocation(line: 286, column: 14, scope: !622, atomGroup: 53, atomRank: 1)
!687 = !DILocation(line: 287, column: 19, scope: !622, atomGroup: 54, atomRank: 1)
!688 = !DILocation(line: 288, column: 10, scope: !622)
!689 = !DILocation(line: 288, column: 9, scope: !622)
!690 = !DILocation(line: 288, column: 19, scope: !622, atomGroup: 55, atomRank: 1)
!691 = !DILocation(line: 289, column: 14, scope: !622)
!692 = !DILocation(line: 289, column: 14, scope: !622, atomGroup: 56, atomRank: 2)
!693 = !DILocation(line: 289, column: 14, scope: !622, atomGroup: 56, atomRank: 1)
!694 = !DILocation(line: 290, column: 19, scope: !622, atomGroup: 57, atomRank: 1)
!695 = !DILocation(line: 291, column: 66, scope: !622, atomGroup: 58, atomRank: 2)
!696 = !DILocation(line: 0, scope: !573)
!697 = !DILocation(line: 297, column: 1, scope: !501, atomGroup: 63, atomRank: 1)
!698 = distinct !DISubprogram(name: "BtlMenu_UploadTex", scope: !3, file: !3, line: 314, type: !699, scopeLine: 314, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!699 = !DISubroutineType(types: !700)
!700 = !{null}
!701 = !DILocation(line: 315, column: 23, scope: !698)
!702 = !DILocation(line: 315, column: 33, scope: !698)
!703 = !DILocation(line: 315, column: 5, scope: !698)
!704 = !DILocation(line: 316, column: 1, scope: !698, atomGroup: 1, atomRank: 1)
!705 = !DISubprogram(name: "TexFile_UploadAll", scope: !3, file: !3, line: 43, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{null, !708, !10, !10}
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!709 = distinct !DISubprogram(name: "BtlMenu_GetDefaultPadType", scope: !3, file: !3, line: 319, type: !710, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!710 = !DISubroutineType(types: !711)
!711 = !{!10}
!712 = !DILocation(line: 320, column: 5, scope: !709, atomGroup: 1, atomRank: 1)
!713 = distinct !DISubprogram(name: "BtlMenu_IsSkillList", scope: !3, file: !3, line: 324, type: !714, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !717, keyInstructions: true)
!714 = !DISubroutineType(types: !715)
!715 = !{!10, !716}
!716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!717 = !{!718}
!718 = !DILocalVariable(name: "menu", arg: 1, scope: !713, file: !3, line: 324, type: !716)
!719 = !DILocation(line: 0, scope: !713)
!720 = !DILocation(line: 325, column: 18, scope: !713)
!721 = !DILocation(line: 325, column: 25, scope: !713)
!722 = !DILocation(line: 325, column: 30, scope: !713, atomGroup: 1, atomRank: 3)
!723 = !DILocation(line: 325, column: 30, scope: !713, atomGroup: 1, atomRank: 2)
!724 = !DILocation(line: 325, column: 5, scope: !713, atomGroup: 1, atomRank: 1)
!725 = distinct !DISubprogram(name: "BtlMenu_IsControls", scope: !3, file: !3, line: 329, type: !714, scopeLine: 329, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !726, keyInstructions: true)
!726 = !{!727}
!727 = !DILocalVariable(name: "menu", arg: 1, scope: !725, file: !3, line: 329, type: !716)
!728 = !DILocation(line: 0, scope: !725)
!729 = !DILocation(line: 330, column: 18, scope: !725)
!730 = !DILocation(line: 330, column: 25, scope: !725)
!731 = !DILocation(line: 330, column: 30, scope: !725, atomGroup: 1, atomRank: 3)
!732 = !DILocation(line: 330, column: 30, scope: !725, atomGroup: 1, atomRank: 2)
!733 = !DILocation(line: 330, column: 5, scope: !725, atomGroup: 1, atomRank: 1)
!734 = distinct !DISubprogram(name: "BtlMenu_GetText", scope: !3, file: !3, line: 334, type: !4, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !735, keyInstructions: true)
!735 = !{!736, !737}
!736 = !DILocalVariable(name: "n", arg: 1, scope: !734, file: !3, line: 334, type: !10)
!737 = !DILocalVariable(name: "file", scope: !734, file: !3, line: 335, type: !42)
!738 = !DILocation(line: 0, scope: !734)
!739 = !DILocation(line: 335, column: 97, scope: !734)
!740 = !DILocation(line: 335, column: 33, scope: !734)
!741 = !DILocation(line: 335, column: 33, scope: !734, atomGroup: 1, atomRank: 2)
!742 = !DILocation(line: 337, column: 43, scope: !734)
!743 = !DILocation(line: 337, column: 51, scope: !734)
!744 = !DILocation(line: 337, column: 41, scope: !734, atomGroup: 3, atomRank: 3)
!745 = !DILocation(line: 337, column: 12, scope: !734, atomGroup: 3, atomRank: 2)
!746 = !DILocation(line: 337, column: 5, scope: !734, atomGroup: 3, atomRank: 1)
!747 = !DILocation(line: 0, scope: !2)
!748 = !DILocation(line: 0, scope: !734, inlinedAt: !749)
!749 = distinct !DILocation(line: 348, column: 30, scope: !2)
!750 = !DILocation(line: 335, column: 97, scope: !734, inlinedAt: !749)
!751 = !DILocation(line: 335, column: 33, scope: !734, inlinedAt: !749)
!752 = !DILocation(line: 335, column: 33, scope: !734, inlinedAt: !749, atomGroup: 1, atomRank: 2)
!753 = !DILocation(line: 337, column: 43, scope: !734, inlinedAt: !749)
!754 = !DILocation(line: 337, column: 51, scope: !734, inlinedAt: !749)
!755 = !DILocation(line: 337, column: 41, scope: !734, inlinedAt: !749, atomGroup: 3, atomRank: 3)
!756 = !DILocation(line: 337, column: 12, scope: !734, inlinedAt: !749, atomGroup: 3, atomRank: 2)
!757 = !DILocation(line: 350, column: 9, scope: !307)
!758 = !DILocation(line: 350, column: 9, scope: !307, atomGroup: 2, atomRank: 2)
!759 = !DILocation(line: 350, column: 9, scope: !307, atomGroup: 2, atomRank: 1)
!760 = !DILocation(line: 351, column: 34, scope: !306)
!761 = !DILocation(line: 351, column: 37, scope: !306, atomGroup: 4, atomRank: 2)
!762 = !DILocation(line: 351, column: 34, scope: !306, atomGroup: 4, atomRank: 1)
!763 = !DILocation(line: 0, scope: !306)
!764 = !DILocation(line: 354, column: 37, scope: !765)
!765 = distinct !DILexicalBlock(scope: !306, file: !3, line: 354, column: 9)
!766 = !DILocation(line: 354, column: 42, scope: !765)
!767 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 7, atomRank: 1)
!768 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 135, atomRank: 1)
!769 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 138, atomRank: 1)
!770 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 141, atomRank: 1)
!771 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 144, atomRank: 1)
!772 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 147, atomRank: 1)
!773 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 150, atomRank: 1)
!774 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 153, atomRank: 1)
!775 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 156, atomRank: 1)
!776 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 159, atomRank: 1)
!777 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 162, atomRank: 1)
!778 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 165, atomRank: 1)
!779 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 168, atomRank: 1)
!780 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 171, atomRank: 1)
!781 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 174, atomRank: 1)
!782 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 177, atomRank: 1)
!783 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 180, atomRank: 1)
!784 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 183, atomRank: 1)
!785 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 186, atomRank: 1)
!786 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 189, atomRank: 1)
!787 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 192, atomRank: 1)
!788 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 195, atomRank: 1)
!789 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 198, atomRank: 1)
!790 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 201, atomRank: 1)
!791 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 204, atomRank: 1)
!792 = !DILocation(line: 354, column: 9, scope: !306, atomGroup: 207, atomRank: 1)
!793 = !DILocation(line: 356, column: 29, scope: !311)
!794 = !DILocation(line: 356, column: 34, scope: !311, atomGroup: 11, atomRank: 2)
!795 = !DILocation(line: 356, column: 26, scope: !311, atomGroup: 11, atomRank: 1)
!796 = !DILocation(line: 0, scope: !310)
!797 = !DILocation(line: 359, column: 20, scope: !798, atomGroup: 13, atomRank: 1)
!798 = distinct !DILexicalBlock(scope: !310, file: !3, line: 359, column: 17)
!799 = !DILocation(line: 360, column: 22, scope: !800, atomGroup: 14, atomRank: 1)
!800 = distinct !DILexicalBlock(scope: !798, file: !3, line: 359, column: 31)
!801 = !DILocation(line: 361, column: 13, scope: !800)
!802 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 19, atomRank: 1)
!803 = distinct !DILexicalBlock(scope: !804, file: !3, line: 362, column: 42)
!804 = distinct !DILexicalBlock(scope: !310, file: !3, line: 362, column: 13)
!805 = !DILocation(line: 363, column: 17, scope: !803)
!806 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 210, atomRank: 1)
!807 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 214, atomRank: 1)
!808 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 218, atomRank: 1)
!809 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 222, atomRank: 1)
!810 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 226, atomRank: 1)
!811 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 230, atomRank: 1)
!812 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 234, atomRank: 1)
!813 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 238, atomRank: 1)
!814 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 242, atomRank: 1)
!815 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 246, atomRank: 1)
!816 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 250, atomRank: 1)
!817 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 254, atomRank: 1)
!818 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 258, atomRank: 1)
!819 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 262, atomRank: 1)
!820 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 266, atomRank: 1)
!821 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 270, atomRank: 1)
!822 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 274, atomRank: 1)
!823 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 278, atomRank: 1)
!824 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 282, atomRank: 1)
!825 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 286, atomRank: 1)
!826 = !DILocation(line: 363, column: 22, scope: !803, atomGroup: 290, atomRank: 1)
!827 = !DILocation(line: 365, column: 13, scope: !310)
!828 = !DILocation(line: 365, column: 18, scope: !310, atomGroup: 22, atomRank: 1)
!829 = !DILocation(line: 373, column: 1, scope: !2, atomGroup: 25, atomRank: 1)
!830 = distinct !DISubprogram(name: "BtlMenu_GetControlsText", scope: !3, file: !3, line: 376, type: !831, scopeLine: 376, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !833, keyInstructions: true)
!831 = !DISubroutineType(types: !832)
!832 = !{!6, !10, !10}
!833 = !{!834, !835, !836}
!834 = !DILocalVariable(name: "padType", arg: 1, scope: !830, file: !3, line: 376, type: !10)
!835 = !DILocalVariable(name: "config", arg: 2, scope: !830, file: !3, line: 376, type: !10)
!836 = !DILocalVariable(name: "base", scope: !830, file: !3, line: 377, type: !10)
!837 = !DILocation(line: 0, scope: !830)
!838 = !DILocation(line: 379, column: 17, scope: !839, atomGroup: 1, atomRank: 1)
!839 = distinct !DILexicalBlock(scope: !830, file: !3, line: 379, column: 9)
!840 = !DILocation(line: 0, scope: !734, inlinedAt: !841)
!841 = distinct !DILocation(line: 388, column: 12, scope: !830)
!842 = !DILocation(line: 335, column: 97, scope: !734, inlinedAt: !841)
!843 = !DILocation(line: 335, column: 33, scope: !734, inlinedAt: !841)
!844 = !DILocation(line: 335, column: 33, scope: !734, inlinedAt: !841, atomGroup: 1, atomRank: 2)
!845 = !DILocation(line: 337, column: 43, scope: !734, inlinedAt: !841)
!846 = !DILocation(line: 337, column: 51, scope: !734, inlinedAt: !841)
!847 = !DILocation(line: 337, column: 41, scope: !734, inlinedAt: !841, atomGroup: 3, atomRank: 3)
!848 = !DILocation(line: 337, column: 12, scope: !734, inlinedAt: !841, atomGroup: 3, atomRank: 2)
!849 = !DILocation(line: 388, column: 5, scope: !830, atomGroup: 9, atomRank: 1)
!850 = distinct !DISubprogram(name: "BtlMenu_FindItem", scope: !3, file: !3, line: 392, type: !851, scopeLine: 392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !854, keyInstructions: true)
!851 = !DISubroutineType(types: !852)
!852 = !{!853, !716, !10}
!853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!854 = !{!855, !856, !857, !858}
!855 = !DILocalVariable(name: "menu", arg: 1, scope: !850, file: !3, line: 392, type: !716)
!856 = !DILocalVariable(name: "id", arg: 2, scope: !850, file: !3, line: 392, type: !10)
!857 = !DILocalVariable(name: "found", scope: !850, file: !3, line: 393, type: !61)
!858 = !DILocalVariable(name: "i", scope: !850, file: !3, line: 394, type: !10)
!859 = !DILocation(line: 0, scope: !850)
!860 = !DILocation(line: 396, column: 19, scope: !861, atomGroup: 294, atomRank: 1)
!861 = distinct !DILexicalBlock(scope: !850, file: !3, line: 396, column: 5)
!862 = !DILocation(line: 396, column: 5, scope: !850, atomGroup: 295, atomRank: 1)
!863 = !DILocation(line: 397, column: 19, scope: !864)
!864 = distinct !DILexicalBlock(scope: !865, file: !3, line: 397, column: 13)
!865 = distinct !DILexicalBlock(scope: !861, file: !3, line: 396, column: 39)
!866 = !DILocation(line: 397, column: 34, scope: !864)
!867 = !DILocation(line: 397, column: 16, scope: !864, atomGroup: 5, atomRank: 2)
!868 = !DILocation(line: 397, column: 16, scope: !864, atomGroup: 5, atomRank: 1)
!869 = !DILocation(line: 401, column: 28, scope: !870)
!870 = distinct !DILexicalBlock(scope: !865, file: !3, line: 401, column: 13)
!871 = !DILocation(line: 401, column: 32, scope: !870, atomGroup: 8, atomRank: 2)
!872 = !DILocation(line: 401, column: 32, scope: !870, atomGroup: 8, atomRank: 1)
!873 = !DILocation(line: 402, column: 38, scope: !874)
!874 = distinct !DILexicalBlock(scope: !870, file: !3, line: 401, column: 38)
!875 = !DILocation(line: 402, column: 21, scope: !874, atomGroup: 9, atomRank: 3)
!876 = !DILocation(line: 402, column: 21, scope: !874, atomGroup: 9, atomRank: 2)
!877 = !DILocation(line: 403, column: 23, scope: !878, atomGroup: 10, atomRank: 2)
!878 = distinct !DILexicalBlock(scope: !874, file: !3, line: 403, column: 17)
!879 = !DILocation(line: 403, column: 23, scope: !878, atomGroup: 10, atomRank: 1)
!880 = !DILocation(line: 396, column: 35, scope: !861, atomGroup: 12, atomRank: 2)
!881 = !DILocation(line: 396, column: 19, scope: !861, atomGroup: 3, atomRank: 1)
!882 = !DILocation(line: 396, column: 5, scope: !850, atomGroup: 4, atomRank: 1)
!883 = distinct !{!883, !884, !885}
!884 = !DILocation(line: 396, column: 5, scope: !850)
!885 = !DILocation(line: 407, column: 5, scope: !850)
!886 = !DILocation(line: 408, column: 12, scope: !850, atomGroup: 15, atomRank: 2)
!887 = !DILocation(line: 408, column: 5, scope: !850, atomGroup: 15, atomRank: 1)
!888 = distinct !DISubprogram(name: "BtlMenu_FindOwner", scope: !3, file: !3, line: 412, type: !889, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !891, keyInstructions: true)
!889 = !DISubroutineType(types: !890)
!890 = !{!716, !716, !10}
!891 = !{!892, !893, !894, !895}
!892 = !DILocalVariable(name: "menu", arg: 1, scope: !888, file: !3, line: 412, type: !716)
!893 = !DILocalVariable(name: "id", arg: 2, scope: !888, file: !3, line: 412, type: !10)
!894 = !DILocalVariable(name: "found", scope: !888, file: !3, line: 413, type: !56)
!895 = !DILocalVariable(name: "i", scope: !888, file: !3, line: 414, type: !10)
!896 = !DILocation(line: 0, scope: !888)
!897 = !DILocation(line: 416, column: 19, scope: !898, atomGroup: 296, atomRank: 1)
!898 = distinct !DILexicalBlock(scope: !888, file: !3, line: 416, column: 5)
!899 = !DILocation(line: 416, column: 5, scope: !888, atomGroup: 297, atomRank: 1)
!900 = !DILocation(line: 417, column: 19, scope: !901)
!901 = distinct !DILexicalBlock(scope: !902, file: !3, line: 417, column: 13)
!902 = distinct !DILexicalBlock(scope: !898, file: !3, line: 416, column: 39)
!903 = !DILocation(line: 417, column: 34, scope: !901)
!904 = !DILocation(line: 417, column: 16, scope: !901, atomGroup: 5, atomRank: 2)
!905 = !DILocation(line: 417, column: 16, scope: !901, atomGroup: 5, atomRank: 1)
!906 = !DILocation(line: 418, column: 21, scope: !907, atomGroup: 6, atomRank: 2)
!907 = distinct !DILexicalBlock(scope: !901, file: !3, line: 417, column: 38)
!908 = !DILocation(line: 419, column: 13, scope: !907, atomGroup: 7, atomRank: 1)
!909 = !DILocation(line: 421, column: 28, scope: !910)
!910 = distinct !DILexicalBlock(scope: !902, file: !3, line: 421, column: 13)
!911 = !DILocation(line: 421, column: 32, scope: !910, atomGroup: 8, atomRank: 2)
!912 = !DILocation(line: 421, column: 32, scope: !910, atomGroup: 8, atomRank: 1)
!913 = !DILocation(line: 422, column: 39, scope: !914)
!914 = distinct !DILexicalBlock(scope: !910, file: !3, line: 421, column: 38)
!915 = !DILocation(line: 422, column: 21, scope: !914, atomGroup: 9, atomRank: 3)
!916 = !DILocation(line: 422, column: 21, scope: !914, atomGroup: 9, atomRank: 2)
!917 = !DILocation(line: 423, column: 23, scope: !918, atomGroup: 10, atomRank: 2)
!918 = distinct !DILexicalBlock(scope: !914, file: !3, line: 423, column: 17)
!919 = !DILocation(line: 423, column: 23, scope: !918, atomGroup: 10, atomRank: 1)
!920 = !DILocation(line: 416, column: 35, scope: !898, atomGroup: 12, atomRank: 2)
!921 = !DILocation(line: 416, column: 19, scope: !898, atomGroup: 3, atomRank: 1)
!922 = !DILocation(line: 416, column: 5, scope: !888, atomGroup: 4, atomRank: 1)
!923 = distinct !{!923, !924, !925}
!924 = !DILocation(line: 416, column: 5, scope: !888)
!925 = !DILocation(line: 427, column: 5, scope: !888)
!926 = !DILocation(line: 428, column: 12, scope: !888, atomGroup: 15, atomRank: 2)
!927 = !DILocation(line: 428, column: 5, scope: !888, atomGroup: 15, atomRank: 1)
!928 = distinct !DISubprogram(name: "BtlMenu_GetWidth", scope: !3, file: !3, line: 433, type: !714, scopeLine: 433, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !929, keyInstructions: true)
!929 = !{!930, !931, !932, !933, !934}
!930 = !DILocalVariable(name: "menu", arg: 1, scope: !928, file: !3, line: 433, type: !716)
!931 = !DILocalVariable(name: "pad", scope: !928, file: !3, line: 434, type: !10)
!932 = !DILocalVariable(name: "w", scope: !928, file: !3, line: 435, type: !10)
!933 = !DILocalVariable(name: "i", scope: !928, file: !3, line: 436, type: !10)
!934 = !DILocalVariable(name: "n", scope: !935, file: !3, line: 447, type: !10)
!935 = distinct !DILexicalBlock(scope: !936, file: !3, line: 446, column: 43)
!936 = distinct !DILexicalBlock(scope: !937, file: !3, line: 446, column: 9)
!937 = distinct !DILexicalBlock(scope: !938, file: !3, line: 445, column: 12)
!938 = distinct !DILexicalBlock(scope: !939, file: !3, line: 443, column: 16)
!939 = distinct !DILexicalBlock(scope: !928, file: !3, line: 441, column: 9)
!940 = !DILocation(line: 0, scope: !928)
!941 = !DILocation(line: 434, column: 15, scope: !928)
!942 = !DILocation(line: 434, column: 25, scope: !928)
!943 = !DILocation(line: 434, column: 25, scope: !928, atomGroup: 1, atomRank: 2)
!944 = !DILocation(line: 438, column: 14, scope: !945, atomGroup: 3, atomRank: 2)
!945 = distinct !DILexicalBlock(scope: !928, file: !3, line: 438, column: 9)
!946 = !DILocation(line: 438, column: 14, scope: !945, atomGroup: 3, atomRank: 1)
!947 = !DILocation(line: 0, scope: !713, inlinedAt: !948)
!948 = distinct !DILocation(line: 441, column: 9, scope: !939)
!949 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !948)
!950 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !948)
!951 = !DILocation(line: 441, column: 9, scope: !939, atomGroup: 5, atomRank: 1)
!952 = !DILocation(line: 446, column: 31, scope: !936)
!953 = !DILocation(line: 446, column: 23, scope: !936, atomGroup: 298, atomRank: 1)
!954 = !DILocation(line: 446, column: 9, scope: !937, atomGroup: 299, atomRank: 1)
!955 = !DILocation(line: 442, column: 13, scope: !956)
!956 = distinct !DILexicalBlock(scope: !939, file: !3, line: 441, column: 36)
!957 = !DILocation(line: 442, column: 35, scope: !956, atomGroup: 6, atomRank: 2)
!958 = !DILocation(line: 443, column: 5, scope: !956)
!959 = !DILocation(line: 444, column: 13, scope: !960)
!960 = distinct !DILexicalBlock(scope: !938, file: !3, line: 443, column: 42)
!961 = !DILocation(line: 444, column: 35, scope: !960, atomGroup: 8, atomRank: 2)
!962 = !DILocation(line: 445, column: 5, scope: !960)
!963 = !DILocation(line: 447, column: 61, scope: !935)
!964 = !DILocation(line: 447, column: 55, scope: !935)
!965 = !DILocation(line: 447, column: 35, scope: !935)
!966 = !DILocation(line: 447, column: 21, scope: !935, atomGroup: 12, atomRank: 2)
!967 = !DILocation(line: 0, scope: !935)
!968 = !DILocation(line: 449, column: 19, scope: !969, atomGroup: 13, atomRank: 1)
!969 = distinct !DILexicalBlock(scope: !935, file: !3, line: 449, column: 17)
!970 = !DILocation(line: 446, column: 39, scope: !936, atomGroup: 15, atomRank: 2)
!971 = !DILocation(line: 446, column: 23, scope: !936, atomGroup: 10, atomRank: 1)
!972 = !DILocation(line: 446, column: 9, scope: !937, atomGroup: 11, atomRank: 1)
!973 = distinct !{!973, !974, !975}
!974 = !DILocation(line: 446, column: 9, scope: !937)
!975 = !DILocation(line: 452, column: 9, scope: !937)
!976 = !DILocation(line: 453, column: 15, scope: !977, atomGroup: 17, atomRank: 1)
!977 = distinct !DILexicalBlock(scope: !937, file: !3, line: 453, column: 13)
!978 = !DILocation(line: 0, scope: !939)
!979 = !DILocation(line: 457, column: 18, scope: !928)
!980 = !DILocation(line: 457, column: 28, scope: !928)
!981 = !DILocation(line: 457, column: 20, scope: !928)
!982 = !DILocation(line: 457, column: 12, scope: !928)
!983 = !DILocation(line: 457, column: 43, scope: !928)
!984 = !DILocation(line: 457, column: 37, scope: !928)
!985 = !DILocation(line: 457, column: 48, scope: !928)
!986 = !DILocation(line: 457, column: 35, scope: !928, atomGroup: 19, atomRank: 2)
!987 = !DILocation(line: 457, column: 5, scope: !928, atomGroup: 19, atomRank: 1)
!988 = !DILocation(line: 458, column: 1, scope: !928, atomGroup: 20, atomRank: 1)
!989 = !DISubprogram(name: "Font_GetGlyphHeight", scope: !3, file: !3, line: 50, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!990 = !DISubprogram(name: "Font_GetWidth", scope: !3, file: !3, line: 51, type: !991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!991 = !DISubroutineType(types: !992)
!992 = !{!10, !6}
!993 = distinct !DISubprogram(name: "BtlMenu_GetHeight", scope: !3, file: !3, line: 461, type: !714, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !994, keyInstructions: true)
!994 = !{!995, !996}
!995 = !DILocalVariable(name: "menu", arg: 1, scope: !993, file: !3, line: 461, type: !716)
!996 = !DILocalVariable(name: "h", scope: !993, file: !3, line: 462, type: !10)
!997 = !DILocation(line: 0, scope: !993)
!998 = !DILocation(line: 464, column: 14, scope: !999, atomGroup: 1, atomRank: 2)
!999 = distinct !DILexicalBlock(scope: !993, file: !3, line: 464, column: 9)
!1000 = !DILocation(line: 464, column: 14, scope: !999, atomGroup: 1, atomRank: 1)
!1001 = !DILocation(line: 0, scope: !713, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 467, column: 9, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !993, file: !3, line: 467, column: 9)
!1004 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !1002)
!1005 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !1002)
!1006 = !DILocation(line: 467, column: 9, scope: !1003, atomGroup: 3, atomRank: 1)
!1007 = !DILocation(line: 468, column: 13, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !1003, file: !3, line: 467, column: 36)
!1009 = !DILocation(line: 468, column: 35, scope: !1008, atomGroup: 4, atomRank: 2)
!1010 = !DILocation(line: 469, column: 5, scope: !1008)
!1011 = !DILocation(line: 470, column: 13, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1013, file: !3, line: 469, column: 42)
!1013 = distinct !DILexicalBlock(scope: !1003, file: !3, line: 469, column: 16)
!1014 = !DILocation(line: 470, column: 35, scope: !1012, atomGroup: 6, atomRank: 2)
!1015 = !DILocation(line: 471, column: 5, scope: !1012)
!1016 = !DILocation(line: 472, column: 19, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1013, file: !3, line: 471, column: 12)
!1018 = !DILocation(line: 472, column: 25, scope: !1017, atomGroup: 7, atomRank: 2)
!1019 = !DILocation(line: 0, scope: !1003)
!1020 = !DILocation(line: 474, column: 18, scope: !993)
!1021 = !DILocation(line: 474, column: 28, scope: !993)
!1022 = !DILocation(line: 474, column: 20, scope: !993)
!1023 = !DILocation(line: 474, column: 12, scope: !993)
!1024 = !DILocation(line: 474, column: 43, scope: !993)
!1025 = !DILocation(line: 474, column: 37, scope: !993)
!1026 = !DILocation(line: 474, column: 48, scope: !993)
!1027 = !DILocation(line: 474, column: 35, scope: !993, atomGroup: 8, atomRank: 2)
!1028 = !DILocation(line: 474, column: 5, scope: !993, atomGroup: 8, atomRank: 1)
!1029 = !DILocation(line: 475, column: 1, scope: !993, atomGroup: 9, atomRank: 1)
!1030 = distinct !DISubprogram(name: "BtlMenu_HasOpenSub", scope: !3, file: !3, line: 478, type: !714, scopeLine: 478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1031, keyInstructions: true)
!1031 = !{!1032, !1033, !1034}
!1032 = !DILocalVariable(name: "menu", arg: 1, scope: !1030, file: !3, line: 478, type: !716)
!1033 = !DILocalVariable(name: "found", scope: !1030, file: !3, line: 479, type: !10)
!1034 = !DILocalVariable(name: "i", scope: !1030, file: !3, line: 480, type: !10)
!1035 = !DILocation(line: 0, scope: !1030)
!1036 = !DILocation(line: 483, column: 46, scope: !1037)
!1037 = distinct !DILexicalBlock(scope: !1038, file: !3, line: 483, column: 13)
!1038 = distinct !DILexicalBlock(scope: !1039, file: !3, line: 482, column: 39)
!1039 = distinct !DILexicalBlock(scope: !1030, file: !3, line: 482, column: 5)
!1040 = !DILocation(line: 482, column: 19, scope: !1039, atomGroup: 300, atomRank: 1)
!1041 = !DILocation(line: 482, column: 5, scope: !1030, atomGroup: 301, atomRank: 1)
!1042 = !DILocation(line: 483, column: 13, scope: !1037)
!1043 = !DILocation(line: 483, column: 28, scope: !1037)
!1044 = !DILocation(line: 483, column: 32, scope: !1037, atomGroup: 5, atomRank: 2)
!1045 = !DILocation(line: 483, column: 37, scope: !1037, atomGroup: 5, atomRank: 1)
!1046 = !DILocation(line: 483, column: 51, scope: !1037, atomGroup: 6, atomRank: 2)
!1047 = !DILocation(line: 483, column: 37, scope: !1037, atomGroup: 6, atomRank: 1)
!1048 = !DILocation(line: 482, column: 35, scope: !1039, atomGroup: 9, atomRank: 2)
!1049 = !DILocation(line: 482, column: 19, scope: !1039, atomGroup: 3, atomRank: 1)
!1050 = !DILocation(line: 482, column: 5, scope: !1030, atomGroup: 4, atomRank: 1)
!1051 = distinct !{!1051, !1052, !1053}
!1052 = !DILocation(line: 482, column: 5, scope: !1030)
!1053 = !DILocation(line: 487, column: 5, scope: !1030)
!1054 = !DILocation(line: 488, column: 5, scope: !1030, atomGroup: 12, atomRank: 1)
!1055 = distinct !DISubprogram(name: "BtlMenu_DrawPart", scope: !3, file: !3, line: 559, type: !1056, scopeLine: 559, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1058, keyInstructions: true)
!1056 = !DISubroutineType(types: !1057)
!1057 = !{null, !324, !10, !10, !10, !10, !10, !10, !10}
!1058 = !{!1059, !1060, !1061, !1062, !1063, !1064, !1065, !1066, !1067, !1068, !1069, !1070}
!1059 = !DILocalVariable(name: "pkt", arg: 1, scope: !1055, file: !3, line: 559, type: !324)
!1060 = !DILocalVariable(name: "x", arg: 2, scope: !1055, file: !3, line: 559, type: !10)
!1061 = !DILocalVariable(name: "y", arg: 3, scope: !1055, file: !3, line: 559, type: !10)
!1062 = !DILocalVariable(name: "w", arg: 4, scope: !1055, file: !3, line: 559, type: !10)
!1063 = !DILocalVariable(name: "h", arg: 5, scope: !1055, file: !3, line: 559, type: !10)
!1064 = !DILocalVariable(name: "tex", arg: 6, scope: !1055, file: !3, line: 559, type: !10)
!1065 = !DILocalVariable(name: "part", arg: 7, scope: !1055, file: !3, line: 559, type: !10)
!1066 = !DILocalVariable(name: "centered", arg: 8, scope: !1055, file: !3, line: 559, type: !10)
!1067 = !DILocalVariable(name: "x0", scope: !1055, file: !3, line: 560, type: !10)
!1068 = !DILocalVariable(name: "y0", scope: !1055, file: !3, line: 561, type: !10)
!1069 = !DILocalVariable(name: "x1", scope: !1055, file: !3, line: 562, type: !10)
!1070 = !DILocalVariable(name: "y1", scope: !1055, file: !3, line: 563, type: !10)
!1071 = !DILocation(line: 0, scope: !1055)
!1072 = !DILocation(line: 565, column: 10, scope: !1073, atomGroup: 1, atomRank: 2)
!1073 = distinct !DILexicalBlock(scope: !1055, file: !3, line: 565, column: 9)
!1074 = !DILocation(line: 565, column: 9, scope: !1073, atomGroup: 1, atomRank: 1)
!1075 = !DILocation(line: 571, column: 21, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !1073, file: !3, line: 570, column: 12)
!1077 = !DILocation(line: 571, column: 16, scope: !1076, atomGroup: 6, atomRank: 2)
!1078 = !DILocation(line: 572, column: 21, scope: !1076)
!1079 = !DILocation(line: 572, column: 16, scope: !1076, atomGroup: 7, atomRank: 2)
!1080 = !DILocation(line: 0, scope: !1073)
!1081 = !DILocation(line: 576, column: 49, scope: !1055)
!1082 = !DILocation(line: 576, column: 66, scope: !1055)
!1083 = !DILocation(line: 576, column: 71, scope: !1055)
!1084 = !DILocation(line: 0, scope: !371, inlinedAt: !1085)
!1085 = distinct !DILocation(line: 576, column: 5, scope: !1055)
!1086 = !DILocation(line: 206, column: 8, scope: !371, inlinedAt: !1085, atomGroup: 1, atomRank: 2)
!1087 = !DILocation(line: 207, column: 8, scope: !371, inlinedAt: !1085, atomGroup: 2, atomRank: 2)
!1088 = !DILocation(line: 208, column: 8, scope: !371, inlinedAt: !1085, atomGroup: 3, atomRank: 2)
!1089 = !DILocation(line: 209, column: 8, scope: !371, inlinedAt: !1085, atomGroup: 4, atomRank: 2)
!1090 = !DILocation(line: 210, column: 6, scope: !371, inlinedAt: !1085)
!1091 = !DILocation(line: 210, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 5, atomRank: 1)
!1092 = !DILocation(line: 211, column: 6, scope: !371, inlinedAt: !1085)
!1093 = !DILocation(line: 211, column: 5, scope: !371, inlinedAt: !1085)
!1094 = !DILocation(line: 211, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 6, atomRank: 1)
!1095 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1085)
!1096 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 7, atomRank: 2)
!1097 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 7, atomRank: 1)
!1098 = !DILocation(line: 213, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 8, atomRank: 1)
!1099 = !DILocation(line: 214, column: 6, scope: !371, inlinedAt: !1085)
!1100 = !DILocation(line: 214, column: 5, scope: !371, inlinedAt: !1085)
!1101 = !DILocation(line: 214, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 9, atomRank: 1)
!1102 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1085)
!1103 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 10, atomRank: 2)
!1104 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 10, atomRank: 1)
!1105 = !DILocation(line: 0, scope: !408, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 216, column: 17, scope: !371, inlinedAt: !1085)
!1107 = !DILocation(line: 301, column: 44, scope: !408, inlinedAt: !1106)
!1108 = !DILocation(line: 301, column: 54, scope: !408, inlinedAt: !1106)
!1109 = !DILocation(line: 301, column: 59, scope: !408, inlinedAt: !1106)
!1110 = !DILocation(line: 301, column: 42, scope: !408, inlinedAt: !1106, atomGroup: 1, atomRank: 2)
!1111 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !1106)
!1112 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !1106, atomGroup: 3, atomRank: 2)
!1113 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !1106)
!1114 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !1106, atomGroup: 4, atomRank: 2)
!1115 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !1106)
!1116 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !1106, atomGroup: 5, atomRank: 2)
!1117 = !DILocation(line: 307, column: 23, scope: !408, inlinedAt: !1106)
!1118 = !DILocation(line: 307, column: 13, scope: !408, inlinedAt: !1106)
!1119 = !DILocation(line: 307, column: 33, scope: !408, inlinedAt: !1106)
!1120 = !DILocation(line: 308, column: 17, scope: !408, inlinedAt: !1106)
!1121 = !DILocation(line: 308, column: 13, scope: !408, inlinedAt: !1106)
!1122 = !DILocation(line: 309, column: 10, scope: !408, inlinedAt: !1106, atomGroup: 8, atomRank: 2)
!1123 = !DILocation(line: 216, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 11, atomRank: 1)
!1124 = !DILocation(line: 217, column: 6, scope: !371, inlinedAt: !1085)
!1125 = !DILocation(line: 217, column: 5, scope: !371, inlinedAt: !1085)
!1126 = !DILocation(line: 217, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 12, atomRank: 1)
!1127 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1085)
!1128 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 13, atomRank: 2)
!1129 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 13, atomRank: 1)
!1130 = !DILocation(line: 219, column: 35, scope: !371, inlinedAt: !1085)
!1131 = !DILocation(line: 219, column: 43, scope: !371, inlinedAt: !1085)
!1132 = !DILocation(line: 219, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 14, atomRank: 1)
!1133 = !DILocation(line: 220, column: 18, scope: !371, inlinedAt: !1085)
!1134 = !DILocation(line: 220, column: 26, scope: !371, inlinedAt: !1085)
!1135 = !DILocation(line: 220, column: 35, scope: !371, inlinedAt: !1085)
!1136 = !DILocation(line: 220, column: 43, scope: !371, inlinedAt: !1085)
!1137 = !DILocation(line: 220, column: 50, scope: !371, inlinedAt: !1085, atomGroup: 15, atomRank: 2)
!1138 = !DILocation(line: 220, column: 6, scope: !371, inlinedAt: !1085)
!1139 = !DILocation(line: 220, column: 5, scope: !371, inlinedAt: !1085)
!1140 = !DILocation(line: 220, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 15, atomRank: 1)
!1141 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1085)
!1142 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 16, atomRank: 2)
!1143 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 16, atomRank: 1)
!1144 = !DILocation(line: 222, column: 18, scope: !371, inlinedAt: !1085)
!1145 = !DILocation(line: 222, column: 26, scope: !371, inlinedAt: !1085)
!1146 = !DILocation(line: 222, column: 35, scope: !371, inlinedAt: !1085)
!1147 = !DILocation(line: 222, column: 43, scope: !371, inlinedAt: !1085)
!1148 = !DILocation(line: 222, column: 32, scope: !371, inlinedAt: !1085, atomGroup: 17, atomRank: 2)
!1149 = !DILocation(line: 222, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 17, atomRank: 1)
!1150 = !DILocation(line: 223, column: 18, scope: !371, inlinedAt: !1085)
!1151 = !DILocation(line: 223, column: 26, scope: !371, inlinedAt: !1085)
!1152 = !DILocation(line: 223, column: 35, scope: !371, inlinedAt: !1085)
!1153 = !DILocation(line: 223, column: 43, scope: !371, inlinedAt: !1085)
!1154 = !DILocation(line: 223, column: 50, scope: !371, inlinedAt: !1085, atomGroup: 18, atomRank: 2)
!1155 = !DILocation(line: 223, column: 6, scope: !371, inlinedAt: !1085)
!1156 = !DILocation(line: 223, column: 5, scope: !371, inlinedAt: !1085)
!1157 = !DILocation(line: 223, column: 15, scope: !371, inlinedAt: !1085, atomGroup: 18, atomRank: 1)
!1158 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1085)
!1159 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 19, atomRank: 2)
!1160 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1085, atomGroup: 19, atomRank: 1)
!1161 = !DILocation(line: 577, column: 1, scope: !1055, atomGroup: 10, atomRank: 1)
!1162 = distinct !DISubprogram(name: "BtlMenu_DrawFrame", scope: !3, file: !3, line: 580, type: !1163, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1165, keyInstructions: true)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{null, !324, !10, !10, !10, !10, !10}
!1165 = !{!1166, !1167, !1168, !1169, !1170, !1171}
!1166 = !DILocalVariable(name: "pkt", arg: 1, scope: !1162, file: !3, line: 580, type: !324)
!1167 = !DILocalVariable(name: "x0", arg: 2, scope: !1162, file: !3, line: 580, type: !10)
!1168 = !DILocalVariable(name: "x1", arg: 3, scope: !1162, file: !3, line: 580, type: !10)
!1169 = !DILocalVariable(name: "y0", arg: 4, scope: !1162, file: !3, line: 580, type: !10)
!1170 = !DILocalVariable(name: "y1", arg: 5, scope: !1162, file: !3, line: 580, type: !10)
!1171 = !DILocalVariable(name: "kind", arg: 6, scope: !1162, file: !3, line: 580, type: !10)
!1172 = !DILocation(line: 0, scope: !1162)
!1173 = !DILocation(line: 582, column: 9, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1162, file: !3, line: 582, column: 9)
!1175 = !DILocation(line: 582, column: 9, scope: !1174, atomGroup: 1, atomRank: 2)
!1176 = !DILocation(line: 582, column: 9, scope: !1174, atomGroup: 1, atomRank: 1)
!1177 = !DILocalVariable(name: "pkt", arg: 1, scope: !1178, file: !3, line: 167, type: !324)
!1178 = distinct !DISubprogram(name: "BtlMenu_PauseFill", scope: !3, file: !3, line: 167, type: !1179, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1181, keyInstructions: true)
!1179 = !DISubroutineType(types: !1180)
!1180 = !{null, !324, !10, !10, !10, !10, !43}
!1181 = !{!1177, !1182, !1183, !1184, !1185, !1186, !1187}
!1182 = !DILocalVariable(name: "x0", arg: 2, scope: !1178, file: !3, line: 167, type: !10)
!1183 = !DILocalVariable(name: "y0", arg: 3, scope: !1178, file: !3, line: 167, type: !10)
!1184 = !DILocalVariable(name: "x1", arg: 4, scope: !1178, file: !3, line: 167, type: !10)
!1185 = !DILocalVariable(name: "y1", arg: 5, scope: !1178, file: !3, line: 167, type: !10)
!1186 = !DILocalVariable(name: "color", arg: 6, scope: !1178, file: !3, line: 167, type: !43)
!1187 = !DILocalVariable(name: "p", scope: !1178, file: !3, line: 168, type: !325)
!1188 = !DILocation(line: 0, scope: !1178, inlinedAt: !1189)
!1189 = distinct !DILocation(line: 583, column: 9, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1174, file: !3, line: 582, column: 28)
!1191 = !DILocation(line: 169, column: 12, scope: !1192, inlinedAt: !1189, atomGroup: 2, atomRank: 2)
!1192 = distinct !DILexicalBlock(scope: !1178, file: !3, line: 169, column: 9)
!1193 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1189, atomGroup: 2, atomRank: 1)
!1194 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1189, atomGroup: 1, atomRank: 2)
!1195 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 5, atomRank: 1)
!1196 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1189)
!1197 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 6, atomRank: 1)
!1198 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1189)
!1199 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 7, atomRank: 1)
!1200 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1189)
!1201 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 8, atomRank: 1)
!1202 = !DILocation(line: 174, column: 21, scope: !1178, inlinedAt: !1189)
!1203 = !DILocation(line: 174, column: 13, scope: !1178, inlinedAt: !1189)
!1204 = !DILocation(line: 174, column: 28, scope: !1178, inlinedAt: !1189)
!1205 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1189)
!1206 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1189)
!1207 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1189)
!1208 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1189, atomGroup: 9, atomRank: 2)
!1209 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1189)
!1210 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 9, atomRank: 1)
!1211 = !DILocation(line: 175, column: 21, scope: !1178, inlinedAt: !1189)
!1212 = !DILocation(line: 175, column: 13, scope: !1178, inlinedAt: !1189)
!1213 = !DILocation(line: 175, column: 28, scope: !1178, inlinedAt: !1189)
!1214 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1189)
!1215 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1189)
!1216 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1189)
!1217 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1189, atomGroup: 10, atomRank: 2)
!1218 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1189)
!1219 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 10, atomRank: 1)
!1220 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1189, atomGroup: 11, atomRank: 2)
!1221 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1189, atomGroup: 11, atomRank: 1)
!1222 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1189)
!1223 = !DILocation(line: 584, column: 33, scope: !1190)
!1224 = !DILocation(line: 584, column: 38, scope: !1190)
!1225 = !DILocation(line: 584, column: 43, scope: !1190)
!1226 = !DILocation(line: 584, column: 48, scope: !1190)
!1227 = !DILocation(line: 0, scope: !1178, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 584, column: 9, scope: !1190)
!1229 = !DILocation(line: 169, column: 12, scope: !1192, inlinedAt: !1228, atomGroup: 2, atomRank: 2)
!1230 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1228, atomGroup: 2, atomRank: 1)
!1231 = !DILocation(line: 584, column: 51, scope: !1190)
!1232 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1228, atomGroup: 1, atomRank: 2)
!1233 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 5, atomRank: 1)
!1234 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1228)
!1235 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 6, atomRank: 1)
!1236 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1228)
!1237 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 7, atomRank: 1)
!1238 = !DILocation(line: 173, column: 34, scope: !1178, inlinedAt: !1228, atomGroup: 8, atomRank: 2)
!1239 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1228)
!1240 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 8, atomRank: 1)
!1241 = !DILocation(line: 174, column: 21, scope: !1178, inlinedAt: !1228)
!1242 = !DILocation(line: 174, column: 13, scope: !1178, inlinedAt: !1228)
!1243 = !DILocation(line: 174, column: 28, scope: !1178, inlinedAt: !1228)
!1244 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1228)
!1245 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1228)
!1246 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1228)
!1247 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1228, atomGroup: 9, atomRank: 2)
!1248 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1228)
!1249 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 9, atomRank: 1)
!1250 = !DILocation(line: 175, column: 21, scope: !1178, inlinedAt: !1228)
!1251 = !DILocation(line: 175, column: 13, scope: !1178, inlinedAt: !1228)
!1252 = !DILocation(line: 175, column: 28, scope: !1178, inlinedAt: !1228)
!1253 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1228)
!1254 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1228)
!1255 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1228)
!1256 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1228, atomGroup: 10, atomRank: 2)
!1257 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1228)
!1258 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 10, atomRank: 1)
!1259 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1228, atomGroup: 11, atomRank: 2)
!1260 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1228, atomGroup: 11, atomRank: 1)
!1261 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1228)
!1262 = !DILocation(line: 585, column: 33, scope: !1190)
!1263 = !DILocation(line: 585, column: 38, scope: !1190)
!1264 = !DILocation(line: 585, column: 43, scope: !1190)
!1265 = !DILocation(line: 0, scope: !1178, inlinedAt: !1266)
!1266 = distinct !DILocation(line: 585, column: 9, scope: !1190)
!1267 = !DILocation(line: 169, column: 12, scope: !1192, inlinedAt: !1266, atomGroup: 2, atomRank: 2)
!1268 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1266, atomGroup: 2, atomRank: 1)
!1269 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1266, atomGroup: 1, atomRank: 2)
!1270 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 5, atomRank: 1)
!1271 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1266)
!1272 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 6, atomRank: 1)
!1273 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1266)
!1274 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 7, atomRank: 1)
!1275 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1266)
!1276 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 8, atomRank: 1)
!1277 = !DILocation(line: 174, column: 21, scope: !1178, inlinedAt: !1266)
!1278 = !DILocation(line: 174, column: 13, scope: !1178, inlinedAt: !1266)
!1279 = !DILocation(line: 174, column: 28, scope: !1178, inlinedAt: !1266)
!1280 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1266)
!1281 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1266)
!1282 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1266)
!1283 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1266, atomGroup: 9, atomRank: 2)
!1284 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1266)
!1285 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 9, atomRank: 1)
!1286 = !DILocation(line: 175, column: 21, scope: !1178, inlinedAt: !1266)
!1287 = !DILocation(line: 175, column: 13, scope: !1178, inlinedAt: !1266)
!1288 = !DILocation(line: 175, column: 28, scope: !1178, inlinedAt: !1266)
!1289 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1266)
!1290 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1266)
!1291 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1266)
!1292 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1266, atomGroup: 10, atomRank: 2)
!1293 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1266)
!1294 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1266, atomGroup: 10, atomRank: 1)
!1295 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1266, atomGroup: 11, atomRank: 2)
!1296 = !DILocation(line: 0, scope: !1178, inlinedAt: !1297)
!1297 = distinct !DILocation(line: 586, column: 9, scope: !1190)
!1298 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 5, atomRank: 1)
!1299 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1297)
!1300 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 6, atomRank: 1)
!1301 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1297)
!1302 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 7, atomRank: 1)
!1303 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1297)
!1304 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 8, atomRank: 1)
!1305 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1297)
!1306 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1297)
!1307 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1297)
!1308 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1297, atomGroup: 9, atomRank: 2)
!1309 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1297)
!1310 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 9, atomRank: 1)
!1311 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1297)
!1312 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1297)
!1313 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1297)
!1314 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1297, atomGroup: 10, atomRank: 2)
!1315 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1297)
!1316 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 10, atomRank: 1)
!1317 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1297, atomGroup: 11, atomRank: 2)
!1318 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1297, atomGroup: 11, atomRank: 1)
!1319 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1297)
!1320 = !DILocation(line: 586, column: 48, scope: !1190)
!1321 = !DILocation(line: 0, scope: !1178, inlinedAt: !1322)
!1322 = distinct !DILocation(line: 587, column: 9, scope: !1190)
!1323 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1322, atomGroup: 2, atomRank: 1)
!1324 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1322, atomGroup: 1, atomRank: 2)
!1325 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 5, atomRank: 1)
!1326 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1322)
!1327 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 6, atomRank: 1)
!1328 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1322)
!1329 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 7, atomRank: 1)
!1330 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1322)
!1331 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 8, atomRank: 1)
!1332 = !DILocation(line: 174, column: 21, scope: !1178, inlinedAt: !1322)
!1333 = !DILocation(line: 174, column: 13, scope: !1178, inlinedAt: !1322)
!1334 = !DILocation(line: 174, column: 28, scope: !1178, inlinedAt: !1322)
!1335 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1322)
!1336 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1322)
!1337 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1322)
!1338 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1322, atomGroup: 9, atomRank: 2)
!1339 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1322)
!1340 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 9, atomRank: 1)
!1341 = !DILocation(line: 175, column: 21, scope: !1178, inlinedAt: !1322)
!1342 = !DILocation(line: 175, column: 13, scope: !1178, inlinedAt: !1322)
!1343 = !DILocation(line: 175, column: 28, scope: !1178, inlinedAt: !1322)
!1344 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1322)
!1345 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1322)
!1346 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1322)
!1347 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1322, atomGroup: 10, atomRank: 2)
!1348 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1322)
!1349 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1322, atomGroup: 10, atomRank: 1)
!1350 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1322, atomGroup: 11, atomRank: 2)
!1351 = !DILocation(line: 0, scope: !1178, inlinedAt: !1352)
!1352 = distinct !DILocation(line: 588, column: 9, scope: !1190)
!1353 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 5, atomRank: 1)
!1354 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1352)
!1355 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 6, atomRank: 1)
!1356 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1352)
!1357 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 7, atomRank: 1)
!1358 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1352)
!1359 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 8, atomRank: 1)
!1360 = !DILocation(line: 174, column: 21, scope: !1178, inlinedAt: !1352)
!1361 = !DILocation(line: 174, column: 13, scope: !1178, inlinedAt: !1352)
!1362 = !DILocation(line: 174, column: 28, scope: !1178, inlinedAt: !1352)
!1363 = !DILocation(line: 174, column: 57, scope: !1178, inlinedAt: !1352, atomGroup: 9, atomRank: 2)
!1364 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1352)
!1365 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 9, atomRank: 1)
!1366 = !DILocation(line: 175, column: 21, scope: !1178, inlinedAt: !1352)
!1367 = !DILocation(line: 175, column: 13, scope: !1178, inlinedAt: !1352)
!1368 = !DILocation(line: 175, column: 28, scope: !1178, inlinedAt: !1352)
!1369 = !DILocation(line: 175, column: 57, scope: !1178, inlinedAt: !1352, atomGroup: 10, atomRank: 2)
!1370 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1352)
!1371 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 10, atomRank: 1)
!1372 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1352, atomGroup: 11, atomRank: 2)
!1373 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1352, atomGroup: 11, atomRank: 1)
!1374 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1352)
!1375 = !DILocation(line: 592, column: 63, scope: !1162)
!1376 = !DILocation(line: 592, column: 5, scope: !1162)
!1377 = !DILocation(line: 593, column: 1, scope: !1162)
!1378 = !DILocation(line: 593, column: 1, scope: !1162, atomGroup: 3, atomRank: 1)
!1379 = !DILocation(line: 0, scope: !1178)
!1380 = !DILocation(line: 169, column: 12, scope: !1192, atomGroup: 2, atomRank: 2)
!1381 = !DILocation(line: 169, column: 18, scope: !1192, atomGroup: 2, atomRank: 1)
!1382 = !DILocation(line: 168, column: 30, scope: !1178, atomGroup: 1, atomRank: 2)
!1383 = !DILocation(line: 170, column: 10, scope: !1178, atomGroup: 5, atomRank: 1)
!1384 = !DILocation(line: 171, column: 5, scope: !1178)
!1385 = !DILocation(line: 171, column: 10, scope: !1178, atomGroup: 6, atomRank: 1)
!1386 = !DILocation(line: 172, column: 5, scope: !1178)
!1387 = !DILocation(line: 172, column: 10, scope: !1178, atomGroup: 7, atomRank: 1)
!1388 = !DILocation(line: 173, column: 36, scope: !1178)
!1389 = !DILocation(line: 173, column: 34, scope: !1178, atomGroup: 8, atomRank: 2)
!1390 = !DILocation(line: 173, column: 5, scope: !1178)
!1391 = !DILocation(line: 173, column: 10, scope: !1178, atomGroup: 8, atomRank: 1)
!1392 = !DILocation(line: 174, column: 21, scope: !1178)
!1393 = !DILocation(line: 174, column: 13, scope: !1178)
!1394 = !DILocation(line: 174, column: 28, scope: !1178)
!1395 = !DILocation(line: 174, column: 44, scope: !1178)
!1396 = !DILocation(line: 174, column: 36, scope: !1178)
!1397 = !DILocation(line: 174, column: 51, scope: !1178)
!1398 = !DILocation(line: 174, column: 57, scope: !1178, atomGroup: 9, atomRank: 2)
!1399 = !DILocation(line: 174, column: 5, scope: !1178)
!1400 = !DILocation(line: 174, column: 10, scope: !1178, atomGroup: 9, atomRank: 1)
!1401 = !DILocation(line: 175, column: 21, scope: !1178)
!1402 = !DILocation(line: 175, column: 13, scope: !1178)
!1403 = !DILocation(line: 175, column: 28, scope: !1178)
!1404 = !DILocation(line: 175, column: 44, scope: !1178)
!1405 = !DILocation(line: 175, column: 36, scope: !1178)
!1406 = !DILocation(line: 175, column: 51, scope: !1178)
!1407 = !DILocation(line: 175, column: 57, scope: !1178, atomGroup: 10, atomRank: 2)
!1408 = !DILocation(line: 175, column: 5, scope: !1178)
!1409 = !DILocation(line: 175, column: 10, scope: !1178, atomGroup: 10, atomRank: 1)
!1410 = !DILocation(line: 176, column: 14, scope: !1178, atomGroup: 11, atomRank: 2)
!1411 = !DILocation(line: 176, column: 10, scope: !1178, atomGroup: 11, atomRank: 1)
!1412 = !DILocation(line: 177, column: 1, scope: !1178)
!1413 = !DILocation(line: 177, column: 1, scope: !1178, atomGroup: 12, atomRank: 1)
!1414 = distinct !DISubprogram(name: "BtlMenu_DrawPageBar", scope: !3, file: !3, line: 596, type: !1163, scopeLine: 596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1415, keyInstructions: true)
!1415 = !{!1416, !1417, !1418, !1419, !1420, !1421}
!1416 = !DILocalVariable(name: "pkt", arg: 1, scope: !1414, file: !3, line: 596, type: !324)
!1417 = !DILocalVariable(name: "x0", arg: 2, scope: !1414, file: !3, line: 596, type: !10)
!1418 = !DILocalVariable(name: "x1", arg: 3, scope: !1414, file: !3, line: 596, type: !10)
!1419 = !DILocalVariable(name: "y0", arg: 4, scope: !1414, file: !3, line: 596, type: !10)
!1420 = !DILocalVariable(name: "y1", arg: 5, scope: !1414, file: !3, line: 596, type: !10)
!1421 = !DILocalVariable(name: "page", arg: 6, scope: !1414, file: !3, line: 596, type: !10)
!1422 = !DILocation(line: 0, scope: !1414)
!1423 = !DILocation(line: 597, column: 33, scope: !1414)
!1424 = !DILocation(line: 597, column: 41, scope: !1414)
!1425 = !DILocation(line: 597, column: 74, scope: !1414)
!1426 = !DILocation(line: 597, column: 5, scope: !1414)
!1427 = !DILocation(line: 598, column: 1, scope: !1414, atomGroup: 1, atomRank: 1)
!1428 = distinct !DISubprogram(name: "BtlMenu_DrawPageTab", scope: !3, file: !3, line: 601, type: !1429, scopeLine: 601, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1431, keyInstructions: true)
!1429 = !DISubroutineType(types: !1430)
!1430 = !{null, !324, !10, !10, !10}
!1431 = !{!1432, !1433, !1434, !1435, !1436, !1437}
!1432 = !DILocalVariable(name: "pkt", arg: 1, scope: !1428, file: !3, line: 601, type: !324)
!1433 = !DILocalVariable(name: "x", arg: 2, scope: !1428, file: !3, line: 601, type: !10)
!1434 = !DILocalVariable(name: "y", arg: 3, scope: !1428, file: !3, line: 601, type: !10)
!1435 = !DILocalVariable(name: "page", arg: 4, scope: !1428, file: !3, line: 601, type: !10)
!1436 = !DILocalVariable(name: "w", scope: !1428, file: !3, line: 602, type: !10)
!1437 = !DILocalVariable(name: "ofs", scope: !1428, file: !3, line: 603, type: !10)
!1438 = !DILocation(line: 0, scope: !1428)
!1439 = !DILocation(line: 603, column: 20, scope: !1428)
!1440 = !DILocation(line: 603, column: 24, scope: !1428, atomGroup: 2, atomRank: 2)
!1441 = !DILocation(line: 605, column: 7, scope: !1428, atomGroup: 3, atomRank: 2)
!1442 = !DILocation(line: 606, column: 35, scope: !1428)
!1443 = !DILocation(line: 606, column: 42, scope: !1428)
!1444 = !DILocation(line: 606, column: 49, scope: !1428)
!1445 = !DILocation(line: 606, column: 77, scope: !1428)
!1446 = !DILocation(line: 606, column: 5, scope: !1428)
!1447 = !DILocation(line: 607, column: 1, scope: !1428, atomGroup: 4, atomRank: 1)
!1448 = distinct !DISubprogram(name: "BtlMenu_Draw", scope: !3, file: !3, line: 611, type: !1449, scopeLine: 611, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1451, keyInstructions: true)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{null, !324, !716}
!1451 = !{!1452, !1453, !1454, !1455, !1466, !1467, !1468, !1469, !1470, !1471, !1472, !1473, !1474, !1480, !1484, !1486, !1487, !1489, !1493, !1494, !1497, !1502, !1508}
!1452 = !DILocalVariable(name: "pkt", arg: 1, scope: !1448, file: !3, line: 611, type: !324)
!1453 = !DILocalVariable(name: "menu", arg: 2, scope: !1448, file: !3, line: 611, type: !716)
!1454 = !DILocalVariable(name: "pad", scope: !1448, file: !3, line: 612, type: !10)
!1455 = !DILocalVariable(name: "list", scope: !1448, file: !3, line: 613, type: !1456)
!1456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1457, size: 32)
!1457 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuList", file: !16, line: 114, baseType: !1458)
!1458 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuList", file: !16, line: 108, size: 1024, elements: !1459)
!1459 = !{!1460, !1461, !1463, !1464, !1465}
!1460 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1458, file: !16, line: 109, baseType: !10, size: 32)
!1461 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1458, file: !16, line: 110, baseType: !1462, size: 320, offset: 32)
!1462 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320, elements: !170)
!1463 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1458, file: !16, line: 111, baseType: !10, size: 32, offset: 352)
!1464 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !1458, file: !16, line: 112, baseType: !1462, size: 320, offset: 384)
!1465 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !1458, file: !16, line: 113, baseType: !1462, size: 320, offset: 704)
!1466 = !DILocalVariable(name: "padX", scope: !1448, file: !3, line: 614, type: !10)
!1467 = !DILocalVariable(name: "padY", scope: !1448, file: !3, line: 615, type: !10)
!1468 = !DILocalVariable(name: "skills", scope: !1448, file: !3, line: 616, type: !10)
!1469 = !DILocalVariable(name: "i", scope: !1448, file: !3, line: 617, type: !10)
!1470 = !DILocalVariable(name: "w", scope: !1448, file: !3, line: 618, type: !10)
!1471 = !DILocalVariable(name: "h", scope: !1448, file: !3, line: 619, type: !10)
!1472 = !DILocalVariable(name: "x", scope: !1448, file: !3, line: 620, type: !10)
!1473 = !DILocalVariable(name: "y", scope: !1448, file: !3, line: 621, type: !10)
!1474 = !DILocalVariable(name: "x1", scope: !1475, file: !3, line: 660, type: !10)
!1475 = distinct !DILexicalBlock(scope: !1476, file: !3, line: 659, column: 25)
!1476 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 659, column: 17)
!1477 = distinct !DILexicalBlock(scope: !1478, file: !3, line: 641, column: 40)
!1478 = distinct !DILexicalBlock(scope: !1479, file: !3, line: 641, column: 13)
!1479 = distinct !DILexicalBlock(scope: !1448, file: !3, line: 623, column: 26)
!1480 = !DILocalVariable(name: "ty", scope: !1481, file: !3, line: 695, type: !10)
!1481 = distinct !DILexicalBlock(scope: !1482, file: !3, line: 694, column: 20)
!1482 = distinct !DILexicalBlock(scope: !1483, file: !3, line: 692, column: 24)
!1483 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 688, column: 17)
!1484 = !DILocalVariable(name: "headOffset", scope: !1481, file: !3, line: 698, type: !1485)
!1485 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !10)
!1486 = !DILocalVariable(name: "textRow", scope: !1481, file: !3, line: 699, type: !10)
!1487 = !DILocalVariable(name: "__r2l8", scope: !1488, file: !3, line: 711, type: !11)
!1488 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 711, column: 18)
!1489 = !DILocalVariable(name: "__r2l9", scope: !1490, file: !3, line: 720, type: !281)
!1490 = distinct !DILexicalBlock(scope: !1491, file: !3, line: 720, column: 22)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !3, line: 717, column: 101)
!1492 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 717, column: 21)
!1493 = !DILocalVariable(name: "__r2l10", scope: !1490, file: !3, line: 720, type: !11)
!1494 = !DILocalVariable(name: "text", scope: !1495, file: !3, line: 725, type: !10)
!1495 = distinct !DILexicalBlock(scope: !1496, file: !3, line: 724, column: 46)
!1496 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 724, column: 17)
!1497 = !DILocalVariable(name: "row", scope: !1498, file: !3, line: 732, type: !1485)
!1498 = distinct !DILexicalBlock(scope: !1499, file: !3, line: 731, column: 77)
!1499 = distinct !DILexicalBlock(scope: !1500, file: !3, line: 731, column: 29)
!1500 = distinct !DILexicalBlock(scope: !1501, file: !3, line: 728, column: 44)
!1501 = distinct !DILexicalBlock(scope: !1495, file: !3, line: 728, column: 25)
!1502 = !DILocalVariable(name: "__r2l11", scope: !1503, file: !3, line: 755, type: !281)
!1503 = distinct !DILexicalBlock(scope: !1504, file: !3, line: 755, column: 30)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !3, line: 752, column: 86)
!1505 = distinct !DILexicalBlock(scope: !1506, file: !3, line: 752, column: 29)
!1506 = distinct !DILexicalBlock(scope: !1507, file: !3, line: 750, column: 28)
!1507 = distinct !DILexicalBlock(scope: !1495, file: !3, line: 744, column: 25)
!1508 = !DILocalVariable(name: "__r2l12", scope: !1503, file: !3, line: 755, type: !11)
!1509 = !DILocation(line: 0, scope: !1448)
!1510 = !DILocation(line: 612, column: 15, scope: !1448)
!1511 = !DILocation(line: 612, column: 25, scope: !1448)
!1512 = !DILocation(line: 612, column: 25, scope: !1448, atomGroup: 1, atomRank: 2)
!1513 = !DILocation(line: 613, column: 52, scope: !1448)
!1514 = !DILocation(line: 613, column: 42, scope: !1448, atomGroup: 2, atomRank: 2)
!1515 = !DILocation(line: 614, column: 22, scope: !1448)
!1516 = !DILocation(line: 614, column: 22, scope: !1448, atomGroup: 3, atomRank: 3)
!1517 = !DILocation(line: 614, column: 16, scope: !1448, atomGroup: 3, atomRank: 2)
!1518 = !DILocation(line: 615, column: 22, scope: !1448)
!1519 = !DILocation(line: 615, column: 22, scope: !1448, atomGroup: 4, atomRank: 3)
!1520 = !DILocation(line: 615, column: 16, scope: !1448, atomGroup: 4, atomRank: 2)
!1521 = !DILocation(line: 0, scope: !713, inlinedAt: !1522)
!1522 = distinct !DILocation(line: 616, column: 18, scope: !1448)
!1523 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !1522)
!1524 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !1522)
!1525 = !DILocation(line: 325, column: 30, scope: !713, inlinedAt: !1522, atomGroup: 1, atomRank: 3)
!1526 = !DILocation(line: 623, column: 19, scope: !1448)
!1527 = !DILocation(line: 623, column: 19, scope: !1448, atomGroup: 6, atomRank: 2)
!1528 = !DILocation(line: 623, column: 5, scope: !1448, atomGroup: 6, atomRank: 1)
!1529 = !DILocation(line: 325, column: 30, scope: !713, inlinedAt: !1522, atomGroup: 1, atomRank: 2)
!1530 = !DILocation(line: 628, column: 19, scope: !1479)
!1531 = !DILocation(line: 628, column: 19, scope: !1479, atomGroup: 7, atomRank: 3)
!1532 = !DILocation(line: 628, column: 13, scope: !1479, atomGroup: 7, atomRank: 2)
!1533 = !DILocation(line: 629, column: 19, scope: !1479)
!1534 = !DILocation(line: 629, column: 19, scope: !1479, atomGroup: 8, atomRank: 3)
!1535 = !DILocation(line: 629, column: 13, scope: !1479, atomGroup: 8, atomRank: 2)
!1536 = !DILocation(line: 630, column: 19, scope: !1537, atomGroup: 9, atomRank: 1)
!1537 = distinct !DILexicalBlock(scope: !1479, file: !3, line: 630, column: 13)
!1538 = !DILocation(line: 633, column: 19, scope: !1539, atomGroup: 12, atomRank: 1)
!1539 = distinct !DILexicalBlock(scope: !1479, file: !3, line: 633, column: 13)
!1540 = !DILocation(line: 636, column: 20, scope: !1479)
!1541 = !DILocation(line: 636, column: 25, scope: !1479, atomGroup: 15, atomRank: 2)
!1542 = !DILocation(line: 637, column: 20, scope: !1479)
!1543 = !DILocation(line: 637, column: 25, scope: !1479, atomGroup: 16, atomRank: 2)
!1544 = !DILocation(line: 638, column: 37, scope: !1479)
!1545 = !DILocation(line: 638, column: 47, scope: !1479)
!1546 = !DILocation(line: 638, column: 9, scope: !1479)
!1547 = !DILocation(line: 639, column: 9, scope: !1479, atomGroup: 17, atomRank: 1)
!1548 = !DILocation(line: 0, scope: !1030, inlinedAt: !1549)
!1549 = distinct !DILocation(line: 641, column: 14, scope: !1478)
!1550 = !DILocation(line: 483, column: 46, scope: !1037, inlinedAt: !1549)
!1551 = !DILocation(line: 482, column: 19, scope: !1039, inlinedAt: !1549, atomGroup: 300, atomRank: 1)
!1552 = !DILocation(line: 482, column: 5, scope: !1030, inlinedAt: !1549, atomGroup: 301, atomRank: 1)
!1553 = !DILocation(line: 483, column: 13, scope: !1037, inlinedAt: !1549)
!1554 = !DILocation(line: 483, column: 28, scope: !1037, inlinedAt: !1549)
!1555 = !DILocation(line: 483, column: 32, scope: !1037, inlinedAt: !1549, atomGroup: 5, atomRank: 2)
!1556 = !DILocation(line: 483, column: 37, scope: !1037, inlinedAt: !1549, atomGroup: 5, atomRank: 1)
!1557 = !DILocation(line: 483, column: 51, scope: !1037, inlinedAt: !1549, atomGroup: 6, atomRank: 2)
!1558 = !DILocation(line: 483, column: 37, scope: !1037, inlinedAt: !1549, atomGroup: 6, atomRank: 1)
!1559 = !DILocation(line: 482, column: 35, scope: !1039, inlinedAt: !1549, atomGroup: 9, atomRank: 2)
!1560 = !DILocation(line: 482, column: 19, scope: !1039, inlinedAt: !1549, atomGroup: 3, atomRank: 1)
!1561 = !DILocation(line: 482, column: 5, scope: !1030, inlinedAt: !1549, atomGroup: 4, atomRank: 1)
!1562 = distinct !{!1562, !1563, !1564}
!1563 = !DILocation(line: 482, column: 5, scope: !1030, inlinedAt: !1549)
!1564 = !DILocation(line: 487, column: 5, scope: !1030, inlinedAt: !1549)
!1565 = !DILocation(line: 643, column: 17, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 643, column: 17)
!1567 = !DILocation(line: 646, column: 17, scope: !1568, atomGroup: 21, atomRank: 2)
!1568 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 646, column: 17)
!1569 = !DILocation(line: 643, column: 17, scope: !1566, atomGroup: 19, atomRank: 2)
!1570 = !DILocation(line: 643, column: 35, scope: !1566, atomGroup: 19, atomRank: 1)
!1571 = !DILocation(line: 644, column: 17, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1566, file: !3, line: 643, column: 46)
!1573 = !DILocation(line: 646, column: 35, scope: !1568, atomGroup: 322, atomRank: 1)
!1574 = !DILocation(line: 0, scope: !725, inlinedAt: !1575)
!1575 = distinct !DILocation(line: 646, column: 50, scope: !1568)
!1576 = !DILocation(line: 646, column: 35, scope: !1568, atomGroup: 329, atomRank: 1)
!1577 = !DILocation(line: 646, column: 35, scope: !1568)
!1578 = !DILocation(line: 646, column: 78, scope: !1568)
!1579 = !DILocation(line: 646, column: 78, scope: !1568, atomGroup: 24, atomRank: 2)
!1580 = !DILocation(line: 646, column: 75, scope: !1568, atomGroup: 24, atomRank: 1)
!1581 = !DILocation(line: 650, column: 17, scope: !1477, atomGroup: 26, atomRank: 2)
!1582 = !DILocation(line: 0, scope: !993, inlinedAt: !1583)
!1583 = distinct !DILocation(line: 651, column: 17, scope: !1477)
!1584 = !DILocation(line: 0, scope: !713, inlinedAt: !1585)
!1585 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !1583)
!1586 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !1585)
!1587 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !1585)
!1588 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !1583, atomGroup: 3, atomRank: 1)
!1589 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !1583)
!1590 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !1583, atomGroup: 4, atomRank: 2)
!1591 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !1583)
!1592 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !1583)
!1593 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !1583, atomGroup: 6, atomRank: 2)
!1594 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !1583)
!1595 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !1583)
!1596 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !1583, atomGroup: 7, atomRank: 2)
!1597 = !DILocation(line: 0, scope: !1003, inlinedAt: !1583)
!1598 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !1583)
!1599 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !1583)
!1600 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !1583)
!1601 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !1583)
!1602 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !1583)
!1603 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !1583)
!1604 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !1583)
!1605 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !1583, atomGroup: 8, atomRank: 2)
!1606 = !DILocation(line: 652, column: 26, scope: !1477)
!1607 = !DILocation(line: 652, column: 24, scope: !1477)
!1608 = !DILocation(line: 652, column: 50, scope: !1477, atomGroup: 28, atomRank: 2)
!1609 = !DILocation(line: 0, scope: !993, inlinedAt: !1610)
!1610 = distinct !DILocation(line: 653, column: 26, scope: !1477)
!1611 = !DILocation(line: 0, scope: !713, inlinedAt: !1612)
!1612 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !1610)
!1613 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !1612)
!1614 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !1612)
!1615 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !1610, atomGroup: 3, atomRank: 1)
!1616 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !1610)
!1617 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !1610, atomGroup: 4, atomRank: 2)
!1618 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !1610)
!1619 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !1610)
!1620 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !1610, atomGroup: 6, atomRank: 2)
!1621 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !1610)
!1622 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !1610)
!1623 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !1610, atomGroup: 7, atomRank: 2)
!1624 = !DILocation(line: 0, scope: !1003, inlinedAt: !1610)
!1625 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !1610)
!1626 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !1610)
!1627 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !1610)
!1628 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !1610)
!1629 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !1610)
!1630 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !1610)
!1631 = !DILocation(line: 653, column: 24, scope: !1477)
!1632 = !DILocation(line: 653, column: 51, scope: !1477, atomGroup: 29, atomRank: 2)
!1633 = !DILocation(line: 655, column: 24, scope: !1634, atomGroup: 30, atomRank: 1)
!1634 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 655, column: 17)
!1635 = !DILocation(line: 655, column: 48, scope: !1634)
!1636 = !DILocation(line: 655, column: 48, scope: !1634, atomGroup: 32, atomRank: 2)
!1637 = !DILocation(line: 655, column: 45, scope: !1634, atomGroup: 32, atomRank: 1)
!1638 = !DILocation(line: 659, column: 17, scope: !1476, atomGroup: 34, atomRank: 1)
!1639 = !DILocation(line: 660, column: 28, scope: !1475, atomGroup: 35, atomRank: 2)
!1640 = !DILocation(line: 0, scope: !1475)
!1641 = !DILocation(line: 663, column: 27, scope: !1642)
!1642 = distinct !DILexicalBlock(scope: !1475, file: !3, line: 663, column: 21)
!1643 = !DILocation(line: 663, column: 33, scope: !1642, atomGroup: 36, atomRank: 2)
!1644 = !DILocation(line: 663, column: 33, scope: !1642, atomGroup: 36, atomRank: 1)
!1645 = !DILocation(line: 664, column: 56, scope: !1646)
!1646 = distinct !DILexicalBlock(scope: !1642, file: !3, line: 663, column: 39)
!1647 = !DILocation(line: 664, column: 21, scope: !1646)
!1648 = !DILocation(line: 667, column: 21, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1475, file: !3, line: 667, column: 21)
!1650 = !DILocation(line: 667, column: 21, scope: !1649, atomGroup: 38, atomRank: 2)
!1651 = !DILocation(line: 667, column: 21, scope: !1649, atomGroup: 38, atomRank: 1)
!1652 = !DILocation(line: 668, column: 56, scope: !1653)
!1653 = distinct !DILexicalBlock(scope: !1649, file: !3, line: 667, column: 40)
!1654 = !DILocation(line: 668, column: 21, scope: !1653)
!1655 = !DILocation(line: 669, column: 46, scope: !1653)
!1656 = !DILocation(line: 669, column: 54, scope: !1653)
!1657 = !DILocation(line: 669, column: 65, scope: !1653)
!1658 = !DILocation(line: 669, column: 73, scope: !1653)
!1659 = !DILocation(line: 669, column: 21, scope: !1653)
!1660 = !DILocation(line: 670, column: 54, scope: !1653)
!1661 = !DILocation(line: 670, column: 74, scope: !1653)
!1662 = !DILocation(line: 670, column: 21, scope: !1653)
!1663 = !DILocation(line: 671, column: 17, scope: !1653)
!1664 = !DILocation(line: 674, column: 53, scope: !1665)
!1665 = distinct !DILexicalBlock(scope: !1649, file: !3, line: 673, column: 17)
!1666 = !DILocation(line: 674, column: 64, scope: !1665)
!1667 = !DILocation(line: 674, column: 21, scope: !1665)
!1668 = !DILocation(line: 675, column: 56, scope: !1665)
!1669 = !DILocation(line: 675, column: 21, scope: !1665)
!1670 = !DILocation(line: 677, column: 32, scope: !1475)
!1671 = !DILocation(line: 677, column: 45, scope: !1672, atomGroup: 323, atomRank: 1)
!1672 = distinct !DILexicalBlock(scope: !1475, file: !3, line: 677, column: 17)
!1673 = !DILocation(line: 677, column: 17, scope: !1475, atomGroup: 324, atomRank: 1)
!1674 = !DILocation(line: 677, scope: !1475, atomGroup: 39, atomRank: 2)
!1675 = !DILocation(line: 0, scope: !1428, inlinedAt: !1676)
!1676 = distinct !DILocation(line: 678, column: 21, scope: !1677)
!1677 = distinct !DILexicalBlock(scope: !1672, file: !3, line: 677, column: 56)
!1678 = !DILocation(line: 603, column: 20, scope: !1428, inlinedAt: !1676)
!1679 = !DILocation(line: 605, column: 7, scope: !1428, inlinedAt: !1676, atomGroup: 3, atomRank: 2)
!1680 = !DILocation(line: 606, column: 35, scope: !1428, inlinedAt: !1676)
!1681 = !DILocation(line: 606, column: 77, scope: !1428, inlinedAt: !1676)
!1682 = !DILocation(line: 606, column: 5, scope: !1428, inlinedAt: !1676)
!1683 = !DILocation(line: 677, column: 45, scope: !1672, atomGroup: 40, atomRank: 1)
!1684 = !DILocation(line: 677, column: 17, scope: !1475, atomGroup: 41, atomRank: 1)
!1685 = distinct !{!1685, !1686, !1687}
!1686 = !DILocation(line: 677, column: 17, scope: !1475)
!1687 = !DILocation(line: 679, column: 17, scope: !1475)
!1688 = !DILocation(line: 681, column: 21, scope: !1689, atomGroup: 44, atomRank: 1)
!1689 = distinct !DILexicalBlock(scope: !1475, file: !3, line: 681, column: 21)
!1690 = !DILocation(line: 683, column: 55, scope: !1689)
!1691 = !DILocation(line: 683, column: 65, scope: !1689)
!1692 = !DILocation(line: 683, column: 79, scope: !1689)
!1693 = !DILocation(line: 0, scope: !1414, inlinedAt: !1694)
!1694 = distinct !DILocation(line: 683, column: 21, scope: !1689)
!1695 = !DILocation(line: 597, column: 33, scope: !1414, inlinedAt: !1694)
!1696 = !DILocation(line: 597, column: 41, scope: !1414, inlinedAt: !1694)
!1697 = !DILocation(line: 597, column: 74, scope: !1414, inlinedAt: !1694)
!1698 = !DILocation(line: 597, column: 5, scope: !1414, inlinedAt: !1694)
!1699 = !DILocation(line: 683, column: 21, scope: !1689)
!1700 = !DILocation(line: 684, column: 54, scope: !1475)
!1701 = !DILocation(line: 684, column: 17, scope: !1475)
!1702 = !DILocation(line: 689, column: 41, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !1483, file: !3, line: 688, column: 25)
!1704 = !DILocation(line: 689, column: 51, scope: !1703)
!1705 = !DILocation(line: 689, column: 58, scope: !1703)
!1706 = !DILocation(line: 689, column: 65, scope: !1703)
!1707 = !DILocation(line: 689, column: 75, scope: !1703)
!1708 = !DILocation(line: 689, column: 17, scope: !1703)
!1709 = !DILocation(line: 690, column: 65, scope: !1703)
!1710 = !DILocation(line: 690, column: 76, scope: !1703)
!1711 = !DILocation(line: 690, column: 83, scope: !1703)
!1712 = !DILocation(line: 690, column: 17, scope: !1703)
!1713 = !DILocation(line: 691, column: 80, scope: !1703)
!1714 = !DILocation(line: 691, column: 17, scope: !1703)
!1715 = !DILocation(line: 765, column: 25, scope: !1716, atomGroup: 75, atomRank: 1)
!1716 = distinct !DILexicalBlock(scope: !1477, file: !3, line: 765, column: 17)
!1717 = !DILocation(line: 686, column: 45, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1476, file: !3, line: 685, column: 20)
!1719 = !DILocation(line: 686, column: 55, scope: !1718)
!1720 = !DILocation(line: 686, column: 17, scope: !1718)
!1721 = !DILocation(line: 0, scope: !725, inlinedAt: !1722)
!1722 = distinct !DILocation(line: 692, column: 24, scope: !1482)
!1723 = !DILocation(line: 330, column: 18, scope: !725, inlinedAt: !1722)
!1724 = !DILocation(line: 330, column: 25, scope: !725, inlinedAt: !1722)
!1725 = !DILocation(line: 330, column: 30, scope: !725, inlinedAt: !1722, atomGroup: 1, atomRank: 3)
!1726 = !DILocation(line: 692, column: 24, scope: !1482, atomGroup: 46, atomRank: 1)
!1727 = !DILocation(line: 693, column: 45, scope: !1728)
!1728 = distinct !DILexicalBlock(scope: !1482, file: !3, line: 692, column: 50)
!1729 = !DILocation(line: 693, column: 55, scope: !1728)
!1730 = !DILocation(line: 693, column: 62, scope: !1728)
!1731 = !DILocation(line: 693, column: 69, scope: !1728)
!1732 = !DILocation(line: 693, column: 79, scope: !1728)
!1733 = !DILocation(line: 693, column: 86, scope: !1728)
!1734 = !DILocation(line: 693, column: 17, scope: !1728)
!1735 = !DILocation(line: 695, column: 28, scope: !1481, atomGroup: 47, atomRank: 2)
!1736 = !DILocation(line: 0, scope: !1481)
!1737 = !DILocation(line: 698, column: 38, scope: !1481)
!1738 = !DILocation(line: 698, column: 38, scope: !1481, atomGroup: 49, atomRank: 2)
!1739 = !DILocation(line: 698, column: 56, scope: !1481, atomGroup: 49, atomRank: 1)
!1740 = !DILocation(line: 698, column: 64, scope: !1481)
!1741 = !DILocation(line: 698, column: 62, scope: !1481)
!1742 = !DILocation(line: 698, column: 38, scope: !1481, atomGroup: 48, atomRank: 2)
!1743 = !DILocation(line: 703, column: 17, scope: !1481)
!1744 = !DILocation(line: 704, column: 17, scope: !1481)
!1745 = !DILocation(line: 706, column: 38, scope: !1481)
!1746 = !DILocation(line: 706, column: 17, scope: !1481)
!1747 = !DILocation(line: 710, column: 37, scope: !1481)
!1748 = !DILocation(line: 710, column: 17, scope: !1481)
!1749 = !DILocation(line: 711, column: 49, scope: !1488)
!1750 = !DILocation(line: 711, column: 47, scope: !1488, atomGroup: 52, atomRank: 2)
!1751 = !DILocation(line: 0, scope: !1488)
!1752 = !DILocation(line: 711, column: 73, scope: !1488)
!1753 = !DILocation(line: 712, column: 17, scope: !1481)
!1754 = !DILocation(line: 713, column: 17, scope: !1481)
!1755 = !DILocation(line: 714, column: 17, scope: !1481)
!1756 = !DILocation(line: 715, column: 17, scope: !1481)
!1757 = !DILocation(line: 717, column: 21, scope: !1492)
!1758 = !DILocation(line: 717, column: 21, scope: !1492, atomGroup: 53, atomRank: 2)
!1759 = !DILocation(line: 717, column: 39, scope: !1492, atomGroup: 53, atomRank: 1)
!1760 = !DILocation(line: 717, column: 48, scope: !1492)
!1761 = !DILocation(line: 717, column: 46, scope: !1492, atomGroup: 54, atomRank: 2)
!1762 = !DILocation(line: 717, column: 69, scope: !1492, atomGroup: 54, atomRank: 1)
!1763 = !DILocation(line: 717, column: 78, scope: !1492)
!1764 = !DILocation(line: 717, column: 72, scope: !1492)
!1765 = !DILocation(line: 717, column: 96, scope: !1492, atomGroup: 55, atomRank: 2)
!1766 = !DILocation(line: 717, column: 69, scope: !1492, atomGroup: 55, atomRank: 1)
!1767 = !DILocation(line: 718, column: 21, scope: !1491)
!1768 = !DILocation(line: 719, column: 21, scope: !1491)
!1769 = !DILocation(line: 720, column: 46, scope: !1490)
!1770 = !DILocation(line: 720, column: 76, scope: !1490)
!1771 = !DILocation(line: 720, column: 46, scope: !1490, atomGroup: 56, atomRank: 2)
!1772 = !DILocation(line: 0, scope: !1490)
!1773 = !DILocation(line: 720, column: 123, scope: !1490, atomGroup: 57, atomRank: 2)
!1774 = !DILocation(line: 720, column: 128, scope: !1490)
!1775 = !DILocation(line: 721, column: 21, scope: !1491)
!1776 = !DILocation(line: 722, column: 17, scope: !1491)
!1777 = !DILocation(line: 724, column: 34, scope: !1496)
!1778 = !DILocation(line: 724, column: 26, scope: !1496, atomGroup: 325, atomRank: 1)
!1779 = !DILocation(line: 724, column: 17, scope: !1481, atomGroup: 326, atomRank: 1)
!1780 = !DILocation(line: 728, column: 25, scope: !1501)
!1781 = !DILocation(line: 728, column: 25, scope: !1501, atomGroup: 60, atomRank: 2)
!1782 = !DILocation(line: 0, scope: !1501)
!1783 = !DILocation(line: 728, column: 25, scope: !1501, atomGroup: 60, atomRank: 1)
!1784 = !DILocation(line: 729, column: 43, scope: !1500)
!1785 = !DILocation(line: 729, column: 67, scope: !1500)
!1786 = !DILocation(line: 730, column: 43, scope: !1500)
!1787 = !DILocation(line: 729, column: 25, scope: !1500)
!1788 = !DILocation(line: 731, column: 35, scope: !1499)
!1789 = !DILocation(line: 731, column: 41, scope: !1499, atomGroup: 61, atomRank: 2)
!1790 = !DILocation(line: 731, column: 45, scope: !1499, atomGroup: 61, atomRank: 1)
!1791 = !DILocation(line: 731, column: 54, scope: !1499)
!1792 = !DILocation(line: 731, column: 48, scope: !1499)
!1793 = !DILocation(line: 731, column: 72, scope: !1499, atomGroup: 62, atomRank: 2)
!1794 = !DILocation(line: 731, column: 45, scope: !1499, atomGroup: 62, atomRank: 1)
!1795 = !DILocation(line: 732, column: 74, scope: !1498)
!1796 = !DILocation(line: 732, column: 67, scope: !1498)
!1797 = !DILocation(line: 732, column: 84, scope: !1498)
!1798 = !DILocation(line: 732, column: 77, scope: !1498)
!1799 = !DILocation(line: 732, column: 61, scope: !1498)
!1800 = !DILocation(line: 732, column: 60, scope: !1498, atomGroup: 63, atomRank: 2)
!1801 = !DILocation(line: 0, scope: !1498)
!1802 = !DILocation(line: 733, column: 77, scope: !1498)
!1803 = !DILocation(line: 733, column: 69, scope: !1498)
!1804 = !DILocation(line: 0, scope: !1178, inlinedAt: !1805)
!1805 = distinct !DILocation(line: 733, column: 29, scope: !1498)
!1806 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1805, atomGroup: 2, atomRank: 1)
!1807 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1805, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 5, atomRank: 1)
!1809 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1805)
!1810 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 6, atomRank: 1)
!1811 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1805)
!1812 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 7, atomRank: 1)
!1813 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1805)
!1814 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 8, atomRank: 1)
!1815 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1805)
!1816 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1805)
!1817 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1805)
!1818 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1805)
!1819 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 9, atomRank: 1)
!1820 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1805)
!1821 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1805)
!1822 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1805)
!1823 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1805)
!1824 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 10, atomRank: 1)
!1825 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1805, atomGroup: 11, atomRank: 2)
!1826 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1805, atomGroup: 11, atomRank: 1)
!1827 = !DILocation(line: 734, column: 85, scope: !1498)
!1828 = !DILocation(line: 734, column: 78, scope: !1498)
!1829 = !DILocation(line: 734, column: 70, scope: !1498)
!1830 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1805)
!1831 = !DILocation(line: 734, column: 58, scope: !1498)
!1832 = !DILocation(line: 734, column: 69, scope: !1498)
!1833 = !DILocation(line: 734, column: 91, scope: !1498)
!1834 = !DILocation(line: 0, scope: !1178, inlinedAt: !1835)
!1835 = distinct !DILocation(line: 734, column: 29, scope: !1498)
!1836 = !DILocation(line: 169, column: 18, scope: !1192, inlinedAt: !1835, atomGroup: 2, atomRank: 1)
!1837 = !DILocation(line: 168, column: 30, scope: !1178, inlinedAt: !1835, atomGroup: 1, atomRank: 2)
!1838 = !DILocation(line: 170, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 5, atomRank: 1)
!1839 = !DILocation(line: 171, column: 5, scope: !1178, inlinedAt: !1835)
!1840 = !DILocation(line: 171, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 6, atomRank: 1)
!1841 = !DILocation(line: 172, column: 5, scope: !1178, inlinedAt: !1835)
!1842 = !DILocation(line: 172, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 7, atomRank: 1)
!1843 = !DILocation(line: 173, column: 5, scope: !1178, inlinedAt: !1835)
!1844 = !DILocation(line: 173, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 8, atomRank: 1)
!1845 = !DILocation(line: 174, column: 44, scope: !1178, inlinedAt: !1835)
!1846 = !DILocation(line: 174, column: 36, scope: !1178, inlinedAt: !1835)
!1847 = !DILocation(line: 174, column: 51, scope: !1178, inlinedAt: !1835)
!1848 = !DILocation(line: 174, column: 5, scope: !1178, inlinedAt: !1835)
!1849 = !DILocation(line: 174, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 9, atomRank: 1)
!1850 = !DILocation(line: 175, column: 44, scope: !1178, inlinedAt: !1835)
!1851 = !DILocation(line: 175, column: 36, scope: !1178, inlinedAt: !1835)
!1852 = !DILocation(line: 175, column: 51, scope: !1178, inlinedAt: !1835)
!1853 = !DILocation(line: 175, column: 5, scope: !1178, inlinedAt: !1835)
!1854 = !DILocation(line: 175, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 10, atomRank: 1)
!1855 = !DILocation(line: 176, column: 14, scope: !1178, inlinedAt: !1835, atomGroup: 11, atomRank: 2)
!1856 = !DILocation(line: 176, column: 10, scope: !1178, inlinedAt: !1835, atomGroup: 11, atomRank: 1)
!1857 = !DILocation(line: 177, column: 1, scope: !1178, inlinedAt: !1835)
!1858 = !DILocation(line: 738, column: 38, scope: !1859, atomGroup: 64, atomRank: 1)
!1859 = distinct !DILexicalBlock(scope: !1501, file: !3, line: 738, column: 25)
!1860 = !DILocation(line: 739, column: 25, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1859, file: !3, line: 738, column: 44)
!1862 = !DILocation(line: 740, column: 21, scope: !1861)
!1863 = !DILocation(line: 741, column: 25, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1859, file: !3, line: 740, column: 28)
!1865 = !DILocation(line: 743, column: 34, scope: !1495)
!1866 = !DILocation(line: 743, column: 28, scope: !1495)
!1867 = !DILocation(line: 743, column: 28, scope: !1495, atomGroup: 65, atomRank: 3)
!1868 = !DILocation(line: 743, column: 28, scope: !1495, atomGroup: 65, atomRank: 2)
!1869 = !DILocation(line: 0, scope: !1495)
!1870 = !DILocation(line: 744, column: 30, scope: !1507, atomGroup: 66, atomRank: 2)
!1871 = !DILocation(line: 744, column: 30, scope: !1507, atomGroup: 66, atomRank: 1)
!1872 = !DILocation(line: 745, column: 36, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1507, file: !3, line: 744, column: 36)
!1874 = !DILocation(line: 745, column: 25, scope: !1873)
!1875 = !DILocation(line: 746, column: 25, scope: !1873)
!1876 = !DILocation(line: 748, column: 32, scope: !1873, atomGroup: 67, atomRank: 2)
!1877 = !DILocation(line: 750, column: 21, scope: !1873)
!1878 = !DILocation(line: 752, column: 30, scope: !1505, atomGroup: 68, atomRank: 2)
!1879 = !DILocation(line: 752, column: 34, scope: !1505, atomGroup: 68, atomRank: 1)
!1880 = !DILocation(line: 752, column: 64, scope: !1505)
!1881 = !DILocation(line: 752, column: 62, scope: !1505, atomGroup: 70, atomRank: 2)
!1882 = !DILocation(line: 752, column: 55, scope: !1505, atomGroup: 70, atomRank: 1)
!1883 = !DILocation(line: 753, column: 29, scope: !1504)
!1884 = !DILocation(line: 754, column: 29, scope: !1504)
!1885 = !DILocation(line: 755, column: 55, scope: !1503)
!1886 = !DILocation(line: 755, column: 85, scope: !1503)
!1887 = !DILocation(line: 755, column: 55, scope: !1503, atomGroup: 71, atomRank: 2)
!1888 = !DILocation(line: 0, scope: !1503)
!1889 = !DILocation(line: 755, column: 138, scope: !1503)
!1890 = !DILocation(line: 756, column: 29, scope: !1504)
!1891 = !DILocation(line: 757, column: 25, scope: !1504)
!1892 = !DILocation(line: 759, column: 84, scope: !1505)
!1893 = !DILocation(line: 0, scope: !1055, inlinedAt: !1894)
!1894 = distinct !DILocation(line: 759, column: 25, scope: !1505)
!1895 = !DILocation(line: 576, column: 49, scope: !1055, inlinedAt: !1894)
!1896 = !DILocation(line: 576, column: 71, scope: !1055, inlinedAt: !1894)
!1897 = !DILocation(line: 0, scope: !371, inlinedAt: !1898)
!1898 = distinct !DILocation(line: 576, column: 5, scope: !1055, inlinedAt: !1894)
!1899 = !DILocation(line: 210, column: 6, scope: !371, inlinedAt: !1898)
!1900 = !DILocation(line: 210, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 5, atomRank: 1)
!1901 = !DILocation(line: 211, column: 6, scope: !371, inlinedAt: !1898)
!1902 = !DILocation(line: 211, column: 5, scope: !371, inlinedAt: !1898)
!1903 = !DILocation(line: 211, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 6, atomRank: 1)
!1904 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1898)
!1905 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 7, atomRank: 2)
!1906 = !DILocation(line: 212, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 7, atomRank: 1)
!1907 = !DILocation(line: 213, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 8, atomRank: 1)
!1908 = !DILocation(line: 214, column: 6, scope: !371, inlinedAt: !1898)
!1909 = !DILocation(line: 214, column: 5, scope: !371, inlinedAt: !1898)
!1910 = !DILocation(line: 214, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 9, atomRank: 1)
!1911 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1898)
!1912 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 10, atomRank: 2)
!1913 = !DILocation(line: 215, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 10, atomRank: 1)
!1914 = !DILocation(line: 0, scope: !408, inlinedAt: !1915)
!1915 = distinct !DILocation(line: 216, column: 17, scope: !371, inlinedAt: !1898)
!1916 = !DILocation(line: 301, column: 44, scope: !408, inlinedAt: !1915)
!1917 = !DILocation(line: 301, column: 54, scope: !408, inlinedAt: !1915)
!1918 = !DILocation(line: 301, column: 59, scope: !408, inlinedAt: !1915)
!1919 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !1915)
!1920 = !DILocation(line: 303, column: 18, scope: !408, inlinedAt: !1915, atomGroup: 3, atomRank: 2)
!1921 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !1915)
!1922 = !DILocation(line: 304, column: 18, scope: !408, inlinedAt: !1915, atomGroup: 4, atomRank: 2)
!1923 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !1915)
!1924 = !DILocation(line: 305, column: 19, scope: !408, inlinedAt: !1915, atomGroup: 5, atomRank: 2)
!1925 = !DILocation(line: 307, column: 23, scope: !408, inlinedAt: !1915)
!1926 = !DILocation(line: 307, column: 13, scope: !408, inlinedAt: !1915)
!1927 = !DILocation(line: 307, column: 33, scope: !408, inlinedAt: !1915)
!1928 = !DILocation(line: 308, column: 17, scope: !408, inlinedAt: !1915)
!1929 = !DILocation(line: 308, column: 13, scope: !408, inlinedAt: !1915)
!1930 = !DILocation(line: 309, column: 10, scope: !408, inlinedAt: !1915, atomGroup: 8, atomRank: 2)
!1931 = !DILocation(line: 216, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 11, atomRank: 1)
!1932 = !DILocation(line: 217, column: 6, scope: !371, inlinedAt: !1898)
!1933 = !DILocation(line: 217, column: 5, scope: !371, inlinedAt: !1898)
!1934 = !DILocation(line: 217, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 12, atomRank: 1)
!1935 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1898)
!1936 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 13, atomRank: 2)
!1937 = !DILocation(line: 218, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 13, atomRank: 1)
!1938 = !DILocation(line: 219, column: 35, scope: !371, inlinedAt: !1898)
!1939 = !DILocation(line: 219, column: 43, scope: !371, inlinedAt: !1898)
!1940 = !DILocation(line: 219, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 14, atomRank: 1)
!1941 = !DILocation(line: 220, column: 6, scope: !371, inlinedAt: !1898)
!1942 = !DILocation(line: 220, column: 5, scope: !371, inlinedAt: !1898)
!1943 = !DILocation(line: 220, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 15, atomRank: 1)
!1944 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1898)
!1945 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 16, atomRank: 2)
!1946 = !DILocation(line: 221, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 16, atomRank: 1)
!1947 = !DILocation(line: 222, column: 35, scope: !371, inlinedAt: !1898)
!1948 = !DILocation(line: 222, column: 43, scope: !371, inlinedAt: !1898)
!1949 = !DILocation(line: 222, column: 32, scope: !371, inlinedAt: !1898, atomGroup: 17, atomRank: 2)
!1950 = !DILocation(line: 222, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 17, atomRank: 1)
!1951 = !DILocation(line: 223, column: 6, scope: !371, inlinedAt: !1898)
!1952 = !DILocation(line: 223, column: 5, scope: !371, inlinedAt: !1898)
!1953 = !DILocation(line: 223, column: 15, scope: !371, inlinedAt: !1898, atomGroup: 18, atomRank: 1)
!1954 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1898)
!1955 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 19, atomRank: 2)
!1956 = !DILocation(line: 224, column: 10, scope: !371, inlinedAt: !1898, atomGroup: 19, atomRank: 1)
!1957 = !DILocation(line: 724, column: 42, scope: !1496, atomGroup: 73, atomRank: 2)
!1958 = !DILocation(line: 724, column: 26, scope: !1496, atomGroup: 58, atomRank: 1)
!1959 = !DILocation(line: 724, column: 17, scope: !1481, atomGroup: 59, atomRank: 1)
!1960 = distinct !{!1960, !1961, !1962}
!1961 = !DILocation(line: 724, column: 17, scope: !1481)
!1962 = !DILocation(line: 761, column: 17, scope: !1481)
!1963 = !DILocation(line: 762, column: 17, scope: !1481)
!1964 = !DILocation(line: 763, column: 17, scope: !1481)
!1965 = !DILocation(line: 0, scope: !725, inlinedAt: !1966)
!1966 = distinct !DILocation(line: 765, column: 29, scope: !1716)
!1967 = !DILocation(line: 330, column: 18, scope: !725, inlinedAt: !1966)
!1968 = !DILocation(line: 330, column: 25, scope: !725, inlinedAt: !1966)
!1969 = !DILocation(line: 330, column: 30, scope: !725, inlinedAt: !1966, atomGroup: 1, atomRank: 3)
!1970 = !DILocation(line: 765, column: 25, scope: !1716, atomGroup: 76, atomRank: 1)
!1971 = !DILocation(line: 766, column: 17, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1716, file: !3, line: 765, column: 55)
!1973 = !DILocation(line: 767, column: 13, scope: !1972)
!1974 = !DILocation(line: 769, column: 31, scope: !1975)
!1975 = distinct !DILexicalBlock(scope: !1479, file: !3, line: 769, column: 9)
!1976 = !DILocation(line: 769, column: 23, scope: !1975, atomGroup: 327, atomRank: 1)
!1977 = !DILocation(line: 769, column: 9, scope: !1479, atomGroup: 328, atomRank: 1)
!1978 = !DILocation(line: 770, column: 23, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1980, file: !3, line: 770, column: 17)
!1980 = distinct !DILexicalBlock(scope: !1975, file: !3, line: 769, column: 43)
!1981 = !DILocation(line: 770, column: 17, scope: !1979)
!1982 = !DILocation(line: 770, column: 32, scope: !1979)
!1983 = !DILocation(line: 770, column: 36, scope: !1979, atomGroup: 80, atomRank: 2)
!1984 = !DILocation(line: 770, column: 41, scope: !1979, atomGroup: 80, atomRank: 1)
!1985 = !DILocation(line: 770, column: 50, scope: !1979)
!1986 = !DILocation(line: 770, column: 55, scope: !1979, atomGroup: 81, atomRank: 2)
!1987 = !DILocation(line: 770, column: 41, scope: !1979, atomGroup: 81, atomRank: 1)
!1988 = !DILocation(line: 771, column: 35, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1979, file: !3, line: 770, column: 61)
!1990 = !DILocation(line: 771, column: 17, scope: !1989)
!1991 = !DILocation(line: 772, column: 13, scope: !1989)
!1992 = !DILocation(line: 769, column: 39, scope: !1975, atomGroup: 82, atomRank: 2)
!1993 = !DILocation(line: 769, column: 23, scope: !1975, atomGroup: 78, atomRank: 1)
!1994 = !DILocation(line: 769, column: 9, scope: !1479, atomGroup: 79, atomRank: 1)
!1995 = distinct !{!1995, !1996, !1997}
!1996 = !DILocation(line: 769, column: 9, scope: !1479)
!1997 = !DILocation(line: 773, column: 9, scope: !1479)
!1998 = !DILocation(line: 776, column: 1, scope: !1448, atomGroup: 85, atomRank: 1)
!1999 = !DISubprogram(name: "Port_EsenciaPauseClear", scope: !2000, file: !2000, line: 20, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2000 = !DIFile(filename: "port/include/esencia_pause_view.h", directory: "/tmp/bt3-regresiones-010510")
!2001 = distinct !DISubprogram(name: "BtlMenu_DrawPauseHd", scope: !3, file: !3, line: 507, type: !2002, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2004, keyInstructions: true)
!2002 = !DISubroutineType(types: !2003)
!2003 = !{!10, !716, !10}
!2004 = !{!2005, !2006, !2007, !2010, !2011, !2012, !2013, !2014, !2017, !2018, !2019, !2020, !2021, !2022, !2023, !2026, !2027, !2030, !2033, !2034, !2036, !2037, !2038, !2039}
!2005 = !DILocalVariable(name: "menu", arg: 1, scope: !2001, file: !3, line: 507, type: !716)
!2006 = !DILocalVariable(name: "pad", arg: 2, scope: !2001, file: !3, line: 507, type: !10)
!2007 = !DILocalVariable(name: "rows", scope: !2001, file: !3, line: 508, type: !2008)
!2008 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 15360, elements: !2009)
!2009 = !{!176, !290}
!2010 = !DILocalVariable(name: "count", scope: !2001, file: !3, line: 509, type: !10)
!2011 = !DILocalVariable(name: "i", scope: !2001, file: !3, line: 509, type: !10)
!2012 = !DILocalVariable(name: "selected", scope: !2001, file: !3, line: 509, type: !10)
!2013 = !DILocalVariable(name: "disabled", scope: !2001, file: !3, line: 510, type: !43)
!2014 = !DILocalVariable(name: "top", scope: !2001, file: !3, line: 511, type: !2015)
!2015 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2016, size: 32)
!2016 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !57)
!2017 = !DILocalVariable(name: "english", scope: !2001, file: !3, line: 514, type: !1485)
!2018 = !DILocalVariable(name: "root", scope: !2001, file: !3, line: 515, type: !1485)
!2019 = !DILocalVariable(name: "cpu", scope: !2001, file: !3, line: 516, type: !1485)
!2020 = !DILocalVariable(name: "tournament", scope: !2001, file: !3, line: 518, type: !1485)
!2021 = !DILocalVariable(name: "surrender", scope: !2001, file: !3, line: 519, type: !1485)
!2022 = !DILocalVariable(name: "confirmation", scope: !2001, file: !3, line: 522, type: !1485)
!2023 = !DILocalVariable(name: "text", scope: !2024, file: !3, line: 527, type: !1485)
!2024 = distinct !DILexicalBlock(scope: !2025, file: !3, line: 526, column: 31)
!2025 = distinct !DILexicalBlock(scope: !2001, file: !3, line: 526, column: 5)
!2026 = !DILocalVariable(name: "label", scope: !2024, file: !3, line: 532, type: !254)
!2027 = !DILocalVariable(name: "c", scope: !2028, file: !3, line: 542, type: !10)
!2028 = distinct !DILexicalBlock(scope: !2029, file: !3, line: 541, column: 20)
!2029 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 541, column: 13)
!2030 = !DILocalVariable(name: "__r2l1", scope: !2031, file: !3, line: 544, type: !6)
!2031 = distinct !DILexicalBlock(scope: !2032, file: !3, line: 544, column: 21)
!2032 = distinct !DILexicalBlock(scope: !2029, file: !3, line: 544, column: 20)
!2033 = !DILocalVariable(name: "__r2l2", scope: !2031, file: !3, line: 544, type: !281)
!2034 = !DILocalVariable(name: "__r2l3", scope: !2035, file: !3, line: 552, type: !11)
!2035 = distinct !DILexicalBlock(scope: !2001, file: !3, line: 552, column: 6)
!2036 = !DILocalVariable(name: "__r2l4", scope: !2035, file: !3, line: 552, type: !10)
!2037 = !DILocalVariable(name: "__r2l5", scope: !2035, file: !3, line: 552, type: !43)
!2038 = !DILocalVariable(name: "__r2l6", scope: !2035, file: !3, line: 552, type: !10)
!2039 = !DILocalVariable(name: "__r2l7", scope: !2035, file: !3, line: 552, type: !281)
!2040 = distinct !DIAssignID()
!2041 = !DILocation(line: 0, scope: !2001)
!2042 = !DILocation(line: 508, column: 5, scope: !2001)
!2043 = !DILocation(line: 511, column: 58, scope: !2001)
!2044 = !DILocation(line: 511, column: 40, scope: !2001, atomGroup: 4, atomRank: 3)
!2045 = !DILocation(line: 511, column: 40, scope: !2001, atomGroup: 4, atomRank: 2)
!2046 = !DILocation(line: 514, column: 23, scope: !2001)
!2047 = !DILocation(line: 514, column: 53, scope: !2001, atomGroup: 5, atomRank: 3)
!2048 = !DILocation(line: 515, column: 24, scope: !2001, atomGroup: 6, atomRank: 3)
!2049 = !DILocation(line: 515, column: 24, scope: !2001, atomGroup: 6, atomRank: 2)
!2050 = !DILocation(line: 516, column: 26, scope: !2001)
!2051 = !DILocation(line: 516, column: 32, scope: !2001, atomGroup: 7, atomRank: 3)
!2052 = !DILocation(line: 518, column: 26, scope: !2001, atomGroup: 8, atomRank: 2)
!2053 = !DILocation(line: 519, column: 31, scope: !2001, atomGroup: 10, atomRank: 1)
!2054 = !DILocation(line: 524, column: 20, scope: !2055, atomGroup: 304, atomRank: 1)
!2055 = distinct !DILexicalBlock(scope: !2001, file: !3, line: 524, column: 9)
!2056 = !DILocation(line: 524, column: 29, scope: !2055)
!2057 = !DILocation(line: 519, column: 35, scope: !2001)
!2058 = !DILocation(line: 519, column: 35, scope: !2001, atomGroup: 11, atomRank: 2)
!2059 = !DILocation(line: 519, column: 54, scope: !2001, atomGroup: 11, atomRank: 1)
!2060 = !DILocation(line: 519, column: 77, scope: !2001)
!2061 = !DILocation(line: 519, column: 81, scope: !2001, atomGroup: 13, atomRank: 2)
!2062 = !DILocation(line: 519, column: 85, scope: !2001, atomGroup: 13, atomRank: 1)
!2063 = !DILocation(line: 519, column: 103, scope: !2001)
!2064 = !DILocation(line: 519, column: 97, scope: !2001, atomGroup: 14, atomRank: 2)
!2065 = !DILocation(line: 519, column: 109, scope: !2001, atomGroup: 14, atomRank: 1)
!2066 = !DILocation(line: 520, column: 14, scope: !2001)
!2067 = !DILocation(line: 520, column: 9, scope: !2001)
!2068 = !DILocation(line: 520, column: 31, scope: !2001)
!2069 = !DILocation(line: 520, column: 33, scope: !2001, atomGroup: 15, atomRank: 2)
!2070 = !DILocation(line: 520, column: 40, scope: !2001, atomGroup: 15, atomRank: 1)
!2071 = !DILocation(line: 520, column: 65, scope: !2001)
!2072 = !DILocation(line: 520, column: 70, scope: !2001)
!2073 = !DILocation(line: 520, column: 68, scope: !2001, atomGroup: 16, atomRank: 2)
!2074 = !DILocation(line: 520, column: 75, scope: !2001, atomGroup: 16, atomRank: 1)
!2075 = !DILocation(line: 521, column: 15, scope: !2001)
!2076 = !DILocation(line: 521, column: 20, scope: !2001, atomGroup: 17, atomRank: 2)
!2077 = !DILocation(line: 521, column: 24, scope: !2001, atomGroup: 17, atomRank: 1)
!2078 = !DILocation(line: 521, column: 33, scope: !2001)
!2079 = !DILocation(line: 521, column: 42, scope: !2001)
!2080 = !DILocation(line: 521, column: 24, scope: !2001)
!2081 = !DILocation(line: 522, column: 34, scope: !2001, atomGroup: 19, atomRank: 1)
!2082 = !DILocation(line: 522, column: 57, scope: !2001)
!2083 = !DILocation(line: 522, column: 62, scope: !2001, atomGroup: 21, atomRank: 2)
!2084 = !DILocation(line: 522, column: 66, scope: !2001, atomGroup: 21, atomRank: 1)
!2085 = !DILocation(line: 522, column: 75, scope: !2001)
!2086 = !DILocation(line: 522, column: 84, scope: !2001)
!2087 = !DILocation(line: 522, column: 69, scope: !2001, atomGroup: 22, atomRank: 2)
!2088 = !DILocation(line: 522, column: 93, scope: !2001, atomGroup: 22, atomRank: 1)
!2089 = !DILocation(line: 523, column: 9, scope: !2001)
!2090 = !DILocation(line: 523, column: 33, scope: !2001, atomGroup: 23, atomRank: 2)
!2091 = !DILocation(line: 523, column: 36, scope: !2001, atomGroup: 23, atomRank: 1)
!2092 = !DILocation(line: 523, column: 39, scope: !2001)
!2093 = !DILocation(line: 523, column: 63, scope: !2001, atomGroup: 24, atomRank: 2)
!2094 = !DILocation(line: 523, column: 67, scope: !2001, atomGroup: 24, atomRank: 1)
!2095 = !DILocation(line: 523, column: 70, scope: !2001)
!2096 = !DILocation(line: 523, column: 94, scope: !2001)
!2097 = !DILocation(line: 524, column: 20, scope: !2055, atomGroup: 303, atomRank: 1)
!2098 = !DILocation(line: 524, column: 37, scope: !2055, atomGroup: 26, atomRank: 1)
!2099 = !DILocation(line: 525, column: 5, scope: !2001)
!2100 = !DILocation(line: 526, column: 21, scope: !2025)
!2101 = !DILocation(line: 526, column: 14, scope: !2025, atomGroup: 308, atomRank: 1)
!2102 = !DILocation(line: 526, column: 5, scope: !2001, atomGroup: 309, atomRank: 1)
!2103 = !DILocation(line: 527, column: 30, scope: !2024)
!2104 = !DILocation(line: 527, column: 24, scope: !2024)
!2105 = !DILocation(line: 527, column: 24, scope: !2024, atomGroup: 32, atomRank: 3)
!2106 = !DILocation(line: 527, column: 24, scope: !2024, atomGroup: 32, atomRank: 2)
!2107 = !DILocation(line: 0, scope: !2024)
!2108 = !DILocation(line: 528, column: 17, scope: !2109, atomGroup: 33, atomRank: 2)
!2109 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 528, column: 13)
!2110 = !DILocation(line: 528, column: 17, scope: !2109, atomGroup: 33, atomRank: 1)
!2111 = !DILocation(line: 529, column: 17, scope: !2112, atomGroup: 34, atomRank: 2)
!2112 = distinct !DILexicalBlock(scope: !2113, file: !3, line: 529, column: 16)
!2113 = distinct !DILexicalBlock(scope: !2109, file: !3, line: 528, column: 21)
!2114 = !DILocation(line: 529, column: 20, scope: !2112, atomGroup: 34, atomRank: 1)
!2115 = !DILocation(line: 532, column: 43, scope: !2024, atomGroup: 41, atomRank: 1)
!2116 = !DILocation(line: 0, scope: !247, inlinedAt: !2117)
!2117 = distinct !DILocation(line: 532, column: 53, scope: !2024)
!2118 = !DILocation(line: 504, column: 23, scope: !247, inlinedAt: !2117, atomGroup: 2, atomRank: 2)
!2119 = !DILocation(line: 504, column: 12, scope: !247, inlinedAt: !2117, atomGroup: 2, atomRank: 1)
!2120 = !DILocation(line: 504, column: 60, scope: !247, inlinedAt: !2117)
!2121 = !DILocation(line: 504, column: 12, scope: !247, inlinedAt: !2117)
!2122 = !DILocation(line: 504, column: 12, scope: !247, inlinedAt: !2117, atomGroup: 1, atomRank: 3)
!2123 = !DILocation(line: 504, column: 12, scope: !247, inlinedAt: !2117, atomGroup: 1, atomRank: 2)
!2124 = !DILocation(line: 532, column: 43, scope: !2024)
!2125 = !DILocation(line: 532, column: 43, scope: !2024, atomGroup: 40, atomRank: 3)
!2126 = !DILocation(line: 532, column: 43, scope: !2024, atomGroup: 40, atomRank: 2)
!2127 = !DILocation(line: 533, column: 23, scope: !2128, atomGroup: 42, atomRank: 1)
!2128 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 533, column: 12)
!2129 = !DILocation(line: 534, column: 31, scope: !2130)
!2130 = distinct !DILexicalBlock(scope: !2131, file: !3, line: 534, column: 16)
!2131 = distinct !DILexicalBlock(scope: !2128, file: !3, line: 533, column: 53)
!2132 = !DILocation(line: 534, column: 35, scope: !2130, atomGroup: 45, atomRank: 2)
!2133 = !DILocation(line: 534, column: 35, scope: !2130, atomGroup: 45, atomRank: 1)
!2134 = !DILocation(line: 535, column: 36, scope: !2135)
!2135 = distinct !DILexicalBlock(scope: !2130, file: !3, line: 535, column: 21)
!2136 = !DILocation(line: 535, column: 40, scope: !2135, atomGroup: 47, atomRank: 2)
!2137 = !DILocation(line: 535, column: 40, scope: !2135, atomGroup: 47, atomRank: 1)
!2138 = !DILocation(line: 536, column: 36, scope: !2139)
!2139 = distinct !DILexicalBlock(scope: !2135, file: !3, line: 536, column: 21)
!2140 = !DILocation(line: 536, column: 38, scope: !2139, atomGroup: 49, atomRank: 2)
!2141 = !DILocation(line: 536, column: 38, scope: !2139, atomGroup: 49, atomRank: 1)
!2142 = !DILocation(line: 536, column: 51, scope: !2139)
!2143 = !DILocation(line: 536, column: 51, scope: !2139, atomGroup: 51, atomRank: 2)
!2144 = !DILocation(line: 536, column: 51, scope: !2139, atomGroup: 51, atomRank: 1)
!2145 = !DILocation(line: 536, column: 51, scope: !2139, atomGroup: 50, atomRank: 2)
!2146 = !DILocation(line: 536, column: 45, scope: !2139)
!2147 = !DILocation(line: 538, column: 14, scope: !2148, atomGroup: 52, atomRank: 2)
!2148 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 538, column: 13)
!2149 = !DILocation(line: 538, column: 20, scope: !2148, atomGroup: 52, atomRank: 1)
!2150 = !DILocation(line: 538, column: 59, scope: !2148)
!2151 = !DILocation(line: 538, column: 53, scope: !2148)
!2152 = !DILocation(line: 538, column: 68, scope: !2148)
!2153 = !DILocation(line: 538, column: 70, scope: !2148, atomGroup: 55, atomRank: 2)
!2154 = !DILocation(line: 538, column: 50, scope: !2148, atomGroup: 55, atomRank: 1)
!2155 = !DILocation(line: 541, column: 13, scope: !2029, atomGroup: 57, atomRank: 2)
!2156 = !DILocation(line: 541, column: 13, scope: !2029, atomGroup: 57, atomRank: 1)
!2157 = !DILocation(line: 0, scope: !2028)
!2158 = !DILocation(line: 543, column: 23, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2028, file: !3, line: 543, column: 13)
!2160 = !DILocation(line: 543, column: 23, scope: !2159, atomGroup: 306, atomRank: 2)
!2161 = !DILocation(line: 543, column: 13, scope: !2028, atomGroup: 307, atomRank: 1)
!2162 = !DILocation(line: 543, column: 32, scope: !2159, atomGroup: 59, atomRank: 1)
!2163 = !DILocation(line: 543, column: 49, scope: !2159)
!2164 = !DILocation(line: 543, column: 63, scope: !2159, atomGroup: 61, atomRank: 1)
!2165 = !DILocation(line: 543, column: 23, scope: !2159, atomGroup: 59, atomRank: 2)
!2166 = !DILocation(line: 543, column: 13, scope: !2028, atomGroup: 60, atomRank: 1)
!2167 = distinct !{!2167, !2168, !2169}
!2168 = !DILocation(line: 543, column: 13, scope: !2028)
!2169 = !DILocation(line: 543, column: 71, scope: !2028)
!2170 = !DILocation(line: 544, column: 45, scope: !2031, atomGroup: 64, atomRank: 2)
!2171 = !DILocation(line: 0, scope: !2031)
!2172 = !DILocation(line: 544, column: 95, scope: !2031)
!2173 = !DILocation(line: 544, column: 109, scope: !2031)
!2174 = !DILocation(line: 544, column: 147, scope: !2032, atomGroup: 66, atomRank: 2)
!2175 = !DILocation(line: 544, column: 147, scope: !2032, atomGroup: 66, atomRank: 1)
!2176 = !DILocation(line: 547, column: 19, scope: !2177)
!2177 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 547, column: 13)
!2178 = !DILocation(line: 547, column: 25, scope: !2177, atomGroup: 68, atomRank: 2)
!2179 = !DILocation(line: 547, column: 25, scope: !2177, atomGroup: 68, atomRank: 1)
!2180 = !DILocation(line: 548, column: 19, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !2024, file: !3, line: 548, column: 13)
!2182 = !DILocation(line: 548, column: 13, scope: !2181)
!2183 = !DILocation(line: 548, column: 28, scope: !2181)
!2184 = !DILocation(line: 548, column: 13, scope: !2181, atomGroup: 70, atomRank: 2)
!2185 = !DILocation(line: 548, column: 13, scope: !2181, atomGroup: 70, atomRank: 1)
!2186 = !DILocation(line: 549, column: 14, scope: !2024, atomGroup: 72, atomRank: 2)
!2187 = !DILocation(line: 550, column: 5, scope: !2025)
!2188 = !DILocation(line: 526, column: 28, scope: !2025, atomGroup: 73, atomRank: 2)
!2189 = !DILocation(line: 526, column: 14, scope: !2025, atomGroup: 30, atomRank: 1)
!2190 = !DILocation(line: 526, column: 5, scope: !2001, atomGroup: 31, atomRank: 1)
!2191 = distinct !{!2191, !2192, !2193}
!2192 = !DILocation(line: 526, column: 5, scope: !2001)
!2193 = !DILocation(line: 550, column: 5, scope: !2001)
!2194 = !DILocation(line: 551, column: 10, scope: !2195, atomGroup: 75, atomRank: 2)
!2195 = distinct !DILexicalBlock(scope: !2001, file: !3, line: 551, column: 9)
!2196 = !DILocation(line: 551, column: 9, scope: !2195, atomGroup: 75, atomRank: 1)
!2197 = !DILocation(line: 552, column: 30, scope: !2035, atomGroup: 78, atomRank: 1)
!2198 = !DILocation(line: 552, column: 43, scope: !2035, atomGroup: 79, atomRank: 2)
!2199 = !DILocation(line: 552, column: 54, scope: !2035, atomGroup: 79, atomRank: 1)
!2200 = !DILocation(line: 552, column: 57, scope: !2035)
!2201 = !DILocation(line: 552, column: 54, scope: !2035)
!2202 = !DILocation(line: 552, column: 43, scope: !2035)
!2203 = !DILocation(line: 552, column: 88, scope: !2035, atomGroup: 80, atomRank: 1)
!2204 = !DILocation(line: 552, column: 117, scope: !2035)
!2205 = !DILocation(line: 552, column: 117, scope: !2035, atomGroup: 82, atomRank: 2)
!2206 = !DILocation(line: 552, column: 117, scope: !2035, atomGroup: 82, atomRank: 1)
!2207 = !DILocation(line: 552, column: 98, scope: !2035)
!2208 = !DILocation(line: 552, column: 30, scope: !2035, atomGroup: 77, atomRank: 2)
!2209 = !DILocation(line: 0, scope: !2035)
!2210 = !DILocation(line: 552, column: 274, scope: !2035)
!2211 = !DILocation(line: 553, column: 5, scope: !2001, atomGroup: 87, atomRank: 1)
!2212 = !DILocation(line: 554, column: 1, scope: !2001)
!2213 = !DILocation(line: 554, column: 1, scope: !2001, atomGroup: 88, atomRank: 1)
!2214 = distinct !DISubprogram(name: "BtlText_PublishEsencia", scope: !3, file: !3, line: 109, type: !2215, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2217, keyInstructions: true)
!2215 = !DISubroutineType(types: !2216)
!2216 = !{!10, !10, !10, !10}
!2217 = !{!2218, !2219, !2220, !2221, !2236, !2237, !2238, !2264, !2265, !2266, !2267, !2270, !2271, !2274, !2275}
!2218 = !DILocalVariable(name: "x", arg: 1, scope: !2214, file: !3, line: 109, type: !10)
!2219 = !DILocalVariable(name: "y", arg: 2, scope: !2214, file: !3, line: 109, type: !10)
!2220 = !DILocalVariable(name: "width", arg: 3, scope: !2214, file: !3, line: 109, type: !10)
!2221 = !DILocalVariable(name: "work", scope: !2214, file: !3, line: 110, type: !2222)
!2222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2223, size: 32)
!2223 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuWork", file: !16, line: 127, baseType: !2224)
!2224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuWork", file: !16, line: 117, size: 2304, elements: !2225)
!2225 = !{!2226, !2227, !2228, !2229, !2230, !2231, !2232, !2233, !2234}
!2226 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2224, file: !16, line: 118, baseType: !102, size: 32)
!2227 = !DIDerivedType(tag: DW_TAG_member, name: "skillList", scope: !2224, file: !16, line: 119, baseType: !10, size: 32, offset: 32)
!2228 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !2224, file: !16, line: 120, baseType: !10, size: 32, offset: 64)
!2229 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !2224, file: !16, line: 121, baseType: !10, size: 32, offset: 96)
!2230 = !DIDerivedType(tag: DW_TAG_member, name: "padType", scope: !2224, file: !16, line: 122, baseType: !10, size: 32, offset: 128)
!2231 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !2224, file: !16, line: 123, baseType: !56, size: 32, offset: 160)
!2232 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !2224, file: !16, line: 124, baseType: !47, size: 32, offset: 192)
!2233 = !DIDerivedType(tag: DW_TAG_member, name: "text2", scope: !2224, file: !16, line: 125, baseType: !47, size: 32, offset: 224)
!2234 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !2224, file: !16, line: 126, baseType: !2235, size: 2048, offset: 256)
!2235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1457, size: 2048, elements: !69)
!2236 = !DILocalVariable(name: "list", scope: !2214, file: !3, line: 111, type: !1456)
!2237 = !DILocalVariable(name: "script", scope: !2214, file: !3, line: 112, type: !47)
!2238 = !DILocalVariable(name: "view", scope: !2214, file: !3, line: 113, type: !2239)
!2239 = !DIDerivedType(tag: DW_TAG_typedef, name: "EsenciaSkillPage", file: !2000, line: 15, baseType: !2240)
!2240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EsenciaSkillPage", file: !2000, line: 7, size: 17440, elements: !2241)
!2241 = !{!2242, !2244, !2247, !2250, !2251, !2252, !2254, !2255, !2256, !2257, !2258, !2259, !2260, !2261, !2262, !2263}
!2242 = !DIDerivedType(tag: DW_TAG_member, name: "category", scope: !2240, file: !2000, line: 8, baseType: !2243, size: 1280)
!2243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 1280, elements: !289)
!2244 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !2240, file: !2000, line: 9, baseType: !2245, size: 8960, offset: 1280)
!2245 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 8960, elements: !2246)
!2246 = !{!154, !290}
!2247 = !DIDerivedType(tag: DW_TAG_member, name: "details", scope: !2240, file: !2000, line: 10, baseType: !2248, size: 6400, offset: 10240)
!2248 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 6400, elements: !2249)
!2249 = !{!261, !290}
!2250 = !DIDerivedType(tag: DW_TAG_member, name: "detailCount", scope: !2240, file: !2000, line: 11, baseType: !11, size: 32, offset: 16640)
!2251 = !DIDerivedType(tag: DW_TAG_member, name: "disabled", scope: !2240, file: !2000, line: 12, baseType: !17, size: 32, offset: 16672)
!2252 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2240, file: !2000, line: 13, baseType: !2253, size: 224, offset: 16704)
!2253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !153)
!2254 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !2240, file: !2000, line: 13, baseType: !2253, size: 224, offset: 16928)
!2255 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17152)
!2256 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17184)
!2257 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17216)
!2258 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17248)
!2259 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17280)
!2260 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17312)
!2261 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17344)
!2262 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17376)
!2263 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !2240, file: !2000, line: 14, baseType: !11, size: 32, offset: 17408)
!2264 = !DILocalVariable(name: "page", scope: !2214, file: !3, line: 114, type: !10)
!2265 = !DILocalVariable(name: "entry", scope: !2214, file: !3, line: 114, type: !10)
!2266 = !DILocalVariable(name: "line", scope: !2214, file: !3, line: 115, type: !47)
!2267 = !DILocalVariable(name: "p", scope: !2268, file: !3, line: 123, type: !47)
!2268 = distinct !DILexicalBlock(scope: !2269, file: !3, line: 122, column: 67)
!2269 = distinct !DILexicalBlock(scope: !2214, file: !3, line: 122, column: 5)
!2270 = !DILocalVariable(name: "unlocked", scope: !2268, file: !3, line: 124, type: !10)
!2271 = !DILocalVariable(name: "start", scope: !2272, file: !3, line: 138, type: !296)
!2272 = distinct !DILexicalBlock(scope: !2273, file: !3, line: 136, column: 35)
!2273 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 135, column: 13)
!2274 = !DILocalVariable(name: "detail", scope: !2272, file: !3, line: 139, type: !288)
!2275 = !DILocalVariable(name: "n", scope: !2272, file: !3, line: 140, type: !10)
!2276 = distinct !DIAssignID()
!2277 = !DILocation(line: 0, scope: !2214)
!2278 = distinct !DIAssignID()
!2279 = !DILocation(line: 0, scope: !2268)
!2280 = distinct !DIAssignID()
!2281 = !DILocation(line: 0, scope: !2272)
!2282 = !DILocation(line: 885, column: 12, scope: !2283, inlinedAt: !2287, atomGroup: 1, atomRank: 3)
!2283 = distinct !DISubprogram(name: "BtlMenu_GetWork", scope: !3, file: !3, line: 884, type: !2284, scopeLine: 884, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!2284 = !DISubroutineType(types: !2285)
!2285 = !{!2286}
!2286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2223, size: 64)
!2287 = distinct !DILocation(line: 110, column: 41, scope: !2214)
!2288 = !DILocation(line: 111, column: 48, scope: !2214)
!2289 = !DILocation(line: 111, column: 59, scope: !2214)
!2290 = !DILocation(line: 111, column: 42, scope: !2214, atomGroup: 2, atomRank: 2)
!2291 = !DILocation(line: 1227, column: 22, scope: !2292, inlinedAt: !2295)
!2292 = distinct !DISubprogram(name: "BtlMenu_GetScript", scope: !3, file: !3, line: 1226, type: !2293, scopeLine: 1226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!2293 = !DISubroutineType(types: !2294)
!2294 = !{!6}
!2295 = distinct !DILocation(line: 112, column: 35, scope: !2214)
!2296 = !DILocation(line: 1227, column: 22, scope: !2292, inlinedAt: !2295, atomGroup: 1, atomRank: 3)
!2297 = !DILocation(line: 113, column: 5, scope: !2214)
!2298 = !DILocation(line: 113, column: 22, scope: !2214, atomGroup: 4, atomRank: 1)
!2299 = distinct !DIAssignID()
!2300 = distinct !DIAssignID()
!2301 = !DILocation(line: 117, column: 16, scope: !2302, atomGroup: 7, atomRank: 2)
!2302 = distinct !DILexicalBlock(scope: !2214, file: !3, line: 117, column: 9)
!2303 = !DILocation(line: 117, column: 21, scope: !2302, atomGroup: 7, atomRank: 1)
!2304 = !DILocation(line: 117, column: 30, scope: !2302)
!2305 = !DILocation(line: 117, column: 36, scope: !2302, atomGroup: 8, atomRank: 2)
!2306 = !DILocation(line: 117, column: 41, scope: !2302, atomGroup: 8, atomRank: 1)
!2307 = !DILocation(line: 117, column: 55, scope: !2302)
!2308 = !DILocation(line: 117, column: 60, scope: !2302, atomGroup: 9, atomRank: 2)
!2309 = !DILocation(line: 117, column: 41, scope: !2302, atomGroup: 9, atomRank: 1)
!2310 = !DILocation(line: 118, column: 10, scope: !2214)
!2311 = !DILocation(line: 118, column: 12, scope: !2214, atomGroup: 11, atomRank: 1)
!2312 = distinct !DIAssignID()
!2313 = !DILocation(line: 118, column: 22, scope: !2214)
!2314 = !DILocation(line: 118, column: 24, scope: !2214, atomGroup: 12, atomRank: 1)
!2315 = distinct !DIAssignID()
!2316 = !DILocation(line: 118, column: 34, scope: !2214)
!2317 = !DILocation(line: 118, column: 40, scope: !2214, atomGroup: 13, atomRank: 1)
!2318 = distinct !DIAssignID()
!2319 = !DILocation(line: 119, column: 10, scope: !2214)
!2320 = !DILocation(line: 119, column: 15, scope: !2214, atomGroup: 14, atomRank: 1)
!2321 = distinct !DIAssignID()
!2322 = !DILocation(line: 119, column: 34, scope: !2214)
!2323 = !DILocation(line: 119, column: 40, scope: !2214, atomGroup: 15, atomRank: 1)
!2324 = distinct !DIAssignID()
!2325 = !DILocation(line: 120, column: 25, scope: !2214)
!2326 = !DILocation(line: 120, column: 19, scope: !2214)
!2327 = !DILocation(line: 120, column: 19, scope: !2214, atomGroup: 16, atomRank: 2)
!2328 = !DILocation(line: 120, column: 10, scope: !2214)
!2329 = !DILocation(line: 120, column: 17, scope: !2214, atomGroup: 16, atomRank: 1)
!2330 = distinct !DIAssignID()
!2331 = !DILocation(line: 120, column: 64, scope: !2214)
!2332 = !DILocation(line: 120, column: 58, scope: !2214)
!2333 = !DILocation(line: 120, column: 58, scope: !2214, atomGroup: 17, atomRank: 2)
!2334 = !DILocation(line: 120, column: 50, scope: !2214)
!2335 = !DILocation(line: 120, column: 56, scope: !2214, atomGroup: 17, atomRank: 1)
!2336 = distinct !DIAssignID()
!2337 = !DILocation(line: 121, column: 27, scope: !2214)
!2338 = !DILocation(line: 121, column: 21, scope: !2214)
!2339 = !DILocation(line: 121, column: 46, scope: !2214, atomGroup: 18, atomRank: 2)
!2340 = !DILocation(line: 121, column: 10, scope: !2214)
!2341 = !DILocation(line: 121, column: 19, scope: !2214, atomGroup: 18, atomRank: 1)
!2342 = distinct !DIAssignID()
!2343 = !DILocation(line: 122, column: 24, scope: !2214, atomGroup: 19, atomRank: 2)
!2344 = !DILocation(line: 122, column: 29, scope: !2269)
!2345 = !DILocation(line: 122, column: 5, scope: !2214, atomGroup: 318, atomRank: 1)
!2346 = !DILocation(line: 122, column: 5, scope: !2214, atomGroup: 319, atomRank: 1)
!2347 = !DILocation(line: 123, column: 9, scope: !2268)
!2348 = !DILocation(line: 123, column: 30, scope: !2268, atomGroup: 22, atomRank: 1)
!2349 = distinct !DIAssignID()
!2350 = !DILocation(line: 125, column: 46, scope: !2351)
!2351 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 125, column: 13)
!2352 = !DILocation(line: 125, column: 14, scope: !2351)
!2353 = !DILocation(line: 125, column: 14, scope: !2351, atomGroup: 23, atomRank: 2)
!2354 = !DILocation(line: 125, column: 13, scope: !2351, atomGroup: 23, atomRank: 1)
!2355 = !DILocation(line: 126, column: 20, scope: !2268, atomGroup: 25, atomRank: 2)
!2356 = !DILocation(line: 127, column: 14, scope: !2357)
!2357 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 127, column: 13)
!2358 = !DILocation(line: 127, column: 13, scope: !2357)
!2359 = !DILocation(line: 127, column: 16, scope: !2357, atomGroup: 26, atomRank: 1)
!2360 = !DILocation(line: 129, column: 20, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2362, file: !3, line: 128, column: 24)
!2362 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 128, column: 13)
!2363 = !DILocation(line: 129, column: 25, scope: !2361, atomGroup: 29, atomRank: 2)
!2364 = !DILocation(line: 131, column: 30, scope: !2365)
!2365 = distinct !DILexicalBlock(scope: !2361, file: !3, line: 131, column: 17)
!2366 = !DILocation(line: 131, column: 22, scope: !2365, atomGroup: 31, atomRank: 2)
!2367 = !DILocation(line: 131, column: 22, scope: !2365, atomGroup: 31, atomRank: 1)
!2368 = !DILocation(line: 131, column: 73, scope: !2365)
!2369 = !DILocation(line: 131, column: 71, scope: !2365)
!2370 = !DILocation(line: 131, column: 36, scope: !2365)
!2371 = !DILocation(line: 134, column: 26, scope: !2372)
!2372 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 134, column: 13)
!2373 = !DILocation(line: 134, column: 18, scope: !2372, atomGroup: 33, atomRank: 2)
!2374 = !DILocation(line: 134, column: 18, scope: !2372, atomGroup: 33, atomRank: 1)
!2375 = !DILocation(line: 135, column: 24, scope: !2273, atomGroup: 35, atomRank: 1)
!2376 = !DILocation(line: 135, column: 69, scope: !2273)
!2377 = !DILocation(line: 135, column: 50, scope: !2273)
!2378 = !DILocation(line: 135, column: 47, scope: !2273, atomGroup: 37, atomRank: 2)
!2379 = !DILocation(line: 135, column: 75, scope: !2273, atomGroup: 37, atomRank: 1)
!2380 = !DILocation(line: 138, column: 56, scope: !2272)
!2381 = !DILocation(line: 138, column: 53, scope: !2272)
!2382 = !DILocation(line: 138, column: 50, scope: !2272, atomGroup: 39, atomRank: 2)
!2383 = !DILocation(line: 139, column: 13, scope: !2272)
!2384 = !DILocation(line: 141, column: 13, scope: !2272)
!2385 = !DILocation(line: 141, column: 20, scope: !2272)
!2386 = !DILocation(line: 141, column: 29, scope: !2272, atomGroup: 41, atomRank: 1)
!2387 = !DILocation(line: 141, column: 73, scope: !2272)
!2388 = !DILocation(line: 142, column: 17, scope: !2389)
!2389 = distinct !DILexicalBlock(scope: !2272, file: !3, line: 141, column: 83)
!2390 = !DILocation(line: 142, column: 27, scope: !2389, atomGroup: 45, atomRank: 1)
!2391 = !DILocation(line: 141, column: 29, scope: !2272, atomGroup: 345, atomRank: 1)
!2392 = !DILocation(line: 142, column: 27, scope: !2389, atomGroup: 347, atomRank: 1)
!2393 = !DILocation(line: 141, column: 29, scope: !2272, atomGroup: 348, atomRank: 1)
!2394 = !DILocation(line: 142, column: 27, scope: !2389, atomGroup: 350, atomRank: 1)
!2395 = !DILocation(line: 141, column: 29, scope: !2272, atomGroup: 351, atomRank: 1)
!2396 = !DILocation(line: 141, column: 76, scope: !2272)
!2397 = !DILocation(line: 141, column: 13, scope: !2272, atomGroup: 352, atomRank: 1)
!2398 = !DILocation(line: 142, column: 27, scope: !2389, atomGroup: 353, atomRank: 1)
!2399 = distinct !{!2399, !2384, !2400}
!2400 = !DILocation(line: 144, column: 13, scope: !2272)
!2401 = !DILocation(line: 145, column: 13, scope: !2272)
!2402 = !DILocation(line: 145, column: 22, scope: !2272, atomGroup: 47, atomRank: 1)
!2403 = !DILocation(line: 146, column: 17, scope: !2404)
!2404 = distinct !DILexicalBlock(scope: !2272, file: !3, line: 146, column: 17)
!2405 = !DILocation(line: 146, column: 20, scope: !2404, atomGroup: 48, atomRank: 2)
!2406 = !DILocation(line: 0, scope: !2404)
!2407 = !DILocation(line: 146, column: 20, scope: !2404, atomGroup: 48, atomRank: 1)
!2408 = !DILocation(line: 146, column: 28, scope: !2404)
!2409 = !DILocation(line: 147, column: 18, scope: !2404)
!2410 = !DILocation(line: 148, column: 35, scope: !2411)
!2411 = distinct !DILexicalBlock(scope: !2272, file: !3, line: 148, column: 17)
!2412 = !DILocation(line: 148, column: 17, scope: !2411)
!2413 = !DILocation(line: 148, column: 17, scope: !2411, atomGroup: 49, atomRank: 2)
!2414 = !DILocation(line: 148, column: 17, scope: !2411, atomGroup: 49, atomRank: 1)
!2415 = !DILocation(line: 149, column: 33, scope: !2411, atomGroup: 50, atomRank: 2)
!2416 = !DILocation(line: 149, column: 33, scope: !2411, atomGroup: 50, atomRank: 1)
!2417 = distinct !DIAssignID()
!2418 = !DILocation(line: 149, column: 17, scope: !2411)
!2419 = !DILocation(line: 150, column: 9, scope: !2273)
!2420 = !DILocation(line: 151, column: 14, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 151, column: 13)
!2422 = !DILocation(line: 151, column: 13, scope: !2421)
!2423 = !DILocation(line: 150, column: 9, scope: !2272)
!2424 = !DILocation(line: 151, column: 16, scope: !2421, atomGroup: 51, atomRank: 2)
!2425 = !DILocation(line: 151, column: 16, scope: !2421, atomGroup: 51, atomRank: 1)
!2426 = !DILocation(line: 152, column: 14, scope: !2268, atomGroup: 53, atomRank: 2)
!2427 = !DILocation(line: 153, column: 26, scope: !2428)
!2428 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 153, column: 13)
!2429 = !DILocation(line: 153, column: 19, scope: !2428, atomGroup: 54, atomRank: 2)
!2430 = !DILocation(line: 153, column: 33, scope: !2428, atomGroup: 54, atomRank: 1)
!2431 = !DILocation(line: 154, column: 14, scope: !2432, atomGroup: 57, atomRank: 2)
!2432 = distinct !DILexicalBlock(scope: !2268, file: !3, line: 154, column: 13)
!2433 = !DILocation(line: 154, column: 13, scope: !2432, atomGroup: 57, atomRank: 1)
!2434 = !DILocation(line: 154, column: 44, scope: !2432)
!2435 = !DILocation(line: 154, column: 38, scope: !2432)
!2436 = !DILocation(line: 154, column: 38, scope: !2432, atomGroup: 58, atomRank: 2)
!2437 = !DILocation(line: 154, column: 38, scope: !2432, atomGroup: 58, atomRank: 1)
!2438 = distinct !DIAssignID()
!2439 = !DILocation(line: 154, column: 24, scope: !2432)
!2440 = !DILocation(line: 155, column: 33, scope: !2268)
!2441 = !DILocation(line: 155, column: 38, scope: !2268, atomGroup: 60, atomRank: 2)
!2442 = !DILocation(line: 155, column: 33, scope: !2268, atomGroup: 60, atomRank: 1)
!2443 = !DILocation(line: 155, column: 50, scope: !2268)
!2444 = !DILocation(line: 155, column: 55, scope: !2268, atomGroup: 61, atomRank: 2)
!2445 = !DILocation(line: 155, column: 50, scope: !2268, atomGroup: 61, atomRank: 1)
!2446 = !DILocation(line: 155, column: 67, scope: !2268)
!2447 = !DILocation(line: 155, column: 72, scope: !2268)
!2448 = !DILocation(line: 155, column: 33, scope: !2268, atomGroup: 59, atomRank: 2)
!2449 = !DILocation(line: 155, column: 9, scope: !2268)
!2450 = !DILocation(line: 155, column: 31, scope: !2268, atomGroup: 59, atomRank: 1)
!2451 = !DILocation(line: 156, column: 34, scope: !2268)
!2452 = !DILocation(line: 156, column: 39, scope: !2268, atomGroup: 63, atomRank: 2)
!2453 = !DILocation(line: 156, column: 34, scope: !2268, atomGroup: 63, atomRank: 1)
!2454 = !DILocation(line: 156, column: 54, scope: !2268)
!2455 = !DILocation(line: 156, scope: !2268)
!2456 = !DILocation(line: 156, column: 60, scope: !2268, atomGroup: 62, atomRank: 2)
!2457 = !DILocation(line: 156, column: 24, scope: !2268)
!2458 = !DILocation(line: 156, column: 9, scope: !2268)
!2459 = !DILocation(line: 156, column: 31, scope: !2268, atomGroup: 62, atomRank: 1)
!2460 = !DILocation(line: 157, column: 45, scope: !2268)
!2461 = !DILocation(line: 157, column: 29, scope: !2268)
!2462 = !DILocation(line: 157, column: 55, scope: !2268)
!2463 = !DILocation(line: 157, column: 53, scope: !2268)
!2464 = !DILocation(line: 157, column: 9, scope: !2268)
!2465 = !DILocation(line: 158, column: 19, scope: !2268)
!2466 = !DILocation(line: 158, column: 19, scope: !2268, atomGroup: 64, atomRank: 2)
!2467 = !DILocation(line: 158, column: 19, scope: !2268, atomGroup: 64, atomRank: 1)
!2468 = distinct !DIAssignID()
!2469 = !DILocation(line: 159, column: 5, scope: !2269)
!2470 = !DILocation(line: 122, column: 60, scope: !2269)
!2471 = !DILocation(line: 122, column: 43, scope: !2269, atomGroup: 65, atomRank: 3)
!2472 = !DILocation(line: 122, column: 43, scope: !2269, atomGroup: 65, atomRank: 2)
!2473 = !DILocation(line: 122, column: 5, scope: !2214, atomGroup: 20, atomRank: 1)
!2474 = !DILocation(line: 122, column: 5, scope: !2214, atomGroup: 21, atomRank: 1)
!2475 = distinct !{!2475, !2476, !2477}
!2476 = !DILocation(line: 122, column: 5, scope: !2214)
!2477 = !DILocation(line: 159, column: 5, scope: !2214)
!2478 = !DILocation(line: 160, column: 10, scope: !2479)
!2479 = distinct !DILexicalBlock(scope: !2214, file: !3, line: 160, column: 9)
!2480 = !DILocation(line: 160, column: 10, scope: !2479, atomGroup: 67, atomRank: 2)
!2481 = !DILocation(line: 160, column: 9, scope: !2479, atomGroup: 67, atomRank: 1)
!2482 = !DILocation(line: 161, column: 5, scope: !2214)
!2483 = !DILocation(line: 162, column: 5, scope: !2214, atomGroup: 69, atomRank: 1)
!2484 = !DILocation(line: 163, column: 1, scope: !2214)
!2485 = !DILocation(line: 163, column: 1, scope: !2214, atomGroup: 70, atomRank: 1)
!2486 = !DISubprogram(name: "BtlText_DrawList", scope: !3, file: !3, line: 68, type: !1163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2487 = !DISubprogram(name: "BtlText_DrawScrollBar", scope: !3, file: !3, line: 69, type: !2488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2488 = !DISubroutineType(types: !2489)
!2489 = !{null, !324, !10, !10, !10, !10}
!2490 = !DISubprogram(name: "BtlText_DrawControls", scope: !16, file: !16, line: 192, type: !2488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2491 = !DISubprogram(name: "Port_StoryActive", scope: !3, file: !3, line: 697, type: !2492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2492 = !DISubroutineType(types: !2493)
!2493 = !{!11}
!2494 = !DISubprogram(name: "PauseMenu_GetMenu", scope: !16, file: !16, line: 133, type: !2495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2495 = !DISubroutineType(types: !2496)
!2496 = !{!716, !10}
!2497 = !DISubprogram(name: "Font_PushStyle", scope: !3, file: !3, line: 54, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2498 = !DISubprogram(name: "Font_PushCursor", scope: !3, file: !3, line: 56, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2499 = !DISubprogram(name: "Font_SetHome", scope: !3, file: !3, line: 58, type: !2500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2500 = !DISubroutineType(types: !2501)
!2501 = !{null, !10, !10}
!2502 = !DISubprogram(name: "Font_SetScale", scope: !3, file: !3, line: 59, type: !2503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2503 = !DISubroutineType(types: !2504)
!2504 = !{null, !85}
!2505 = !DISubprogram(name: "Font_SetSpacing", scope: !3, file: !3, line: 60, type: !2500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2506 = !DISubprogram(name: "Font_SetAlign", scope: !3, file: !3, line: 61, type: !2507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2507 = !DISubroutineType(types: !2508)
!2508 = !{null, !10}
!2509 = !DISubprogram(name: "Font_SetShadowMode", scope: !3, file: !3, line: 62, type: !2507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2510 = !DISubprogram(name: "Font_SetShadowColorRGBA", scope: !3, file: !3, line: 65, type: !2511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2511 = !DISubroutineType(types: !2512)
!2512 = !{null, !10, !10, !10, !10}
!2513 = !DISubprogram(name: "Font_SetShadowOffset", scope: !3, file: !3, line: 63, type: !2500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2514 = !DISubprogram(name: "Font_SetColorRGBA", scope: !3, file: !3, line: 64, type: !2511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2515 = !DISubprogram(name: "Port_Setting", scope: !3, file: !3, line: 76, type: !2516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2516 = !DISubroutineType(types: !2517)
!2517 = !{!10, !250, !10}
!2518 = !DISubprogram(name: "Font_PrintAsciiAt", scope: !3, file: !3, line: 77, type: !2519, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2519 = !DISubroutineType(types: !2520)
!2520 = !{null, !10, !10, !281}
!2521 = !DISubprogram(name: "Font_PopCursor", scope: !3, file: !3, line: 57, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2522 = !DISubprogram(name: "Font_Print", scope: !3, file: !3, line: 52, type: !2523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2523 = !DISubroutineType(types: !2524)
!2524 = !{null, !6}
!2525 = !DISubprogram(name: "Font_NewLine", scope: !3, file: !3, line: 53, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2526 = !DISubprogram(name: "Font_PopStyle", scope: !3, file: !3, line: 55, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2527 = !DISubprogram(name: "FontIcon_ResetAnim", scope: !3, file: !3, line: 67, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2528 = distinct !DISubprogram(name: "BtlMenu_CallItem", scope: !3, file: !3, line: 780, type: !2529, scopeLine: 780, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2531, keyInstructions: true)
!2529 = !DISubroutineType(types: !2530)
!2530 = !{null, !716, !10, !10}
!2531 = !{!2532, !2533, !2534, !2535, !2536, !2537}
!2532 = !DILocalVariable(name: "menu", arg: 1, scope: !2528, file: !3, line: 780, type: !716)
!2533 = !DILocalVariable(name: "idx", arg: 2, scope: !2528, file: !3, line: 780, type: !10)
!2534 = !DILocalVariable(name: "leaf", arg: 3, scope: !2528, file: !3, line: 780, type: !10)
!2535 = !DILocalVariable(name: "item", scope: !2528, file: !3, line: 781, type: !61)
!2536 = !DILocalVariable(name: "ev", scope: !2528, file: !3, line: 782, type: !52)
!2537 = !DILocalVariable(name: "result", scope: !2528, file: !3, line: 783, type: !10)
!2538 = distinct !DIAssignID()
!2539 = !DILocation(line: 0, scope: !2528)
!2540 = !DILocation(line: 781, column: 48, scope: !2528)
!2541 = !DILocation(line: 781, column: 42, scope: !2528, atomGroup: 1, atomRank: 2)
!2542 = !DILocation(line: 782, column: 5, scope: !2528)
!2543 = !DILocation(line: 785, column: 15, scope: !2544)
!2544 = distinct !DILexicalBlock(scope: !2528, file: !3, line: 785, column: 9)
!2545 = !DILocation(line: 785, column: 9, scope: !2544, atomGroup: 2, atomRank: 2)
!2546 = !DILocation(line: 785, column: 22, scope: !2544, atomGroup: 2, atomRank: 1)
!2547 = !DILocation(line: 785, column: 31, scope: !2544)
!2548 = !DILocation(line: 785, column: 36, scope: !2544, atomGroup: 3, atomRank: 2)
!2549 = !DILocation(line: 785, column: 22, scope: !2544, atomGroup: 3, atomRank: 1)
!2550 = !DILocation(line: 786, column: 19, scope: !2551, atomGroup: 4, atomRank: 2)
!2551 = distinct !DILexicalBlock(scope: !2544, file: !3, line: 785, column: 42)
!2552 = !DILocation(line: 786, column: 17, scope: !2551, atomGroup: 4, atomRank: 1)
!2553 = distinct !DIAssignID()
!2554 = !DILocation(line: 787, column: 23, scope: !2551)
!2555 = !DILocation(line: 787, column: 23, scope: !2551, atomGroup: 5, atomRank: 2)
!2556 = !DILocation(line: 787, column: 12, scope: !2551)
!2557 = !DILocation(line: 787, column: 15, scope: !2551, atomGroup: 5, atomRank: 1)
!2558 = distinct !DIAssignID()
!2559 = !DILocation(line: 788, column: 24, scope: !2551)
!2560 = !DILocation(line: 788, column: 24, scope: !2551, atomGroup: 6, atomRank: 2)
!2561 = !DILocation(line: 788, column: 12, scope: !2551)
!2562 = !DILocation(line: 788, column: 16, scope: !2551, atomGroup: 6, atomRank: 1)
!2563 = distinct !DIAssignID()
!2564 = !DILocation(line: 789, column: 26, scope: !2551)
!2565 = !DILocation(line: 789, column: 33, scope: !2551, atomGroup: 7, atomRank: 3)
!2566 = !DILocation(line: 789, column: 33, scope: !2551, atomGroup: 7, atomRank: 2)
!2567 = !DILocation(line: 789, column: 12, scope: !2551)
!2568 = !DILocation(line: 789, column: 18, scope: !2551, atomGroup: 7, atomRank: 1)
!2569 = distinct !DIAssignID()
!2570 = !DILocation(line: 790, column: 29, scope: !2551)
!2571 = !DILocation(line: 790, column: 29, scope: !2551, atomGroup: 8, atomRank: 2)
!2572 = !DILocation(line: 790, column: 12, scope: !2551)
!2573 = !DILocation(line: 790, column: 21, scope: !2551, atomGroup: 8, atomRank: 1)
!2574 = distinct !DIAssignID()
!2575 = !DILocation(line: 791, column: 18, scope: !2551, atomGroup: 9, atomRank: 2)
!2576 = !DILocation(line: 792, column: 20, scope: !2577, atomGroup: 10, atomRank: 2)
!2577 = distinct !DILexicalBlock(scope: !2551, file: !3, line: 792, column: 13)
!2578 = !DILocation(line: 792, column: 20, scope: !2577, atomGroup: 10, atomRank: 1)
!2579 = !DILocation(line: 793, column: 26, scope: !2580, atomGroup: 11, atomRank: 1)
!2580 = distinct !DILexicalBlock(scope: !2577, file: !3, line: 792, column: 26)
!2581 = !DILocation(line: 794, column: 9, scope: !2580)
!2582 = !DILocation(line: 795, column: 24, scope: !2551, atomGroup: 12, atomRank: 1)
!2583 = !DILocation(line: 796, column: 22, scope: !2551, atomGroup: 13, atomRank: 1)
!2584 = !DILocation(line: 797, column: 13, scope: !2585, atomGroup: 14, atomRank: 2)
!2585 = distinct !DILexicalBlock(scope: !2551, file: !3, line: 797, column: 13)
!2586 = !DILocation(line: 797, column: 13, scope: !2585, atomGroup: 14, atomRank: 1)
!2587 = !DILocation(line: 798, column: 13, scope: !2588)
!2588 = distinct !DILexicalBlock(scope: !2585, file: !3, line: 797, column: 19)
!2589 = !DILocation(line: 798, column: 23, scope: !2588)
!2590 = !DILocation(line: 798, column: 30, scope: !2588, atomGroup: 15, atomRank: 1)
!2591 = !DILocation(line: 799, column: 9, scope: !2588)
!2592 = !DILocation(line: 801, column: 1, scope: !2528)
!2593 = !DILocation(line: 801, column: 1, scope: !2528, atomGroup: 16, atomRank: 1)
!2594 = distinct !DISubprogram(name: "BtlMenu_FixCursor", scope: !3, file: !3, line: 805, type: !2595, scopeLine: 805, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2597, keyInstructions: true)
!2595 = !DISubroutineType(types: !2596)
!2596 = !{null, !716}
!2597 = !{!2598, !2599, !2600, !2603}
!2598 = !DILocalVariable(name: "menu", arg: 1, scope: !2594, file: !3, line: 805, type: !716)
!2599 = !DILocalVariable(name: "start", scope: !2594, file: !3, line: 806, type: !10)
!2600 = !DILocalVariable(name: "c", scope: !2601, file: !3, line: 809, type: !10)
!2601 = distinct !DILexicalBlock(scope: !2602, file: !3, line: 808, column: 66)
!2602 = distinct !DILexicalBlock(scope: !2594, file: !3, line: 808, column: 9)
!2603 = !DILocalVariable(name: "n", scope: !2601, file: !3, line: 810, type: !10)
!2604 = !DILocation(line: 0, scope: !2594)
!2605 = !DILocation(line: 806, column: 23, scope: !2594)
!2606 = !DILocation(line: 806, column: 23, scope: !2594, atomGroup: 1, atomRank: 2)
!2607 = !DILocation(line: 0, scope: !713, inlinedAt: !2608)
!2608 = distinct !DILocation(line: 808, column: 10, scope: !2602)
!2609 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !2608)
!2610 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !2608)
!2611 = !DILocation(line: 808, column: 36, scope: !2602, atomGroup: 2, atomRank: 1)
!2612 = !DILocation(line: 813, column: 23, scope: !2613, atomGroup: 4, atomRank: 2)
!2613 = distinct !DILexicalBlock(scope: !2601, file: !3, line: 812, column: 12)
!2614 = !DILocation(line: 0, scope: !2601)
!2615 = !DILocation(line: 814, column: 19, scope: !2616, atomGroup: 5, atomRank: 2)
!2616 = distinct !DILexicalBlock(scope: !2613, file: !3, line: 814, column: 17)
!2617 = !DILocation(line: 814, column: 19, scope: !2616, atomGroup: 5, atomRank: 1)
!2618 = !DILocation(line: 819, column: 19, scope: !2619, atomGroup: 9, atomRank: 2)
!2619 = distinct !DILexicalBlock(scope: !2613, file: !3, line: 819, column: 17)
!2620 = !DILocation(line: 819, column: 19, scope: !2619, atomGroup: 9, atomRank: 1)
!2621 = !DILocation(line: 0, scope: !2613)
!2622 = !DILocation(line: 824, column: 18, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2613, file: !3, line: 824, column: 17)
!2624 = !DILocation(line: 824, column: 33, scope: !2623)
!2625 = !DILocation(line: 824, column: 18, scope: !2623, atomGroup: 13, atomRank: 2)
!2626 = !DILocation(line: 824, column: 17, scope: !2623, atomGroup: 13, atomRank: 1)
!2627 = !DILocation(line: 827, column: 19, scope: !2613, atomGroup: 15, atomRank: 2)
!2628 = !DILocation(line: 828, column: 26, scope: !2613, atomGroup: 16, atomRank: 1)
!2629 = !DILocation(line: 829, column: 20, scope: !2601, atomGroup: 17, atomRank: 1)
!2630 = !DILocation(line: 829, column: 9, scope: !2613, atomGroup: 18, atomRank: 1)
!2631 = distinct !{!2631, !2632, !2633}
!2632 = !DILocation(line: 812, column: 9, scope: !2601)
!2633 = !DILocation(line: 829, column: 28, scope: !2601)
!2634 = !DILocation(line: 831, column: 1, scope: !2594, atomGroup: 19, atomRank: 1)
!2635 = distinct !DISubprogram(name: "BtlMenu_SetActive", scope: !3, file: !3, line: 834, type: !699, scopeLine: 834, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!2636 = !DILocation(line: 835, column: 5, scope: !2635)
!2637 = !DILocation(line: 835, column: 15, scope: !2635)
!2638 = !DILocation(line: 835, column: 22, scope: !2635, atomGroup: 1, atomRank: 1)
!2639 = !DILocation(line: 836, column: 1, scope: !2635, atomGroup: 2, atomRank: 1)
!2640 = distinct !DISubprogram(name: "BtlMenu_ClearActive", scope: !3, file: !3, line: 839, type: !699, scopeLine: 839, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!2641 = !DILocation(line: 840, column: 5, scope: !2640)
!2642 = !DILocation(line: 840, column: 15, scope: !2640)
!2643 = !DILocation(line: 840, column: 22, scope: !2640, atomGroup: 1, atomRank: 1)
!2644 = !DILocation(line: 841, column: 1, scope: !2640, atomGroup: 2, atomRank: 1)
!2645 = distinct !DISubprogram(name: "BtlMenu_Init", scope: !3, file: !3, line: 844, type: !699, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2646, keyInstructions: true)
!2646 = !{!2647}
!2647 = !DILocalVariable(name: "file", scope: !2645, file: !3, line: 845, type: !42)
!2648 = !DILocation(line: 847, column: 16, scope: !2645, atomGroup: 1, atomRank: 3)
!2649 = !DILocation(line: 847, column: 16, scope: !2645, atomGroup: 1, atomRank: 2)
!2650 = !DILocation(line: 847, column: 14, scope: !2645, atomGroup: 1, atomRank: 1)
!2651 = !DILocation(line: 848, column: 5, scope: !2645)
!2652 = !DILocation(line: 835, column: 5, scope: !2635, inlinedAt: !2653)
!2653 = distinct !DILocation(line: 849, column: 5, scope: !2645)
!2654 = !DILocation(line: 835, column: 15, scope: !2635, inlinedAt: !2653)
!2655 = !DILocation(line: 835, column: 22, scope: !2635, inlinedAt: !2653, atomGroup: 1, atomRank: 1)
!2656 = !DILocation(line: 850, column: 76, scope: !2645)
!2657 = !DILocation(line: 850, column: 12, scope: !2645)
!2658 = !DILocation(line: 850, column: 12, scope: !2645, atomGroup: 2, atomRank: 2)
!2659 = !DILocation(line: 0, scope: !2645)
!2660 = !DILocation(line: 851, column: 63, scope: !2645)
!2661 = !DILocation(line: 851, column: 71, scope: !2645)
!2662 = !DILocation(line: 851, column: 61, scope: !2645, atomGroup: 3, atomRank: 2)
!2663 = !DILocation(line: 851, column: 5, scope: !2645)
!2664 = !DILocation(line: 851, column: 19, scope: !2645, atomGroup: 3, atomRank: 1)
!2665 = !DILocation(line: 852, column: 26, scope: !2645)
!2666 = !DILocation(line: 852, column: 25, scope: !2645)
!2667 = !DILocation(line: 852, column: 51, scope: !2645)
!2668 = !DILocation(line: 852, column: 41, scope: !2645)
!2669 = !DILocation(line: 852, column: 5, scope: !2645)
!2670 = !DILocation(line: 853, column: 1, scope: !2645, atomGroup: 4, atomRank: 1)
!2671 = !DISubprogram(name: "Heap_Alloc", scope: !2672, file: !2672, line: 23, type: !2673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2672 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-regresiones-010510")
!2673 = !DISubroutineType(types: !2674)
!2674 = !{!2675, !10, !43, !10, !10}
!2675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2676 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 39, type: !2677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2677 = !DISubroutineType(types: !2678)
!2678 = !{!2675, !2675, !10, !43}
!2679 = !DISubprogram(name: "Res_RelocateOffsets", scope: !3, file: !3, line: 44, type: !2680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2680 = !DISubroutineType(types: !2681)
!2681 = !{null, !2682, !708, !708}
!2682 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!2683 = distinct !DISubprogram(name: "BtlMenu_Term", scope: !3, file: !3, line: 856, type: !699, scopeLine: 856, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!2684 = !DILocation(line: 857, column: 15, scope: !2683)
!2685 = !DILocation(line: 857, column: 5, scope: !2683)
!2686 = !DILocation(line: 858, column: 14, scope: !2683, atomGroup: 1, atomRank: 1)
!2687 = !DILocation(line: 859, column: 1, scope: !2683, atomGroup: 2, atomRank: 1)
!2688 = !DISubprogram(name: "Heap_Free", scope: !2672, file: !2672, line: 24, type: !2689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2689 = !DISubroutineType(types: !2690)
!2690 = !{null, !2675}
!2691 = distinct !DISubprogram(name: "BtlMenu_DrawAll", scope: !3, file: !3, line: 862, type: !699, scopeLine: 862, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2692, keyInstructions: true)
!2692 = !{!2693, !2694}
!2693 = !DILocalVariable(name: "pkt", scope: !2691, file: !3, line: 863, type: !325)
!2694 = !DILocalVariable(name: "first", scope: !2691, file: !3, line: 864, type: !10)
!2695 = distinct !DIAssignID()
!2696 = !DILocation(line: 0, scope: !2691)
!2697 = !DILocation(line: 863, column: 5, scope: !2691)
!2698 = !DILocation(line: 866, column: 9, scope: !2699)
!2699 = distinct !DILexicalBlock(scope: !2691, file: !3, line: 866, column: 9)
!2700 = !DILocation(line: 866, column: 19, scope: !2699)
!2701 = !DILocation(line: 866, column: 9, scope: !2699, atomGroup: 1, atomRank: 2)
!2702 = !DILocation(line: 866, column: 26, scope: !2699, atomGroup: 1, atomRank: 1)
!2703 = !DILocation(line: 866, column: 39, scope: !2699)
!2704 = !DILocation(line: 866, column: 43, scope: !2699, atomGroup: 2, atomRank: 2)
!2705 = !DILocation(line: 866, column: 26, scope: !2699, atomGroup: 2, atomRank: 1)
!2706 = !DILocation(line: 868, column: 29, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2699, file: !3, line: 866, column: 49)
!2708 = !DILocation(line: 868, column: 29, scope: !2707, atomGroup: 4, atomRank: 2)
!2709 = !DILocation(line: 868, column: 61, scope: !2707, atomGroup: 4, atomRank: 1)
!2710 = !DILocation(line: 869, column: 29, scope: !2707)
!2711 = !DILocation(line: 869, column: 39, scope: !2707)
!2712 = !DILocation(line: 869, column: 62, scope: !2707)
!2713 = !DILocation(line: 869, column: 44, scope: !2707)
!2714 = !DILocation(line: 869, column: 42, scope: !2707)
!2715 = !DILocation(line: 868, column: 61, scope: !2707, atomGroup: 3, atomRank: 2)
!2716 = !DILocation(line: 0, scope: !2707)
!2717 = !DILocation(line: 868, column: 27, scope: !2707, atomGroup: 3, atomRank: 1)
!2718 = !DILocation(line: 315, column: 23, scope: !698, inlinedAt: !2719)
!2719 = distinct !DILocation(line: 871, column: 9, scope: !2707)
!2720 = !DILocation(line: 315, column: 33, scope: !698, inlinedAt: !2719)
!2721 = !DILocation(line: 315, column: 5, scope: !698, inlinedAt: !2719)
!2722 = !DILocation(line: 872, column: 17, scope: !2707, atomGroup: 5, atomRank: 2)
!2723 = !DILocation(line: 0, scope: !321, inlinedAt: !2724)
!2724 = distinct !DILocation(line: 873, column: 9, scope: !2707)
!2725 = !DILocation(line: 183, column: 12, scope: !321, inlinedAt: !2724, atomGroup: 1, atomRank: 3)
!2726 = !DILocation(line: 183, column: 12, scope: !321, inlinedAt: !2724, atomGroup: 1, atomRank: 2)
!2727 = !DILocation(line: 183, column: 10, scope: !321, inlinedAt: !2724, atomGroup: 1, atomRank: 1)
!2728 = distinct !DIAssignID()
!2729 = !DILocation(line: 184, column: 5, scope: !321, inlinedAt: !2724)
!2730 = !DILocation(line: 185, column: 6, scope: !321, inlinedAt: !2724)
!2731 = !DILocation(line: 185, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 2, atomRank: 1)
!2732 = !DILocation(line: 186, column: 5, scope: !321, inlinedAt: !2724)
!2733 = !DILocation(line: 186, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 3, atomRank: 1)
!2734 = !DILocation(line: 187, column: 10, scope: !321, inlinedAt: !2724, atomGroup: 4, atomRank: 2)
!2735 = distinct !DIAssignID()
!2736 = !DILocation(line: 188, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 5, atomRank: 1)
!2737 = !DILocation(line: 189, column: 5, scope: !321, inlinedAt: !2724)
!2738 = !DILocation(line: 189, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 6, atomRank: 1)
!2739 = !DILocation(line: 190, column: 10, scope: !321, inlinedAt: !2724, atomGroup: 7, atomRank: 2)
!2740 = distinct !DIAssignID()
!2741 = !DILocation(line: 191, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 8, atomRank: 1)
!2742 = !DILocation(line: 192, column: 5, scope: !321, inlinedAt: !2724)
!2743 = !DILocation(line: 192, column: 15, scope: !321, inlinedAt: !2724, atomGroup: 9, atomRank: 1)
!2744 = !DILocation(line: 193, column: 10, scope: !321, inlinedAt: !2724, atomGroup: 10, atomRank: 2)
!2745 = !DILocation(line: 193, column: 10, scope: !321, inlinedAt: !2724, atomGroup: 10, atomRank: 1)
!2746 = distinct !DIAssignID()
!2747 = !DILocation(line: 874, column: 28, scope: !2707)
!2748 = !DILocation(line: 874, column: 38, scope: !2707)
!2749 = !DILocation(line: 874, column: 9, scope: !2707)
!2750 = !DILocation(line: 0, scope: !361, inlinedAt: !2751)
!2751 = distinct !DILocation(line: 875, column: 9, scope: !2707)
!2752 = !DILocation(line: 198, column: 19, scope: !361, inlinedAt: !2751)
!2753 = !DILocation(line: 198, column: 5, scope: !361, inlinedAt: !2751)
!2754 = !DILocation(line: 876, column: 9, scope: !2707)
!2755 = !DILocation(line: 878, column: 27, scope: !2707, atomGroup: 6, atomRank: 1)
!2756 = !DILocation(line: 880, column: 5, scope: !2707)
!2757 = !DILocation(line: 881, column: 1, scope: !2691)
!2758 = !DILocation(line: 881, column: 1, scope: !2691, atomGroup: 7, atomRank: 1)
!2759 = !DISubprogram(name: "getenv", scope: !3, file: !3, line: 74, type: !2760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2760 = !DISubroutineType(types: !2761)
!2761 = !{!281, !250}
!2762 = !DISubprogram(name: "Font_GetCmdCount", scope: !3, file: !3, line: 48, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2763 = !DISubprogram(name: "Font_Flush", scope: !3, file: !3, line: 49, type: !2507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2764 = !DILocation(line: 885, column: 12, scope: !2283, atomGroup: 1, atomRank: 3)
!2765 = !DILocation(line: 885, column: 12, scope: !2283, atomGroup: 1, atomRank: 2)
!2766 = !DILocation(line: 885, column: 5, scope: !2283, atomGroup: 1, atomRank: 1)
!2767 = distinct !DISubprogram(name: "BtlMenu_SetTop", scope: !3, file: !3, line: 889, type: !2595, scopeLine: 889, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2768, keyInstructions: true)
!2768 = !{!2769}
!2769 = !DILocalVariable(name: "menu", arg: 1, scope: !2767, file: !3, line: 889, type: !716)
!2770 = !DILocation(line: 0, scope: !2767)
!2771 = !DILocation(line: 890, column: 21, scope: !2767, atomGroup: 1, atomRank: 2)
!2772 = !DILocation(line: 890, column: 5, scope: !2767)
!2773 = !DILocation(line: 890, column: 15, scope: !2767)
!2774 = !DILocation(line: 890, column: 19, scope: !2767, atomGroup: 1, atomRank: 1)
!2775 = !DILocation(line: 891, column: 1, scope: !2767, atomGroup: 2, atomRank: 1)
!2776 = distinct !DISubprogram(name: "BtlMenu_Update", scope: !3, file: !3, line: 895, type: !2777, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2779, keyInstructions: true)
!2777 = !DISubroutineType(types: !2778)
!2778 = !{!10, !10, !716, !716, !10}
!2779 = !{!2780, !2781, !2782, !2783, !2784, !2785, !2786, !2787, !2788, !2789, !2790, !2793, !2794, !2798, !2804}
!2780 = !DILocalVariable(name: "which", arg: 1, scope: !2776, file: !3, line: 895, type: !10)
!2781 = !DILocalVariable(name: "parent", arg: 2, scope: !2776, file: !3, line: 895, type: !716)
!2782 = !DILocalVariable(name: "menu", arg: 3, scope: !2776, file: !3, line: 895, type: !716)
!2783 = !DILocalVariable(name: "pad", arg: 4, scope: !2776, file: !3, line: 895, type: !10)
!2784 = !DILocalVariable(name: "press", scope: !2776, file: !3, line: 896, type: !43)
!2785 = !DILocalVariable(name: "sound", scope: !2776, file: !3, line: 897, type: !10)
!2786 = !DILocalVariable(name: "pw", scope: !2776, file: !3, line: 898, type: !10)
!2787 = !DILocalVariable(name: "ph", scope: !2776, file: !3, line: 899, type: !10)
!2788 = !DILocalVariable(name: "w", scope: !2776, file: !3, line: 900, type: !10)
!2789 = !DILocalVariable(name: "h", scope: !2776, file: !3, line: 901, type: !10)
!2790 = !DILocalVariable(name: "move", scope: !2791, file: !3, line: 995, type: !10)
!2791 = distinct !DILexicalBlock(scope: !2792, file: !3, line: 994, column: 33)
!2792 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 937, column: 26)
!2793 = !DILocalVariable(name: "old", scope: !2791, file: !3, line: 996, type: !10)
!2794 = !DILocalVariable(name: "item", scope: !2795, file: !3, line: 1043, type: !61)
!2795 = distinct !DILexicalBlock(scope: !2796, file: !3, line: 1042, column: 30)
!2796 = distinct !DILexicalBlock(scope: !2797, file: !3, line: 1042, column: 20)
!2797 = distinct !DILexicalBlock(scope: !2791, file: !3, line: 1025, column: 13)
!2798 = !DILocalVariable(name: "i", scope: !2799, file: !3, line: 1058, type: !10)
!2799 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1057, column: 24)
!2800 = distinct !DILexicalBlock(scope: !2801, file: !3, line: 1054, column: 28)
!2801 = distinct !DILexicalBlock(scope: !2802, file: !3, line: 1047, column: 21)
!2802 = distinct !DILexicalBlock(scope: !2803, file: !3, line: 1045, column: 37)
!2803 = distinct !DILexicalBlock(scope: !2795, file: !3, line: 1045, column: 17)
!2804 = !DILabel(scope: !2776, name: "end", file: !3, line: 1090, column: 1)
!2805 = distinct !DIAssignID()
!2806 = distinct !DIAssignID()
!2807 = !DILocation(line: 0, scope: !2776)
!2808 = !DILocation(line: 903, column: 5, scope: !2776)
!2809 = !DILocation(line: 903, column: 15, scope: !2776)
!2810 = !DILocation(line: 903, column: 22, scope: !2776, atomGroup: 1, atomRank: 1)
!2811 = !DILocation(line: 904, column: 5, scope: !2776)
!2812 = !DILocation(line: 904, column: 15, scope: !2776)
!2813 = !DILocation(line: 904, column: 19, scope: !2776, atomGroup: 2, atomRank: 1)
!2814 = !DILocation(line: 905, column: 9, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 905, column: 9)
!2816 = !DILocation(line: 905, column: 26, scope: !2815, atomGroup: 3, atomRank: 2)
!2817 = !DILocation(line: 905, column: 26, scope: !2815, atomGroup: 3, atomRank: 1)
!2818 = !DILocation(line: 908, column: 29, scope: !2819, atomGroup: 5, atomRank: 2)
!2819 = distinct !DILexicalBlock(scope: !2815, file: !3, line: 907, column: 12)
!2820 = !DILocation(line: 0, scope: !2815)
!2821 = !DILocation(line: 910, column: 25, scope: !2776)
!2822 = !DILocation(line: 910, column: 35, scope: !2776)
!2823 = !DILocation(line: 910, column: 5, scope: !2776)
!2824 = !DILocation(line: 911, column: 5, scope: !2776)
!2825 = !DILocation(line: 912, column: 5, scope: !2776)
!2826 = !DILocation(line: 912, column: 15, scope: !2776)
!2827 = !DILocation(line: 912, column: 25, scope: !2776, atomGroup: 6, atomRank: 1)
!2828 = !DILocation(line: 0, scope: !2594, inlinedAt: !2829)
!2829 = distinct !DILocation(line: 913, column: 5, scope: !2776)
!2830 = !DILocation(line: 806, column: 23, scope: !2594, inlinedAt: !2829)
!2831 = !DILocation(line: 806, column: 23, scope: !2594, inlinedAt: !2829, atomGroup: 1, atomRank: 2)
!2832 = !DILocation(line: 0, scope: !713, inlinedAt: !2833)
!2833 = distinct !DILocation(line: 808, column: 10, scope: !2602, inlinedAt: !2829)
!2834 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !2833)
!2835 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !2833)
!2836 = !DILocation(line: 808, column: 36, scope: !2602, inlinedAt: !2829, atomGroup: 2, atomRank: 1)
!2837 = !DILocation(line: 813, column: 23, scope: !2613, inlinedAt: !2829, atomGroup: 4, atomRank: 2)
!2838 = !DILocation(line: 0, scope: !2601, inlinedAt: !2829)
!2839 = !DILocation(line: 814, column: 19, scope: !2616, inlinedAt: !2829, atomGroup: 5, atomRank: 2)
!2840 = !DILocation(line: 814, column: 19, scope: !2616, inlinedAt: !2829, atomGroup: 5, atomRank: 1)
!2841 = !DILocation(line: 819, column: 19, scope: !2619, inlinedAt: !2829, atomGroup: 9, atomRank: 2)
!2842 = !DILocation(line: 819, column: 19, scope: !2619, inlinedAt: !2829, atomGroup: 9, atomRank: 1)
!2843 = !DILocation(line: 0, scope: !2613, inlinedAt: !2829)
!2844 = !DILocation(line: 824, column: 18, scope: !2623, inlinedAt: !2829)
!2845 = !DILocation(line: 824, column: 33, scope: !2623, inlinedAt: !2829)
!2846 = !DILocation(line: 824, column: 18, scope: !2623, inlinedAt: !2829, atomGroup: 13, atomRank: 2)
!2847 = !DILocation(line: 824, column: 17, scope: !2623, inlinedAt: !2829, atomGroup: 13, atomRank: 1)
!2848 = !DILocation(line: 827, column: 19, scope: !2613, inlinedAt: !2829, atomGroup: 15, atomRank: 2)
!2849 = !DILocation(line: 828, column: 26, scope: !2613, inlinedAt: !2829, atomGroup: 16, atomRank: 1)
!2850 = !DILocation(line: 829, column: 20, scope: !2601, inlinedAt: !2829, atomGroup: 17, atomRank: 1)
!2851 = !DILocation(line: 829, column: 9, scope: !2613, inlinedAt: !2829, atomGroup: 18, atomRank: 1)
!2852 = distinct !{!2852, !2853, !2854}
!2853 = !DILocation(line: 812, column: 9, scope: !2601, inlinedAt: !2829)
!2854 = !DILocation(line: 829, column: 28, scope: !2601, inlinedAt: !2829)
!2855 = !DILocation(line: 914, column: 15, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 914, column: 9)
!2857 = !DILocation(line: 914, column: 20, scope: !2856, atomGroup: 7, atomRank: 2)
!2858 = !DILocation(line: 914, column: 20, scope: !2856, atomGroup: 7, atomRank: 1)
!2859 = !DILocation(line: 915, column: 13, scope: !2860)
!2860 = distinct !DILexicalBlock(scope: !2861, file: !3, line: 915, column: 13)
!2861 = distinct !DILexicalBlock(scope: !2856, file: !3, line: 914, column: 26)
!2862 = !DILocation(line: 915, column: 37, scope: !2860)
!2863 = !DILocation(line: 915, column: 41, scope: !2860, atomGroup: 8, atomRank: 2)
!2864 = !DILocation(line: 915, column: 41, scope: !2860, atomGroup: 8, atomRank: 1)
!2865 = !DILocation(line: 0, scope: !2528, inlinedAt: !2866)
!2866 = distinct !DILocation(line: 916, column: 13, scope: !2867)
!2867 = distinct !DILexicalBlock(scope: !2860, file: !3, line: 915, column: 47)
!2868 = !DILocation(line: 782, column: 5, scope: !2528, inlinedAt: !2866)
!2869 = !DILocation(line: 785, column: 15, scope: !2544, inlinedAt: !2866)
!2870 = !DILocation(line: 785, column: 9, scope: !2544, inlinedAt: !2866, atomGroup: 2, atomRank: 2)
!2871 = !DILocation(line: 785, column: 22, scope: !2544, inlinedAt: !2866, atomGroup: 2, atomRank: 1)
!2872 = !DILocation(line: 785, column: 31, scope: !2544, inlinedAt: !2866)
!2873 = !DILocation(line: 785, column: 36, scope: !2544, inlinedAt: !2866, atomGroup: 3, atomRank: 2)
!2874 = !DILocation(line: 785, column: 22, scope: !2544, inlinedAt: !2866, atomGroup: 3, atomRank: 1)
!2875 = !DILocation(line: 786, column: 19, scope: !2551, inlinedAt: !2866, atomGroup: 4, atomRank: 2)
!2876 = !DILocation(line: 786, column: 17, scope: !2551, inlinedAt: !2866, atomGroup: 4, atomRank: 1)
!2877 = distinct !DIAssignID()
!2878 = !DILocation(line: 787, column: 23, scope: !2551, inlinedAt: !2866)
!2879 = !DILocation(line: 787, column: 23, scope: !2551, inlinedAt: !2866, atomGroup: 5, atomRank: 2)
!2880 = !DILocation(line: 787, column: 12, scope: !2551, inlinedAt: !2866)
!2881 = !DILocation(line: 787, column: 15, scope: !2551, inlinedAt: !2866, atomGroup: 5, atomRank: 1)
!2882 = distinct !DIAssignID()
!2883 = !DILocation(line: 788, column: 24, scope: !2551, inlinedAt: !2866)
!2884 = !DILocation(line: 788, column: 24, scope: !2551, inlinedAt: !2866, atomGroup: 6, atomRank: 2)
!2885 = !DILocation(line: 788, column: 12, scope: !2551, inlinedAt: !2866)
!2886 = !DILocation(line: 788, column: 16, scope: !2551, inlinedAt: !2866, atomGroup: 6, atomRank: 1)
!2887 = distinct !DIAssignID()
!2888 = !DILocation(line: 789, column: 26, scope: !2551, inlinedAt: !2866)
!2889 = !DILocation(line: 789, column: 33, scope: !2551, inlinedAt: !2866, atomGroup: 7, atomRank: 3)
!2890 = !DILocation(line: 789, column: 33, scope: !2551, inlinedAt: !2866, atomGroup: 7, atomRank: 2)
!2891 = !DILocation(line: 789, column: 12, scope: !2551, inlinedAt: !2866)
!2892 = !DILocation(line: 789, column: 18, scope: !2551, inlinedAt: !2866, atomGroup: 7, atomRank: 1)
!2893 = distinct !DIAssignID()
!2894 = !DILocation(line: 790, column: 29, scope: !2551, inlinedAt: !2866)
!2895 = !DILocation(line: 790, column: 29, scope: !2551, inlinedAt: !2866, atomGroup: 8, atomRank: 2)
!2896 = !DILocation(line: 790, column: 12, scope: !2551, inlinedAt: !2866)
!2897 = !DILocation(line: 790, column: 21, scope: !2551, inlinedAt: !2866, atomGroup: 8, atomRank: 1)
!2898 = distinct !DIAssignID()
!2899 = !DILocation(line: 791, column: 18, scope: !2551, inlinedAt: !2866, atomGroup: 9, atomRank: 2)
!2900 = !DILocation(line: 792, column: 20, scope: !2577, inlinedAt: !2866, atomGroup: 10, atomRank: 2)
!2901 = !DILocation(line: 792, column: 20, scope: !2577, inlinedAt: !2866, atomGroup: 10, atomRank: 1)
!2902 = !DILocation(line: 793, column: 26, scope: !2580, inlinedAt: !2866, atomGroup: 11, atomRank: 1)
!2903 = !DILocation(line: 794, column: 9, scope: !2580, inlinedAt: !2866)
!2904 = !DILocation(line: 795, column: 24, scope: !2551, inlinedAt: !2866, atomGroup: 12, atomRank: 1)
!2905 = !DILocation(line: 796, column: 22, scope: !2551, inlinedAt: !2866, atomGroup: 13, atomRank: 1)
!2906 = !DILocation(line: 917, column: 51, scope: !2907)
!2907 = distinct !DILexicalBlock(scope: !2867, file: !3, line: 917, column: 17)
!2908 = !DILocation(line: 917, column: 63, scope: !2907)
!2909 = !DILocation(line: 797, column: 13, scope: !2585, inlinedAt: !2866, atomGroup: 14, atomRank: 1)
!2910 = !DILocation(line: 801, column: 1, scope: !2528, inlinedAt: !2866)
!2911 = !DILocation(line: 917, column: 45, scope: !2907)
!2912 = !DILocation(line: 917, column: 69, scope: !2907)
!2913 = !DILocation(line: 917, column: 17, scope: !2907)
!2914 = !DILocation(line: 917, column: 17, scope: !2907, atomGroup: 9, atomRank: 2)
!2915 = !DILocation(line: 917, column: 17, scope: !2907, atomGroup: 9, atomRank: 1)
!2916 = !DILocation(line: 918, column: 23, scope: !2917)
!2917 = distinct !DILexicalBlock(scope: !2907, file: !3, line: 917, column: 80)
!2918 = !DILocation(line: 918, column: 35, scope: !2917)
!2919 = !DILocation(line: 918, column: 17, scope: !2917)
!2920 = !DILocation(line: 918, column: 41, scope: !2917)
!2921 = !DILocation(line: 918, column: 48, scope: !2917, atomGroup: 10, atomRank: 1)
!2922 = !DILocation(line: 919, column: 28, scope: !2917, atomGroup: 11, atomRank: 1)
!2923 = !DILocation(line: 920, column: 13, scope: !2917)
!2924 = !DILocation(line: 923, column: 20, scope: !2861, atomGroup: 13, atomRank: 1)
!2925 = !DILocation(line: 924, column: 5, scope: !2861)
!2926 = !DILocation(line: 925, column: 9, scope: !2927)
!2927 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 925, column: 9)
!2928 = !DILocation(line: 925, column: 35, scope: !2927)
!2929 = !DILocation(line: 925, column: 9, scope: !2927, atomGroup: 14, atomRank: 2)
!2930 = !DILocation(line: 925, column: 42, scope: !2927, atomGroup: 14, atomRank: 1)
!2931 = !DILocation(line: 925, column: 71, scope: !2927)
!2932 = !DILocation(line: 925, column: 76, scope: !2927, atomGroup: 15, atomRank: 2)
!2933 = !DILocation(line: 925, column: 42, scope: !2927, atomGroup: 15, atomRank: 1)
!2934 = !DILocation(line: 928, column: 13, scope: !2776)
!2935 = !DILocation(line: 928, column: 23, scope: !2776)
!2936 = !DILocation(line: 928, column: 23, scope: !2776, atomGroup: 17, atomRank: 2)
!2937 = !DILocation(line: 0, scope: !713, inlinedAt: !2938)
!2938 = distinct !DILocation(line: 929, column: 9, scope: !2939)
!2939 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 929, column: 9)
!2940 = !DILocation(line: 1012, column: 23, scope: !2941)
!2941 = distinct !DILexicalBlock(scope: !2942, file: !3, line: 1012, column: 17)
!2942 = distinct !DILexicalBlock(scope: !2943, file: !3, line: 1011, column: 23)
!2943 = distinct !DILexicalBlock(scope: !2791, file: !3, line: 1011, column: 13)
!2944 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !2938)
!2945 = !DILocation(line: 325, column: 30, scope: !713, inlinedAt: !2938, atomGroup: 1, atomRank: 3)
!2946 = !DILocation(line: 929, column: 9, scope: !2939, atomGroup: 18, atomRank: 1)
!2947 = !DILocation(line: 930, column: 9, scope: !2948)
!2948 = distinct !DILexicalBlock(scope: !2939, file: !3, line: 929, column: 36)
!2949 = !DILocation(line: 930, column: 19, scope: !2948)
!2950 = !DILocation(line: 930, column: 29, scope: !2948, atomGroup: 19, atomRank: 1)
!2951 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !2952)
!2952 = distinct !DILocation(line: 932, column: 9, scope: !2953)
!2953 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 932, column: 9)
!2954 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !2952)
!2955 = !DILocation(line: 931, column: 5, scope: !2948)
!2956 = !DILocation(line: 0, scope: !713, inlinedAt: !2952)
!2957 = !DILocation(line: 937, column: 19, scope: !2776)
!2958 = !DILocation(line: 937, column: 19, scope: !2776, atomGroup: 24, atomRank: 2)
!2959 = !DILocation(line: 937, column: 5, scope: !2776, atomGroup: 24, atomRank: 1)
!2960 = !DILocation(line: 957, column: 26, scope: !2792)
!2961 = !DILocation(line: 957, column: 17, scope: !2792)
!2962 = !DILocation(line: 958, column: 26, scope: !2792)
!2963 = !DILocation(line: 958, column: 17, scope: !2792)
!2964 = !DILocation(line: 959, column: 20, scope: !2792)
!2965 = !DILocation(line: 984, column: 26, scope: !2792)
!2966 = !DILocation(line: 984, column: 17, scope: !2792)
!2967 = !DILocation(line: 985, column: 26, scope: !2792)
!2968 = !DILocation(line: 985, column: 17, scope: !2792)
!2969 = !DILocation(line: 986, column: 20, scope: !2792)
!2970 = !DILocation(line: 941, column: 30, scope: !2792)
!2971 = !DILocation(line: 941, column: 23, scope: !2792)
!2972 = !DILocation(line: 941, column: 9, scope: !2792)
!2973 = !DILocation(line: 945, column: 21, scope: !2792, atomGroup: 25, atomRank: 1)
!2974 = !DILocation(line: 946, column: 14, scope: !2792, atomGroup: 26, atomRank: 2)
!2975 = !DILocation(line: 0, scope: !993, inlinedAt: !2976)
!2976 = distinct !DILocation(line: 947, column: 14, scope: !2792)
!2977 = !DILocation(line: 464, column: 14, scope: !999, inlinedAt: !2976, atomGroup: 1, atomRank: 1)
!2978 = !DILocation(line: 0, scope: !713, inlinedAt: !2979)
!2979 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !2976)
!2980 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !2979)
!2981 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !2979)
!2982 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !2976, atomGroup: 3, atomRank: 1)
!2983 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !2976)
!2984 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !2976, atomGroup: 4, atomRank: 2)
!2985 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !2976)
!2986 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !2976)
!2987 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !2976, atomGroup: 6, atomRank: 2)
!2988 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !2976)
!2989 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !2976)
!2990 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !2976, atomGroup: 7, atomRank: 2)
!2991 = !DILocation(line: 0, scope: !1003, inlinedAt: !2976)
!2992 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !2976)
!2993 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !2976)
!2994 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !2976)
!2995 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !2976)
!2996 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !2976)
!2997 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !2976)
!2998 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !2976)
!2999 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !2976, atomGroup: 8, atomRank: 2)
!3000 = !DILocation(line: 474, column: 5, scope: !993, inlinedAt: !2976, atomGroup: 8, atomRank: 1)
!3001 = !DILocation(line: 948, column: 13, scope: !2792, atomGroup: 28, atomRank: 2)
!3002 = !DILocation(line: 0, scope: !993, inlinedAt: !3003)
!3003 = distinct !DILocation(line: 949, column: 13, scope: !2792)
!3004 = !DILocation(line: 0, scope: !713, inlinedAt: !3005)
!3005 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3003)
!3006 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !3005)
!3007 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !3005)
!3008 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3003, atomGroup: 3, atomRank: 1)
!3009 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !3003)
!3010 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !3003, atomGroup: 4, atomRank: 2)
!3011 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !3003)
!3012 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !3003)
!3013 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !3003, atomGroup: 6, atomRank: 2)
!3014 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !3003)
!3015 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !3003)
!3016 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !3003, atomGroup: 7, atomRank: 2)
!3017 = !DILocation(line: 0, scope: !1003, inlinedAt: !3003)
!3018 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !3003)
!3019 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !3003)
!3020 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !3003)
!3021 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !3003)
!3022 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !3003)
!3023 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !3003)
!3024 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !3003)
!3025 = !DILocation(line: 951, column: 19, scope: !2792, atomGroup: 31, atomRank: 2)
!3026 = !DILocation(line: 952, column: 19, scope: !2792, atomGroup: 32, atomRank: 2)
!3027 = !DILocation(line: 953, column: 23, scope: !2792)
!3028 = !DILocation(line: 953, column: 20, scope: !2792)
!3029 = !DILocation(line: 953, column: 29, scope: !2792, atomGroup: 33, atomRank: 2)
!3030 = !DILocation(line: 953, column: 15, scope: !2792)
!3031 = !DILocation(line: 953, column: 18, scope: !2792, atomGroup: 33, atomRank: 1)
!3032 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !3003, atomGroup: 8, atomRank: 2)
!3033 = !DILocation(line: 954, column: 23, scope: !2792)
!3034 = !DILocation(line: 954, column: 20, scope: !2792)
!3035 = !DILocation(line: 954, column: 29, scope: !2792, atomGroup: 34, atomRank: 2)
!3036 = !DILocation(line: 954, column: 15, scope: !2792)
!3037 = !DILocation(line: 954, column: 18, scope: !2792, atomGroup: 34, atomRank: 1)
!3038 = !DILocation(line: 954, column: 9, scope: !2792)
!3039 = !DILocation(line: 957, column: 15, scope: !2792)
!3040 = !DILocation(line: 957, column: 17, scope: !2792, atomGroup: 35, atomRank: 2)
!3041 = !DILocation(line: 957, column: 17, scope: !2792, atomGroup: 35, atomRank: 1)
!3042 = !DILocation(line: 958, column: 15, scope: !2792)
!3043 = !DILocation(line: 958, column: 17, scope: !2792, atomGroup: 36, atomRank: 2)
!3044 = !DILocation(line: 958, column: 17, scope: !2792, atomGroup: 36, atomRank: 1)
!3045 = !DILocation(line: 959, column: 15, scope: !2792)
!3046 = !DILocation(line: 959, column: 20, scope: !2792, atomGroup: 37, atomRank: 2)
!3047 = !DILocation(line: 959, column: 20, scope: !2792, atomGroup: 37, atomRank: 1)
!3048 = !DILocation(line: 960, column: 25, scope: !3049, atomGroup: 38, atomRank: 2)
!3049 = distinct !DILexicalBlock(scope: !2792, file: !3, line: 960, column: 13)
!3050 = !DILocation(line: 960, column: 25, scope: !3049, atomGroup: 38, atomRank: 1)
!3051 = !DILocation(line: 961, column: 23, scope: !3052, atomGroup: 39, atomRank: 3)
!3052 = distinct !DILexicalBlock(scope: !3049, file: !3, line: 960, column: 31)
!3053 = !DILocation(line: 961, column: 23, scope: !3052, atomGroup: 39, atomRank: 2)
!3054 = !DILocation(line: 961, column: 21, scope: !3052, atomGroup: 39, atomRank: 1)
!3055 = !DILocation(line: 0, scope: !993, inlinedAt: !3056)
!3056 = distinct !DILocation(line: 962, column: 23, scope: !3052)
!3057 = !DILocation(line: 0, scope: !713, inlinedAt: !3058)
!3058 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3056)
!3059 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !3058)
!3060 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !3058)
!3061 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3056, atomGroup: 3, atomRank: 1)
!3062 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !3056)
!3063 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !3056, atomGroup: 4, atomRank: 2)
!3064 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !3056)
!3065 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !3056)
!3066 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !3056, atomGroup: 6, atomRank: 2)
!3067 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !3056)
!3068 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !3056)
!3069 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !3056, atomGroup: 7, atomRank: 2)
!3070 = !DILocation(line: 0, scope: !1003, inlinedAt: !3056)
!3071 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !3056)
!3072 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !3056)
!3073 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !3056)
!3074 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !3056)
!3075 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !3056)
!3076 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !3056)
!3077 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !3056)
!3078 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !3056, atomGroup: 8, atomRank: 2)
!3079 = !DILocation(line: 962, column: 23, scope: !3052, atomGroup: 40, atomRank: 2)
!3080 = !DILocation(line: 962, column: 21, scope: !3052, atomGroup: 40, atomRank: 1)
!3081 = !DILocation(line: 963, column: 25, scope: !3052, atomGroup: 41, atomRank: 1)
!3082 = !DILocation(line: 964, column: 9, scope: !3052)
!3083 = !DILocation(line: 968, column: 9, scope: !2792)
!3084 = !DILocation(line: 972, column: 21, scope: !2792, atomGroup: 43, atomRank: 1)
!3085 = !DILocation(line: 973, column: 14, scope: !2792, atomGroup: 44, atomRank: 2)
!3086 = !DILocation(line: 0, scope: !993, inlinedAt: !3087)
!3087 = distinct !DILocation(line: 974, column: 14, scope: !2792)
!3088 = !DILocation(line: 464, column: 14, scope: !999, inlinedAt: !3087, atomGroup: 1, atomRank: 2)
!3089 = !DILocation(line: 464, column: 14, scope: !999, inlinedAt: !3087, atomGroup: 1, atomRank: 1)
!3090 = !DILocation(line: 0, scope: !713, inlinedAt: !3091)
!3091 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3087)
!3092 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !3091)
!3093 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !3091)
!3094 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3087, atomGroup: 3, atomRank: 1)
!3095 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !3087)
!3096 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !3087, atomGroup: 4, atomRank: 2)
!3097 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !3087)
!3098 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !3087)
!3099 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !3087, atomGroup: 6, atomRank: 2)
!3100 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !3087)
!3101 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !3087)
!3102 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !3087, atomGroup: 7, atomRank: 2)
!3103 = !DILocation(line: 0, scope: !1003, inlinedAt: !3087)
!3104 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !3087)
!3105 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !3087)
!3106 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !3087)
!3107 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !3087)
!3108 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !3087)
!3109 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !3087)
!3110 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !3087)
!3111 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !3087, atomGroup: 8, atomRank: 2)
!3112 = !DILocation(line: 474, column: 5, scope: !993, inlinedAt: !3087, atomGroup: 8, atomRank: 1)
!3113 = !DILocation(line: 975, column: 13, scope: !2792, atomGroup: 46, atomRank: 2)
!3114 = !DILocation(line: 0, scope: !993, inlinedAt: !3115)
!3115 = distinct !DILocation(line: 976, column: 13, scope: !2792)
!3116 = !DILocation(line: 0, scope: !713, inlinedAt: !3117)
!3117 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3115)
!3118 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !3117)
!3119 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !3117)
!3120 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3115, atomGroup: 3, atomRank: 1)
!3121 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !3115)
!3122 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !3115, atomGroup: 4, atomRank: 2)
!3123 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !3115)
!3124 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !3115)
!3125 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !3115, atomGroup: 6, atomRank: 2)
!3126 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !3115)
!3127 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !3115)
!3128 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !3115, atomGroup: 7, atomRank: 2)
!3129 = !DILocation(line: 0, scope: !1003, inlinedAt: !3115)
!3130 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !3115)
!3131 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !3115)
!3132 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !3115)
!3133 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !3115)
!3134 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !3115)
!3135 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !3115)
!3136 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !3115)
!3137 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !3115, atomGroup: 8, atomRank: 2)
!3138 = !DILocation(line: 978, column: 19, scope: !2792, atomGroup: 49, atomRank: 2)
!3139 = !DILocation(line: 979, column: 19, scope: !2792, atomGroup: 50, atomRank: 2)
!3140 = !DILocation(line: 980, column: 24, scope: !2792)
!3141 = !DILocation(line: 980, column: 20, scope: !2792)
!3142 = !DILocation(line: 980, column: 29, scope: !2792, atomGroup: 51, atomRank: 2)
!3143 = !DILocation(line: 980, column: 15, scope: !2792)
!3144 = !DILocation(line: 980, column: 18, scope: !2792, atomGroup: 51, atomRank: 1)
!3145 = !DILocation(line: 981, column: 24, scope: !2792)
!3146 = !DILocation(line: 981, column: 20, scope: !2792)
!3147 = !DILocation(line: 981, column: 29, scope: !2792, atomGroup: 52, atomRank: 2)
!3148 = !DILocation(line: 981, column: 15, scope: !2792)
!3149 = !DILocation(line: 981, column: 18, scope: !2792, atomGroup: 52, atomRank: 1)
!3150 = !DILocation(line: 981, column: 9, scope: !2792)
!3151 = !DILocation(line: 984, column: 15, scope: !2792)
!3152 = !DILocation(line: 984, column: 17, scope: !2792, atomGroup: 53, atomRank: 2)
!3153 = !DILocation(line: 984, column: 17, scope: !2792, atomGroup: 53, atomRank: 1)
!3154 = !DILocation(line: 985, column: 15, scope: !2792)
!3155 = !DILocation(line: 985, column: 17, scope: !2792, atomGroup: 54, atomRank: 2)
!3156 = !DILocation(line: 985, column: 17, scope: !2792, atomGroup: 54, atomRank: 1)
!3157 = !DILocation(line: 986, column: 15, scope: !2792)
!3158 = !DILocation(line: 986, column: 20, scope: !2792, atomGroup: 55, atomRank: 2)
!3159 = !DILocation(line: 986, column: 20, scope: !2792, atomGroup: 55, atomRank: 1)
!3160 = !DILocation(line: 987, column: 25, scope: !3161, atomGroup: 56, atomRank: 2)
!3161 = distinct !DILexicalBlock(scope: !2792, file: !3, line: 987, column: 13)
!3162 = !DILocation(line: 987, column: 25, scope: !3161, atomGroup: 56, atomRank: 1)
!3163 = !DILocation(line: 988, column: 23, scope: !3164, atomGroup: 57, atomRank: 3)
!3164 = distinct !DILexicalBlock(scope: !3161, file: !3, line: 987, column: 31)
!3165 = !DILocation(line: 988, column: 23, scope: !3164, atomGroup: 57, atomRank: 2)
!3166 = !DILocation(line: 988, column: 21, scope: !3164, atomGroup: 57, atomRank: 1)
!3167 = !DILocation(line: 0, scope: !993, inlinedAt: !3168)
!3168 = distinct !DILocation(line: 989, column: 23, scope: !3164)
!3169 = !DILocation(line: 464, column: 14, scope: !999, inlinedAt: !3168, atomGroup: 1, atomRank: 2)
!3170 = !DILocation(line: 464, column: 14, scope: !999, inlinedAt: !3168, atomGroup: 1, atomRank: 1)
!3171 = !DILocation(line: 0, scope: !713, inlinedAt: !3172)
!3172 = distinct !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3168)
!3173 = !DILocation(line: 325, column: 18, scope: !713, inlinedAt: !3172)
!3174 = !DILocation(line: 325, column: 25, scope: !713, inlinedAt: !3172)
!3175 = !DILocation(line: 467, column: 9, scope: !1003, inlinedAt: !3168, atomGroup: 3, atomRank: 1)
!3176 = !DILocation(line: 468, column: 13, scope: !1008, inlinedAt: !3168)
!3177 = !DILocation(line: 468, column: 35, scope: !1008, inlinedAt: !3168, atomGroup: 4, atomRank: 2)
!3178 = !DILocation(line: 469, column: 5, scope: !1008, inlinedAt: !3168)
!3179 = !DILocation(line: 470, column: 13, scope: !1012, inlinedAt: !3168)
!3180 = !DILocation(line: 470, column: 35, scope: !1012, inlinedAt: !3168, atomGroup: 6, atomRank: 2)
!3181 = !DILocation(line: 471, column: 5, scope: !1012, inlinedAt: !3168)
!3182 = !DILocation(line: 472, column: 19, scope: !1017, inlinedAt: !3168)
!3183 = !DILocation(line: 472, column: 25, scope: !1017, inlinedAt: !3168, atomGroup: 7, atomRank: 2)
!3184 = !DILocation(line: 0, scope: !1003, inlinedAt: !3168)
!3185 = !DILocation(line: 474, column: 18, scope: !993, inlinedAt: !3168)
!3186 = !DILocation(line: 474, column: 28, scope: !993, inlinedAt: !3168)
!3187 = !DILocation(line: 474, column: 20, scope: !993, inlinedAt: !3168)
!3188 = !DILocation(line: 474, column: 12, scope: !993, inlinedAt: !3168)
!3189 = !DILocation(line: 474, column: 43, scope: !993, inlinedAt: !3168)
!3190 = !DILocation(line: 474, column: 37, scope: !993, inlinedAt: !3168)
!3191 = !DILocation(line: 474, column: 48, scope: !993, inlinedAt: !3168)
!3192 = !DILocation(line: 474, column: 35, scope: !993, inlinedAt: !3168, atomGroup: 8, atomRank: 2)
!3193 = !DILocation(line: 989, column: 23, scope: !3164, atomGroup: 58, atomRank: 2)
!3194 = !DILocation(line: 474, column: 5, scope: !993, inlinedAt: !3168, atomGroup: 8, atomRank: 1)
!3195 = !DILocation(line: 989, column: 21, scope: !3164, atomGroup: 58, atomRank: 1)
!3196 = !DILocation(line: 990, column: 25, scope: !3164, atomGroup: 59, atomRank: 1)
!3197 = !DILocation(line: 991, column: 13, scope: !3164, atomGroup: 60, atomRank: 1)
!3198 = !DILocation(line: 998, column: 17, scope: !3199, atomGroup: 62, atomRank: 2)
!3199 = distinct !DILexicalBlock(scope: !2791, file: !3, line: 998, column: 13)
!3200 = !DILocation(line: 998, column: 17, scope: !3199, atomGroup: 62, atomRank: 1)
!3201 = !DILocation(line: 999, column: 17, scope: !3202)
!3202 = distinct !DILexicalBlock(scope: !3203, file: !3, line: 999, column: 17)
!3203 = distinct !DILexicalBlock(scope: !3199, file: !3, line: 998, column: 23)
!3204 = !DILocation(line: 999, column: 27, scope: !3202)
!3205 = !DILocation(line: 999, column: 34, scope: !3202)
!3206 = !DILocation(line: 999, column: 31, scope: !3202, atomGroup: 63, atomRank: 2)
!3207 = !DILocation(line: 999, column: 31, scope: !3202, atomGroup: 63, atomRank: 1)
!3208 = !DILocation(line: 1000, column: 27, scope: !3209)
!3209 = distinct !DILexicalBlock(scope: !3210, file: !3, line: 1000, column: 21)
!3210 = distinct !DILexicalBlock(scope: !3202, file: !3, line: 999, column: 40)
!3211 = !DILocation(line: 1000, column: 27, scope: !3209, atomGroup: 64, atomRank: 2)
!3212 = !DILocation(line: 1000, column: 27, scope: !3209, atomGroup: 64, atomRank: 1)
!3213 = !DILocation(line: 1001, column: 33, scope: !3214, atomGroup: 65, atomRank: 1)
!3214 = distinct !DILexicalBlock(scope: !3209, file: !3, line: 1000, column: 41)
!3215 = !DILocation(line: 1002, column: 21, scope: !3214, atomGroup: 66, atomRank: 1)
!3216 = !DILocation(line: 1004, column: 31, scope: !3217)
!3217 = distinct !DILexicalBlock(scope: !3202, file: !3, line: 1004, column: 24)
!3218 = !DILocation(line: 1004, column: 31, scope: !3217, atomGroup: 67, atomRank: 2)
!3219 = !DILocation(line: 1004, column: 60, scope: !3217, atomGroup: 67, atomRank: 1)
!3220 = !DILocation(line: 1005, column: 29, scope: !3221, atomGroup: 69, atomRank: 1)
!3221 = distinct !DILexicalBlock(scope: !3217, file: !3, line: 1004, column: 75)
!3222 = !DILocation(line: 1006, column: 17, scope: !3221, atomGroup: 70, atomRank: 1)
!3223 = !DILocation(line: 0, scope: !2791)
!3224 = !DILocation(line: 1010, column: 21, scope: !2791, atomGroup: 331, atomRank: 2)
!3225 = !DILocation(line: 1012, column: 23, scope: !2941, atomGroup: 74, atomRank: 2)
!3226 = !DILocation(line: 1012, column: 23, scope: !2941, atomGroup: 74, atomRank: 1)
!3227 = !DILocation(line: 1012, column: 23, scope: !2941, atomGroup: 334, atomRank: 1)
!3228 = !DILocation(line: 1014, column: 21, scope: !3229)
!3229 = distinct !DILexicalBlock(scope: !3230, file: !3, line: 1013, column: 28)
!3230 = distinct !DILexicalBlock(scope: !3231, file: !3, line: 1013, column: 21)
!3231 = distinct !DILexicalBlock(scope: !2941, file: !3, line: 1012, column: 37)
!3232 = !DILocation(line: 1015, column: 17, scope: !3229)
!3233 = !DILocation(line: 1018, column: 23, scope: !3234)
!3234 = distinct !DILexicalBlock(scope: !2942, file: !3, line: 1018, column: 17)
!3235 = !DILocation(line: 1018, column: 23, scope: !3234, atomGroup: 77, atomRank: 2)
!3236 = !DILocation(line: 1018, column: 23, scope: !3234, atomGroup: 335, atomRank: 1)
!3237 = !DILocation(line: 1020, column: 21, scope: !3238)
!3238 = distinct !DILexicalBlock(scope: !3239, file: !3, line: 1019, column: 28)
!3239 = distinct !DILexicalBlock(scope: !3240, file: !3, line: 1019, column: 21)
!3240 = distinct !DILexicalBlock(scope: !3234, file: !3, line: 1018, column: 37)
!3241 = !DILocation(line: 1026, column: 26, scope: !3242)
!3242 = distinct !DILexicalBlock(scope: !2797, file: !3, line: 1025, column: 24)
!3243 = !DILocation(line: 1025, column: 18, scope: !2797, atomGroup: 333, atomRank: 1)
!3244 = !DILocation(line: 1018, column: 23, scope: !3234, atomGroup: 77, atomRank: 1)
!3245 = !DILocation(line: 1025, column: 18, scope: !2797, atomGroup: 80, atomRank: 2)
!3246 = !DILocation(line: 1025, column: 18, scope: !2797, atomGroup: 80, atomRank: 1)
!3247 = !DILocation(line: 1027, column: 13, scope: !3242)
!3248 = !DILocation(line: 0, scope: !3242)
!3249 = !DILocation(line: 1028, column: 34, scope: !3250, atomGroup: 82, atomRank: 2)
!3250 = distinct !DILexicalBlock(scope: !3251, file: !3, line: 1028, column: 21)
!3251 = distinct !DILexicalBlock(scope: !3252, file: !3, line: 1027, column: 22)
!3252 = distinct !DILexicalBlock(scope: !3242, file: !3, line: 1027, column: 13)
!3253 = !DILocation(line: 1028, column: 34, scope: !3250, atomGroup: 82, atomRank: 1)
!3254 = !DILocation(line: 1034, column: 34, scope: !3255, atomGroup: 86, atomRank: 2)
!3255 = distinct !DILexicalBlock(scope: !3251, file: !3, line: 1034, column: 21)
!3256 = !DILocation(line: 1034, column: 34, scope: !3255, atomGroup: 86, atomRank: 1)
!3257 = !DILocation(line: 1037, column: 28, scope: !3258)
!3258 = distinct !DILexicalBlock(scope: !3251, file: !3, line: 1037, column: 21)
!3259 = !DILocation(line: 1037, column: 22, scope: !3258)
!3260 = !DILocation(line: 1037, column: 48, scope: !3258)
!3261 = !DILocation(line: 1037, column: 22, scope: !3258, atomGroup: 88, atomRank: 2)
!3262 = !DILocation(line: 1037, column: 21, scope: !3258, atomGroup: 88, atomRank: 1)
!3263 = !DILocation(line: 1043, column: 56, scope: !2795)
!3264 = !DILocation(line: 1043, column: 50, scope: !2795, atomGroup: 93, atomRank: 2)
!3265 = !DILocation(line: 0, scope: !2795)
!3266 = !DILocation(line: 1045, column: 23, scope: !2803)
!3267 = !DILocation(line: 1045, column: 23, scope: !2803, atomGroup: 94, atomRank: 2)
!3268 = !DILocation(line: 1045, column: 23, scope: !2803, atomGroup: 94, atomRank: 1)
!3269 = !DILocation(line: 1046, column: 23, scope: !2802)
!3270 = !DILocation(line: 1046, column: 30, scope: !2802, atomGroup: 95, atomRank: 1)
!3271 = !DILocation(line: 1047, column: 27, scope: !2801)
!3272 = !DILocation(line: 1047, column: 31, scope: !2801, atomGroup: 96, atomRank: 2)
!3273 = !DILocation(line: 1047, column: 31, scope: !2801, atomGroup: 96, atomRank: 1)
!3274 = !DILocation(line: 1048, column: 40, scope: !3275, atomGroup: 97, atomRank: 2)
!3275 = distinct !DILexicalBlock(scope: !2801, file: !3, line: 1047, column: 37)
!3276 = !DILocation(line: 1048, column: 32, scope: !3275, atomGroup: 97, atomRank: 1)
!3277 = !DILocation(line: 1049, column: 55, scope: !3275)
!3278 = !DILocation(line: 1049, column: 49, scope: !3275)
!3279 = !DILocation(line: 1049, column: 73, scope: !3275)
!3280 = !DILocation(line: 1049, column: 21, scope: !3275)
!3281 = !DILocation(line: 1050, column: 31, scope: !3282)
!3282 = distinct !DILexicalBlock(scope: !3275, file: !3, line: 1050, column: 25)
!3283 = !DILocation(line: 1050, column: 36, scope: !3282, atomGroup: 98, atomRank: 2)
!3284 = !DILocation(line: 1050, column: 36, scope: !3282, atomGroup: 98, atomRank: 1)
!3285 = !DILocation(line: 1051, column: 31, scope: !3286)
!3286 = distinct !DILexicalBlock(scope: !3282, file: !3, line: 1050, column: 42)
!3287 = !DILocation(line: 1051, column: 38, scope: !3286, atomGroup: 99, atomRank: 1)
!3288 = !DILocation(line: 1052, column: 31, scope: !3286)
!3289 = !DILocation(line: 1052, column: 40, scope: !3286, atomGroup: 100, atomRank: 1)
!3290 = !DILocation(line: 1053, column: 21, scope: !3286)
!3291 = !DILocation(line: 1054, column: 34, scope: !2800)
!3292 = !DILocation(line: 1054, column: 39, scope: !2800, atomGroup: 101, atomRank: 2)
!3293 = !DILocation(line: 1054, column: 39, scope: !2800, atomGroup: 101, atomRank: 1)
!3294 = !DILocation(line: 1055, column: 27, scope: !3295)
!3295 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1054, column: 45)
!3296 = !DILocation(line: 1055, column: 34, scope: !3295, atomGroup: 102, atomRank: 1)
!3297 = !DILocation(line: 1056, column: 27, scope: !3295)
!3298 = !DILocation(line: 1056, column: 36, scope: !3295, atomGroup: 103, atomRank: 1)
!3299 = !DILocation(line: 1057, column: 17, scope: !3295)
!3300 = !DILocation(line: 1060, column: 35, scope: !2799)
!3301 = !DILocation(line: 1060, column: 35, scope: !2799, atomGroup: 104, atomRank: 2)
!3302 = !DILocation(line: 1060, column: 21, scope: !2799, atomGroup: 104, atomRank: 1)
!3303 = !DILocation(line: 1062, column: 37, scope: !3304, atomGroup: 105, atomRank: 1)
!3304 = distinct !DILexicalBlock(scope: !2799, file: !3, line: 1060, column: 41)
!3305 = !DILocation(line: 1063, column: 25, scope: !3304, atomGroup: 106, atomRank: 1)
!3306 = !DILocation(line: 1065, column: 35, scope: !3307)
!3307 = distinct !DILexicalBlock(scope: !3304, file: !3, line: 1065, column: 29)
!3308 = !DILocation(line: 1065, column: 40, scope: !3307, atomGroup: 107, atomRank: 1)
!3309 = !DILocation(line: 0, scope: !2799)
!3310 = !DILocation(line: 1066, column: 51, scope: !3311)
!3311 = distinct !DILexicalBlock(scope: !3312, file: !3, line: 1066, column: 29)
!3312 = distinct !DILexicalBlock(scope: !3307, file: !3, line: 1065, column: 64)
!3313 = !DILocation(line: 1066, column: 43, scope: !3311, atomGroup: 338, atomRank: 1)
!3314 = !DILocation(line: 1066, column: 29, scope: !3312, atomGroup: 339, atomRank: 1)
!3315 = !DILocation(line: 1067, column: 39, scope: !3316)
!3316 = distinct !DILexicalBlock(scope: !3311, file: !3, line: 1066, column: 63)
!3317 = !DILocation(line: 1067, column: 33, scope: !3316)
!3318 = !DILocation(line: 1067, column: 48, scope: !3316)
!3319 = !DILocation(line: 1067, column: 54, scope: !3316, atomGroup: 111, atomRank: 1)
!3320 = !DILocation(line: 1066, column: 59, scope: !3311, atomGroup: 112, atomRank: 2)
!3321 = !DILocation(line: 1066, column: 43, scope: !3311, atomGroup: 109, atomRank: 1)
!3322 = !DILocation(line: 1066, column: 29, scope: !3312, atomGroup: 110, atomRank: 1)
!3323 = distinct !{!3323, !3324, !3325}
!3324 = !DILocation(line: 1066, column: 29, scope: !3312)
!3325 = !DILocation(line: 1068, column: 29, scope: !3312)
!3326 = !DILocation(line: 1069, column: 35, scope: !3312)
!3327 = !DILocation(line: 1069, column: 41, scope: !3312, atomGroup: 114, atomRank: 1)
!3328 = !DILocation(line: 1070, column: 25, scope: !3312)
!3329 = !DILocation(line: 1071, column: 35, scope: !3330)
!3330 = distinct !DILexicalBlock(scope: !3331, file: !3, line: 1070, column: 72)
!3331 = distinct !DILexicalBlock(scope: !3307, file: !3, line: 1070, column: 36)
!3332 = !DILocation(line: 1071, column: 41, scope: !3330)
!3333 = !DILocation(line: 1071, column: 41, scope: !3330, atomGroup: 116, atomRank: 2)
!3334 = !DILocation(line: 1071, column: 41, scope: !3330, atomGroup: 116, atomRank: 1)
!3335 = !DILocation(line: 1072, column: 33, scope: !3336, atomGroup: 117, atomRank: 2)
!3336 = distinct !DILexicalBlock(scope: !3330, file: !3, line: 1072, column: 33)
!3337 = !DILocation(line: 1072, column: 33, scope: !3336, atomGroup: 117, atomRank: 1)
!3338 = !DILocation(line: 1073, column: 55, scope: !3339)
!3339 = distinct !DILexicalBlock(scope: !3340, file: !3, line: 1073, column: 33)
!3340 = distinct !DILexicalBlock(scope: !3336, file: !3, line: 1072, column: 46)
!3341 = !DILocation(line: 1073, column: 47, scope: !3339, atomGroup: 336, atomRank: 1)
!3342 = !DILocation(line: 1073, column: 33, scope: !3340, atomGroup: 337, atomRank: 1)
!3343 = !DILocation(line: 1074, column: 52, scope: !3344)
!3344 = distinct !DILexicalBlock(scope: !3345, file: !3, line: 1074, column: 41)
!3345 = distinct !DILexicalBlock(scope: !3339, file: !3, line: 1073, column: 67)
!3346 = !DILocation(line: 1074, column: 43, scope: !3344, atomGroup: 121, atomRank: 2)
!3347 = !DILocation(line: 1074, column: 43, scope: !3344, atomGroup: 121, atomRank: 1)
!3348 = !DILocation(line: 1075, column: 47, scope: !3349)
!3349 = distinct !DILexicalBlock(scope: !3344, file: !3, line: 1074, column: 60)
!3350 = !DILocation(line: 1075, column: 41, scope: !3349)
!3351 = !DILocation(line: 1075, column: 56, scope: !3349)
!3352 = !DILocation(line: 1075, column: 62, scope: !3349, atomGroup: 122, atomRank: 1)
!3353 = !DILocation(line: 1076, column: 37, scope: !3349)
!3354 = !DILocation(line: 1073, column: 63, scope: !3339, atomGroup: 123, atomRank: 2)
!3355 = !DILocation(line: 1073, column: 47, scope: !3339, atomGroup: 119, atomRank: 1)
!3356 = !DILocation(line: 1073, column: 33, scope: !3340, atomGroup: 120, atomRank: 1)
!3357 = distinct !{!3357, !3358, !3359}
!3358 = !DILocation(line: 1073, column: 33, scope: !3340)
!3359 = !DILocation(line: 1077, column: 33, scope: !3340)
!3360 = !DILocation(line: 1080, column: 35, scope: !3361)
!3361 = distinct !DILexicalBlock(scope: !3362, file: !3, line: 1079, column: 72)
!3362 = distinct !DILexicalBlock(scope: !3331, file: !3, line: 1079, column: 36)
!3363 = !DILocation(line: 1080, column: 41, scope: !3361)
!3364 = !DILocation(line: 1080, column: 41, scope: !3361, atomGroup: 126, atomRank: 2)
!3365 = !DILocation(line: 1080, column: 41, scope: !3361, atomGroup: 126, atomRank: 1)
!3366 = !DILocation(line: 1081, column: 25, scope: !3361)
!3367 = !DILocation(line: 1090, column: 1, scope: !2776)
!3368 = !DILocation(line: 1091, column: 15, scope: !3369)
!3369 = distinct !DILexicalBlock(scope: !2776, file: !3, line: 1091, column: 9)
!3370 = !DILocation(line: 1091, column: 27, scope: !3369)
!3371 = !DILocation(line: 1091, column: 9, scope: !3369)
!3372 = !DILocation(line: 1091, column: 35, scope: !3369)
!3373 = !DILocation(line: 1091, column: 39, scope: !3369, atomGroup: 129, atomRank: 2)
!3374 = !DILocation(line: 1091, column: 39, scope: !3369, atomGroup: 129, atomRank: 1)
!3375 = !DILocation(line: 0, scope: !2528, inlinedAt: !3376)
!3376 = distinct !DILocation(line: 1092, column: 9, scope: !3377)
!3377 = distinct !DILexicalBlock(scope: !3369, file: !3, line: 1091, column: 45)
!3378 = !DILocation(line: 782, column: 5, scope: !2528, inlinedAt: !3376)
!3379 = !DILocation(line: 785, column: 15, scope: !2544, inlinedAt: !3376)
!3380 = !DILocation(line: 785, column: 9, scope: !2544, inlinedAt: !3376, atomGroup: 2, atomRank: 2)
!3381 = !DILocation(line: 785, column: 22, scope: !2544, inlinedAt: !3376, atomGroup: 2, atomRank: 1)
!3382 = !DILocation(line: 785, column: 31, scope: !2544, inlinedAt: !3376)
!3383 = !DILocation(line: 785, column: 36, scope: !2544, inlinedAt: !3376, atomGroup: 3, atomRank: 2)
!3384 = !DILocation(line: 785, column: 22, scope: !2544, inlinedAt: !3376, atomGroup: 3, atomRank: 1)
!3385 = !DILocation(line: 786, column: 19, scope: !2551, inlinedAt: !3376, atomGroup: 4, atomRank: 2)
!3386 = !DILocation(line: 786, column: 17, scope: !2551, inlinedAt: !3376, atomGroup: 4, atomRank: 1)
!3387 = distinct !DIAssignID()
!3388 = !DILocation(line: 787, column: 23, scope: !2551, inlinedAt: !3376)
!3389 = !DILocation(line: 787, column: 23, scope: !2551, inlinedAt: !3376, atomGroup: 5, atomRank: 2)
!3390 = !DILocation(line: 787, column: 12, scope: !2551, inlinedAt: !3376)
!3391 = !DILocation(line: 787, column: 15, scope: !2551, inlinedAt: !3376, atomGroup: 5, atomRank: 1)
!3392 = distinct !DIAssignID()
!3393 = !DILocation(line: 788, column: 24, scope: !2551, inlinedAt: !3376)
!3394 = !DILocation(line: 788, column: 24, scope: !2551, inlinedAt: !3376, atomGroup: 6, atomRank: 2)
!3395 = !DILocation(line: 788, column: 12, scope: !2551, inlinedAt: !3376)
!3396 = !DILocation(line: 788, column: 16, scope: !2551, inlinedAt: !3376, atomGroup: 6, atomRank: 1)
!3397 = distinct !DIAssignID()
!3398 = !DILocation(line: 789, column: 26, scope: !2551, inlinedAt: !3376)
!3399 = !DILocation(line: 789, column: 33, scope: !2551, inlinedAt: !3376, atomGroup: 7, atomRank: 3)
!3400 = !DILocation(line: 789, column: 33, scope: !2551, inlinedAt: !3376, atomGroup: 7, atomRank: 2)
!3401 = !DILocation(line: 789, column: 12, scope: !2551, inlinedAt: !3376)
!3402 = !DILocation(line: 789, column: 18, scope: !2551, inlinedAt: !3376, atomGroup: 7, atomRank: 1)
!3403 = distinct !DIAssignID()
!3404 = !DILocation(line: 790, column: 29, scope: !2551, inlinedAt: !3376)
!3405 = !DILocation(line: 790, column: 29, scope: !2551, inlinedAt: !3376, atomGroup: 8, atomRank: 2)
!3406 = !DILocation(line: 790, column: 12, scope: !2551, inlinedAt: !3376)
!3407 = !DILocation(line: 790, column: 21, scope: !2551, inlinedAt: !3376, atomGroup: 8, atomRank: 1)
!3408 = distinct !DIAssignID()
!3409 = !DILocation(line: 791, column: 18, scope: !2551, inlinedAt: !3376, atomGroup: 9, atomRank: 2)
!3410 = !DILocation(line: 792, column: 20, scope: !2577, inlinedAt: !3376, atomGroup: 10, atomRank: 2)
!3411 = !DILocation(line: 792, column: 20, scope: !2577, inlinedAt: !3376, atomGroup: 10, atomRank: 1)
!3412 = !DILocation(line: 793, column: 26, scope: !2580, inlinedAt: !3376, atomGroup: 11, atomRank: 1)
!3413 = !DILocation(line: 794, column: 9, scope: !2580, inlinedAt: !3376)
!3414 = !DILocation(line: 795, column: 24, scope: !2551, inlinedAt: !3376, atomGroup: 12, atomRank: 1)
!3415 = !DILocation(line: 796, column: 22, scope: !2551, inlinedAt: !3376, atomGroup: 13, atomRank: 1)
!3416 = !DILocation(line: 798, column: 13, scope: !2588, inlinedAt: !3376)
!3417 = !DILocation(line: 798, column: 23, scope: !2588, inlinedAt: !3376)
!3418 = !DILocation(line: 798, column: 30, scope: !2588, inlinedAt: !3376, atomGroup: 15, atomRank: 1)
!3419 = !DILocation(line: 799, column: 9, scope: !2588, inlinedAt: !3376)
!3420 = !DILocation(line: 801, column: 1, scope: !2528, inlinedAt: !3376)
!3421 = !DILocation(line: 1093, column: 5, scope: !3377)
!3422 = !DILocation(line: 1095, column: 1, scope: !2776, atomGroup: 131, atomRank: 1)
!3423 = !DISubprogram(name: "Battle_GetMode", scope: !3, file: !3, line: 45, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3424 = !DISubprogram(name: "Pad_GetLastStatus", scope: !3, file: !3, line: 46, type: !3425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3425 = !DISubroutineType(types: !3426)
!3426 = !{!10, !10}
!3427 = !DISubprogram(name: "FontIcon_SetPadType", scope: !3, file: !3, line: 66, type: !2507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3428 = !DISubprogram(name: "BtlText_CountEntries", scope: !3, file: !3, line: 70, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3429 = !DISubprogram(name: "Snd_PlaySe", scope: !3, file: !3, line: 47, type: !3430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3430 = !DISubroutineType(types: !3431)
!3431 = !{!10, !43, !10}
!3432 = distinct !DISubprogram(name: "BtlMenu_GetValue", scope: !3, file: !3, line: 1098, type: !2002, scopeLine: 1098, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3433, keyInstructions: true)
!3433 = !{!3434, !3435, !3436}
!3434 = !DILocalVariable(name: "menu", arg: 1, scope: !3432, file: !3, line: 1098, type: !716)
!3435 = !DILocalVariable(name: "id", arg: 2, scope: !3432, file: !3, line: 1098, type: !10)
!3436 = !DILocalVariable(name: "item", scope: !3432, file: !3, line: 1099, type: !61)
!3437 = !DILocation(line: 0, scope: !3432)
!3438 = !DILocation(line: 1099, column: 41, scope: !3432, atomGroup: 1, atomRank: 3)
!3439 = !DILocation(line: 1099, column: 41, scope: !3432, atomGroup: 1, atomRank: 2)
!3440 = !DILocation(line: 1101, column: 14, scope: !3441, atomGroup: 2, atomRank: 2)
!3441 = distinct !DILexicalBlock(scope: !3432, file: !3, line: 1101, column: 9)
!3442 = !DILocation(line: 1101, column: 14, scope: !3441, atomGroup: 2, atomRank: 1)
!3443 = !DILocation(line: 1102, column: 22, scope: !3444)
!3444 = distinct !DILexicalBlock(scope: !3441, file: !3, line: 1101, column: 20)
!3445 = !DILocation(line: 1102, column: 22, scope: !3444, atomGroup: 3, atomRank: 2)
!3446 = !DILocation(line: 1102, column: 9, scope: !3444, atomGroup: 3, atomRank: 1)
!3447 = !DILocation(line: 1105, column: 1, scope: !3432, atomGroup: 5, atomRank: 1)
!3448 = distinct !DISubprogram(name: "BtlMenu_SetValue", scope: !3, file: !3, line: 1108, type: !2529, scopeLine: 1108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3449, keyInstructions: true)
!3449 = !{!3450, !3451, !3452, !3453}
!3450 = !DILocalVariable(name: "menu", arg: 1, scope: !3448, file: !3, line: 1108, type: !716)
!3451 = !DILocalVariable(name: "id", arg: 2, scope: !3448, file: !3, line: 1108, type: !10)
!3452 = !DILocalVariable(name: "value", arg: 3, scope: !3448, file: !3, line: 1108, type: !10)
!3453 = !DILocalVariable(name: "item", scope: !3448, file: !3, line: 1109, type: !61)
!3454 = !DILocation(line: 0, scope: !3448)
!3455 = !DILocation(line: 1109, column: 41, scope: !3448, atomGroup: 1, atomRank: 3)
!3456 = !DILocation(line: 1109, column: 41, scope: !3448, atomGroup: 1, atomRank: 2)
!3457 = !DILocation(line: 1111, column: 14, scope: !3458, atomGroup: 2, atomRank: 2)
!3458 = distinct !DILexicalBlock(scope: !3448, file: !3, line: 1111, column: 9)
!3459 = !DILocation(line: 1111, column: 14, scope: !3458, atomGroup: 2, atomRank: 1)
!3460 = !DILocation(line: 1112, column: 15, scope: !3461)
!3461 = distinct !DILexicalBlock(scope: !3458, file: !3, line: 1111, column: 20)
!3462 = !DILocation(line: 1112, column: 21, scope: !3461, atomGroup: 3, atomRank: 1)
!3463 = !DILocation(line: 1113, column: 5, scope: !3461)
!3464 = !DILocation(line: 1114, column: 1, scope: !3448, atomGroup: 4, atomRank: 1)
!3465 = distinct !DISubprogram(name: "BtlMenu_GetPicked", scope: !3, file: !3, line: 1117, type: !2002, scopeLine: 1117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3466, keyInstructions: true)
!3466 = !{!3467, !3468, !3469}
!3467 = !DILocalVariable(name: "menu", arg: 1, scope: !3465, file: !3, line: 1117, type: !716)
!3468 = !DILocalVariable(name: "id", arg: 2, scope: !3465, file: !3, line: 1117, type: !10)
!3469 = !DILocalVariable(name: "item", scope: !3465, file: !3, line: 1118, type: !61)
!3470 = !DILocation(line: 0, scope: !3465)
!3471 = !DILocation(line: 1118, column: 41, scope: !3465, atomGroup: 1, atomRank: 3)
!3472 = !DILocation(line: 1118, column: 41, scope: !3465, atomGroup: 1, atomRank: 2)
!3473 = !DILocation(line: 1120, column: 14, scope: !3474, atomGroup: 2, atomRank: 2)
!3474 = distinct !DILexicalBlock(scope: !3465, file: !3, line: 1120, column: 9)
!3475 = !DILocation(line: 1120, column: 14, scope: !3474, atomGroup: 2, atomRank: 1)
!3476 = !DILocation(line: 1121, column: 22, scope: !3477)
!3477 = distinct !DILexicalBlock(scope: !3474, file: !3, line: 1120, column: 20)
!3478 = !DILocation(line: 1121, column: 22, scope: !3477, atomGroup: 3, atomRank: 2)
!3479 = !DILocation(line: 1121, column: 9, scope: !3477, atomGroup: 3, atomRank: 1)
!3480 = !DILocation(line: 1124, column: 1, scope: !3465, atomGroup: 5, atomRank: 1)
!3481 = distinct !DISubprogram(name: "BtlMenu_SetPicked", scope: !3, file: !3, line: 1127, type: !2529, scopeLine: 1127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3482, keyInstructions: true)
!3482 = !{!3483, !3484, !3485, !3486}
!3483 = !DILocalVariable(name: "menu", arg: 1, scope: !3481, file: !3, line: 1127, type: !716)
!3484 = !DILocalVariable(name: "id", arg: 2, scope: !3481, file: !3, line: 1127, type: !10)
!3485 = !DILocalVariable(name: "picked", arg: 3, scope: !3481, file: !3, line: 1127, type: !10)
!3486 = !DILocalVariable(name: "item", scope: !3481, file: !3, line: 1128, type: !61)
!3487 = !DILocation(line: 0, scope: !3481)
!3488 = !DILocation(line: 1128, column: 41, scope: !3481, atomGroup: 1, atomRank: 3)
!3489 = !DILocation(line: 1128, column: 41, scope: !3481, atomGroup: 1, atomRank: 2)
!3490 = !DILocation(line: 1130, column: 14, scope: !3491, atomGroup: 2, atomRank: 2)
!3491 = distinct !DILexicalBlock(scope: !3481, file: !3, line: 1130, column: 9)
!3492 = !DILocation(line: 1130, column: 14, scope: !3491, atomGroup: 2, atomRank: 1)
!3493 = !DILocation(line: 1131, column: 15, scope: !3494)
!3494 = distinct !DILexicalBlock(scope: !3491, file: !3, line: 1130, column: 20)
!3495 = !DILocation(line: 1131, column: 22, scope: !3494, atomGroup: 3, atomRank: 1)
!3496 = !DILocation(line: 1132, column: 5, scope: !3494)
!3497 = !DILocation(line: 1133, column: 1, scope: !3481, atomGroup: 4, atomRank: 1)
!3498 = distinct !DISubprogram(name: "BtlMenu_SetDisabled", scope: !3, file: !3, line: 1136, type: !2529, scopeLine: 1136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3499, keyInstructions: true)
!3499 = !{!3500, !3501, !3502, !3503}
!3500 = !DILocalVariable(name: "menu", arg: 1, scope: !3498, file: !3, line: 1136, type: !716)
!3501 = !DILocalVariable(name: "id", arg: 2, scope: !3498, file: !3, line: 1136, type: !10)
!3502 = !DILocalVariable(name: "disabled", arg: 3, scope: !3498, file: !3, line: 1136, type: !10)
!3503 = !DILocalVariable(name: "item", scope: !3498, file: !3, line: 1137, type: !61)
!3504 = !DILocation(line: 0, scope: !3498)
!3505 = !DILocation(line: 1137, column: 41, scope: !3498, atomGroup: 1, atomRank: 3)
!3506 = !DILocation(line: 1137, column: 41, scope: !3498, atomGroup: 1, atomRank: 2)
!3507 = !DILocation(line: 1139, column: 14, scope: !3508, atomGroup: 2, atomRank: 2)
!3508 = distinct !DILexicalBlock(scope: !3498, file: !3, line: 1139, column: 9)
!3509 = !DILocation(line: 1139, column: 14, scope: !3508, atomGroup: 2, atomRank: 1)
!3510 = !DILocation(line: 1140, column: 15, scope: !3511)
!3511 = distinct !DILexicalBlock(scope: !3508, file: !3, line: 1139, column: 20)
!3512 = !DILocation(line: 1140, column: 24, scope: !3511, atomGroup: 3, atomRank: 1)
!3513 = !DILocation(line: 1141, column: 5, scope: !3511)
!3514 = !DILocation(line: 1142, column: 1, scope: !3498, atomGroup: 4, atomRank: 1)
!3515 = distinct !DISubprogram(name: "BtlMenu_Reset", scope: !3, file: !3, line: 1145, type: !2595, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3516, keyInstructions: true)
!3516 = !{!3517, !3518}
!3517 = !DILocalVariable(name: "menu", arg: 1, scope: !3515, file: !3, line: 1145, type: !716)
!3518 = !DILocalVariable(name: "i", scope: !3515, file: !3, line: 1146, type: !10)
!3519 = !DILocation(line: 0, scope: !3515)
!3520 = !DILocation(line: 1148, column: 14, scope: !3521, atomGroup: 1, atomRank: 2)
!3521 = distinct !DILexicalBlock(scope: !3515, file: !3, line: 1148, column: 9)
!3522 = !DILocation(line: 1148, column: 14, scope: !3521, atomGroup: 1, atomRank: 1)
!3523 = !DILocation(line: 1149, column: 15, scope: !3524)
!3524 = distinct !DILexicalBlock(scope: !3521, file: !3, line: 1148, column: 20)
!3525 = !DILocation(line: 1149, column: 20, scope: !3524, atomGroup: 2, atomRank: 1)
!3526 = !DILocation(line: 1150, column: 15, scope: !3524)
!3527 = !DILocation(line: 1150, column: 22, scope: !3524, atomGroup: 3, atomRank: 1)
!3528 = !DILocation(line: 1151, column: 15, scope: !3524)
!3529 = !DILocation(line: 1151, column: 21, scope: !3524, atomGroup: 4, atomRank: 1)
!3530 = !DILocation(line: 1152, column: 31, scope: !3531)
!3531 = distinct !DILexicalBlock(scope: !3524, file: !3, line: 1152, column: 9)
!3532 = !DILocation(line: 1152, column: 23, scope: !3531, atomGroup: 341, atomRank: 1)
!3533 = !DILocation(line: 1152, column: 9, scope: !3524, atomGroup: 342, atomRank: 1)
!3534 = !DILocation(line: 1153, column: 19, scope: !3535)
!3535 = distinct !DILexicalBlock(scope: !3531, file: !3, line: 1152, column: 43)
!3536 = !DILocation(line: 1152, column: 9, scope: !3524)
!3537 = !DILocation(line: 1153, column: 13, scope: !3535)
!3538 = !DILocation(line: 1153, column: 28, scope: !3535)
!3539 = !DILocation(line: 1153, column: 35, scope: !3535, atomGroup: 8, atomRank: 1)
!3540 = !DILocation(line: 1154, column: 19, scope: !3535)
!3541 = !DILocation(line: 1154, column: 13, scope: !3535)
!3542 = !DILocation(line: 1154, column: 28, scope: !3535)
!3543 = !DILocation(line: 1154, column: 34, scope: !3535, atomGroup: 9, atomRank: 1)
!3544 = !DILocation(line: 1155, column: 19, scope: !3535)
!3545 = !DILocation(line: 1155, column: 13, scope: !3535)
!3546 = !DILocation(line: 1155, column: 28, scope: !3535)
!3547 = !DILocation(line: 1155, column: 35, scope: !3535, atomGroup: 10, atomRank: 1)
!3548 = !DILocation(line: 1156, column: 23, scope: !3549)
!3549 = distinct !DILexicalBlock(scope: !3535, file: !3, line: 1156, column: 17)
!3550 = !DILocation(line: 1156, column: 17, scope: !3549)
!3551 = !DILocation(line: 1156, column: 32, scope: !3549)
!3552 = !DILocation(line: 1156, column: 36, scope: !3549, atomGroup: 11, atomRank: 2)
!3553 = !DILocation(line: 1156, column: 36, scope: !3549, atomGroup: 11, atomRank: 1)
!3554 = !DILocation(line: 1157, column: 31, scope: !3555)
!3555 = distinct !DILexicalBlock(scope: !3549, file: !3, line: 1156, column: 42)
!3556 = !DILocation(line: 1157, column: 17, scope: !3555)
!3557 = !DILocation(line: 1158, column: 13, scope: !3555)
!3558 = !DILocation(line: 1152, column: 39, scope: !3531, atomGroup: 12, atomRank: 2)
!3559 = !DILocation(line: 1152, column: 23, scope: !3531, atomGroup: 6, atomRank: 1)
!3560 = !DILocation(line: 1152, column: 9, scope: !3524, atomGroup: 7, atomRank: 1)
!3561 = distinct !{!3561, !3536, !3562}
!3562 = !DILocation(line: 1159, column: 9, scope: !3524)
!3563 = !DILocation(line: 1160, column: 9, scope: !3524)
!3564 = !DILocation(line: 1160, column: 19, scope: !3524)
!3565 = !DILocation(line: 1160, column: 26, scope: !3524, atomGroup: 14, atomRank: 1)
!3566 = !DILocation(line: 1161, column: 5, scope: !3524)
!3567 = !DILocation(line: 1162, column: 1, scope: !3515, atomGroup: 15, atomRank: 1)
!3568 = distinct !DISubprogram(name: "BtlMenu_FindResult", scope: !3, file: !3, line: 1166, type: !3569, scopeLine: 1166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3571, keyInstructions: true)
!3569 = !DISubroutineType(types: !3570)
!3570 = !{!853, !716, !716}
!3571 = !{!3572, !3573, !3574, !3575}
!3572 = !DILocalVariable(name: "top", arg: 1, scope: !3568, file: !3, line: 1166, type: !716)
!3573 = !DILocalVariable(name: "menu", arg: 2, scope: !3568, file: !3, line: 1166, type: !716)
!3574 = !DILocalVariable(name: "found", scope: !3568, file: !3, line: 1167, type: !61)
!3575 = !DILocalVariable(name: "i", scope: !3568, file: !3, line: 1168, type: !10)
!3576 = !DILocation(line: 0, scope: !3568)
!3577 = !DILocation(line: 1170, column: 19, scope: !3578, atomGroup: 343, atomRank: 1)
!3578 = distinct !DILexicalBlock(scope: !3568, file: !3, line: 1170, column: 5)
!3579 = !DILocation(line: 1170, column: 5, scope: !3568, atomGroup: 344, atomRank: 1)
!3580 = !DILocation(line: 1171, column: 13, scope: !3581)
!3581 = distinct !DILexicalBlock(scope: !3582, file: !3, line: 1171, column: 13)
!3582 = distinct !DILexicalBlock(scope: !3578, file: !3, line: 1170, column: 39)
!3583 = !DILocation(line: 1171, column: 28, scope: !3581)
!3584 = !DILocation(line: 1171, column: 33, scope: !3581, atomGroup: 5, atomRank: 2)
!3585 = !DILocation(line: 1171, column: 57, scope: !3581, atomGroup: 5, atomRank: 1)
!3586 = !DILocation(line: 1171, column: 75, scope: !3581)
!3587 = !DILocation(line: 1171, column: 60, scope: !3581, atomGroup: 6, atomRank: 2)
!3588 = !DILocation(line: 1171, column: 57, scope: !3581, atomGroup: 6, atomRank: 1)
!3589 = !DILocation(line: 1172, column: 21, scope: !3590, atomGroup: 7, atomRank: 2)
!3590 = distinct !DILexicalBlock(scope: !3591, file: !3, line: 1172, column: 17)
!3591 = distinct !DILexicalBlock(scope: !3581, file: !3, line: 1171, column: 83)
!3592 = !DILocation(line: 1172, column: 21, scope: !3590, atomGroup: 7, atomRank: 1)
!3593 = !DILocation(line: 1175, column: 31, scope: !3594)
!3594 = distinct !DILexicalBlock(scope: !3590, file: !3, line: 1174, column: 20)
!3595 = !DILocation(line: 1175, column: 42, scope: !3594)
!3596 = !DILocation(line: 1175, column: 26, scope: !3594, atomGroup: 9, atomRank: 2)
!3597 = !DILocation(line: 1179, column: 28, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3582, file: !3, line: 1179, column: 13)
!3599 = !DILocation(line: 1179, column: 32, scope: !3598, atomGroup: 11, atomRank: 2)
!3600 = !DILocation(line: 1179, column: 32, scope: !3598, atomGroup: 11, atomRank: 1)
!3601 = !DILocation(line: 1180, column: 21, scope: !3602, atomGroup: 12, atomRank: 2)
!3602 = distinct !DILexicalBlock(scope: !3603, file: !3, line: 1180, column: 17)
!3603 = distinct !DILexicalBlock(scope: !3598, file: !3, line: 1179, column: 38)
!3604 = !DILocation(line: 1180, column: 21, scope: !3602, atomGroup: 12, atomRank: 1)
!3605 = !DILocation(line: 1183, column: 45, scope: !3603)
!3606 = !DILocation(line: 1183, column: 21, scope: !3603, atomGroup: 14, atomRank: 3)
!3607 = !DILocation(line: 1183, column: 21, scope: !3603, atomGroup: 14, atomRank: 2)
!3608 = !DILocation(line: 1184, column: 23, scope: !3609, atomGroup: 15, atomRank: 2)
!3609 = distinct !DILexicalBlock(scope: !3603, file: !3, line: 1184, column: 17)
!3610 = !DILocation(line: 1184, column: 23, scope: !3609, atomGroup: 15, atomRank: 1)
!3611 = !DILocation(line: 1170, column: 35, scope: !3578, atomGroup: 17, atomRank: 2)
!3612 = !DILocation(line: 1170, column: 19, scope: !3578, atomGroup: 3, atomRank: 1)
!3613 = !DILocation(line: 1170, column: 5, scope: !3568, atomGroup: 4, atomRank: 1)
!3614 = distinct !{!3614, !3615, !3616}
!3615 = !DILocation(line: 1170, column: 5, scope: !3568)
!3616 = !DILocation(line: 1188, column: 5, scope: !3568)
!3617 = !DILocation(line: 1189, column: 12, scope: !3568, atomGroup: 20, atomRank: 2)
!3618 = !DILocation(line: 1189, column: 5, scope: !3568, atomGroup: 20, atomRank: 1)
!3619 = distinct !DISubprogram(name: "BtlMenu_IsSubOpen", scope: !3, file: !3, line: 1193, type: !2002, scopeLine: 1193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3620, keyInstructions: true)
!3620 = !{!3621, !3622, !3623, !3624}
!3621 = !DILocalVariable(name: "menu", arg: 1, scope: !3619, file: !3, line: 1193, type: !716)
!3622 = !DILocalVariable(name: "id", arg: 2, scope: !3619, file: !3, line: 1193, type: !10)
!3623 = !DILocalVariable(name: "item", scope: !3619, file: !3, line: 1194, type: !61)
!3624 = !DILocalVariable(name: "owner", scope: !3619, file: !3, line: 1195, type: !56)
!3625 = !DILocation(line: 0, scope: !3619)
!3626 = !DILocation(line: 1194, column: 41, scope: !3619, atomGroup: 1, atomRank: 3)
!3627 = !DILocation(line: 1194, column: 41, scope: !3619, atomGroup: 1, atomRank: 2)
!3628 = !DILocation(line: 1197, column: 14, scope: !3629, atomGroup: 2, atomRank: 2)
!3629 = distinct !DILexicalBlock(scope: !3619, file: !3, line: 1197, column: 9)
!3630 = !DILocation(line: 1197, column: 14, scope: !3629, atomGroup: 2, atomRank: 1)
!3631 = !DILocation(line: 1200, column: 15, scope: !3632)
!3632 = distinct !DILexicalBlock(scope: !3619, file: !3, line: 1200, column: 9)
!3633 = !DILocation(line: 1200, column: 19, scope: !3632, atomGroup: 4, atomRank: 2)
!3634 = !DILocation(line: 1200, column: 19, scope: !3632, atomGroup: 4, atomRank: 1)
!3635 = !DILocation(line: 1203, column: 13, scope: !3619, atomGroup: 6, atomRank: 3)
!3636 = !DILocation(line: 1203, column: 13, scope: !3619, atomGroup: 6, atomRank: 2)
!3637 = !DILocation(line: 1204, column: 15, scope: !3638, atomGroup: 7, atomRank: 2)
!3638 = distinct !DILexicalBlock(scope: !3619, file: !3, line: 1204, column: 9)
!3639 = !DILocation(line: 1204, column: 15, scope: !3638, atomGroup: 7, atomRank: 1)
!3640 = !DILocation(line: 1207, column: 19, scope: !3619)
!3641 = !DILocation(line: 1207, column: 32, scope: !3619)
!3642 = !DILocation(line: 1207, column: 12, scope: !3619)
!3643 = !DILocation(line: 1207, column: 38, scope: !3619)
!3644 = !DILocation(line: 1207, column: 41, scope: !3619, atomGroup: 9, atomRank: 3)
!3645 = !DILocation(line: 1207, column: 41, scope: !3619, atomGroup: 9, atomRank: 2)
!3646 = !DILocation(line: 1207, column: 5, scope: !3619, atomGroup: 9, atomRank: 1)
!3647 = !DILocation(line: 1208, column: 1, scope: !3619, atomGroup: 10, atomRank: 1)
!3648 = distinct !DISubprogram(name: "BtlMenu_SetScript", scope: !3, file: !3, line: 1211, type: !2523, scopeLine: 1211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3649, keyInstructions: true)
!3649 = !{!3650}
!3650 = !DILocalVariable(name: "text", arg: 1, scope: !3648, file: !3, line: 1211, type: !6)
!3651 = !DILocation(line: 0, scope: !3648)
!3652 = !DILocation(line: 1213, column: 9, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3648, file: !3, line: 1213, column: 9)
!3654 = !DILocation(line: 1213, column: 19, scope: !3653)
!3655 = !DILocation(line: 1213, column: 27, scope: !3653)
!3656 = !DILocation(line: 1213, column: 24, scope: !3653, atomGroup: 1, atomRank: 2)
!3657 = !DILocation(line: 1213, column: 32, scope: !3653, atomGroup: 1, atomRank: 1)
!3658 = !DILocation(line: 1214, column: 26, scope: !3659)
!3659 = distinct !DILexicalBlock(scope: !3653, file: !3, line: 1213, column: 46)
!3660 = !DILocation(line: 1214, column: 16, scope: !3659)
!3661 = !DILocation(line: 1214, column: 9, scope: !3659)
!3662 = !DILocation(line: 1217, column: 5, scope: !3648)
!3663 = !DILocation(line: 1215, column: 5, scope: !3659)
!3664 = !DILocation(line: 1217, column: 15, scope: !3648)
!3665 = !DILocation(line: 1217, column: 20, scope: !3648, atomGroup: 3, atomRank: 1)
!3666 = !DILocation(line: 1218, column: 1, scope: !3648, atomGroup: 4, atomRank: 1)
!3667 = distinct !DISubprogram(name: "BtlMenu_SetScript2", scope: !3, file: !3, line: 1221, type: !2523, scopeLine: 1221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3668, keyInstructions: true)
!3668 = !{!3669}
!3669 = !DILocalVariable(name: "text", arg: 1, scope: !3667, file: !3, line: 1221, type: !6)
!3670 = !DILocation(line: 0, scope: !3667)
!3671 = !DILocation(line: 1222, column: 23, scope: !3667, atomGroup: 1, atomRank: 2)
!3672 = !DILocation(line: 1222, column: 5, scope: !3667)
!3673 = !DILocation(line: 1222, column: 15, scope: !3667)
!3674 = !DILocation(line: 1222, column: 21, scope: !3667, atomGroup: 1, atomRank: 1)
!3675 = !DILocation(line: 1223, column: 1, scope: !3667, atomGroup: 2, atomRank: 1)
!3676 = !DILocation(line: 1227, column: 12, scope: !2292)
!3677 = !DILocation(line: 1227, column: 22, scope: !2292)
!3678 = !DILocation(line: 1227, column: 22, scope: !2292, atomGroup: 1, atomRank: 3)
!3679 = !DILocation(line: 1227, column: 12, scope: !2292, atomGroup: 1, atomRank: 2)
!3680 = !DILocation(line: 1227, column: 5, scope: !2292, atomGroup: 1, atomRank: 1)
!3681 = distinct !DISubprogram(name: "BtlMenu_GetScript2", scope: !3, file: !3, line: 1231, type: !2293, scopeLine: 1231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!3682 = !DILocation(line: 1232, column: 12, scope: !3681)
!3683 = !DILocation(line: 1232, column: 22, scope: !3681)
!3684 = !DILocation(line: 1232, column: 22, scope: !3681, atomGroup: 1, atomRank: 3)
!3685 = !DILocation(line: 1232, column: 12, scope: !3681, atomGroup: 1, atomRank: 2)
!3686 = !DILocation(line: 1232, column: 5, scope: !3681, atomGroup: 1, atomRank: 1)
!3687 = distinct !DISubprogram(name: "BtlMenu_IsActive", scope: !3, file: !3, line: 1236, type: !710, scopeLine: 1236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!3688 = !DILocation(line: 1237, column: 12, scope: !3687)
!3689 = !DILocation(line: 1237, column: 22, scope: !3687)
!3690 = !DILocation(line: 1237, column: 22, scope: !3687, atomGroup: 1, atomRank: 2)
!3691 = !DILocation(line: 1237, column: 5, scope: !3687, atomGroup: 1, atomRank: 1)
!3692 = !DISubprogram(name: "Port_TagTourActive", scope: !3, file: !3, line: 517, type: !2492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3693 = !DISubprogram(name: "Port_TagTourObserving", scope: !3, file: !3, line: 517, type: !2492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3694 = !DISubprogram(name: "PortA11y_Utf8", scope: !3, file: !3, line: 164, type: !3695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3695 = !DISubroutineType(types: !3696)
!3696 = !{!10, !281, !10, !282}
!3697 = !DISubprogram(name: "Port_EsenciaPausePublish", scope: !2000, file: !2000, line: 19, type: !3698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3698 = !DISubroutineType(types: !3699)
!3699 = !{null, !250, !11, !17, !11, !11}
!3700 = !DISubprogram(name: "BtlText_CheckLineMask", scope: !3, file: !3, line: 79, type: !3701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3701 = !DISubroutineType(types: !3702)
!3702 = !{!10, !3703, !10}
!3703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!3704 = !DISubprogram(name: "BtlText_CheckUnlock", scope: !3, file: !3, line: 80, type: !3705, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3705 = !DISubroutineType(types: !3706)
!3706 = !{!10, !3703}
!3707 = distinct !DIAssignID()
!3708 = !DILocation(line: 0, scope: !278)
!3709 = !DILocation(line: 83, column: 5, scope: !278)
!3710 = !DILocation(line: 85, column: 5, scope: !278)
!3711 = !DILocation(line: 85, column: 18, scope: !278, atomGroup: 2, atomRank: 1)
!3712 = !DILocation(line: 85, column: 12, scope: !278)
!3713 = !DILocation(line: 85, column: 5, scope: !278, atomGroup: 5, atomRank: 1)
!3714 = !DILocation(line: 86, column: 19, scope: !294, atomGroup: 6, atomRank: 2)
!3715 = !DILocation(line: 86, column: 19, scope: !294, atomGroup: 6, atomRank: 1)
!3716 = !DILocation(line: 87, column: 51, scope: !293, atomGroup: 7, atomRank: 3)
!3717 = !DILocation(line: 87, column: 46, scope: !293, atomGroup: 7, atomRank: 2)
!3718 = !DILocation(line: 0, scope: !293)
!3719 = !DILocation(line: 88, column: 13, scope: !293)
!3720 = !DILocation(line: 88, column: 20, scope: !293)
!3721 = !DILocation(line: 88, column: 25, scope: !293, atomGroup: 8, atomRank: 1)
!3722 = !DILocation(line: 88, column: 76, scope: !293, atomGroup: 12, atomRank: 2)
!3723 = distinct !{!3723, !3719, !3724}
!3724 = !DILocation(line: 88, column: 76, scope: !293)
!3725 = !DILocation(line: 89, column: 22, scope: !3726, atomGroup: 13, atomRank: 2)
!3726 = distinct !DILexicalBlock(scope: !293, file: !3, line: 89, column: 17)
!3727 = !DILocation(line: 89, column: 22, scope: !3726, atomGroup: 13, atomRank: 1)
!3728 = !DILocation(line: 94, column: 29, scope: !299, atomGroup: 16, atomRank: 1)
!3729 = !DILocation(line: 99, column: 56, scope: !298)
!3730 = !DILocation(line: 99, column: 86, scope: !298)
!3731 = !DILocation(line: 99, column: 49, scope: !298)
!3732 = !DILocation(line: 99, column: 91, scope: !298)
!3733 = !DILocation(line: 99, column: 49, scope: !298, atomGroup: 18, atomRank: 2)
!3734 = !DILocation(line: 0, scope: !298)
!3735 = !DILocation(line: 100, column: 20, scope: !298)
!3736 = !DILocation(line: 100, column: 20, scope: !298, atomGroup: 316, atomRank: 2)
!3737 = !DILocation(line: 100, column: 13, scope: !298, atomGroup: 317, atomRank: 1)
!3738 = !DILocation(line: 100, column: 13, scope: !298)
!3739 = !DILocation(line: 100, column: 27, scope: !298, atomGroup: 20, atomRank: 1)
!3740 = !DILocation(line: 100, column: 67, scope: !298, atomGroup: 23, atomRank: 2)
!3741 = !DILocation(line: 100, column: 57, scope: !298, atomGroup: 22, atomRank: 2)
!3742 = !DILocation(line: 100, column: 43, scope: !298)
!3743 = !DILocation(line: 100, column: 55, scope: !298, atomGroup: 22, atomRank: 1)
!3744 = !DILocation(line: 100, column: 20, scope: !298, atomGroup: 20, atomRank: 2)
!3745 = !DILocation(line: 100, column: 13, scope: !298, atomGroup: 21, atomRank: 1)
!3746 = distinct !{!3746, !3738, !3747}
!3747 = !DILocation(line: 100, column: 67, scope: !298)
!3748 = !DILocation(line: 102, column: 13, scope: !3749)
!3749 = distinct !DILexicalBlock(scope: !299, file: !3, line: 101, column: 16)
!3750 = !DILocation(line: 102, column: 25, scope: !3749, atomGroup: 25, atomRank: 1)
!3751 = !DILocation(line: 0, scope: !299)
!3752 = distinct !{!3752, !3710, !3753}
!3753 = !DILocation(line: 104, column: 5, scope: !278)
!3754 = !DILocation(line: 105, column: 5, scope: !278)
!3755 = !DILocation(line: 105, column: 15, scope: !278, atomGroup: 28, atomRank: 1)
!3756 = !DILocation(line: 106, column: 5, scope: !278)
!3757 = !DILocation(line: 107, column: 1, scope: !278)
!3758 = !DILocation(line: 107, column: 1, scope: !278, atomGroup: 29, atomRank: 1)
!3759 = !DISubprogram(name: "BtlText_NextLine", scope: !16, file: !16, line: 199, type: !3760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3760 = !DISubroutineType(types: !3761)
!3761 = !{!6, !6}
!3762 = !DISubprogram(name: "Port_EsenciaSkillPublish", scope: !2000, file: !2000, line: 21, type: !3763, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3763 = !DISubroutineType(types: !3764)
!3764 = !{null, !3765}
!3765 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3766, size: 64)
!3766 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !2239)
