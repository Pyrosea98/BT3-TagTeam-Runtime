; ModuleID = '/src/src/menu/menu_j_b.c'
source_filename = "/src/src/menu/menu_j_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.TourInfo = type { [4 x i32], [2 x [3 x i32]], [15 x i32] }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }

@gTourMenu = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@gMenuArc4 = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [19 x i8] c"mc_menu_plate_%02d\00", align 1, !dbg !109
@.str.1 = private unnamed_addr constant [21 x i8] c"mc_taikai_plate_%02d\00", align 1, !dbg !116
@.str.2 = private unnamed_addr constant [19 x i8] c"mc_guide_satan_eye\00", align 1, !dbg !121
@.str.3 = private unnamed_addr constant [21 x i8] c"mc_guide_satan_mouth\00", align 1, !dbg !123
@.str.4 = private unnamed_addr constant [9 x i8] c"mc_timer\00", align 1, !dbg !125
@.str.5 = private unnamed_addr constant [17 x i8] c"mc_timer_num%02d\00", align 1, !dbg !130
@.str.6 = private unnamed_addr constant [21 x i8] c"mc_menu_text_zenny%d\00", align 1, !dbg !133
@.str.7 = private unnamed_addr constant [16 x i8] c"menu_text_num%d\00", align 1, !dbg !135
@.str.8 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !140
@.str.9 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !142
@.str.10 = private unnamed_addr constant [13 x i8] c"mc_icon_ship\00", align 1, !dbg !144
@.str.11 = private unnamed_addr constant [19 x i8] c"mc_taikai_text_off\00", align 1, !dbg !149
@.str.12 = private unnamed_addr constant [18 x i8] c"mc_taikai_text_on\00", align 1, !dbg !151
@.str.13 = private unnamed_addr constant [17 x i8] c"mc_taikai_icon_s\00", align 1, !dbg !156
@.str.14 = private unnamed_addr constant [21 x i8] c"mc_taikaititle_plate\00", align 1, !dbg !158
@.str.15 = private unnamed_addr constant [20 x i8] c"mc_taikaititle_text\00", align 1, !dbg !160
@.str.16 = private unnamed_addr constant [19 x i8] c"mc_plate_icon_mark\00", align 1, !dbg !165
@.str.17 = private unnamed_addr constant [15 x i8] c"mc_taikai_icon\00", align 1, !dbg !167
@.str.18 = private unnamed_addr constant [16 x i8] c"mc_yajirusi_u_l\00", align 1, !dbg !170
@.str.19 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_l\00", align 1, !dbg !172
@.str.20 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_r\00", align 1, !dbg !177
@.str.21 = private unnamed_addr constant [23 x i8] c"mc_dragonball_off_%02d\00", align 1, !dbg !179
@.str.22 = private unnamed_addr constant [18 x i8] c"mc_dragonball_off\00", align 1, !dbg !184
@.str.23 = private unnamed_addr constant [17 x i8] c"mc_dragonball_on\00", align 1, !dbg !186
@.str.24 = private unnamed_addr constant [11 x i8] c"mc_suji_01\00", align 1, !dbg !188
@.str.25 = private unnamed_addr constant [20 x i8] c"mc_plate_text_01_%d\00", align 1, !dbg !193
@.str.26 = private unnamed_addr constant [19 x i8] c"mc_menu_text_01_%d\00", align 1, !dbg !195
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.27 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !197
@.str.28 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !199
@.str.29 = private unnamed_addr constant [20 x i8] c"fl_taikaisentaku_in\00", align 1, !dbg !204
@.str.30 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !206
@.str.31 = private unnamed_addr constant [15 x i8] c"fl_menu_cansel\00", align 1, !dbg !211
@.str.32 = private unnamed_addr constant [21 x i8] c"fl_taikai_setumei_in\00", align 1, !dbg !213
@.str.33 = private unnamed_addr constant [24 x i8] c"fl_taikaisentaku_cancel\00", align 1, !dbg !215
@.str.34 = private unnamed_addr constant [14 x i8] c"fl_nanidoi_in\00", align 1, !dbg !220
@.str.35 = private unnamed_addr constant [25 x i8] c"fl_taikai_setumei_cancel\00", align 1, !dbg !222
@.str.36 = private unnamed_addr constant [12 x i8] c"fl_ninzu_in\00", align 1, !dbg !227
@.str.37 = private unnamed_addr constant [18 x i8] c"fl_nanidoi_cancel\00", align 1, !dbg !229
@.str.38 = private unnamed_addr constant [16 x i8] c"fl_ninzu_cancel\00", align 1, !dbg !231
@.str.39 = private unnamed_addr constant [11 x i8] c"fl_menu_in\00", align 1, !dbg !233
@.str.40 = private unnamed_addr constant [20 x i8] c"fl_taikai_syotai_in\00", align 1, !dbg !235
@.str.41 = private unnamed_addr constant [21 x i8] c"fl_taikai_syotai_out\00", align 1, !dbg !237
@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_CheckInvite() local_unnamed_addr #0 !dbg !292 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !297
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2572, !dbg !298
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !299
    #dbg_value(i32 %3, !296, !DIExpression(), !300)
  %4 = add i32 %3, -7, !dbg !301
  %5 = icmp ult i32 %4, 6, !dbg !301
  br i1 %5, label %6, label %11, !dbg !301

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2568, !dbg !303
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !303
  %9 = and i32 %8, 1, !dbg !306
  %10 = icmp eq i32 %9, 0, !dbg !307
  br i1 %10, label %41, label %61, !dbg !308

11:                                               ; preds = %0
  %12 = add i32 %3, -13, !dbg !309
  %13 = icmp ult i32 %12, 6, !dbg !309
  br i1 %13, label %14, label %19, !dbg !309

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2568, !dbg !311
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !311
  %17 = and i32 %16, 2, !dbg !314
  %18 = icmp eq i32 %17, 0, !dbg !315
  br i1 %18, label %41, label %61, !dbg !316

19:                                               ; preds = %11
  %20 = add i32 %3, -19, !dbg !317
  %21 = icmp ult i32 %20, 5, !dbg !317
  br i1 %21, label %22, label %27, !dbg !317

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2568, !dbg !319
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !319
  %25 = and i32 %24, 4, !dbg !322
  %26 = icmp eq i32 %25, 0, !dbg !323
  br i1 %26, label %41, label %61, !dbg !324

27:                                               ; preds = %19
  %28 = icmp ult i32 %3, 5, !dbg !325
  br i1 %28, label %29, label %34, !dbg !325

29:                                               ; preds = %27
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2568, !dbg !327
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !327
  %32 = and i32 %31, 8, !dbg !330
  %33 = icmp eq i32 %32, 0, !dbg !331
  br i1 %33, label %41, label %61, !dbg !332

34:                                               ; preds = %27
  %35 = icmp ult i32 %3, 7, !dbg !333
  br i1 %35, label %36, label %61, !dbg !333

36:                                               ; preds = %34
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2568, !dbg !335
  %38 = load i32, ptr addrspace(271) %37, align 8, !dbg !335
  %39 = and i32 %38, 16, !dbg !338
  %40 = icmp eq i32 %39, 0, !dbg !339
  br i1 %40, label %41, label %61, !dbg !340

41:                                               ; preds = %36, %29, %22, %14, %6
  %42 = phi i32 [ 0, %6 ], [ 2, %22 ], [ 3, %29 ], [ 1, %14 ], [ 4, %36 ]
  %43 = phi i32 [ 1, %6 ], [ 4, %22 ], [ 8, %29 ], [ 2, %14 ], [ 16, %36 ]
  %44 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !341
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 264, !dbg !341
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !341
  %47 = or i32 %46, 16, !dbg !341
  store i32 %47, ptr addrspace(271) %45, align 4, !dbg !341
  %48 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !341
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 304, !dbg !341
  store i32 %42, ptr addrspace(271) %49, align 4, !dbg !341
  %50 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !341
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 2568, !dbg !341
  %52 = load i32, ptr addrspace(271) %51, align 8, !dbg !341
  %53 = and i32 %52, -32, !dbg !341
  store i32 %53, ptr addrspace(271) %51, align 8, !dbg !341
  %54 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !341
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 2568, !dbg !341
  %56 = load i32, ptr addrspace(271) %55, align 8, !dbg !341
  %57 = or i32 %56, %43, !dbg !341
  store i32 %57, ptr addrspace(271) %55, align 8, !dbg !341
  %58 = tail call i32 @Rand_Range(i32 noundef 3) #3, !dbg !341
  %59 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !341
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 2576, !dbg !341
  store i32 %58, ptr addrspace(271) %60, align 8, !dbg !341
  br label %61, !dbg !342

61:                                               ; preds = %41, %14, %29, %36, %34, %22, %6
  ret void, !dbg !342
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !343 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !346 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !352
    #dbg_assign(i1 poison, !351, !DIExpression(), !352, ptr %2, !DIExpression(), !353)
    #dbg_value(i32 %0, !350, !DIExpression(), !353)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !354
    #dbg_assign(ptr addrspace(271) null, !351, !DIExpression(), !355, ptr %2, !DIExpression(), !353)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 328, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !356
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !357
  store ptr addrspace(271) %4, ptr @gTourMenu, align 4, !dbg !358
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 328) #3, !dbg !359
  %6 = load ptr addrspace(271), ptr @gMenuArc4, align 4, !dbg !360
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !361
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !361
  %9 = and i32 %8, -4, !dbg !362
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !363
  %11 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !364
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !365
  %12 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !366
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !367
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !366
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #3, !dbg !368
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !369
  %17 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !370
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !371
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !372
  %19 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !373
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 2568, !dbg !375
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !375
  %22 = and i32 %21, 32, !dbg !376
  %23 = icmp eq i32 %22, 0, !dbg !377
  br i1 %23, label %24, label %26, !dbg !378

24:                                               ; preds = %1
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 2572, !dbg !379
  store i32 7, ptr addrspace(271) %25, align 4, !dbg !381
  br label %26, !dbg !382

26:                                               ; preds = %24, %1
  tail call void @TourMenu_CheckInvite() #5, !dbg !383
  %27 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !384
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !385
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !385
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !386
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !386
  %32 = and i32 %31, -4, !dbg !387
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 %32, !dbg !388
  store ptr addrspace(271) %33, ptr %2, align 4, !dbg !389, !DIAssignID !390
    #dbg_assign(ptr addrspace(271) %33, !351, !DIExpression(), !390, ptr %2, !DIExpression(), !353)
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !391
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %34, ptr noundef %34) #3, !dbg !392
  %35 = load ptr addrspace(271), ptr %2, align 4, !dbg !393
  %36 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !394
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 112, !dbg !395
  store ptr addrspace(271) %35, ptr addrspace(271) %37, align 4, !dbg !396
  %38 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !397
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !398
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !398
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !399
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !399
  %43 = and i32 %42, -4, !dbg !400
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 %43, !dbg !401
  store ptr addrspace(271) %44, ptr %2, align 4, !dbg !402, !DIAssignID !403
    #dbg_assign(ptr addrspace(271) %44, !351, !DIExpression(), !403, ptr %2, !DIExpression(), !353)
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !404
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %45, ptr noundef %45) #3, !dbg !405
  %46 = load ptr addrspace(271), ptr %2, align 4, !dbg !406
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !407
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !407
  %49 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !408
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 128, !dbg !408
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !409
  %51 = load ptr addrspace(271), ptr %2, align 4, !dbg !410
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !411
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !411
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 64, !dbg !412
  %55 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !413
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 116, !dbg !414
  store ptr addrspace(271) %54, ptr addrspace(271) %56, align 4, !dbg !415
  %57 = load ptr addrspace(271), ptr %2, align 4, !dbg !416
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !417
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !417
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 128, !dbg !418
  %61 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !419
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 120, !dbg !419
  store ptr addrspace(271) %60, ptr addrspace(271) %62, align 4, !dbg !420
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !421
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !422
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !422
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 192, !dbg !423
  %67 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !424
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 124, !dbg !424
  store ptr addrspace(271) %66, ptr addrspace(271) %68, align 4, !dbg !425
  %69 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !426
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !427
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !427
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 12, !dbg !428
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !428
  %74 = and i32 %73, -4, !dbg !429
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 %74, !dbg !430
  store ptr addrspace(271) %75, ptr %2, align 4, !dbg !431, !DIAssignID !432
    #dbg_assign(ptr addrspace(271) %75, !351, !DIExpression(), !432, ptr %2, !DIExpression(), !353)
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !433
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %76, ptr noundef %76) #3, !dbg !434
  %77 = load ptr addrspace(271), ptr %2, align 4, !dbg !435
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !436
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !436
  %80 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !437
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 132, !dbg !437
  store ptr addrspace(271) %79, ptr addrspace(271) %81, align 4, !dbg !438
  %82 = load ptr addrspace(271), ptr %2, align 4, !dbg !439
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16, !dbg !440
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !440
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 64, !dbg !441
  %86 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !442
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 140, !dbg !442
  store ptr addrspace(271) %85, ptr addrspace(271) %87, align 4, !dbg !443
  %88 = load ptr addrspace(271), ptr %2, align 4, !dbg !444
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !445
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !445
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 192, !dbg !446
  %92 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !447
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 136, !dbg !447
  store ptr addrspace(271) %91, ptr addrspace(271) %93, align 4, !dbg !448
  %94 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !449
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !450
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !450
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !451
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !451
  %99 = and i32 %98, -4, !dbg !452
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 %99, !dbg !453
  store ptr addrspace(271) %100, ptr %2, align 4, !dbg !454, !DIAssignID !455
    #dbg_assign(ptr addrspace(271) %100, !351, !DIExpression(), !455, ptr %2, !DIExpression(), !353)
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !456
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %101, ptr noundef %101) #3, !dbg !457
  %102 = load ptr addrspace(271), ptr %2, align 4, !dbg !458
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !459
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !459
  %105 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !460
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 144, !dbg !460
  store ptr addrspace(271) %104, ptr addrspace(271) %106, align 4, !dbg !461
  %107 = load ptr addrspace(271), ptr %2, align 4, !dbg !462
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 16, !dbg !463
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !463
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 64, !dbg !464
  %111 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !465
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 156, !dbg !465
  store ptr addrspace(271) %110, ptr addrspace(271) %112, align 4, !dbg !466
  %113 = load ptr addrspace(271), ptr %2, align 4, !dbg !467
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 16, !dbg !468
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !468
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 128, !dbg !469
  %117 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !470
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 152, !dbg !470
  store ptr addrspace(271) %116, ptr addrspace(271) %118, align 4, !dbg !471
  %119 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !472
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 4, !dbg !473
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !473
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 20, !dbg !474
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !474
  %124 = and i32 %123, -4, !dbg !475
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 %124, !dbg !476
  store ptr addrspace(271) %125, ptr %2, align 4, !dbg !477, !DIAssignID !478
    #dbg_assign(ptr addrspace(271) %125, !351, !DIExpression(), !478, ptr %2, !DIExpression(), !353)
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !479
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %126, ptr noundef %126) #3, !dbg !480
  %127 = load ptr addrspace(271), ptr %2, align 4, !dbg !481
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 16, !dbg !482
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !482
  %130 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !483
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 148, !dbg !483
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !484
  %132 = load ptr addrspace(271), ptr %2, align 4, !dbg !485
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !486
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !486
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 64, !dbg !487
  %136 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !488
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 160, !dbg !488
  store ptr addrspace(271) %135, ptr addrspace(271) %137, align 4, !dbg !489
  %138 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !490
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 4, !dbg !491
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !491
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 24, !dbg !492
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !492
  %143 = and i32 %142, -4, !dbg !493
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 %143, !dbg !494
  store ptr addrspace(271) %144, ptr %2, align 4, !dbg !495, !DIAssignID !496
    #dbg_assign(ptr addrspace(271) %144, !351, !DIExpression(), !496, ptr %2, !DIExpression(), !353)
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !497
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %145, ptr noundef %145) #3, !dbg !498
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !499
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !500
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !500
  %149 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !501
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 224, !dbg !501
  store ptr addrspace(271) %148, ptr addrspace(271) %150, align 4, !dbg !502
  %151 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !503
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 4, !dbg !504
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !504
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 28, !dbg !505
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !505
  %156 = and i32 %155, -4, !dbg !506
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 %156, !dbg !507
  store ptr addrspace(271) %157, ptr %2, align 4, !dbg !508, !DIAssignID !509
    #dbg_assign(ptr addrspace(271) %157, !351, !DIExpression(), !509, ptr %2, !DIExpression(), !353)
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !510
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %158, ptr noundef %158) #3, !dbg !511
  %159 = load ptr addrspace(271), ptr %2, align 4, !dbg !512
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !513
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 4, !dbg !513
  %162 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !514
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 216, !dbg !514
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !515
  %164 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !516
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !517
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !517
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 32, !dbg !518
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !518
  %169 = and i32 %168, -4, !dbg !519
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 %169, !dbg !520
  store ptr addrspace(271) %170, ptr %2, align 4, !dbg !521, !DIAssignID !522
    #dbg_assign(ptr addrspace(271) %170, !351, !DIExpression(), !522, ptr %2, !DIExpression(), !353)
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !523
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %171, ptr noundef %171) #3, !dbg !524
  %172 = load ptr addrspace(271), ptr %2, align 4, !dbg !525
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !526
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !526
  %175 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !527
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 204, !dbg !527
  store ptr addrspace(271) %174, ptr addrspace(271) %176, align 4, !dbg !528
  %177 = load ptr addrspace(271), ptr %2, align 4, !dbg !529
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !530
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !530
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 64, !dbg !531
  %181 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !532
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 208, !dbg !532
  store ptr addrspace(271) %180, ptr addrspace(271) %182, align 4, !dbg !533
  %183 = load ptr addrspace(271), ptr %2, align 4, !dbg !534
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 16, !dbg !535
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !535
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 128, !dbg !536
  %187 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !537
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 212, !dbg !537
  store ptr addrspace(271) %186, ptr addrspace(271) %188, align 4, !dbg !538
  %189 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !539
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 4, !dbg !540
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !540
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 36, !dbg !541
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !541
  %194 = and i32 %193, -4, !dbg !542
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 %194, !dbg !543
  store ptr addrspace(271) %195, ptr %2, align 4, !dbg !544, !DIAssignID !545
    #dbg_assign(ptr addrspace(271) %195, !351, !DIExpression(), !545, ptr %2, !DIExpression(), !353)
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !546
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %196, ptr noundef %196) #3, !dbg !547
  %197 = load ptr addrspace(271), ptr %2, align 4, !dbg !548
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 16, !dbg !549
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !549
  %200 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !550
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 188, !dbg !550
  store ptr addrspace(271) %199, ptr addrspace(271) %201, align 4, !dbg !551
  %202 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !552
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !553
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !553
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 40, !dbg !554
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !554
  %207 = and i32 %206, -4, !dbg !555
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 %207, !dbg !556
  store ptr addrspace(271) %208, ptr %2, align 4, !dbg !557, !DIAssignID !558
    #dbg_assign(ptr addrspace(271) %208, !351, !DIExpression(), !558, ptr %2, !DIExpression(), !353)
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !559
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %209, ptr noundef %209) #3, !dbg !560
  %210 = load ptr addrspace(271), ptr %2, align 4, !dbg !561
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 16, !dbg !562
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !562
  %213 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !563
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 184, !dbg !563
  store ptr addrspace(271) %212, ptr addrspace(271) %214, align 4, !dbg !564
  %215 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !565
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 4, !dbg !566
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !566
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 44, !dbg !567
  %219 = load i32, ptr addrspace(271) %218, align 4, !dbg !567
  %220 = and i32 %219, -4, !dbg !568
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 %220, !dbg !569
  store ptr addrspace(271) %221, ptr %2, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(ptr addrspace(271) %221, !351, !DIExpression(), !571, ptr %2, !DIExpression(), !353)
  %222 = addrspacecast ptr addrspace(271) %221 to ptr, !dbg !572
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %222, ptr noundef %222) #3, !dbg !573
  %223 = load ptr addrspace(271), ptr %2, align 4, !dbg !574
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 16, !dbg !575
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !575
  %226 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !576
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 196, !dbg !576
  store ptr addrspace(271) %225, ptr addrspace(271) %227, align 4, !dbg !577
  %228 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !578
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 4, !dbg !579
  %230 = load ptr addrspace(271), ptr addrspace(271) %229, align 4, !dbg !579
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 48, !dbg !580
  %232 = load i32, ptr addrspace(271) %231, align 4, !dbg !580
  %233 = and i32 %232, -4, !dbg !581
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 %233, !dbg !582
  store ptr addrspace(271) %234, ptr %2, align 4, !dbg !583, !DIAssignID !584
    #dbg_assign(ptr addrspace(271) %234, !351, !DIExpression(), !584, ptr %2, !DIExpression(), !353)
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !585
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %235, ptr noundef %235) #3, !dbg !586
  %236 = load ptr addrspace(271), ptr %2, align 4, !dbg !587
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 16, !dbg !588
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !588
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 64, !dbg !589
  %240 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !590
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 164, !dbg !590
  store ptr addrspace(271) %239, ptr addrspace(271) %241, align 4, !dbg !591
  %242 = load ptr addrspace(271), ptr %2, align 4, !dbg !592
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 16, !dbg !593
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !593
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 128, !dbg !594
  %246 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !595
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 180, !dbg !595
  store ptr addrspace(271) %245, ptr addrspace(271) %247, align 4, !dbg !596
  %248 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !597
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 4, !dbg !598
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !598
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 52, !dbg !599
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !599
  %253 = and i32 %252, -4, !dbg !600
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 %253, !dbg !601
  store ptr addrspace(271) %254, ptr %2, align 4, !dbg !602, !DIAssignID !603
    #dbg_assign(ptr addrspace(271) %254, !351, !DIExpression(), !603, ptr %2, !DIExpression(), !353)
  %255 = addrspacecast ptr addrspace(271) %254 to ptr, !dbg !604
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %255, ptr noundef %255) #3, !dbg !605
  %256 = load ptr addrspace(271), ptr %2, align 4, !dbg !606
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 16, !dbg !607
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4, !dbg !607
  %259 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !608
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 200, !dbg !608
  store ptr addrspace(271) %258, ptr addrspace(271) %260, align 4, !dbg !609
  %261 = load ptr addrspace(271), ptr %2, align 4, !dbg !610
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 16, !dbg !611
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !611
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 64, !dbg !612
  %265 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !613
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 228, !dbg !613
  store ptr addrspace(271) %264, ptr addrspace(271) %266, align 4, !dbg !614
  %267 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !615
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 4, !dbg !616
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !616
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 56, !dbg !617
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !617
  %272 = and i32 %271, -4, !dbg !618
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 %272, !dbg !619
  store ptr addrspace(271) %273, ptr %2, align 4, !dbg !620, !DIAssignID !621
    #dbg_assign(ptr addrspace(271) %273, !351, !DIExpression(), !621, ptr %2, !DIExpression(), !353)
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !622
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %274, ptr noundef %274) #3, !dbg !623
  %275 = load ptr addrspace(271), ptr %2, align 4, !dbg !624
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 16, !dbg !625
  %277 = load ptr addrspace(271), ptr addrspace(271) %276, align 4, !dbg !625
  %278 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !626
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 220, !dbg !626
  store ptr addrspace(271) %277, ptr addrspace(271) %279, align 4, !dbg !627
  %280 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !628
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 4, !dbg !629
  %282 = load ptr addrspace(271), ptr addrspace(271) %281, align 4, !dbg !629
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 100, !dbg !630
  %284 = load i32, ptr addrspace(271) %283, align 4, !dbg !630
  %285 = and i32 %284, -4, !dbg !631
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 %285, !dbg !632
  store ptr addrspace(271) %286, ptr %2, align 4, !dbg !633, !DIAssignID !634
    #dbg_assign(ptr addrspace(271) %286, !351, !DIExpression(), !634, ptr %2, !DIExpression(), !353)
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !635
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %287, ptr noundef %287) #3, !dbg !636
  %288 = load ptr addrspace(271), ptr %2, align 4, !dbg !637
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 16, !dbg !638
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !638
  %291 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !639
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 172, !dbg !639
  store ptr addrspace(271) %290, ptr addrspace(271) %292, align 4, !dbg !640
  %293 = load ptr addrspace(271), ptr %2, align 4, !dbg !641
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 16, !dbg !642
  %295 = load ptr addrspace(271), ptr addrspace(271) %294, align 4, !dbg !642
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 64, !dbg !643
  %297 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !644
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 168, !dbg !644
  store ptr addrspace(271) %296, ptr addrspace(271) %298, align 4, !dbg !645
  %299 = load ptr addrspace(271), ptr %2, align 4, !dbg !646
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 16, !dbg !647
  %301 = load ptr addrspace(271), ptr addrspace(271) %300, align 4, !dbg !647
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 128, !dbg !648
  %303 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !649
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 176, !dbg !649
  store ptr addrspace(271) %302, ptr addrspace(271) %304, align 4, !dbg !650
  %305 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !651
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 4, !dbg !652
  %307 = load ptr addrspace(271), ptr addrspace(271) %306, align 4, !dbg !652
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 104, !dbg !653
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !653
  %310 = and i32 %309, -4, !dbg !654
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 %310, !dbg !655
  store ptr addrspace(271) %311, ptr %2, align 4, !dbg !656, !DIAssignID !657
    #dbg_assign(ptr addrspace(271) %311, !351, !DIExpression(), !657, ptr %2, !DIExpression(), !353)
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !658
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %312, ptr noundef %312) #3, !dbg !659
  %313 = load ptr addrspace(271), ptr %2, align 4, !dbg !660
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 16, !dbg !661
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !661
  %316 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !662
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 236, !dbg !662
  store ptr addrspace(271) %315, ptr addrspace(271) %317, align 4, !dbg !663
  %318 = load ptr addrspace(271), ptr %2, align 4, !dbg !664
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 16, !dbg !665
  %320 = load ptr addrspace(271), ptr addrspace(271) %319, align 4, !dbg !665
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 64, !dbg !666
  %322 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !667
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 232, !dbg !667
  store ptr addrspace(271) %321, ptr addrspace(271) %323, align 4, !dbg !668
  %324 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !669
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 24, !dbg !670
  %326 = addrspacecast ptr addrspace(271) %325 to ptr, !dbg !671
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 4, !dbg !672
  %328 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !672
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 60, !dbg !673
  %330 = load i32, ptr addrspace(271) %329, align 4, !dbg !673
  %331 = and i32 %330, -4, !dbg !674
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 %331, !dbg !675
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !676
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 116, !dbg !677
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !678
  call void @Flash_Create(ptr noundef %326, ptr noundef %333, ptr noundef %335) #3, !dbg !679
  %336 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !680
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 24, !dbg !681
  %338 = addrspacecast ptr addrspace(271) %337 to ptr, !dbg !682
  call void @Flash_Play(ptr noundef %338, i32 noundef 1) #3, !dbg !683
  %339 = call ptr @Heap_Alloc(i32 noundef 61440, i32 noundef 64, i32 noundef 0, i32 noundef 2) #3, !dbg !684
  %340 = addrspacecast ptr %339 to ptr addrspace(271), !dbg !685
  %341 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !686
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 8, !dbg !687
  store ptr addrspace(271) %340, ptr addrspace(271) %342, align 4, !dbg !688
  %343 = call ptr @Heap_Alloc(i32 noundef 266240, i32 noundef 32, i32 noundef 0, i32 noundef 2) #3, !dbg !689
  %344 = addrspacecast ptr %343 to ptr addrspace(271), !dbg !690
  %345 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !691
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 12, !dbg !692
  store ptr addrspace(271) %344, ptr addrspace(271) %346, align 4, !dbg !693
  %347 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !694
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 264, !dbg !696
  %349 = load i32, ptr addrspace(271) %348, align 4, !dbg !696
  %350 = and i32 %349, 16, !dbg !697
  %351 = icmp eq i32 %350, 0, !dbg !698
  br i1 %351, label %366, label %352, !dbg !699

352:                                              ; preds = %26
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 304, !dbg !700
  %354 = load i32, ptr addrspace(271) %353, align 4, !dbg !700
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 8, !dbg !701
  %356 = load ptr addrspace(271), ptr addrspace(271) %355, align 4, !dbg !701
  %357 = addrspacecast ptr addrspace(271) %356 to ptr, !dbg !702
  %358 = call i32 @Port_TournamentInvitationLoad(i32 noundef %354, ptr noundef %357) #3, !dbg !703
  %359 = icmp eq i32 %358, 0, !dbg !704
  %360 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !705
  br i1 %359, label %361, label %366, !dbg !707

361:                                              ; preds = %352
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %360, i32 264, !dbg !708
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !710
  %364 = and i32 %363, -17, !dbg !711
  store i32 %364, ptr addrspace(271) %362, align 4, !dbg !712
  %365 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !705
  br label %366, !dbg !713

366:                                              ; preds = %361, %352, %26
  %367 = phi ptr addrspace(271) [ %365, %361 ], [ %360, %352 ], [ %347, %26 ], !dbg !705
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 264, !dbg !714
  %369 = load i32, ptr addrspace(271) %368, align 4, !dbg !714
  %370 = and i32 %369, 16, !dbg !715
  %371 = icmp eq i32 %370, 0, !dbg !716
  br i1 %371, label %434, label %372, !dbg !717

372:                                              ; preds = %366
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 8, !dbg !718
  %374 = load ptr addrspace(271), ptr addrspace(271) %373, align 4, !dbg !718
  %375 = addrspacecast ptr addrspace(271) %374 to ptr, !dbg !720
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 12, !dbg !721
  %377 = load ptr addrspace(271), ptr addrspace(271) %376, align 4, !dbg !721
  %378 = addrspacecast ptr addrspace(271) %377 to ptr, !dbg !722
  %379 = call ptr @Sprite_Unpack(ptr noundef %375, ptr noundef %378, ptr noundef null) #3, !dbg !723
  %380 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !724
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 12, !dbg !725
  %382 = load ptr addrspace(271), ptr addrspace(271) %381, align 4, !dbg !726
  store ptr addrspace(271) %382, ptr %2, align 4, !dbg !727, !DIAssignID !728
    #dbg_assign(ptr addrspace(271) %382, !351, !DIExpression(), !728, ptr %2, !DIExpression(), !353)
  %383 = addrspacecast ptr addrspace(271) %382 to ptr, !dbg !729
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %383, ptr noundef %383) #3, !dbg !730
  %384 = load ptr addrspace(271), ptr %2, align 4, !dbg !731
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 16, !dbg !732
  %386 = load ptr addrspace(271), ptr addrspace(271) %385, align 4, !dbg !732
  %387 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !733
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 256, !dbg !733
  store ptr addrspace(271) %386, ptr addrspace(271) %388, align 4, !dbg !734
  %389 = load ptr addrspace(271), ptr %2, align 4, !dbg !735
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 16, !dbg !736
  %391 = load ptr addrspace(271), ptr addrspace(271) %390, align 4, !dbg !736
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 64, !dbg !737
  %393 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !738
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 252, !dbg !738
  store ptr addrspace(271) %392, ptr addrspace(271) %394, align 4, !dbg !739
  %395 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !740
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %395, i32 4, !dbg !741
  %397 = load ptr addrspace(271), ptr addrspace(271) %396, align 4, !dbg !741
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 64, !dbg !742
  %399 = load i32, ptr addrspace(271) %398, align 4, !dbg !742
  %400 = and i32 %399, -4, !dbg !743
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 %400, !dbg !744
  store ptr addrspace(271) %401, ptr %2, align 4, !dbg !745, !DIAssignID !746
    #dbg_assign(ptr addrspace(271) %401, !351, !DIExpression(), !746, ptr %2, !DIExpression(), !353)
  %402 = addrspacecast ptr addrspace(271) %401 to ptr, !dbg !747
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %402, ptr noundef %402) #3, !dbg !748
  %403 = load ptr addrspace(271), ptr %2, align 4, !dbg !749
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 16, !dbg !750
  %405 = load ptr addrspace(271), ptr addrspace(271) %404, align 4, !dbg !750
  %406 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !751
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 248, !dbg !751
  store ptr addrspace(271) %405, ptr addrspace(271) %407, align 4, !dbg !752
  %408 = load ptr addrspace(271), ptr %2, align 4, !dbg !753
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 16, !dbg !754
  %410 = load ptr addrspace(271), ptr addrspace(271) %409, align 4, !dbg !754
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 64, !dbg !755
  %412 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !756
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 260, !dbg !756
  store ptr addrspace(271) %411, ptr addrspace(271) %413, align 4, !dbg !757
  %414 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !758
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 4, !dbg !759
  %416 = load ptr addrspace(271), ptr addrspace(271) %415, align 4, !dbg !759
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 68, !dbg !760
  %418 = load i32, ptr addrspace(271) %417, align 4, !dbg !760
  %419 = and i32 %418, -4, !dbg !761
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 %419, !dbg !762
  store ptr addrspace(271) %420, ptr %2, align 4, !dbg !763, !DIAssignID !764
    #dbg_assign(ptr addrspace(271) %420, !351, !DIExpression(), !764, ptr %2, !DIExpression(), !353)
  %421 = addrspacecast ptr addrspace(271) %420 to ptr, !dbg !765
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %421, ptr noundef %421) #3, !dbg !766
  %422 = load ptr addrspace(271), ptr %2, align 4, !dbg !767
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 16, !dbg !768
  %424 = load ptr addrspace(271), ptr addrspace(271) %423, align 4, !dbg !768
  %425 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !769
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 244, !dbg !769
  store ptr addrspace(271) %424, ptr addrspace(271) %426, align 4, !dbg !770
  %427 = load ptr addrspace(271), ptr %2, align 4, !dbg !771
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %427, i32 16, !dbg !772
  %429 = load ptr addrspace(271), ptr addrspace(271) %428, align 4, !dbg !772
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 64, !dbg !773
  %431 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !774
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 240, !dbg !775
  store ptr addrspace(271) %430, ptr addrspace(271) %432, align 4, !dbg !776
  %433 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !777
  br label %434, !dbg !778

434:                                              ; preds = %372, %366
  %435 = phi ptr addrspace(271) [ %433, %372 ], [ %367, %366 ], !dbg !777
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 68, !dbg !777
  %437 = addrspacecast ptr addrspace(271) %436 to ptr, !dbg !779
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 4, !dbg !780
  %439 = load ptr addrspace(271), ptr addrspace(271) %438, align 4, !dbg !780
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 72, !dbg !781
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !781
  %442 = and i32 %441, -4, !dbg !782
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 %442, !dbg !783
  %444 = addrspacecast ptr addrspace(271) %443 to ptr, !dbg !784
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 240, !dbg !785
  %446 = addrspacecast ptr addrspace(271) %445 to ptr, !dbg !786
  call void @Flash_Create(ptr noundef %437, ptr noundef %444, ptr noundef %446) #3, !dbg !787
  %447 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !788
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 4, !dbg !789
  %449 = load ptr addrspace(271), ptr addrspace(271) %448, align 4, !dbg !789
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 88, !dbg !790
  %451 = load i32, ptr addrspace(271) %450, align 4, !dbg !790
  %452 = and i32 %451, -4, !dbg !791
  %453 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 %452, !dbg !792
  store ptr addrspace(271) %453, ptr %2, align 4, !dbg !793, !DIAssignID !794
    #dbg_assign(ptr addrspace(271) %453, !351, !DIExpression(), !794, ptr %2, !DIExpression(), !353)
  %454 = addrspacecast ptr addrspace(271) %453 to ptr, !dbg !795
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %454, ptr noundef %454) #3, !dbg !796
  %455 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !797
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 4, !dbg !798
  %457 = load ptr addrspace(271), ptr addrspace(271) %456, align 4, !dbg !798
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 84, !dbg !799
  %459 = load i32, ptr addrspace(271) %458, align 4, !dbg !799
  %460 = and i32 %459, -4, !dbg !800
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 %460, !dbg !801
  %462 = addrspacecast ptr addrspace(271) %461 to ptr, !dbg !802
  %463 = load ptr addrspace(271), ptr %2, align 4, !dbg !803
  %464 = addrspacecast ptr addrspace(271) %463 to ptr, !dbg !803
  call void @IconWin_Init(ptr noundef %462, ptr noundef %464) #3, !dbg !804
  call void @IconWin_Open() #3, !dbg !805
  %465 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !806
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 4, !dbg !807
  %467 = load ptr addrspace(271), ptr addrspace(271) %466, align 4, !dbg !807
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %467, i32 76, !dbg !808
  %469 = load i32, ptr addrspace(271) %468, align 4, !dbg !808
  %470 = and i32 %469, -4, !dbg !809
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %467, i32 %470, !dbg !810
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 16, !dbg !811
  store ptr addrspace(271) %471, ptr addrspace(271) %472, align 4, !dbg !812
  %473 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !813
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 4, !dbg !814
  %475 = load ptr addrspace(271), ptr addrspace(271) %474, align 4, !dbg !814
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 92, !dbg !815
  %477 = load i32, ptr addrspace(271) %476, align 4, !dbg !815
  %478 = and i32 %477, -4, !dbg !816
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 %478, !dbg !817
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 20, !dbg !818
  store ptr addrspace(271) %479, ptr addrspace(271) %480, align 4, !dbg !819
  %481 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !820
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %481, i32 4, !dbg !821
  %483 = load ptr addrspace(271), ptr addrspace(271) %482, align 4, !dbg !821
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %483, i32 80, !dbg !822
  %485 = load i32, ptr addrspace(271) %484, align 4, !dbg !822
  %486 = and i32 %485, -4, !dbg !823
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %483, i32 %486, !dbg !824
  %488 = addrspacecast ptr addrspace(271) %487 to ptr, !dbg !825
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %481, i32 16, !dbg !826
  %490 = load ptr addrspace(271), ptr addrspace(271) %489, align 4, !dbg !826
  %491 = addrspacecast ptr addrspace(271) %490 to ptr, !dbg !827
  call void @MsgWin_Init(ptr noundef %488, ptr noundef %491, i32 noundef 0, i32 noundef 0) #3, !dbg !828
  call void @MsgWin_Open() #3, !dbg !829
  %492 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !830
  %493 = getelementptr inbounds nuw i8, ptr addrspace(271) %492, i32 4, !dbg !831
  %494 = load ptr addrspace(271), ptr addrspace(271) %493, align 4, !dbg !831
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %494, i32 108, !dbg !832
  %496 = load i32, ptr addrspace(271) %495, align 4, !dbg !832
  %497 = and i32 %496, -4, !dbg !833
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %494, i32 %497, !dbg !834
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %492, i32 324, !dbg !835
  store ptr addrspace(271) %498, ptr addrspace(271) %499, align 4, !dbg !836
  %500 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !837
  %501 = getelementptr inbounds nuw i8, ptr addrspace(271) %500, i32 312, !dbg !838
  store i32 -1, ptr addrspace(271) %501, align 4, !dbg !839
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68575) #3, !dbg !840
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !841
  ret void, !dbg !842
}

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !854 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !857 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !861 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !864 dso_local i32 @Port_TournamentInvitationLoad(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !867 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !874 dso_local void @MsgWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !875 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_Term() local_unnamed_addr #0 !dbg !878 {
  tail call void @Port_TournamentFrame(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #3, !dbg !881
  tail call void @MsgWin_Term() #3, !dbg !882
  tail call void @IconWin_Term() #3, !dbg !883
    #dbg_value(i32 0, !880, !DIExpression(), !884)
    #dbg_value(i32 0, !880, !DIExpression(), !884)
  %1 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !885
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !888
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !889
  tail call void @Flash_Destroy(ptr noundef %3) #3, !dbg !890
    #dbg_value(i32 1, !880, !DIExpression(), !884)
  %4 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !885
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !885
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !889
  tail call void @Flash_Destroy(ptr noundef %6) #3, !dbg !890
    #dbg_value(i32 2, !880, !DIExpression(), !884)
  %7 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !891
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !893
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !893
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !894
  br i1 %10, label %16, label %11, !dbg !895

11:                                               ; preds = %0
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !896
  tail call void @Heap_Free(ptr noundef %12) #3, !dbg !898
  %13 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !899
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !900
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !901
  %15 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !902
  br label %16, !dbg !904

16:                                               ; preds = %11, %0
  %17 = phi ptr addrspace(271) [ %15, %11 ], [ %7, %0 ], !dbg !902
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !905
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !905
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !906
  br i1 %20, label %26, label %21, !dbg !907

21:                                               ; preds = %16
  %22 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !908
  tail call void @Heap_Free(ptr noundef %22) #3, !dbg !910
  %23 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !911
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !912
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 4, !dbg !913
  %25 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !914
  br label %26, !dbg !916

26:                                               ; preds = %21, %16
  %27 = phi ptr addrspace(271) [ %25, %21 ], [ %17, %16 ], !dbg !914
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !917
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !917
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !918
  br i1 %30, label %36, label %31, !dbg !919

31:                                               ; preds = %26
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !920
  tail call void @Heap_Free(ptr noundef %32) #3, !dbg !922
  %33 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !923
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !924
  store ptr addrspace(271) null, ptr addrspace(271) %34, align 4, !dbg !925
  %35 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !926
  br label %36, !dbg !928

36:                                               ; preds = %31, %26
  %37 = phi ptr addrspace(271) [ %35, %31 ], [ %27, %26 ], !dbg !926
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !929
  br i1 %38, label %41, label %39, !dbg !930

39:                                               ; preds = %36
  %40 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !931
  tail call void @Heap_Free(ptr noundef %40) #3, !dbg !933
  store ptr addrspace(271) null, ptr @gTourMenu, align 4, !dbg !934
  br label %41, !dbg !935

41:                                               ; preds = %39, %36
  ret void, !dbg !936
}

; Function Attrs: noimplicitfloat
declare !dbg !937 dso_local void @Port_TournamentFrame(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local void @MsgWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !941 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !942 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !945 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_Draw() local_unnamed_addr #0 !dbg !948 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !973
    #dbg_assign(i1 poison, !950, !DIExpression(), !973, ptr %1, !DIExpression(), !974)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !975
    #dbg_assign(i1 poison, !956, !DIExpression(), !975, ptr %2, !DIExpression(), !974)
  %3 = alloca [64 x i8], align 16, !DIAssignID !976
    #dbg_assign(i1 poison, !965, !DIExpression(), !976, ptr %3, !DIExpression(), !974)
  %4 = alloca [64 x i8], align 16, !DIAssignID !977
    #dbg_assign(i1 poison, !972, !DIExpression(), !977, ptr %4, !DIExpression(), !974)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !978
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !979
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !980
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !981
  store i8 0, ptr %4, align 16, !dbg !982, !DIAssignID !983
    #dbg_assign(i8 0, !972, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !983, ptr %4, !DIExpression(), !974)
  %5 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !984
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 300, !dbg !986
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !986
  switch i32 %7, label %16 [
    i32 0, label %9
    i32 1, label %8
  ], !dbg !987

8:                                                ; preds = %0
  br label %9, !dbg !988

9:                                                ; preds = %0, %8
  %10 = phi i32 [ 272, %8 ], [ 268, %0 ]
  %11 = phi ptr [ @.str.1, %8 ], [ @.str, %0 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %10, !dbg !990
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !990
  %14 = add nsw i32 %13, 1, !dbg !990
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull %11, i32 noundef %14) #3, !dbg !990
  br label %16, !dbg !991

16:                                               ; preds = %9, %0
  %17 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !991
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 300, !dbg !992
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !992
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 268, !dbg !993
  %21 = getelementptr inbounds i32, ptr addrspace(271) %20, i32 %19, !dbg !994
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !994
  call void @Port_TournamentFrame(i32 noundef 1, i32 noundef %19, i32 noundef %22, i32 noundef 0) #3, !dbg !995
  %23 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !996
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 112, !dbg !997
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !997
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !996
  call void @Sprite_DrawPicture(ptr noundef %26, i32 noundef 0, i32 noundef 0, i32 noundef 128) #3, !dbg !998
  %27 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !999
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !1000
    #dbg_value(ptr addrspace(271) %28, !970, !DIExpression(), !974)
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1001
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #3, !dbg !1002
  %30 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1003
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 316, !dbg !1004
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1005
  call void @FlashAnim_Blink(ptr noundef %29, ptr noundef nonnull %1, ptr noundef %32, i32 noundef 0) #3, !dbg !1006
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #3, !dbg !1007
  %33 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1008
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 320, !dbg !1009
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1010
  call void @FlashAnim_Talk(ptr noundef %29, ptr noundef nonnull %1, ptr noundef %35, i32 noundef 0) #3, !dbg !1011
  %36 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1012
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2572, !dbg !1013
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1013
  call void @Num_DrawChild(ptr noundef %29, ptr noundef nonnull @.str.4, ptr noundef nonnull @.str.5, i32 noundef 2, i32 noundef 2, i32 noundef %38, i32 noundef 64, i32 noundef 64, i32 noundef 1, i32 noundef 0) #3, !dbg !1014
    #dbg_value(i32 0, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  %39 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.6, i32 noundef 0) #3, !dbg !1015
  %40 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1018
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 324, !dbg !1019
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1019
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 268, !dbg !1020
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 272, !dbg !1021
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1021
  %46 = getelementptr inbounds %struct.TourInfo, ptr addrspace(271) %42, i32 %45, !dbg !1018
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !1022
  %48 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1023
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 2576, !dbg !1024
  %50 = load i32, ptr addrspace(271) %49, align 8, !dbg !1024
  %51 = getelementptr inbounds i32, ptr addrspace(271) %47, i32 %50, !dbg !1018
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1018
  %53 = load i32, ptr addrspace(271) %43, align 4, !dbg !1025
  %54 = icmp eq i32 %53, 1, !dbg !1026
  %55 = select i1 %54, i32 2, i32 0, !dbg !1025
  call void @Num_DrawChild(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 0, i32 noundef 7, i32 noundef %52, i32 noundef 32, i32 noundef 32, i32 noundef %55, i32 noundef 0) #3, !dbg !1027
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  %56 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.6, i32 noundef 1) #3, !dbg !1015
  %57 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1018
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 324, !dbg !1019
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !1019
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 268, !dbg !1020
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 272, !dbg !1021
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1021
  %63 = getelementptr inbounds %struct.TourInfo, ptr addrspace(271) %59, i32 %62, !dbg !1018
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 28, !dbg !1018
  %65 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1023
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 2576, !dbg !1024
  %67 = load i32, ptr addrspace(271) %66, align 8, !dbg !1024
  %68 = getelementptr inbounds i32, ptr addrspace(271) %64, i32 %67, !dbg !1018
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1018
  %70 = load i32, ptr addrspace(271) %60, align 4, !dbg !1025
  %71 = icmp eq i32 %70, 1, !dbg !1026
  %72 = select i1 %71, i32 2, i32 0, !dbg !1025
  call void @Num_DrawChild(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 0, i32 noundef 7, i32 noundef %69, i32 noundef 32, i32 noundef 32, i32 noundef %72, i32 noundef 0) #3, !dbg !1027
    #dbg_value(i32 2, !969, !DIExpression(), !974)
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %74 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %75 = getelementptr inbounds nuw i8, ptr %2, i64 12
    #dbg_value(i32 0, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1028, !DIAssignID !1031
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1031, ptr %2, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1032, !DIAssignID !1033
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1033, ptr %73, !DIExpression(), !974)
  store i32 512, ptr %74, align 4, !dbg !1034, !DIAssignID !1035
    #dbg_assign(i32 512, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1035, ptr %74, !DIExpression(), !974)
  store i32 32, ptr %75, align 4, !dbg !1036, !DIAssignID !1037
    #dbg_assign(i32 32, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1037, ptr %75, !DIExpression(), !974)
  %76 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 1) #3, !dbg !1038
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #3, !dbg !1039
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1040
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #3, !dbg !1041
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1042
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1043, !DIAssignID !1031
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1031, ptr %2, !DIExpression(), !974)
  store i32 32, ptr %73, align 4, !dbg !1044, !DIAssignID !1033
    #dbg_assign(i32 32, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1033, ptr %73, !DIExpression(), !974)
  store i32 512, ptr %74, align 4, !dbg !1045, !DIAssignID !1035
    #dbg_assign(i32 512, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1035, ptr %74, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1046, !DIAssignID !1037
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1037, ptr %75, !DIExpression(), !974)
  %77 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 2) #3, !dbg !1038
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #3, !dbg !1039
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1040
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #3, !dbg !1041
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1042
    #dbg_value(i32 2, !969, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1047, !DIAssignID !1048
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1048, ptr %73, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1049, !DIAssignID !1050
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1050, ptr %2, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1051, !DIAssignID !1052
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1052, ptr %75, !DIExpression(), !974)
  store i32 64, ptr %74, align 4, !dbg !1053, !DIAssignID !1054
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1054, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #3, !dbg !1055
  %78 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1056
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 292, !dbg !1057
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1058
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 296, !dbg !1059
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1060
  call void @FlashAnim_Sheet(ptr noundef %29, ptr noundef nonnull %1, ptr noundef %80, ptr noundef %82, ptr noundef nonnull %2, i32 noundef 4, i32 noundef 1, i32 noundef 4) #3, !dbg !1061
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  br label %83, !dbg !1062

83:                                               ; preds = %16, %102
  %84 = phi i32 [ 0, %16 ], [ %88, %102 ]
    #dbg_value(i32 %84, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1063, !DIAssignID !1066
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1066, ptr %2, !DIExpression(), !974)
  %85 = shl nuw nsw i32 %84, 5, !dbg !1067
  %86 = add nuw nsw i32 %85, 64, !dbg !1068
  store i32 %86, ptr %73, align 4, !dbg !1069, !DIAssignID !1070
    #dbg_assign(i32 %86, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1070, ptr %73, !DIExpression(), !974)
  %87 = add nuw nsw i32 %85, 96, !dbg !1071
  store i32 %87, ptr %75, align 4, !dbg !1072, !DIAssignID !1073
    #dbg_assign(i32 %87, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1073, ptr %75, !DIExpression(), !974)
  store i32 512, ptr %74, align 4, !dbg !1074, !DIAssignID !1075
    #dbg_assign(i32 512, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1075, ptr %74, !DIExpression(), !974)
  %88 = add nuw nsw i32 %84, 1, !dbg !1076
  %89 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %88) #3, !dbg !1077
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #3, !dbg !1078
  %90 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1079
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 268, !dbg !1081
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1079
  %93 = icmp eq i32 %92, 1, !dbg !1082
  br i1 %93, label %101, label %94, !dbg !1083

94:                                               ; preds = %83
  %95 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1084
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 2568, !dbg !1085
  %97 = load i32, ptr addrspace(271) %96, align 8, !dbg !1085
  %98 = shl nuw nsw i32 1, %84, !dbg !1086
  %99 = and i32 %97, %98, !dbg !1087
  %100 = icmp eq i32 %99, 0, !dbg !1088
  br i1 %100, label %102, label %101, !dbg !1089

101:                                              ; preds = %94, %83
  br label %102

102:                                              ; preds = %94, %101
  %103 = phi float [ 1.000000e+00, %101 ], [ 5.000000e-01, %94 ]
  call void @Flash_ClipSetColor(ptr noundef %29, ptr noundef nonnull %1, float noundef %103) #3, !dbg !1090
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.11, ptr noundef nonnull %1) #3, !dbg !1091
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1092
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #3, !dbg !1093
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1094
  store i32 0, ptr %73, align 4, !dbg !1095, !DIAssignID !1096
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1096, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1097, !DIAssignID !1098
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1098, ptr %75, !DIExpression(), !974)
  %104 = shl nuw nsw i32 %84, 6, !dbg !1099
  store i32 %104, ptr %2, align 4, !dbg !1100, !DIAssignID !1101
    #dbg_assign(i32 %104, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1101, ptr %2, !DIExpression(), !974)
  %105 = add nuw nsw i32 %104, 64, !dbg !1102
  store i32 %105, ptr %74, align 4, !dbg !1103, !DIAssignID !1104
    #dbg_assign(i32 %105, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1104, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #3, !dbg !1105
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1106
    #dbg_value(i32 %88, !969, !DIExpression(), !974)
  %106 = icmp eq i32 %88, 5, !dbg !1107
  br i1 %106, label %107, label %83, !dbg !1108, !llvm.loop !1109

107:                                              ; preds = %102
  %108 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1112
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 272, !dbg !1112
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1112
  %111 = srem i32 %110, 4, !dbg !1113
  %112 = shl nsw i32 %111, 6, !dbg !1114
  store i32 %112, ptr %73, align 4, !dbg !1115, !DIAssignID !1116
    #dbg_assign(i32 %112, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1116, ptr %73, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1117, !DIAssignID !1118
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1118, ptr %2, !DIExpression(), !974)
  store i32 512, ptr %74, align 4, !dbg !1119, !DIAssignID !1120
    #dbg_assign(i32 512, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1120, ptr %74, !DIExpression(), !974)
  %113 = add nsw i32 %112, 64, !dbg !1121
  store i32 %113, ptr %75, align 4, !dbg !1122, !DIAssignID !1123
    #dbg_assign(i32 %113, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1123, ptr %75, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull @.str.14, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #3, !dbg !1124
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1125
  %114 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1126
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 272, !dbg !1126
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1126
  %117 = sdiv i32 %116, 4, !dbg !1127
  call void @Flash_ClipSetTex(ptr noundef %29, ptr noundef nonnull %1, i32 noundef %117) #3, !dbg !1128
  %118 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1129
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 272, !dbg !1129
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1129
  %121 = sdiv i32 %120, 4, !dbg !1130
  %122 = shl nsw i32 %121, 6, !dbg !1131
  store i32 %122, ptr %73, align 4, !dbg !1132, !DIAssignID !1133
    #dbg_assign(i32 %122, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1133, ptr %73, !DIExpression(), !974)
  %123 = add nsw i32 %122, 64, !dbg !1134
  store i32 %123, ptr %75, align 4, !dbg !1135, !DIAssignID !1136
    #dbg_assign(i32 %123, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1136, ptr %75, !DIExpression(), !974)
  %124 = load i32, ptr addrspace(271) %119, align 4, !dbg !1137
  %125 = srem i32 %124, 4, !dbg !1138
  %126 = shl nsw i32 %125, 6, !dbg !1139
  store i32 %126, ptr %2, align 4, !dbg !1140, !DIAssignID !1141
    #dbg_assign(i32 %126, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1141, ptr %2, !DIExpression(), !974)
  %127 = add nsw i32 %126, 64, !dbg !1142
  store i32 %127, ptr %74, align 4, !dbg !1143, !DIAssignID !1144
    #dbg_assign(i32 %127, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1144, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull @.str.14, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #3, !dbg !1145
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1146
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull @.str.17, ptr noundef nonnull %1) #3, !dbg !1147
  %128 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1148
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 272, !dbg !1148
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1148
  call void @Flash_ClipSetTex(ptr noundef %29, ptr noundef nonnull %1, i32 noundef %130) #3, !dbg !1149
    #dbg_value(i32 0, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1150, !DIAssignID !1153
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1153, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1154, !DIAssignID !1155
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1155, ptr %75, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1156, !DIAssignID !1157
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1157, ptr %2, !DIExpression(), !974)
  store i32 64, ptr %74, align 4, !dbg !1158, !DIAssignID !1159
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1159, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull @.str.18, ptr noundef nonnull @.str.20, ptr noundef nonnull %1) #3, !dbg !1160
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1161
  %131 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1162
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 268, !dbg !1163
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1162
  %134 = icmp eq i32 %133, 1, !dbg !1164
  %135 = zext i1 %134 to i32, !dbg !1164
  call void @Flash_ClipSetFlags(ptr noundef %29, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %135) #3, !dbg !1165
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1166, !DIAssignID !1153
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1153, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1167, !DIAssignID !1155
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1155, ptr %75, !DIExpression(), !974)
  store i32 64, ptr %2, align 4, !dbg !1168, !DIAssignID !1157
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1157, ptr %2, !DIExpression(), !974)
  store i32 128, ptr %74, align 4, !dbg !1169, !DIAssignID !1159
    #dbg_assign(i32 128, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1159, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull @.str.18, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #3, !dbg !1160
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1161
  %136 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1162
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 268, !dbg !1163
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !1162
  %139 = icmp eq i32 %138, 1, !dbg !1164
  %140 = zext i1 %139 to i32, !dbg !1164
  call void @Flash_ClipSetFlags(ptr noundef %29, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %140) #3, !dbg !1165
    #dbg_value(i32 2, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1170, !DIAssignID !1173
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1173, ptr %2, !DIExpression(), !974)
  store i32 64, ptr %74, align 4, !dbg !1174, !DIAssignID !1175
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1175, ptr %74, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1176, !DIAssignID !1177
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1177, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1178, !DIAssignID !1179
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1179, ptr %75, !DIExpression(), !974)
  %141 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 1) #3, !dbg !1180
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #3, !dbg !1181
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1182
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #3, !dbg !1183
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1184
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  store i32 64, ptr %2, align 4, !dbg !1185, !DIAssignID !1173
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1173, ptr %2, !DIExpression(), !974)
  store i32 128, ptr %74, align 4, !dbg !1186, !DIAssignID !1175
    #dbg_assign(i32 128, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1175, ptr %74, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1187, !DIAssignID !1177
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1177, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1188, !DIAssignID !1179
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1179, ptr %75, !DIExpression(), !974)
  %142 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 2) #3, !dbg !1180
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #3, !dbg !1181
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1182
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #3, !dbg !1183
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1184
    #dbg_value(i32 2, !969, !DIExpression(), !974)
  store i32 128, ptr %2, align 4, !dbg !1189, !DIAssignID !1173
    #dbg_assign(i32 128, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1173, ptr %2, !DIExpression(), !974)
  store i32 192, ptr %74, align 4, !dbg !1190, !DIAssignID !1175
    #dbg_assign(i32 192, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1175, ptr %74, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1191, !DIAssignID !1177
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1177, ptr %73, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1192, !DIAssignID !1179
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1179, ptr %75, !DIExpression(), !974)
  %143 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 3) #3, !dbg !1180
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #3, !dbg !1181
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1182
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #3, !dbg !1183
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1184
    #dbg_value(i32 3, !969, !DIExpression(), !974)
  %144 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1193
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 284, !dbg !1193
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !1193
  %147 = add nsw i32 %146, 1, !dbg !1194
  %148 = sdiv i32 %147, 4, !dbg !1195
  %149 = shl nsw i32 %148, 6, !dbg !1196
  store i32 %149, ptr %73, align 4, !dbg !1197, !DIAssignID !1198
    #dbg_assign(i32 %149, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1198, ptr %73, !DIExpression(), !974)
  %150 = add nsw i32 %149, 64, !dbg !1199
  store i32 %150, ptr %75, align 4, !dbg !1200, !DIAssignID !1201
    #dbg_assign(i32 %150, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1201, ptr %75, !DIExpression(), !974)
  %151 = load i32, ptr addrspace(271) %145, align 4, !dbg !1202
  %152 = add nsw i32 %151, 1, !dbg !1203
  %153 = srem i32 %152, 4, !dbg !1204
  %154 = shl nsw i32 %153, 6, !dbg !1205
  store i32 %154, ptr %2, align 4, !dbg !1206, !DIAssignID !1207
    #dbg_assign(i32 %154, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1207, ptr %2, !DIExpression(), !974)
  %155 = add nsw i32 %154, 64, !dbg !1208
  store i32 %155, ptr %74, align 4, !dbg !1209, !DIAssignID !1210
    #dbg_assign(i32 %155, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1210, ptr %74, !DIExpression(), !974)
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull @.str.24, ptr noundef nonnull %1) #3, !dbg !1211
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1212
    #dbg_value(i32 0, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  store i32 32, ptr %73, align 4, !dbg !1213, !DIAssignID !1216
    #dbg_assign(i32 32, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1216, ptr %73, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1217, !DIAssignID !1218
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1218, ptr %2, !DIExpression(), !974)
  store i32 256, ptr %74, align 4, !dbg !1219, !DIAssignID !1220
    #dbg_assign(i32 256, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1220, ptr %74, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1221, !DIAssignID !1222
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1222, ptr %75, !DIExpression(), !974)
  %156 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.25, i32 noundef 1) #3, !dbg !1223
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #3, !dbg !1224
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1225
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  store i32 0, ptr %73, align 4, !dbg !1226, !DIAssignID !1216
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1216, ptr %73, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1227, !DIAssignID !1218
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1218, ptr %2, !DIExpression(), !974)
  store i32 256, ptr %74, align 4, !dbg !1228, !DIAssignID !1220
    #dbg_assign(i32 256, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1220, ptr %74, !DIExpression(), !974)
  store i32 32, ptr %75, align 4, !dbg !1229, !DIAssignID !1222
    #dbg_assign(i32 32, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1222, ptr %75, !DIExpression(), !974)
  %157 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.25, i32 noundef 2) #3, !dbg !1223
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #3, !dbg !1224
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1225
    #dbg_value(i32 2, !969, !DIExpression(), !974)
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1230, !DIAssignID !1233
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1233, ptr %2, !DIExpression(), !974)
  store i32 32, ptr %73, align 4, !dbg !1234, !DIAssignID !1235
    #dbg_assign(i32 32, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1235, ptr %73, !DIExpression(), !974)
  store i32 256, ptr %74, align 4, !dbg !1236, !DIAssignID !1237
    #dbg_assign(i32 256, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1237, ptr %74, !DIExpression(), !974)
  store i32 64, ptr %75, align 4, !dbg !1238, !DIAssignID !1239
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1239, ptr %75, !DIExpression(), !974)
  %158 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.26, i32 noundef 1) #3, !dbg !1240
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #3, !dbg !1241
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1242
    #dbg_value(i32 2, !969, !DIExpression(), !974)
  store i32 0, ptr %2, align 4, !dbg !1243, !DIAssignID !1233
    #dbg_assign(i32 0, !956, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1233, ptr %2, !DIExpression(), !974)
  store i32 64, ptr %73, align 4, !dbg !1244, !DIAssignID !1235
    #dbg_assign(i32 64, !956, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1235, ptr %73, !DIExpression(), !974)
  store i32 256, ptr %74, align 4, !dbg !1245, !DIAssignID !1237
    #dbg_assign(i32 256, !956, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1237, ptr %74, !DIExpression(), !974)
  store i32 96, ptr %75, align 4, !dbg !1246, !DIAssignID !1239
    #dbg_assign(i32 96, !956, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1239, ptr %75, !DIExpression(), !974)
  %159 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.26, i32 noundef 2) #3, !dbg !1240
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #3, !dbg !1241
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %1, ptr noundef nonnull %2) #3, !dbg !1242
    #dbg_value(i32 3, !969, !DIExpression(), !974)
    #dbg_value(i32 0, !969, !DIExpression(), !974)
  %160 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1247
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 24, !dbg !1250
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !1251
  call void @Port_TournamentDraw(ptr noundef %162, ptr noundef nonnull %4) #3, !dbg !1252
    #dbg_value(i32 1, !969, !DIExpression(), !974)
  %163 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1247
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 68, !dbg !1247
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !1251
  call void @Port_TournamentDraw(ptr noundef %165, ptr noundef null) #3, !dbg !1252
    #dbg_value(i32 2, !969, !DIExpression(), !974)
  call void @IconWin_Draw() #3, !dbg !1253
  %166 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1254
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 312, !dbg !1255
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !1255
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %168) #3, !dbg !1256
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1257
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1257
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1257
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1257
  ret void, !dbg !1258
}

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1272 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1275 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1279 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local void @FlashAnim_Sheet(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1286 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1291 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1294 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1297 dso_local void @Port_TournamentDraw(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1300 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1301 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1304 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1314
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1314, ptr %4, !DIExpression(), !1315)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1316
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1316, ptr %5, !DIExpression(), !1315)
    #dbg_value(i32 %0, !1308, !DIExpression(), !1315)
    #dbg_value(i32 %1, !1309, !DIExpression(), !1315)
    #dbg_value(ptr %2, !1310, !DIExpression(), !1315)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1317
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1318
  %6 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1319
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1315)
  switch i32 %1, label %24 [
    i32 0, label %7
    i32 1, label %12
    i32 2, label %17
    i32 3, label %19
  ], !dbg !1320

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 268, !dbg !1321
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1323
  %10 = add nsw i32 %9, 1, !dbg !1324
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %10) #3, !dbg !1325
  br label %24, !dbg !1326

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 272, !dbg !1327
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1327
  %15 = add nsw i32 %14, 1, !dbg !1328
  %16 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %15) #3, !dbg !1329
  br label %24, !dbg !1330

17:                                               ; preds = %3
  %18 = call ptr @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str.14) #3, !dbg !1331
  br label %24, !dbg !1332

19:                                               ; preds = %3
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 280, !dbg !1333
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1333
  %22 = add nsw i32 %21, 1, !dbg !1334
  %23 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.21, i32 noundef %22) #3, !dbg !1335
  br label %24, !dbg !1336

24:                                               ; preds = %3, %19, %17, %12, %7
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !1337
    #dbg_value(!DIArgList(ptr addrspace(271) %25, i32 %0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1315)
  %26 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %25, i32 %0, !dbg !1338
    #dbg_value(ptr addrspace(271) %26, !1313, !DIExpression(), !1315)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1339
  call void @Flash_FindLabel(ptr noundef %27, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #3, !dbg !1340
  call void @Flash_ClipGotoLabel(ptr noundef %27, ptr noundef nonnull %4, ptr noundef %2) #3, !dbg !1341
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1342
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1342
  ret void, !dbg !1343
}

; Function Attrs: noimplicitfloat
declare !dbg !1344 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1347 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_Update() local_unnamed_addr #0 !dbg !1350 {
  %1 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1353
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 264, !dbg !1355
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1355
  %4 = and i32 %3, 8, !dbg !1356
  %5 = icmp eq i32 %4, 0, !dbg !1357
  br i1 %5, label %26, label %6, !dbg !1358

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !1359
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1359
  %9 = icmp eq i32 %8, 3, !dbg !1360
  br i1 %9, label %10, label %26, !dbg !1361

10:                                               ; preds = %6
  %11 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !1362
  %12 = icmp eq i32 %11, 5, !dbg !1363
  %13 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1364
  br i1 %12, label %14, label %26, !dbg !1367

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 268, !dbg !1368
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1370
  %17 = add nsw i32 %16, 14, !dbg !1371
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 312, !dbg !1372
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !1373
  %19 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1374
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20, !dbg !1375
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1375
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1374
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 312, !dbg !1376
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1376
  tail call void @Voice_PlayWithSubtitle(ptr noundef %22, i32 noundef 34259, i32 noundef %24) #3, !dbg !1377
  %25 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1364
  br label %26, !dbg !1378

26:                                               ; preds = %14, %10, %6, %0
  %27 = phi ptr addrspace(271) [ %25, %14 ], [ %13, %10 ], [ %1, %6 ], [ %1, %0 ], !dbg !1364
    #dbg_value(i32 0, !1352, !DIExpression(), !1379)
    #dbg_value(i32 0, !1352, !DIExpression(), !1379)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !1380
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1381
  tail call void @Flash_Advance(ptr noundef %29) #3, !dbg !1382
    #dbg_value(i32 1, !1352, !DIExpression(), !1379)
  %30 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1364
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 68, !dbg !1364
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1381
  tail call void @Flash_Advance(ptr noundef %32) #3, !dbg !1382
    #dbg_value(i32 2, !1352, !DIExpression(), !1379)
  ret void, !dbg !1383
}

; Function Attrs: noimplicitfloat
declare !dbg !1384 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1387 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1391 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1396
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1396, ptr %2, !DIExpression(), !1397)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1404
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1405
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1405, ptr %4, !DIExpression(), !1406)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1409
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1410
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1410, ptr %6, !DIExpression(), !1411)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1413
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1414
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1414, ptr %8, !DIExpression(), !1415)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1420
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1421
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1421, ptr %10, !DIExpression(), !1422)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1425
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1426
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1426, ptr %12, !DIExpression(), !1427)
  %13 = alloca [64 x i8], align 16, !DIAssignID !1432
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1433
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1433, ptr %14, !DIExpression(), !1434)
  %15 = alloca [64 x i8], align 16, !DIAssignID !1436
  %16 = alloca %struct.MFlashRef, align 4, !DIAssignID !1437
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1437, ptr %16, !DIExpression(), !1438)
  %17 = alloca [64 x i8], align 16, !DIAssignID !1441
  %18 = alloca %struct.MFlashRef, align 4, !DIAssignID !1442
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1442, ptr %18, !DIExpression(), !1443)
  %19 = alloca [64 x i8], align 16, !DIAssignID !1445
  %20 = alloca %struct.MFlashRef, align 4, !DIAssignID !1446
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1446, ptr %20, !DIExpression(), !1447)
  %21 = alloca [64 x i8], align 16, !DIAssignID !1452
  %22 = alloca %struct.MFlashRef, align 4, !DIAssignID !1453
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1453, ptr %22, !DIExpression(), !1454)
  %23 = alloca [64 x i8], align 16, !DIAssignID !1456
  %24 = alloca %struct.MFlashRef, align 4, !DIAssignID !1457
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1457, ptr %24, !DIExpression(), !1458)
  %25 = alloca [64 x i8], align 16, !DIAssignID !1461
  %26 = alloca %struct.MFlashRef, align 4, !DIAssignID !1462
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1462, ptr %26, !DIExpression(), !1463)
  %27 = alloca [64 x i8], align 16, !DIAssignID !1465
    #dbg_value(ptr %0, !1395, !DIExpression(), !1466)
  %28 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1467
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 32, !dbg !1469
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1469
  %31 = and i32 %30, 2, !dbg !1470
  %32 = icmp eq i32 %31, 0, !dbg !1471
  br i1 %32, label %555, label %33, !dbg !1472

33:                                               ; preds = %1
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 264, !dbg !1473
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1473
  %36 = and i32 %35, 4, !dbg !1475
  %37 = icmp eq i32 %36, 0, !dbg !1476
  br i1 %37, label %38, label %41, !dbg !1477

38:                                               ; preds = %33
  %39 = or disjoint i32 %35, 4, !dbg !1478
  store i32 %39, ptr addrspace(271) %34, align 4, !dbg !1480
  %40 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1481
  br label %41, !dbg !1482

41:                                               ; preds = %38, %33
  %42 = phi ptr addrspace(271) [ %40, %38 ], [ %28, %33 ], !dbg !1481
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 300, !dbg !1483
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1484
  switch i32 %44, label %555 [
    i32 0, label %45
    i32 1, label %179
    i32 2, label %308
    i32 3, label %361
    i32 4, label %478
  ], !dbg !1485

45:                                               ; preds = %41
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1486
  %47 = and i32 %46, 8, !dbg !1487
  %48 = icmp eq i32 %47, 0, !dbg !1488
  br i1 %48, label %95, label %49, !dbg !1489

49:                                               ; preds = %45
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1465, ptr %27, !DIExpression(), !1463)
    #dbg_value(i32 0, !1308, !DIExpression(), !1463)
    #dbg_value(i32 0, !1309, !DIExpression(), !1463)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1463)
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #4, !dbg !1490
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #4, !dbg !1491
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1463)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1492
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1493
  %52 = add nsw i32 %51, 1, !dbg !1494
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %27, ptr noundef nonnull @.str, i32 noundef %52) #3, !dbg !1495
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1496
    #dbg_value(!DIArgList(ptr addrspace(271) %54, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1463)
    #dbg_value(ptr addrspace(271) %54, !1313, !DIExpression(), !1463)
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1497
  call void @Flash_FindLabel(ptr noundef %55, ptr noundef null, ptr noundef nonnull %27, ptr noundef nonnull %26) #3, !dbg !1498
  call void @Flash_ClipGotoLabel(ptr noundef %55, ptr noundef nonnull %26, ptr noundef nonnull @.str.27) #3, !dbg !1499
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #4, !dbg !1500
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #4, !dbg !1500
  %56 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1501
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 268, !dbg !1502
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 300, !dbg !1503
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1503
  %60 = getelementptr inbounds i32, ptr addrspace(271) %57, i32 %59, !dbg !1501
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1504
  %62 = add nsw i32 %61, -1, !dbg !1505
  store i32 %62, ptr addrspace(271) %60, align 4, !dbg !1506
  %63 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1507
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 268, !dbg !1509
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 300, !dbg !1510
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1510
  %67 = getelementptr inbounds i32, ptr addrspace(271) %64, i32 %66, !dbg !1507
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1507
  %69 = icmp slt i32 %68, 0, !dbg !1511
  br i1 %69, label %70, label %72, !dbg !1512

70:                                               ; preds = %49
  store i32 1, ptr addrspace(271) %67, align 4, !dbg !1513
  %71 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1515
  br label %72, !dbg !1516

72:                                               ; preds = %70, %49
  %73 = phi ptr addrspace(271) [ %71, %70 ], [ %63, %49 ], !dbg !1515
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1461, ptr %25, !DIExpression(), !1458)
    #dbg_value(i32 0, !1308, !DIExpression(), !1458)
    #dbg_value(i32 0, !1309, !DIExpression(), !1458)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1458)
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #4, !dbg !1517
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #4, !dbg !1518
    #dbg_value(!DIArgList(ptr addrspace(271) %73, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1458)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 268, !dbg !1519
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1520
  %76 = add nsw i32 %75, 1, !dbg !1521
  %77 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %25, ptr noundef nonnull @.str, i32 noundef %76) #3, !dbg !1522
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !1523
    #dbg_value(!DIArgList(ptr addrspace(271) %78, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1458)
    #dbg_value(ptr addrspace(271) %78, !1313, !DIExpression(), !1458)
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1524
  call void @Flash_FindLabel(ptr noundef %79, ptr noundef null, ptr noundef nonnull %25, ptr noundef nonnull %24) #3, !dbg !1525
  call void @Flash_ClipGotoLabel(ptr noundef %79, ptr noundef nonnull %24, ptr noundef nonnull @.str.28) #3, !dbg !1526
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #4, !dbg !1527
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #4, !dbg !1527
  %80 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1528
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 268, !dbg !1529
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 300, !dbg !1530
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1530
  %84 = getelementptr inbounds i32, ptr addrspace(271) %81, i32 %83, !dbg !1528
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1528
  %86 = add nsw i32 %85, 14, !dbg !1531
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 312, !dbg !1532
  store i32 %86, ptr addrspace(271) %87, align 4, !dbg !1533
  %88 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1534
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 20, !dbg !1535
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !1535
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1534
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 312, !dbg !1536
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1536
  call void @Voice_PlayWithSubtitle(ptr noundef %91, i32 noundef 34259, i32 noundef %93) #3, !dbg !1537
  %94 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1538
  br label %555, !dbg !1539

95:                                               ; preds = %45
  %96 = and i32 %46, 4, !dbg !1540
  %97 = icmp eq i32 %96, 0, !dbg !1541
  br i1 %97, label %144, label %98, !dbg !1542

98:                                               ; preds = %95
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1456, ptr %23, !DIExpression(), !1454)
    #dbg_value(i32 0, !1308, !DIExpression(), !1454)
    #dbg_value(i32 0, !1309, !DIExpression(), !1454)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1454)
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #4, !dbg !1543
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #4, !dbg !1544
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1454)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1545
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1546
  %101 = add nsw i32 %100, 1, !dbg !1547
  %102 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %23, ptr noundef nonnull @.str, i32 noundef %101) #3, !dbg !1548
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1549
    #dbg_value(!DIArgList(ptr addrspace(271) %103, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1454)
    #dbg_value(ptr addrspace(271) %103, !1313, !DIExpression(), !1454)
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !1550
  call void @Flash_FindLabel(ptr noundef %104, ptr noundef null, ptr noundef nonnull %23, ptr noundef nonnull %22) #3, !dbg !1551
  call void @Flash_ClipGotoLabel(ptr noundef %104, ptr noundef nonnull %22, ptr noundef nonnull @.str.27) #3, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #4, !dbg !1553
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #4, !dbg !1553
  %105 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1554
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 268, !dbg !1555
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 300, !dbg !1556
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !1556
  %109 = getelementptr inbounds i32, ptr addrspace(271) %106, i32 %108, !dbg !1554
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1557
  %111 = add nsw i32 %110, 1, !dbg !1558
  store i32 %111, ptr addrspace(271) %109, align 4, !dbg !1559
  %112 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1560
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 268, !dbg !1562
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 300, !dbg !1563
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1563
  %116 = getelementptr inbounds i32, ptr addrspace(271) %113, i32 %115, !dbg !1560
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1560
  %118 = icmp sgt i32 %117, 1, !dbg !1564
  br i1 %118, label %119, label %121, !dbg !1565

119:                                              ; preds = %98
  store i32 0, ptr addrspace(271) %116, align 4, !dbg !1566
  %120 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1568
  br label %121, !dbg !1569

121:                                              ; preds = %119, %98
  %122 = phi ptr addrspace(271) [ %120, %119 ], [ %112, %98 ], !dbg !1568
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1452, ptr %21, !DIExpression(), !1447)
    #dbg_value(i32 0, !1308, !DIExpression(), !1447)
    #dbg_value(i32 0, !1309, !DIExpression(), !1447)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1447)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #4, !dbg !1570
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #4, !dbg !1571
    #dbg_value(!DIArgList(ptr addrspace(271) %122, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1447)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 268, !dbg !1572
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1573
  %125 = add nsw i32 %124, 1, !dbg !1574
  %126 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %21, ptr noundef nonnull @.str, i32 noundef %125) #3, !dbg !1575
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 24, !dbg !1576
    #dbg_value(!DIArgList(ptr addrspace(271) %127, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1447)
    #dbg_value(ptr addrspace(271) %127, !1313, !DIExpression(), !1447)
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1577
  call void @Flash_FindLabel(ptr noundef %128, ptr noundef null, ptr noundef nonnull %21, ptr noundef nonnull %20) #3, !dbg !1578
  call void @Flash_ClipGotoLabel(ptr noundef %128, ptr noundef nonnull %20, ptr noundef nonnull @.str.28) #3, !dbg !1579
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #4, !dbg !1580
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #4, !dbg !1580
  %129 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1581
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 268, !dbg !1582
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 300, !dbg !1583
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !1583
  %133 = getelementptr inbounds i32, ptr addrspace(271) %130, i32 %132, !dbg !1581
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !1581
  %135 = add nsw i32 %134, 14, !dbg !1584
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 312, !dbg !1585
  store i32 %135, ptr addrspace(271) %136, align 4, !dbg !1586
  %137 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1587
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 20, !dbg !1588
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !1588
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !1587
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 312, !dbg !1589
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1589
  call void @Voice_PlayWithSubtitle(ptr noundef %140, i32 noundef 34259, i32 noundef %142) #3, !dbg !1590
  %143 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1591
  br label %555, !dbg !1592

144:                                              ; preds = %95
  %145 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1593
  %146 = and i32 %145, 512, !dbg !1595
  %147 = icmp eq i32 %146, 0, !dbg !1596
  br i1 %147, label %171, label %148, !dbg !1597

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1598
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !1600
  tail call void @Flash_GotoLabel(ptr noundef %150, ptr noundef nonnull @.str.29, i32 noundef 1) #3, !dbg !1601
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.30) #5, !dbg !1602
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 1, ptr noundef nonnull @.str.28) #5, !dbg !1603
  %151 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1604
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 268, !dbg !1606
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 300, !dbg !1607
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !1607
  %155 = getelementptr inbounds i32, ptr addrspace(271) %152, i32 %154, !dbg !1604
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1604
  %157 = icmp eq i32 %156, 0, !dbg !1608
  br i1 %157, label %158, label %167, !dbg !1609

158:                                              ; preds = %148
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 312, !dbg !1610
  store i32 17, ptr addrspace(271) %159, align 4, !dbg !1612
  %160 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1613
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 20, !dbg !1614
  %162 = load ptr addrspace(271), ptr addrspace(271) %161, align 4, !dbg !1614
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !1613
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 312, !dbg !1615
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1615
  tail call void @Voice_PlayWithSubtitle(ptr noundef %163, i32 noundef 34259, i32 noundef %165) #3, !dbg !1616
  %166 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1617
  br label %167, !dbg !1618

167:                                              ; preds = %158, %148
  %168 = phi ptr addrspace(271) [ %166, %158 ], [ %151, %148 ], !dbg !1617
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 300, !dbg !1619
  store i32 1, ptr addrspace(271) %169, align 4, !dbg !1620
  %170 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !1621
  br label %555, !dbg !1622

171:                                              ; preds = %144
  %172 = and i32 %145, 1024, !dbg !1623
  %173 = icmp eq i32 %172, 0, !dbg !1625
  br i1 %173, label %555, label %174, !dbg !1626

174:                                              ; preds = %171
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #3, !dbg !1627
  store i32 0, ptr %0, align 4, !dbg !1629
  %175 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1630
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 24, !dbg !1631
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !1632
  tail call void @Flash_GotoLabel(ptr noundef %177, ptr noundef nonnull @.str.31, i32 noundef 1) #3, !dbg !1633
  %178 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !1634
  br label %555, !dbg !1635

179:                                              ; preds = %41
  %180 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1636
  %181 = and i32 %180, 8, !dbg !1637
  %182 = icmp eq i32 %181, 0, !dbg !1638
  br i1 %182, label %215, label %183, !dbg !1639

183:                                              ; preds = %179
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1445, ptr %19, !DIExpression(), !1443)
    #dbg_value(i32 0, !1308, !DIExpression(), !1443)
    #dbg_value(i32 1, !1309, !DIExpression(), !1443)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1443)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #4, !dbg !1640
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #4, !dbg !1641
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1443)
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 272, !dbg !1642
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !1642
  %186 = add nsw i32 %185, 1, !dbg !1643
  %187 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %19, ptr noundef nonnull @.str.1, i32 noundef %186) #3, !dbg !1644
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1645
    #dbg_value(!DIArgList(ptr addrspace(271) %188, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1443)
    #dbg_value(ptr addrspace(271) %188, !1313, !DIExpression(), !1443)
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !1646
  call void @Flash_FindLabel(ptr noundef %189, ptr noundef null, ptr noundef nonnull %19, ptr noundef nonnull %18) #3, !dbg !1647
  call void @Flash_ClipGotoLabel(ptr noundef %189, ptr noundef nonnull %18, ptr noundef nonnull @.str.27) #3, !dbg !1648
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #4, !dbg !1649
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #4, !dbg !1649
  %190 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1650
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 268, !dbg !1651
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 300, !dbg !1652
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1652
  %194 = getelementptr inbounds i32, ptr addrspace(271) %191, i32 %193, !dbg !1650
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1653
  %196 = add nsw i32 %195, -1, !dbg !1654
  store i32 %196, ptr addrspace(271) %194, align 4, !dbg !1655
  %197 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1656
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 268, !dbg !1658
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 300, !dbg !1659
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !1659
  %201 = getelementptr inbounds i32, ptr addrspace(271) %198, i32 %200, !dbg !1656
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1656
  %203 = icmp slt i32 %202, 0, !dbg !1660
  br i1 %203, label %204, label %206, !dbg !1661

204:                                              ; preds = %183
  store i32 4, ptr addrspace(271) %201, align 4, !dbg !1662
  %205 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1664
  br label %206, !dbg !1665

206:                                              ; preds = %204, %183
  %207 = phi ptr addrspace(271) [ %205, %204 ], [ %197, %183 ], !dbg !1664
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1441, ptr %17, !DIExpression(), !1438)
    #dbg_value(i32 0, !1308, !DIExpression(), !1438)
    #dbg_value(i32 1, !1309, !DIExpression(), !1438)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1438)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #4, !dbg !1666
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #4, !dbg !1667
    #dbg_value(!DIArgList(ptr addrspace(271) %207, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1438)
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 272, !dbg !1668
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !1668
  %210 = add nsw i32 %209, 1, !dbg !1669
  %211 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %17, ptr noundef nonnull @.str.1, i32 noundef %210) #3, !dbg !1670
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 24, !dbg !1671
    #dbg_value(!DIArgList(ptr addrspace(271) %212, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1438)
    #dbg_value(ptr addrspace(271) %212, !1313, !DIExpression(), !1438)
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !1672
  call void @Flash_FindLabel(ptr noundef %213, ptr noundef null, ptr noundef nonnull %17, ptr noundef nonnull %16) #3, !dbg !1673
  call void @Flash_ClipGotoLabel(ptr noundef %213, ptr noundef nonnull %16, ptr noundef nonnull @.str.28) #3, !dbg !1674
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #4, !dbg !1675
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #4, !dbg !1675
  %214 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1676
  br label %555, !dbg !1677

215:                                              ; preds = %179
  %216 = and i32 %180, 4, !dbg !1678
  %217 = icmp eq i32 %216, 0, !dbg !1679
  br i1 %217, label %250, label %218, !dbg !1680

218:                                              ; preds = %215
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1436, ptr %15, !DIExpression(), !1434)
    #dbg_value(i32 0, !1308, !DIExpression(), !1434)
    #dbg_value(i32 1, !1309, !DIExpression(), !1434)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1434)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #4, !dbg !1681
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #4, !dbg !1682
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1434)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 272, !dbg !1683
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1683
  %221 = add nsw i32 %220, 1, !dbg !1684
  %222 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.1, i32 noundef %221) #3, !dbg !1685
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1686
    #dbg_value(!DIArgList(ptr addrspace(271) %223, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1434)
    #dbg_value(ptr addrspace(271) %223, !1313, !DIExpression(), !1434)
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !1687
  call void @Flash_FindLabel(ptr noundef %224, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #3, !dbg !1688
  call void @Flash_ClipGotoLabel(ptr noundef %224, ptr noundef nonnull %14, ptr noundef nonnull @.str.27) #3, !dbg !1689
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #4, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #4, !dbg !1690
  %225 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1691
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 268, !dbg !1692
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 300, !dbg !1693
  %228 = load i32, ptr addrspace(271) %227, align 4, !dbg !1693
  %229 = getelementptr inbounds i32, ptr addrspace(271) %226, i32 %228, !dbg !1691
  %230 = load i32, ptr addrspace(271) %229, align 4, !dbg !1694
  %231 = add nsw i32 %230, 1, !dbg !1695
  store i32 %231, ptr addrspace(271) %229, align 4, !dbg !1696
  %232 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1697
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 268, !dbg !1699
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 300, !dbg !1700
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !1700
  %236 = getelementptr inbounds i32, ptr addrspace(271) %233, i32 %235, !dbg !1697
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !1697
  %238 = icmp sgt i32 %237, 4, !dbg !1701
  br i1 %238, label %239, label %241, !dbg !1702

239:                                              ; preds = %218
  store i32 0, ptr addrspace(271) %236, align 4, !dbg !1703
  %240 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1705
  br label %241, !dbg !1706

241:                                              ; preds = %239, %218
  %242 = phi ptr addrspace(271) [ %240, %239 ], [ %232, %218 ], !dbg !1705
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1432, ptr %13, !DIExpression(), !1427)
    #dbg_value(i32 0, !1308, !DIExpression(), !1427)
    #dbg_value(i32 1, !1309, !DIExpression(), !1427)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1427)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !1707
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !1708
    #dbg_value(!DIArgList(ptr addrspace(271) %242, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1427)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 272, !dbg !1709
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !1709
  %245 = add nsw i32 %244, 1, !dbg !1710
  %246 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.1, i32 noundef %245) #3, !dbg !1711
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 24, !dbg !1712
    #dbg_value(!DIArgList(ptr addrspace(271) %247, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1427)
    #dbg_value(ptr addrspace(271) %247, !1313, !DIExpression(), !1427)
  %248 = addrspacecast ptr addrspace(271) %247 to ptr, !dbg !1713
  call void @Flash_FindLabel(ptr noundef %248, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #3, !dbg !1714
  call void @Flash_ClipGotoLabel(ptr noundef %248, ptr noundef nonnull %12, ptr noundef nonnull @.str.28) #3, !dbg !1715
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !1716
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !1716
  %249 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1717
  br label %555, !dbg !1718

250:                                              ; preds = %215
  %251 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1719
  %252 = and i32 %251, 512, !dbg !1721
  %253 = icmp eq i32 %252, 0, !dbg !1722
  br i1 %253, label %299, label %254, !dbg !1723

254:                                              ; preds = %250
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1724
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !1726
  switch i32 %256, label %555 [
    i32 0, label %257
    i32 1, label %287
  ], !dbg !1727

257:                                              ; preds = %254
  %258 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1728
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 2568, !dbg !1731
  %260 = load i32, ptr addrspace(271) %259, align 8, !dbg !1731
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 272, !dbg !1732
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !1732
  %263 = shl nuw i32 1, %262, !dbg !1733
  %264 = and i32 %263, %260, !dbg !1734
  %265 = icmp eq i32 %264, 0, !dbg !1735
  br i1 %265, label %278, label %266, !dbg !1736

266:                                              ; preds = %257
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1737
  %268 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !1739
  tail call void @Flash_GotoLabel(ptr noundef %268, ptr noundef nonnull @.str.32, i32 noundef 1) #3, !dbg !1740
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 1, ptr noundef nonnull @.str.30) #5, !dbg !1741
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.28) #5, !dbg !1742
  %269 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1743
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 272, !dbg !1743
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !1743
  %272 = mul nsw i32 %271, 50, !dbg !1744
  %273 = add nsw i32 %272, 151, !dbg !1745
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 308, !dbg !1746
  store i32 %273, ptr addrspace(271) %274, align 4, !dbg !1747
  %275 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1748
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 300, !dbg !1749
  store i32 2, ptr addrspace(271) %276, align 4, !dbg !1750
  %277 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !1751
  br label %555, !dbg !1752

278:                                              ; preds = %257
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 312, !dbg !1753
  store i32 28, ptr addrspace(271) %279, align 4, !dbg !1755
  %280 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1756
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 20, !dbg !1757
  %282 = load ptr addrspace(271), ptr addrspace(271) %281, align 4, !dbg !1757
  %283 = addrspacecast ptr addrspace(271) %282 to ptr, !dbg !1756
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 312, !dbg !1758
  %285 = load i32, ptr addrspace(271) %284, align 4, !dbg !1758
  tail call void @Voice_PlayWithSubtitle(ptr noundef %283, i32 noundef 34259, i32 noundef %285) #3, !dbg !1759
  %286 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #3, !dbg !1760
  br label %555

287:                                              ; preds = %254
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1761
  %289 = addrspacecast ptr addrspace(271) %288 to ptr, !dbg !1762
  tail call void @Flash_GotoLabel(ptr noundef %289, ptr noundef nonnull @.str.32, i32 noundef 1) #3, !dbg !1763
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 1, ptr noundef nonnull @.str.30) #5, !dbg !1764
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.28) #5, !dbg !1765
  %290 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1766
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 272, !dbg !1766
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !1766
  %293 = mul nsw i32 %292, 50, !dbg !1767
  %294 = add nsw i32 %293, 151, !dbg !1768
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 308, !dbg !1769
  store i32 %294, ptr addrspace(271) %295, align 4, !dbg !1770
  %296 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1771
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 300, !dbg !1772
  store i32 2, ptr addrspace(271) %297, align 4, !dbg !1773
  %298 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !1774
  br label %555, !dbg !1775

299:                                              ; preds = %250
  %300 = and i32 %251, 1024, !dbg !1776
  %301 = icmp eq i32 %300, 0, !dbg !1778
  br i1 %301, label %555, label %302, !dbg !1779

302:                                              ; preds = %299
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1780
  %304 = addrspacecast ptr addrspace(271) %303 to ptr, !dbg !1782
  tail call void @Flash_GotoLabel(ptr noundef %304, ptr noundef nonnull @.str.33, i32 noundef 1) #3, !dbg !1783
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 1, ptr noundef nonnull @.str.27) #5, !dbg !1784
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.28) #5, !dbg !1785
  %305 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1786
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 300, !dbg !1787
  store i32 0, ptr addrspace(271) %306, align 4, !dbg !1788
  %307 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !1789
  br label %555, !dbg !1790

308:                                              ; preds = %41
  %309 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1791
  %310 = and i32 %309, 512, !dbg !1792
  %311 = icmp eq i32 %310, 0, !dbg !1793
  br i1 %311, label %348, label %312, !dbg !1794

312:                                              ; preds = %308
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1795
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !1796
  tail call void @Flash_GotoLabel(ptr noundef %314, ptr noundef nonnull @.str.34, i32 noundef 1) #3, !dbg !1797
  %315 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1798
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 312, !dbg !1799
  store i32 29, ptr addrspace(271) %316, align 4, !dbg !1800
  %317 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1801
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 268, !dbg !1803
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !1801
  %320 = icmp eq i32 %319, 1, !dbg !1804
  br i1 %320, label %331, label %321, !dbg !1805

321:                                              ; preds = %312
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 312, !dbg !1806
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !1808
  %324 = add nsw i32 %323, 1, !dbg !1809
  store i32 %324, ptr addrspace(271) %322, align 4, !dbg !1810
  %325 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1811
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 2576, !dbg !1812
  %327 = load i32, ptr addrspace(271) %326, align 8, !dbg !1813
  %328 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1814
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 280, !dbg !1814
  store i32 %327, ptr addrspace(271) %329, align 4, !dbg !1815
  %330 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1816
  br label %331, !dbg !1817

331:                                              ; preds = %321, %312
  %332 = phi ptr addrspace(271) [ %330, %321 ], [ %317, %312 ], !dbg !1816
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1425, ptr %11, !DIExpression(), !1422)
    #dbg_value(i32 0, !1308, !DIExpression(), !1422)
    #dbg_value(i32 3, !1309, !DIExpression(), !1422)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1422)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !1818
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !1819
    #dbg_value(!DIArgList(ptr addrspace(271) %332, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1422)
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 280, !dbg !1820
  %334 = load i32, ptr addrspace(271) %333, align 4, !dbg !1820
  %335 = add nsw i32 %334, 1, !dbg !1821
  %336 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.21, i32 noundef %335) #3, !dbg !1822
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 24, !dbg !1823
    #dbg_value(!DIArgList(ptr addrspace(271) %337, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1422)
    #dbg_value(ptr addrspace(271) %337, !1313, !DIExpression(), !1422)
  %338 = addrspacecast ptr addrspace(271) %337 to ptr, !dbg !1824
  call void @Flash_FindLabel(ptr noundef %338, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #3, !dbg !1825
  call void @Flash_ClipGotoLabel(ptr noundef %338, ptr noundef nonnull %10, ptr noundef nonnull @.str.28) #3, !dbg !1826
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !1827
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !1827
  %339 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1828
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 20, !dbg !1829
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !1829
  %342 = addrspacecast ptr addrspace(271) %341 to ptr, !dbg !1828
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 312, !dbg !1830
  %344 = load i32, ptr addrspace(271) %343, align 4, !dbg !1830
  call void @Voice_PlayWithSubtitle(ptr noundef %342, i32 noundef 34259, i32 noundef %344) #3, !dbg !1831
  %345 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1832
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 300, !dbg !1833
  store i32 3, ptr addrspace(271) %346, align 4, !dbg !1834
  %347 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !1835
  br label %555, !dbg !1836

348:                                              ; preds = %308
  %349 = and i32 %309, 1024, !dbg !1837
  %350 = icmp eq i32 %349, 0, !dbg !1838
  br i1 %350, label %555, label %351, !dbg !1839

351:                                              ; preds = %348
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1840
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !1841
  tail call void @Flash_GotoLabel(ptr noundef %353, ptr noundef nonnull @.str.35, i32 noundef 1) #3, !dbg !1842
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1420, ptr %9, !DIExpression(), !1415)
    #dbg_value(i32 0, !1308, !DIExpression(), !1415)
    #dbg_value(i32 2, !1309, !DIExpression(), !1415)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1415)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !1843
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !1844
  %354 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1845
    #dbg_value(!DIArgList(ptr addrspace(271) %354, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1415)
  %355 = call ptr @strcpy(ptr noundef nonnull %9, ptr noundef nonnull @.str.14) #3, !dbg !1846
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 24, !dbg !1847
    #dbg_value(!DIArgList(ptr addrspace(271) %356, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1415)
    #dbg_value(ptr addrspace(271) %356, !1313, !DIExpression(), !1415)
  %357 = addrspacecast ptr addrspace(271) %356 to ptr, !dbg !1848
  call void @Flash_FindLabel(ptr noundef %357, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #3, !dbg !1849
  call void @Flash_ClipGotoLabel(ptr noundef %357, ptr noundef nonnull %8, ptr noundef nonnull @.str.27) #3, !dbg !1850
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !1851
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !1851
  %358 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1852
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %358, i32 300, !dbg !1853
  store i32 1, ptr addrspace(271) %359, align 4, !dbg !1854
  %360 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !1855
  br label %555, !dbg !1856

361:                                              ; preds = %41
  %362 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1857
  %363 = and i32 %362, 1, !dbg !1858
  %364 = icmp eq i32 %363, 0, !dbg !1859
  br i1 %364, label %401, label %365, !dbg !1860

365:                                              ; preds = %361
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1861
  %367 = load i32, ptr addrspace(271) %366, align 4, !dbg !1862
  %368 = icmp eq i32 %367, 1, !dbg !1863
  br i1 %368, label %369, label %401, !dbg !1864

369:                                              ; preds = %365
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1413, ptr %7, !DIExpression(), !1411)
    #dbg_value(i32 0, !1308, !DIExpression(), !1411)
    #dbg_value(i32 3, !1309, !DIExpression(), !1411)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !1411)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !1865
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !1866
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1411)
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 280, !dbg !1867
  %371 = load i32, ptr addrspace(271) %370, align 4, !dbg !1867
  %372 = add nsw i32 %371, 1, !dbg !1868
  %373 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.21, i32 noundef %372) #3, !dbg !1869
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1870
    #dbg_value(!DIArgList(ptr addrspace(271) %374, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1411)
    #dbg_value(ptr addrspace(271) %374, !1313, !DIExpression(), !1411)
  %375 = addrspacecast ptr addrspace(271) %374 to ptr, !dbg !1871
  call void @Flash_FindLabel(ptr noundef %375, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #3, !dbg !1872
  call void @Flash_ClipGotoLabel(ptr noundef %375, ptr noundef nonnull %6, ptr noundef nonnull @.str.27) #3, !dbg !1873
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !1874
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !1874
  %376 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1875
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 268, !dbg !1876
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 300, !dbg !1877
  %379 = load i32, ptr addrspace(271) %378, align 4, !dbg !1877
  %380 = getelementptr inbounds i32, ptr addrspace(271) %377, i32 %379, !dbg !1875
  %381 = load i32, ptr addrspace(271) %380, align 4, !dbg !1878
  %382 = add nsw i32 %381, -1, !dbg !1879
  store i32 %382, ptr addrspace(271) %380, align 4, !dbg !1880
  %383 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1881
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 268, !dbg !1883
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 300, !dbg !1884
  %386 = load i32, ptr addrspace(271) %385, align 4, !dbg !1884
  %387 = getelementptr inbounds i32, ptr addrspace(271) %384, i32 %386, !dbg !1881
  %388 = load i32, ptr addrspace(271) %387, align 4, !dbg !1881
  %389 = icmp slt i32 %388, 0, !dbg !1885
  br i1 %389, label %390, label %392, !dbg !1886

390:                                              ; preds = %369
  store i32 2, ptr addrspace(271) %387, align 4, !dbg !1887
  %391 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1889
  br label %392, !dbg !1890

392:                                              ; preds = %390, %369
  %393 = phi ptr addrspace(271) [ %391, %390 ], [ %383, %369 ], !dbg !1889
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1409, ptr %5, !DIExpression(), !1406)
    #dbg_value(i32 0, !1308, !DIExpression(), !1406)
    #dbg_value(i32 3, !1309, !DIExpression(), !1406)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !1406)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1891
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1892
    #dbg_value(!DIArgList(ptr addrspace(271) %393, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1406)
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 280, !dbg !1893
  %395 = load i32, ptr addrspace(271) %394, align 4, !dbg !1893
  %396 = add nsw i32 %395, 1, !dbg !1894
  %397 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.21, i32 noundef %396) #3, !dbg !1895
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 24, !dbg !1896
    #dbg_value(!DIArgList(ptr addrspace(271) %398, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1406)
    #dbg_value(ptr addrspace(271) %398, !1313, !DIExpression(), !1406)
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !1897
  call void @Flash_FindLabel(ptr noundef %399, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #3, !dbg !1898
  call void @Flash_ClipGotoLabel(ptr noundef %399, ptr noundef nonnull %4, ptr noundef nonnull @.str.28) #3, !dbg !1899
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1900
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1900
  %400 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1901
  br label %555, !dbg !1902

401:                                              ; preds = %365, %361
  %402 = and i32 %362, 2, !dbg !1903
  %403 = icmp eq i32 %402, 0, !dbg !1904
  br i1 %403, label %426, label %404, !dbg !1905

404:                                              ; preds = %401
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1906
  %406 = load i32, ptr addrspace(271) %405, align 4, !dbg !1907
  %407 = icmp eq i32 %406, 1, !dbg !1908
  br i1 %407, label %408, label %426, !dbg !1909

408:                                              ; preds = %404
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 3, ptr noundef nonnull @.str.27) #5, !dbg !1910
  %409 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1912
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 268, !dbg !1913
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 300, !dbg !1914
  %412 = load i32, ptr addrspace(271) %411, align 4, !dbg !1914
  %413 = getelementptr inbounds i32, ptr addrspace(271) %410, i32 %412, !dbg !1912
  %414 = load i32, ptr addrspace(271) %413, align 4, !dbg !1915
  %415 = add nsw i32 %414, 1, !dbg !1916
  store i32 %415, ptr addrspace(271) %413, align 4, !dbg !1917
  %416 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1918
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 268, !dbg !1920
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 300, !dbg !1921
  %419 = load i32, ptr addrspace(271) %418, align 4, !dbg !1921
  %420 = getelementptr inbounds i32, ptr addrspace(271) %417, i32 %419, !dbg !1918
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !1918
  %422 = icmp sgt i32 %421, 2, !dbg !1922
  br i1 %422, label %423, label %424, !dbg !1923

423:                                              ; preds = %408
  store i32 0, ptr addrspace(271) %420, align 4, !dbg !1924
  br label %424, !dbg !1926

424:                                              ; preds = %423, %408
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 3, ptr noundef nonnull @.str.28) #5, !dbg !1927
  %425 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !1928
  br label %555, !dbg !1929

426:                                              ; preds = %404, %401
  %427 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1930
  %428 = and i32 %427, 512, !dbg !1931
  %429 = icmp eq i32 %428, 0, !dbg !1932
  br i1 %429, label %463, label %430, !dbg !1933

430:                                              ; preds = %426
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1934
  %432 = addrspacecast ptr addrspace(271) %431 to ptr, !dbg !1935
  tail call void @Flash_GotoLabel(ptr noundef %432, ptr noundef nonnull @.str.36, i32 noundef 1) #3, !dbg !1936
  %433 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1937
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %433, i32 312, !dbg !1938
  store i32 31, ptr addrspace(271) %434, align 4, !dbg !1939
  %435 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1940
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 268, !dbg !1942
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !1940
  %438 = icmp eq i32 %437, 1, !dbg !1943
  br i1 %438, label %446, label %439, !dbg !1944

439:                                              ; preds = %430
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 312, !dbg !1945
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !1947
  %442 = add nsw i32 %441, 1, !dbg !1948
  store i32 %442, ptr addrspace(271) %440, align 4, !dbg !1949
  %443 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1950
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 284, !dbg !1950
  store i32 0, ptr addrspace(271) %444, align 4, !dbg !1951
  %445 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1952
  br label %446, !dbg !1953

446:                                              ; preds = %439, %430
  %447 = phi ptr addrspace(271) [ %445, %439 ], [ %435, %430 ], !dbg !1952
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1404, ptr %3, !DIExpression(), !1397)
    #dbg_value(i32 0, !1308, !DIExpression(), !1397)
    #dbg_value(i32 3, !1309, !DIExpression(), !1397)
    #dbg_value(ptr @.str.30, !1310, !DIExpression(), !1397)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1954
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1955
    #dbg_value(!DIArgList(ptr addrspace(271) %447, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1397)
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 280, !dbg !1956
  %449 = load i32, ptr addrspace(271) %448, align 4, !dbg !1956
  %450 = add nsw i32 %449, 1, !dbg !1957
  %451 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef %450) #3, !dbg !1958
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 24, !dbg !1959
    #dbg_value(!DIArgList(ptr addrspace(271) %452, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1397)
    #dbg_value(ptr addrspace(271) %452, !1313, !DIExpression(), !1397)
  %453 = addrspacecast ptr addrspace(271) %452 to ptr, !dbg !1960
  call void @Flash_FindLabel(ptr noundef %453, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #3, !dbg !1961
  call void @Flash_ClipGotoLabel(ptr noundef %453, ptr noundef nonnull %2, ptr noundef nonnull @.str.30) #3, !dbg !1962
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1963
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1963
  %454 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1964
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %454, i32 20, !dbg !1965
  %456 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !1965
  %457 = addrspacecast ptr addrspace(271) %456 to ptr, !dbg !1964
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %454, i32 312, !dbg !1966
  %459 = load i32, ptr addrspace(271) %458, align 4, !dbg !1966
  call void @Voice_PlayWithSubtitle(ptr noundef %457, i32 noundef 34259, i32 noundef %459) #3, !dbg !1967
  %460 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1968
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 300, !dbg !1969
  store i32 4, ptr addrspace(271) %461, align 4, !dbg !1970
  %462 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !1971
  br label %555, !dbg !1972

463:                                              ; preds = %426
  %464 = and i32 %427, 1024, !dbg !1973
  %465 = icmp eq i32 %464, 0, !dbg !1975
  br i1 %465, label %555, label %466, !dbg !1976

466:                                              ; preds = %463
  %467 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1977
  %468 = addrspacecast ptr addrspace(271) %467 to ptr, !dbg !1979
  tail call void @Flash_GotoLabel(ptr noundef %468, ptr noundef nonnull @.str.37, i32 noundef 1) #3, !dbg !1980
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 3, ptr noundef nonnull @.str.27) #5, !dbg !1981
  %469 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1982
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 272, !dbg !1982
  %471 = load i32, ptr addrspace(271) %470, align 4, !dbg !1982
  %472 = mul nsw i32 %471, 50, !dbg !1983
  %473 = add nsw i32 %472, 151, !dbg !1984
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 308, !dbg !1985
  store i32 %473, ptr addrspace(271) %474, align 4, !dbg !1986
  %475 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !1987
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 300, !dbg !1988
  store i32 2, ptr addrspace(271) %476, align 4, !dbg !1989
  %477 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !1990
  br label %555, !dbg !1991

478:                                              ; preds = %41
  %479 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1992
  %480 = and i32 %479, 1, !dbg !1994
  %481 = icmp eq i32 %480, 0, !dbg !1995
  br i1 %481, label %500, label %482, !dbg !1996

482:                                              ; preds = %478
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1997
  %484 = load i32, ptr addrspace(271) %483, align 4, !dbg !1998
  %485 = icmp eq i32 %484, 1, !dbg !1999
  br i1 %485, label %486, label %500, !dbg !2000

486:                                              ; preds = %482
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 284, !dbg !2001
  %488 = load i32, ptr addrspace(271) %487, align 4, !dbg !2003
  %489 = add nsw i32 %488, -1, !dbg !2004
  store i32 %489, ptr addrspace(271) %487, align 4, !dbg !2005
  %490 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2006
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 268, !dbg !2008
  %492 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 300, !dbg !2009
  %493 = load i32, ptr addrspace(271) %492, align 4, !dbg !2009
  %494 = getelementptr inbounds i32, ptr addrspace(271) %491, i32 %493, !dbg !2006
  %495 = load i32, ptr addrspace(271) %494, align 4, !dbg !2006
  %496 = icmp slt i32 %495, 0, !dbg !2010
  br i1 %496, label %497, label %498, !dbg !2011

497:                                              ; preds = %486
  store i32 7, ptr addrspace(271) %494, align 4, !dbg !2012
  br label %498, !dbg !2014

498:                                              ; preds = %497, %486
  %499 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !2015
  br label %555, !dbg !2016

500:                                              ; preds = %482, %478
  %501 = and i32 %479, 2, !dbg !2017
  %502 = icmp eq i32 %501, 0, !dbg !2019
  br i1 %502, label %521, label %503, !dbg !2020

503:                                              ; preds = %500
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !2021
  %505 = load i32, ptr addrspace(271) %504, align 4, !dbg !2022
  %506 = icmp eq i32 %505, 1, !dbg !2023
  br i1 %506, label %507, label %521, !dbg !2024

507:                                              ; preds = %503
  %508 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 284, !dbg !2025
  %509 = load i32, ptr addrspace(271) %508, align 4, !dbg !2027
  %510 = add nsw i32 %509, 1, !dbg !2028
  store i32 %510, ptr addrspace(271) %508, align 4, !dbg !2029
  %511 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2030
  %512 = getelementptr inbounds nuw i8, ptr addrspace(271) %511, i32 268, !dbg !2032
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %511, i32 300, !dbg !2033
  %514 = load i32, ptr addrspace(271) %513, align 4, !dbg !2033
  %515 = getelementptr inbounds i32, ptr addrspace(271) %512, i32 %514, !dbg !2030
  %516 = load i32, ptr addrspace(271) %515, align 4, !dbg !2030
  %517 = icmp sgt i32 %516, 7, !dbg !2034
  br i1 %517, label %518, label %519, !dbg !2035

518:                                              ; preds = %507
  store i32 0, ptr addrspace(271) %515, align 4, !dbg !2036
  br label %519, !dbg !2038

519:                                              ; preds = %518, %507
  %520 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #3, !dbg !2039
  br label %555, !dbg !2040

521:                                              ; preds = %503, %500
  %522 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2041
  %523 = and i32 %522, 512, !dbg !2043
  %524 = icmp eq i32 %523, 0, !dbg !2044
  br i1 %524, label %528, label %525, !dbg !2045

525:                                              ; preds = %521
  %526 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 308, !dbg !2046
  store i32 451, ptr addrspace(271) %526, align 4, !dbg !2048
  %527 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2049
  br label %555, !dbg !2050

528:                                              ; preds = %521
  %529 = and i32 %522, 1024, !dbg !2051
  %530 = icmp eq i32 %529, 0, !dbg !2053
  br i1 %530, label %555, label %531, !dbg !2054

531:                                              ; preds = %528
  %532 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !2055
  %533 = addrspacecast ptr addrspace(271) %532 to ptr, !dbg !2057
  tail call void @Flash_GotoLabel(ptr noundef %533, ptr noundef nonnull @.str.38, i32 noundef 1) #3, !dbg !2058
  %534 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2059
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 312, !dbg !2060
  store i32 29, ptr addrspace(271) %535, align 4, !dbg !2061
  %536 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2062
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 268, !dbg !2064
  %538 = load i32, ptr addrspace(271) %537, align 4, !dbg !2062
  %539 = icmp eq i32 %538, 1, !dbg !2065
  br i1 %539, label %545, label %540, !dbg !2066

540:                                              ; preds = %531
  %541 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 312, !dbg !2067
  %542 = load i32, ptr addrspace(271) %541, align 4, !dbg !2069
  %543 = add nsw i32 %542, 1, !dbg !2070
  store i32 %543, ptr addrspace(271) %541, align 4, !dbg !2071
  %544 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2072
  br label %545, !dbg !2073

545:                                              ; preds = %540, %531
  %546 = phi ptr addrspace(271) [ %544, %540 ], [ %536, %531 ], !dbg !2072
  %547 = getelementptr inbounds nuw i8, ptr addrspace(271) %546, i32 20, !dbg !2074
  %548 = load ptr addrspace(271), ptr addrspace(271) %547, align 4, !dbg !2074
  %549 = addrspacecast ptr addrspace(271) %548 to ptr, !dbg !2072
  %550 = getelementptr inbounds nuw i8, ptr addrspace(271) %546, i32 312, !dbg !2075
  %551 = load i32, ptr addrspace(271) %550, align 4, !dbg !2075
  tail call void @Voice_PlayWithSubtitle(ptr noundef %549, i32 noundef 34259, i32 noundef %551) #3, !dbg !2076
  %552 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2077
  %553 = getelementptr inbounds nuw i8, ptr addrspace(271) %552, i32 300, !dbg !2078
  store i32 3, ptr addrspace(271) %553, align 4, !dbg !2079
  %554 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2080
  br label %555, !dbg !2081

555:                                              ; preds = %498, %525, %545, %528, %519, %392, %446, %466, %463, %424, %331, %351, %348, %206, %266, %278, %254, %287, %302, %299, %241, %72, %167, %174, %171, %121, %1, %41
  ret void, !dbg !2082
}

; Function Attrs: noimplicitfloat
declare !dbg !2083 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2086 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2089 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TourMenu_UpdateSeq() local_unnamed_addr #0 !dbg !2092 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !2093
    #dbg_assign(i1 poison, !1311, !DIExpression(), !2093, ptr %1, !DIExpression(), !2094)
  %2 = alloca [64 x i8], align 16, !DIAssignID !2097
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !2098
    #dbg_assign(i1 poison, !1311, !DIExpression(), !2098, ptr %3, !DIExpression(), !2099)
  %4 = alloca [64 x i8], align 16, !DIAssignID !2101
  %5 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2102
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 308, !dbg !2104
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2104
  switch i32 %7, label %536 [
    i32 453, label %525
    i32 1, label %8
    i32 3, label %20
    i32 5, label %34
    i32 7, label %48
    i32 2, label %74
    i32 4, label %74
    i32 6, label %74
    i32 51, label %92
    i32 52, label %102
    i32 53, label %108
    i32 54, label %120
    i32 55, label %138
    i32 56, label %145
    i32 57, label %151
    i32 101, label %171
    i32 103, label %183
    i32 102, label %195
    i32 104, label %195
    i32 105, label %213
    i32 151, label %238
    i32 152, label %250
    i32 153, label %275
    i32 201, label %287
    i32 202, label %299
    i32 203, label %324
    i32 251, label %336
    i32 252, label %348
    i32 253, label %373
    i32 301, label %385
    i32 302, label %397
    i32 303, label %422
    i32 351, label %434
    i32 352, label %446
    i32 353, label %471
    i32 401, label %483
    i32 451, label %495
    i32 452, label %507
  ], !dbg !2105

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2106
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !2107
  %10 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2108
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 308, !dbg !2109
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2110
  %13 = add nsw i32 %12, 1, !dbg !2111
  store i32 %13, ptr addrspace(271) %11, align 4, !dbg !2112
  %14 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2113
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !2114
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2114
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2113
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 312, !dbg !2115
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2115
  tail call void @Voice_PlayWithSubtitle(ptr noundef %17, i32 noundef 34259, i32 noundef %19) #3, !dbg !2116
  br label %536, !dbg !2117

20:                                               ; preds = %0
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2118
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2118
  %23 = add nsw i32 %22, 1, !dbg !2119
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !2120
  %24 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2121
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 308, !dbg !2122
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2123
  %27 = add nsw i32 %26, 1, !dbg !2124
  store i32 %27, ptr addrspace(271) %25, align 4, !dbg !2125
  %28 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2126
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !2127
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !2127
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2126
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 312, !dbg !2128
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2128
  tail call void @Voice_PlayWithSubtitle(ptr noundef %31, i32 noundef 34259, i32 noundef %33) #3, !dbg !2129
  br label %536, !dbg !2130

34:                                               ; preds = %0
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2131
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2131
  %37 = add nsw i32 %36, 1, !dbg !2132
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !2133
  %38 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2134
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 308, !dbg !2135
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2136
  %41 = add nsw i32 %40, 1, !dbg !2137
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !2138
  %42 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2139
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 20, !dbg !2140
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2140
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2139
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 312, !dbg !2141
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2141
  tail call void @Voice_PlayWithSubtitle(ptr noundef %45, i32 noundef 34259, i32 noundef %47) #3, !dbg !2142
  br label %536, !dbg !2143

48:                                               ; preds = %0
  %49 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2144
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 2568, !dbg !2145
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !2146
  %52 = or i32 %51, 32, !dbg !2147
  store i32 %52, ptr addrspace(271) %50, align 8, !dbg !2148
  %53 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2149
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 264, !dbg !2151
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !2151
  %56 = and i32 %55, 16, !dbg !2152
  %57 = icmp eq i32 %56, 0, !dbg !2153
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 312, !dbg !2154
  br i1 %57, label %62, label %59, !dbg !2155

59:                                               ; preds = %48
  store i32 -1, ptr addrspace(271) %58, align 4, !dbg !2156
  tail call void @Voice_StopWithLip() #3, !dbg !2158
  %60 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2159
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 308, !dbg !2160
  store i32 51, ptr addrspace(271) %61, align 4, !dbg !2161
  br label %536, !dbg !2162

62:                                               ; preds = %48
  store i32 3, ptr addrspace(271) %58, align 4, !dbg !2163
  %63 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2165
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 20, !dbg !2166
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !2166
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !2165
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 312, !dbg !2167
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2167
  tail call void @Voice_PlayWithSubtitle(ptr noundef %66, i32 noundef 34259, i32 noundef %68) #3, !dbg !2168
  %69 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2169
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 24, !dbg !2170
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !2171
  tail call void @Flash_GotoLabel(ptr noundef %71, ptr noundef nonnull @.str.39, i32 noundef 1) #3, !dbg !2172
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.28) #5, !dbg !2173
  %72 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2174
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 308, !dbg !2175
  store i32 0, ptr addrspace(271) %73, align 4, !dbg !2176
  br label %536

74:                                               ; preds = %0, %0, %0
  %75 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2177
  %76 = icmp eq i32 %75, 5, !dbg !2179
  br i1 %76, label %77, label %82, !dbg !2180

77:                                               ; preds = %74
  %78 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2181
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 308, !dbg !2183
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !2184
  %81 = add nsw i32 %80, 1, !dbg !2185
  store i32 %81, ptr addrspace(271) %79, align 4, !dbg !2186
  br label %536, !dbg !2187

82:                                               ; preds = %74
  %83 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2188
  %84 = and i32 %83, 512, !dbg !2190
  %85 = icmp eq i32 %84, 0, !dbg !2191
  br i1 %85, label %536, label %86, !dbg !2192

86:                                               ; preds = %82
  %87 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2193
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 308, !dbg !2195
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !2196
  %90 = add nsw i32 %89, 1, !dbg !2197
  store i32 %90, ptr addrspace(271) %88, align 4, !dbg !2198
  %91 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2199
  br label %536, !dbg !2200

92:                                               ; preds = %0
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !2201
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !2202
  tail call void @Flash_Play(ptr noundef %94, i32 noundef 1) #3, !dbg !2203
  %95 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2204
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 68, !dbg !2204
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2205
  tail call void @Flash_GotoLabel(ptr noundef %97, ptr noundef nonnull @.str.40, i32 noundef 1) #3, !dbg !2206
  %98 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2207
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 308, !dbg !2208
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !2209
  %101 = add nsw i32 %100, 1, !dbg !2210
  store i32 %101, ptr addrspace(271) %99, align 4, !dbg !2211
  br label %536, !dbg !2212

102:                                              ; preds = %0
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !2213
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !2213
  %105 = and i32 %104, 1, !dbg !2215
  %106 = icmp eq i32 %105, 0, !dbg !2216
  br i1 %106, label %536, label %107, !dbg !2217

107:                                              ; preds = %102
  store i32 53, ptr addrspace(271) %6, align 4, !dbg !2218
  br label %536, !dbg !2220

108:                                              ; preds = %0
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2221
  store i32 4, ptr addrspace(271) %109, align 4, !dbg !2222
  %110 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2223
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 308, !dbg !2224
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !2225
  %113 = add nsw i32 %112, 1, !dbg !2226
  store i32 %113, ptr addrspace(271) %111, align 4, !dbg !2227
  %114 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2228
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 20, !dbg !2229
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !2229
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !2228
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 312, !dbg !2230
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !2230
  tail call void @Voice_PlayWithSubtitle(ptr noundef %117, i32 noundef 34259, i32 noundef %119) #3, !dbg !2231
  br label %536, !dbg !2232

120:                                              ; preds = %0
  %121 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2233
  %122 = icmp eq i32 %121, 5, !dbg !2235
  br i1 %122, label %123, label %128, !dbg !2236

123:                                              ; preds = %120
  %124 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2237
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 308, !dbg !2239
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !2240
  %127 = add nsw i32 %126, 1, !dbg !2241
  store i32 %127, ptr addrspace(271) %125, align 4, !dbg !2242
  br label %536, !dbg !2243

128:                                              ; preds = %120
  %129 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2244
  %130 = and i32 %129, 512, !dbg !2246
  %131 = icmp eq i32 %130, 0, !dbg !2247
  br i1 %131, label %536, label %132, !dbg !2248

132:                                              ; preds = %128
  %133 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2249
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 308, !dbg !2251
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !2252
  %136 = add nsw i32 %135, 1, !dbg !2253
  store i32 %136, ptr addrspace(271) %134, align 4, !dbg !2254
  %137 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2255
  br label %536, !dbg !2256

138:                                              ; preds = %0
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !2257
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !2258
  tail call void @Flash_GotoLabel(ptr noundef %140, ptr noundef nonnull @.str.41, i32 noundef 1) #3, !dbg !2259
  %141 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2260
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 308, !dbg !2261
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !2262
  %144 = add nsw i32 %143, 1, !dbg !2263
  store i32 %144, ptr addrspace(271) %142, align 4, !dbg !2264
  br label %536, !dbg !2265

145:                                              ; preds = %0
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !2266
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !2266
  %148 = and i32 %147, 1, !dbg !2268
  %149 = icmp eq i32 %148, 0, !dbg !2269
  br i1 %149, label %536, label %150, !dbg !2270

150:                                              ; preds = %145
  store i32 57, ptr addrspace(271) %6, align 4, !dbg !2271
  br label %536, !dbg !2273

151:                                              ; preds = %0
  %152 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2274
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 2568, !dbg !2276
  %154 = load i32, ptr addrspace(271) %153, align 8, !dbg !2276
  %155 = and i32 %154, 64, !dbg !2277
  %156 = icmp eq i32 %155, 0, !dbg !2278
  br i1 %156, label %157, label %158, !dbg !2279

157:                                              ; preds = %151
  store i32 101, ptr addrspace(271) %6, align 4, !dbg !2280
  br label %536, !dbg !2282

158:                                              ; preds = %151
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2283
  store i32 3, ptr addrspace(271) %159, align 4, !dbg !2285
  %160 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2286
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 20, !dbg !2287
  %162 = load ptr addrspace(271), ptr addrspace(271) %161, align 4, !dbg !2287
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !2286
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 312, !dbg !2288
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !2288
  tail call void @Voice_PlayWithSubtitle(ptr noundef %163, i32 noundef 34259, i32 noundef %165) #3, !dbg !2289
  %166 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2290
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 24, !dbg !2291
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !2292
  tail call void @Flash_GotoLabel(ptr noundef %168, ptr noundef nonnull @.str.39, i32 noundef 1) #3, !dbg !2293
  tail call void @TourMenu_ClipGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.28) #5, !dbg !2294
  %169 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2295
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 308, !dbg !2296
  store i32 0, ptr addrspace(271) %170, align 4, !dbg !2297
  br label %536

171:                                              ; preds = %0
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2298
  store i32 5, ptr addrspace(271) %172, align 4, !dbg !2299
  %173 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2300
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 308, !dbg !2301
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !2302
  %176 = add nsw i32 %175, 1, !dbg !2303
  store i32 %176, ptr addrspace(271) %174, align 4, !dbg !2304
  %177 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2305
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 20, !dbg !2306
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !2306
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !2305
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 312, !dbg !2307
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !2307
  tail call void @Voice_PlayWithSubtitle(ptr noundef %180, i32 noundef 34259, i32 noundef %182) #3, !dbg !2308
  br label %536, !dbg !2309

183:                                              ; preds = %0
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2310
  store i32 9, ptr addrspace(271) %184, align 4, !dbg !2311
  %185 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2312
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 308, !dbg !2313
  %187 = load i32, ptr addrspace(271) %186, align 4, !dbg !2314
  %188 = add nsw i32 %187, 1, !dbg !2315
  store i32 %188, ptr addrspace(271) %186, align 4, !dbg !2316
  %189 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2317
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 20, !dbg !2318
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2318
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !2317
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 312, !dbg !2319
  %194 = load i32, ptr addrspace(271) %193, align 4, !dbg !2319
  tail call void @Voice_PlayWithSubtitle(ptr noundef %192, i32 noundef 34259, i32 noundef %194) #3, !dbg !2320
  br label %536, !dbg !2321

195:                                              ; preds = %0, %0
  %196 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2322
  %197 = icmp eq i32 %196, 5, !dbg !2324
  br i1 %197, label %198, label %203, !dbg !2325

198:                                              ; preds = %195
  %199 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2326
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 308, !dbg !2328
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !2329
  %202 = add nsw i32 %201, 1, !dbg !2330
  store i32 %202, ptr addrspace(271) %200, align 4, !dbg !2331
  br label %536, !dbg !2332

203:                                              ; preds = %195
  %204 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2333
  %205 = and i32 %204, 512, !dbg !2335
  %206 = icmp eq i32 %205, 0, !dbg !2336
  br i1 %206, label %536, label %207, !dbg !2337

207:                                              ; preds = %203
  %208 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2338
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 308, !dbg !2340
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !2341
  %211 = add nsw i32 %210, 1, !dbg !2342
  store i32 %211, ptr addrspace(271) %209, align 4, !dbg !2343
  %212 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2344
  br label %536, !dbg !2345

213:                                              ; preds = %0
  %214 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2346
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 2568, !dbg !2347
  %216 = load i32, ptr addrspace(271) %215, align 8, !dbg !2348
  %217 = or i32 %216, 64, !dbg !2349
  store i32 %217, ptr addrspace(271) %215, align 8, !dbg !2350
  %218 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2351
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 312, !dbg !2352
  store i32 3, ptr addrspace(271) %219, align 4, !dbg !2353
  %220 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2354
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 20, !dbg !2355
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !2355
  %223 = addrspacecast ptr addrspace(271) %222 to ptr, !dbg !2354
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 312, !dbg !2356
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !2356
  tail call void @Voice_PlayWithSubtitle(ptr noundef %223, i32 noundef 34259, i32 noundef %225) #3, !dbg !2357
  %226 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2358
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 24, !dbg !2359
  %228 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !2360
  tail call void @Flash_GotoLabel(ptr noundef %228, ptr noundef nonnull @.str.39, i32 noundef 1) #3, !dbg !2361
    #dbg_assign(i1 poison, !1312, !DIExpression(), !2101, ptr %4, !DIExpression(), !2099)
    #dbg_value(i32 0, !1308, !DIExpression(), !2099)
    #dbg_value(i32 0, !1309, !DIExpression(), !2099)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !2099)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !2362
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !2363
  %229 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2364
    #dbg_value(!DIArgList(ptr addrspace(271) %229, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2099)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 268, !dbg !2365
  %231 = load i32, ptr addrspace(271) %230, align 4, !dbg !2366
  %232 = add nsw i32 %231, 1, !dbg !2367
  %233 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %232) #3, !dbg !2368
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 24, !dbg !2369
    #dbg_value(!DIArgList(ptr addrspace(271) %234, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2099)
    #dbg_value(ptr addrspace(271) %234, !1313, !DIExpression(), !2099)
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !2370
  call void @Flash_FindLabel(ptr noundef %235, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #3, !dbg !2371
  call void @Flash_ClipGotoLabel(ptr noundef %235, ptr noundef nonnull %3, ptr noundef nonnull @.str.28) #3, !dbg !2372
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !2373
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !2373
  %236 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2374
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 308, !dbg !2375
  store i32 0, ptr addrspace(271) %237, align 4, !dbg !2376
  br label %536, !dbg !2377

238:                                              ; preds = %0
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2378
  store i32 18, ptr addrspace(271) %239, align 4, !dbg !2379
  %240 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2380
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 308, !dbg !2381
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !2382
  %243 = add nsw i32 %242, 1, !dbg !2383
  store i32 %243, ptr addrspace(271) %241, align 4, !dbg !2384
  %244 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2385
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 20, !dbg !2386
  %246 = load ptr addrspace(271), ptr addrspace(271) %245, align 4, !dbg !2386
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !2385
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 312, !dbg !2387
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !2387
  tail call void @Voice_PlayWithSubtitle(ptr noundef %247, i32 noundef 34259, i32 noundef %249) #3, !dbg !2388
  br label %536, !dbg !2389

250:                                              ; preds = %0
  %251 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2390
  %252 = icmp eq i32 %251, 5, !dbg !2392
  br i1 %252, label %253, label %258, !dbg !2393

253:                                              ; preds = %250
  %254 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2394
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 308, !dbg !2396
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !2397
  %257 = add nsw i32 %256, 1, !dbg !2398
  store i32 %257, ptr addrspace(271) %255, align 4, !dbg !2399
  br label %536, !dbg !2400

258:                                              ; preds = %250
  %259 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2401
  %260 = and i32 %259, 512, !dbg !2403
  %261 = icmp eq i32 %260, 0, !dbg !2404
  br i1 %261, label %268, label %262, !dbg !2405

262:                                              ; preds = %258
  %263 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2406
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 308, !dbg !2408
  %265 = load i32, ptr addrspace(271) %264, align 4, !dbg !2409
  %266 = add nsw i32 %265, 1, !dbg !2410
  store i32 %266, ptr addrspace(271) %264, align 4, !dbg !2411
  %267 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2412
  br label %536, !dbg !2413

268:                                              ; preds = %258
  %269 = and i32 %259, 1024, !dbg !2414
  %270 = icmp eq i32 %269, 0, !dbg !2416
  br i1 %270, label %536, label %271, !dbg !2417

271:                                              ; preds = %268
  %272 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2418
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 308, !dbg !2420
  store i32 401, ptr addrspace(271) %273, align 4, !dbg !2421
  %274 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2422
  br label %536, !dbg !2423

275:                                              ; preds = %0
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2424
  %277 = load i32, ptr addrspace(271) %276, align 4, !dbg !2424
  %278 = add nsw i32 %277, 1, !dbg !2425
  store i32 %278, ptr addrspace(271) %276, align 4, !dbg !2426
  %279 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2427
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 308, !dbg !2428
  store i32 0, ptr addrspace(271) %280, align 4, !dbg !2429
  %281 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2430
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 20, !dbg !2431
  %283 = load ptr addrspace(271), ptr addrspace(271) %282, align 4, !dbg !2431
  %284 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !2430
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 312, !dbg !2432
  %286 = load i32, ptr addrspace(271) %285, align 4, !dbg !2432
  tail call void @Voice_PlayWithSubtitle(ptr noundef %284, i32 noundef 34259, i32 noundef %286) #3, !dbg !2433
  br label %536, !dbg !2434

287:                                              ; preds = %0
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2435
  store i32 20, ptr addrspace(271) %288, align 4, !dbg !2436
  %289 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2437
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 308, !dbg !2438
  %291 = load i32, ptr addrspace(271) %290, align 4, !dbg !2439
  %292 = add nsw i32 %291, 1, !dbg !2440
  store i32 %292, ptr addrspace(271) %290, align 4, !dbg !2441
  %293 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2442
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 20, !dbg !2443
  %295 = load ptr addrspace(271), ptr addrspace(271) %294, align 4, !dbg !2443
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !2442
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 312, !dbg !2444
  %298 = load i32, ptr addrspace(271) %297, align 4, !dbg !2444
  tail call void @Voice_PlayWithSubtitle(ptr noundef %296, i32 noundef 34259, i32 noundef %298) #3, !dbg !2445
  br label %536, !dbg !2446

299:                                              ; preds = %0
  %300 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2447
  %301 = icmp eq i32 %300, 5, !dbg !2449
  br i1 %301, label %302, label %307, !dbg !2450

302:                                              ; preds = %299
  %303 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2451
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 308, !dbg !2453
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !2454
  %306 = add nsw i32 %305, 1, !dbg !2455
  store i32 %306, ptr addrspace(271) %304, align 4, !dbg !2456
  br label %536, !dbg !2457

307:                                              ; preds = %299
  %308 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2458
  %309 = and i32 %308, 512, !dbg !2460
  %310 = icmp eq i32 %309, 0, !dbg !2461
  br i1 %310, label %317, label %311, !dbg !2462

311:                                              ; preds = %307
  %312 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2463
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 308, !dbg !2465
  %314 = load i32, ptr addrspace(271) %313, align 4, !dbg !2466
  %315 = add nsw i32 %314, 1, !dbg !2467
  store i32 %315, ptr addrspace(271) %313, align 4, !dbg !2468
  %316 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2469
  br label %536, !dbg !2470

317:                                              ; preds = %307
  %318 = and i32 %308, 1024, !dbg !2471
  %319 = icmp eq i32 %318, 0, !dbg !2473
  br i1 %319, label %536, label %320, !dbg !2474

320:                                              ; preds = %317
  %321 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2475
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 308, !dbg !2477
  store i32 401, ptr addrspace(271) %322, align 4, !dbg !2478
  %323 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2479
  br label %536, !dbg !2480

324:                                              ; preds = %0
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2481
  %326 = load i32, ptr addrspace(271) %325, align 4, !dbg !2481
  %327 = add nsw i32 %326, 1, !dbg !2482
  store i32 %327, ptr addrspace(271) %325, align 4, !dbg !2483
  %328 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2484
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 308, !dbg !2485
  store i32 0, ptr addrspace(271) %329, align 4, !dbg !2486
  %330 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2487
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 20, !dbg !2488
  %332 = load ptr addrspace(271), ptr addrspace(271) %331, align 4, !dbg !2488
  %333 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !2487
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 312, !dbg !2489
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !2489
  tail call void @Voice_PlayWithSubtitle(ptr noundef %333, i32 noundef 34259, i32 noundef %335) #3, !dbg !2490
  br label %536, !dbg !2491

336:                                              ; preds = %0
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2492
  store i32 22, ptr addrspace(271) %337, align 4, !dbg !2493
  %338 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2494
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 308, !dbg !2495
  %340 = load i32, ptr addrspace(271) %339, align 4, !dbg !2496
  %341 = add nsw i32 %340, 1, !dbg !2497
  store i32 %341, ptr addrspace(271) %339, align 4, !dbg !2498
  %342 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2499
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 20, !dbg !2500
  %344 = load ptr addrspace(271), ptr addrspace(271) %343, align 4, !dbg !2500
  %345 = addrspacecast ptr addrspace(271) %344 to ptr, !dbg !2499
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 312, !dbg !2501
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !2501
  tail call void @Voice_PlayWithSubtitle(ptr noundef %345, i32 noundef 34259, i32 noundef %347) #3, !dbg !2502
  br label %536, !dbg !2503

348:                                              ; preds = %0
  %349 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2504
  %350 = icmp eq i32 %349, 5, !dbg !2506
  br i1 %350, label %351, label %356, !dbg !2507

351:                                              ; preds = %348
  %352 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2508
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 308, !dbg !2510
  %354 = load i32, ptr addrspace(271) %353, align 4, !dbg !2511
  %355 = add nsw i32 %354, 1, !dbg !2512
  store i32 %355, ptr addrspace(271) %353, align 4, !dbg !2513
  br label %536, !dbg !2514

356:                                              ; preds = %348
  %357 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2515
  %358 = and i32 %357, 512, !dbg !2517
  %359 = icmp eq i32 %358, 0, !dbg !2518
  br i1 %359, label %366, label %360, !dbg !2519

360:                                              ; preds = %356
  %361 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2520
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 308, !dbg !2522
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !2523
  %364 = add nsw i32 %363, 1, !dbg !2524
  store i32 %364, ptr addrspace(271) %362, align 4, !dbg !2525
  %365 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2526
  br label %536, !dbg !2527

366:                                              ; preds = %356
  %367 = and i32 %357, 1024, !dbg !2528
  %368 = icmp eq i32 %367, 0, !dbg !2530
  br i1 %368, label %536, label %369, !dbg !2531

369:                                              ; preds = %366
  %370 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2532
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 308, !dbg !2534
  store i32 401, ptr addrspace(271) %371, align 4, !dbg !2535
  %372 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2536
  br label %536, !dbg !2537

373:                                              ; preds = %0
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2538
  %375 = load i32, ptr addrspace(271) %374, align 4, !dbg !2538
  %376 = add nsw i32 %375, 1, !dbg !2539
  store i32 %376, ptr addrspace(271) %374, align 4, !dbg !2540
  %377 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2541
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 308, !dbg !2542
  store i32 0, ptr addrspace(271) %378, align 4, !dbg !2543
  %379 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2544
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 20, !dbg !2545
  %381 = load ptr addrspace(271), ptr addrspace(271) %380, align 4, !dbg !2545
  %382 = addrspacecast ptr addrspace(271) %381 to ptr, !dbg !2544
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 312, !dbg !2546
  %384 = load i32, ptr addrspace(271) %383, align 4, !dbg !2546
  tail call void @Voice_PlayWithSubtitle(ptr noundef %382, i32 noundef 34259, i32 noundef %384) #3, !dbg !2547
  br label %536, !dbg !2548

385:                                              ; preds = %0
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2549
  store i32 24, ptr addrspace(271) %386, align 4, !dbg !2550
  %387 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2551
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 308, !dbg !2552
  %389 = load i32, ptr addrspace(271) %388, align 4, !dbg !2553
  %390 = add nsw i32 %389, 1, !dbg !2554
  store i32 %390, ptr addrspace(271) %388, align 4, !dbg !2555
  %391 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2556
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 20, !dbg !2557
  %393 = load ptr addrspace(271), ptr addrspace(271) %392, align 4, !dbg !2557
  %394 = addrspacecast ptr addrspace(271) %393 to ptr, !dbg !2556
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 312, !dbg !2558
  %396 = load i32, ptr addrspace(271) %395, align 4, !dbg !2558
  tail call void @Voice_PlayWithSubtitle(ptr noundef %394, i32 noundef 34259, i32 noundef %396) #3, !dbg !2559
  br label %536, !dbg !2560

397:                                              ; preds = %0
  %398 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2561
  %399 = icmp eq i32 %398, 5, !dbg !2563
  br i1 %399, label %400, label %405, !dbg !2564

400:                                              ; preds = %397
  %401 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2565
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 308, !dbg !2567
  %403 = load i32, ptr addrspace(271) %402, align 4, !dbg !2568
  %404 = add nsw i32 %403, 1, !dbg !2569
  store i32 %404, ptr addrspace(271) %402, align 4, !dbg !2570
  br label %536, !dbg !2571

405:                                              ; preds = %397
  %406 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2572
  %407 = and i32 %406, 512, !dbg !2574
  %408 = icmp eq i32 %407, 0, !dbg !2575
  br i1 %408, label %415, label %409, !dbg !2576

409:                                              ; preds = %405
  %410 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2577
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 308, !dbg !2579
  %412 = load i32, ptr addrspace(271) %411, align 4, !dbg !2580
  %413 = add nsw i32 %412, 1, !dbg !2581
  store i32 %413, ptr addrspace(271) %411, align 4, !dbg !2582
  %414 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2583
  br label %536, !dbg !2584

415:                                              ; preds = %405
  %416 = and i32 %406, 1024, !dbg !2585
  %417 = icmp eq i32 %416, 0, !dbg !2587
  br i1 %417, label %536, label %418, !dbg !2588

418:                                              ; preds = %415
  %419 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2589
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 308, !dbg !2591
  store i32 401, ptr addrspace(271) %420, align 4, !dbg !2592
  %421 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2593
  br label %536, !dbg !2594

422:                                              ; preds = %0
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2595
  %424 = load i32, ptr addrspace(271) %423, align 4, !dbg !2595
  %425 = add nsw i32 %424, 1, !dbg !2596
  store i32 %425, ptr addrspace(271) %423, align 4, !dbg !2597
  %426 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2598
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 308, !dbg !2599
  store i32 0, ptr addrspace(271) %427, align 4, !dbg !2600
  %428 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2601
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 20, !dbg !2602
  %430 = load ptr addrspace(271), ptr addrspace(271) %429, align 4, !dbg !2602
  %431 = addrspacecast ptr addrspace(271) %430 to ptr, !dbg !2601
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 312, !dbg !2603
  %433 = load i32, ptr addrspace(271) %432, align 4, !dbg !2603
  tail call void @Voice_PlayWithSubtitle(ptr noundef %431, i32 noundef 34259, i32 noundef %433) #3, !dbg !2604
  br label %536, !dbg !2605

434:                                              ; preds = %0
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2606
  store i32 26, ptr addrspace(271) %435, align 4, !dbg !2607
  %436 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2608
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 308, !dbg !2609
  %438 = load i32, ptr addrspace(271) %437, align 4, !dbg !2610
  %439 = add nsw i32 %438, 1, !dbg !2611
  store i32 %439, ptr addrspace(271) %437, align 4, !dbg !2612
  %440 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2613
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %440, i32 20, !dbg !2614
  %442 = load ptr addrspace(271), ptr addrspace(271) %441, align 4, !dbg !2614
  %443 = addrspacecast ptr addrspace(271) %442 to ptr, !dbg !2613
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %440, i32 312, !dbg !2615
  %445 = load i32, ptr addrspace(271) %444, align 4, !dbg !2615
  tail call void @Voice_PlayWithSubtitle(ptr noundef %443, i32 noundef 34259, i32 noundef %445) #3, !dbg !2616
  br label %536, !dbg !2617

446:                                              ; preds = %0
  %447 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2618
  %448 = icmp eq i32 %447, 5, !dbg !2620
  br i1 %448, label %449, label %454, !dbg !2621

449:                                              ; preds = %446
  %450 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2622
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %450, i32 308, !dbg !2624
  %452 = load i32, ptr addrspace(271) %451, align 4, !dbg !2625
  %453 = add nsw i32 %452, 1, !dbg !2626
  store i32 %453, ptr addrspace(271) %451, align 4, !dbg !2627
  br label %536, !dbg !2628

454:                                              ; preds = %446
  %455 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2629
  %456 = and i32 %455, 512, !dbg !2631
  %457 = icmp eq i32 %456, 0, !dbg !2632
  br i1 %457, label %464, label %458, !dbg !2633

458:                                              ; preds = %454
  %459 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2634
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 308, !dbg !2636
  %461 = load i32, ptr addrspace(271) %460, align 4, !dbg !2637
  %462 = add nsw i32 %461, 1, !dbg !2638
  store i32 %462, ptr addrspace(271) %460, align 4, !dbg !2639
  %463 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2640
  br label %536, !dbg !2641

464:                                              ; preds = %454
  %465 = and i32 %455, 1024, !dbg !2642
  %466 = icmp eq i32 %465, 0, !dbg !2644
  br i1 %466, label %536, label %467, !dbg !2645

467:                                              ; preds = %464
  %468 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2646
  %469 = getelementptr inbounds nuw i8, ptr addrspace(271) %468, i32 308, !dbg !2648
  store i32 401, ptr addrspace(271) %469, align 4, !dbg !2649
  %470 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #3, !dbg !2650
  br label %536, !dbg !2651

471:                                              ; preds = %0
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2652
  %473 = load i32, ptr addrspace(271) %472, align 4, !dbg !2652
  %474 = add nsw i32 %473, 1, !dbg !2653
  store i32 %474, ptr addrspace(271) %472, align 4, !dbg !2654
  %475 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2655
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 308, !dbg !2656
  store i32 0, ptr addrspace(271) %476, align 4, !dbg !2657
  %477 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2658
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %477, i32 20, !dbg !2659
  %479 = load ptr addrspace(271), ptr addrspace(271) %478, align 4, !dbg !2659
  %480 = addrspacecast ptr addrspace(271) %479 to ptr, !dbg !2658
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %477, i32 312, !dbg !2660
  %482 = load i32, ptr addrspace(271) %481, align 4, !dbg !2660
  tail call void @Voice_PlayWithSubtitle(ptr noundef %480, i32 noundef 34259, i32 noundef %482) #3, !dbg !2661
  br label %536, !dbg !2662

483:                                              ; preds = %0
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !2663
  %484 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2664
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 312, !dbg !2665
  store i32 -1, ptr addrspace(271) %485, align 4, !dbg !2666
  tail call void @Voice_StopWithLip() #3, !dbg !2667
  %486 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2668
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 24, !dbg !2669
  %488 = addrspacecast ptr addrspace(271) %487 to ptr, !dbg !2670
  tail call void @Flash_GotoLabel(ptr noundef %488, ptr noundef nonnull @.str.35, i32 noundef 1) #3, !dbg !2671
    #dbg_assign(i1 poison, !1312, !DIExpression(), !2097, ptr %2, !DIExpression(), !2094)
    #dbg_value(i32 0, !1308, !DIExpression(), !2094)
    #dbg_value(i32 2, !1309, !DIExpression(), !2094)
    #dbg_value(ptr @.str.27, !1310, !DIExpression(), !2094)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !2672
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !2673
  %489 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2674
    #dbg_value(!DIArgList(ptr addrspace(271) %489, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2094)
  %490 = call ptr @strcpy(ptr noundef nonnull %2, ptr noundef nonnull @.str.14) #3, !dbg !2675
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 24, !dbg !2676
    #dbg_value(!DIArgList(ptr addrspace(271) %491, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2094)
    #dbg_value(ptr addrspace(271) %491, !1313, !DIExpression(), !2094)
  %492 = addrspacecast ptr addrspace(271) %491 to ptr, !dbg !2677
  call void @Flash_FindLabel(ptr noundef %492, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #3, !dbg !2678
  call void @Flash_ClipGotoLabel(ptr noundef %492, ptr noundef nonnull %1, ptr noundef nonnull @.str.27) #3, !dbg !2679
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !2680
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !2680
  %493 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2681
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 300, !dbg !2682
  store i32 1, ptr addrspace(271) %494, align 4, !dbg !2683
  br label %536, !dbg !2684

495:                                              ; preds = %0
  %496 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !2685
  store i32 33, ptr addrspace(271) %496, align 4, !dbg !2686
  %497 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2687
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %497, i32 308, !dbg !2688
  %499 = load i32, ptr addrspace(271) %498, align 4, !dbg !2689
  %500 = add nsw i32 %499, 1, !dbg !2690
  store i32 %500, ptr addrspace(271) %498, align 4, !dbg !2691
  %501 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2692
  %502 = getelementptr inbounds nuw i8, ptr addrspace(271) %501, i32 20, !dbg !2693
  %503 = load ptr addrspace(271), ptr addrspace(271) %502, align 4, !dbg !2693
  %504 = addrspacecast ptr addrspace(271) %503 to ptr, !dbg !2692
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %501, i32 312, !dbg !2694
  %506 = load i32, ptr addrspace(271) %505, align 4, !dbg !2694
  tail call void @Voice_PlayWithSubtitle(ptr noundef %504, i32 noundef 34259, i32 noundef %506) #3, !dbg !2695
  br label %536, !dbg !2696

507:                                              ; preds = %0
  %508 = tail call i32 @Voice_GetStat(i32 noundef 0) #3, !dbg !2697
  %509 = icmp eq i32 %508, 5, !dbg !2699
  br i1 %509, label %510, label %515, !dbg !2700

510:                                              ; preds = %507
  %511 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2701
  %512 = getelementptr inbounds nuw i8, ptr addrspace(271) %511, i32 308, !dbg !2703
  %513 = load i32, ptr addrspace(271) %512, align 4, !dbg !2704
  %514 = add nsw i32 %513, 1, !dbg !2705
  store i32 %514, ptr addrspace(271) %512, align 4, !dbg !2706
  br label %536, !dbg !2707

515:                                              ; preds = %507
  %516 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2708
  %517 = and i32 %516, 512, !dbg !2710
  %518 = icmp eq i32 %517, 0, !dbg !2711
  br i1 %518, label %536, label %519, !dbg !2712

519:                                              ; preds = %515
  %520 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2713
  %521 = getelementptr inbounds nuw i8, ptr addrspace(271) %520, i32 308, !dbg !2715
  %522 = load i32, ptr addrspace(271) %521, align 4, !dbg !2716
  %523 = add nsw i32 %522, 1, !dbg !2717
  store i32 %523, ptr addrspace(271) %521, align 4, !dbg !2718
  %524 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #3, !dbg !2719
  br label %536, !dbg !2720

525:                                              ; preds = %0
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !2721
  %526 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2722
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 264, !dbg !2723
  %528 = load i32, ptr addrspace(271) %527, align 4, !dbg !2724
  %529 = or i32 %528, 1, !dbg !2725
  store i32 %529, ptr addrspace(271) %527, align 4, !dbg !2726
  %530 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2727
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %530, i32 264, !dbg !2728
  %532 = load i32, ptr addrspace(271) %531, align 4, !dbg !2729
  %533 = or i32 %532, 2, !dbg !2730
  store i32 %533, ptr addrspace(271) %531, align 4, !dbg !2731
  %534 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2732
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 288, !dbg !2733
  store i32 15, ptr addrspace(271) %535, align 4, !dbg !2734
  br label %536, !dbg !2735

536:                                              ; preds = %0, %510, %519, %515, %449, %464, %467, %458, %400, %415, %418, %409, %351, %366, %369, %360, %302, %317, %320, %311, %253, %268, %271, %262, %198, %207, %203, %157, %158, %145, %150, %123, %132, %128, %102, %107, %77, %86, %82, %59, %62, %525, %495, %483, %471, %434, %422, %385, %373, %336, %324, %287, %275, %238, %213, %183, %171, %138, %108, %92, %34, %20, %8
  ret void, !dbg !2736
}

; Function Attrs: noimplicitfloat
declare !dbg !2737 dso_local void @Voice_StopWithLip() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @TourMenu_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !2738 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !2742
    #dbg_assign(i1 poison, !1311, !DIExpression(), !2742, ptr %2, !DIExpression(), !2743)
  %3 = alloca [64 x i8], align 16, !DIAssignID !2751
  %4 = alloca i32, align 4, !DIAssignID !2752
    #dbg_assign(i1 poison, !2741, !DIExpression(), !2752, ptr %4, !DIExpression(), !2753)
    #dbg_value(i32 %0, !2740, !DIExpression(), !2753)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !2754
  store i32 1, ptr %4, align 4, !dbg !2755, !DIAssignID !2756
    #dbg_assign(i32 1, !2741, !DIExpression(), !2756, ptr %4, !DIExpression(), !2753)
  tail call void @TourMenu_Init(i32 noundef %0) #5, !dbg !2757
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #3, !dbg !2758
  br label %5, !dbg !2759

5:                                                ; preds = %104, %1
  call void @Gfx_BeginFrame() #3, !dbg !2760
  call void @Pad_Update() #3, !dbg !2761
  call void @Snd_Update() #3, !dbg !2762
  call void @ColorFade_Update() #3, !dbg !2763
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2764
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !2766
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2766
  %9 = and i32 %8, 256, !dbg !2767
  %10 = icmp eq i32 %9, 0, !dbg !2768
  br i1 %10, label %11, label %12, !dbg !2769

11:                                               ; preds = %5
  call void @TourMenu_Update() #5, !dbg !2770
  call void @TourMenu_UpdateSeq() #5, !dbg !2772
  br label %12, !dbg !2773

12:                                               ; preds = %11, %5
  call void @TourMenu_Draw() #5, !dbg !2774
  call void @ColorFade_Draw() #3, !dbg !2775
  call void @Gfx_EndFrame(i32 noundef 1) #3, !dbg !2776
  call void @Dma_Flush() #3, !dbg !2777
  call void @File_Stub264D90() #3, !dbg !2778
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2779
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !2781
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2781
  %16 = and i32 %15, 256, !dbg !2782
  %17 = icmp eq i32 %16, 0, !dbg !2783
  br i1 %17, label %18, label %104, !dbg !2784

18:                                               ; preds = %12
  %19 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2785
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 264, !dbg !2786
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2786
  %22 = and i32 %21, 8, !dbg !2787
  %23 = icmp eq i32 %22, 0, !dbg !2788
  br i1 %23, label %24, label %64, !dbg !2789

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !2790
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2790
  %27 = and i32 %26, 2, !dbg !2791
  %28 = icmp eq i32 %27, 0, !dbg !2792
  br i1 %28, label %64, label %29, !dbg !2793

29:                                               ; preds = %24
  %30 = or disjoint i32 %21, 8, !dbg !2794
  store i32 %30, ptr addrspace(271) %20, align 4, !dbg !2795
  %31 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2796
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 2568, !dbg !2797
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !2797
  %34 = and i32 %33, 32, !dbg !2798
  %35 = icmp eq i32 %34, 0, !dbg !2799
  %36 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2800
  br i1 %35, label %37, label %39, !dbg !2801

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 308, !dbg !2802
  store i32 1, ptr addrspace(271) %38, align 4, !dbg !2804
  br label %64, !dbg !2805

39:                                               ; preds = %29
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 264, !dbg !2806
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2806
  %42 = and i32 %41, 16, !dbg !2807
  %43 = icmp eq i32 %42, 0, !dbg !2808
  br i1 %43, label %46, label %44, !dbg !2809

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 308, !dbg !2810
  store i32 51, ptr addrspace(271) %45, align 4, !dbg !2812
  br label %64, !dbg !2813

46:                                               ; preds = %39
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 312, !dbg !2814
  store i32 3, ptr addrspace(271) %47, align 4, !dbg !2815
  %48 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2816
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !2817
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !2817
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2816
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 312, !dbg !2818
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !2818
  call void @Voice_PlayWithSubtitle(ptr noundef %51, i32 noundef 34259, i32 noundef %53) #3, !dbg !2819
  %54 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2820
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !2821
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !2822
  call void @Flash_GotoLabel(ptr noundef %56, ptr noundef nonnull @.str.39, i32 noundef 1) #3, !dbg !2823
    #dbg_assign(i1 poison, !1312, !DIExpression(), !2751, ptr %3, !DIExpression(), !2743)
    #dbg_value(i32 0, !1308, !DIExpression(), !2743)
    #dbg_value(i32 0, !1309, !DIExpression(), !2743)
    #dbg_value(ptr @.str.28, !1310, !DIExpression(), !2743)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !2824
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !2825
  %57 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2826
    #dbg_value(!DIArgList(ptr addrspace(271) %57, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 24, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2743)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 268, !dbg !2827
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !2828
  %60 = add nsw i32 %59, 1, !dbg !2829
  %61 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef %60) #3, !dbg !2830
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 24, !dbg !2831
    #dbg_value(!DIArgList(ptr addrspace(271) %62, i32 0), !1313, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2743)
    #dbg_value(ptr addrspace(271) %62, !1313, !DIExpression(), !2743)
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !2832
  call void @Flash_FindLabel(ptr noundef %63, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #3, !dbg !2833
  call void @Flash_ClipGotoLabel(ptr noundef %63, ptr noundef nonnull %2, ptr noundef nonnull @.str.28) #3, !dbg !2834
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !2835
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !2835
  br label %64

64:                                               ; preds = %37, %46, %44, %24, %18
  %65 = call i32 @ColorFade_IsFadingOut() #3, !dbg !2836
  %66 = icmp eq i32 %65, 0, !dbg !2838
  br i1 %66, label %68, label %67, !dbg !2839

67:                                               ; preds = %64
  call void @Voice_FadeOutStep(i32 noundef 0) #3, !dbg !2840
  call void @Bgm_FadeOutStep() #3, !dbg !2842
  call void @StreamSe_FadeOutStep(i32 noundef 0) #3, !dbg !2843
  br label %104, !dbg !2844

68:                                               ; preds = %64
  %69 = call i32 @ColorFade_IsOutDone() #3, !dbg !2845
  %70 = icmp eq i32 %69, 0, !dbg !2847
  br i1 %70, label %71, label %110, !dbg !2848

71:                                               ; preds = %68
  %72 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2849
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 264, !dbg !2851
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !2851
  %75 = and i32 %74, 2, !dbg !2852
  %76 = icmp eq i32 %75, 0, !dbg !2853
  br i1 %76, label %105, label %77, !dbg !2854

77:                                               ; preds = %71
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 288, !dbg !2855
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !2858
  %80 = add nsw i32 %79, -1, !dbg !2859
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !2860
  %81 = icmp eq i32 %79, 0, !dbg !2861
  br i1 %81, label %82, label %104, !dbg !2862

82:                                               ; preds = %77
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #3, !dbg !2863
  %83 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2865
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 268, !dbg !2866
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2867
  %86 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2868
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 128, !dbg !2869
  store i32 %85, ptr addrspace(271) %87, align 4, !dbg !2870
  %88 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2871
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 272, !dbg !2871
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !2872
  %91 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2873
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 132, !dbg !2874
  store i32 %90, ptr addrspace(271) %92, align 4, !dbg !2875
  %93 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2876
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 280, !dbg !2876
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !2877
  %96 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2878
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 136, !dbg !2879
  store i32 %95, ptr addrspace(271) %97, align 4, !dbg !2880
  %98 = load ptr addrspace(271), ptr @gTourMenu, align 4, !dbg !2881
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 284, !dbg !2881
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !2881
  %101 = add nsw i32 %100, 1, !dbg !2882
  %102 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2883
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 140, !dbg !2884
  store i32 %101, ptr addrspace(271) %103, align 4, !dbg !2885
  br label %104, !dbg !2886

104:                                              ; preds = %82, %77, %109, %105, %67, %12
  br label %5, !dbg !2760

105:                                              ; preds = %71
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 308, !dbg !2887
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !2887
  %108 = icmp eq i32 %107, 0, !dbg !2889
  br i1 %108, label %109, label %104, !dbg !2890

109:                                              ; preds = %105
  call void @TourMenu_Input(ptr noundef nonnull %4) #5, !dbg !2891
  br label %104, !dbg !2893

110:                                              ; preds = %68
  call void @TourMenu_Term() #5, !dbg !2894
  call void @Dma_ResetBuffers() #3, !dbg !2895
  %111 = load i32, ptr %4, align 4, !dbg !2896
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !2897
  ret i32 %111, !dbg !2898
}

; Function Attrs: noimplicitfloat
declare !dbg !2899 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2900 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2901 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2903 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2904 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2905 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2906 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2907 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2908 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2909 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2912 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2913 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2914 dso_local void @StreamSe_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2915 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2916 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!284, !285, !286, !287, !288, !289, !290}
!llvm.ident = !{!291}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gTourMenu", scope: !2, file: !111, line: 19, type: !239, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !108, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_j_b.c", directory: "/src")
!4 = !{!5, !9, !12, !24, !19, !39}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !14, line: 47, size: 160, elements: !16)
!16 = !{!17, !23}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 48, baseType: !18, size: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !15, file: !14, line: 49, baseType: !9, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourInfo", file: !26, line: 285, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_j.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourInfo", file: !26, line: 281, size: 800, elements: !28)
!28 = !{!29, !30, !35}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !27, file: !26, line: 282, baseType: !18, size: 128)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "prize", scope: !27, file: !26, line: 283, baseType: !31, size: 192, offset: 128)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !32)
!32 = !{!33, !34}
!33 = !DISubrange(count: 2)
!34 = !DISubrange(count: 3)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !27, file: !26, line: 284, baseType: !36, size: 480, offset: 320)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 480, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 15)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourProgress", file: !26, line: 239, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourProgress", file: !26, line: 230, size: 9088, elements: !42)
!42 = !{!43, !44, !45, !49, !50, !51, !55, !91}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !41, file: !26, line: 231, baseType: !19, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !41, file: !26, line: 232, baseType: !19, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !41, file: !26, line: 233, baseType: !46, size: 96, offset: 64)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 96, elements: !48)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!48 = !{!34}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !41, file: !26, line: 234, baseType: !19, size: 32, offset: 160)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !41, file: !26, line: 235, baseType: !19, size: 32, offset: 192)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !41, file: !26, line: 236, baseType: !52, size: 768, offset: 224)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 768, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 96)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !41, file: !26, line: 237, baseType: !56, size: 7712, offset: 992)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourSession", file: !26, line: 227, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourSession", file: !26, line: 217, size: 7712, elements: !58)
!58 = !{!59, !60, !61, !62, !63, !64, !65, !66, !87}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !57, file: !26, line: 218, baseType: !19, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !57, file: !26, line: 219, baseType: !19, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tour", scope: !57, file: !26, line: 220, baseType: !19, size: 32, offset: 64)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !57, file: !26, line: 221, baseType: !19, size: 32, offset: 96)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "entryNum", scope: !57, file: !26, line: 222, baseType: !19, size: 32, offset: 128)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !57, file: !26, line: 223, baseType: !19, size: 32, offset: 160)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !57, file: !26, line: 224, baseType: !19, size: 32, offset: 192)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "entrant", scope: !57, file: !26, line: 225, baseType: !67, size: 5440, offset: 224)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 5440, elements: !85)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourEntrant", file: !26, line: 208, baseType: !69)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourEntrant", file: !26, line: 200, size: 320, elements: !70)
!70 = !{!71, !74, !75, !76, !77, !78, !81}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !69, file: !26, line: 201, baseType: !72, size: 16)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !73)
!73 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !69, file: !26, line: 202, baseType: !72, size: 16, offset: 16)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !69, file: !26, line: 203, baseType: !19, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !69, file: !26, line: 204, baseType: !19, size: 32, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !69, file: !26, line: 205, baseType: !19, size: 32, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !69, file: !26, line: 206, baseType: !79, size: 64, offset: 128)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !80)
!80 = !{!33}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !69, file: !26, line: 207, baseType: !82, size: 128, offset: 192)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 128, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 8)
!85 = !{!86}
!86 = !DISubrange(count: 17)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !57, file: !26, line: 226, baseType: !88, size: 2048, offset: 5664)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2048, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 256)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "lastEntry", scope: !41, file: !26, line: 238, baseType: !92, size: 384, offset: 8704)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "ESelEntry", file: !26, line: 114, baseType: !93)
!93 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ESelEntry", file: !26, line: 104, size: 384, elements: !94)
!94 = !{!95, !96, !97, !98, !99, !100, !101, !102, !103}
!95 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !93, file: !26, line: 105, baseType: !19, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !93, file: !26, line: 106, baseType: !19, size: 32, offset: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !93, file: !26, line: 107, baseType: !19, size: 32, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "recCol", scope: !93, file: !26, line: 108, baseType: !19, size: 32, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "recRow", scope: !93, file: !26, line: 109, baseType: !19, size: 32, offset: 128)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "custom", scope: !93, file: !26, line: 110, baseType: !19, size: 32, offset: 160)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !93, file: !26, line: 111, baseType: !19, size: 32, offset: 192)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !93, file: !26, line: 112, baseType: !19, size: 32, offset: 224)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !93, file: !26, line: 113, baseType: !104, size: 128, offset: 256)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourItemSet", file: !26, line: 88, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourItemSet", file: !26, line: 86, size: 128, elements: !106)
!106 = !{!107}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !105, file: !26, line: 87, baseType: !82, size: 128)
!108 = !{!0, !109, !116, !121, !123, !125, !130, !133, !135, !140, !142, !144, !149, !151, !156, !158, !160, !165, !167, !170, !172, !177, !179, !184, !186, !188, !193, !195, !197, !199, !204, !206, !211, !213, !215, !220, !222, !227, !229, !231, !233, !235, !237}
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !111, line: 196, type: !112, isLocal: true, isDefinition: true)
!111 = !DIFile(filename: "src/menu/menu_j_b.c", directory: "/src")
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 152, elements: !114)
!113 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!114 = !{!115}
!115 = !DISubrange(count: 19)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !111, line: 197, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 168, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 21)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !111, line: 202, type: !112, isLocal: true, isDefinition: true)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !111, line: 204, type: !118, isLocal: true, isDefinition: true)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !111, line: 207, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 72, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 9)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !111, line: 207, type: !132, isLocal: true, isDefinition: true)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 136, elements: !85)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !111, line: 210, type: !118, isLocal: true, isDefinition: true)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(scope: null, file: !111, line: 211, type: !137, isLocal: true, isDefinition: true)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 128, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 16)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !111, line: 221, type: !132, isLocal: true, isDefinition: true)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !111, line: 223, type: !137, isLocal: true, isDefinition: true)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !111, line: 230, type: !146, isLocal: true, isDefinition: true)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 104, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 13)
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(scope: null, file: !111, line: 245, type: !112, isLocal: true, isDefinition: true)
!151 = !DIGlobalVariableExpression(var: !152, expr: !DIExpression())
!152 = distinct !DIGlobalVariable(scope: null, file: !111, line: 247, type: !153, isLocal: true, isDefinition: true)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 144, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 18)
!156 = !DIGlobalVariableExpression(var: !157, expr: !DIExpression())
!157 = distinct !DIGlobalVariable(scope: null, file: !111, line: 253, type: !132, isLocal: true, isDefinition: true)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(scope: null, file: !111, line: 260, type: !118, isLocal: true, isDefinition: true)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !111, line: 260, type: !162, isLocal: true, isDefinition: true)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 160, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 20)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(scope: null, file: !111, line: 267, type: !112, isLocal: true, isDefinition: true)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !111, line: 269, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 120, elements: !37)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !111, line: 277, type: !137, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !111, line: 277, type: !174, isLocal: true, isDefinition: true)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 112, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 14)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !111, line: 277, type: !174, isLocal: true, isDefinition: true)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !111, line: 287, type: !181, isLocal: true, isDefinition: true)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 184, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 23)
!184 = !DIGlobalVariableExpression(var: !185, expr: !DIExpression())
!185 = distinct !DIGlobalVariable(scope: null, file: !111, line: 288, type: !153, isLocal: true, isDefinition: true)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !111, line: 290, type: !132, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !111, line: 298, type: !190, isLocal: true, isDefinition: true)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 88, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 11)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !111, line: 305, type: !162, isLocal: true, isDefinition: true)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !111, line: 314, type: !112, isLocal: true, isDefinition: true)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !111, line: 381, type: !146, isLocal: true, isDefinition: true)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !111, line: 386, type: !201, isLocal: true, isDefinition: true)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 96, elements: !202)
!202 = !{!203}
!203 = !DISubrange(count: 12)
!204 = !DIGlobalVariableExpression(var: !205, expr: !DIExpression())
!205 = distinct !DIGlobalVariable(scope: null, file: !111, line: 401, type: !162, isLocal: true, isDefinition: true)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !111, line: 402, type: !208, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 48, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 6)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !111, line: 413, type: !169, isLocal: true, isDefinition: true)
!213 = !DIGlobalVariableExpression(var: !214, expr: !DIExpression())
!214 = distinct !DIGlobalVariable(scope: null, file: !111, line: 439, type: !118, isLocal: true, isDefinition: true)
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !111, line: 461, type: !217, isLocal: true, isDefinition: true)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 192, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 24)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(scope: null, file: !111, line: 470, type: !174, isLocal: true, isDefinition: true)
!222 = !DIGlobalVariableExpression(var: !223, expr: !DIExpression())
!223 = distinct !DIGlobalVariable(scope: null, file: !111, line: 482, type: !224, isLocal: true, isDefinition: true)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 200, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 25)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(scope: null, file: !111, line: 506, type: !201, isLocal: true, isDefinition: true)
!229 = !DIGlobalVariableExpression(var: !230, expr: !DIExpression())
!230 = distinct !DIGlobalVariable(scope: null, file: !111, line: 518, type: !153, isLocal: true, isDefinition: true)
!231 = !DIGlobalVariableExpression(var: !232, expr: !DIExpression())
!232 = distinct !DIGlobalVariable(scope: null, file: !111, line: 542, type: !137, isLocal: true, isDefinition: true)
!233 = !DIGlobalVariableExpression(var: !234, expr: !DIExpression())
!234 = distinct !DIGlobalVariable(scope: null, file: !111, line: 588, type: !190, isLocal: true, isDefinition: true)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(scope: null, file: !111, line: 606, type: !162, isLocal: true, isDefinition: true)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(scope: null, file: !111, line: 628, type: !118, isLocal: true, isDefinition: true)
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !240, size: 32)
!240 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMenu", file: !26, line: 310, baseType: !241)
!241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMenu", file: !26, line: 287, size: 2624, elements: !242)
!242 = !{!243, !244, !245, !246, !247, !248, !249, !262, !263, !267, !269, !270, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !241, file: !26, line: 288, baseType: !5, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !241, file: !26, line: 289, baseType: !5, size: 32, offset: 32)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !241, file: !26, line: 290, baseType: !47, size: 32, offset: 64)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !241, file: !26, line: 291, baseType: !47, size: 32, offset: 96)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !241, file: !26, line: 292, baseType: !47, size: 32, offset: 128)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !241, file: !26, line: 293, baseType: !47, size: 32, offset: 160)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !241, file: !26, line: 294, baseType: !250, size: 704, offset: 192)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !251, size: 704, elements: !80)
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !252)
!252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !253)
!253 = !{!254, !255, !257, !258, !259, !260}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !252, file: !14, line: 21, baseType: !9, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !252, file: !14, line: 22, baseType: !256, size: 32, offset: 32)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !252, file: !14, line: 23, baseType: !6, size: 32, offset: 64)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !252, file: !14, line: 24, baseType: !6, size: 32, offset: 96)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !252, file: !14, line: 25, baseType: !6, size: 32, offset: 128)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !252, file: !14, line: 26, baseType: !261, size: 192, offset: 160)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !209)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !241, file: !26, line: 295, baseType: !47, size: 32, offset: 896)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !241, file: !26, line: 296, baseType: !264, size: 992, offset: 928)
!264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 992, elements: !265)
!265 = !{!266}
!266 = !DISubrange(count: 31)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !241, file: !26, line: 297, baseType: !268, size: 192, offset: 1920)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, elements: !209)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !241, file: !26, line: 298, baseType: !19, size: 32, offset: 2112)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !241, file: !26, line: 299, baseType: !271, size: 160, offset: 2144)
!271 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, elements: !272)
!272 = !{!273}
!273 = !DISubrange(count: 5)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "leaveTimer", scope: !241, file: !26, line: 300, baseType: !19, size: 32, offset: 2304)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "iconTimer", scope: !241, file: !26, line: 301, baseType: !19, size: 32, offset: 2336)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "iconFrame", scope: !241, file: !26, line: 302, baseType: !19, size: 32, offset: 2368)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !241, file: !26, line: 303, baseType: !19, size: 32, offset: 2400)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "invite", scope: !241, file: !26, line: 304, baseType: !19, size: 32, offset: 2432)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !241, file: !26, line: 305, baseType: !19, size: 32, offset: 2464)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !241, file: !26, line: 306, baseType: !19, size: 32, offset: 2496)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !241, file: !26, line: 307, baseType: !19, size: 32, offset: 2528)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !241, file: !26, line: 308, baseType: !19, size: 32, offset: 2560)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !241, file: !26, line: 309, baseType: !24, size: 32, offset: 2592)
!284 = !{i32 7, !"Dwarf Version", i32 4}
!285 = !{i32 2, !"Debug Info Version", i32 3}
!286 = !{i32 1, !"wchar_size", i32 2}
!287 = !{i32 8, !"PIC Level", i32 2}
!288 = !{i32 7, !"uwtable", i32 2}
!289 = !{i32 1, !"MaxTLSAlign", i32 65536}
!290 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!291 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!292 = distinct !DISubprogram(name: "TourMenu_CheckInvite", scope: !111, file: !111, line: 37, type: !293, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !295, keyInstructions: true)
!293 = !DISubroutineType(types: !294)
!294 = !{null}
!295 = !{!296}
!296 = !DILocalVariable(name: "hour", scope: !292, file: !111, line: 38, type: !19)
!297 = !DILocation(line: 38, column: 16, scope: !292)
!298 = !DILocation(line: 38, column: 27, scope: !292)
!299 = !DILocation(line: 38, column: 27, scope: !292, atomGroup: 1, atomRank: 2)
!300 = !DILocation(line: 0, scope: !292)
!301 = !DILocation(line: 40, column: 19, scope: !302, atomGroup: 2, atomRank: 1)
!302 = distinct !DILexicalBlock(scope: !292, file: !111, line: 40, column: 9)
!303 = !DILocation(line: 41, column: 26, scope: !304)
!304 = distinct !DILexicalBlock(scope: !305, file: !111, line: 41, column: 13)
!305 = distinct !DILexicalBlock(scope: !302, file: !111, line: 40, column: 34)
!306 = !DILocation(line: 41, column: 33, scope: !304)
!307 = !DILocation(line: 41, column: 33, scope: !304, atomGroup: 4, atomRank: 2)
!308 = !DILocation(line: 41, column: 13, scope: !304, atomGroup: 4, atomRank: 1)
!309 = !DILocation(line: 42, column: 27, scope: !310, atomGroup: 10, atomRank: 1)
!310 = distinct !DILexicalBlock(scope: !302, file: !111, line: 42, column: 16)
!311 = !DILocation(line: 43, column: 26, scope: !312)
!312 = distinct !DILexicalBlock(scope: !313, file: !111, line: 43, column: 13)
!313 = distinct !DILexicalBlock(scope: !310, file: !111, line: 42, column: 42)
!314 = !DILocation(line: 43, column: 33, scope: !312)
!315 = !DILocation(line: 43, column: 33, scope: !312, atomGroup: 12, atomRank: 2)
!316 = !DILocation(line: 43, column: 13, scope: !312, atomGroup: 12, atomRank: 1)
!317 = !DILocation(line: 44, column: 27, scope: !318, atomGroup: 18, atomRank: 1)
!318 = distinct !DILexicalBlock(scope: !310, file: !111, line: 44, column: 16)
!319 = !DILocation(line: 45, column: 26, scope: !320)
!320 = distinct !DILexicalBlock(scope: !321, file: !111, line: 45, column: 13)
!321 = distinct !DILexicalBlock(scope: !318, file: !111, line: 44, column: 42)
!322 = !DILocation(line: 45, column: 33, scope: !320)
!323 = !DILocation(line: 45, column: 33, scope: !320, atomGroup: 20, atomRank: 2)
!324 = !DILocation(line: 45, column: 13, scope: !320, atomGroup: 20, atomRank: 1)
!325 = !DILocation(line: 46, column: 26, scope: !326, atomGroup: 26, atomRank: 1)
!326 = distinct !DILexicalBlock(scope: !318, file: !111, line: 46, column: 16)
!327 = !DILocation(line: 47, column: 26, scope: !328)
!328 = distinct !DILexicalBlock(scope: !329, file: !111, line: 47, column: 13)
!329 = distinct !DILexicalBlock(scope: !326, file: !111, line: 46, column: 40)
!330 = !DILocation(line: 47, column: 33, scope: !328)
!331 = !DILocation(line: 47, column: 33, scope: !328, atomGroup: 28, atomRank: 2)
!332 = !DILocation(line: 47, column: 13, scope: !328, atomGroup: 28, atomRank: 1)
!333 = !DILocation(line: 48, column: 26, scope: !334, atomGroup: 34, atomRank: 1)
!334 = distinct !DILexicalBlock(scope: !326, file: !111, line: 48, column: 16)
!335 = !DILocation(line: 49, column: 26, scope: !336)
!336 = distinct !DILexicalBlock(scope: !337, file: !111, line: 49, column: 13)
!337 = distinct !DILexicalBlock(scope: !334, file: !111, line: 48, column: 40)
!338 = !DILocation(line: 49, column: 33, scope: !336)
!339 = !DILocation(line: 49, column: 33, scope: !336, atomGroup: 36, atomRank: 2)
!340 = !DILocation(line: 49, column: 13, scope: !336, atomGroup: 36, atomRank: 1)
!341 = !DILocation(line: 0, scope: !302)
!342 = !DILocation(line: 51, column: 1, scope: !292, atomGroup: 42, atomRank: 1)
!343 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !344, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!344 = !DISubroutineType(types: !345)
!345 = !{!6, !6}
!346 = distinct !DISubprogram(name: "TourMenu_Init", scope: !111, file: !111, line: 58, type: !347, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !349, keyInstructions: true)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !19}
!349 = !{!350, !351}
!350 = !DILocalVariable(name: "section", arg: 1, scope: !346, file: !111, line: 58, type: !19)
!351 = !DILocalVariable(name: "res", scope: !346, file: !111, line: 59, type: !12)
!352 = distinct !DIAssignID()
!353 = !DILocation(line: 0, scope: !346)
!354 = !DILocation(line: 59, column: 5, scope: !346)
!355 = distinct !DIAssignID()
!356 = !DILocation(line: 61, column: 17, scope: !346, atomGroup: 2, atomRank: 3)
!357 = !DILocation(line: 61, column: 17, scope: !346, atomGroup: 2, atomRank: 2)
!358 = !DILocation(line: 61, column: 15, scope: !346, atomGroup: 2, atomRank: 1)
!359 = !DILocation(line: 62, column: 5, scope: !346)
!360 = !DILocation(line: 63, column: 70, scope: !346)
!361 = !DILocation(line: 63, column: 85, scope: !346)
!362 = !DILocation(line: 63, column: 137, scope: !346)
!363 = !DILocation(line: 63, column: 81, scope: !346, atomGroup: 3, atomRank: 2)
!364 = !DILocation(line: 63, column: 5, scope: !346)
!365 = !DILocation(line: 63, column: 21, scope: !346, atomGroup: 3, atomRank: 1)
!366 = !DILocation(line: 64, column: 36, scope: !346)
!367 = !DILocation(line: 64, column: 47, scope: !346)
!368 = !DILocation(line: 64, column: 22, scope: !346, atomGroup: 4, atomRank: 3)
!369 = !DILocation(line: 64, column: 22, scope: !346, atomGroup: 4, atomRank: 2)
!370 = !DILocation(line: 64, column: 5, scope: !346)
!371 = !DILocation(line: 64, column: 16, scope: !346)
!372 = !DILocation(line: 64, column: 20, scope: !346, atomGroup: 4, atomRank: 1)
!373 = !DILocation(line: 65, column: 11, scope: !374)
!374 = distinct !DILexicalBlock(scope: !346, file: !111, line: 65, column: 9)
!375 = !DILocation(line: 65, column: 22, scope: !374)
!376 = !DILocation(line: 65, column: 29, scope: !374)
!377 = !DILocation(line: 65, column: 29, scope: !374, atomGroup: 5, atomRank: 2)
!378 = !DILocation(line: 65, column: 9, scope: !374, atomGroup: 5, atomRank: 1)
!379 = !DILocation(line: 66, column: 20, scope: !380)
!380 = distinct !DILexicalBlock(scope: !374, file: !111, line: 65, column: 38)
!381 = !DILocation(line: 66, column: 27, scope: !380, atomGroup: 6, atomRank: 1)
!382 = !DILocation(line: 67, column: 5, scope: !380)
!383 = !DILocation(line: 68, column: 5, scope: !346)
!384 = !DILocation(line: 69, column: 62, scope: !346)
!385 = !DILocation(line: 69, column: 73, scope: !346)
!386 = !DILocation(line: 69, column: 82, scope: !346)
!387 = !DILocation(line: 69, column: 133, scope: !346)
!388 = !DILocation(line: 69, column: 78, scope: !346, atomGroup: 7, atomRank: 2)
!389 = !DILocation(line: 69, column: 9, scope: !346, atomGroup: 7, atomRank: 1)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 69, column: 167, scope: !346)
!392 = !DILocation(line: 69, column: 141, scope: !346)
!393 = !DILocation(line: 70, column: 21, scope: !346, atomGroup: 8, atomRank: 2)
!394 = !DILocation(line: 70, column: 5, scope: !346)
!395 = !DILocation(line: 70, column: 16, scope: !346)
!396 = !DILocation(line: 70, column: 19, scope: !346, atomGroup: 8, atomRank: 1)
!397 = !DILocation(line: 71, column: 62, scope: !346)
!398 = !DILocation(line: 71, column: 73, scope: !346)
!399 = !DILocation(line: 71, column: 82, scope: !346)
!400 = !DILocation(line: 71, column: 133, scope: !346)
!401 = !DILocation(line: 71, column: 78, scope: !346, atomGroup: 9, atomRank: 2)
!402 = !DILocation(line: 71, column: 9, scope: !346, atomGroup: 9, atomRank: 1)
!403 = distinct !DIAssignID()
!404 = !DILocation(line: 71, column: 167, scope: !346)
!405 = !DILocation(line: 71, column: 141, scope: !346)
!406 = !DILocation(line: 72, column: 27, scope: !346)
!407 = !DILocation(line: 72, column: 33, scope: !346)
!408 = !DILocation(line: 72, column: 5, scope: !346)
!409 = !DILocation(line: 72, column: 23, scope: !346, atomGroup: 10, atomRank: 1)
!410 = !DILocation(line: 73, column: 27, scope: !346)
!411 = !DILocation(line: 73, column: 33, scope: !346)
!412 = !DILocation(line: 73, column: 37, scope: !346, atomGroup: 11, atomRank: 2)
!413 = !DILocation(line: 73, column: 5, scope: !346)
!414 = !DILocation(line: 73, column: 16, scope: !346)
!415 = !DILocation(line: 73, column: 23, scope: !346, atomGroup: 11, atomRank: 1)
!416 = !DILocation(line: 74, column: 27, scope: !346)
!417 = !DILocation(line: 74, column: 33, scope: !346)
!418 = !DILocation(line: 74, column: 37, scope: !346, atomGroup: 12, atomRank: 2)
!419 = !DILocation(line: 74, column: 5, scope: !346)
!420 = !DILocation(line: 74, column: 23, scope: !346, atomGroup: 12, atomRank: 1)
!421 = !DILocation(line: 75, column: 27, scope: !346)
!422 = !DILocation(line: 75, column: 33, scope: !346)
!423 = !DILocation(line: 75, column: 37, scope: !346, atomGroup: 13, atomRank: 2)
!424 = !DILocation(line: 75, column: 5, scope: !346)
!425 = !DILocation(line: 75, column: 23, scope: !346, atomGroup: 13, atomRank: 1)
!426 = !DILocation(line: 76, column: 62, scope: !346)
!427 = !DILocation(line: 76, column: 73, scope: !346)
!428 = !DILocation(line: 76, column: 82, scope: !346)
!429 = !DILocation(line: 76, column: 133, scope: !346)
!430 = !DILocation(line: 76, column: 78, scope: !346, atomGroup: 14, atomRank: 2)
!431 = !DILocation(line: 76, column: 9, scope: !346, atomGroup: 14, atomRank: 1)
!432 = distinct !DIAssignID()
!433 = !DILocation(line: 76, column: 167, scope: !346)
!434 = !DILocation(line: 76, column: 141, scope: !346)
!435 = !DILocation(line: 77, column: 27, scope: !346)
!436 = !DILocation(line: 77, column: 33, scope: !346)
!437 = !DILocation(line: 77, column: 5, scope: !346)
!438 = !DILocation(line: 77, column: 23, scope: !346, atomGroup: 15, atomRank: 1)
!439 = !DILocation(line: 78, column: 27, scope: !346)
!440 = !DILocation(line: 78, column: 33, scope: !346)
!441 = !DILocation(line: 78, column: 37, scope: !346, atomGroup: 16, atomRank: 2)
!442 = !DILocation(line: 78, column: 5, scope: !346)
!443 = !DILocation(line: 78, column: 23, scope: !346, atomGroup: 16, atomRank: 1)
!444 = !DILocation(line: 79, column: 27, scope: !346)
!445 = !DILocation(line: 79, column: 33, scope: !346)
!446 = !DILocation(line: 79, column: 37, scope: !346, atomGroup: 17, atomRank: 2)
!447 = !DILocation(line: 79, column: 5, scope: !346)
!448 = !DILocation(line: 79, column: 23, scope: !346, atomGroup: 17, atomRank: 1)
!449 = !DILocation(line: 80, column: 62, scope: !346)
!450 = !DILocation(line: 80, column: 73, scope: !346)
!451 = !DILocation(line: 80, column: 82, scope: !346)
!452 = !DILocation(line: 80, column: 133, scope: !346)
!453 = !DILocation(line: 80, column: 78, scope: !346, atomGroup: 18, atomRank: 2)
!454 = !DILocation(line: 80, column: 9, scope: !346, atomGroup: 18, atomRank: 1)
!455 = distinct !DIAssignID()
!456 = !DILocation(line: 80, column: 167, scope: !346)
!457 = !DILocation(line: 80, column: 141, scope: !346)
!458 = !DILocation(line: 81, column: 27, scope: !346)
!459 = !DILocation(line: 81, column: 33, scope: !346)
!460 = !DILocation(line: 81, column: 5, scope: !346)
!461 = !DILocation(line: 81, column: 23, scope: !346, atomGroup: 19, atomRank: 1)
!462 = !DILocation(line: 82, column: 28, scope: !346)
!463 = !DILocation(line: 82, column: 34, scope: !346)
!464 = !DILocation(line: 82, column: 38, scope: !346, atomGroup: 20, atomRank: 2)
!465 = !DILocation(line: 82, column: 5, scope: !346)
!466 = !DILocation(line: 82, column: 24, scope: !346, atomGroup: 20, atomRank: 1)
!467 = !DILocation(line: 83, column: 27, scope: !346)
!468 = !DILocation(line: 83, column: 33, scope: !346)
!469 = !DILocation(line: 83, column: 37, scope: !346, atomGroup: 21, atomRank: 2)
!470 = !DILocation(line: 83, column: 5, scope: !346)
!471 = !DILocation(line: 83, column: 23, scope: !346, atomGroup: 21, atomRank: 1)
!472 = !DILocation(line: 84, column: 62, scope: !346)
!473 = !DILocation(line: 84, column: 73, scope: !346)
!474 = !DILocation(line: 84, column: 82, scope: !346)
!475 = !DILocation(line: 84, column: 133, scope: !346)
!476 = !DILocation(line: 84, column: 78, scope: !346, atomGroup: 22, atomRank: 2)
!477 = !DILocation(line: 84, column: 9, scope: !346, atomGroup: 22, atomRank: 1)
!478 = distinct !DIAssignID()
!479 = !DILocation(line: 84, column: 167, scope: !346)
!480 = !DILocation(line: 84, column: 141, scope: !346)
!481 = !DILocation(line: 85, column: 27, scope: !346)
!482 = !DILocation(line: 85, column: 33, scope: !346)
!483 = !DILocation(line: 85, column: 5, scope: !346)
!484 = !DILocation(line: 85, column: 23, scope: !346, atomGroup: 23, atomRank: 1)
!485 = !DILocation(line: 86, column: 28, scope: !346)
!486 = !DILocation(line: 86, column: 34, scope: !346)
!487 = !DILocation(line: 86, column: 38, scope: !346, atomGroup: 24, atomRank: 2)
!488 = !DILocation(line: 86, column: 5, scope: !346)
!489 = !DILocation(line: 86, column: 24, scope: !346, atomGroup: 24, atomRank: 1)
!490 = !DILocation(line: 87, column: 62, scope: !346)
!491 = !DILocation(line: 87, column: 73, scope: !346)
!492 = !DILocation(line: 87, column: 82, scope: !346)
!493 = !DILocation(line: 87, column: 133, scope: !346)
!494 = !DILocation(line: 87, column: 78, scope: !346, atomGroup: 25, atomRank: 2)
!495 = !DILocation(line: 87, column: 9, scope: !346, atomGroup: 25, atomRank: 1)
!496 = distinct !DIAssignID()
!497 = !DILocation(line: 87, column: 167, scope: !346)
!498 = !DILocation(line: 87, column: 141, scope: !346)
!499 = !DILocation(line: 88, column: 28, scope: !346)
!500 = !DILocation(line: 88, column: 34, scope: !346)
!501 = !DILocation(line: 88, column: 5, scope: !346)
!502 = !DILocation(line: 88, column: 24, scope: !346, atomGroup: 26, atomRank: 1)
!503 = !DILocation(line: 89, column: 62, scope: !346)
!504 = !DILocation(line: 89, column: 73, scope: !346)
!505 = !DILocation(line: 89, column: 82, scope: !346)
!506 = !DILocation(line: 89, column: 133, scope: !346)
!507 = !DILocation(line: 89, column: 78, scope: !346, atomGroup: 27, atomRank: 2)
!508 = !DILocation(line: 89, column: 9, scope: !346, atomGroup: 27, atomRank: 1)
!509 = distinct !DIAssignID()
!510 = !DILocation(line: 89, column: 167, scope: !346)
!511 = !DILocation(line: 89, column: 141, scope: !346)
!512 = !DILocation(line: 90, column: 28, scope: !346)
!513 = !DILocation(line: 90, column: 34, scope: !346)
!514 = !DILocation(line: 90, column: 5, scope: !346)
!515 = !DILocation(line: 90, column: 24, scope: !346, atomGroup: 28, atomRank: 1)
!516 = !DILocation(line: 91, column: 62, scope: !346)
!517 = !DILocation(line: 91, column: 73, scope: !346)
!518 = !DILocation(line: 91, column: 82, scope: !346)
!519 = !DILocation(line: 91, column: 133, scope: !346)
!520 = !DILocation(line: 91, column: 78, scope: !346, atomGroup: 29, atomRank: 2)
!521 = !DILocation(line: 91, column: 9, scope: !346, atomGroup: 29, atomRank: 1)
!522 = distinct !DIAssignID()
!523 = !DILocation(line: 91, column: 167, scope: !346)
!524 = !DILocation(line: 91, column: 141, scope: !346)
!525 = !DILocation(line: 92, column: 28, scope: !346)
!526 = !DILocation(line: 92, column: 34, scope: !346)
!527 = !DILocation(line: 92, column: 5, scope: !346)
!528 = !DILocation(line: 92, column: 24, scope: !346, atomGroup: 30, atomRank: 1)
!529 = !DILocation(line: 93, column: 28, scope: !346)
!530 = !DILocation(line: 93, column: 34, scope: !346)
!531 = !DILocation(line: 93, column: 38, scope: !346, atomGroup: 31, atomRank: 2)
!532 = !DILocation(line: 93, column: 5, scope: !346)
!533 = !DILocation(line: 93, column: 24, scope: !346, atomGroup: 31, atomRank: 1)
!534 = !DILocation(line: 94, column: 28, scope: !346)
!535 = !DILocation(line: 94, column: 34, scope: !346)
!536 = !DILocation(line: 94, column: 38, scope: !346, atomGroup: 32, atomRank: 2)
!537 = !DILocation(line: 94, column: 5, scope: !346)
!538 = !DILocation(line: 94, column: 24, scope: !346, atomGroup: 32, atomRank: 1)
!539 = !DILocation(line: 95, column: 62, scope: !346)
!540 = !DILocation(line: 95, column: 73, scope: !346)
!541 = !DILocation(line: 95, column: 82, scope: !346)
!542 = !DILocation(line: 95, column: 133, scope: !346)
!543 = !DILocation(line: 95, column: 78, scope: !346, atomGroup: 33, atomRank: 2)
!544 = !DILocation(line: 95, column: 9, scope: !346, atomGroup: 33, atomRank: 1)
!545 = distinct !DIAssignID()
!546 = !DILocation(line: 95, column: 167, scope: !346)
!547 = !DILocation(line: 95, column: 141, scope: !346)
!548 = !DILocation(line: 96, column: 28, scope: !346)
!549 = !DILocation(line: 96, column: 34, scope: !346)
!550 = !DILocation(line: 96, column: 5, scope: !346)
!551 = !DILocation(line: 96, column: 24, scope: !346, atomGroup: 34, atomRank: 1)
!552 = !DILocation(line: 97, column: 62, scope: !346)
!553 = !DILocation(line: 97, column: 73, scope: !346)
!554 = !DILocation(line: 97, column: 82, scope: !346)
!555 = !DILocation(line: 97, column: 134, scope: !346)
!556 = !DILocation(line: 97, column: 78, scope: !346, atomGroup: 35, atomRank: 2)
!557 = !DILocation(line: 97, column: 9, scope: !346, atomGroup: 35, atomRank: 1)
!558 = distinct !DIAssignID()
!559 = !DILocation(line: 97, column: 168, scope: !346)
!560 = !DILocation(line: 97, column: 142, scope: !346)
!561 = !DILocation(line: 98, column: 28, scope: !346)
!562 = !DILocation(line: 98, column: 34, scope: !346)
!563 = !DILocation(line: 98, column: 5, scope: !346)
!564 = !DILocation(line: 98, column: 24, scope: !346, atomGroup: 36, atomRank: 1)
!565 = !DILocation(line: 99, column: 62, scope: !346)
!566 = !DILocation(line: 99, column: 73, scope: !346)
!567 = !DILocation(line: 99, column: 82, scope: !346)
!568 = !DILocation(line: 99, column: 134, scope: !346)
!569 = !DILocation(line: 99, column: 78, scope: !346, atomGroup: 37, atomRank: 2)
!570 = !DILocation(line: 99, column: 9, scope: !346, atomGroup: 37, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 99, column: 168, scope: !346)
!573 = !DILocation(line: 99, column: 142, scope: !346)
!574 = !DILocation(line: 100, column: 28, scope: !346)
!575 = !DILocation(line: 100, column: 34, scope: !346)
!576 = !DILocation(line: 100, column: 5, scope: !346)
!577 = !DILocation(line: 100, column: 24, scope: !346, atomGroup: 38, atomRank: 1)
!578 = !DILocation(line: 101, column: 62, scope: !346)
!579 = !DILocation(line: 101, column: 73, scope: !346)
!580 = !DILocation(line: 101, column: 82, scope: !346)
!581 = !DILocation(line: 101, column: 134, scope: !346)
!582 = !DILocation(line: 101, column: 78, scope: !346, atomGroup: 39, atomRank: 2)
!583 = !DILocation(line: 101, column: 9, scope: !346, atomGroup: 39, atomRank: 1)
!584 = distinct !DIAssignID()
!585 = !DILocation(line: 101, column: 168, scope: !346)
!586 = !DILocation(line: 101, column: 142, scope: !346)
!587 = !DILocation(line: 102, column: 28, scope: !346)
!588 = !DILocation(line: 102, column: 34, scope: !346)
!589 = !DILocation(line: 102, column: 38, scope: !346, atomGroup: 40, atomRank: 2)
!590 = !DILocation(line: 102, column: 5, scope: !346)
!591 = !DILocation(line: 102, column: 24, scope: !346, atomGroup: 40, atomRank: 1)
!592 = !DILocation(line: 103, column: 28, scope: !346)
!593 = !DILocation(line: 103, column: 34, scope: !346)
!594 = !DILocation(line: 103, column: 38, scope: !346, atomGroup: 41, atomRank: 2)
!595 = !DILocation(line: 103, column: 5, scope: !346)
!596 = !DILocation(line: 103, column: 24, scope: !346, atomGroup: 41, atomRank: 1)
!597 = !DILocation(line: 104, column: 62, scope: !346)
!598 = !DILocation(line: 104, column: 73, scope: !346)
!599 = !DILocation(line: 104, column: 82, scope: !346)
!600 = !DILocation(line: 104, column: 134, scope: !346)
!601 = !DILocation(line: 104, column: 78, scope: !346, atomGroup: 42, atomRank: 2)
!602 = !DILocation(line: 104, column: 9, scope: !346, atomGroup: 42, atomRank: 1)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 104, column: 168, scope: !346)
!605 = !DILocation(line: 104, column: 142, scope: !346)
!606 = !DILocation(line: 105, column: 28, scope: !346)
!607 = !DILocation(line: 105, column: 34, scope: !346)
!608 = !DILocation(line: 105, column: 5, scope: !346)
!609 = !DILocation(line: 105, column: 24, scope: !346, atomGroup: 43, atomRank: 1)
!610 = !DILocation(line: 106, column: 28, scope: !346)
!611 = !DILocation(line: 106, column: 34, scope: !346)
!612 = !DILocation(line: 106, column: 38, scope: !346, atomGroup: 44, atomRank: 2)
!613 = !DILocation(line: 106, column: 5, scope: !346)
!614 = !DILocation(line: 106, column: 24, scope: !346, atomGroup: 44, atomRank: 1)
!615 = !DILocation(line: 107, column: 62, scope: !346)
!616 = !DILocation(line: 107, column: 73, scope: !346)
!617 = !DILocation(line: 107, column: 82, scope: !346)
!618 = !DILocation(line: 107, column: 134, scope: !346)
!619 = !DILocation(line: 107, column: 78, scope: !346, atomGroup: 45, atomRank: 2)
!620 = !DILocation(line: 107, column: 9, scope: !346, atomGroup: 45, atomRank: 1)
!621 = distinct !DIAssignID()
!622 = !DILocation(line: 107, column: 168, scope: !346)
!623 = !DILocation(line: 107, column: 142, scope: !346)
!624 = !DILocation(line: 108, column: 28, scope: !346)
!625 = !DILocation(line: 108, column: 34, scope: !346)
!626 = !DILocation(line: 108, column: 5, scope: !346)
!627 = !DILocation(line: 108, column: 24, scope: !346, atomGroup: 46, atomRank: 1)
!628 = !DILocation(line: 109, column: 62, scope: !346)
!629 = !DILocation(line: 109, column: 73, scope: !346)
!630 = !DILocation(line: 109, column: 82, scope: !346)
!631 = !DILocation(line: 109, column: 134, scope: !346)
!632 = !DILocation(line: 109, column: 78, scope: !346, atomGroup: 47, atomRank: 2)
!633 = !DILocation(line: 109, column: 9, scope: !346, atomGroup: 47, atomRank: 1)
!634 = distinct !DIAssignID()
!635 = !DILocation(line: 109, column: 168, scope: !346)
!636 = !DILocation(line: 109, column: 142, scope: !346)
!637 = !DILocation(line: 110, column: 28, scope: !346)
!638 = !DILocation(line: 110, column: 34, scope: !346)
!639 = !DILocation(line: 110, column: 5, scope: !346)
!640 = !DILocation(line: 110, column: 24, scope: !346, atomGroup: 48, atomRank: 1)
!641 = !DILocation(line: 111, column: 28, scope: !346)
!642 = !DILocation(line: 111, column: 34, scope: !346)
!643 = !DILocation(line: 111, column: 38, scope: !346, atomGroup: 49, atomRank: 2)
!644 = !DILocation(line: 111, column: 5, scope: !346)
!645 = !DILocation(line: 111, column: 24, scope: !346, atomGroup: 49, atomRank: 1)
!646 = !DILocation(line: 112, column: 28, scope: !346)
!647 = !DILocation(line: 112, column: 34, scope: !346)
!648 = !DILocation(line: 112, column: 38, scope: !346, atomGroup: 50, atomRank: 2)
!649 = !DILocation(line: 112, column: 5, scope: !346)
!650 = !DILocation(line: 112, column: 24, scope: !346, atomGroup: 50, atomRank: 1)
!651 = !DILocation(line: 113, column: 62, scope: !346)
!652 = !DILocation(line: 113, column: 73, scope: !346)
!653 = !DILocation(line: 113, column: 82, scope: !346)
!654 = !DILocation(line: 113, column: 134, scope: !346)
!655 = !DILocation(line: 113, column: 78, scope: !346, atomGroup: 51, atomRank: 2)
!656 = !DILocation(line: 113, column: 9, scope: !346, atomGroup: 51, atomRank: 1)
!657 = distinct !DIAssignID()
!658 = !DILocation(line: 113, column: 168, scope: !346)
!659 = !DILocation(line: 113, column: 142, scope: !346)
!660 = !DILocation(line: 114, column: 28, scope: !346)
!661 = !DILocation(line: 114, column: 34, scope: !346)
!662 = !DILocation(line: 114, column: 5, scope: !346)
!663 = !DILocation(line: 114, column: 24, scope: !346, atomGroup: 52, atomRank: 1)
!664 = !DILocation(line: 115, column: 28, scope: !346)
!665 = !DILocation(line: 115, column: 34, scope: !346)
!666 = !DILocation(line: 115, column: 38, scope: !346, atomGroup: 53, atomRank: 2)
!667 = !DILocation(line: 115, column: 5, scope: !346)
!668 = !DILocation(line: 115, column: 24, scope: !346, atomGroup: 53, atomRank: 1)
!669 = !DILocation(line: 116, column: 19, scope: !346)
!670 = !DILocation(line: 116, column: 30, scope: !346)
!671 = !DILocation(line: 116, column: 18, scope: !346)
!672 = !DILocation(line: 116, column: 75, scope: !346)
!673 = !DILocation(line: 116, column: 84, scope: !346)
!674 = !DILocation(line: 116, column: 136, scope: !346)
!675 = !DILocation(line: 116, column: 80, scope: !346)
!676 = !DILocation(line: 116, column: 40, scope: !346)
!677 = !DILocation(line: 116, column: 155, scope: !346)
!678 = !DILocation(line: 116, column: 144, scope: !346)
!679 = !DILocation(line: 116, column: 5, scope: !346)
!680 = !DILocation(line: 117, column: 17, scope: !346)
!681 = !DILocation(line: 117, column: 28, scope: !346)
!682 = !DILocation(line: 117, column: 16, scope: !346)
!683 = !DILocation(line: 117, column: 5, scope: !346)
!684 = !DILocation(line: 118, column: 28, scope: !346, atomGroup: 54, atomRank: 3)
!685 = !DILocation(line: 118, column: 28, scope: !346, atomGroup: 54, atomRank: 2)
!686 = !DILocation(line: 118, column: 5, scope: !346)
!687 = !DILocation(line: 118, column: 16, scope: !346)
!688 = !DILocation(line: 118, column: 26, scope: !346, atomGroup: 54, atomRank: 1)
!689 = !DILocation(line: 119, column: 27, scope: !346, atomGroup: 55, atomRank: 3)
!690 = !DILocation(line: 119, column: 27, scope: !346, atomGroup: 55, atomRank: 2)
!691 = !DILocation(line: 119, column: 5, scope: !346)
!692 = !DILocation(line: 119, column: 16, scope: !346)
!693 = !DILocation(line: 119, column: 25, scope: !346, atomGroup: 55, atomRank: 1)
!694 = !DILocation(line: 121, column: 10, scope: !695)
!695 = distinct !DILexicalBlock(scope: !346, file: !111, line: 121, column: 9)
!696 = !DILocation(line: 121, column: 21, scope: !695)
!697 = !DILocation(line: 121, column: 27, scope: !695)
!698 = !DILocation(line: 121, column: 27, scope: !695, atomGroup: 56, atomRank: 2)
!699 = !DILocation(line: 121, column: 35, scope: !695, atomGroup: 56, atomRank: 1)
!700 = !DILocation(line: 122, column: 51, scope: !695)
!701 = !DILocation(line: 122, column: 69, scope: !695)
!702 = !DILocation(line: 122, column: 58, scope: !695)
!703 = !DILocation(line: 122, column: 10, scope: !695)
!704 = !DILocation(line: 122, column: 10, scope: !695, atomGroup: 57, atomRank: 2)
!705 = !DILocation(line: 126, column: 9, scope: !706)
!706 = distinct !DILexicalBlock(scope: !346, file: !111, line: 126, column: 9)
!707 = !DILocation(line: 121, column: 35, scope: !695, atomGroup: 57, atomRank: 1)
!708 = !DILocation(line: 123, column: 20, scope: !709)
!709 = distinct !DILexicalBlock(scope: !695, file: !111, line: 122, column: 81)
!710 = !DILocation(line: 123, column: 26, scope: !709)
!711 = !DILocation(line: 123, column: 26, scope: !709, atomGroup: 58, atomRank: 2)
!712 = !DILocation(line: 123, column: 26, scope: !709, atomGroup: 58, atomRank: 1)
!713 = !DILocation(line: 124, column: 5, scope: !709)
!714 = !DILocation(line: 126, column: 20, scope: !706)
!715 = !DILocation(line: 126, column: 26, scope: !706)
!716 = !DILocation(line: 126, column: 26, scope: !706, atomGroup: 59, atomRank: 2)
!717 = !DILocation(line: 126, column: 26, scope: !706, atomGroup: 59, atomRank: 1)
!718 = !DILocation(line: 130, column: 34, scope: !719)
!719 = distinct !DILexicalBlock(scope: !706, file: !111, line: 126, column: 34)
!720 = !DILocation(line: 130, column: 23, scope: !719)
!721 = !DILocation(line: 130, column: 56, scope: !719)
!722 = !DILocation(line: 130, column: 45, scope: !719)
!723 = !DILocation(line: 130, column: 9, scope: !719)
!724 = !DILocation(line: 131, column: 15, scope: !719)
!725 = !DILocation(line: 131, column: 26, scope: !719)
!726 = !DILocation(line: 131, column: 26, scope: !719, atomGroup: 60, atomRank: 2)
!727 = !DILocation(line: 131, column: 13, scope: !719, atomGroup: 60, atomRank: 1)
!728 = distinct !DIAssignID()
!729 = !DILocation(line: 132, column: 35, scope: !719)
!730 = !DILocation(line: 132, column: 9, scope: !719)
!731 = !DILocation(line: 133, column: 32, scope: !719)
!732 = !DILocation(line: 133, column: 38, scope: !719)
!733 = !DILocation(line: 133, column: 9, scope: !719)
!734 = !DILocation(line: 133, column: 28, scope: !719, atomGroup: 61, atomRank: 1)
!735 = !DILocation(line: 134, column: 32, scope: !719)
!736 = !DILocation(line: 134, column: 38, scope: !719)
!737 = !DILocation(line: 134, column: 42, scope: !719, atomGroup: 62, atomRank: 2)
!738 = !DILocation(line: 134, column: 9, scope: !719)
!739 = !DILocation(line: 134, column: 28, scope: !719, atomGroup: 62, atomRank: 1)
!740 = !DILocation(line: 135, column: 66, scope: !719)
!741 = !DILocation(line: 135, column: 77, scope: !719)
!742 = !DILocation(line: 135, column: 86, scope: !719)
!743 = !DILocation(line: 135, column: 138, scope: !719)
!744 = !DILocation(line: 135, column: 82, scope: !719, atomGroup: 63, atomRank: 2)
!745 = !DILocation(line: 135, column: 13, scope: !719, atomGroup: 63, atomRank: 1)
!746 = distinct !DIAssignID()
!747 = !DILocation(line: 135, column: 172, scope: !719)
!748 = !DILocation(line: 135, column: 146, scope: !719)
!749 = !DILocation(line: 136, column: 32, scope: !719)
!750 = !DILocation(line: 136, column: 38, scope: !719)
!751 = !DILocation(line: 136, column: 9, scope: !719)
!752 = !DILocation(line: 136, column: 28, scope: !719, atomGroup: 64, atomRank: 1)
!753 = !DILocation(line: 137, column: 32, scope: !719)
!754 = !DILocation(line: 137, column: 38, scope: !719)
!755 = !DILocation(line: 137, column: 42, scope: !719, atomGroup: 65, atomRank: 2)
!756 = !DILocation(line: 137, column: 9, scope: !719)
!757 = !DILocation(line: 137, column: 28, scope: !719, atomGroup: 65, atomRank: 1)
!758 = !DILocation(line: 138, column: 66, scope: !719)
!759 = !DILocation(line: 138, column: 77, scope: !719)
!760 = !DILocation(line: 138, column: 86, scope: !719)
!761 = !DILocation(line: 138, column: 138, scope: !719)
!762 = !DILocation(line: 138, column: 82, scope: !719, atomGroup: 66, atomRank: 2)
!763 = !DILocation(line: 138, column: 13, scope: !719, atomGroup: 66, atomRank: 1)
!764 = distinct !DIAssignID()
!765 = !DILocation(line: 138, column: 172, scope: !719)
!766 = !DILocation(line: 138, column: 146, scope: !719)
!767 = !DILocation(line: 139, column: 32, scope: !719)
!768 = !DILocation(line: 139, column: 38, scope: !719)
!769 = !DILocation(line: 139, column: 9, scope: !719)
!770 = !DILocation(line: 139, column: 28, scope: !719, atomGroup: 67, atomRank: 1)
!771 = !DILocation(line: 140, column: 32, scope: !719)
!772 = !DILocation(line: 140, column: 38, scope: !719)
!773 = !DILocation(line: 140, column: 42, scope: !719, atomGroup: 68, atomRank: 2)
!774 = !DILocation(line: 140, column: 9, scope: !719)
!775 = !DILocation(line: 140, column: 20, scope: !719)
!776 = !DILocation(line: 140, column: 28, scope: !719, atomGroup: 68, atomRank: 1)
!777 = !DILocation(line: 142, column: 19, scope: !346)
!778 = !DILocation(line: 141, column: 5, scope: !719)
!779 = !DILocation(line: 142, column: 18, scope: !346)
!780 = !DILocation(line: 142, column: 75, scope: !346)
!781 = !DILocation(line: 142, column: 84, scope: !346)
!782 = !DILocation(line: 142, column: 136, scope: !346)
!783 = !DILocation(line: 142, column: 80, scope: !346)
!784 = !DILocation(line: 142, column: 40, scope: !346)
!785 = !DILocation(line: 142, column: 155, scope: !346)
!786 = !DILocation(line: 142, column: 144, scope: !346)
!787 = !DILocation(line: 142, column: 5, scope: !346)
!788 = !DILocation(line: 143, column: 62, scope: !346)
!789 = !DILocation(line: 143, column: 73, scope: !346)
!790 = !DILocation(line: 143, column: 82, scope: !346)
!791 = !DILocation(line: 143, column: 134, scope: !346)
!792 = !DILocation(line: 143, column: 78, scope: !346, atomGroup: 69, atomRank: 2)
!793 = !DILocation(line: 143, column: 9, scope: !346, atomGroup: 69, atomRank: 1)
!794 = distinct !DIAssignID()
!795 = !DILocation(line: 143, column: 168, scope: !346)
!796 = !DILocation(line: 143, column: 142, scope: !346)
!797 = !DILocation(line: 144, column: 42, scope: !346)
!798 = !DILocation(line: 144, column: 53, scope: !346)
!799 = !DILocation(line: 144, column: 62, scope: !346)
!800 = !DILocation(line: 144, column: 114, scope: !346)
!801 = !DILocation(line: 144, column: 58, scope: !346)
!802 = !DILocation(line: 144, column: 18, scope: !346)
!803 = !DILocation(line: 144, column: 122, scope: !346)
!804 = !DILocation(line: 144, column: 5, scope: !346)
!805 = !DILocation(line: 145, column: 5, scope: !346)
!806 = !DILocation(line: 146, column: 50, scope: !346)
!807 = !DILocation(line: 146, column: 61, scope: !346)
!808 = !DILocation(line: 146, column: 70, scope: !346)
!809 = !DILocation(line: 146, column: 122, scope: !346)
!810 = !DILocation(line: 146, column: 66, scope: !346, atomGroup: 70, atomRank: 2)
!811 = !DILocation(line: 146, column: 16, scope: !346)
!812 = !DILocation(line: 146, column: 24, scope: !346, atomGroup: 70, atomRank: 1)
!813 = !DILocation(line: 147, column: 52, scope: !346)
!814 = !DILocation(line: 147, column: 63, scope: !346)
!815 = !DILocation(line: 147, column: 72, scope: !346)
!816 = !DILocation(line: 147, column: 124, scope: !346)
!817 = !DILocation(line: 147, column: 68, scope: !346, atomGroup: 71, atomRank: 2)
!818 = !DILocation(line: 147, column: 16, scope: !346)
!819 = !DILocation(line: 147, column: 26, scope: !346, atomGroup: 71, atomRank: 1)
!820 = !DILocation(line: 148, column: 41, scope: !346)
!821 = !DILocation(line: 148, column: 52, scope: !346)
!822 = !DILocation(line: 148, column: 61, scope: !346)
!823 = !DILocation(line: 148, column: 113, scope: !346)
!824 = !DILocation(line: 148, column: 57, scope: !346)
!825 = !DILocation(line: 148, column: 17, scope: !346)
!826 = !DILocation(line: 148, column: 132, scope: !346)
!827 = !DILocation(line: 148, column: 121, scope: !346)
!828 = !DILocation(line: 148, column: 5, scope: !346)
!829 = !DILocation(line: 149, column: 5, scope: !346)
!830 = !DILocation(line: 150, column: 75, scope: !346)
!831 = !DILocation(line: 150, column: 86, scope: !346)
!832 = !DILocation(line: 150, column: 95, scope: !346)
!833 = !DILocation(line: 150, column: 147, scope: !346)
!834 = !DILocation(line: 150, column: 91, scope: !346, atomGroup: 72, atomRank: 2)
!835 = !DILocation(line: 150, column: 16, scope: !346)
!836 = !DILocation(line: 150, column: 21, scope: !346, atomGroup: 72, atomRank: 1)
!837 = !DILocation(line: 151, column: 5, scope: !346)
!838 = !DILocation(line: 151, column: 16, scope: !346)
!839 = !DILocation(line: 151, column: 26, scope: !346, atomGroup: 73, atomRank: 1)
!840 = !DILocation(line: 152, column: 5, scope: !346)
!841 = !DILocation(line: 153, column: 1, scope: !346)
!842 = !DILocation(line: 153, column: 1, scope: !346, atomGroup: 74, atomRank: 1)
!843 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = !DISubroutineType(types: !845)
!845 = !{!846, !19, !6, !19, !19}
!846 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!847 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubroutineType(types: !849)
!849 = !{!846, !846, !19, !6}
!850 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{!846, !846, !846, !853}
!853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!854 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !855, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!855 = !DISubroutineType(types: !856)
!856 = !{null, !846, !846, !846}
!857 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!858 = !DISubroutineType(types: !859)
!859 = !{null, !860, !846, !846}
!860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 64)
!861 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!862 = !DISubroutineType(types: !863)
!863 = !{null, !860, !19}
!864 = !DISubprogram(name: "Port_TournamentInvitationLoad", scope: !111, file: !111, line: 5, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!865 = !DISubroutineType(types: !866)
!866 = !{!20, !20, !846}
!867 = !DISubprogram(name: "IconWin_Init", scope: !14, file: !14, line: 121, type: !868, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!868 = !DISubroutineType(types: !869)
!869 = !{null, !846, !846}
!870 = !DISubprogram(name: "IconWin_Open", scope: !14, file: !14, line: 122, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = !DISubprogram(name: "MsgWin_Init", scope: !14, file: !14, line: 116, type: !872, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DISubroutineType(types: !873)
!873 = !{null, !846, !846, !19, !19}
!874 = !DISubprogram(name: "MsgWin_Open", scope: !14, file: !14, line: 119, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!875 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !14, file: !14, line: 165, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubroutineType(types: !877)
!877 = !{null, !19, !19}
!878 = distinct !DISubprogram(name: "TourMenu_Term", scope: !111, file: !111, line: 156, type: !293, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !879, keyInstructions: true)
!879 = !{!880}
!880 = !DILocalVariable(name: "i", scope: !878, file: !111, line: 160, type: !19)
!881 = !DILocation(line: 158, column: 5, scope: !878)
!882 = !DILocation(line: 162, column: 5, scope: !878)
!883 = !DILocation(line: 163, column: 5, scope: !878)
!884 = !DILocation(line: 0, scope: !878)
!885 = !DILocation(line: 165, column: 24, scope: !886)
!886 = distinct !DILexicalBlock(scope: !887, file: !111, line: 164, column: 29)
!887 = distinct !DILexicalBlock(scope: !878, file: !111, line: 164, column: 5)
!888 = !DILocation(line: 165, column: 35, scope: !886)
!889 = !DILocation(line: 165, column: 23, scope: !886)
!890 = !DILocation(line: 165, column: 9, scope: !886)
!891 = !DILocation(line: 167, column: 9, scope: !892)
!892 = distinct !DILexicalBlock(scope: !878, file: !111, line: 167, column: 9)
!893 = !DILocation(line: 167, column: 20, scope: !892)
!894 = !DILocation(line: 167, column: 29, scope: !892, atomGroup: 6, atomRank: 2)
!895 = !DILocation(line: 167, column: 29, scope: !892, atomGroup: 6, atomRank: 1)
!896 = !DILocation(line: 168, column: 19, scope: !897)
!897 = distinct !DILexicalBlock(scope: !892, file: !111, line: 167, column: 35)
!898 = !DILocation(line: 168, column: 9, scope: !897)
!899 = !DILocation(line: 169, column: 9, scope: !897)
!900 = !DILocation(line: 169, column: 20, scope: !897)
!901 = !DILocation(line: 169, column: 29, scope: !897, atomGroup: 7, atomRank: 1)
!902 = !DILocation(line: 171, column: 9, scope: !903)
!903 = distinct !DILexicalBlock(scope: !878, file: !111, line: 171, column: 9)
!904 = !DILocation(line: 170, column: 5, scope: !897)
!905 = !DILocation(line: 171, column: 20, scope: !903)
!906 = !DILocation(line: 171, column: 30, scope: !903, atomGroup: 8, atomRank: 2)
!907 = !DILocation(line: 171, column: 30, scope: !903, atomGroup: 8, atomRank: 1)
!908 = !DILocation(line: 172, column: 19, scope: !909)
!909 = distinct !DILexicalBlock(scope: !903, file: !111, line: 171, column: 36)
!910 = !DILocation(line: 172, column: 9, scope: !909)
!911 = !DILocation(line: 173, column: 9, scope: !909)
!912 = !DILocation(line: 173, column: 20, scope: !909)
!913 = !DILocation(line: 173, column: 30, scope: !909, atomGroup: 9, atomRank: 1)
!914 = !DILocation(line: 175, column: 9, scope: !915)
!915 = distinct !DILexicalBlock(scope: !878, file: !111, line: 175, column: 9)
!916 = !DILocation(line: 174, column: 5, scope: !909)
!917 = !DILocation(line: 175, column: 20, scope: !915)
!918 = !DILocation(line: 175, column: 24, scope: !915, atomGroup: 10, atomRank: 2)
!919 = !DILocation(line: 175, column: 24, scope: !915, atomGroup: 10, atomRank: 1)
!920 = !DILocation(line: 176, column: 19, scope: !921)
!921 = distinct !DILexicalBlock(scope: !915, file: !111, line: 175, column: 30)
!922 = !DILocation(line: 176, column: 9, scope: !921)
!923 = !DILocation(line: 177, column: 9, scope: !921)
!924 = !DILocation(line: 177, column: 20, scope: !921)
!925 = !DILocation(line: 177, column: 24, scope: !921, atomGroup: 11, atomRank: 1)
!926 = !DILocation(line: 179, column: 9, scope: !927)
!927 = distinct !DILexicalBlock(scope: !878, file: !111, line: 179, column: 9)
!928 = !DILocation(line: 178, column: 5, scope: !921)
!929 = !DILocation(line: 179, column: 19, scope: !927, atomGroup: 12, atomRank: 2)
!930 = !DILocation(line: 179, column: 19, scope: !927, atomGroup: 12, atomRank: 1)
!931 = !DILocation(line: 180, column: 19, scope: !932)
!932 = distinct !DILexicalBlock(scope: !927, file: !111, line: 179, column: 25)
!933 = !DILocation(line: 180, column: 9, scope: !932)
!934 = !DILocation(line: 181, column: 19, scope: !932, atomGroup: 13, atomRank: 1)
!935 = !DILocation(line: 182, column: 5, scope: !932)
!936 = !DILocation(line: 183, column: 1, scope: !878, atomGroup: 14, atomRank: 1)
!937 = !DISubprogram(name: "Port_TournamentFrame", scope: !111, file: !111, line: 4, type: !938, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!938 = !DISubroutineType(types: !939)
!939 = !{null, !20, !20, !20, !20}
!940 = !DISubprogram(name: "MsgWin_Term", scope: !14, file: !14, line: 117, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubprogram(name: "IconWin_Term", scope: !14, file: !14, line: 125, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!942 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !943, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!943 = !DISubroutineType(types: !944)
!944 = !{null, !860}
!945 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!946 = !DISubroutineType(types: !947)
!947 = !{null, !846}
!948 = distinct !DISubprogram(name: "TourMenu_Draw", scope: !111, file: !111, line: 186, type: !293, scopeLine: 186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !949, keyInstructions: true)
!949 = !{!950, !956, !965, !969, !970, !972}
!950 = !DILocalVariable(name: "ref", scope: !948, file: !111, line: 187, type: !951)
!951 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !952)
!952 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !953)
!953 = !{!954, !955}
!954 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !952, file: !14, line: 33, baseType: !19, size: 32)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !952, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!956 = !DILocalVariable(name: "uv", scope: !948, file: !111, line: 188, type: !957)
!957 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !14, line: 44, baseType: !958)
!958 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !14, line: 38, size: 160, elements: !959)
!959 = !{!960, !961, !962, !963, !964}
!960 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !958, file: !14, line: 39, baseType: !19, size: 32)
!961 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !958, file: !14, line: 40, baseType: !19, size: 32, offset: 32)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !958, file: !14, line: 41, baseType: !19, size: 32, offset: 64)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !958, file: !14, line: 42, baseType: !19, size: 32, offset: 96)
!964 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !958, file: !14, line: 43, baseType: !19, size: 32, offset: 128)
!965 = !DILocalVariable(name: "name", scope: !948, file: !111, line: 189, type: !966)
!966 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 512, elements: !967)
!967 = !{!968}
!968 = !DISubrange(count: 64)
!969 = !DILocalVariable(name: "i", scope: !948, file: !111, line: 190, type: !19)
!970 = !DILocalVariable(name: "flash", scope: !948, file: !111, line: 191, type: !971)
!971 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 32)
!972 = !DILocalVariable(name: "selected", scope: !948, file: !111, line: 194, type: !966)
!973 = distinct !DIAssignID()
!974 = !DILocation(line: 0, scope: !948)
!975 = distinct !DIAssignID()
!976 = distinct !DIAssignID()
!977 = distinct !DIAssignID()
!978 = !DILocation(line: 187, column: 5, scope: !948)
!979 = !DILocation(line: 188, column: 5, scope: !948)
!980 = !DILocation(line: 189, column: 5, scope: !948)
!981 = !DILocation(line: 194, column: 5, scope: !948)
!982 = !DILocation(line: 195, column: 16, scope: !948, atomGroup: 1, atomRank: 1)
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 196, column: 8, scope: !985)
!985 = distinct !DILexicalBlock(scope: !948, file: !111, line: 196, column: 8)
!986 = !DILocation(line: 196, column: 19, scope: !985)
!987 = !DILocation(line: 196, column: 24, scope: !985, atomGroup: 2, atomRank: 1)
!988 = !DILocation(line: 197, column: 34, scope: !989)
!989 = distinct !DILexicalBlock(scope: !985, file: !111, line: 197, column: 13)
!990 = !DILocation(line: 0, scope: !985)
!991 = !DILocation(line: 198, column: 28, scope: !948)
!992 = !DILocation(line: 198, column: 39, scope: !948)
!993 = !DILocation(line: 198, column: 56, scope: !948)
!994 = !DILocation(line: 198, column: 45, scope: !948)
!995 = !DILocation(line: 198, column: 5, scope: !948)
!996 = !DILocation(line: 200, column: 24, scope: !948)
!997 = !DILocation(line: 200, column: 35, scope: !948)
!998 = !DILocation(line: 200, column: 5, scope: !948)
!999 = !DILocation(line: 201, column: 14, scope: !948)
!1000 = !DILocation(line: 201, column: 25, scope: !948)
!1001 = !DILocation(line: 202, column: 21, scope: !948)
!1002 = !DILocation(line: 202, column: 5, scope: !948)
!1003 = !DILocation(line: 203, column: 35, scope: !948)
!1004 = !DILocation(line: 203, column: 46, scope: !948)
!1005 = !DILocation(line: 203, column: 34, scope: !948)
!1006 = !DILocation(line: 203, column: 5, scope: !948)
!1007 = !DILocation(line: 204, column: 5, scope: !948)
!1008 = !DILocation(line: 205, column: 34, scope: !948)
!1009 = !DILocation(line: 205, column: 45, scope: !948)
!1010 = !DILocation(line: 205, column: 33, scope: !948)
!1011 = !DILocation(line: 205, column: 5, scope: !948)
!1012 = !DILocation(line: 207, column: 64, scope: !948)
!1013 = !DILocation(line: 207, column: 75, scope: !948)
!1014 = !DILocation(line: 207, column: 5, scope: !948)
!1015 = !DILocation(line: 210, column: 9, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1017, file: !111, line: 208, column: 29)
!1017 = distinct !DILexicalBlock(scope: !948, file: !111, line: 208, column: 5)
!1018 = !DILocation(line: 212, column: 23, scope: !1016)
!1019 = !DILocation(line: 212, column: 34, scope: !1016)
!1020 = !DILocation(line: 212, column: 50, scope: !1016)
!1021 = !DILocation(line: 212, column: 39, scope: !1016)
!1022 = !DILocation(line: 212, column: 61, scope: !1016)
!1023 = !DILocation(line: 212, column: 70, scope: !1016)
!1024 = !DILocation(line: 212, column: 81, scope: !1016)
!1025 = !DILocation(line: 213, column: 23, scope: !1016)
!1026 = !DILocation(line: 213, column: 44, scope: !1016)
!1027 = !DILocation(line: 211, column: 9, scope: !1016)
!1028 = !DILocation(line: 216, column: 15, scope: !1029, atomGroup: 13, atomRank: 1)
!1029 = distinct !DILexicalBlock(scope: !1030, file: !111, line: 215, column: 29)
!1030 = distinct !DILexicalBlock(scope: !948, file: !111, line: 215, column: 5)
!1031 = distinct !DIAssignID()
!1032 = !DILocation(line: 217, column: 15, scope: !1029, atomGroup: 14, atomRank: 1)
!1033 = distinct !DIAssignID()
!1034 = !DILocation(line: 218, column: 15, scope: !1029, atomGroup: 15, atomRank: 1)
!1035 = distinct !DIAssignID()
!1036 = !DILocation(line: 219, column: 15, scope: !1029, atomGroup: 16, atomRank: 1)
!1037 = distinct !DIAssignID()
!1038 = !DILocation(line: 220, column: 9, scope: !1029)
!1039 = !DILocation(line: 221, column: 9, scope: !1029)
!1040 = !DILocation(line: 222, column: 9, scope: !1029)
!1041 = !DILocation(line: 223, column: 9, scope: !1029)
!1042 = !DILocation(line: 224, column: 9, scope: !1029)
!1043 = !DILocation(line: 216, column: 15, scope: !1029, atomGroup: 170, atomRank: 1)
!1044 = !DILocation(line: 217, column: 15, scope: !1029, atomGroup: 171, atomRank: 1)
!1045 = !DILocation(line: 218, column: 15, scope: !1029, atomGroup: 172, atomRank: 1)
!1046 = !DILocation(line: 219, column: 15, scope: !1029, atomGroup: 173, atomRank: 1)
!1047 = !DILocation(line: 226, column: 11, scope: !948, atomGroup: 19, atomRank: 1)
!1048 = distinct !DIAssignID()
!1049 = !DILocation(line: 227, column: 11, scope: !948, atomGroup: 20, atomRank: 1)
!1050 = distinct !DIAssignID()
!1051 = !DILocation(line: 228, column: 11, scope: !948, atomGroup: 21, atomRank: 1)
!1052 = distinct !DIAssignID()
!1053 = !DILocation(line: 229, column: 11, scope: !948, atomGroup: 22, atomRank: 1)
!1054 = distinct !DIAssignID()
!1055 = !DILocation(line: 230, column: 5, scope: !948)
!1056 = !DILocation(line: 231, column: 35, scope: !948)
!1057 = !DILocation(line: 231, column: 46, scope: !948)
!1058 = !DILocation(line: 231, column: 34, scope: !948)
!1059 = !DILocation(line: 231, column: 69, scope: !948)
!1060 = !DILocation(line: 231, column: 57, scope: !948)
!1061 = !DILocation(line: 231, column: 5, scope: !948)
!1062 = !DILocation(line: 232, column: 5, scope: !948, atomGroup: 156, atomRank: 1)
!1063 = !DILocation(line: 234, column: 15, scope: !1064, atomGroup: 26, atomRank: 1)
!1064 = distinct !DILexicalBlock(scope: !1065, file: !111, line: 232, column: 29)
!1065 = distinct !DILexicalBlock(scope: !948, file: !111, line: 232, column: 5)
!1066 = distinct !DIAssignID()
!1067 = !DILocation(line: 235, column: 19, scope: !1064)
!1068 = !DILocation(line: 235, column: 26, scope: !1064, atomGroup: 27, atomRank: 2)
!1069 = !DILocation(line: 235, column: 15, scope: !1064, atomGroup: 27, atomRank: 1)
!1070 = distinct !DIAssignID()
!1071 = !DILocation(line: 236, column: 26, scope: !1064, atomGroup: 28, atomRank: 2)
!1072 = !DILocation(line: 236, column: 15, scope: !1064, atomGroup: 28, atomRank: 1)
!1073 = distinct !DIAssignID()
!1074 = !DILocation(line: 237, column: 15, scope: !1064, atomGroup: 29, atomRank: 1)
!1075 = distinct !DIAssignID()
!1076 = !DILocation(line: 238, column: 49, scope: !1064)
!1077 = !DILocation(line: 238, column: 9, scope: !1064)
!1078 = !DILocation(line: 239, column: 9, scope: !1064)
!1079 = !DILocation(line: 240, column: 13, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1064, file: !111, line: 240, column: 13)
!1081 = !DILocation(line: 240, column: 24, scope: !1080)
!1082 = !DILocation(line: 240, column: 34, scope: !1080, atomGroup: 30, atomRank: 2)
!1083 = !DILocation(line: 240, column: 39, scope: !1080, atomGroup: 30, atomRank: 1)
!1084 = !DILocation(line: 240, column: 44, scope: !1080)
!1085 = !DILocation(line: 240, column: 55, scope: !1080)
!1086 = !DILocation(line: 240, column: 73, scope: !1080)
!1087 = !DILocation(line: 240, column: 62, scope: !1080)
!1088 = !DILocation(line: 240, column: 62, scope: !1080, atomGroup: 31, atomRank: 2)
!1089 = !DILocation(line: 240, column: 39, scope: !1080, atomGroup: 31, atomRank: 1)
!1090 = !DILocation(line: 0, scope: !1080)
!1091 = !DILocation(line: 245, column: 9, scope: !1064)
!1092 = !DILocation(line: 246, column: 9, scope: !1064)
!1093 = !DILocation(line: 247, column: 9, scope: !1064)
!1094 = !DILocation(line: 248, column: 9, scope: !1064)
!1095 = !DILocation(line: 249, column: 15, scope: !1064, atomGroup: 32, atomRank: 1)
!1096 = distinct !DIAssignID()
!1097 = !DILocation(line: 250, column: 15, scope: !1064, atomGroup: 33, atomRank: 1)
!1098 = distinct !DIAssignID()
!1099 = !DILocation(line: 251, column: 19, scope: !1064, atomGroup: 34, atomRank: 2)
!1100 = !DILocation(line: 251, column: 15, scope: !1064, atomGroup: 34, atomRank: 1)
!1101 = distinct !DIAssignID()
!1102 = !DILocation(line: 252, column: 23, scope: !1064, atomGroup: 35, atomRank: 2)
!1103 = !DILocation(line: 252, column: 15, scope: !1064, atomGroup: 35, atomRank: 1)
!1104 = distinct !DIAssignID()
!1105 = !DILocation(line: 253, column: 9, scope: !1064)
!1106 = !DILocation(line: 254, column: 9, scope: !1064)
!1107 = !DILocation(line: 232, column: 19, scope: !1065, atomGroup: 24, atomRank: 1)
!1108 = !DILocation(line: 232, column: 5, scope: !948, atomGroup: 25, atomRank: 1)
!1109 = distinct !{!1109, !1110, !1111}
!1110 = !DILocation(line: 232, column: 5, scope: !948)
!1111 = !DILocation(line: 255, column: 5, scope: !948)
!1112 = !DILocation(line: 256, column: 14, scope: !948)
!1113 = !DILocation(line: 256, column: 35, scope: !948)
!1114 = !DILocation(line: 256, column: 40, scope: !948, atomGroup: 38, atomRank: 2)
!1115 = !DILocation(line: 256, column: 11, scope: !948, atomGroup: 38, atomRank: 1)
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 257, column: 11, scope: !948, atomGroup: 39, atomRank: 1)
!1118 = distinct !DIAssignID()
!1119 = !DILocation(line: 258, column: 11, scope: !948, atomGroup: 40, atomRank: 1)
!1120 = distinct !DIAssignID()
!1121 = !DILocation(line: 259, column: 19, scope: !948, atomGroup: 41, atomRank: 2)
!1122 = !DILocation(line: 259, column: 11, scope: !948, atomGroup: 41, atomRank: 1)
!1123 = distinct !DIAssignID()
!1124 = !DILocation(line: 260, column: 5, scope: !948)
!1125 = !DILocation(line: 261, column: 5, scope: !948)
!1126 = !DILocation(line: 262, column: 35, scope: !948)
!1127 = !DILocation(line: 262, column: 56, scope: !948)
!1128 = !DILocation(line: 262, column: 5, scope: !948)
!1129 = !DILocation(line: 263, column: 14, scope: !948)
!1130 = !DILocation(line: 263, column: 35, scope: !948)
!1131 = !DILocation(line: 263, column: 40, scope: !948, atomGroup: 42, atomRank: 2)
!1132 = !DILocation(line: 263, column: 11, scope: !948, atomGroup: 42, atomRank: 1)
!1133 = distinct !DIAssignID()
!1134 = !DILocation(line: 264, column: 19, scope: !948, atomGroup: 43, atomRank: 2)
!1135 = !DILocation(line: 264, column: 11, scope: !948, atomGroup: 43, atomRank: 1)
!1136 = distinct !DIAssignID()
!1137 = !DILocation(line: 265, column: 14, scope: !948)
!1138 = !DILocation(line: 265, column: 35, scope: !948)
!1139 = !DILocation(line: 265, column: 40, scope: !948, atomGroup: 44, atomRank: 2)
!1140 = !DILocation(line: 265, column: 11, scope: !948, atomGroup: 44, atomRank: 1)
!1141 = distinct !DIAssignID()
!1142 = !DILocation(line: 266, column: 19, scope: !948, atomGroup: 45, atomRank: 2)
!1143 = !DILocation(line: 266, column: 11, scope: !948, atomGroup: 45, atomRank: 1)
!1144 = distinct !DIAssignID()
!1145 = !DILocation(line: 267, column: 5, scope: !948)
!1146 = !DILocation(line: 268, column: 5, scope: !948)
!1147 = !DILocation(line: 269, column: 5, scope: !948)
!1148 = !DILocation(line: 270, column: 35, scope: !948)
!1149 = !DILocation(line: 270, column: 5, scope: !948)
!1150 = !DILocation(line: 273, column: 15, scope: !1151, atomGroup: 49, atomRank: 1)
!1151 = distinct !DILexicalBlock(scope: !1152, file: !111, line: 271, column: 29)
!1152 = distinct !DILexicalBlock(scope: !948, file: !111, line: 271, column: 5)
!1153 = distinct !DIAssignID()
!1154 = !DILocation(line: 274, column: 15, scope: !1151, atomGroup: 50, atomRank: 1)
!1155 = distinct !DIAssignID()
!1156 = !DILocation(line: 275, column: 15, scope: !1151, atomGroup: 51, atomRank: 1)
!1157 = distinct !DIAssignID()
!1158 = !DILocation(line: 276, column: 15, scope: !1151, atomGroup: 52, atomRank: 1)
!1159 = distinct !DIAssignID()
!1160 = !DILocation(line: 277, column: 9, scope: !1151)
!1161 = !DILocation(line: 278, column: 9, scope: !1151)
!1162 = !DILocation(line: 279, column: 44, scope: !1151)
!1163 = !DILocation(line: 279, column: 55, scope: !1151)
!1164 = !DILocation(line: 279, column: 65, scope: !1151)
!1165 = !DILocation(line: 279, column: 9, scope: !1151)
!1166 = !DILocation(line: 273, column: 15, scope: !1151, atomGroup: 176, atomRank: 1)
!1167 = !DILocation(line: 274, column: 15, scope: !1151, atomGroup: 177, atomRank: 1)
!1168 = !DILocation(line: 275, column: 15, scope: !1151, atomGroup: 178, atomRank: 1)
!1169 = !DILocation(line: 276, column: 15, scope: !1151, atomGroup: 179, atomRank: 1)
!1170 = !DILocation(line: 283, column: 15, scope: !1171, atomGroup: 58, atomRank: 1)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !111, line: 281, column: 29)
!1172 = distinct !DILexicalBlock(scope: !948, file: !111, line: 281, column: 5)
!1173 = distinct !DIAssignID()
!1174 = !DILocation(line: 284, column: 15, scope: !1171, atomGroup: 59, atomRank: 1)
!1175 = distinct !DIAssignID()
!1176 = !DILocation(line: 285, column: 15, scope: !1171, atomGroup: 60, atomRank: 1)
!1177 = distinct !DIAssignID()
!1178 = !DILocation(line: 286, column: 15, scope: !1171, atomGroup: 61, atomRank: 1)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 287, column: 9, scope: !1171)
!1181 = !DILocation(line: 288, column: 9, scope: !1171)
!1182 = !DILocation(line: 289, column: 9, scope: !1171)
!1183 = !DILocation(line: 290, column: 9, scope: !1171)
!1184 = !DILocation(line: 291, column: 9, scope: !1171)
!1185 = !DILocation(line: 283, column: 15, scope: !1171, atomGroup: 183, atomRank: 1)
!1186 = !DILocation(line: 284, column: 15, scope: !1171, atomGroup: 184, atomRank: 1)
!1187 = !DILocation(line: 285, column: 15, scope: !1171, atomGroup: 185, atomRank: 1)
!1188 = !DILocation(line: 286, column: 15, scope: !1171, atomGroup: 186, atomRank: 1)
!1189 = !DILocation(line: 283, column: 15, scope: !1171, atomGroup: 189, atomRank: 1)
!1190 = !DILocation(line: 284, column: 15, scope: !1171, atomGroup: 190, atomRank: 1)
!1191 = !DILocation(line: 285, column: 15, scope: !1171, atomGroup: 191, atomRank: 1)
!1192 = !DILocation(line: 286, column: 15, scope: !1171, atomGroup: 192, atomRank: 1)
!1193 = !DILocation(line: 294, column: 15, scope: !948)
!1194 = !DILocation(line: 294, column: 36, scope: !948)
!1195 = !DILocation(line: 294, column: 41, scope: !948)
!1196 = !DILocation(line: 294, column: 46, scope: !948, atomGroup: 64, atomRank: 2)
!1197 = !DILocation(line: 294, column: 11, scope: !948, atomGroup: 64, atomRank: 1)
!1198 = distinct !DIAssignID()
!1199 = !DILocation(line: 295, column: 19, scope: !948, atomGroup: 65, atomRank: 2)
!1200 = !DILocation(line: 295, column: 11, scope: !948, atomGroup: 65, atomRank: 1)
!1201 = distinct !DIAssignID()
!1202 = !DILocation(line: 296, column: 15, scope: !948)
!1203 = !DILocation(line: 296, column: 36, scope: !948)
!1204 = !DILocation(line: 296, column: 41, scope: !948)
!1205 = !DILocation(line: 296, column: 46, scope: !948, atomGroup: 66, atomRank: 2)
!1206 = !DILocation(line: 296, column: 11, scope: !948, atomGroup: 66, atomRank: 1)
!1207 = distinct !DIAssignID()
!1208 = !DILocation(line: 297, column: 19, scope: !948, atomGroup: 67, atomRank: 2)
!1209 = !DILocation(line: 297, column: 11, scope: !948, atomGroup: 67, atomRank: 1)
!1210 = distinct !DIAssignID()
!1211 = !DILocation(line: 298, column: 5, scope: !948)
!1212 = !DILocation(line: 299, column: 5, scope: !948)
!1213 = !DILocation(line: 301, column: 15, scope: !1214, atomGroup: 71, atomRank: 1)
!1214 = distinct !DILexicalBlock(scope: !1215, file: !111, line: 300, column: 29)
!1215 = distinct !DILexicalBlock(scope: !948, file: !111, line: 300, column: 5)
!1216 = distinct !DIAssignID()
!1217 = !DILocation(line: 302, column: 15, scope: !1214, atomGroup: 72, atomRank: 1)
!1218 = distinct !DIAssignID()
!1219 = !DILocation(line: 303, column: 15, scope: !1214, atomGroup: 73, atomRank: 1)
!1220 = distinct !DIAssignID()
!1221 = !DILocation(line: 304, column: 15, scope: !1214, atomGroup: 74, atomRank: 1)
!1222 = distinct !DIAssignID()
!1223 = !DILocation(line: 305, column: 9, scope: !1214)
!1224 = !DILocation(line: 306, column: 9, scope: !1214)
!1225 = !DILocation(line: 307, column: 9, scope: !1214)
!1226 = !DILocation(line: 301, column: 15, scope: !1214, atomGroup: 195, atomRank: 1)
!1227 = !DILocation(line: 302, column: 15, scope: !1214, atomGroup: 196, atomRank: 1)
!1228 = !DILocation(line: 303, column: 15, scope: !1214, atomGroup: 197, atomRank: 1)
!1229 = !DILocation(line: 304, column: 15, scope: !1214, atomGroup: 198, atomRank: 1)
!1230 = !DILocation(line: 310, column: 15, scope: !1231, atomGroup: 80, atomRank: 1)
!1231 = distinct !DILexicalBlock(scope: !1232, file: !111, line: 309, column: 29)
!1232 = distinct !DILexicalBlock(scope: !948, file: !111, line: 309, column: 5)
!1233 = distinct !DIAssignID()
!1234 = !DILocation(line: 311, column: 15, scope: !1231, atomGroup: 81, atomRank: 1)
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 312, column: 15, scope: !1231, atomGroup: 82, atomRank: 1)
!1237 = distinct !DIAssignID()
!1238 = !DILocation(line: 313, column: 15, scope: !1231, atomGroup: 83, atomRank: 1)
!1239 = distinct !DIAssignID()
!1240 = !DILocation(line: 314, column: 9, scope: !1231)
!1241 = !DILocation(line: 315, column: 9, scope: !1231)
!1242 = !DILocation(line: 316, column: 9, scope: !1231)
!1243 = !DILocation(line: 310, column: 15, scope: !1231, atomGroup: 201, atomRank: 1)
!1244 = !DILocation(line: 311, column: 15, scope: !1231, atomGroup: 202, atomRank: 1)
!1245 = !DILocation(line: 312, column: 15, scope: !1231, atomGroup: 203, atomRank: 1)
!1246 = !DILocation(line: 313, column: 15, scope: !1231, atomGroup: 204, atomRank: 1)
!1247 = !DILocation(line: 320, column: 30, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1249, file: !111, line: 318, column: 29)
!1249 = distinct !DILexicalBlock(scope: !948, file: !111, line: 318, column: 5)
!1250 = !DILocation(line: 320, column: 41, scope: !1248)
!1251 = !DILocation(line: 320, column: 29, scope: !1248)
!1252 = !DILocation(line: 320, column: 9, scope: !1248)
!1253 = !DILocation(line: 325, column: 5, scope: !948)
!1254 = !DILocation(line: 326, column: 23, scope: !948)
!1255 = !DILocation(line: 326, column: 34, scope: !948)
!1256 = !DILocation(line: 326, column: 5, scope: !948)
!1257 = !DILocation(line: 327, column: 1, scope: !948)
!1258 = !DILocation(line: 327, column: 1, scope: !948, atomGroup: 92, atomRank: 1)
!1259 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !1260, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!19, !1262, !1263, null}
!1262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!1263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1264, size: 64)
!1264 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !113)
!1265 = !DISubprogram(name: "Sprite_DrawPicture", scope: !14, file: !14, line: 93, type: !1266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = !DISubroutineType(types: !1267)
!1267 = !{null, !846, !19, !19, !19}
!1268 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{null, !860, !1262, !1262, !1271}
!1271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !951, size: 64)
!1272 = !DISubprogram(name: "FlashAnim_Blink", scope: !14, file: !14, line: 110, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1273 = !DISubroutineType(types: !1274)
!1274 = !{null, !860, !1271, !853, !19}
!1275 = !DISubprogram(name: "FlashAnim_Talk", scope: !14, file: !14, line: 111, type: !1273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1276 = !DISubprogram(name: "Num_DrawChild", scope: !26, file: !26, line: 22, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubroutineType(types: !1278)
!1278 = !{null, !860, !1262, !1262, !19, !19, !19, !19, !19, !19, !19}
!1279 = !DISubprogram(name: "Flash_ClipSetUv", scope: !14, file: !14, line: 108, type: !1280, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1280 = !DISubroutineType(types: !1281)
!1281 = !{null, !860, !1271, !1282}
!1282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !957, size: 64)
!1283 = !DISubprogram(name: "FlashAnim_Sheet", scope: !14, file: !14, line: 113, type: !1284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = !DISubroutineType(types: !1285)
!1285 = !{null, !860, !1271, !853, !853, !1282, !19, !19, !19}
!1286 = !DISubprogram(name: "Flash_ClipSetColor", scope: !14, file: !14, line: 147, type: !1287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1287 = !DISubroutineType(types: !1288)
!1288 = !{null, !860, !1271, !1289}
!1289 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !1290)
!1290 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!1291 = !DISubprogram(name: "Flash_ClipSetTex", scope: !14, file: !14, line: 109, type: !1292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1292 = !DISubroutineType(types: !1293)
!1293 = !{null, !860, !1271, !19}
!1294 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !14, file: !14, line: 107, type: !1295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{null, !860, !1271, !19, !19}
!1297 = !DISubprogram(name: "Port_TournamentDraw", scope: !111, file: !111, line: 3, type: !1298, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1298 = !DISubroutineType(types: !1299)
!1299 = !{null, !846, !1263}
!1300 = !DISubprogram(name: "IconWin_Draw", scope: !14, file: !14, line: 124, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1301 = !DISubprogram(name: "MsgWin_Draw", scope: !14, file: !14, line: 118, type: !1302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1302 = !DISubroutineType(types: !1303)
!1303 = !{null, !19, !19, !19}
!1304 = distinct !DISubprogram(name: "TourMenu_ClipGoto", scope: !111, file: !111, line: 330, type: !1305, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1307, keyInstructions: true)
!1305 = !DISubroutineType(types: !1306)
!1306 = !{null, !19, !19, !1262}
!1307 = !{!1308, !1309, !1310, !1311, !1312, !1313}
!1308 = !DILocalVariable(name: "movie", arg: 1, scope: !1304, file: !111, line: 330, type: !19)
!1309 = !DILocalVariable(name: "kind", arg: 2, scope: !1304, file: !111, line: 330, type: !19)
!1310 = !DILocalVariable(name: "label", arg: 3, scope: !1304, file: !111, line: 330, type: !1262)
!1311 = !DILocalVariable(name: "ref", scope: !1304, file: !111, line: 331, type: !951)
!1312 = !DILocalVariable(name: "name", scope: !1304, file: !111, line: 332, type: !966)
!1313 = !DILocalVariable(name: "flash", scope: !1304, file: !111, line: 333, type: !971)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 0, scope: !1304)
!1316 = distinct !DIAssignID()
!1317 = !DILocation(line: 331, column: 5, scope: !1304)
!1318 = !DILocation(line: 332, column: 5, scope: !1304)
!1319 = !DILocation(line: 333, column: 38, scope: !1304)
!1320 = !DILocation(line: 335, column: 5, scope: !1304, atomGroup: 2, atomRank: 1)
!1321 = !DILocation(line: 337, column: 56, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1304, file: !111, line: 335, column: 19)
!1323 = !DILocation(line: 337, column: 45, scope: !1322)
!1324 = !DILocation(line: 337, column: 69, scope: !1322)
!1325 = !DILocation(line: 337, column: 9, scope: !1322)
!1326 = !DILocation(line: 338, column: 9, scope: !1322, atomGroup: 3, atomRank: 1)
!1327 = !DILocation(line: 340, column: 47, scope: !1322)
!1328 = !DILocation(line: 340, column: 71, scope: !1322)
!1329 = !DILocation(line: 340, column: 9, scope: !1322)
!1330 = !DILocation(line: 341, column: 9, scope: !1322, atomGroup: 4, atomRank: 1)
!1331 = !DILocation(line: 343, column: 9, scope: !1322)
!1332 = !DILocation(line: 344, column: 9, scope: !1322, atomGroup: 5, atomRank: 1)
!1333 = !DILocation(line: 346, column: 49, scope: !1322)
!1334 = !DILocation(line: 346, column: 73, scope: !1322)
!1335 = !DILocation(line: 346, column: 9, scope: !1322)
!1336 = !DILocation(line: 347, column: 9, scope: !1322, atomGroup: 6, atomRank: 1)
!1337 = !DILocation(line: 333, column: 49, scope: !1304)
!1338 = !DILocation(line: 333, column: 38, scope: !1304, atomGroup: 1, atomRank: 2)
!1339 = !DILocation(line: 351, column: 21, scope: !1304)
!1340 = !DILocation(line: 351, column: 5, scope: !1304)
!1341 = !DILocation(line: 352, column: 5, scope: !1304)
!1342 = !DILocation(line: 353, column: 1, scope: !1304)
!1343 = !DILocation(line: 353, column: 1, scope: !1304, atomGroup: 7, atomRank: 1)
!1344 = !DISubprogram(name: "strcpy", scope: !111, file: !111, line: 22, type: !1345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1345 = !DISubroutineType(types: !1346)
!1346 = !{!1262, !1262, !1263}
!1347 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !1348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1348 = !DISubroutineType(types: !1349)
!1349 = !{null, !860, !1271, !1262}
!1350 = distinct !DISubprogram(name: "TourMenu_Update", scope: !111, file: !111, line: 356, type: !293, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1351, keyInstructions: true)
!1351 = !{!1352}
!1352 = !DILocalVariable(name: "i", scope: !1350, file: !111, line: 357, type: !19)
!1353 = !DILocation(line: 359, column: 10, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1350, file: !111, line: 359, column: 9)
!1355 = !DILocation(line: 359, column: 21, scope: !1354)
!1356 = !DILocation(line: 359, column: 27, scope: !1354)
!1357 = !DILocation(line: 359, column: 27, scope: !1354, atomGroup: 1, atomRank: 2)
!1358 = !DILocation(line: 359, column: 32, scope: !1354, atomGroup: 1, atomRank: 1)
!1359 = !DILocation(line: 359, column: 46, scope: !1354)
!1360 = !DILocation(line: 359, column: 56, scope: !1354, atomGroup: 2, atomRank: 2)
!1361 = !DILocation(line: 359, column: 61, scope: !1354, atomGroup: 2, atomRank: 1)
!1362 = !DILocation(line: 359, column: 64, scope: !1354)
!1363 = !DILocation(line: 359, column: 81, scope: !1354, atomGroup: 3, atomRank: 2)
!1364 = !DILocation(line: 364, column: 24, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !111, line: 363, column: 29)
!1366 = distinct !DILexicalBlock(scope: !1350, file: !111, line: 363, column: 5)
!1367 = !DILocation(line: 359, column: 61, scope: !1354, atomGroup: 3, atomRank: 1)
!1368 = !DILocation(line: 360, column: 43, scope: !1369)
!1369 = distinct !DILexicalBlock(scope: !1354, file: !111, line: 359, column: 87)
!1370 = !DILocation(line: 360, column: 32, scope: !1369)
!1371 = !DILocation(line: 360, column: 53, scope: !1369, atomGroup: 4, atomRank: 2)
!1372 = !DILocation(line: 360, column: 20, scope: !1369)
!1373 = !DILocation(line: 360, column: 30, scope: !1369, atomGroup: 4, atomRank: 1)
!1374 = !DILocation(line: 361, column: 32, scope: !1369)
!1375 = !DILocation(line: 361, column: 43, scope: !1369)
!1376 = !DILocation(line: 361, column: 73, scope: !1369)
!1377 = !DILocation(line: 361, column: 9, scope: !1369)
!1378 = !DILocation(line: 362, column: 5, scope: !1369)
!1379 = !DILocation(line: 0, scope: !1350)
!1380 = !DILocation(line: 364, column: 35, scope: !1365)
!1381 = !DILocation(line: 364, column: 23, scope: !1365)
!1382 = !DILocation(line: 364, column: 9, scope: !1365)
!1383 = !DILocation(line: 366, column: 1, scope: !1350, atomGroup: 10, atomRank: 1)
!1384 = !DISubprogram(name: "Voice_GetStat", scope: !14, file: !14, line: 126, type: !1385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{!19, !19}
!1387 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1388 = !DISubroutineType(types: !1389)
!1389 = !{null, !846, !19, !19}
!1390 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !943, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = distinct !DISubprogram(name: "TourMenu_Input", scope: !111, file: !111, line: 371, type: !1392, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1394, keyInstructions: true)
!1392 = !DISubroutineType(types: !1393)
!1393 = !{null, !853}
!1394 = !{!1395}
!1395 = !DILocalVariable(name: "result", arg: 1, scope: !1391, file: !111, line: 371, type: !853)
!1396 = distinct !DIAssignID()
!1397 = !DILocation(line: 0, scope: !1304, inlinedAt: !1398)
!1398 = distinct !DILocation(line: 513, column: 13, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1400, file: !111, line: 505, column: 49)
!1400 = distinct !DILexicalBlock(scope: !1401, file: !111, line: 505, column: 20)
!1401 = distinct !DILexicalBlock(scope: !1402, file: !111, line: 497, column: 20)
!1402 = distinct !DILexicalBlock(scope: !1403, file: !111, line: 489, column: 13)
!1403 = distinct !DILexicalBlock(scope: !1391, file: !111, line: 378, column: 31)
!1404 = distinct !DIAssignID()
!1405 = distinct !DIAssignID()
!1406 = !DILocation(line: 0, scope: !1304, inlinedAt: !1407)
!1407 = distinct !DILocation(line: 495, column: 13, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !1402, file: !111, line: 489, column: 68)
!1409 = distinct !DIAssignID()
!1410 = distinct !DIAssignID()
!1411 = !DILocation(line: 0, scope: !1304, inlinedAt: !1412)
!1412 = distinct !DILocation(line: 490, column: 13, scope: !1408)
!1413 = distinct !DIAssignID()
!1414 = distinct !DIAssignID()
!1415 = !DILocation(line: 0, scope: !1304, inlinedAt: !1416)
!1416 = distinct !DILocation(line: 483, column: 13, scope: !1417)
!1417 = distinct !DILexicalBlock(scope: !1418, file: !111, line: 481, column: 49)
!1418 = distinct !DILexicalBlock(scope: !1419, file: !111, line: 481, column: 20)
!1419 = distinct !DILexicalBlock(scope: !1403, file: !111, line: 469, column: 13)
!1420 = distinct !DIAssignID()
!1421 = distinct !DIAssignID()
!1422 = !DILocation(line: 0, scope: !1304, inlinedAt: !1423)
!1423 = distinct !DILocation(line: 477, column: 13, scope: !1424)
!1424 = distinct !DILexicalBlock(scope: !1419, file: !111, line: 469, column: 42)
!1425 = distinct !DIAssignID()
!1426 = distinct !DIAssignID()
!1427 = !DILocation(line: 0, scope: !1304, inlinedAt: !1428)
!1428 = distinct !DILocation(line: 432, column: 13, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !1430, file: !111, line: 426, column: 44)
!1430 = distinct !DILexicalBlock(scope: !1431, file: !111, line: 426, column: 20)
!1431 = distinct !DILexicalBlock(scope: !1403, file: !111, line: 418, column: 13)
!1432 = distinct !DIAssignID()
!1433 = distinct !DIAssignID()
!1434 = !DILocation(line: 0, scope: !1304, inlinedAt: !1435)
!1435 = distinct !DILocation(line: 427, column: 13, scope: !1429)
!1436 = distinct !DIAssignID()
!1437 = distinct !DIAssignID()
!1438 = !DILocation(line: 0, scope: !1304, inlinedAt: !1439)
!1439 = distinct !DILocation(line: 424, column: 13, scope: !1440)
!1440 = distinct !DILexicalBlock(scope: !1431, file: !111, line: 418, column: 37)
!1441 = distinct !DIAssignID()
!1442 = distinct !DIAssignID()
!1443 = !DILocation(line: 0, scope: !1304, inlinedAt: !1444)
!1444 = distinct !DILocation(line: 419, column: 13, scope: !1440)
!1445 = distinct !DIAssignID()
!1446 = distinct !DIAssignID()
!1447 = !DILocation(line: 0, scope: !1304, inlinedAt: !1448)
!1448 = distinct !DILocation(line: 396, column: 13, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1450, file: !111, line: 390, column: 44)
!1450 = distinct !DILexicalBlock(scope: !1451, file: !111, line: 390, column: 20)
!1451 = distinct !DILexicalBlock(scope: !1403, file: !111, line: 380, column: 13)
!1452 = distinct !DIAssignID()
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 0, scope: !1304, inlinedAt: !1455)
!1455 = distinct !DILocation(line: 391, column: 13, scope: !1449)
!1456 = distinct !DIAssignID()
!1457 = distinct !DIAssignID()
!1458 = !DILocation(line: 0, scope: !1304, inlinedAt: !1459)
!1459 = distinct !DILocation(line: 386, column: 13, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1451, file: !111, line: 380, column: 37)
!1461 = distinct !DIAssignID()
!1462 = distinct !DIAssignID()
!1463 = !DILocation(line: 0, scope: !1304, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 381, column: 13, scope: !1460)
!1465 = distinct !DIAssignID()
!1466 = !DILocation(line: 0, scope: !1391)
!1467 = !DILocation(line: 372, column: 11, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1391, file: !111, line: 372, column: 9)
!1469 = !DILocation(line: 372, column: 31, scope: !1468)
!1470 = !DILocation(line: 372, column: 37, scope: !1468)
!1471 = !DILocation(line: 372, column: 37, scope: !1468, atomGroup: 1, atomRank: 2)
!1472 = !DILocation(line: 372, column: 9, scope: !1468, atomGroup: 1, atomRank: 1)
!1473 = !DILocation(line: 375, column: 22, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1391, file: !111, line: 375, column: 9)
!1475 = !DILocation(line: 375, column: 28, scope: !1474)
!1476 = !DILocation(line: 375, column: 28, scope: !1474, atomGroup: 3, atomRank: 2)
!1477 = !DILocation(line: 375, column: 9, scope: !1474, atomGroup: 3, atomRank: 1)
!1478 = !DILocation(line: 376, column: 26, scope: !1479, atomGroup: 4, atomRank: 2)
!1479 = distinct !DILexicalBlock(scope: !1474, file: !111, line: 375, column: 34)
!1480 = !DILocation(line: 376, column: 26, scope: !1479, atomGroup: 4, atomRank: 1)
!1481 = !DILocation(line: 378, column: 13, scope: !1391)
!1482 = !DILocation(line: 377, column: 5, scope: !1479)
!1483 = !DILocation(line: 378, column: 24, scope: !1391)
!1484 = !DILocation(line: 378, column: 24, scope: !1391, atomGroup: 5, atomRank: 2)
!1485 = !DILocation(line: 378, column: 5, scope: !1391, atomGroup: 5, atomRank: 1)
!1486 = !DILocation(line: 380, column: 21, scope: !1451)
!1487 = !DILocation(line: 380, column: 32, scope: !1451)
!1488 = !DILocation(line: 380, column: 32, scope: !1451, atomGroup: 6, atomRank: 2)
!1489 = !DILocation(line: 380, column: 32, scope: !1451, atomGroup: 6, atomRank: 1)
!1490 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1464)
!1491 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1464)
!1492 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !1464)
!1493 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !1464)
!1494 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !1464)
!1495 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !1464)
!1496 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1464)
!1497 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1464)
!1498 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1464)
!1499 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1464)
!1500 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1464)
!1501 = !DILocation(line: 382, column: 14, scope: !1460)
!1502 = !DILocation(line: 382, column: 25, scope: !1460)
!1503 = !DILocation(line: 382, column: 43, scope: !1460)
!1504 = !DILocation(line: 382, column: 50, scope: !1460)
!1505 = !DILocation(line: 382, column: 50, scope: !1460, atomGroup: 7, atomRank: 2)
!1506 = !DILocation(line: 382, column: 50, scope: !1460, atomGroup: 7, atomRank: 1)
!1507 = !DILocation(line: 383, column: 18, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1460, file: !111, line: 383, column: 17)
!1509 = !DILocation(line: 383, column: 29, scope: !1508)
!1510 = !DILocation(line: 383, column: 47, scope: !1508)
!1511 = !DILocation(line: 383, column: 55, scope: !1508, atomGroup: 8, atomRank: 2)
!1512 = !DILocation(line: 383, column: 55, scope: !1508, atomGroup: 8, atomRank: 1)
!1513 = !DILocation(line: 384, column: 55, scope: !1514, atomGroup: 9, atomRank: 1)
!1514 = distinct !DILexicalBlock(scope: !1508, file: !111, line: 383, column: 60)
!1515 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1459)
!1516 = !DILocation(line: 385, column: 13, scope: !1514)
!1517 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1459)
!1518 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1459)
!1519 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !1459)
!1520 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !1459)
!1521 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !1459)
!1522 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !1459)
!1523 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1459)
!1524 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1459)
!1525 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1459)
!1526 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1459)
!1527 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1459)
!1528 = !DILocation(line: 387, column: 37, scope: !1460)
!1529 = !DILocation(line: 387, column: 48, scope: !1460)
!1530 = !DILocation(line: 387, column: 66, scope: !1460)
!1531 = !DILocation(line: 387, column: 74, scope: !1460, atomGroup: 10, atomRank: 2)
!1532 = !DILocation(line: 387, column: 24, scope: !1460)
!1533 = !DILocation(line: 387, column: 34, scope: !1460, atomGroup: 10, atomRank: 1)
!1534 = !DILocation(line: 388, column: 36, scope: !1460)
!1535 = !DILocation(line: 388, column: 47, scope: !1460)
!1536 = !DILocation(line: 388, column: 77, scope: !1460)
!1537 = !DILocation(line: 388, column: 13, scope: !1460)
!1538 = !DILocation(line: 389, column: 13, scope: !1460)
!1539 = !DILocation(line: 390, column: 9, scope: !1460)
!1540 = !DILocation(line: 390, column: 39, scope: !1450)
!1541 = !DILocation(line: 390, column: 39, scope: !1450, atomGroup: 11, atomRank: 2)
!1542 = !DILocation(line: 390, column: 39, scope: !1450, atomGroup: 11, atomRank: 1)
!1543 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1455)
!1544 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1455)
!1545 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !1455)
!1546 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !1455)
!1547 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !1455)
!1548 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !1455)
!1549 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1455)
!1550 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1455)
!1551 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1455)
!1552 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1455)
!1553 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1455)
!1554 = !DILocation(line: 392, column: 14, scope: !1449)
!1555 = !DILocation(line: 392, column: 25, scope: !1449)
!1556 = !DILocation(line: 392, column: 43, scope: !1449)
!1557 = !DILocation(line: 392, column: 50, scope: !1449)
!1558 = !DILocation(line: 392, column: 50, scope: !1449, atomGroup: 12, atomRank: 2)
!1559 = !DILocation(line: 392, column: 50, scope: !1449, atomGroup: 12, atomRank: 1)
!1560 = !DILocation(line: 393, column: 18, scope: !1561)
!1561 = distinct !DILexicalBlock(scope: !1449, file: !111, line: 393, column: 17)
!1562 = !DILocation(line: 393, column: 29, scope: !1561)
!1563 = !DILocation(line: 393, column: 47, scope: !1561)
!1564 = !DILocation(line: 393, column: 55, scope: !1561, atomGroup: 13, atomRank: 2)
!1565 = !DILocation(line: 393, column: 55, scope: !1561, atomGroup: 13, atomRank: 1)
!1566 = !DILocation(line: 394, column: 55, scope: !1567, atomGroup: 14, atomRank: 1)
!1567 = distinct !DILexicalBlock(scope: !1561, file: !111, line: 393, column: 61)
!1568 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1448)
!1569 = !DILocation(line: 395, column: 13, scope: !1567)
!1570 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1448)
!1571 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1448)
!1572 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !1448)
!1573 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !1448)
!1574 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !1448)
!1575 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !1448)
!1576 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1448)
!1577 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1448)
!1578 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1448)
!1579 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1448)
!1580 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1448)
!1581 = !DILocation(line: 397, column: 37, scope: !1449)
!1582 = !DILocation(line: 397, column: 48, scope: !1449)
!1583 = !DILocation(line: 397, column: 66, scope: !1449)
!1584 = !DILocation(line: 397, column: 74, scope: !1449, atomGroup: 15, atomRank: 2)
!1585 = !DILocation(line: 397, column: 24, scope: !1449)
!1586 = !DILocation(line: 397, column: 34, scope: !1449, atomGroup: 15, atomRank: 1)
!1587 = !DILocation(line: 398, column: 36, scope: !1449)
!1588 = !DILocation(line: 398, column: 47, scope: !1449)
!1589 = !DILocation(line: 398, column: 77, scope: !1449)
!1590 = !DILocation(line: 398, column: 13, scope: !1449)
!1591 = !DILocation(line: 399, column: 13, scope: !1449)
!1592 = !DILocation(line: 400, column: 9, scope: !1449)
!1593 = !DILocation(line: 400, column: 28, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1450, file: !111, line: 400, column: 20)
!1595 = !DILocation(line: 400, column: 40, scope: !1594)
!1596 = !DILocation(line: 400, column: 40, scope: !1594, atomGroup: 16, atomRank: 2)
!1597 = !DILocation(line: 400, column: 40, scope: !1594, atomGroup: 16, atomRank: 1)
!1598 = !DILocation(line: 401, column: 41, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1594, file: !111, line: 400, column: 49)
!1600 = !DILocation(line: 401, column: 29, scope: !1599)
!1601 = !DILocation(line: 401, column: 13, scope: !1599)
!1602 = !DILocation(line: 402, column: 13, scope: !1599)
!1603 = !DILocation(line: 403, column: 13, scope: !1599)
!1604 = !DILocation(line: 404, column: 18, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1599, file: !111, line: 404, column: 17)
!1606 = !DILocation(line: 404, column: 29, scope: !1605)
!1607 = !DILocation(line: 404, column: 47, scope: !1605)
!1608 = !DILocation(line: 404, column: 55, scope: !1605, atomGroup: 17, atomRank: 2)
!1609 = !DILocation(line: 404, column: 55, scope: !1605, atomGroup: 17, atomRank: 1)
!1610 = !DILocation(line: 405, column: 28, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1605, file: !111, line: 404, column: 61)
!1612 = !DILocation(line: 405, column: 38, scope: !1611, atomGroup: 18, atomRank: 1)
!1613 = !DILocation(line: 406, column: 40, scope: !1611)
!1614 = !DILocation(line: 406, column: 51, scope: !1611)
!1615 = !DILocation(line: 406, column: 81, scope: !1611)
!1616 = !DILocation(line: 406, column: 17, scope: !1611)
!1617 = !DILocation(line: 408, column: 13, scope: !1599)
!1618 = !DILocation(line: 407, column: 13, scope: !1611)
!1619 = !DILocation(line: 408, column: 24, scope: !1599)
!1620 = !DILocation(line: 408, column: 30, scope: !1599, atomGroup: 19, atomRank: 1)
!1621 = !DILocation(line: 409, column: 13, scope: !1599)
!1622 = !DILocation(line: 410, column: 9, scope: !1599)
!1623 = !DILocation(line: 410, column: 40, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1594, file: !111, line: 410, column: 20)
!1625 = !DILocation(line: 410, column: 40, scope: !1624, atomGroup: 20, atomRank: 2)
!1626 = !DILocation(line: 410, column: 40, scope: !1624, atomGroup: 20, atomRank: 1)
!1627 = !DILocation(line: 411, column: 13, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1624, file: !111, line: 410, column: 49)
!1629 = !DILocation(line: 412, column: 21, scope: !1628, atomGroup: 21, atomRank: 1)
!1630 = !DILocation(line: 413, column: 30, scope: !1628)
!1631 = !DILocation(line: 413, column: 41, scope: !1628)
!1632 = !DILocation(line: 413, column: 29, scope: !1628)
!1633 = !DILocation(line: 413, column: 13, scope: !1628)
!1634 = !DILocation(line: 414, column: 13, scope: !1628)
!1635 = !DILocation(line: 415, column: 9, scope: !1628)
!1636 = !DILocation(line: 418, column: 21, scope: !1431)
!1637 = !DILocation(line: 418, column: 32, scope: !1431)
!1638 = !DILocation(line: 418, column: 32, scope: !1431, atomGroup: 23, atomRank: 2)
!1639 = !DILocation(line: 418, column: 32, scope: !1431, atomGroup: 23, atomRank: 1)
!1640 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1444)
!1641 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1444)
!1642 = !DILocation(line: 340, column: 47, scope: !1322, inlinedAt: !1444)
!1643 = !DILocation(line: 340, column: 71, scope: !1322, inlinedAt: !1444)
!1644 = !DILocation(line: 340, column: 9, scope: !1322, inlinedAt: !1444)
!1645 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1444)
!1646 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1444)
!1647 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1444)
!1648 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1444)
!1649 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1444)
!1650 = !DILocation(line: 420, column: 14, scope: !1440)
!1651 = !DILocation(line: 420, column: 25, scope: !1440)
!1652 = !DILocation(line: 420, column: 43, scope: !1440)
!1653 = !DILocation(line: 420, column: 50, scope: !1440)
!1654 = !DILocation(line: 420, column: 50, scope: !1440, atomGroup: 24, atomRank: 2)
!1655 = !DILocation(line: 420, column: 50, scope: !1440, atomGroup: 24, atomRank: 1)
!1656 = !DILocation(line: 421, column: 18, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1440, file: !111, line: 421, column: 17)
!1658 = !DILocation(line: 421, column: 29, scope: !1657)
!1659 = !DILocation(line: 421, column: 47, scope: !1657)
!1660 = !DILocation(line: 421, column: 55, scope: !1657, atomGroup: 25, atomRank: 2)
!1661 = !DILocation(line: 421, column: 55, scope: !1657, atomGroup: 25, atomRank: 1)
!1662 = !DILocation(line: 422, column: 55, scope: !1663, atomGroup: 26, atomRank: 1)
!1663 = distinct !DILexicalBlock(scope: !1657, file: !111, line: 421, column: 60)
!1664 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1439)
!1665 = !DILocation(line: 423, column: 13, scope: !1663)
!1666 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1439)
!1667 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1439)
!1668 = !DILocation(line: 340, column: 47, scope: !1322, inlinedAt: !1439)
!1669 = !DILocation(line: 340, column: 71, scope: !1322, inlinedAt: !1439)
!1670 = !DILocation(line: 340, column: 9, scope: !1322, inlinedAt: !1439)
!1671 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1439)
!1672 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1439)
!1673 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1439)
!1674 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1439)
!1675 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1439)
!1676 = !DILocation(line: 425, column: 13, scope: !1440)
!1677 = !DILocation(line: 426, column: 9, scope: !1440)
!1678 = !DILocation(line: 426, column: 39, scope: !1430)
!1679 = !DILocation(line: 426, column: 39, scope: !1430, atomGroup: 27, atomRank: 2)
!1680 = !DILocation(line: 426, column: 39, scope: !1430, atomGroup: 27, atomRank: 1)
!1681 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1435)
!1682 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1435)
!1683 = !DILocation(line: 340, column: 47, scope: !1322, inlinedAt: !1435)
!1684 = !DILocation(line: 340, column: 71, scope: !1322, inlinedAt: !1435)
!1685 = !DILocation(line: 340, column: 9, scope: !1322, inlinedAt: !1435)
!1686 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1435)
!1687 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1435)
!1688 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1435)
!1689 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1435)
!1690 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1435)
!1691 = !DILocation(line: 428, column: 14, scope: !1429)
!1692 = !DILocation(line: 428, column: 25, scope: !1429)
!1693 = !DILocation(line: 428, column: 43, scope: !1429)
!1694 = !DILocation(line: 428, column: 50, scope: !1429)
!1695 = !DILocation(line: 428, column: 50, scope: !1429, atomGroup: 28, atomRank: 2)
!1696 = !DILocation(line: 428, column: 50, scope: !1429, atomGroup: 28, atomRank: 1)
!1697 = !DILocation(line: 429, column: 18, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1429, file: !111, line: 429, column: 17)
!1699 = !DILocation(line: 429, column: 29, scope: !1698)
!1700 = !DILocation(line: 429, column: 47, scope: !1698)
!1701 = !DILocation(line: 429, column: 55, scope: !1698, atomGroup: 29, atomRank: 2)
!1702 = !DILocation(line: 429, column: 55, scope: !1698, atomGroup: 29, atomRank: 1)
!1703 = !DILocation(line: 430, column: 55, scope: !1704, atomGroup: 30, atomRank: 1)
!1704 = distinct !DILexicalBlock(scope: !1698, file: !111, line: 429, column: 61)
!1705 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1428)
!1706 = !DILocation(line: 431, column: 13, scope: !1704)
!1707 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1428)
!1708 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1428)
!1709 = !DILocation(line: 340, column: 47, scope: !1322, inlinedAt: !1428)
!1710 = !DILocation(line: 340, column: 71, scope: !1322, inlinedAt: !1428)
!1711 = !DILocation(line: 340, column: 9, scope: !1322, inlinedAt: !1428)
!1712 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1428)
!1713 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1428)
!1714 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1428)
!1715 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1428)
!1716 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1428)
!1717 = !DILocation(line: 433, column: 13, scope: !1429)
!1718 = !DILocation(line: 434, column: 9, scope: !1429)
!1719 = !DILocation(line: 434, column: 28, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1430, file: !111, line: 434, column: 20)
!1721 = !DILocation(line: 434, column: 40, scope: !1720)
!1722 = !DILocation(line: 434, column: 40, scope: !1720, atomGroup: 31, atomRank: 2)
!1723 = !DILocation(line: 434, column: 40, scope: !1720, atomGroup: 31, atomRank: 1)
!1724 = !DILocation(line: 435, column: 32, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1720, file: !111, line: 434, column: 49)
!1726 = !DILocation(line: 435, column: 21, scope: !1725, atomGroup: 32, atomRank: 2)
!1727 = !DILocation(line: 435, column: 13, scope: !1725, atomGroup: 32, atomRank: 1)
!1728 = !DILocation(line: 438, column: 21, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1730, file: !111, line: 438, column: 21)
!1730 = distinct !DILexicalBlock(scope: !1725, file: !111, line: 435, column: 43)
!1731 = !DILocation(line: 438, column: 32, scope: !1729)
!1732 = !DILocation(line: 438, column: 53, scope: !1729)
!1733 = !DILocation(line: 438, column: 50, scope: !1729)
!1734 = !DILocation(line: 438, column: 39, scope: !1729)
!1735 = !DILocation(line: 438, column: 39, scope: !1729, atomGroup: 33, atomRank: 2)
!1736 = !DILocation(line: 438, column: 39, scope: !1729, atomGroup: 33, atomRank: 1)
!1737 = !DILocation(line: 439, column: 49, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1729, file: !111, line: 438, column: 76)
!1739 = !DILocation(line: 439, column: 37, scope: !1738)
!1740 = !DILocation(line: 439, column: 21, scope: !1738)
!1741 = !DILocation(line: 440, column: 21, scope: !1738)
!1742 = !DILocation(line: 441, column: 21, scope: !1738)
!1743 = !DILocation(line: 442, column: 38, scope: !1738)
!1744 = !DILocation(line: 442, column: 59, scope: !1738)
!1745 = !DILocation(line: 442, column: 64, scope: !1738, atomGroup: 34, atomRank: 2)
!1746 = !DILocation(line: 442, column: 32, scope: !1738)
!1747 = !DILocation(line: 442, column: 36, scope: !1738, atomGroup: 34, atomRank: 1)
!1748 = !DILocation(line: 443, column: 21, scope: !1738)
!1749 = !DILocation(line: 443, column: 32, scope: !1738)
!1750 = !DILocation(line: 443, column: 38, scope: !1738, atomGroup: 35, atomRank: 1)
!1751 = !DILocation(line: 444, column: 21, scope: !1738)
!1752 = !DILocation(line: 445, column: 17, scope: !1738)
!1753 = !DILocation(line: 446, column: 32, scope: !1754)
!1754 = distinct !DILexicalBlock(scope: !1729, file: !111, line: 445, column: 24)
!1755 = !DILocation(line: 446, column: 42, scope: !1754, atomGroup: 36, atomRank: 1)
!1756 = !DILocation(line: 447, column: 44, scope: !1754)
!1757 = !DILocation(line: 447, column: 55, scope: !1754)
!1758 = !DILocation(line: 447, column: 85, scope: !1754)
!1759 = !DILocation(line: 447, column: 21, scope: !1754)
!1760 = !DILocation(line: 448, column: 21, scope: !1754)
!1761 = !DILocation(line: 452, column: 45, scope: !1730)
!1762 = !DILocation(line: 452, column: 33, scope: !1730)
!1763 = !DILocation(line: 452, column: 17, scope: !1730)
!1764 = !DILocation(line: 453, column: 17, scope: !1730)
!1765 = !DILocation(line: 454, column: 17, scope: !1730)
!1766 = !DILocation(line: 455, column: 34, scope: !1730)
!1767 = !DILocation(line: 455, column: 55, scope: !1730)
!1768 = !DILocation(line: 455, column: 60, scope: !1730, atomGroup: 38, atomRank: 2)
!1769 = !DILocation(line: 455, column: 28, scope: !1730)
!1770 = !DILocation(line: 455, column: 32, scope: !1730, atomGroup: 38, atomRank: 1)
!1771 = !DILocation(line: 456, column: 17, scope: !1730)
!1772 = !DILocation(line: 456, column: 28, scope: !1730)
!1773 = !DILocation(line: 456, column: 34, scope: !1730, atomGroup: 39, atomRank: 1)
!1774 = !DILocation(line: 457, column: 17, scope: !1730)
!1775 = !DILocation(line: 458, column: 17, scope: !1730, atomGroup: 40, atomRank: 1)
!1776 = !DILocation(line: 460, column: 40, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1720, file: !111, line: 460, column: 20)
!1778 = !DILocation(line: 460, column: 40, scope: !1777, atomGroup: 41, atomRank: 2)
!1779 = !DILocation(line: 460, column: 40, scope: !1777, atomGroup: 41, atomRank: 1)
!1780 = !DILocation(line: 461, column: 41, scope: !1781)
!1781 = distinct !DILexicalBlock(scope: !1777, file: !111, line: 460, column: 49)
!1782 = !DILocation(line: 461, column: 29, scope: !1781)
!1783 = !DILocation(line: 461, column: 13, scope: !1781)
!1784 = !DILocation(line: 462, column: 13, scope: !1781)
!1785 = !DILocation(line: 463, column: 13, scope: !1781)
!1786 = !DILocation(line: 464, column: 13, scope: !1781)
!1787 = !DILocation(line: 464, column: 24, scope: !1781)
!1788 = !DILocation(line: 464, column: 30, scope: !1781, atomGroup: 42, atomRank: 1)
!1789 = !DILocation(line: 465, column: 13, scope: !1781)
!1790 = !DILocation(line: 466, column: 9, scope: !1781)
!1791 = !DILocation(line: 469, column: 21, scope: !1419)
!1792 = !DILocation(line: 469, column: 33, scope: !1419)
!1793 = !DILocation(line: 469, column: 33, scope: !1419, atomGroup: 44, atomRank: 2)
!1794 = !DILocation(line: 469, column: 33, scope: !1419, atomGroup: 44, atomRank: 1)
!1795 = !DILocation(line: 470, column: 41, scope: !1424)
!1796 = !DILocation(line: 470, column: 29, scope: !1424)
!1797 = !DILocation(line: 470, column: 13, scope: !1424)
!1798 = !DILocation(line: 471, column: 13, scope: !1424)
!1799 = !DILocation(line: 471, column: 24, scope: !1424)
!1800 = !DILocation(line: 471, column: 34, scope: !1424, atomGroup: 45, atomRank: 1)
!1801 = !DILocation(line: 472, column: 17, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1424, file: !111, line: 472, column: 17)
!1803 = !DILocation(line: 472, column: 28, scope: !1802)
!1804 = !DILocation(line: 472, column: 38, scope: !1802, atomGroup: 46, atomRank: 2)
!1805 = !DILocation(line: 472, column: 38, scope: !1802, atomGroup: 46, atomRank: 1)
!1806 = !DILocation(line: 474, column: 28, scope: !1807)
!1807 = distinct !DILexicalBlock(scope: !1802, file: !111, line: 472, column: 44)
!1808 = !DILocation(line: 474, column: 37, scope: !1807)
!1809 = !DILocation(line: 474, column: 37, scope: !1807, atomGroup: 47, atomRank: 2)
!1810 = !DILocation(line: 474, column: 37, scope: !1807, atomGroup: 47, atomRank: 1)
!1811 = !DILocation(line: 475, column: 40, scope: !1807)
!1812 = !DILocation(line: 475, column: 51, scope: !1807)
!1813 = !DILocation(line: 475, column: 51, scope: !1807, atomGroup: 48, atomRank: 2)
!1814 = !DILocation(line: 475, column: 17, scope: !1807)
!1815 = !DILocation(line: 475, column: 38, scope: !1807, atomGroup: 48, atomRank: 1)
!1816 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1423)
!1817 = !DILocation(line: 476, column: 13, scope: !1807)
!1818 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1423)
!1819 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1423)
!1820 = !DILocation(line: 346, column: 49, scope: !1322, inlinedAt: !1423)
!1821 = !DILocation(line: 346, column: 73, scope: !1322, inlinedAt: !1423)
!1822 = !DILocation(line: 346, column: 9, scope: !1322, inlinedAt: !1423)
!1823 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1423)
!1824 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1423)
!1825 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1423)
!1826 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1423)
!1827 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1423)
!1828 = !DILocation(line: 478, column: 36, scope: !1424)
!1829 = !DILocation(line: 478, column: 47, scope: !1424)
!1830 = !DILocation(line: 478, column: 77, scope: !1424)
!1831 = !DILocation(line: 478, column: 13, scope: !1424)
!1832 = !DILocation(line: 479, column: 13, scope: !1424)
!1833 = !DILocation(line: 479, column: 24, scope: !1424)
!1834 = !DILocation(line: 479, column: 30, scope: !1424, atomGroup: 49, atomRank: 1)
!1835 = !DILocation(line: 480, column: 13, scope: !1424)
!1836 = !DILocation(line: 481, column: 9, scope: !1424)
!1837 = !DILocation(line: 481, column: 40, scope: !1418)
!1838 = !DILocation(line: 481, column: 40, scope: !1418, atomGroup: 50, atomRank: 2)
!1839 = !DILocation(line: 481, column: 40, scope: !1418, atomGroup: 50, atomRank: 1)
!1840 = !DILocation(line: 482, column: 41, scope: !1417)
!1841 = !DILocation(line: 482, column: 29, scope: !1417)
!1842 = !DILocation(line: 482, column: 13, scope: !1417)
!1843 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1416)
!1844 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1416)
!1845 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1416)
!1846 = !DILocation(line: 343, column: 9, scope: !1322, inlinedAt: !1416)
!1847 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1416)
!1848 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1416)
!1849 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1416)
!1850 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1416)
!1851 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1416)
!1852 = !DILocation(line: 484, column: 13, scope: !1417)
!1853 = !DILocation(line: 484, column: 24, scope: !1417)
!1854 = !DILocation(line: 484, column: 30, scope: !1417, atomGroup: 51, atomRank: 1)
!1855 = !DILocation(line: 485, column: 13, scope: !1417)
!1856 = !DILocation(line: 486, column: 9, scope: !1417)
!1857 = !DILocation(line: 489, column: 22, scope: !1402)
!1858 = !DILocation(line: 489, column: 33, scope: !1402)
!1859 = !DILocation(line: 489, column: 33, scope: !1402, atomGroup: 53, atomRank: 2)
!1860 = !DILocation(line: 489, column: 38, scope: !1402, atomGroup: 53, atomRank: 1)
!1861 = !DILocation(line: 489, column: 52, scope: !1402)
!1862 = !DILocation(line: 489, column: 41, scope: !1402)
!1863 = !DILocation(line: 489, column: 62, scope: !1402, atomGroup: 54, atomRank: 2)
!1864 = !DILocation(line: 489, column: 38, scope: !1402, atomGroup: 54, atomRank: 1)
!1865 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1412)
!1866 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1412)
!1867 = !DILocation(line: 346, column: 49, scope: !1322, inlinedAt: !1412)
!1868 = !DILocation(line: 346, column: 73, scope: !1322, inlinedAt: !1412)
!1869 = !DILocation(line: 346, column: 9, scope: !1322, inlinedAt: !1412)
!1870 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1412)
!1871 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1412)
!1872 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1412)
!1873 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1412)
!1874 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1412)
!1875 = !DILocation(line: 491, column: 14, scope: !1408)
!1876 = !DILocation(line: 491, column: 25, scope: !1408)
!1877 = !DILocation(line: 491, column: 43, scope: !1408)
!1878 = !DILocation(line: 491, column: 50, scope: !1408)
!1879 = !DILocation(line: 491, column: 50, scope: !1408, atomGroup: 55, atomRank: 2)
!1880 = !DILocation(line: 491, column: 50, scope: !1408, atomGroup: 55, atomRank: 1)
!1881 = !DILocation(line: 492, column: 18, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1408, file: !111, line: 492, column: 17)
!1883 = !DILocation(line: 492, column: 29, scope: !1882)
!1884 = !DILocation(line: 492, column: 47, scope: !1882)
!1885 = !DILocation(line: 492, column: 55, scope: !1882, atomGroup: 56, atomRank: 2)
!1886 = !DILocation(line: 492, column: 55, scope: !1882, atomGroup: 56, atomRank: 1)
!1887 = !DILocation(line: 493, column: 55, scope: !1888, atomGroup: 57, atomRank: 1)
!1888 = distinct !DILexicalBlock(scope: !1882, file: !111, line: 492, column: 60)
!1889 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1407)
!1890 = !DILocation(line: 494, column: 13, scope: !1888)
!1891 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1407)
!1892 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1407)
!1893 = !DILocation(line: 346, column: 49, scope: !1322, inlinedAt: !1407)
!1894 = !DILocation(line: 346, column: 73, scope: !1322, inlinedAt: !1407)
!1895 = !DILocation(line: 346, column: 9, scope: !1322, inlinedAt: !1407)
!1896 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1407)
!1897 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1407)
!1898 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1407)
!1899 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1407)
!1900 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1407)
!1901 = !DILocation(line: 496, column: 13, scope: !1408)
!1902 = !DILocation(line: 497, column: 9, scope: !1408)
!1903 = !DILocation(line: 497, column: 40, scope: !1401)
!1904 = !DILocation(line: 497, column: 40, scope: !1401, atomGroup: 58, atomRank: 2)
!1905 = !DILocation(line: 497, column: 45, scope: !1401, atomGroup: 58, atomRank: 1)
!1906 = !DILocation(line: 497, column: 59, scope: !1401)
!1907 = !DILocation(line: 497, column: 48, scope: !1401)
!1908 = !DILocation(line: 497, column: 69, scope: !1401, atomGroup: 59, atomRank: 2)
!1909 = !DILocation(line: 497, column: 45, scope: !1401, atomGroup: 59, atomRank: 1)
!1910 = !DILocation(line: 498, column: 13, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1401, file: !111, line: 497, column: 75)
!1912 = !DILocation(line: 499, column: 14, scope: !1911)
!1913 = !DILocation(line: 499, column: 25, scope: !1911)
!1914 = !DILocation(line: 499, column: 43, scope: !1911)
!1915 = !DILocation(line: 499, column: 50, scope: !1911)
!1916 = !DILocation(line: 499, column: 50, scope: !1911, atomGroup: 60, atomRank: 2)
!1917 = !DILocation(line: 499, column: 50, scope: !1911, atomGroup: 60, atomRank: 1)
!1918 = !DILocation(line: 500, column: 18, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1911, file: !111, line: 500, column: 17)
!1920 = !DILocation(line: 500, column: 29, scope: !1919)
!1921 = !DILocation(line: 500, column: 47, scope: !1919)
!1922 = !DILocation(line: 500, column: 55, scope: !1919, atomGroup: 61, atomRank: 2)
!1923 = !DILocation(line: 500, column: 55, scope: !1919, atomGroup: 61, atomRank: 1)
!1924 = !DILocation(line: 501, column: 55, scope: !1925, atomGroup: 62, atomRank: 1)
!1925 = distinct !DILexicalBlock(scope: !1919, file: !111, line: 500, column: 61)
!1926 = !DILocation(line: 502, column: 13, scope: !1925)
!1927 = !DILocation(line: 503, column: 13, scope: !1911)
!1928 = !DILocation(line: 504, column: 13, scope: !1911)
!1929 = !DILocation(line: 505, column: 9, scope: !1911)
!1930 = !DILocation(line: 505, column: 28, scope: !1400)
!1931 = !DILocation(line: 505, column: 40, scope: !1400)
!1932 = !DILocation(line: 505, column: 40, scope: !1400, atomGroup: 63, atomRank: 2)
!1933 = !DILocation(line: 505, column: 40, scope: !1400, atomGroup: 63, atomRank: 1)
!1934 = !DILocation(line: 506, column: 41, scope: !1399)
!1935 = !DILocation(line: 506, column: 29, scope: !1399)
!1936 = !DILocation(line: 506, column: 13, scope: !1399)
!1937 = !DILocation(line: 507, column: 13, scope: !1399)
!1938 = !DILocation(line: 507, column: 24, scope: !1399)
!1939 = !DILocation(line: 507, column: 34, scope: !1399, atomGroup: 64, atomRank: 1)
!1940 = !DILocation(line: 508, column: 17, scope: !1941)
!1941 = distinct !DILexicalBlock(scope: !1399, file: !111, line: 508, column: 17)
!1942 = !DILocation(line: 508, column: 28, scope: !1941)
!1943 = !DILocation(line: 508, column: 38, scope: !1941, atomGroup: 65, atomRank: 2)
!1944 = !DILocation(line: 508, column: 38, scope: !1941, atomGroup: 65, atomRank: 1)
!1945 = !DILocation(line: 510, column: 28, scope: !1946)
!1946 = distinct !DILexicalBlock(scope: !1941, file: !111, line: 508, column: 44)
!1947 = !DILocation(line: 510, column: 37, scope: !1946)
!1948 = !DILocation(line: 510, column: 37, scope: !1946, atomGroup: 66, atomRank: 2)
!1949 = !DILocation(line: 510, column: 37, scope: !1946, atomGroup: 66, atomRank: 1)
!1950 = !DILocation(line: 511, column: 17, scope: !1946)
!1951 = !DILocation(line: 511, column: 38, scope: !1946, atomGroup: 67, atomRank: 1)
!1952 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !1398)
!1953 = !DILocation(line: 512, column: 13, scope: !1946)
!1954 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !1398)
!1955 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !1398)
!1956 = !DILocation(line: 346, column: 49, scope: !1322, inlinedAt: !1398)
!1957 = !DILocation(line: 346, column: 73, scope: !1322, inlinedAt: !1398)
!1958 = !DILocation(line: 346, column: 9, scope: !1322, inlinedAt: !1398)
!1959 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !1398)
!1960 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !1398)
!1961 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !1398)
!1962 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !1398)
!1963 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !1398)
!1964 = !DILocation(line: 514, column: 36, scope: !1399)
!1965 = !DILocation(line: 514, column: 47, scope: !1399)
!1966 = !DILocation(line: 514, column: 77, scope: !1399)
!1967 = !DILocation(line: 514, column: 13, scope: !1399)
!1968 = !DILocation(line: 515, column: 13, scope: !1399)
!1969 = !DILocation(line: 515, column: 24, scope: !1399)
!1970 = !DILocation(line: 515, column: 30, scope: !1399, atomGroup: 68, atomRank: 1)
!1971 = !DILocation(line: 516, column: 13, scope: !1399)
!1972 = !DILocation(line: 517, column: 9, scope: !1399)
!1973 = !DILocation(line: 517, column: 40, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1400, file: !111, line: 517, column: 20)
!1975 = !DILocation(line: 517, column: 40, scope: !1974, atomGroup: 69, atomRank: 2)
!1976 = !DILocation(line: 517, column: 40, scope: !1974, atomGroup: 69, atomRank: 1)
!1977 = !DILocation(line: 518, column: 41, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1974, file: !111, line: 517, column: 49)
!1979 = !DILocation(line: 518, column: 29, scope: !1978)
!1980 = !DILocation(line: 518, column: 13, scope: !1978)
!1981 = !DILocation(line: 519, column: 13, scope: !1978)
!1982 = !DILocation(line: 520, column: 30, scope: !1978)
!1983 = !DILocation(line: 520, column: 51, scope: !1978)
!1984 = !DILocation(line: 520, column: 56, scope: !1978, atomGroup: 70, atomRank: 2)
!1985 = !DILocation(line: 520, column: 24, scope: !1978)
!1986 = !DILocation(line: 520, column: 28, scope: !1978, atomGroup: 70, atomRank: 1)
!1987 = !DILocation(line: 521, column: 13, scope: !1978)
!1988 = !DILocation(line: 521, column: 24, scope: !1978)
!1989 = !DILocation(line: 521, column: 30, scope: !1978, atomGroup: 71, atomRank: 1)
!1990 = !DILocation(line: 522, column: 13, scope: !1978)
!1991 = !DILocation(line: 523, column: 9, scope: !1978)
!1992 = !DILocation(line: 526, column: 22, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1403, file: !111, line: 526, column: 13)
!1994 = !DILocation(line: 526, column: 33, scope: !1993)
!1995 = !DILocation(line: 526, column: 33, scope: !1993, atomGroup: 73, atomRank: 2)
!1996 = !DILocation(line: 526, column: 38, scope: !1993, atomGroup: 73, atomRank: 1)
!1997 = !DILocation(line: 526, column: 52, scope: !1993)
!1998 = !DILocation(line: 526, column: 41, scope: !1993)
!1999 = !DILocation(line: 526, column: 62, scope: !1993, atomGroup: 74, atomRank: 2)
!2000 = !DILocation(line: 526, column: 38, scope: !1993, atomGroup: 74, atomRank: 1)
!2001 = !DILocation(line: 527, column: 14, scope: !2002)
!2002 = distinct !DILexicalBlock(scope: !1993, file: !111, line: 526, column: 68)
!2003 = !DILocation(line: 527, column: 50, scope: !2002)
!2004 = !DILocation(line: 527, column: 50, scope: !2002, atomGroup: 75, atomRank: 2)
!2005 = !DILocation(line: 527, column: 50, scope: !2002, atomGroup: 75, atomRank: 1)
!2006 = !DILocation(line: 528, column: 18, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !2002, file: !111, line: 528, column: 17)
!2008 = !DILocation(line: 528, column: 29, scope: !2007)
!2009 = !DILocation(line: 528, column: 47, scope: !2007)
!2010 = !DILocation(line: 528, column: 55, scope: !2007, atomGroup: 76, atomRank: 2)
!2011 = !DILocation(line: 528, column: 55, scope: !2007, atomGroup: 76, atomRank: 1)
!2012 = !DILocation(line: 529, column: 55, scope: !2013, atomGroup: 77, atomRank: 1)
!2013 = distinct !DILexicalBlock(scope: !2007, file: !111, line: 528, column: 60)
!2014 = !DILocation(line: 530, column: 13, scope: !2013)
!2015 = !DILocation(line: 531, column: 13, scope: !2002)
!2016 = !DILocation(line: 532, column: 9, scope: !2002)
!2017 = !DILocation(line: 532, column: 40, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1993, file: !111, line: 532, column: 20)
!2019 = !DILocation(line: 532, column: 40, scope: !2018, atomGroup: 78, atomRank: 2)
!2020 = !DILocation(line: 532, column: 45, scope: !2018, atomGroup: 78, atomRank: 1)
!2021 = !DILocation(line: 532, column: 59, scope: !2018)
!2022 = !DILocation(line: 532, column: 48, scope: !2018)
!2023 = !DILocation(line: 532, column: 69, scope: !2018, atomGroup: 79, atomRank: 2)
!2024 = !DILocation(line: 532, column: 45, scope: !2018, atomGroup: 79, atomRank: 1)
!2025 = !DILocation(line: 533, column: 14, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2018, file: !111, line: 532, column: 75)
!2027 = !DILocation(line: 533, column: 50, scope: !2026)
!2028 = !DILocation(line: 533, column: 50, scope: !2026, atomGroup: 80, atomRank: 2)
!2029 = !DILocation(line: 533, column: 50, scope: !2026, atomGroup: 80, atomRank: 1)
!2030 = !DILocation(line: 534, column: 18, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2026, file: !111, line: 534, column: 17)
!2032 = !DILocation(line: 534, column: 29, scope: !2031)
!2033 = !DILocation(line: 534, column: 47, scope: !2031)
!2034 = !DILocation(line: 534, column: 55, scope: !2031, atomGroup: 81, atomRank: 2)
!2035 = !DILocation(line: 534, column: 55, scope: !2031, atomGroup: 81, atomRank: 1)
!2036 = !DILocation(line: 535, column: 55, scope: !2037, atomGroup: 82, atomRank: 1)
!2037 = distinct !DILexicalBlock(scope: !2031, file: !111, line: 534, column: 61)
!2038 = !DILocation(line: 536, column: 13, scope: !2037)
!2039 = !DILocation(line: 537, column: 13, scope: !2026)
!2040 = !DILocation(line: 538, column: 9, scope: !2026)
!2041 = !DILocation(line: 538, column: 28, scope: !2042)
!2042 = distinct !DILexicalBlock(scope: !2018, file: !111, line: 538, column: 20)
!2043 = !DILocation(line: 538, column: 40, scope: !2042)
!2044 = !DILocation(line: 538, column: 40, scope: !2042, atomGroup: 83, atomRank: 2)
!2045 = !DILocation(line: 538, column: 40, scope: !2042, atomGroup: 83, atomRank: 1)
!2046 = !DILocation(line: 539, column: 24, scope: !2047)
!2047 = distinct !DILexicalBlock(scope: !2042, file: !111, line: 538, column: 49)
!2048 = !DILocation(line: 539, column: 28, scope: !2047, atomGroup: 84, atomRank: 1)
!2049 = !DILocation(line: 540, column: 13, scope: !2047)
!2050 = !DILocation(line: 541, column: 9, scope: !2047)
!2051 = !DILocation(line: 541, column: 40, scope: !2052)
!2052 = distinct !DILexicalBlock(scope: !2042, file: !111, line: 541, column: 20)
!2053 = !DILocation(line: 541, column: 40, scope: !2052, atomGroup: 85, atomRank: 2)
!2054 = !DILocation(line: 541, column: 40, scope: !2052, atomGroup: 85, atomRank: 1)
!2055 = !DILocation(line: 542, column: 41, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2052, file: !111, line: 541, column: 49)
!2057 = !DILocation(line: 542, column: 29, scope: !2056)
!2058 = !DILocation(line: 542, column: 13, scope: !2056)
!2059 = !DILocation(line: 543, column: 13, scope: !2056)
!2060 = !DILocation(line: 543, column: 24, scope: !2056)
!2061 = !DILocation(line: 543, column: 34, scope: !2056, atomGroup: 86, atomRank: 1)
!2062 = !DILocation(line: 544, column: 17, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2056, file: !111, line: 544, column: 17)
!2064 = !DILocation(line: 544, column: 28, scope: !2063)
!2065 = !DILocation(line: 544, column: 38, scope: !2063, atomGroup: 87, atomRank: 2)
!2066 = !DILocation(line: 544, column: 38, scope: !2063, atomGroup: 87, atomRank: 1)
!2067 = !DILocation(line: 545, column: 28, scope: !2068)
!2068 = distinct !DILexicalBlock(scope: !2063, file: !111, line: 544, column: 44)
!2069 = !DILocation(line: 545, column: 37, scope: !2068)
!2070 = !DILocation(line: 545, column: 37, scope: !2068, atomGroup: 88, atomRank: 2)
!2071 = !DILocation(line: 545, column: 37, scope: !2068, atomGroup: 88, atomRank: 1)
!2072 = !DILocation(line: 547, column: 36, scope: !2056)
!2073 = !DILocation(line: 546, column: 13, scope: !2068)
!2074 = !DILocation(line: 547, column: 47, scope: !2056)
!2075 = !DILocation(line: 547, column: 77, scope: !2056)
!2076 = !DILocation(line: 547, column: 13, scope: !2056)
!2077 = !DILocation(line: 548, column: 13, scope: !2056)
!2078 = !DILocation(line: 548, column: 24, scope: !2056)
!2079 = !DILocation(line: 548, column: 30, scope: !2056, atomGroup: 89, atomRank: 1)
!2080 = !DILocation(line: 549, column: 13, scope: !2056)
!2081 = !DILocation(line: 550, column: 9, scope: !2056)
!2082 = !DILocation(line: 553, column: 1, scope: !1391, atomGroup: 91, atomRank: 1)
!2083 = !DISubprogram(name: "Snd_PlaySe", scope: !14, file: !14, line: 130, type: !2084, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2084 = !DISubroutineType(types: !2085)
!2085 = !{!19, !6, !19}
!2086 = !DISubprogram(name: "Flash_GotoLabel", scope: !14, file: !14, line: 104, type: !2087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2087 = !DISubroutineType(types: !2088)
!2088 = !{null, !860, !1262, !19}
!2089 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 140, type: !2090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2090 = !DISubroutineType(types: !2091)
!2091 = !{null, !19, !19, !19, !19}
!2092 = distinct !DISubprogram(name: "TourMenu_UpdateSeq", scope: !111, file: !111, line: 558, type: !293, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2093 = distinct !DIAssignID()
!2094 = !DILocation(line: 0, scope: !1304, inlinedAt: !2095)
!2095 = distinct !DILocation(line: 787, column: 9, scope: !2096)
!2096 = distinct !DILexicalBlock(scope: !2092, file: !111, line: 562, column: 29)
!2097 = distinct !DIAssignID()
!2098 = distinct !DIAssignID()
!2099 = !DILocation(line: 0, scope: !1304, inlinedAt: !2100)
!2100 = distinct !DILocation(line: 672, column: 9, scope: !2096)
!2101 = distinct !DIAssignID()
!2102 = !DILocation(line: 559, column: 9, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2092, file: !111, line: 559, column: 9)
!2104 = !DILocation(line: 559, column: 20, scope: !2103)
!2105 = !DILocation(line: 559, column: 24, scope: !2103, atomGroup: 1, atomRank: 1)
!2106 = !DILocation(line: 565, column: 20, scope: !2096)
!2107 = !DILocation(line: 565, column: 30, scope: !2096, atomGroup: 4, atomRank: 1)
!2108 = !DILocation(line: 566, column: 9, scope: !2096)
!2109 = !DILocation(line: 566, column: 20, scope: !2096)
!2110 = !DILocation(line: 566, column: 23, scope: !2096)
!2111 = !DILocation(line: 566, column: 23, scope: !2096, atomGroup: 5, atomRank: 2)
!2112 = !DILocation(line: 566, column: 23, scope: !2096, atomGroup: 5, atomRank: 1)
!2113 = !DILocation(line: 567, column: 32, scope: !2096)
!2114 = !DILocation(line: 567, column: 43, scope: !2096)
!2115 = !DILocation(line: 567, column: 73, scope: !2096)
!2116 = !DILocation(line: 567, column: 9, scope: !2096)
!2117 = !DILocation(line: 568, column: 9, scope: !2096, atomGroup: 6, atomRank: 1)
!2118 = !DILocation(line: 570, column: 43, scope: !2096)
!2119 = !DILocation(line: 570, column: 53, scope: !2096, atomGroup: 7, atomRank: 2)
!2120 = !DILocation(line: 570, column: 30, scope: !2096, atomGroup: 7, atomRank: 1)
!2121 = !DILocation(line: 571, column: 9, scope: !2096)
!2122 = !DILocation(line: 571, column: 20, scope: !2096)
!2123 = !DILocation(line: 571, column: 23, scope: !2096)
!2124 = !DILocation(line: 571, column: 23, scope: !2096, atomGroup: 8, atomRank: 2)
!2125 = !DILocation(line: 571, column: 23, scope: !2096, atomGroup: 8, atomRank: 1)
!2126 = !DILocation(line: 572, column: 32, scope: !2096)
!2127 = !DILocation(line: 572, column: 43, scope: !2096)
!2128 = !DILocation(line: 572, column: 73, scope: !2096)
!2129 = !DILocation(line: 572, column: 9, scope: !2096)
!2130 = !DILocation(line: 573, column: 9, scope: !2096, atomGroup: 9, atomRank: 1)
!2131 = !DILocation(line: 575, column: 43, scope: !2096)
!2132 = !DILocation(line: 575, column: 53, scope: !2096, atomGroup: 10, atomRank: 2)
!2133 = !DILocation(line: 575, column: 30, scope: !2096, atomGroup: 10, atomRank: 1)
!2134 = !DILocation(line: 576, column: 9, scope: !2096)
!2135 = !DILocation(line: 576, column: 20, scope: !2096)
!2136 = !DILocation(line: 576, column: 23, scope: !2096)
!2137 = !DILocation(line: 576, column: 23, scope: !2096, atomGroup: 11, atomRank: 2)
!2138 = !DILocation(line: 576, column: 23, scope: !2096, atomGroup: 11, atomRank: 1)
!2139 = !DILocation(line: 577, column: 32, scope: !2096)
!2140 = !DILocation(line: 577, column: 43, scope: !2096)
!2141 = !DILocation(line: 577, column: 73, scope: !2096)
!2142 = !DILocation(line: 577, column: 9, scope: !2096)
!2143 = !DILocation(line: 578, column: 9, scope: !2096, atomGroup: 12, atomRank: 1)
!2144 = !DILocation(line: 580, column: 9, scope: !2096)
!2145 = !DILocation(line: 580, column: 20, scope: !2096)
!2146 = !DILocation(line: 580, column: 27, scope: !2096)
!2147 = !DILocation(line: 580, column: 27, scope: !2096, atomGroup: 13, atomRank: 2)
!2148 = !DILocation(line: 580, column: 27, scope: !2096, atomGroup: 13, atomRank: 1)
!2149 = !DILocation(line: 581, column: 13, scope: !2150)
!2150 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 581, column: 13)
!2151 = !DILocation(line: 581, column: 24, scope: !2150)
!2152 = !DILocation(line: 581, column: 30, scope: !2150)
!2153 = !DILocation(line: 581, column: 30, scope: !2150, atomGroup: 14, atomRank: 2)
!2154 = !DILocation(line: 0, scope: !2150)
!2155 = !DILocation(line: 581, column: 30, scope: !2150, atomGroup: 14, atomRank: 1)
!2156 = !DILocation(line: 582, column: 34, scope: !2157, atomGroup: 15, atomRank: 1)
!2157 = distinct !DILexicalBlock(scope: !2150, file: !111, line: 581, column: 38)
!2158 = !DILocation(line: 583, column: 13, scope: !2157)
!2159 = !DILocation(line: 584, column: 13, scope: !2157)
!2160 = !DILocation(line: 584, column: 24, scope: !2157)
!2161 = !DILocation(line: 584, column: 28, scope: !2157, atomGroup: 16, atomRank: 1)
!2162 = !DILocation(line: 585, column: 9, scope: !2157)
!2163 = !DILocation(line: 586, column: 34, scope: !2164, atomGroup: 17, atomRank: 1)
!2164 = distinct !DILexicalBlock(scope: !2150, file: !111, line: 585, column: 16)
!2165 = !DILocation(line: 587, column: 36, scope: !2164)
!2166 = !DILocation(line: 587, column: 47, scope: !2164)
!2167 = !DILocation(line: 587, column: 77, scope: !2164)
!2168 = !DILocation(line: 587, column: 13, scope: !2164)
!2169 = !DILocation(line: 588, column: 30, scope: !2164)
!2170 = !DILocation(line: 588, column: 41, scope: !2164)
!2171 = !DILocation(line: 588, column: 29, scope: !2164)
!2172 = !DILocation(line: 588, column: 13, scope: !2164)
!2173 = !DILocation(line: 589, column: 13, scope: !2164)
!2174 = !DILocation(line: 590, column: 13, scope: !2164)
!2175 = !DILocation(line: 590, column: 24, scope: !2164)
!2176 = !DILocation(line: 590, column: 28, scope: !2164, atomGroup: 18, atomRank: 1)
!2177 = !DILocation(line: 596, column: 13, scope: !2178)
!2178 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 596, column: 13)
!2179 = !DILocation(line: 596, column: 30, scope: !2178, atomGroup: 20, atomRank: 2)
!2180 = !DILocation(line: 596, column: 30, scope: !2178, atomGroup: 20, atomRank: 1)
!2181 = !DILocation(line: 597, column: 13, scope: !2182)
!2182 = distinct !DILexicalBlock(scope: !2178, file: !111, line: 596, column: 36)
!2183 = !DILocation(line: 597, column: 24, scope: !2182)
!2184 = !DILocation(line: 597, column: 27, scope: !2182)
!2185 = !DILocation(line: 597, column: 27, scope: !2182, atomGroup: 21, atomRank: 2)
!2186 = !DILocation(line: 597, column: 27, scope: !2182, atomGroup: 21, atomRank: 1)
!2187 = !DILocation(line: 598, column: 9, scope: !2182)
!2188 = !DILocation(line: 598, column: 28, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2178, file: !111, line: 598, column: 20)
!2190 = !DILocation(line: 598, column: 40, scope: !2189)
!2191 = !DILocation(line: 598, column: 40, scope: !2189, atomGroup: 22, atomRank: 2)
!2192 = !DILocation(line: 598, column: 40, scope: !2189, atomGroup: 22, atomRank: 1)
!2193 = !DILocation(line: 599, column: 13, scope: !2194)
!2194 = distinct !DILexicalBlock(scope: !2189, file: !111, line: 598, column: 49)
!2195 = !DILocation(line: 599, column: 24, scope: !2194)
!2196 = !DILocation(line: 599, column: 27, scope: !2194)
!2197 = !DILocation(line: 599, column: 27, scope: !2194, atomGroup: 23, atomRank: 2)
!2198 = !DILocation(line: 599, column: 27, scope: !2194, atomGroup: 23, atomRank: 1)
!2199 = !DILocation(line: 600, column: 13, scope: !2194)
!2200 = !DILocation(line: 601, column: 9, scope: !2194)
!2201 = !DILocation(line: 605, column: 21, scope: !2096)
!2202 = !DILocation(line: 605, column: 20, scope: !2096)
!2203 = !DILocation(line: 605, column: 9, scope: !2096)
!2204 = !DILocation(line: 606, column: 26, scope: !2096)
!2205 = !DILocation(line: 606, column: 25, scope: !2096)
!2206 = !DILocation(line: 606, column: 9, scope: !2096)
!2207 = !DILocation(line: 607, column: 9, scope: !2096)
!2208 = !DILocation(line: 607, column: 20, scope: !2096)
!2209 = !DILocation(line: 607, column: 23, scope: !2096)
!2210 = !DILocation(line: 607, column: 23, scope: !2096, atomGroup: 25, atomRank: 2)
!2211 = !DILocation(line: 607, column: 23, scope: !2096, atomGroup: 25, atomRank: 1)
!2212 = !DILocation(line: 608, column: 9, scope: !2096, atomGroup: 26, atomRank: 1)
!2213 = !DILocation(line: 610, column: 33, scope: !2214)
!2214 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 610, column: 13)
!2215 = !DILocation(line: 610, column: 38, scope: !2214)
!2216 = !DILocation(line: 610, column: 38, scope: !2214, atomGroup: 27, atomRank: 2)
!2217 = !DILocation(line: 610, column: 38, scope: !2214, atomGroup: 27, atomRank: 1)
!2218 = !DILocation(line: 611, column: 28, scope: !2219, atomGroup: 28, atomRank: 1)
!2219 = distinct !DILexicalBlock(scope: !2214, file: !111, line: 610, column: 43)
!2220 = !DILocation(line: 612, column: 9, scope: !2219)
!2221 = !DILocation(line: 615, column: 20, scope: !2096)
!2222 = !DILocation(line: 615, column: 30, scope: !2096, atomGroup: 30, atomRank: 1)
!2223 = !DILocation(line: 616, column: 9, scope: !2096)
!2224 = !DILocation(line: 616, column: 20, scope: !2096)
!2225 = !DILocation(line: 616, column: 23, scope: !2096)
!2226 = !DILocation(line: 616, column: 23, scope: !2096, atomGroup: 31, atomRank: 2)
!2227 = !DILocation(line: 616, column: 23, scope: !2096, atomGroup: 31, atomRank: 1)
!2228 = !DILocation(line: 617, column: 32, scope: !2096)
!2229 = !DILocation(line: 617, column: 43, scope: !2096)
!2230 = !DILocation(line: 617, column: 73, scope: !2096)
!2231 = !DILocation(line: 617, column: 9, scope: !2096)
!2232 = !DILocation(line: 618, column: 9, scope: !2096, atomGroup: 32, atomRank: 1)
!2233 = !DILocation(line: 620, column: 13, scope: !2234)
!2234 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 620, column: 13)
!2235 = !DILocation(line: 620, column: 30, scope: !2234, atomGroup: 33, atomRank: 2)
!2236 = !DILocation(line: 620, column: 30, scope: !2234, atomGroup: 33, atomRank: 1)
!2237 = !DILocation(line: 621, column: 13, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2234, file: !111, line: 620, column: 36)
!2239 = !DILocation(line: 621, column: 24, scope: !2238)
!2240 = !DILocation(line: 621, column: 27, scope: !2238)
!2241 = !DILocation(line: 621, column: 27, scope: !2238, atomGroup: 34, atomRank: 2)
!2242 = !DILocation(line: 621, column: 27, scope: !2238, atomGroup: 34, atomRank: 1)
!2243 = !DILocation(line: 622, column: 9, scope: !2238)
!2244 = !DILocation(line: 622, column: 28, scope: !2245)
!2245 = distinct !DILexicalBlock(scope: !2234, file: !111, line: 622, column: 20)
!2246 = !DILocation(line: 622, column: 40, scope: !2245)
!2247 = !DILocation(line: 622, column: 40, scope: !2245, atomGroup: 35, atomRank: 2)
!2248 = !DILocation(line: 622, column: 40, scope: !2245, atomGroup: 35, atomRank: 1)
!2249 = !DILocation(line: 623, column: 13, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2245, file: !111, line: 622, column: 49)
!2251 = !DILocation(line: 623, column: 24, scope: !2250)
!2252 = !DILocation(line: 623, column: 27, scope: !2250)
!2253 = !DILocation(line: 623, column: 27, scope: !2250, atomGroup: 36, atomRank: 2)
!2254 = !DILocation(line: 623, column: 27, scope: !2250, atomGroup: 36, atomRank: 1)
!2255 = !DILocation(line: 624, column: 13, scope: !2250)
!2256 = !DILocation(line: 625, column: 9, scope: !2250)
!2257 = !DILocation(line: 628, column: 26, scope: !2096)
!2258 = !DILocation(line: 628, column: 25, scope: !2096)
!2259 = !DILocation(line: 628, column: 9, scope: !2096)
!2260 = !DILocation(line: 629, column: 9, scope: !2096)
!2261 = !DILocation(line: 629, column: 20, scope: !2096)
!2262 = !DILocation(line: 629, column: 23, scope: !2096)
!2263 = !DILocation(line: 629, column: 23, scope: !2096, atomGroup: 38, atomRank: 2)
!2264 = !DILocation(line: 629, column: 23, scope: !2096, atomGroup: 38, atomRank: 1)
!2265 = !DILocation(line: 630, column: 9, scope: !2096, atomGroup: 39, atomRank: 1)
!2266 = !DILocation(line: 632, column: 33, scope: !2267)
!2267 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 632, column: 13)
!2268 = !DILocation(line: 632, column: 38, scope: !2267)
!2269 = !DILocation(line: 632, column: 38, scope: !2267, atomGroup: 40, atomRank: 2)
!2270 = !DILocation(line: 632, column: 38, scope: !2267, atomGroup: 40, atomRank: 1)
!2271 = !DILocation(line: 633, column: 27, scope: !2272, atomGroup: 41, atomRank: 1)
!2272 = distinct !DILexicalBlock(scope: !2267, file: !111, line: 632, column: 43)
!2273 = !DILocation(line: 634, column: 9, scope: !2272)
!2274 = !DILocation(line: 637, column: 15, scope: !2275)
!2275 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 637, column: 13)
!2276 = !DILocation(line: 637, column: 26, scope: !2275)
!2277 = !DILocation(line: 637, column: 33, scope: !2275)
!2278 = !DILocation(line: 637, column: 33, scope: !2275, atomGroup: 43, atomRank: 2)
!2279 = !DILocation(line: 637, column: 13, scope: !2275, atomGroup: 43, atomRank: 1)
!2280 = !DILocation(line: 638, column: 28, scope: !2281, atomGroup: 44, atomRank: 1)
!2281 = distinct !DILexicalBlock(scope: !2275, file: !111, line: 637, column: 42)
!2282 = !DILocation(line: 639, column: 9, scope: !2281)
!2283 = !DILocation(line: 640, column: 24, scope: !2284)
!2284 = distinct !DILexicalBlock(scope: !2275, file: !111, line: 639, column: 16)
!2285 = !DILocation(line: 640, column: 34, scope: !2284, atomGroup: 45, atomRank: 1)
!2286 = !DILocation(line: 641, column: 36, scope: !2284)
!2287 = !DILocation(line: 641, column: 47, scope: !2284)
!2288 = !DILocation(line: 641, column: 77, scope: !2284)
!2289 = !DILocation(line: 641, column: 13, scope: !2284)
!2290 = !DILocation(line: 642, column: 30, scope: !2284)
!2291 = !DILocation(line: 642, column: 41, scope: !2284)
!2292 = !DILocation(line: 642, column: 29, scope: !2284)
!2293 = !DILocation(line: 642, column: 13, scope: !2284)
!2294 = !DILocation(line: 643, column: 13, scope: !2284)
!2295 = !DILocation(line: 644, column: 13, scope: !2284)
!2296 = !DILocation(line: 644, column: 24, scope: !2284)
!2297 = !DILocation(line: 644, column: 28, scope: !2284, atomGroup: 46, atomRank: 1)
!2298 = !DILocation(line: 649, column: 20, scope: !2096)
!2299 = !DILocation(line: 649, column: 30, scope: !2096, atomGroup: 48, atomRank: 1)
!2300 = !DILocation(line: 650, column: 9, scope: !2096)
!2301 = !DILocation(line: 650, column: 20, scope: !2096)
!2302 = !DILocation(line: 650, column: 23, scope: !2096)
!2303 = !DILocation(line: 650, column: 23, scope: !2096, atomGroup: 49, atomRank: 2)
!2304 = !DILocation(line: 650, column: 23, scope: !2096, atomGroup: 49, atomRank: 1)
!2305 = !DILocation(line: 651, column: 32, scope: !2096)
!2306 = !DILocation(line: 651, column: 43, scope: !2096)
!2307 = !DILocation(line: 651, column: 73, scope: !2096)
!2308 = !DILocation(line: 651, column: 9, scope: !2096)
!2309 = !DILocation(line: 652, column: 9, scope: !2096, atomGroup: 50, atomRank: 1)
!2310 = !DILocation(line: 654, column: 20, scope: !2096)
!2311 = !DILocation(line: 654, column: 30, scope: !2096, atomGroup: 51, atomRank: 1)
!2312 = !DILocation(line: 655, column: 9, scope: !2096)
!2313 = !DILocation(line: 655, column: 20, scope: !2096)
!2314 = !DILocation(line: 655, column: 23, scope: !2096)
!2315 = !DILocation(line: 655, column: 23, scope: !2096, atomGroup: 52, atomRank: 2)
!2316 = !DILocation(line: 655, column: 23, scope: !2096, atomGroup: 52, atomRank: 1)
!2317 = !DILocation(line: 656, column: 32, scope: !2096)
!2318 = !DILocation(line: 656, column: 43, scope: !2096)
!2319 = !DILocation(line: 656, column: 73, scope: !2096)
!2320 = !DILocation(line: 656, column: 9, scope: !2096)
!2321 = !DILocation(line: 657, column: 9, scope: !2096, atomGroup: 53, atomRank: 1)
!2322 = !DILocation(line: 660, column: 13, scope: !2323)
!2323 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 660, column: 13)
!2324 = !DILocation(line: 660, column: 30, scope: !2323, atomGroup: 54, atomRank: 2)
!2325 = !DILocation(line: 660, column: 30, scope: !2323, atomGroup: 54, atomRank: 1)
!2326 = !DILocation(line: 661, column: 13, scope: !2327)
!2327 = distinct !DILexicalBlock(scope: !2323, file: !111, line: 660, column: 36)
!2328 = !DILocation(line: 661, column: 24, scope: !2327)
!2329 = !DILocation(line: 661, column: 27, scope: !2327)
!2330 = !DILocation(line: 661, column: 27, scope: !2327, atomGroup: 55, atomRank: 2)
!2331 = !DILocation(line: 661, column: 27, scope: !2327, atomGroup: 55, atomRank: 1)
!2332 = !DILocation(line: 662, column: 9, scope: !2327)
!2333 = !DILocation(line: 662, column: 28, scope: !2334)
!2334 = distinct !DILexicalBlock(scope: !2323, file: !111, line: 662, column: 20)
!2335 = !DILocation(line: 662, column: 40, scope: !2334)
!2336 = !DILocation(line: 662, column: 40, scope: !2334, atomGroup: 56, atomRank: 2)
!2337 = !DILocation(line: 662, column: 40, scope: !2334, atomGroup: 56, atomRank: 1)
!2338 = !DILocation(line: 663, column: 13, scope: !2339)
!2339 = distinct !DILexicalBlock(scope: !2334, file: !111, line: 662, column: 49)
!2340 = !DILocation(line: 663, column: 24, scope: !2339)
!2341 = !DILocation(line: 663, column: 27, scope: !2339)
!2342 = !DILocation(line: 663, column: 27, scope: !2339, atomGroup: 57, atomRank: 2)
!2343 = !DILocation(line: 663, column: 27, scope: !2339, atomGroup: 57, atomRank: 1)
!2344 = !DILocation(line: 664, column: 13, scope: !2339)
!2345 = !DILocation(line: 665, column: 9, scope: !2339)
!2346 = !DILocation(line: 668, column: 9, scope: !2096)
!2347 = !DILocation(line: 668, column: 20, scope: !2096)
!2348 = !DILocation(line: 668, column: 27, scope: !2096)
!2349 = !DILocation(line: 668, column: 27, scope: !2096, atomGroup: 59, atomRank: 2)
!2350 = !DILocation(line: 668, column: 27, scope: !2096, atomGroup: 59, atomRank: 1)
!2351 = !DILocation(line: 669, column: 9, scope: !2096)
!2352 = !DILocation(line: 669, column: 20, scope: !2096)
!2353 = !DILocation(line: 669, column: 30, scope: !2096, atomGroup: 60, atomRank: 1)
!2354 = !DILocation(line: 670, column: 32, scope: !2096)
!2355 = !DILocation(line: 670, column: 43, scope: !2096)
!2356 = !DILocation(line: 670, column: 73, scope: !2096)
!2357 = !DILocation(line: 670, column: 9, scope: !2096)
!2358 = !DILocation(line: 671, column: 26, scope: !2096)
!2359 = !DILocation(line: 671, column: 37, scope: !2096)
!2360 = !DILocation(line: 671, column: 25, scope: !2096)
!2361 = !DILocation(line: 671, column: 9, scope: !2096)
!2362 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !2100)
!2363 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !2100)
!2364 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !2100)
!2365 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !2100)
!2366 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !2100)
!2367 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !2100)
!2368 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !2100)
!2369 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !2100)
!2370 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !2100)
!2371 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !2100)
!2372 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !2100)
!2373 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !2100)
!2374 = !DILocation(line: 673, column: 9, scope: !2096)
!2375 = !DILocation(line: 673, column: 20, scope: !2096)
!2376 = !DILocation(line: 673, column: 24, scope: !2096, atomGroup: 61, atomRank: 1)
!2377 = !DILocation(line: 674, column: 9, scope: !2096, atomGroup: 62, atomRank: 1)
!2378 = !DILocation(line: 677, column: 20, scope: !2096)
!2379 = !DILocation(line: 677, column: 30, scope: !2096, atomGroup: 63, atomRank: 1)
!2380 = !DILocation(line: 678, column: 9, scope: !2096)
!2381 = !DILocation(line: 678, column: 20, scope: !2096)
!2382 = !DILocation(line: 678, column: 23, scope: !2096)
!2383 = !DILocation(line: 678, column: 23, scope: !2096, atomGroup: 64, atomRank: 2)
!2384 = !DILocation(line: 678, column: 23, scope: !2096, atomGroup: 64, atomRank: 1)
!2385 = !DILocation(line: 679, column: 32, scope: !2096)
!2386 = !DILocation(line: 679, column: 43, scope: !2096)
!2387 = !DILocation(line: 679, column: 73, scope: !2096)
!2388 = !DILocation(line: 679, column: 9, scope: !2096)
!2389 = !DILocation(line: 680, column: 9, scope: !2096, atomGroup: 65, atomRank: 1)
!2390 = !DILocation(line: 682, column: 13, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 682, column: 13)
!2392 = !DILocation(line: 682, column: 30, scope: !2391, atomGroup: 66, atomRank: 2)
!2393 = !DILocation(line: 682, column: 30, scope: !2391, atomGroup: 66, atomRank: 1)
!2394 = !DILocation(line: 683, column: 13, scope: !2395)
!2395 = distinct !DILexicalBlock(scope: !2391, file: !111, line: 682, column: 36)
!2396 = !DILocation(line: 683, column: 24, scope: !2395)
!2397 = !DILocation(line: 683, column: 27, scope: !2395)
!2398 = !DILocation(line: 683, column: 27, scope: !2395, atomGroup: 67, atomRank: 2)
!2399 = !DILocation(line: 683, column: 27, scope: !2395, atomGroup: 67, atomRank: 1)
!2400 = !DILocation(line: 684, column: 9, scope: !2395)
!2401 = !DILocation(line: 684, column: 28, scope: !2402)
!2402 = distinct !DILexicalBlock(scope: !2391, file: !111, line: 684, column: 20)
!2403 = !DILocation(line: 684, column: 40, scope: !2402)
!2404 = !DILocation(line: 684, column: 40, scope: !2402, atomGroup: 68, atomRank: 2)
!2405 = !DILocation(line: 684, column: 40, scope: !2402, atomGroup: 68, atomRank: 1)
!2406 = !DILocation(line: 685, column: 13, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2402, file: !111, line: 684, column: 49)
!2408 = !DILocation(line: 685, column: 24, scope: !2407)
!2409 = !DILocation(line: 685, column: 27, scope: !2407)
!2410 = !DILocation(line: 685, column: 27, scope: !2407, atomGroup: 69, atomRank: 2)
!2411 = !DILocation(line: 685, column: 27, scope: !2407, atomGroup: 69, atomRank: 1)
!2412 = !DILocation(line: 686, column: 13, scope: !2407)
!2413 = !DILocation(line: 687, column: 9, scope: !2407)
!2414 = !DILocation(line: 687, column: 40, scope: !2415)
!2415 = distinct !DILexicalBlock(scope: !2402, file: !111, line: 687, column: 20)
!2416 = !DILocation(line: 687, column: 40, scope: !2415, atomGroup: 70, atomRank: 2)
!2417 = !DILocation(line: 687, column: 40, scope: !2415, atomGroup: 70, atomRank: 1)
!2418 = !DILocation(line: 688, column: 13, scope: !2419)
!2419 = distinct !DILexicalBlock(scope: !2415, file: !111, line: 687, column: 49)
!2420 = !DILocation(line: 688, column: 24, scope: !2419)
!2421 = !DILocation(line: 688, column: 28, scope: !2419, atomGroup: 71, atomRank: 1)
!2422 = !DILocation(line: 689, column: 13, scope: !2419)
!2423 = !DILocation(line: 690, column: 9, scope: !2419)
!2424 = !DILocation(line: 693, column: 43, scope: !2096)
!2425 = !DILocation(line: 693, column: 53, scope: !2096, atomGroup: 73, atomRank: 2)
!2426 = !DILocation(line: 693, column: 30, scope: !2096, atomGroup: 73, atomRank: 1)
!2427 = !DILocation(line: 694, column: 9, scope: !2096)
!2428 = !DILocation(line: 694, column: 20, scope: !2096)
!2429 = !DILocation(line: 694, column: 24, scope: !2096, atomGroup: 74, atomRank: 1)
!2430 = !DILocation(line: 695, column: 32, scope: !2096)
!2431 = !DILocation(line: 695, column: 43, scope: !2096)
!2432 = !DILocation(line: 695, column: 73, scope: !2096)
!2433 = !DILocation(line: 695, column: 9, scope: !2096)
!2434 = !DILocation(line: 696, column: 9, scope: !2096, atomGroup: 75, atomRank: 1)
!2435 = !DILocation(line: 698, column: 20, scope: !2096)
!2436 = !DILocation(line: 698, column: 30, scope: !2096, atomGroup: 76, atomRank: 1)
!2437 = !DILocation(line: 699, column: 9, scope: !2096)
!2438 = !DILocation(line: 699, column: 20, scope: !2096)
!2439 = !DILocation(line: 699, column: 23, scope: !2096)
!2440 = !DILocation(line: 699, column: 23, scope: !2096, atomGroup: 77, atomRank: 2)
!2441 = !DILocation(line: 699, column: 23, scope: !2096, atomGroup: 77, atomRank: 1)
!2442 = !DILocation(line: 700, column: 32, scope: !2096)
!2443 = !DILocation(line: 700, column: 43, scope: !2096)
!2444 = !DILocation(line: 700, column: 73, scope: !2096)
!2445 = !DILocation(line: 700, column: 9, scope: !2096)
!2446 = !DILocation(line: 701, column: 9, scope: !2096, atomGroup: 78, atomRank: 1)
!2447 = !DILocation(line: 703, column: 13, scope: !2448)
!2448 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 703, column: 13)
!2449 = !DILocation(line: 703, column: 30, scope: !2448, atomGroup: 79, atomRank: 2)
!2450 = !DILocation(line: 703, column: 30, scope: !2448, atomGroup: 79, atomRank: 1)
!2451 = !DILocation(line: 704, column: 13, scope: !2452)
!2452 = distinct !DILexicalBlock(scope: !2448, file: !111, line: 703, column: 36)
!2453 = !DILocation(line: 704, column: 24, scope: !2452)
!2454 = !DILocation(line: 704, column: 27, scope: !2452)
!2455 = !DILocation(line: 704, column: 27, scope: !2452, atomGroup: 80, atomRank: 2)
!2456 = !DILocation(line: 704, column: 27, scope: !2452, atomGroup: 80, atomRank: 1)
!2457 = !DILocation(line: 705, column: 9, scope: !2452)
!2458 = !DILocation(line: 705, column: 28, scope: !2459)
!2459 = distinct !DILexicalBlock(scope: !2448, file: !111, line: 705, column: 20)
!2460 = !DILocation(line: 705, column: 40, scope: !2459)
!2461 = !DILocation(line: 705, column: 40, scope: !2459, atomGroup: 81, atomRank: 2)
!2462 = !DILocation(line: 705, column: 40, scope: !2459, atomGroup: 81, atomRank: 1)
!2463 = !DILocation(line: 706, column: 13, scope: !2464)
!2464 = distinct !DILexicalBlock(scope: !2459, file: !111, line: 705, column: 49)
!2465 = !DILocation(line: 706, column: 24, scope: !2464)
!2466 = !DILocation(line: 706, column: 27, scope: !2464)
!2467 = !DILocation(line: 706, column: 27, scope: !2464, atomGroup: 82, atomRank: 2)
!2468 = !DILocation(line: 706, column: 27, scope: !2464, atomGroup: 82, atomRank: 1)
!2469 = !DILocation(line: 707, column: 13, scope: !2464)
!2470 = !DILocation(line: 708, column: 9, scope: !2464)
!2471 = !DILocation(line: 708, column: 40, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2459, file: !111, line: 708, column: 20)
!2473 = !DILocation(line: 708, column: 40, scope: !2472, atomGroup: 83, atomRank: 2)
!2474 = !DILocation(line: 708, column: 40, scope: !2472, atomGroup: 83, atomRank: 1)
!2475 = !DILocation(line: 709, column: 13, scope: !2476)
!2476 = distinct !DILexicalBlock(scope: !2472, file: !111, line: 708, column: 49)
!2477 = !DILocation(line: 709, column: 24, scope: !2476)
!2478 = !DILocation(line: 709, column: 28, scope: !2476, atomGroup: 84, atomRank: 1)
!2479 = !DILocation(line: 710, column: 13, scope: !2476)
!2480 = !DILocation(line: 711, column: 9, scope: !2476)
!2481 = !DILocation(line: 714, column: 43, scope: !2096)
!2482 = !DILocation(line: 714, column: 53, scope: !2096, atomGroup: 86, atomRank: 2)
!2483 = !DILocation(line: 714, column: 30, scope: !2096, atomGroup: 86, atomRank: 1)
!2484 = !DILocation(line: 715, column: 9, scope: !2096)
!2485 = !DILocation(line: 715, column: 20, scope: !2096)
!2486 = !DILocation(line: 715, column: 24, scope: !2096, atomGroup: 87, atomRank: 1)
!2487 = !DILocation(line: 716, column: 32, scope: !2096)
!2488 = !DILocation(line: 716, column: 43, scope: !2096)
!2489 = !DILocation(line: 716, column: 73, scope: !2096)
!2490 = !DILocation(line: 716, column: 9, scope: !2096)
!2491 = !DILocation(line: 717, column: 9, scope: !2096, atomGroup: 88, atomRank: 1)
!2492 = !DILocation(line: 719, column: 20, scope: !2096)
!2493 = !DILocation(line: 719, column: 30, scope: !2096, atomGroup: 89, atomRank: 1)
!2494 = !DILocation(line: 720, column: 9, scope: !2096)
!2495 = !DILocation(line: 720, column: 20, scope: !2096)
!2496 = !DILocation(line: 720, column: 23, scope: !2096)
!2497 = !DILocation(line: 720, column: 23, scope: !2096, atomGroup: 90, atomRank: 2)
!2498 = !DILocation(line: 720, column: 23, scope: !2096, atomGroup: 90, atomRank: 1)
!2499 = !DILocation(line: 721, column: 32, scope: !2096)
!2500 = !DILocation(line: 721, column: 43, scope: !2096)
!2501 = !DILocation(line: 721, column: 73, scope: !2096)
!2502 = !DILocation(line: 721, column: 9, scope: !2096)
!2503 = !DILocation(line: 722, column: 9, scope: !2096, atomGroup: 91, atomRank: 1)
!2504 = !DILocation(line: 724, column: 13, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 724, column: 13)
!2506 = !DILocation(line: 724, column: 30, scope: !2505, atomGroup: 92, atomRank: 2)
!2507 = !DILocation(line: 724, column: 30, scope: !2505, atomGroup: 92, atomRank: 1)
!2508 = !DILocation(line: 725, column: 13, scope: !2509)
!2509 = distinct !DILexicalBlock(scope: !2505, file: !111, line: 724, column: 36)
!2510 = !DILocation(line: 725, column: 24, scope: !2509)
!2511 = !DILocation(line: 725, column: 27, scope: !2509)
!2512 = !DILocation(line: 725, column: 27, scope: !2509, atomGroup: 93, atomRank: 2)
!2513 = !DILocation(line: 725, column: 27, scope: !2509, atomGroup: 93, atomRank: 1)
!2514 = !DILocation(line: 726, column: 9, scope: !2509)
!2515 = !DILocation(line: 726, column: 28, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !2505, file: !111, line: 726, column: 20)
!2517 = !DILocation(line: 726, column: 40, scope: !2516)
!2518 = !DILocation(line: 726, column: 40, scope: !2516, atomGroup: 94, atomRank: 2)
!2519 = !DILocation(line: 726, column: 40, scope: !2516, atomGroup: 94, atomRank: 1)
!2520 = !DILocation(line: 727, column: 13, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2516, file: !111, line: 726, column: 49)
!2522 = !DILocation(line: 727, column: 24, scope: !2521)
!2523 = !DILocation(line: 727, column: 27, scope: !2521)
!2524 = !DILocation(line: 727, column: 27, scope: !2521, atomGroup: 95, atomRank: 2)
!2525 = !DILocation(line: 727, column: 27, scope: !2521, atomGroup: 95, atomRank: 1)
!2526 = !DILocation(line: 728, column: 13, scope: !2521)
!2527 = !DILocation(line: 729, column: 9, scope: !2521)
!2528 = !DILocation(line: 729, column: 40, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2516, file: !111, line: 729, column: 20)
!2530 = !DILocation(line: 729, column: 40, scope: !2529, atomGroup: 96, atomRank: 2)
!2531 = !DILocation(line: 729, column: 40, scope: !2529, atomGroup: 96, atomRank: 1)
!2532 = !DILocation(line: 730, column: 13, scope: !2533)
!2533 = distinct !DILexicalBlock(scope: !2529, file: !111, line: 729, column: 49)
!2534 = !DILocation(line: 730, column: 24, scope: !2533)
!2535 = !DILocation(line: 730, column: 28, scope: !2533, atomGroup: 97, atomRank: 1)
!2536 = !DILocation(line: 731, column: 13, scope: !2533)
!2537 = !DILocation(line: 732, column: 9, scope: !2533)
!2538 = !DILocation(line: 735, column: 43, scope: !2096)
!2539 = !DILocation(line: 735, column: 53, scope: !2096, atomGroup: 99, atomRank: 2)
!2540 = !DILocation(line: 735, column: 30, scope: !2096, atomGroup: 99, atomRank: 1)
!2541 = !DILocation(line: 736, column: 9, scope: !2096)
!2542 = !DILocation(line: 736, column: 20, scope: !2096)
!2543 = !DILocation(line: 736, column: 24, scope: !2096, atomGroup: 100, atomRank: 1)
!2544 = !DILocation(line: 737, column: 32, scope: !2096)
!2545 = !DILocation(line: 737, column: 43, scope: !2096)
!2546 = !DILocation(line: 737, column: 73, scope: !2096)
!2547 = !DILocation(line: 737, column: 9, scope: !2096)
!2548 = !DILocation(line: 738, column: 9, scope: !2096, atomGroup: 101, atomRank: 1)
!2549 = !DILocation(line: 740, column: 20, scope: !2096)
!2550 = !DILocation(line: 740, column: 30, scope: !2096, atomGroup: 102, atomRank: 1)
!2551 = !DILocation(line: 741, column: 9, scope: !2096)
!2552 = !DILocation(line: 741, column: 20, scope: !2096)
!2553 = !DILocation(line: 741, column: 23, scope: !2096)
!2554 = !DILocation(line: 741, column: 23, scope: !2096, atomGroup: 103, atomRank: 2)
!2555 = !DILocation(line: 741, column: 23, scope: !2096, atomGroup: 103, atomRank: 1)
!2556 = !DILocation(line: 742, column: 32, scope: !2096)
!2557 = !DILocation(line: 742, column: 43, scope: !2096)
!2558 = !DILocation(line: 742, column: 73, scope: !2096)
!2559 = !DILocation(line: 742, column: 9, scope: !2096)
!2560 = !DILocation(line: 743, column: 9, scope: !2096, atomGroup: 104, atomRank: 1)
!2561 = !DILocation(line: 745, column: 13, scope: !2562)
!2562 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 745, column: 13)
!2563 = !DILocation(line: 745, column: 30, scope: !2562, atomGroup: 105, atomRank: 2)
!2564 = !DILocation(line: 745, column: 30, scope: !2562, atomGroup: 105, atomRank: 1)
!2565 = !DILocation(line: 746, column: 13, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2562, file: !111, line: 745, column: 36)
!2567 = !DILocation(line: 746, column: 24, scope: !2566)
!2568 = !DILocation(line: 746, column: 27, scope: !2566)
!2569 = !DILocation(line: 746, column: 27, scope: !2566, atomGroup: 106, atomRank: 2)
!2570 = !DILocation(line: 746, column: 27, scope: !2566, atomGroup: 106, atomRank: 1)
!2571 = !DILocation(line: 747, column: 9, scope: !2566)
!2572 = !DILocation(line: 747, column: 28, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2562, file: !111, line: 747, column: 20)
!2574 = !DILocation(line: 747, column: 40, scope: !2573)
!2575 = !DILocation(line: 747, column: 40, scope: !2573, atomGroup: 107, atomRank: 2)
!2576 = !DILocation(line: 747, column: 40, scope: !2573, atomGroup: 107, atomRank: 1)
!2577 = !DILocation(line: 748, column: 13, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2573, file: !111, line: 747, column: 49)
!2579 = !DILocation(line: 748, column: 24, scope: !2578)
!2580 = !DILocation(line: 748, column: 27, scope: !2578)
!2581 = !DILocation(line: 748, column: 27, scope: !2578, atomGroup: 108, atomRank: 2)
!2582 = !DILocation(line: 748, column: 27, scope: !2578, atomGroup: 108, atomRank: 1)
!2583 = !DILocation(line: 749, column: 13, scope: !2578)
!2584 = !DILocation(line: 750, column: 9, scope: !2578)
!2585 = !DILocation(line: 750, column: 40, scope: !2586)
!2586 = distinct !DILexicalBlock(scope: !2573, file: !111, line: 750, column: 20)
!2587 = !DILocation(line: 750, column: 40, scope: !2586, atomGroup: 109, atomRank: 2)
!2588 = !DILocation(line: 750, column: 40, scope: !2586, atomGroup: 109, atomRank: 1)
!2589 = !DILocation(line: 751, column: 13, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2586, file: !111, line: 750, column: 49)
!2591 = !DILocation(line: 751, column: 24, scope: !2590)
!2592 = !DILocation(line: 751, column: 28, scope: !2590, atomGroup: 110, atomRank: 1)
!2593 = !DILocation(line: 752, column: 13, scope: !2590)
!2594 = !DILocation(line: 753, column: 9, scope: !2590)
!2595 = !DILocation(line: 756, column: 43, scope: !2096)
!2596 = !DILocation(line: 756, column: 53, scope: !2096, atomGroup: 112, atomRank: 2)
!2597 = !DILocation(line: 756, column: 30, scope: !2096, atomGroup: 112, atomRank: 1)
!2598 = !DILocation(line: 757, column: 9, scope: !2096)
!2599 = !DILocation(line: 757, column: 20, scope: !2096)
!2600 = !DILocation(line: 757, column: 24, scope: !2096, atomGroup: 113, atomRank: 1)
!2601 = !DILocation(line: 758, column: 32, scope: !2096)
!2602 = !DILocation(line: 758, column: 43, scope: !2096)
!2603 = !DILocation(line: 758, column: 73, scope: !2096)
!2604 = !DILocation(line: 758, column: 9, scope: !2096)
!2605 = !DILocation(line: 759, column: 9, scope: !2096, atomGroup: 114, atomRank: 1)
!2606 = !DILocation(line: 761, column: 20, scope: !2096)
!2607 = !DILocation(line: 761, column: 30, scope: !2096, atomGroup: 115, atomRank: 1)
!2608 = !DILocation(line: 762, column: 9, scope: !2096)
!2609 = !DILocation(line: 762, column: 20, scope: !2096)
!2610 = !DILocation(line: 762, column: 23, scope: !2096)
!2611 = !DILocation(line: 762, column: 23, scope: !2096, atomGroup: 116, atomRank: 2)
!2612 = !DILocation(line: 762, column: 23, scope: !2096, atomGroup: 116, atomRank: 1)
!2613 = !DILocation(line: 763, column: 32, scope: !2096)
!2614 = !DILocation(line: 763, column: 43, scope: !2096)
!2615 = !DILocation(line: 763, column: 73, scope: !2096)
!2616 = !DILocation(line: 763, column: 9, scope: !2096)
!2617 = !DILocation(line: 764, column: 9, scope: !2096, atomGroup: 117, atomRank: 1)
!2618 = !DILocation(line: 766, column: 13, scope: !2619)
!2619 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 766, column: 13)
!2620 = !DILocation(line: 766, column: 30, scope: !2619, atomGroup: 118, atomRank: 2)
!2621 = !DILocation(line: 766, column: 30, scope: !2619, atomGroup: 118, atomRank: 1)
!2622 = !DILocation(line: 767, column: 13, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2619, file: !111, line: 766, column: 36)
!2624 = !DILocation(line: 767, column: 24, scope: !2623)
!2625 = !DILocation(line: 767, column: 27, scope: !2623)
!2626 = !DILocation(line: 767, column: 27, scope: !2623, atomGroup: 119, atomRank: 2)
!2627 = !DILocation(line: 767, column: 27, scope: !2623, atomGroup: 119, atomRank: 1)
!2628 = !DILocation(line: 768, column: 9, scope: !2623)
!2629 = !DILocation(line: 768, column: 28, scope: !2630)
!2630 = distinct !DILexicalBlock(scope: !2619, file: !111, line: 768, column: 20)
!2631 = !DILocation(line: 768, column: 40, scope: !2630)
!2632 = !DILocation(line: 768, column: 40, scope: !2630, atomGroup: 120, atomRank: 2)
!2633 = !DILocation(line: 768, column: 40, scope: !2630, atomGroup: 120, atomRank: 1)
!2634 = !DILocation(line: 769, column: 13, scope: !2635)
!2635 = distinct !DILexicalBlock(scope: !2630, file: !111, line: 768, column: 49)
!2636 = !DILocation(line: 769, column: 24, scope: !2635)
!2637 = !DILocation(line: 769, column: 27, scope: !2635)
!2638 = !DILocation(line: 769, column: 27, scope: !2635, atomGroup: 121, atomRank: 2)
!2639 = !DILocation(line: 769, column: 27, scope: !2635, atomGroup: 121, atomRank: 1)
!2640 = !DILocation(line: 770, column: 13, scope: !2635)
!2641 = !DILocation(line: 771, column: 9, scope: !2635)
!2642 = !DILocation(line: 771, column: 40, scope: !2643)
!2643 = distinct !DILexicalBlock(scope: !2630, file: !111, line: 771, column: 20)
!2644 = !DILocation(line: 771, column: 40, scope: !2643, atomGroup: 122, atomRank: 2)
!2645 = !DILocation(line: 771, column: 40, scope: !2643, atomGroup: 122, atomRank: 1)
!2646 = !DILocation(line: 772, column: 13, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2643, file: !111, line: 771, column: 49)
!2648 = !DILocation(line: 772, column: 24, scope: !2647)
!2649 = !DILocation(line: 772, column: 28, scope: !2647, atomGroup: 123, atomRank: 1)
!2650 = !DILocation(line: 773, column: 13, scope: !2647)
!2651 = !DILocation(line: 774, column: 9, scope: !2647)
!2652 = !DILocation(line: 777, column: 43, scope: !2096)
!2653 = !DILocation(line: 777, column: 53, scope: !2096, atomGroup: 125, atomRank: 2)
!2654 = !DILocation(line: 777, column: 30, scope: !2096, atomGroup: 125, atomRank: 1)
!2655 = !DILocation(line: 778, column: 9, scope: !2096)
!2656 = !DILocation(line: 778, column: 20, scope: !2096)
!2657 = !DILocation(line: 778, column: 24, scope: !2096, atomGroup: 126, atomRank: 1)
!2658 = !DILocation(line: 779, column: 32, scope: !2096)
!2659 = !DILocation(line: 779, column: 43, scope: !2096)
!2660 = !DILocation(line: 779, column: 73, scope: !2096)
!2661 = !DILocation(line: 779, column: 9, scope: !2096)
!2662 = !DILocation(line: 780, column: 9, scope: !2096, atomGroup: 127, atomRank: 1)
!2663 = !DILocation(line: 783, column: 24, scope: !2096, atomGroup: 128, atomRank: 1)
!2664 = !DILocation(line: 784, column: 9, scope: !2096)
!2665 = !DILocation(line: 784, column: 20, scope: !2096)
!2666 = !DILocation(line: 784, column: 30, scope: !2096, atomGroup: 129, atomRank: 1)
!2667 = !DILocation(line: 785, column: 9, scope: !2096)
!2668 = !DILocation(line: 786, column: 26, scope: !2096)
!2669 = !DILocation(line: 786, column: 37, scope: !2096)
!2670 = !DILocation(line: 786, column: 25, scope: !2096)
!2671 = !DILocation(line: 786, column: 9, scope: !2096)
!2672 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !2095)
!2673 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !2095)
!2674 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !2095)
!2675 = !DILocation(line: 343, column: 9, scope: !1322, inlinedAt: !2095)
!2676 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !2095)
!2677 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !2095)
!2678 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !2095)
!2679 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !2095)
!2680 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !2095)
!2681 = !DILocation(line: 788, column: 9, scope: !2096)
!2682 = !DILocation(line: 788, column: 20, scope: !2096)
!2683 = !DILocation(line: 788, column: 26, scope: !2096, atomGroup: 130, atomRank: 1)
!2684 = !DILocation(line: 789, column: 9, scope: !2096, atomGroup: 131, atomRank: 1)
!2685 = !DILocation(line: 792, column: 20, scope: !2096)
!2686 = !DILocation(line: 792, column: 30, scope: !2096, atomGroup: 132, atomRank: 1)
!2687 = !DILocation(line: 793, column: 9, scope: !2096)
!2688 = !DILocation(line: 793, column: 20, scope: !2096)
!2689 = !DILocation(line: 793, column: 23, scope: !2096)
!2690 = !DILocation(line: 793, column: 23, scope: !2096, atomGroup: 133, atomRank: 2)
!2691 = !DILocation(line: 793, column: 23, scope: !2096, atomGroup: 133, atomRank: 1)
!2692 = !DILocation(line: 794, column: 32, scope: !2096)
!2693 = !DILocation(line: 794, column: 43, scope: !2096)
!2694 = !DILocation(line: 794, column: 73, scope: !2096)
!2695 = !DILocation(line: 794, column: 9, scope: !2096)
!2696 = !DILocation(line: 795, column: 9, scope: !2096, atomGroup: 134, atomRank: 1)
!2697 = !DILocation(line: 797, column: 13, scope: !2698)
!2698 = distinct !DILexicalBlock(scope: !2096, file: !111, line: 797, column: 13)
!2699 = !DILocation(line: 797, column: 30, scope: !2698, atomGroup: 135, atomRank: 2)
!2700 = !DILocation(line: 797, column: 30, scope: !2698, atomGroup: 135, atomRank: 1)
!2701 = !DILocation(line: 798, column: 13, scope: !2702)
!2702 = distinct !DILexicalBlock(scope: !2698, file: !111, line: 797, column: 36)
!2703 = !DILocation(line: 798, column: 24, scope: !2702)
!2704 = !DILocation(line: 798, column: 27, scope: !2702)
!2705 = !DILocation(line: 798, column: 27, scope: !2702, atomGroup: 136, atomRank: 2)
!2706 = !DILocation(line: 798, column: 27, scope: !2702, atomGroup: 136, atomRank: 1)
!2707 = !DILocation(line: 799, column: 9, scope: !2702)
!2708 = !DILocation(line: 799, column: 28, scope: !2709)
!2709 = distinct !DILexicalBlock(scope: !2698, file: !111, line: 799, column: 20)
!2710 = !DILocation(line: 799, column: 40, scope: !2709)
!2711 = !DILocation(line: 799, column: 40, scope: !2709, atomGroup: 137, atomRank: 2)
!2712 = !DILocation(line: 799, column: 40, scope: !2709, atomGroup: 137, atomRank: 1)
!2713 = !DILocation(line: 800, column: 13, scope: !2714)
!2714 = distinct !DILexicalBlock(scope: !2709, file: !111, line: 799, column: 49)
!2715 = !DILocation(line: 800, column: 24, scope: !2714)
!2716 = !DILocation(line: 800, column: 27, scope: !2714)
!2717 = !DILocation(line: 800, column: 27, scope: !2714, atomGroup: 138, atomRank: 2)
!2718 = !DILocation(line: 800, column: 27, scope: !2714, atomGroup: 138, atomRank: 1)
!2719 = !DILocation(line: 801, column: 13, scope: !2714)
!2720 = !DILocation(line: 802, column: 9, scope: !2714)
!2721 = !DILocation(line: 805, column: 24, scope: !2096, atomGroup: 140, atomRank: 1)
!2722 = !DILocation(line: 806, column: 9, scope: !2096)
!2723 = !DILocation(line: 806, column: 20, scope: !2096)
!2724 = !DILocation(line: 806, column: 26, scope: !2096)
!2725 = !DILocation(line: 806, column: 26, scope: !2096, atomGroup: 141, atomRank: 2)
!2726 = !DILocation(line: 806, column: 26, scope: !2096, atomGroup: 141, atomRank: 1)
!2727 = !DILocation(line: 807, column: 9, scope: !2096)
!2728 = !DILocation(line: 807, column: 20, scope: !2096)
!2729 = !DILocation(line: 807, column: 26, scope: !2096)
!2730 = !DILocation(line: 807, column: 26, scope: !2096, atomGroup: 142, atomRank: 2)
!2731 = !DILocation(line: 807, column: 26, scope: !2096, atomGroup: 142, atomRank: 1)
!2732 = !DILocation(line: 808, column: 9, scope: !2096)
!2733 = !DILocation(line: 808, column: 20, scope: !2096)
!2734 = !DILocation(line: 808, column: 31, scope: !2096, atomGroup: 143, atomRank: 1)
!2735 = !DILocation(line: 809, column: 9, scope: !2096, atomGroup: 144, atomRank: 1)
!2736 = !DILocation(line: 811, column: 1, scope: !2092, atomGroup: 145, atomRank: 1)
!2737 = !DISubprogram(name: "Voice_StopWithLip", scope: !111, file: !111, line: 23, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2738 = distinct !DISubprogram(name: "TourMenu_Run", scope: !111, file: !111, line: 815, type: !1385, scopeLine: 815, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2739, keyInstructions: true)
!2739 = !{!2740, !2741}
!2740 = !DILocalVariable(name: "section", arg: 1, scope: !2738, file: !111, line: 815, type: !19)
!2741 = !DILocalVariable(name: "result", scope: !2738, file: !111, line: 816, type: !19)
!2742 = distinct !DIAssignID()
!2743 = !DILocation(line: 0, scope: !1304, inlinedAt: !2744)
!2744 = distinct !DILocation(line: 847, column: 17, scope: !2745)
!2745 = distinct !DILexicalBlock(scope: !2746, file: !111, line: 843, column: 20)
!2746 = distinct !DILexicalBlock(scope: !2747, file: !111, line: 841, column: 24)
!2747 = distinct !DILexicalBlock(scope: !2748, file: !111, line: 839, column: 17)
!2748 = distinct !DILexicalBlock(scope: !2749, file: !111, line: 837, column: 73)
!2749 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 837, column: 13)
!2750 = distinct !DILexicalBlock(scope: !2738, file: !111, line: 820, column: 15)
!2751 = distinct !DIAssignID()
!2752 = distinct !DIAssignID()
!2753 = !DILocation(line: 0, scope: !2738)
!2754 = !DILocation(line: 816, column: 5, scope: !2738)
!2755 = !DILocation(line: 816, column: 9, scope: !2738, atomGroup: 1, atomRank: 1)
!2756 = distinct !DIAssignID()
!2757 = !DILocation(line: 818, column: 5, scope: !2738)
!2758 = !DILocation(line: 819, column: 5, scope: !2738)
!2759 = !DILocation(line: 820, column: 5, scope: !2738)
!2760 = !DILocation(line: 821, column: 9, scope: !2750)
!2761 = !DILocation(line: 822, column: 9, scope: !2750)
!2762 = !DILocation(line: 823, column: 9, scope: !2750)
!2763 = !DILocation(line: 824, column: 9, scope: !2750)
!2764 = !DILocation(line: 825, column: 15, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 825, column: 13)
!2766 = !DILocation(line: 825, column: 26, scope: !2765)
!2767 = !DILocation(line: 825, column: 32, scope: !2765)
!2768 = !DILocation(line: 825, column: 32, scope: !2765, atomGroup: 2, atomRank: 2)
!2769 = !DILocation(line: 825, column: 13, scope: !2765, atomGroup: 2, atomRank: 1)
!2770 = !DILocation(line: 826, column: 13, scope: !2771)
!2771 = distinct !DILexicalBlock(scope: !2765, file: !111, line: 825, column: 42)
!2772 = !DILocation(line: 827, column: 13, scope: !2771)
!2773 = !DILocation(line: 828, column: 9, scope: !2771)
!2774 = !DILocation(line: 829, column: 9, scope: !2750)
!2775 = !DILocation(line: 830, column: 9, scope: !2750)
!2776 = !DILocation(line: 831, column: 9, scope: !2750)
!2777 = !DILocation(line: 832, column: 9, scope: !2750)
!2778 = !DILocation(line: 833, column: 9, scope: !2750)
!2779 = !DILocation(line: 834, column: 13, scope: !2780)
!2780 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 834, column: 13)
!2781 = !DILocation(line: 834, column: 24, scope: !2780)
!2782 = !DILocation(line: 834, column: 30, scope: !2780)
!2783 = !DILocation(line: 834, column: 30, scope: !2780, atomGroup: 3, atomRank: 2)
!2784 = !DILocation(line: 834, column: 30, scope: !2780, atomGroup: 3, atomRank: 1)
!2785 = !DILocation(line: 837, column: 15, scope: !2749)
!2786 = !DILocation(line: 837, column: 26, scope: !2749)
!2787 = !DILocation(line: 837, column: 32, scope: !2749)
!2788 = !DILocation(line: 837, column: 32, scope: !2749, atomGroup: 5, atomRank: 2)
!2789 = !DILocation(line: 837, column: 37, scope: !2749, atomGroup: 5, atomRank: 1)
!2790 = !DILocation(line: 837, column: 61, scope: !2749)
!2791 = !DILocation(line: 837, column: 67, scope: !2749)
!2792 = !DILocation(line: 837, column: 67, scope: !2749, atomGroup: 6, atomRank: 2)
!2793 = !DILocation(line: 837, column: 37, scope: !2749, atomGroup: 6, atomRank: 1)
!2794 = !DILocation(line: 838, column: 30, scope: !2748, atomGroup: 7, atomRank: 2)
!2795 = !DILocation(line: 838, column: 30, scope: !2748, atomGroup: 7, atomRank: 1)
!2796 = !DILocation(line: 839, column: 19, scope: !2747)
!2797 = !DILocation(line: 839, column: 30, scope: !2747)
!2798 = !DILocation(line: 839, column: 37, scope: !2747)
!2799 = !DILocation(line: 839, column: 37, scope: !2747, atomGroup: 8, atomRank: 2)
!2800 = !DILocation(line: 0, scope: !2747)
!2801 = !DILocation(line: 839, column: 17, scope: !2747, atomGroup: 8, atomRank: 1)
!2802 = !DILocation(line: 840, column: 28, scope: !2803)
!2803 = distinct !DILexicalBlock(scope: !2747, file: !111, line: 839, column: 46)
!2804 = !DILocation(line: 840, column: 32, scope: !2803, atomGroup: 9, atomRank: 1)
!2805 = !DILocation(line: 841, column: 13, scope: !2803)
!2806 = !DILocation(line: 841, column: 35, scope: !2746)
!2807 = !DILocation(line: 841, column: 41, scope: !2746)
!2808 = !DILocation(line: 841, column: 41, scope: !2746, atomGroup: 10, atomRank: 2)
!2809 = !DILocation(line: 841, column: 41, scope: !2746, atomGroup: 10, atomRank: 1)
!2810 = !DILocation(line: 842, column: 28, scope: !2811)
!2811 = distinct !DILexicalBlock(scope: !2746, file: !111, line: 841, column: 49)
!2812 = !DILocation(line: 842, column: 32, scope: !2811, atomGroup: 11, atomRank: 1)
!2813 = !DILocation(line: 843, column: 13, scope: !2811)
!2814 = !DILocation(line: 844, column: 28, scope: !2745)
!2815 = !DILocation(line: 844, column: 38, scope: !2745, atomGroup: 12, atomRank: 1)
!2816 = !DILocation(line: 845, column: 40, scope: !2745)
!2817 = !DILocation(line: 845, column: 51, scope: !2745)
!2818 = !DILocation(line: 845, column: 81, scope: !2745)
!2819 = !DILocation(line: 845, column: 17, scope: !2745)
!2820 = !DILocation(line: 846, column: 34, scope: !2745)
!2821 = !DILocation(line: 846, column: 45, scope: !2745)
!2822 = !DILocation(line: 846, column: 33, scope: !2745)
!2823 = !DILocation(line: 846, column: 17, scope: !2745)
!2824 = !DILocation(line: 331, column: 5, scope: !1304, inlinedAt: !2744)
!2825 = !DILocation(line: 332, column: 5, scope: !1304, inlinedAt: !2744)
!2826 = !DILocation(line: 333, column: 38, scope: !1304, inlinedAt: !2744)
!2827 = !DILocation(line: 337, column: 56, scope: !1322, inlinedAt: !2744)
!2828 = !DILocation(line: 337, column: 45, scope: !1322, inlinedAt: !2744)
!2829 = !DILocation(line: 337, column: 69, scope: !1322, inlinedAt: !2744)
!2830 = !DILocation(line: 337, column: 9, scope: !1322, inlinedAt: !2744)
!2831 = !DILocation(line: 333, column: 49, scope: !1304, inlinedAt: !2744)
!2832 = !DILocation(line: 351, column: 21, scope: !1304, inlinedAt: !2744)
!2833 = !DILocation(line: 351, column: 5, scope: !1304, inlinedAt: !2744)
!2834 = !DILocation(line: 352, column: 5, scope: !1304, inlinedAt: !2744)
!2835 = !DILocation(line: 353, column: 1, scope: !1304, inlinedAt: !2744)
!2836 = !DILocation(line: 850, column: 13, scope: !2837)
!2837 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 850, column: 13)
!2838 = !DILocation(line: 850, column: 13, scope: !2837, atomGroup: 13, atomRank: 2)
!2839 = !DILocation(line: 850, column: 13, scope: !2837, atomGroup: 13, atomRank: 1)
!2840 = !DILocation(line: 851, column: 13, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !2837, file: !111, line: 850, column: 38)
!2842 = !DILocation(line: 852, column: 13, scope: !2841)
!2843 = !DILocation(line: 853, column: 13, scope: !2841)
!2844 = !DILocation(line: 854, column: 13, scope: !2841, atomGroup: 14, atomRank: 1)
!2845 = !DILocation(line: 856, column: 13, scope: !2846)
!2846 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 856, column: 13)
!2847 = !DILocation(line: 856, column: 13, scope: !2846, atomGroup: 15, atomRank: 2)
!2848 = !DILocation(line: 856, column: 13, scope: !2846, atomGroup: 15, atomRank: 1)
!2849 = !DILocation(line: 859, column: 13, scope: !2850)
!2850 = distinct !DILexicalBlock(scope: !2750, file: !111, line: 859, column: 13)
!2851 = !DILocation(line: 859, column: 24, scope: !2850)
!2852 = !DILocation(line: 859, column: 30, scope: !2850)
!2853 = !DILocation(line: 859, column: 30, scope: !2850, atomGroup: 17, atomRank: 2)
!2854 = !DILocation(line: 859, column: 30, scope: !2850, atomGroup: 17, atomRank: 1)
!2855 = !DILocation(line: 860, column: 30, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2857, file: !111, line: 860, column: 17)
!2857 = distinct !DILexicalBlock(scope: !2850, file: !111, line: 859, column: 35)
!2858 = !DILocation(line: 860, column: 17, scope: !2856)
!2859 = !DILocation(line: 860, column: 17, scope: !2856, atomGroup: 18, atomRank: 2)
!2860 = !DILocation(line: 860, column: 17, scope: !2856, atomGroup: 18, atomRank: 1)
!2861 = !DILocation(line: 860, column: 41, scope: !2856, atomGroup: 19, atomRank: 2)
!2862 = !DILocation(line: 860, column: 41, scope: !2856, atomGroup: 19, atomRank: 1)
!2863 = !DILocation(line: 861, column: 17, scope: !2864)
!2864 = distinct !DILexicalBlock(scope: !2856, file: !111, line: 860, column: 48)
!2865 = !DILocation(line: 862, column: 72, scope: !2864)
!2866 = !DILocation(line: 862, column: 83, scope: !2864)
!2867 = !DILocation(line: 862, column: 72, scope: !2864, atomGroup: 20, atomRank: 2)
!2868 = !DILocation(line: 862, column: 50, scope: !2864)
!2869 = !DILocation(line: 862, column: 64, scope: !2864)
!2870 = !DILocation(line: 862, column: 70, scope: !2864, atomGroup: 20, atomRank: 1)
!2871 = !DILocation(line: 863, column: 71, scope: !2864)
!2872 = !DILocation(line: 863, column: 71, scope: !2864, atomGroup: 21, atomRank: 2)
!2873 = !DILocation(line: 863, column: 50, scope: !2864)
!2874 = !DILocation(line: 863, column: 64, scope: !2864)
!2875 = !DILocation(line: 863, column: 69, scope: !2864, atomGroup: 21, atomRank: 1)
!2876 = !DILocation(line: 864, column: 72, scope: !2864)
!2877 = !DILocation(line: 864, column: 72, scope: !2864, atomGroup: 22, atomRank: 2)
!2878 = !DILocation(line: 864, column: 50, scope: !2864)
!2879 = !DILocation(line: 864, column: 64, scope: !2864)
!2880 = !DILocation(line: 864, column: 70, scope: !2864, atomGroup: 22, atomRank: 1)
!2881 = !DILocation(line: 865, column: 75, scope: !2864)
!2882 = !DILocation(line: 865, column: 96, scope: !2864, atomGroup: 23, atomRank: 2)
!2883 = !DILocation(line: 865, column: 50, scope: !2864)
!2884 = !DILocation(line: 865, column: 64, scope: !2864)
!2885 = !DILocation(line: 865, column: 73, scope: !2864, atomGroup: 23, atomRank: 1)
!2886 = !DILocation(line: 866, column: 13, scope: !2864)
!2887 = !DILocation(line: 867, column: 31, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2850, file: !111, line: 867, column: 20)
!2889 = !DILocation(line: 867, column: 35, scope: !2888, atomGroup: 24, atomRank: 2)
!2890 = !DILocation(line: 867, column: 35, scope: !2888, atomGroup: 24, atomRank: 1)
!2891 = !DILocation(line: 868, column: 13, scope: !2892)
!2892 = distinct !DILexicalBlock(scope: !2888, file: !111, line: 867, column: 41)
!2893 = !DILocation(line: 869, column: 9, scope: !2892)
!2894 = !DILocation(line: 871, column: 5, scope: !2738)
!2895 = !DILocation(line: 872, column: 5, scope: !2738)
!2896 = !DILocation(line: 873, column: 12, scope: !2738, atomGroup: 26, atomRank: 2)
!2897 = !DILocation(line: 874, column: 1, scope: !2738)
!2898 = !DILocation(line: 873, column: 5, scope: !2738, atomGroup: 26, atomRank: 1)
!2899 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 139, type: !2090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2900 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2901 = !DISubprogram(name: "Pad_Update", scope: !2902, file: !2902, line: 145, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2902 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!2903 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2904 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 141, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2905 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 142, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2906 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2907 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2908 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2909 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !14, file: !14, line: 145, type: !2910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2910 = !DISubroutineType(types: !2911)
!2911 = !{!19}
!2912 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2913 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2914 = !DISubprogram(name: "StreamSe_FadeOutStep", scope: !111, file: !111, line: 24, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2915 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !14, file: !14, line: 144, type: !2910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2916 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
