; ModuleID = '/src/port/build/gen/src/src/battle/hud_b.c'
source_filename = "/src/port/build/gen/src/src/battle/hud_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.HudMiniSlot = type { [3 x %struct.HudBShake], i32, i32, i32, %struct.Ramp, i32, i32, i32, %struct.Ramp, %struct.Ramp, i32, %struct.Ramp, i32, i32, i32, i32, [4 x i32], [4 x i32], %struct.Ramp, i32, %struct.Ramp, i32, i32, i32, %struct.Ramp, i32, i32, %struct.Ramp }
%struct.HudBShake = type { i16, i16 }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.HudBSprite = type { i32, i16, i16, [4 x i16], [4 x i16], i8, i8, i8, i8 }
%struct.HudBTex = type { [40 x i8], i32, [20 x i8] }
%struct.HudXPoint = type { float, float, float, float }
%struct.HudBGroup = type { i32, [12 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@gHudGauge = external local_unnamed_addr global i32, align 4
@__const.HudGauge_UpdateAura.tbl = private unnamed_addr constant [10 x [4 x i16]] [[4 x i16] [i16 0, i16 64, i16 0, i16 64], [4 x i16] [i16 64, i16 128, i16 0, i16 64], [4 x i16] [i16 128, i16 192, i16 0, i16 64], [4 x i16] [i16 192, i16 256, i16 0, i16 64], [4 x i16] [i16 0, i16 64, i16 64, i16 128], [4 x i16] [i16 64, i16 128, i16 64, i16 128], [4 x i16] [i16 128, i16 192, i16 64, i16 128], [4 x i16] [i16 192, i16 256, i16 64, i16 128], [4 x i16] [i16 0, i16 64, i16 128, i16 192], [4 x i16] [i16 64, i16 128, i16 128, i16 192]], align 16
@sHudMiniWho = internal unnamed_addr global i32 -1, align 4, !dbg !0
@__const.HudGauge_UpdateBlast.tbl = private unnamed_addr constant [8 x [4 x i16]] [[4 x i16] [i16 0, i16 32, i16 0, i16 32], [4 x i16] [i16 32, i16 64, i16 0, i16 32], [4 x i16] [i16 64, i16 96, i16 0, i16 32], [4 x i16] [i16 96, i16 128, i16 0, i16 32], [4 x i16] [i16 0, i16 32, i16 32, i16 64], [4 x i16] [i16 32, i16 64, i16 32, i16 64], [4 x i16] [i16 64, i16 96, i16 32, i16 64], [4 x i16] [i16 96, i16 128, i16 32, i16 64]], align 16
@__const.HudGauge_UpdateStatIcons.col = private unnamed_addr constant [2 x [4 x i8]] [[4 x i8] c"\80\80\80\80", [4 x i8] c"@@@\80"], align 1
@.str = private unnamed_addr constant [14 x i8] c"mod_hud_style\00", align 1, !dbg !24
@sHudExtraShown = internal global [16 x i32] zeroinitializer, align 16, !dbg !31
@sHudExtraDrain = internal global [16 x i32] zeroinitializer, align 16, !dbg !36
@sHudMiniUsed = internal global [16 x i32] zeroinitializer, align 16, !dbg !38
@sHudPartUsed = internal global [8 x i32] zeroinitializer, align 16, !dbg !40
@sHudPartWho = internal global [8 x i32] zeroinitializer, align 16, !dbg !45
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@sHudPart = internal global [8 x %struct.HudMiniSlot] zeroinitializer, align 16, !dbg !47
@sHudMini = internal global [16 x %struct.HudMiniSlot] zeroinitializer, align 16, !dbg !137

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateHpBarCount() local_unnamed_addr #0 !dbg !148 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !174
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !175
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !176
    #dbg_value(i32 %3, !152, !DIExpression(), !177)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !178
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %3, !dbg !179
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !179
  %7 = sdiv i32 %6, 10000, !dbg !180
    #dbg_value(i32 %7, !153, !DIExpression(), !177)
  %8 = srem i32 %6, 10000, !dbg !181
  %9 = icmp eq i32 %8, 0, !dbg !183
  %10 = add i32 %6, -10000
  %11 = icmp ult i32 %10, -19999
  %12 = and i1 %9, %11, !dbg !184
  %13 = sext i1 %12 to i32, !dbg !184
  %14 = add nsw i32 %7, %13, !dbg !184
    #dbg_value(i32 %14, !153, !DIExpression(), !177)
    #dbg_value(i32 0, !154, !DIExpression(), !177)
  br label %15, !dbg !185

15:                                               ; preds = %0, %43
  %16 = phi i32 [ 0, %0 ], [ %44, %43 ]
    #dbg_value(i32 %16, !154, !DIExpression(), !177)
  %17 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !186
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !187
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !187
  %20 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %19, i32 %16, !dbg !188
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 252, !dbg !188
    #dbg_value(ptr addrspace(271) %21, !155, !DIExpression(), !189)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !190
  tail call void @HudSprite_SetColor(ptr noundef %22, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !191
  %23 = icmp slt i32 %16, %14, !dbg !192
  br i1 %23, label %24, label %25, !dbg !194

24:                                               ; preds = %15
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 1) #7, !dbg !195
  br label %43, !dbg !197

25:                                               ; preds = %15
  %26 = icmp eq i32 %16, %14, !dbg !198
  br i1 %26, label %27, label %42, !dbg !200

27:                                               ; preds = %25
  %28 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !201
  %29 = getelementptr %struct.Ramp, ptr addrspace(271) %28, i32 %3, !dbg !201
  %30 = getelementptr i8, ptr addrspace(271) %29, i32 456, !dbg !204
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !204
  %32 = fcmp oeq float %31, 0.000000e+00, !dbg !205
  br i1 %32, label %33, label %34, !dbg !206

33:                                               ; preds = %27
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #7, !dbg !207
  br label %43, !dbg !209

34:                                               ; preds = %27
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 1) #7, !dbg !210
  %35 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !212
  %36 = getelementptr %struct.Ramp, ptr addrspace(271) %35, i32 %3, !dbg !212
  %37 = getelementptr i8, ptr addrspace(271) %36, i32 456, !dbg !213
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !213
  %39 = fmul float %38, 1.280000e+02, !dbg !214
  %40 = fptoui float %39 to i8, !dbg !215
  %41 = zext i8 %40 to i32, !dbg !215
  tail call void @HudSprite_SetColor(ptr noundef %22, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %41) #7, !dbg !216
  br label %43

42:                                               ; preds = %25
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #7, !dbg !217
  br label %43

43:                                               ; preds = %42, %34, %33, %24
  %44 = add nuw nsw i32 %16, 1, !dbg !219
    #dbg_value(i32 %44, !154, !DIExpression(), !177)
  %45 = icmp eq i32 %44, 6, !dbg !220
  br i1 %45, label %46, label %15, !dbg !221, !llvm.loop !222

46:                                               ; preds = %43
  ret void, !dbg !225
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !226 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateRoot(ptr noundef %0) #0 !dbg !233 {
    #dbg_value(ptr %0, !262, !DIExpression(), !263)
  %2 = tail call ptr @Battle_GetWork() #7, !dbg !264
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !266
  %4 = load i64, ptr %3, align 8, !dbg !266
  %5 = and i64 %4, 256, !dbg !267
  %6 = icmp eq i64 %5, 0, !dbg !268
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !269
  br i1 %6, label %8, label %17, !dbg !270

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !271
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !271
  %11 = icmp eq i32 %10, 0, !dbg !272
  br i1 %11, label %12, label %17, !dbg !273

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 560, !dbg !274
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !276
  %15 = tail call i32 @Ramp_Step(ptr noundef %14) #7, !dbg !277
  %16 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !269
  br label %17, !dbg !278

17:                                               ; preds = %12, %8, %1
  %18 = phi ptr addrspace(271) [ %16, %12 ], [ %7, %8 ], [ %7, %1 ], !dbg !269
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 576, !dbg !279
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !279
  %21 = fmul float %20, -2.560000e+02, !dbg !280
  %22 = fptosi float %21 to i32, !dbg !269
  %23 = fmul float %20, -2.240000e+02, !dbg !281
  %24 = fptosi float %23 to i32, !dbg !282
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef %22, i32 noundef %24) #7, !dbg !283
  ret void, !dbg !284
}

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !440 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdatePanel(ptr noundef %0) #0 !dbg !447 {
    #dbg_value(ptr %0, !449, !DIExpression(), !452)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !453
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 512, !dbg !454
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !455
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !455
  %6 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %3, i32 %5, !dbg !456
    #dbg_value(ptr addrspace(271) %6, !450, !DIExpression(), !452)
  %7 = tail call ptr @Battle_GetWork() #7, !dbg !457
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !459
  %9 = load i64, ptr %8, align 8, !dbg !459
  %10 = and i64 %9, 256, !dbg !460
  %11 = icmp eq i64 %10, 0, !dbg !461
  br i1 %11, label %12, label %15, !dbg !462

12:                                               ; preds = %1
  %13 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !463
  %14 = tail call i32 @Ramp_Step(ptr noundef %13) #7, !dbg !465
  br label %15, !dbg !466

15:                                               ; preds = %12, %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !467
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !467
  %18 = fmul float %17, -2.560000e+02, !dbg !468
  %19 = fptosi float %18 to i32, !dbg !469
  %20 = add nsw i32 %19, -2, !dbg !470
  %21 = fmul float %17, -2.240000e+02, !dbg !471
  %22 = fptosi float %21 to i32, !dbg !472
  %23 = add nsw i32 %22, 8, !dbg !473
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef %20, i32 noundef %23) #7, !dbg !474
  ret void, !dbg !475
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateHpTrail() #0 !dbg !476 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !486
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !487
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !488
    #dbg_value(i32 %3, !478, !DIExpression(), !489)
    #dbg_value(i32 0, !479, !DIExpression(), !489)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !490
  %5 = getelementptr inbounds [3 x %struct.HudBShake], ptr addrspace(271) %4, i32 %3, !dbg !491
    #dbg_value(ptr addrspace(271) %5, !480, !DIExpression(), !492)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !493
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !493
    #dbg_value(ptr addrspace(271) %7, !484, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !492)
  %8 = load i16, ptr addrspace(271) %5, align 2, !dbg !495
  %9 = icmp eq i16 %8, 0, !dbg !497
  br i1 %9, label %29, label %10, !dbg !498

10:                                               ; preds = %0
  %11 = tail call ptr @Battle_GetWork() #7, !dbg !499
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 6640, !dbg !502
  %13 = load i64, ptr %12, align 8, !dbg !502
  %14 = and i64 %13, 256, !dbg !503
  %15 = icmp eq i64 %14, 0, !dbg !504
  br i1 %15, label %16, label %34, !dbg !505

16:                                               ; preds = %10
  %17 = load i16, ptr addrspace(271) %5, align 2, !dbg !506
  %18 = add i16 %17, -1, !dbg !507
  store i16 %18, ptr addrspace(271) %5, align 2, !dbg !508
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2, !dbg !509
  %20 = load i16, ptr addrspace(271) %19, align 2, !dbg !509
  %21 = zext i16 %20 to i32, !dbg !510
  %22 = sub nsw i32 0, %21, !dbg !511
  %23 = tail call i32 @Rand_IntRange(i32 noundef %22, i32 noundef %21) #7, !dbg !512
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !513
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !514
  %25 = load i16, ptr addrspace(271) %19, align 2, !dbg !515
  %26 = zext i16 %25 to i32, !dbg !516
  %27 = sub nsw i32 0, %26, !dbg !517
  %28 = tail call i32 @Rand_IntRange(i32 noundef %27, i32 noundef %26) #7, !dbg !518
  br label %31, !dbg !519

29:                                               ; preds = %0
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !520
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !522
  br label %31

31:                                               ; preds = %29, %16
  %32 = phi i32 [ %28, %16 ], [ 0, %29 ]
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !523
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !523
  br label %34, !dbg !491

34:                                               ; preds = %31, %10
    #dbg_value(i32 1, !479, !DIExpression(), !489)
  %35 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !491
  %36 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %35, i32 %3, !dbg !491
  %37 = getelementptr i8, ptr addrspace(271) %36, i32 16, !dbg !524
    #dbg_value(ptr addrspace(271) %37, !480, !DIExpression(), !492)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !525
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !525
    #dbg_value(ptr addrspace(271) %39, !484, !DIExpression(DW_OP_plus_uconst, 168, DW_OP_stack_value), !492)
  %40 = load i16, ptr addrspace(271) %37, align 2, !dbg !495
  %41 = icmp eq i16 %40, 0, !dbg !526
  br i1 %41, label %61, label %42, !dbg !527

42:                                               ; preds = %34
  %43 = tail call ptr @Battle_GetWork() #7, !dbg !499
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 6640, !dbg !502
  %45 = load i64, ptr %44, align 8, !dbg !502
  %46 = and i64 %45, 256, !dbg !503
  %47 = icmp eq i64 %46, 0, !dbg !528
  br i1 %47, label %48, label %66, !dbg !529

48:                                               ; preds = %42
  %49 = load i16, ptr addrspace(271) %37, align 2, !dbg !506
  %50 = add i16 %49, -1, !dbg !530
  store i16 %50, ptr addrspace(271) %37, align 2, !dbg !531
  %51 = getelementptr i8, ptr addrspace(271) %36, i32 18, !dbg !509
  %52 = load i16, ptr addrspace(271) %51, align 2, !dbg !509
  %53 = zext i16 %52 to i32, !dbg !510
  %54 = sub nsw i32 0, %53, !dbg !511
  %55 = tail call i32 @Rand_IntRange(i32 noundef %54, i32 noundef %53) #7, !dbg !532
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 192, !dbg !513
  store i32 %55, ptr addrspace(271) %56, align 4, !dbg !533
  %57 = load i16, ptr addrspace(271) %51, align 2, !dbg !515
  %58 = zext i16 %57 to i32, !dbg !516
  %59 = sub nsw i32 0, %58, !dbg !517
  %60 = tail call i32 @Rand_IntRange(i32 noundef %59, i32 noundef %58) #7, !dbg !534
  br label %63, !dbg !519

61:                                               ; preds = %34
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 192, !dbg !520
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !535
  br label %63

63:                                               ; preds = %48, %61
  %64 = phi i32 [ 0, %61 ], [ %60, %48 ]
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 196, !dbg !523
  store i32 %64, ptr addrspace(271) %65, align 4, !dbg !523
  br label %66, !dbg !491

66:                                               ; preds = %63, %42
    #dbg_value(i32 2, !479, !DIExpression(), !489)
  %67 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !491
  %68 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %67, i32 %3, !dbg !491
  %69 = getelementptr i8, ptr addrspace(271) %68, i32 20, !dbg !536
    #dbg_value(ptr addrspace(271) %69, !480, !DIExpression(), !492)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !537
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !537
    #dbg_value(ptr addrspace(271) %71, !484, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !492)
  %72 = load i16, ptr addrspace(271) %69, align 2, !dbg !495
  %73 = icmp eq i16 %72, 0, !dbg !538
  br i1 %73, label %93, label %74, !dbg !539

74:                                               ; preds = %66
  %75 = tail call ptr @Battle_GetWork() #7, !dbg !499
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 6640, !dbg !502
  %77 = load i64, ptr %76, align 8, !dbg !502
  %78 = and i64 %77, 256, !dbg !503
  %79 = icmp eq i64 %78, 0, !dbg !540
  br i1 %79, label %80, label %98, !dbg !541

80:                                               ; preds = %74
  %81 = load i16, ptr addrspace(271) %69, align 2, !dbg !506
  %82 = add i16 %81, -1, !dbg !542
  store i16 %82, ptr addrspace(271) %69, align 2, !dbg !543
  %83 = getelementptr i8, ptr addrspace(271) %68, i32 22, !dbg !509
  %84 = load i16, ptr addrspace(271) %83, align 2, !dbg !509
  %85 = zext i16 %84 to i32, !dbg !510
  %86 = sub nsw i32 0, %85, !dbg !511
  %87 = tail call i32 @Rand_IntRange(i32 noundef %86, i32 noundef %85) #7, !dbg !544
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 248, !dbg !513
  store i32 %87, ptr addrspace(271) %88, align 4, !dbg !545
  %89 = load i16, ptr addrspace(271) %83, align 2, !dbg !515
  %90 = zext i16 %89 to i32, !dbg !516
  %91 = sub nsw i32 0, %90, !dbg !517
  %92 = tail call i32 @Rand_IntRange(i32 noundef %91, i32 noundef %90) #7, !dbg !546
  br label %95, !dbg !519

93:                                               ; preds = %66
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 248, !dbg !520
  store i32 0, ptr addrspace(271) %94, align 4, !dbg !547
  br label %95

95:                                               ; preds = %80, %93
  %96 = phi i32 [ 0, %93 ], [ %92, %80 ]
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 252, !dbg !523
  store i32 %96, ptr addrspace(271) %97, align 4, !dbg !523
  br label %98, !dbg !548

98:                                               ; preds = %95, %74
    #dbg_value(i32 3, !479, !DIExpression(), !489)
  %99 = tail call ptr @Battle_GetWork() #7, !dbg !548
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 6640, !dbg !550
  %101 = load i64, ptr %100, align 8, !dbg !550
  %102 = and i64 %101, 256, !dbg !551
  %103 = icmp eq i64 %102, 0, !dbg !552
  br i1 %103, label %104, label %186, !dbg !553

104:                                              ; preds = %98
  %105 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !554
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 440, !dbg !556
  %107 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %106, i32 %3, !dbg !554
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !557
  %109 = tail call i32 @Ramp_Step(ptr noundef %108) #7, !dbg !558
  %110 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !559
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 48, !dbg !561
  %112 = getelementptr inbounds i32, ptr addrspace(271) %111, i32 %3, !dbg !559
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !559
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 40, !dbg !562
  %115 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %3, !dbg !563
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !563
  %117 = icmp slt i32 %113, %116, !dbg !564
  br i1 %117, label %118, label %182, !dbg !565

118:                                              ; preds = %104
  %119 = add nsw i32 %116, -20000, !dbg !566
  %120 = icmp slt i32 %113, %119, !dbg !569
  br i1 %120, label %121, label %126, !dbg !570

121:                                              ; preds = %118
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 584, !dbg !571
  %123 = getelementptr inbounds i32, ptr addrspace(271) %122, i32 %3, !dbg !573
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !573
  %125 = tail call i32 @llvm.smax.i32(i32 %124, i32 200), !dbg !574
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !575
  br label %142, !dbg !576

126:                                              ; preds = %118
  %127 = add nsw i32 %116, -10000, !dbg !577
  %128 = icmp slt i32 %113, %127, !dbg !579
  br i1 %128, label %129, label %134, !dbg !580

129:                                              ; preds = %126
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 584, !dbg !581
  %131 = getelementptr inbounds i32, ptr addrspace(271) %130, i32 %3, !dbg !583
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !583
  %133 = tail call i32 @llvm.smax.i32(i32 %132, i32 150), !dbg !584
  store i32 %133, ptr addrspace(271) %131, align 4, !dbg !585
  br label %142, !dbg !586

134:                                              ; preds = %126
  %135 = add nsw i32 %116, -5000, !dbg !587
  %136 = icmp slt i32 %113, %135, !dbg !589
  br i1 %136, label %137, label %142, !dbg !590

137:                                              ; preds = %134
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 584, !dbg !591
  %139 = getelementptr inbounds i32, ptr addrspace(271) %138, i32 %3, !dbg !593
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !593
  %141 = tail call i32 @llvm.smax.i32(i32 %140, i32 120), !dbg !594
  store i32 %141, ptr addrspace(271) %139, align 4, !dbg !595
  br label %142, !dbg !596

142:                                              ; preds = %129, %137, %134, %121
  %143 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !597
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 40, !dbg !599
  %145 = getelementptr inbounds i32, ptr addrspace(271) %144, i32 %3, !dbg !597
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !597
  %147 = icmp sgt i32 %146, 10000, !dbg !600
  br i1 %147, label %148, label %164, !dbg !601

148:                                              ; preds = %142
  %149 = urem i32 %146, 10000, !dbg !602
  %150 = icmp eq i32 %149, 0, !dbg !603
  br i1 %150, label %164, label %151, !dbg !604

151:                                              ; preds = %148
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 584, !dbg !605
  %153 = getelementptr inbounds i32, ptr addrspace(271) %152, i32 %3, !dbg !606
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !606
  %155 = icmp sgt i32 %149, %154, !dbg !607
  br i1 %155, label %164, label %156, !dbg !608

156:                                              ; preds = %151
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 440, !dbg !609
  %158 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %157, i32 %3, !dbg !611
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !612
  tail call void @Ramp_Start(ptr noundef %159, float noundef 0x3FC9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !613
  %160 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !614
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 40
  %162 = getelementptr inbounds i32, ptr addrspace(271) %161, i32 %3
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !615
  br label %164, !dbg !616

164:                                              ; preds = %156, %151, %148, %142
  %165 = phi i32 [ %163, %156 ], [ %146, %151 ], [ %146, %148 ], [ %146, %142 ], !dbg !615
  %166 = phi ptr addrspace(271) [ %160, %156 ], [ %143, %151 ], [ %143, %148 ], [ %143, %142 ], !dbg !614
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 584, !dbg !617
  %168 = getelementptr inbounds i32, ptr addrspace(271) %167, i32 %3, !dbg !614
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !614
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 40, !dbg !618
  %171 = getelementptr inbounds i32, ptr addrspace(271) %170, i32 %3, !dbg !619
  %172 = sub nsw i32 %165, %169, !dbg !620
  store i32 %172, ptr addrspace(271) %171, align 4, !dbg !621
  %173 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !622
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 40, !dbg !624
  %175 = getelementptr inbounds i32, ptr addrspace(271) %174, i32 %3, !dbg !622
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !622
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 48, !dbg !625
  %178 = getelementptr inbounds i32, ptr addrspace(271) %177, i32 %3, !dbg !626
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !626
  %180 = icmp slt i32 %176, %179, !dbg !627
  br i1 %180, label %181, label %186, !dbg !628

181:                                              ; preds = %164
  store i32 %179, ptr addrspace(271) %175, align 4, !dbg !629
  br label %186, !dbg !631

182:                                              ; preds = %104
  store i32 %113, ptr addrspace(271) %115, align 4, !dbg !632
  %183 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !634
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 584, !dbg !635
  %185 = getelementptr inbounds i32, ptr addrspace(271) %184, i32 %3, !dbg !634
  store i32 100, ptr addrspace(271) %185, align 4, !dbg !636
  br label %186

186:                                              ; preds = %182, %181, %164, %98
  ret void, !dbg !637
}

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateAura() #0 !dbg !645 {
  %1 = load i32, ptr @sHudMiniWho, align 4, !dbg !656
  %2 = icmp sgt i32 %1, -1, !dbg !658
  br i1 %2, label %8, label %3, !dbg !659

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !660
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !661
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !661
  %7 = tail call i32 @Port_HudFighter(i32 noundef %6) #7, !dbg !662
  br label %8, !dbg !656

8:                                                ; preds = %0, %3
  %9 = phi i32 [ %7, %3 ], [ %1, %0 ], !dbg !656
  %10 = tail call i32 @BtlSide_IsPoweredUp(i32 noundef %9) #7, !dbg !663
  %11 = icmp eq i32 %10, 0, !dbg !664
  br i1 %11, label %40, label %12, !dbg !665

12:                                               ; preds = %8
  %13 = load i32, ptr @sHudMiniWho, align 4, !dbg !666
  %14 = icmp sgt i32 %13, -1, !dbg !667
  br i1 %14, label %20, label %15, !dbg !668

15:                                               ; preds = %12
  %16 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !669
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 36, !dbg !670
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !670
  %19 = tail call i32 @Port_HudFighter(i32 noundef %18) #7, !dbg !671
  br label %20, !dbg !666

20:                                               ; preds = %12, %15
  %21 = phi i32 [ %19, %15 ], [ %13, %12 ], !dbg !666
  %22 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef %21) #7, !dbg !672
  %23 = icmp eq i32 %22, 0, !dbg !673
  br i1 %23, label %24, label %40, !dbg !674

24:                                               ; preds = %20
  %25 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !675
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 56, !dbg !677
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 36, !dbg !678
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !678
  %29 = getelementptr inbounds i32, ptr addrspace(271) %26, i32 %28, !dbg !675
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !679
  %31 = add nsw i32 %30, 16, !dbg !680
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !681
  %32 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !682
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 56, !dbg !684
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 36, !dbg !685
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !685
  %36 = getelementptr inbounds i32, ptr addrspace(271) %33, i32 %35, !dbg !682
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !682
  %38 = icmp sgt i32 %37, 128, !dbg !686
  br i1 %38, label %39, label %56, !dbg !687

39:                                               ; preds = %24
  store i32 128, ptr addrspace(271) %36, align 4, !dbg !688
  br label %56, !dbg !690

40:                                               ; preds = %20, %8
  %41 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !691
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 56, !dbg !693
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 36, !dbg !694
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !694
  %45 = getelementptr inbounds i32, ptr addrspace(271) %42, i32 %44, !dbg !691
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !695
  %47 = add nsw i32 %46, -16, !dbg !696
  store i32 %47, ptr addrspace(271) %45, align 4, !dbg !697
  %48 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !698
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 56, !dbg !700
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 36, !dbg !701
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !701
  %52 = getelementptr inbounds i32, ptr addrspace(271) %49, i32 %51, !dbg !698
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !698
  %54 = icmp slt i32 %53, 0, !dbg !702
  br i1 %54, label %55, label %56, !dbg !703

55:                                               ; preds = %40
  store i32 0, ptr addrspace(271) %52, align 4, !dbg !704
  br label %56, !dbg !706

56:                                               ; preds = %40, %55, %24, %39
  br label %57, !dbg !707

57:                                               ; preds = %56, %123
  %58 = phi i32 [ %140, %123 ], [ 0, %56 ]
    #dbg_value(i32 %58, !653, !DIExpression(), !708)
  %59 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !709
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !712
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !712
  %62 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %61, i32 %58, !dbg !713
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1484, !dbg !713
    #dbg_value(ptr addrspace(271) %63, !654, !DIExpression(), !708)
    #dbg_value(i32 %58, !652, !DIExpression(), !708)
  %64 = tail call ptr @Battle_GetWork() #7, !dbg !714
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 6640, !dbg !716
  %66 = load i64, ptr %65, align 8, !dbg !716
  %67 = and i64 %66, 256, !dbg !717
  %68 = icmp eq i64 %67, 0, !dbg !718
  br i1 %68, label %73, label %69, !dbg !719

69:                                               ; preds = %57
  %70 = zext nneg i32 %58 to i64
  %71 = getelementptr inbounds nuw [4 x i16], ptr @__const.HudGauge_UpdateAura.tbl, i64 %70
  %72 = load i16, ptr %71, align 8, !dbg !720
  br label %100, !dbg !719

73:                                               ; preds = %57
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1500
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1502
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1504
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1506
  br label %78, !dbg !721

78:                                               ; preds = %73, %95
  %79 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 9) #7, !dbg !723
    #dbg_value(i32 %79, !652, !DIExpression(), !708)
  %80 = sext i32 %79 to i64, !dbg !725
  %81 = getelementptr inbounds [4 x i16], ptr @__const.HudGauge_UpdateAura.tbl, i64 %80, !dbg !725
  %82 = load i16, ptr %81, align 8, !dbg !725
  %83 = load i16, ptr addrspace(271) %74, align 4, !dbg !726
  %84 = icmp eq i16 %82, %83, !dbg !727
  br i1 %84, label %85, label %100, !dbg !728

85:                                               ; preds = %78
  %86 = getelementptr inbounds nuw i8, ptr %81, i64 2, !dbg !729
  %87 = load i16, ptr %86, align 2, !dbg !729
  %88 = load i16, ptr addrspace(271) %75, align 2, !dbg !730
  %89 = icmp eq i16 %87, %88, !dbg !731
  br i1 %89, label %90, label %100, !dbg !732

90:                                               ; preds = %85
  %91 = getelementptr inbounds nuw i8, ptr %81, i64 4, !dbg !733
  %92 = load i16, ptr %91, align 4, !dbg !733
  %93 = load i16, ptr addrspace(271) %76, align 4, !dbg !734
  %94 = icmp eq i16 %92, %93, !dbg !735
  br i1 %94, label %95, label %100, !dbg !736

95:                                               ; preds = %90
  %96 = getelementptr inbounds nuw i8, ptr %81, i64 6, !dbg !737
  %97 = load i16, ptr %96, align 2, !dbg !737
  %98 = load i16, ptr addrspace(271) %77, align 2, !dbg !738
  %99 = icmp eq i16 %97, %98, !dbg !739
  br i1 %99, label %78, label %100, !dbg !740, !llvm.loop !741

100:                                              ; preds = %90, %85, %78, %95, %69
  %101 = phi i64 [ %70, %69 ], [ %80, %95 ], [ %80, %78 ], [ %80, %85 ], [ %80, %90 ], !dbg !743
  %102 = phi i16 [ %72, %69 ], [ %82, %95 ], [ %82, %78 ], [ %82, %85 ], [ %82, %90 ], !dbg !720
    #dbg_value(i32 poison, !652, !DIExpression(), !708)
  %103 = getelementptr inbounds [4 x i16], ptr @__const.HudGauge_UpdateAura.tbl, i64 %101, !dbg !743
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1500, !dbg !744
  store i16 %102, ptr addrspace(271) %104, align 4, !dbg !745
  %105 = getelementptr inbounds nuw i8, ptr %103, i64 2, !dbg !746
  %106 = load i16, ptr %105, align 2, !dbg !747
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1502, !dbg !748
  store i16 %106, ptr addrspace(271) %107, align 2, !dbg !749
  %108 = getelementptr inbounds nuw i8, ptr %103, i64 4, !dbg !750
  %109 = load i16, ptr %108, align 4, !dbg !751
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1504, !dbg !752
  store i16 %109, ptr addrspace(271) %110, align 4, !dbg !753
  %111 = getelementptr inbounds nuw i8, ptr %103, i64 6, !dbg !754
  %112 = load i16, ptr %111, align 2, !dbg !755
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1506, !dbg !756
  store i16 %112, ptr addrspace(271) %113, align 2, !dbg !757
  %114 = tail call ptr @Battle_GetWork() #7, !dbg !758
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 6640, !dbg !760
  %116 = load i64, ptr %115, align 8, !dbg !760
  %117 = and i64 %116, 256, !dbg !761
  %118 = icmp eq i64 %117, 0, !dbg !762
  br i1 %118, label %119, label %123, !dbg !763

119:                                              ; preds = %100
  %120 = tail call i32 @Rand_IntRange(i32 noundef -5, i32 noundef 5) #7, !dbg !764
    #dbg_value(i32 %120, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !708)
  %121 = tail call i32 @Rand_IntRange(i32 noundef -5, i32 noundef 5) #7, !dbg !766
  %122 = add nsw i32 %121, -8, !dbg !767
    #dbg_value(i32 %122, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !708)
  br label %123

123:                                              ; preds = %100, %119
  %124 = phi i32 [ %120, %119 ], [ 0, %100 ], !dbg !768
  %125 = phi i32 [ %122, %119 ], [ -8, %100 ], !dbg !768
    #dbg_value(i32 %125, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !708)
    #dbg_value(i32 %124, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !708)
  %126 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !769
  tail call void @HudSprite_SetRect(ptr noundef %126, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !770
  %127 = urem i32 %58, 5, !dbg !771
  %128 = mul nuw nsw i32 %127, 46, !dbg !772
  %129 = add nsw i32 %124, %128, !dbg !773
  %130 = udiv i32 %58, 5, !dbg !774
  %131 = mul nuw nsw i32 %130, 20, !dbg !775
  %132 = add nsw i32 %125, %131, !dbg !776
  tail call void @HudSprite_Move(ptr noundef %126, i32 noundef %129, i32 noundef %132) #7, !dbg !777
  %133 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !778
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 56, !dbg !779
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 36, !dbg !780
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !780
  %137 = getelementptr inbounds i32, ptr addrspace(271) %134, i32 %136, !dbg !778
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !778
  %139 = and i32 %138, 255, !dbg !781
  tail call void @HudSprite_SetColor(ptr noundef %126, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %139) #7, !dbg !782
  %140 = add nuw nsw i32 %58, 1, !dbg !783
    #dbg_value(i32 %140, !653, !DIExpression(), !708)
  %141 = icmp eq i32 %140, 10, !dbg !784
  br i1 %141, label %142, label %57, !dbg !785, !llvm.loop !786

142:                                              ; preds = %123
  %143 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !788
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4, !dbg !789
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !789
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 1736, !dbg !790
    #dbg_value(ptr addrspace(271) %146, !654, !DIExpression(), !708)
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !791
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 56, !dbg !792
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 36, !dbg !793
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !793
  %151 = getelementptr inbounds i32, ptr addrspace(271) %148, i32 %150, !dbg !794
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !794
  %153 = sitofp i32 %152 to float, !dbg !795
  %154 = fmul float %153, 7.812500e-03, !dbg !796
  %155 = fmul float %154, 4.400000e+01, !dbg !797
  %156 = fptoui float %155 to i8, !dbg !798
  %157 = zext i8 %156 to i32, !dbg !798
  tail call void @HudSprite_InitPlain(ptr noundef %147, i32 noundef 0, i32 noundef 0, i32 noundef 255, i32 noundef %157) #7, !dbg !799
  tail call void @HudSprite_SetRect(ptr noundef %147, i32 noundef 0, i32 noundef 384, i32 noundef 0, i32 noundef 108) #7, !dbg !800
  %158 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !801
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 64, !dbg !802
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 36, !dbg !803
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !803
  %162 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %159, i32 %161, !dbg !804
    #dbg_value(ptr addrspace(271) %162, !655, !DIExpression(), !708)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 48, !dbg !805
  %164 = getelementptr inbounds i32, ptr addrspace(271) %163, i32 %161, !dbg !807
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !807
  %166 = icmp slt i32 %165, 10001, !dbg !808
  br i1 %166, label %167, label %186, !dbg !809

167:                                              ; preds = %142
  %168 = tail call i32 @BtlCtrl_IsActiveDead(i32 noundef %161) #7, !dbg !810
  %169 = icmp eq i32 %168, 0, !dbg !811
  br i1 %169, label %170, label %186, !dbg !812

170:                                              ; preds = %167
  %171 = tail call ptr @Battle_GetWork() #7, !dbg !813
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 6640, !dbg !816
  %173 = load i64, ptr %172, align 8, !dbg !816
  %174 = and i64 %173, 256, !dbg !817
  %175 = icmp eq i64 %174, 0, !dbg !818
  br i1 %175, label %176, label %201, !dbg !819

176:                                              ; preds = %170
  %177 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !820
  %178 = tail call i32 @Ramp_Step(ptr noundef %177) #7, !dbg !821
  %179 = icmp eq i32 %178, 0, !dbg !822
  br i1 %179, label %201, label %180, !dbg !823

180:                                              ; preds = %176
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !824
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !824
  %183 = fcmp oeq float %182, 0.000000e+00, !dbg !827
  br i1 %183, label %184, label %185, !dbg !828

184:                                              ; preds = %180
  tail call void @Ramp_Start(ptr noundef %177, float noundef 5.000000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !829
  br label %201, !dbg !831

185:                                              ; preds = %180
  tail call void @Ramp_Start(ptr noundef %177, float noundef 5.000000e-01, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !832
  br label %201

186:                                              ; preds = %167, %142
  %187 = tail call ptr @Battle_GetWork() #7, !dbg !834
  %188 = getelementptr inbounds nuw i8, ptr %187, i64 6640, !dbg !837
  %189 = load i64, ptr %188, align 8, !dbg !837
  %190 = and i64 %189, 256, !dbg !838
  %191 = icmp eq i64 %190, 0, !dbg !839
  br i1 %191, label %192, label %201, !dbg !840

192:                                              ; preds = %186
  %193 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !841
  %194 = tail call i32 @Ramp_Step(ptr noundef %193) #7, !dbg !842
  %195 = icmp eq i32 %194, 0, !dbg !843
  br i1 %195, label %201, label %196, !dbg !844

196:                                              ; preds = %192
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !845
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !845
  %199 = fcmp oeq float %198, 1.000000e+00, !dbg !846
  br i1 %199, label %200, label %201, !dbg !847

200:                                              ; preds = %196
  tail call void @Ramp_Start(ptr noundef %193, float noundef 5.000000e-01, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !848
  br label %201, !dbg !850

201:                                              ; preds = %186, %192, %196, %200, %170, %176, %185, %184
  %202 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !851
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !852
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !852
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 1764, !dbg !853
    #dbg_value(ptr addrspace(271) %205, !654, !DIExpression(), !708)
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !854
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !855
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !855
  %209 = fmul float %208, 4.400000e+01, !dbg !856
  %210 = fptoui float %209 to i8, !dbg !857
  %211 = zext i8 %210 to i32, !dbg !857
  tail call void @HudSprite_InitPlain(ptr noundef %206, i32 noundef 255, i32 noundef 0, i32 noundef 0, i32 noundef %211) #7, !dbg !858
  tail call void @HudSprite_SetRect(ptr noundef %206, i32 noundef 0, i32 noundef 384, i32 noundef 0, i32 noundef 108) #7, !dbg !859
  ret void, !dbg !860
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !861 dso_local i32 @BtlSide_IsPoweredUp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !864 dso_local i32 @Port_HudFighter(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !865 dso_local i32 @BtlCtrl_IsActiveDead(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !867 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local void @HudSprite_InitPlain(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateKi() #0 !dbg !871 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !880
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 128, !dbg !881
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !882
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !882
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !880
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !883
    #dbg_value(i32 %6, !873, !DIExpression(), !884)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 120, !dbg !885
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %4, !dbg !886
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !887
    #dbg_value(i32 %9, !874, !DIExpression(), !884)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !888
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %4, !dbg !889
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !890
    #dbg_value(i32 %12, !875, !DIExpression(), !884)
  %13 = add nsw i32 %6, -40000, !dbg !891
  %14 = icmp slt i32 %9, %13, !dbg !893
  br i1 %14, label %15, label %20, !dbg !894

15:                                               ; preds = %0
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 592, !dbg !895
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %4, !dbg !897
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !897
  %19 = tail call i32 @llvm.smax.i32(i32 %18, i32 800), !dbg !898
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !899
  br label %30, !dbg !900

20:                                               ; preds = %0
  %21 = add nsw i32 %6, -20000, !dbg !901
  %22 = icmp slt i32 %9, %21, !dbg !903
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 592, !dbg !904
  %24 = getelementptr inbounds i32, ptr addrspace(271) %23, i32 %4, !dbg !904
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !904
  br i1 %22, label %26, label %28, !dbg !905

26:                                               ; preds = %20
  %27 = tail call i32 @llvm.smax.i32(i32 %25, i32 606), !dbg !906
  store i32 %27, ptr addrspace(271) %24, align 4, !dbg !908
  br label %30, !dbg !909

28:                                               ; preds = %20
  %29 = tail call i32 @llvm.smax.i32(i32 %25, i32 400), !dbg !910
  store i32 %29, ptr addrspace(271) %24, align 4, !dbg !912
  br label %30

30:                                               ; preds = %26, %28, %15
  %31 = tail call ptr @Battle_GetWork() #7, !dbg !913
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 6640, !dbg !915
  %33 = load i64, ptr %32, align 8, !dbg !915
  %34 = and i64 %33, 256, !dbg !916
  %35 = icmp eq i64 %34, 0, !dbg !917
  %36 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !918
  br i1 %35, label %37, label %50, !dbg !920

37:                                               ; preds = %30
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 128, !dbg !921
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 36, !dbg !922
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !922
  %41 = getelementptr inbounds i32, ptr addrspace(271) %38, i32 %40, !dbg !923
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !923
  %43 = icmp slt i32 %9, %42, !dbg !924
  br i1 %43, label %44, label %50, !dbg !925

44:                                               ; preds = %37
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 592, !dbg !926
  %46 = getelementptr inbounds i32, ptr addrspace(271) %45, i32 %40, !dbg !928
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !928
  %48 = sub nsw i32 %42, %47, !dbg !929
  store i32 %48, ptr addrspace(271) %41, align 4, !dbg !930
  %49 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !918
  br label %50, !dbg !931

50:                                               ; preds = %44, %37, %30
  %51 = phi ptr addrspace(271) [ %49, %44 ], [ %36, %37 ], [ %36, %30 ], !dbg !918
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !932
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !933
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !933
  %55 = getelementptr inbounds i32, ptr addrspace(271) %52, i32 %54, !dbg !918
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !918
  %57 = icmp slt i32 %9, %56, !dbg !934
  br i1 %57, label %70, label %58, !dbg !935

58:                                               ; preds = %50
  store i32 %9, ptr addrspace(271) %55, align 4, !dbg !936
  %59 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !938
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 592, !dbg !939
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 36, !dbg !940
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !940
  %63 = getelementptr inbounds i32, ptr addrspace(271) %60, i32 %62, !dbg !938
  store i32 400, ptr addrspace(271) %63, align 4, !dbg !941
  %64 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !942
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 36
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !943
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 128
  %68 = getelementptr inbounds i32, ptr addrspace(271) %67, i32 %66
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !944
  br label %70, !dbg !945

70:                                               ; preds = %58, %50
  %71 = phi i32 [ %69, %58 ], [ %56, %50 ], !dbg !944
    #dbg_value(i32 %71, !873, !DIExpression(), !884)
    #dbg_value(i32 0, !876, !DIExpression(), !884)
  %72 = urem i32 %71, 20000
  %73 = mul nuw nsw i32 %72, 17
  %74 = udiv i32 %73, 20000
  %75 = sub nuw nsw i32 17, %74
  %76 = sub nuw nsw i32 33, %74
  br label %77, !dbg !946

77:                                               ; preds = %70, %94
  %78 = phi i32 [ 0, %70 ], [ %97, %94 ]
    #dbg_value(i32 %78, !876, !DIExpression(), !884)
  %79 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !947
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !950
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !950
  %82 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %81, i32 %78, !dbg !951
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 560, !dbg !951
    #dbg_value(ptr addrspace(271) %83, !879, !DIExpression(), !884)
  %84 = mul nuw nsw i32 %78, 20000, !dbg !952
  %85 = add nuw nsw i32 %84, 20000, !dbg !954
  %86 = icmp slt i32 %71, %85, !dbg !955
  br i1 %86, label %89, label %87, !dbg !956

87:                                               ; preds = %77
  %88 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !957
  tail call void @HudSprite_Show(ptr noundef %88, i32 noundef 1) #7, !dbg !959
  tail call void @HudSprite_SetRect(ptr noundef %88, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !960
  tail call void @HudSprite_SetUv(ptr noundef %88, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !961
  br label %94, !dbg !962

89:                                               ; preds = %77
  %90 = icmp slt i32 %84, %71, !dbg !963
  %91 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !965
  br i1 %90, label %93, label %92, !dbg !966

92:                                               ; preds = %89
  tail call void @HudSprite_Show(ptr noundef %91, i32 noundef 0) #7, !dbg !967
  br label %94, !dbg !969

93:                                               ; preds = %89
    #dbg_value(i32 %74, !878, !DIExpression(), !884)
  tail call void @HudSprite_Show(ptr noundef %91, i32 noundef 1) #7, !dbg !970
  tail call void @HudSprite_SetRect(ptr noundef %91, i32 noundef 0, i32 noundef 14, i32 noundef %75, i32 noundef 17) #7, !dbg !972
  tail call void @HudSprite_SetUv(ptr noundef %91, i32 noundef 16, i32 noundef 30, i32 noundef %76, i32 noundef 33) #7, !dbg !973
  br label %94

94:                                               ; preds = %92, %93, %87
  %95 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !974
  %96 = shl nuw nsw i32 %78, 3, !dbg !975
  tail call void @HudSprite_Move(ptr noundef %95, i32 noundef %96, i32 noundef 0) #7, !dbg !976
  %97 = add nuw nsw i32 %78, 1, !dbg !977
    #dbg_value(i32 %97, !876, !DIExpression(), !884)
  %98 = icmp eq i32 %97, 5, !dbg !978
  br i1 %98, label %99, label %77, !dbg !979, !llvm.loop !980

99:                                               ; preds = %94, %122
  %100 = phi i32 [ %125, %122 ], [ 0, %94 ]
    #dbg_value(i32 %100, !876, !DIExpression(), !884)
  %101 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !983
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 4, !dbg !986
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 4, !dbg !986
  %104 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %103, i32 %100, !dbg !987
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 700, !dbg !987
    #dbg_value(ptr addrspace(271) %105, !879, !DIExpression(), !884)
  %106 = mul nuw nsw i32 %100, 20000, !dbg !988
  %107 = add nuw nsw i32 %106, 20000, !dbg !990
  %108 = icmp slt i32 %9, %107, !dbg !991
  br i1 %108, label %111, label %109, !dbg !992

109:                                              ; preds = %99
  %110 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !993
  tail call void @HudSprite_Show(ptr noundef %110, i32 noundef 1) #7, !dbg !995
  tail call void @HudSprite_SetRect(ptr noundef %110, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !996
  tail call void @HudSprite_SetUv(ptr noundef %110, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !997
  br label %122, !dbg !998

111:                                              ; preds = %99
  %112 = icmp slt i32 %106, %9, !dbg !999
  br i1 %112, label %115, label %113, !dbg !1001

113:                                              ; preds = %111
  %114 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1002
  tail call void @HudSprite_Show(ptr noundef %114, i32 noundef 0) #7, !dbg !1004
  br label %122, !dbg !1005

115:                                              ; preds = %111
  %116 = sub nsw i32 %9, %106, !dbg !1006
    #dbg_value(i32 %116, !878, !DIExpression(), !884)
  %117 = mul nuw nsw i32 %116, 17, !dbg !1008
  %118 = udiv i32 %117, 20000, !dbg !1009
    #dbg_value(i32 %118, !878, !DIExpression(), !884)
  %119 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1010
  tail call void @HudSprite_Show(ptr noundef %119, i32 noundef 1) #7, !dbg !1011
  %120 = sub nsw i32 17, %118, !dbg !1012
  tail call void @HudSprite_SetRect(ptr noundef %119, i32 noundef 0, i32 noundef 14, i32 noundef %120, i32 noundef 17) #7, !dbg !1013
  %121 = sub nsw i32 33, %118, !dbg !1014
  tail call void @HudSprite_SetUv(ptr noundef %119, i32 noundef 16, i32 noundef 30, i32 noundef %121, i32 noundef 33) #7, !dbg !1015
  br label %122

122:                                              ; preds = %113, %115, %109
  %123 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1016
  %124 = shl nuw nsw i32 %100, 3, !dbg !1017
  tail call void @HudSprite_Move(ptr noundef %123, i32 noundef %124, i32 noundef 0) #7, !dbg !1018
  %125 = add nuw nsw i32 %100, 1, !dbg !1019
    #dbg_value(i32 %125, !876, !DIExpression(), !884)
  %126 = icmp eq i32 %125, 5, !dbg !1020
  br i1 %126, label %127, label %99, !dbg !1021, !llvm.loop !1022

127:                                              ; preds = %122
  %128 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1025
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 600, !dbg !1027
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 36, !dbg !1028
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1028
  %132 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %129, i32 %131, !dbg !1025
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1029
  %134 = tail call i32 @Ramp_Step(ptr noundef %133) #7, !dbg !1030
  %135 = icmp ne i32 %134, 0, !dbg !1031
  %136 = icmp ne i32 %12, 0
  %137 = select i1 %135, i1 %136, i1 false, !dbg !1032
  br i1 %137, label %138, label %150, !dbg !1032

138:                                              ; preds = %127
  %139 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1033
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 600, !dbg !1036
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 36, !dbg !1037
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1037
  %143 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %140, i32 %142, !dbg !1033
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !1038
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1038
  %146 = fcmp oeq float %145, 0.000000e+00, !dbg !1039
  %147 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !1040
  br i1 %146, label %148, label %149, !dbg !1041

148:                                              ; preds = %138
  tail call void @Ramp_Start(ptr noundef %147, float noundef 0x3FD3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1042
  br label %150, !dbg !1044

149:                                              ; preds = %138
  tail call void @Ramp_Start(ptr noundef %147, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !1045
  br label %150

150:                                              ; preds = %148, %149, %127
  br label %151, !dbg !1047

151:                                              ; preds = %150, %180
  %152 = phi i32 [ %182, %180 ], [ 0, %150 ]
    #dbg_value(i32 %152, !876, !DIExpression(), !884)
  %153 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1048
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 4, !dbg !1051
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !1051
  %156 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %155, i32 %152, !dbg !1052
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 420, !dbg !1052
    #dbg_value(ptr addrspace(271) %157, !879, !DIExpression(), !884)
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1053
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 36, !dbg !1054
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1054
  %161 = getelementptr %struct.Ramp, ptr addrspace(271) %153, i32 %160, !dbg !1055
  %162 = getelementptr i8, ptr addrspace(271) %161, i32 616, !dbg !1056
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1056
  %164 = fmul float %163, 1.920000e+02, !dbg !1057
  %165 = fptoui float %164 to i8, !dbg !1058
  %166 = zext i8 %165 to i32, !dbg !1058
  tail call void @HudSprite_SetColor(ptr noundef %158, i32 noundef %166, i32 noundef 0, i32 noundef 0, i32 noundef 64) #7, !dbg !1059
  %167 = mul nuw nsw i32 %152, 20000, !dbg !1060
  %168 = add nuw nsw i32 %167, 20000, !dbg !1062
  %169 = icmp slt i32 %12, %168, !dbg !1063
  br i1 %169, label %171, label %170, !dbg !1064

170:                                              ; preds = %151
  tail call void @HudSprite_Show(ptr noundef %158, i32 noundef 1) #7, !dbg !1065
  tail call void @HudSprite_SetRect(ptr noundef %158, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !1067
  tail call void @HudSprite_SetUv(ptr noundef %158, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !1068
  br label %180, !dbg !1069

171:                                              ; preds = %151
  %172 = icmp slt i32 %167, %12, !dbg !1070
  br i1 %172, label %174, label %173, !dbg !1072

173:                                              ; preds = %171
  tail call void @HudSprite_Show(ptr noundef %158, i32 noundef 0) #7, !dbg !1073
  br label %180, !dbg !1075

174:                                              ; preds = %171
  %175 = sub nsw i32 %12, %167, !dbg !1076
    #dbg_value(i32 %175, !878, !DIExpression(), !884)
  %176 = mul nuw nsw i32 %175, 17, !dbg !1078
  %177 = udiv i32 %176, 20000, !dbg !1079
    #dbg_value(i32 %177, !878, !DIExpression(), !884)
  tail call void @HudSprite_Show(ptr noundef %158, i32 noundef 1) #7, !dbg !1080
  %178 = sub nsw i32 17, %177, !dbg !1081
  tail call void @HudSprite_SetRect(ptr noundef %158, i32 noundef 0, i32 noundef 14, i32 noundef %178, i32 noundef 17) #7, !dbg !1082
  %179 = sub nsw i32 33, %177, !dbg !1083
  tail call void @HudSprite_SetUv(ptr noundef %158, i32 noundef 16, i32 noundef 30, i32 noundef %179, i32 noundef 33) #7, !dbg !1084
  br label %180

180:                                              ; preds = %173, %174, %170
  %181 = shl nuw nsw i32 %152, 3, !dbg !1085
  tail call void @HudSprite_Move(ptr noundef %158, i32 noundef %181, i32 noundef 0) #7, !dbg !1086
  %182 = add nuw nsw i32 %152, 1, !dbg !1087
    #dbg_value(i32 %182, !876, !DIExpression(), !884)
  %183 = icmp eq i32 %182, 5, !dbg !1088
  br i1 %183, label %184, label %151, !dbg !1089, !llvm.loop !1090

184:                                              ; preds = %180
  ret void, !dbg !1092
}

; Function Attrs: noimplicitfloat
declare !dbg !1093 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateMaxPower() #0 !dbg !1094 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1102
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !1103
    #dbg_value(ptr addrspace(271) %2, !1096, !DIExpression(), !1104)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1105
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1105
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !1106
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1107
    #dbg_value(i32 %6, !1098, !DIExpression(), !1104)
    #dbg_value(i32 0, !1099, !DIExpression(), !1104)
  br label %7, !dbg !1108

7:                                                ; preds = %0, %30
  %8 = phi i32 [ 0, %0 ], [ %33, %30 ]
    #dbg_value(i32 %8, !1099, !DIExpression(), !1104)
  %9 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1109
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1112
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1112
  %12 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %11, i32 %8, !dbg !1113
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 840, !dbg !1113
    #dbg_value(ptr addrspace(271) %13, !1101, !DIExpression(), !1104)
  %14 = mul nuw nsw i32 %8, 6000, !dbg !1114
  %15 = add nuw nsw i32 %14, 6000, !dbg !1116
  %16 = icmp slt i32 %6, %15, !dbg !1117
  br i1 %16, label %19, label %17, !dbg !1118

17:                                               ; preds = %7
  %18 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1119
  tail call void @HudSprite_Show(ptr noundef %18, i32 noundef 1) #7, !dbg !1121
  tail call void @HudSprite_SetRect(ptr noundef %18, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !1122
  tail call void @HudSprite_SetUv(ptr noundef %18, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !1123
  br label %30, !dbg !1124

19:                                               ; preds = %7
  %20 = icmp slt i32 %14, %6, !dbg !1125
  br i1 %20, label %23, label %21, !dbg !1127

21:                                               ; preds = %19
  %22 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1128
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #7, !dbg !1130
  br label %30, !dbg !1131

23:                                               ; preds = %19
  %24 = sub nsw i32 %6, %14, !dbg !1132
  %25 = mul nuw nsw i32 %24, 17, !dbg !1134
  %26 = udiv i32 %25, 6000, !dbg !1135
    #dbg_value(i32 %26, !1100, !DIExpression(), !1104)
  %27 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1136
  tail call void @HudSprite_Show(ptr noundef %27, i32 noundef 1) #7, !dbg !1137
  %28 = sub nsw i32 17, %26, !dbg !1138
  tail call void @HudSprite_SetRect(ptr noundef %27, i32 noundef 0, i32 noundef 14, i32 noundef %28, i32 noundef 17) #7, !dbg !1139
  %29 = sub nsw i32 33, %26, !dbg !1140
  tail call void @HudSprite_SetUv(ptr noundef %27, i32 noundef 16, i32 noundef 30, i32 noundef %29, i32 noundef 33) #7, !dbg !1141
  br label %30

30:                                               ; preds = %21, %23, %17
  %31 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1142
  %32 = shl nuw nsw i32 %8, 3, !dbg !1143
  tail call void @HudSprite_Move(ptr noundef %31, i32 noundef %32, i32 noundef 0) #7, !dbg !1144
  %33 = add nuw nsw i32 %8, 1, !dbg !1145
    #dbg_value(i32 %33, !1099, !DIExpression(), !1104)
  %34 = icmp eq i32 %33, 5, !dbg !1146
  br i1 %34, label %35, label %7, !dbg !1147, !llvm.loop !1148

35:                                               ; preds = %30
  ret void, !dbg !1151
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateKiLamps() #0 !dbg !1152 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1162
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 136, !dbg !1163
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1164
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1164
  %5 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %2, i32 %4, !dbg !1165
    #dbg_value(ptr addrspace(271) %5, !1154, !DIExpression(), !1166)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184, !dbg !1167
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %6, i32 %4, !dbg !1168
    #dbg_value(ptr addrspace(271) %7, !1155, !DIExpression(), !1166)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 120, !dbg !1169
  %9 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %4, !dbg !1170
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1171
    #dbg_value(i32 %10, !1156, !DIExpression(), !1166)
    #dbg_value(i32 %10, !1157, !DIExpression(DW_OP_constu, 20000, DW_OP_div, DW_OP_stack_value), !1166)
  %11 = tail call ptr @Battle_GetWork() #7, !dbg !1172
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 6640, !dbg !1174
  %13 = load i64, ptr %12, align 8, !dbg !1174
  %14 = and i64 %13, 256, !dbg !1175
  %15 = icmp eq i64 %14, 0, !dbg !1176
  br i1 %15, label %22, label %16, !dbg !1177

16:                                               ; preds = %0
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1178
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1178
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1180
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !1180
  %21 = fcmp une float %18, %20, !dbg !1181
    #dbg_value(i32 poison, !1159, !DIExpression(), !1166)
  br i1 %21, label %75, label %26, !dbg !1182

22:                                               ; preds = %0
  %23 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1184
  %24 = tail call i32 @Ramp_Step(ptr noundef %23) #7, !dbg !1186
    #dbg_value(i32 %24, !1159, !DIExpression(), !1166)
  %25 = icmp eq i32 %24, 0, !dbg !1187
    #dbg_value(i32 poison, !1159, !DIExpression(), !1166)
  br i1 %25, label %75, label %26, !dbg !1188

26:                                               ; preds = %16, %22
  %27 = tail call ptr @Battle_GetWork() #7, !dbg !1189
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 6640, !dbg !1192
  %29 = load i64, ptr %28, align 8, !dbg !1192
  %30 = and i64 %29, 256, !dbg !1193
  %31 = icmp eq i64 %30, 0, !dbg !1194
  br i1 %31, label %32, label %42, !dbg !1195

32:                                               ; preds = %26
  %33 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1196
  %34 = tail call i32 @Ramp_Step(ptr noundef %33) #7, !dbg !1198
    #dbg_value(i32 %34, !1159, !DIExpression(), !1166)
  %35 = icmp eq i32 %34, 0, !dbg !1199
    #dbg_value(i32 poison, !1159, !DIExpression(), !1166)
  br i1 %35, label %42, label %36, !dbg !1201

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1202
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !1202
  %39 = fcmp oeq float %38, 0.000000e+00, !dbg !1205
  br i1 %39, label %40, label %41, !dbg !1206

40:                                               ; preds = %36
  tail call void @Ramp_Start(ptr noundef %33, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1207
  br label %42, !dbg !1209

41:                                               ; preds = %36
  tail call void @Ramp_Start(ptr noundef %33, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !1210
  br label %42

42:                                               ; preds = %26, %40, %41, %32
  %43 = icmp sgt i32 %10, 99999, !dbg !1212
  br i1 %43, label %44, label %75, !dbg !1214

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1215
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !1215
  %47 = fmul float %46, 1.280000e+02, !dbg !1217
  %48 = fptoui float %47 to i8, !dbg !1218
    #dbg_value(i8 %48, !1160, !DIExpression(), !1166)
    #dbg_value(i32 0, !1158, !DIExpression(), !1166)
  %49 = zext i8 %48 to i32
  %50 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1219
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !1222
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1222
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1820, !dbg !1223
    #dbg_value(ptr addrspace(271) %53, !1161, !DIExpression(), !1166)
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %54, i32 noundef 1) #7, !dbg !1225
  tail call void @HudSprite_SetColor(ptr noundef %54, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %49) #7, !dbg !1226
    #dbg_value(i32 1, !1158, !DIExpression(), !1166)
  %55 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1219
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !1222
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1222
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1848, !dbg !1227
    #dbg_value(ptr addrspace(271) %58, !1161, !DIExpression(), !1166)
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %59, i32 noundef 1) #7, !dbg !1225
  tail call void @HudSprite_SetColor(ptr noundef %59, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %49) #7, !dbg !1226
    #dbg_value(i32 2, !1158, !DIExpression(), !1166)
  %60 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1219
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !1222
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1222
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1876, !dbg !1228
    #dbg_value(ptr addrspace(271) %63, !1161, !DIExpression(), !1166)
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %64, i32 noundef 1) #7, !dbg !1225
  tail call void @HudSprite_SetColor(ptr noundef %64, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %49) #7, !dbg !1226
    #dbg_value(i32 3, !1158, !DIExpression(), !1166)
  %65 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1219
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1222
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1222
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1904, !dbg !1229
    #dbg_value(ptr addrspace(271) %68, !1161, !DIExpression(), !1166)
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %69, i32 noundef 1) #7, !dbg !1225
  tail call void @HudSprite_SetColor(ptr noundef %69, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %49) #7, !dbg !1226
    #dbg_value(i32 4, !1158, !DIExpression(), !1166)
  %70 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1219
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !1222
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !1222
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1932, !dbg !1230
    #dbg_value(ptr addrspace(271) %73, !1161, !DIExpression(), !1166)
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %74, i32 noundef 1) #7, !dbg !1225
  tail call void @HudSprite_SetColor(ptr noundef %74, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %49) #7, !dbg !1226
    #dbg_value(i32 5, !1158, !DIExpression(), !1166)
  br label %150, !dbg !1231

75:                                               ; preds = %16, %42, %22
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1232
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !1232
  %78 = fmul float %77, 1.280000e+02, !dbg !1233
  %79 = fptoui float %78 to i8, !dbg !1234
    #dbg_value(i8 %79, !1160, !DIExpression(), !1166)
    #dbg_value(i32 0, !1158, !DIExpression(), !1166)
  %80 = zext i8 %79 to i32
  %81 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !1238
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !1238
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1820, !dbg !1239
    #dbg_value(ptr addrspace(271) %84, !1161, !DIExpression(), !1166)
  %85 = add i32 %10, -20000, !dbg !1240
  %86 = icmp ult i32 %85, 20000, !dbg !1240
  %87 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1242
  br i1 %86, label %88, label %93, !dbg !1243

88:                                               ; preds = %75
  tail call void @HudSprite_Show(ptr noundef %87, i32 noundef 1) #7, !dbg !1244
  tail call void @HudSprite_SetColor(ptr noundef %87, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %80) #7, !dbg !1246
    #dbg_value(i32 1, !1158, !DIExpression(), !1166)
  %89 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !1238
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !1238
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 1848, !dbg !1247
    #dbg_value(ptr addrspace(271) %92, !1161, !DIExpression(), !1166)
  br label %106, !dbg !1248

93:                                               ; preds = %75
  tail call void @HudSprite_Show(ptr noundef %87, i32 noundef 0) #7, !dbg !1249
    #dbg_value(i32 1, !1158, !DIExpression(), !1166)
  %94 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !1238
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !1238
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 1848, !dbg !1251
    #dbg_value(ptr addrspace(271) %97, !1161, !DIExpression(), !1166)
  %98 = add i32 %10, -40000, !dbg !1252
  %99 = icmp ult i32 %98, 20000, !dbg !1252
  br i1 %99, label %100, label %106, !dbg !1253

100:                                              ; preds = %93
  %101 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1254
  tail call void @HudSprite_Show(ptr noundef %101, i32 noundef 1) #7, !dbg !1244
  tail call void @HudSprite_SetColor(ptr noundef %101, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %80) #7, !dbg !1246
    #dbg_value(i32 2, !1158, !DIExpression(), !1166)
  %102 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !1238
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1238
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 1876, !dbg !1255
    #dbg_value(ptr addrspace(271) %105, !1161, !DIExpression(), !1166)
  br label %121, !dbg !1256

106:                                              ; preds = %93, %88
  %107 = phi ptr addrspace(271) [ %92, %88 ], [ %97, %93 ]
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !1257
  tail call void @HudSprite_Show(ptr noundef %108, i32 noundef 0) #7, !dbg !1249
    #dbg_value(i32 2, !1158, !DIExpression(), !1166)
  %109 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 4, !dbg !1238
  %111 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !1238
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 1876, !dbg !1258
    #dbg_value(ptr addrspace(271) %112, !1161, !DIExpression(), !1166)
  %113 = add i32 %10, -60000, !dbg !1259
  %114 = icmp ult i32 %113, 20000, !dbg !1259
  br i1 %114, label %115, label %121, !dbg !1260

115:                                              ; preds = %106
  %116 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !1254
  tail call void @HudSprite_Show(ptr noundef %116, i32 noundef 1) #7, !dbg !1244
  tail call void @HudSprite_SetColor(ptr noundef %116, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %80) #7, !dbg !1246
    #dbg_value(i32 3, !1158, !DIExpression(), !1166)
  %117 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !1238
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !1238
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 1904, !dbg !1261
    #dbg_value(ptr addrspace(271) %120, !1161, !DIExpression(), !1166)
  br label %136, !dbg !1262

121:                                              ; preds = %106, %100
  %122 = phi ptr addrspace(271) [ %105, %100 ], [ %112, %106 ]
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !1257
  tail call void @HudSprite_Show(ptr noundef %123, i32 noundef 0) #7, !dbg !1249
    #dbg_value(i32 3, !1158, !DIExpression(), !1166)
  %124 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 4, !dbg !1238
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !1238
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1904, !dbg !1263
    #dbg_value(ptr addrspace(271) %127, !1161, !DIExpression(), !1166)
  %128 = add i32 %10, -80000, !dbg !1264
  %129 = icmp ult i32 %128, 20000, !dbg !1264
  br i1 %129, label %130, label %136, !dbg !1265

130:                                              ; preds = %121
  %131 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1254
  tail call void @HudSprite_Show(ptr noundef %131, i32 noundef 1) #7, !dbg !1244
  tail call void @HudSprite_SetColor(ptr noundef %131, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %80) #7, !dbg !1246
    #dbg_value(i32 4, !1158, !DIExpression(), !1166)
  %132 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !1238
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !1238
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 1932, !dbg !1266
    #dbg_value(ptr addrspace(271) %135, !1161, !DIExpression(), !1166)
  br label %145, !dbg !1267

136:                                              ; preds = %121, %115
  %137 = phi ptr addrspace(271) [ %120, %115 ], [ %127, %121 ]
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !1257
  tail call void @HudSprite_Show(ptr noundef %138, i32 noundef 0) #7, !dbg !1249
    #dbg_value(i32 4, !1158, !DIExpression(), !1166)
  %139 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1235
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 4, !dbg !1238
  %141 = load ptr addrspace(271), ptr addrspace(271) %140, align 4, !dbg !1238
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 1932, !dbg !1268
    #dbg_value(ptr addrspace(271) %142, !1161, !DIExpression(), !1166)
  %143 = add i32 %10, -100000, !dbg !1269
  %144 = icmp ult i32 %143, 20000, !dbg !1269
  br i1 %144, label %148, label %145, !dbg !1270

145:                                              ; preds = %130, %136
  %146 = phi ptr addrspace(271) [ %135, %130 ], [ %142, %136 ]
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !1257
  tail call void @HudSprite_Show(ptr noundef %147, i32 noundef 0) #7, !dbg !1249
  br label %150

148:                                              ; preds = %136
  %149 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !1254
  tail call void @HudSprite_Show(ptr noundef %149, i32 noundef 1) #7, !dbg !1244
  tail call void @HudSprite_SetColor(ptr noundef %149, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %80) #7, !dbg !1246
  br label %150, !dbg !1271

150:                                              ; preds = %145, %148, %44
  ret void, !dbg !1231
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateMaxPowerLamps(ptr noundef %0) #0 !dbg !1272 {
    #dbg_value(ptr %0, !1274, !DIExpression(), !1281)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1282
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !1283
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !1284
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1284
  %6 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %5, !dbg !1282
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1285
    #dbg_value(i32 %7, !1275, !DIExpression(), !1281)
  %8 = getelementptr %struct.Ramp, ptr addrspace(271) %2, i32 %5, !dbg !1286
    #dbg_value(ptr addrspace(271) %8, !1276, !DIExpression(), !1281)
  tail call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #7, !dbg !1287
    #dbg_value(i32 %7, !1277, !DIExpression(DW_OP_constu, 6000, DW_OP_div, DW_OP_stack_value), !1281)
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 200, !dbg !1288
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1288
  %11 = fmul float %10, 0x3FE9999980000000, !dbg !1289
  %12 = fmul float %11, 1.280000e+02, !dbg !1290
  %13 = fptoui float %12 to i8, !dbg !1291
    #dbg_value(i8 %13, !1279, !DIExpression(), !1281)
    #dbg_value(i32 0, !1278, !DIExpression(), !1281)
  %14 = zext i8 %13 to i32
  %15 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !1295
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1295
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1960, !dbg !1296
    #dbg_value(ptr addrspace(271) %18, !1280, !DIExpression(), !1281)
  %19 = icmp sgt i32 %7, 5999, !dbg !1297
  %20 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1299
  br i1 %19, label %26, label %21, !dbg !1300

21:                                               ; preds = %1
  tail call void @HudSprite_Show(ptr noundef %20, i32 noundef 0) #7, !dbg !1301
    #dbg_value(i32 1, !1278, !DIExpression(), !1281)
  %22 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !1295
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1295
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1988, !dbg !1303
    #dbg_value(ptr addrspace(271) %25, !1280, !DIExpression(), !1281)
  br label %37, !dbg !1304

26:                                               ; preds = %1
  tail call void @HudSprite_Show(ptr noundef %20, i32 noundef 1) #7, !dbg !1305
  tail call void @HudSprite_SetColor(ptr noundef %20, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %14) #7, !dbg !1307
  %27 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1308
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1309
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1309
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1820, !dbg !1308
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1310
  tail call void @HudSprite_Show(ptr noundef %31, i32 noundef 0) #7, !dbg !1311
    #dbg_value(i32 1, !1278, !DIExpression(), !1281)
  %32 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !1295
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1295
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1988, !dbg !1312
    #dbg_value(ptr addrspace(271) %35, !1280, !DIExpression(), !1281)
  %36 = icmp samesign ugt i32 %7, 11999, !dbg !1313
  br i1 %36, label %44, label %37, !dbg !1314

37:                                               ; preds = %26, %21
  %38 = phi ptr addrspace(271) [ %25, %21 ], [ %35, %26 ]
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1315
  tail call void @HudSprite_Show(ptr noundef %39, i32 noundef 0) #7, !dbg !1301
    #dbg_value(i32 2, !1278, !DIExpression(), !1281)
  %40 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !1295
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1295
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 2016, !dbg !1316
    #dbg_value(ptr addrspace(271) %43, !1280, !DIExpression(), !1281)
  br label %56, !dbg !1317

44:                                               ; preds = %26
  %45 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1318
  tail call void @HudSprite_Show(ptr noundef %45, i32 noundef 1) #7, !dbg !1305
  tail call void @HudSprite_SetColor(ptr noundef %45, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %14) #7, !dbg !1307
  %46 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1308
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !1309
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !1309
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1848, !dbg !1308
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1310
  tail call void @HudSprite_Show(ptr noundef %50, i32 noundef 0) #7, !dbg !1311
    #dbg_value(i32 2, !1278, !DIExpression(), !1281)
  %51 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !1295
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1295
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 2016, !dbg !1319
    #dbg_value(ptr addrspace(271) %54, !1280, !DIExpression(), !1281)
  %55 = icmp samesign ugt i32 %7, 17999, !dbg !1320
  br i1 %55, label %63, label %56, !dbg !1321

56:                                               ; preds = %44, %37
  %57 = phi ptr addrspace(271) [ %43, %37 ], [ %54, %44 ]
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1315
  tail call void @HudSprite_Show(ptr noundef %58, i32 noundef 0) #7, !dbg !1301
    #dbg_value(i32 3, !1278, !DIExpression(), !1281)
  %59 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1295
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1295
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 2044, !dbg !1322
    #dbg_value(ptr addrspace(271) %62, !1280, !DIExpression(), !1281)
  br label %75, !dbg !1323

63:                                               ; preds = %44
  %64 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1318
  tail call void @HudSprite_Show(ptr noundef %64, i32 noundef 1) #7, !dbg !1305
  tail call void @HudSprite_SetColor(ptr noundef %64, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %14) #7, !dbg !1307
  %65 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1308
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1309
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1309
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1876, !dbg !1308
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1310
  tail call void @HudSprite_Show(ptr noundef %69, i32 noundef 0) #7, !dbg !1311
    #dbg_value(i32 3, !1278, !DIExpression(), !1281)
  %70 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !1295
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !1295
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 2044, !dbg !1324
    #dbg_value(ptr addrspace(271) %73, !1280, !DIExpression(), !1281)
  %74 = icmp samesign ugt i32 %7, 23999, !dbg !1325
  br i1 %74, label %78, label %75, !dbg !1326

75:                                               ; preds = %63, %56
  %76 = phi ptr addrspace(271) [ %62, %56 ], [ %73, %63 ]
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1315
  tail call void @HudSprite_Show(ptr noundef %77, i32 noundef 0) #7, !dbg !1301
    #dbg_value(i32 4, !1278, !DIExpression(), !1281)
    #dbg_value(ptr addrspace(271) %97, !1280, !DIExpression(), !1281)
  br label %92, !dbg !1327

78:                                               ; preds = %63
  %79 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1318
  tail call void @HudSprite_Show(ptr noundef %79, i32 noundef 1) #7, !dbg !1305
  tail call void @HudSprite_SetColor(ptr noundef %79, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %14) #7, !dbg !1307
  %80 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1308
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !1309
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1309
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 1904, !dbg !1308
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1310
  tail call void @HudSprite_Show(ptr noundef %84, i32 noundef 0) #7, !dbg !1311
    #dbg_value(i32 4, !1278, !DIExpression(), !1281)
  %85 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1292
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 4, !dbg !1295
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !1295
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2072, !dbg !1328
    #dbg_value(ptr addrspace(271) %88, !1280, !DIExpression(), !1281)
  %89 = icmp samesign ugt i32 %7, 29999, !dbg !1329
  br i1 %89, label %90, label %98, !dbg !1330

90:                                               ; preds = %78
  %91 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !1318
  tail call void @HudSprite_Show(ptr noundef %91, i32 noundef 1) #7, !dbg !1305
  tail call void @HudSprite_SetColor(ptr noundef %91, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %14) #7, !dbg !1307
  br label %92, !dbg !1331

92:                                               ; preds = %90, %75
  %93 = phi i32 [ 2072, %75 ], [ 1932, %90 ]
  %94 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1332
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !1332
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !1332
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 %93, !dbg !1332
  br label %98, !dbg !1299

98:                                               ; preds = %92, %78
  %99 = phi ptr addrspace(271) [ %88, %78 ], [ %97, %92 ]
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1299
  tail call void @HudSprite_Show(ptr noundef %100, i32 noundef 0) #7, !dbg !1299
    #dbg_value(i32 5, !1278, !DIExpression(), !1281)
  ret void, !dbg !1333
}

; Function Attrs: noimplicitfloat
declare !dbg !1334 dso_local void @HudNode_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateBlast() #0 !dbg !1337 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1348
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 240, !dbg !1349
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1350
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1350
  %5 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %2, i32 %4, !dbg !1351
    #dbg_value(ptr addrspace(271) %5, !1339, !DIExpression(), !1352)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 112, !dbg !1353
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %4, !dbg !1354
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1355
    #dbg_value(i32 %8, !1340, !DIExpression(), !1352)
  %9 = load i32, ptr @sHudMiniWho, align 4, !dbg !1356
  %10 = icmp sgt i32 %9, -1, !dbg !1357
  br i1 %10, label %13, label %11, !dbg !1358

11:                                               ; preds = %0
  %12 = tail call i32 @Port_HudFighter(i32 noundef %4) #7, !dbg !1359
  br label %13, !dbg !1356

13:                                               ; preds = %0, %11
  %14 = phi i32 [ %12, %11 ], [ %9, %0 ], !dbg !1356
  %15 = tail call i32 @BtlSide_GetBlastMax(i32 noundef %14) #7, !dbg !1360
    #dbg_value(i32 %15, !1344, !DIExpression(), !1352)
  %16 = sdiv i32 %8, 100000, !dbg !1361
  %17 = srem i32 %8, 100000, !dbg !1362
    #dbg_value(i32 %16, !1346, !DIExpression(), !1352)
  %18 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1363
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1364
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1364
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 980, !dbg !1365
    #dbg_value(ptr addrspace(271) %21, !1345, !DIExpression(), !1352)
  %22 = tail call i32 @llvm.umin.i32(i32 %16, i32 7), !dbg !1366
    #dbg_value(i32 %22, !1346, !DIExpression(), !1352)
  %23 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1368
  tail call void @HudSprite_SetRect(ptr noundef %23, i32 noundef -32, i32 noundef 0, i32 noundef 0, i32 noundef 32) #7, !dbg !1369
  %24 = zext nneg i32 %22 to i64, !dbg !1370
  %25 = getelementptr inbounds nuw [4 x i16], ptr @__const.HudGauge_UpdateBlast.tbl, i64 %24, !dbg !1370
  %26 = load i16, ptr %25, align 8, !dbg !1370
  %27 = zext i16 %26 to i32, !dbg !1370
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 2, !dbg !1371
  %29 = load i16, ptr %28, align 2, !dbg !1371
  %30 = zext i16 %29 to i32, !dbg !1371
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1372
  %32 = load i16, ptr %31, align 4, !dbg !1372
  %33 = zext i16 %32 to i32, !dbg !1372
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 6, !dbg !1373
  %35 = load i16, ptr %34, align 2, !dbg !1373
  %36 = zext i16 %35 to i32, !dbg !1373
  tail call void @HudSprite_SetUv(ptr noundef %23, i32 noundef %27, i32 noundef %30, i32 noundef %33, i32 noundef %36) #7, !dbg !1374
  tail call void @HudSprite_Move(ptr noundef %23, i32 noundef 10, i32 noundef -16) #7, !dbg !1375
  %37 = tail call ptr @Battle_GetWork() #7, !dbg !1376
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 6640, !dbg !1378
  %39 = load i64, ptr %38, align 8, !dbg !1378
  %40 = and i64 %39, 256, !dbg !1379
  %41 = icmp eq i64 %40, 0, !dbg !1380
  br i1 %41, label %42, label %57, !dbg !1381

42:                                               ; preds = %13
  %43 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1382
  %44 = tail call i32 @Ramp_Step(ptr noundef %43) #7, !dbg !1384
    #dbg_value(i32 %44, !1347, !DIExpression(), !1352)
  %45 = icmp eq i32 %44, 0, !dbg !1385
    #dbg_value(i32 poison, !1347, !DIExpression(), !1352)
  br i1 %45, label %57, label %46, !dbg !1387

46:                                               ; preds = %42
  %47 = icmp slt i32 %8, %15, !dbg !1388
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1391
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !1391
  br i1 %47, label %54, label %50, !dbg !1392

50:                                               ; preds = %46
  %51 = fcmp oeq float %49, 0.000000e+00, !dbg !1393
  br i1 %51, label %52, label %53, !dbg !1396

52:                                               ; preds = %50
  tail call void @Ramp_Start(ptr noundef %43, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1397
  br label %57, !dbg !1399

53:                                               ; preds = %50
  tail call void @Ramp_Start(ptr noundef %43, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !1400
  br label %57

54:                                               ; preds = %46
  %55 = fcmp oeq float %49, 1.000000e+00, !dbg !1402
  br i1 %55, label %56, label %57, !dbg !1404

56:                                               ; preds = %54
  tail call void @Ramp_Start(ptr noundef %43, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !1405
  br label %57, !dbg !1407

57:                                               ; preds = %13, %53, %52, %56, %54, %42
  %58 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1408
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1409
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !1409
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2100, !dbg !1410
    #dbg_value(ptr addrspace(271) %61, !1345, !DIExpression(), !1352)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1411
  tail call void @HudSprite_SetRect(ptr noundef %62, i32 noundef -32, i32 noundef 0, i32 noundef 0, i32 noundef 32) #7, !dbg !1412
  tail call void @HudSprite_SetUv(ptr noundef %62, i32 noundef %27, i32 noundef %30, i32 noundef %33, i32 noundef %36) #7, !dbg !1413
  tail call void @HudSprite_Move(ptr noundef %62, i32 noundef 10, i32 noundef -16) #7, !dbg !1414
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1415
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !1415
  %65 = fcmp ogt float %64, 0.000000e+00, !dbg !1417
  %66 = zext i1 %65 to i32
  tail call void @HudSprite_Show(ptr noundef %62, i32 noundef %66) #7, !dbg !1418
  %67 = load float, ptr addrspace(271) %63, align 4, !dbg !1419
  %68 = fmul float %67, 1.280000e+02, !dbg !1420
  %69 = fptoui float %68 to i8, !dbg !1421
  %70 = zext i8 %69 to i32, !dbg !1421
  tail call void @HudSprite_SetColor(ptr noundef %62, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %70) #7, !dbg !1422
    #dbg_value(i32 %17, !1346, !DIExpression(), !1352)
  %71 = mul nsw i32 %17, 25, !dbg !1423
  %72 = udiv i32 %71, 100000, !dbg !1424
    #dbg_value(i32 %72, !1346, !DIExpression(), !1352)
  %73 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1425
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !1426
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !1426
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1036, !dbg !1427
    #dbg_value(ptr addrspace(271) %76, !1345, !DIExpression(), !1352)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1428
  %78 = add nuw nsw i32 %72, 26, !dbg !1429
  tail call void @HudSprite_SetRect(ptr noundef %77, i32 noundef %72, i32 noundef %78, i32 noundef 0, i32 noundef 6) #7, !dbg !1430
  tail call void @HudSprite_Move(ptr noundef %77, i32 noundef 5, i32 noundef 3) #7, !dbg !1431
  %79 = icmp slt i32 %8, %15, !dbg !1432
  %80 = zext i1 %79 to i32, !dbg !1434
  %81 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1435
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !1435
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !1435
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1008, !dbg !1435
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1435
  tail call void @HudSprite_Show(ptr noundef %85, i32 noundef %80) #7, !dbg !1435
  %86 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1435
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 4, !dbg !1435
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !1435
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1064, !dbg !1435
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1435
  tail call void @HudSprite_Show(ptr noundef %90, i32 noundef %80) #7, !dbg !1435
  %91 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1435
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !1435
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !1435
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 1036, !dbg !1435
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1435
  tail call void @HudSprite_Show(ptr noundef %95, i32 noundef %80) #7, !dbg !1435
  %96 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1436
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !1437
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !1437
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 1344, !dbg !1438
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1439
  tail call void @HudSprite_Show(ptr noundef %100, i32 noundef %80) #7, !dbg !1439
  ret void, !dbg !1441
}

; Function Attrs: noimplicitfloat
declare !dbg !1442 dso_local i32 @BtlSide_GetBlastMax(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateStatIcons() #0 !dbg !1443 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1467
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1468
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1469
    #dbg_value(i32 %3, !1445, !DIExpression(), !1470)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 288, !dbg !1471
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %3, !dbg !1472
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1473
    #dbg_value(i32 %6, !1446, !DIExpression(), !1470)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 296, !dbg !1474
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %3, !dbg !1475
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1476
    #dbg_value(i32 %9, !1447, !DIExpression(), !1470)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !1477
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %3, !dbg !1478
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1479
    #dbg_value(i32 %12, !1448, !DIExpression(), !1470)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 432, !dbg !1480
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %3, !dbg !1481
    #dbg_value(ptr addrspace(271) %14, !1449, !DIExpression(), !1470)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 320, !dbg !1482
  %16 = getelementptr inbounds [4 x i32], ptr addrspace(271) %15, i32 %3, !dbg !1483
    #dbg_value(ptr addrspace(271) %16, !1450, !DIExpression(), !1470)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 384, !dbg !1484
  %18 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %17, i32 %3, !dbg !1485
    #dbg_value(ptr addrspace(271) %18, !1451, !DIExpression(), !1470)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1486
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1486
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1204, !dbg !1487
    #dbg_value(ptr addrspace(271) %21, !1452, !DIExpression(), !1470)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1092, !dbg !1488
    #dbg_value(ptr addrspace(271) %22, !1453, !DIExpression(), !1470)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1372, !dbg !1489
    #dbg_value(ptr addrspace(271) %23, !1454, !DIExpression(), !1470)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 352, !dbg !1490
  %25 = getelementptr inbounds [4 x i32], ptr addrspace(271) %24, i32 %3, !dbg !1491
    #dbg_value(ptr addrspace(271) %25, !1458, !DIExpression(), !1470)
  %26 = xor i32 %12, %6, !dbg !1492
  %27 = and i32 %26, %12, !dbg !1493
    #dbg_value(i32 %27, !1459, !DIExpression(), !1470)
  %28 = and i32 %26, %6, !dbg !1494
    #dbg_value(i32 %28, !1460, !DIExpression(), !1470)
  %29 = and i32 %12, %6, !dbg !1495
    #dbg_value(i32 %29, !1461, !DIExpression(), !1470)
  %30 = load i32, ptr addrspace(271) %14, align 4, !dbg !1496
  switch i32 %30, label %41 [
    i32 0, label %31
    i32 5, label %167
    i32 1, label %42
    i32 2, label %108
    i32 3, label %112
    i32 4, label %163
  ], !dbg !1498

31:                                               ; preds = %0
  %32 = icmp eq i32 %27, 0, !dbg !1499
  br i1 %32, label %37, label %33, !dbg !1502

33:                                               ; preds = %31
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !1503
  %34 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1505
  tail call void @Ramp_Start(ptr noundef %34, float noundef 0x3FC9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !1507
  %35 = load i32, ptr addrspace(271) %14, align 4, !dbg !1508
  %36 = add nsw i32 %35, 1, !dbg !1509
  store i32 %36, ptr addrspace(271) %14, align 4, !dbg !1510
  br label %42, !dbg !1511

37:                                               ; preds = %31
  %38 = icmp eq i32 %28, 0, !dbg !1512
  br i1 %38, label %40, label %39, !dbg !1514

39:                                               ; preds = %37
  store i32 2, ptr addrspace(271) %14, align 4, !dbg !1515
  br label %108, !dbg !1517

40:                                               ; preds = %37
  store i32 -1, ptr addrspace(271) %14, align 4, !dbg !1518
  br label %41, !dbg !1520

41:                                               ; preds = %0, %40
  br label %233, !dbg !1521

42:                                               ; preds = %0, %33
  %43 = tail call ptr @Battle_GetWork() #7, !dbg !1522
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 6640, !dbg !1524
  %45 = load i64, ptr %44, align 8, !dbg !1524
  %46 = and i64 %45, 256, !dbg !1525
  %47 = icmp eq i64 %46, 0, !dbg !1526
  br i1 %47, label %48, label %52, !dbg !1527

48:                                               ; preds = %42
  %49 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1528
  %50 = tail call i32 @Ramp_Step(ptr noundef %49) #7, !dbg !1530
    #dbg_value(i32 %50, !1462, !DIExpression(), !1470)
  %51 = icmp eq i32 %50, 0, !dbg !1531
  br label %52, !dbg !1533

52:                                               ; preds = %42, %48
  %53 = phi i1 [ %51, %48 ], [ true, %42 ], !dbg !1534
    #dbg_value(i32 poison, !1462, !DIExpression(), !1470)
    #dbg_value(i32 0, !1463, !DIExpression(), !1470)
    #dbg_value(ptr addrspace(271) %21, !1452, !DIExpression(), !1470)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16
  br label %55, !dbg !1535

55:                                               ; preds = %52, %95
  %56 = phi ptr addrspace(271) [ %21, %52 ], [ %104, %95 ]
  %57 = phi i32 [ 0, %52 ], [ %105, %95 ]
    #dbg_value(ptr addrspace(271) %56, !1452, !DIExpression(), !1470)
    #dbg_value(i32 %57, !1463, !DIExpression(), !1470)
  %58 = shl nuw nsw i32 1, %57, !dbg !1536
  %59 = and i32 %58, %9, !dbg !1539
  %60 = icmp eq i32 %59, 0, !dbg !1540
  %61 = select i1 %60, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @__const.HudGauge_UpdateStatIcons.col, i64 4) to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @__const.HudGauge_UpdateStatIcons.col to ptr addrspace(271)), !dbg !1541
    #dbg_value(ptr addrspace(271) %61, !1465, !DIExpression(), !1470)
  %62 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1542
  %63 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1543
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !1544
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1543
  %66 = add nuw nsw i32 %57, 19, !dbg !1545
  tail call void @HudSprite_InitTex(ptr noundef %62, ptr noundef %65, i32 noundef %66, i32 noundef 0) #7, !dbg !1546
  %67 = and i32 %58, %27, !dbg !1547
  %68 = icmp eq i32 %67, 0, !dbg !1549
  br i1 %68, label %83, label %69, !dbg !1550

69:                                               ; preds = %55
  tail call void @HudSprite_Show(ptr noundef %62, i32 noundef 1) #7, !dbg !1551
  %70 = load i8, ptr addrspace(271) %61, align 1, !dbg !1553
  %71 = zext i8 %70 to i32, !dbg !1553
  %72 = select i1 %60, i32 64, i32 128, !dbg !1554
  %73 = load float, ptr addrspace(271) %54, align 4, !dbg !1555
  %74 = fmul float %73, 1.280000e+02, !dbg !1556
  %75 = fptoui float %74 to i8, !dbg !1557
  %76 = zext i8 %75 to i32, !dbg !1557
  tail call void @HudSprite_SetColor(ptr noundef %62, i32 noundef %71, i32 noundef %72, i32 noundef %72, i32 noundef %76) #7, !dbg !1558
  %77 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %57, !dbg !1559
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1560
  tail call void @HudSprite_Show(ptr noundef %78, i32 noundef 1) #7, !dbg !1561
  %79 = load float, ptr addrspace(271) %54, align 4, !dbg !1562
  %80 = fmul float %79, 1.280000e+02, !dbg !1563
  %81 = fptoui float %80 to i8, !dbg !1564
  %82 = zext i8 %81 to i32, !dbg !1564
  tail call void @HudSprite_SetColor(ptr noundef %78, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %82) #7, !dbg !1565
  br label %95, !dbg !1566

83:                                               ; preds = %55
  %84 = and i32 %58, %12, !dbg !1567
  %85 = icmp eq i32 %84, 0, !dbg !1569
  br i1 %85, label %92, label %86, !dbg !1570

86:                                               ; preds = %83
  tail call void @HudSprite_Show(ptr noundef %62, i32 noundef 1) #7, !dbg !1571
  %87 = load i8, ptr addrspace(271) %61, align 1, !dbg !1573
  %88 = zext i8 %87 to i32, !dbg !1573
  %89 = select i1 %60, i32 64, i32 128, !dbg !1574
  tail call void @HudSprite_SetColor(ptr noundef %62, i32 noundef %88, i32 noundef %89, i32 noundef %89, i32 noundef 128) #7, !dbg !1575
  %90 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %57, !dbg !1576
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1577
  tail call void @HudSprite_Show(ptr noundef %91, i32 noundef 1) #7, !dbg !1578
  tail call void @HudSprite_SetColor(ptr noundef %91, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !1579
  br label %95, !dbg !1580

92:                                               ; preds = %83
  tail call void @HudSprite_Show(ptr noundef %62, i32 noundef 0) #7, !dbg !1581
  %93 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %57, !dbg !1583
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !1584
  tail call void @HudSprite_Show(ptr noundef %94, i32 noundef 0) #7, !dbg !1585
  br label %95

95:                                               ; preds = %86, %92, %69
  %96 = phi i32 [ 1, %86 ], [ 0, %92 ], [ 0, %69 ]
  %97 = phi ptr [ %91, %86 ], [ %94, %92 ], [ %78, %69 ], !dbg !1586
  %98 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %23, i32 %57, !dbg !1587
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !1587
  tail call void @HudSprite_Show(ptr noundef %99, i32 noundef %96) #7, !dbg !1587
  tail call void @HudSprite_Move(ptr noundef %62, i32 noundef 5, i32 noundef -5) #7, !dbg !1588
  %100 = getelementptr inbounds nuw i32, ptr addrspace(271) %25, i32 %57, !dbg !1589
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1589
  tail call void @HudSprite_Move(ptr noundef %62, i32 noundef %101, i32 noundef 0) #7, !dbg !1590
  tail call void @HudSprite_SetRect(ptr noundef %97, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !1591
  tail call void @HudSprite_SetUv(ptr noundef %97, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !1592
  tail call void @HudSprite_Move(ptr noundef %97, i32 noundef 102, i32 noundef 24) #7, !dbg !1593
  %102 = load i32, ptr addrspace(271) %100, align 4, !dbg !1594
  tail call void @HudSprite_Move(ptr noundef %97, i32 noundef %102, i32 noundef 0) #7, !dbg !1595
  tail call void @HudSprite_SetRect(ptr noundef %99, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !1596
  tail call void @HudSprite_SetUv(ptr noundef %99, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !1597
  tail call void @HudSprite_Move(ptr noundef %99, i32 noundef 102, i32 noundef 24) #7, !dbg !1598
  %103 = load i32, ptr addrspace(271) %100, align 4, !dbg !1599
  tail call void @HudSprite_Move(ptr noundef %99, i32 noundef %103, i32 noundef 0) #7, !dbg !1600
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 28, !dbg !1601
    #dbg_value(ptr addrspace(271) %104, !1452, !DIExpression(), !1470)
  %105 = add nuw nsw i32 %57, 1, !dbg !1602
    #dbg_value(i32 %105, !1463, !DIExpression(), !1470)
  %106 = icmp eq i32 %105, 4, !dbg !1603
  br i1 %106, label %107, label %55, !dbg !1604, !llvm.loop !1605

107:                                              ; preds = %95
  br i1 %53, label %263, label %258, !dbg !1608

108:                                              ; preds = %0, %39
  %109 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1609
  tail call void @Ramp_Start(ptr noundef %109, float noundef 0x3FD3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1610
  %110 = load i32, ptr addrspace(271) %14, align 4, !dbg !1611
  %111 = add nsw i32 %110, 1, !dbg !1612
  store i32 %111, ptr addrspace(271) %14, align 4, !dbg !1613
  br label %112, !dbg !1614

112:                                              ; preds = %0, %108
  %113 = tail call ptr @Battle_GetWork() #7, !dbg !1615
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 6640, !dbg !1617
  %115 = load i64, ptr %114, align 8, !dbg !1617
  %116 = and i64 %115, 256, !dbg !1618
  %117 = icmp eq i64 %116, 0, !dbg !1619
  br i1 %117, label %118, label %122, !dbg !1620

118:                                              ; preds = %112
  %119 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1621
  %120 = tail call i32 @Ramp_Step(ptr noundef %119) #7, !dbg !1623
    #dbg_value(i32 %120, !1462, !DIExpression(), !1470)
  %121 = icmp eq i32 %120, 0, !dbg !1624
  br label %122, !dbg !1626

122:                                              ; preds = %112, %118
  %123 = phi i1 [ %121, %118 ], [ true, %112 ], !dbg !1627
    #dbg_value(i32 poison, !1462, !DIExpression(), !1470)
    #dbg_value(i32 0, !1463, !DIExpression(), !1470)
    #dbg_value(ptr addrspace(271) %21, !1452, !DIExpression(), !1470)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16
  br label %125, !dbg !1628

125:                                              ; preds = %122, %125
  %126 = phi ptr addrspace(271) [ %21, %122 ], [ %157, %125 ]
  %127 = phi i32 [ 0, %122 ], [ %158, %125 ]
    #dbg_value(ptr addrspace(271) %126, !1452, !DIExpression(), !1470)
    #dbg_value(i32 %127, !1463, !DIExpression(), !1470)
  %128 = shl nuw nsw i32 1, %127, !dbg !1629
  %129 = and i32 %128, %9, !dbg !1632
  %130 = icmp eq i32 %129, 0, !dbg !1633
    #dbg_value(ptr addrspace(271) poison, !1465, !DIExpression(), !1470)
  %131 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1634
  %132 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1635
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !1636
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !1635
  %135 = add nuw nsw i32 %127, 19, !dbg !1637
  tail call void @HudSprite_InitTex(ptr noundef %131, ptr noundef %134, i32 noundef %135, i32 noundef 0) #7, !dbg !1638
  %136 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %127, !dbg !1639
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !1639
  %138 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %23, i32 %127, !dbg !1639
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !1639
  %140 = lshr i32 %29, %127
  %141 = and i32 %140, 1
  tail call void @HudSprite_Show(ptr noundef %131, i32 noundef %141) #7, !dbg !1639
  tail call void @HudSprite_Show(ptr noundef %137, i32 noundef %141) #7, !dbg !1639
  tail call void @HudSprite_Show(ptr noundef %139, i32 noundef %141) #7, !dbg !1639
  %142 = load float, ptr addrspace(271) %124, align 4, !dbg !1641
  %143 = fsub float 1.000000e+00, %142, !dbg !1642
  %144 = tail call float @Port_powf(float noundef %143, float noundef 3.000000e+00) #7, !dbg !1643
  %145 = fsub float 1.000000e+00, %144, !dbg !1644
    #dbg_value(float %145, !1466, !DIExpression(), !1470)
  %146 = getelementptr inbounds nuw i32, ptr addrspace(271) %25, i32 %127, !dbg !1645
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1645
  %148 = sitofp i32 %147 to float, !dbg !1646
  %149 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %127, !dbg !1647
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !1647
  %151 = sub nsw i32 %150, %147, !dbg !1648
  %152 = sitofp i32 %151 to float, !dbg !1649
  %153 = fmul float %145, %152, !dbg !1650
  %154 = fadd float %153, %148, !dbg !1651
  %155 = fptosi float %154 to i32, !dbg !1652
    #dbg_value(i32 %155, !1464, !DIExpression(), !1470)
  %156 = select i1 %130, i32 64, i32 128, !dbg !1653
  tail call void @HudSprite_SetColor(ptr noundef %131, i32 noundef %156, i32 noundef %156, i32 noundef %156, i32 noundef 128) #7, !dbg !1654
  tail call void @HudSprite_Move(ptr noundef %131, i32 noundef 5, i32 noundef -5) #7, !dbg !1655
  tail call void @HudSprite_Move(ptr noundef %131, i32 noundef %155, i32 noundef 0) #7, !dbg !1656
  tail call void @HudSprite_SetColor(ptr noundef %137, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !1657
  tail call void @HudSprite_SetRect(ptr noundef %137, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !1658
  tail call void @HudSprite_SetUv(ptr noundef %137, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !1659
  tail call void @HudSprite_Move(ptr noundef %137, i32 noundef 102, i32 noundef 24) #7, !dbg !1660
  tail call void @HudSprite_Move(ptr noundef %137, i32 noundef %155, i32 noundef 0) #7, !dbg !1661
  tail call void @HudSprite_SetRect(ptr noundef %139, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !1662
  tail call void @HudSprite_SetUv(ptr noundef %139, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !1663
  tail call void @HudSprite_Move(ptr noundef %139, i32 noundef 102, i32 noundef 24) #7, !dbg !1664
  tail call void @HudSprite_Move(ptr noundef %139, i32 noundef %155, i32 noundef 0) #7, !dbg !1665
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 28, !dbg !1666
    #dbg_value(ptr addrspace(271) %157, !1452, !DIExpression(), !1470)
  %158 = add nuw nsw i32 %127, 1, !dbg !1667
    #dbg_value(i32 %158, !1463, !DIExpression(), !1470)
  %159 = icmp eq i32 %158, 4, !dbg !1668
  br i1 %159, label %160, label %125, !dbg !1669, !llvm.loop !1670

160:                                              ; preds = %125
  br i1 %123, label %263, label %161, !dbg !1673

161:                                              ; preds = %160
  %162 = icmp eq i32 %28, 0, !dbg !1674
  br i1 %162, label %261, label %258, !dbg !1677

163:                                              ; preds = %0
  %164 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1678
  tail call void @Ramp_Start(ptr noundef %164, float noundef 0x3FC9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !1679
  %165 = load i32, ptr addrspace(271) %14, align 4, !dbg !1680
  %166 = add nsw i32 %165, 1, !dbg !1681
  store i32 %166, ptr addrspace(271) %14, align 4, !dbg !1682
  br label %167, !dbg !1683

167:                                              ; preds = %0, %163
  %168 = tail call ptr @Battle_GetWork() #7, !dbg !1684
  %169 = getelementptr inbounds nuw i8, ptr %168, i64 6640, !dbg !1686
  %170 = load i64, ptr %169, align 8, !dbg !1686
  %171 = and i64 %170, 256, !dbg !1687
  %172 = icmp eq i64 %171, 0, !dbg !1688
  br i1 %172, label %173, label %177, !dbg !1689

173:                                              ; preds = %167
  %174 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1690
  %175 = tail call i32 @Ramp_Step(ptr noundef %174) #7, !dbg !1692
    #dbg_value(i32 %175, !1462, !DIExpression(), !1470)
  %176 = icmp eq i32 %175, 0, !dbg !1693
  br label %177, !dbg !1695

177:                                              ; preds = %167, %173
  %178 = phi i1 [ %176, %173 ], [ true, %167 ], !dbg !1696
    #dbg_value(i32 poison, !1462, !DIExpression(), !1470)
    #dbg_value(i32 0, !1463, !DIExpression(), !1470)
    #dbg_value(ptr addrspace(271) %21, !1452, !DIExpression(), !1470)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16
  br label %180, !dbg !1697

180:                                              ; preds = %177, %220
  %181 = phi ptr addrspace(271) [ %21, %177 ], [ %229, %220 ]
  %182 = phi i32 [ 0, %177 ], [ %230, %220 ]
    #dbg_value(ptr addrspace(271) %181, !1452, !DIExpression(), !1470)
    #dbg_value(i32 %182, !1463, !DIExpression(), !1470)
  %183 = shl nuw nsw i32 1, %182, !dbg !1698
  %184 = and i32 %183, %9, !dbg !1701
  %185 = icmp eq i32 %184, 0, !dbg !1702
  %186 = select i1 %185, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @__const.HudGauge_UpdateStatIcons.col, i64 4) to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @__const.HudGauge_UpdateStatIcons.col to ptr addrspace(271)), !dbg !1703
    #dbg_value(ptr addrspace(271) %186, !1465, !DIExpression(), !1470)
  %187 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !1704
  %188 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1705
  %189 = load ptr addrspace(271), ptr addrspace(271) %188, align 4, !dbg !1706
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !1705
  %191 = add nuw nsw i32 %182, 19, !dbg !1707
  tail call void @HudSprite_InitTex(ptr noundef %187, ptr noundef %190, i32 noundef %191, i32 noundef 0) #7, !dbg !1708
  %192 = and i32 %183, %28, !dbg !1709
  %193 = icmp eq i32 %192, 0, !dbg !1711
  br i1 %193, label %208, label %194, !dbg !1712

194:                                              ; preds = %180
  tail call void @HudSprite_Show(ptr noundef %187, i32 noundef 1) #7, !dbg !1713
  %195 = load i8, ptr addrspace(271) %186, align 1, !dbg !1715
  %196 = zext i8 %195 to i32, !dbg !1715
  %197 = select i1 %185, i32 64, i32 128, !dbg !1716
  %198 = load float, ptr addrspace(271) %179, align 4, !dbg !1717
  %199 = fmul float %198, 1.280000e+02, !dbg !1718
  %200 = fptoui float %199 to i8, !dbg !1719
  %201 = zext i8 %200 to i32, !dbg !1719
  tail call void @HudSprite_SetColor(ptr noundef %187, i32 noundef %196, i32 noundef %197, i32 noundef %197, i32 noundef %201) #7, !dbg !1720
  %202 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %182, !dbg !1721
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !1722
  tail call void @HudSprite_Show(ptr noundef %203, i32 noundef 1) #7, !dbg !1723
  %204 = load float, ptr addrspace(271) %179, align 4, !dbg !1724
  %205 = fmul float %204, 1.280000e+02, !dbg !1725
  %206 = fptoui float %205 to i8, !dbg !1726
  %207 = zext i8 %206 to i32, !dbg !1726
  tail call void @HudSprite_SetColor(ptr noundef %203, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %207) #7, !dbg !1727
  br label %220, !dbg !1728

208:                                              ; preds = %180
  %209 = and i32 %183, %6, !dbg !1729
  %210 = icmp eq i32 %209, 0, !dbg !1731
  br i1 %210, label %217, label %211, !dbg !1732

211:                                              ; preds = %208
  tail call void @HudSprite_Show(ptr noundef %187, i32 noundef 1) #7, !dbg !1733
  %212 = load i8, ptr addrspace(271) %186, align 1, !dbg !1735
  %213 = zext i8 %212 to i32, !dbg !1735
  %214 = select i1 %185, i32 64, i32 128, !dbg !1736
  tail call void @HudSprite_SetColor(ptr noundef %187, i32 noundef %213, i32 noundef %214, i32 noundef %214, i32 noundef 128) #7, !dbg !1737
  %215 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %182, !dbg !1738
  %216 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !1739
  tail call void @HudSprite_Show(ptr noundef %216, i32 noundef 1) #7, !dbg !1740
  tail call void @HudSprite_SetColor(ptr noundef %216, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !1741
  br label %220, !dbg !1742

217:                                              ; preds = %208
  tail call void @HudSprite_Show(ptr noundef %187, i32 noundef 0) #7, !dbg !1743
  %218 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %182, !dbg !1745
  %219 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !1746
  tail call void @HudSprite_Show(ptr noundef %219, i32 noundef 0) #7, !dbg !1747
  br label %220

220:                                              ; preds = %211, %217, %194
  %221 = phi i32 [ 1, %211 ], [ 0, %217 ], [ 0, %194 ]
  %222 = phi ptr [ %216, %211 ], [ %219, %217 ], [ %203, %194 ], !dbg !1748
  %223 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %23, i32 %182, !dbg !1749
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !1749
  tail call void @HudSprite_Show(ptr noundef %224, i32 noundef %221) #7, !dbg !1749
  tail call void @HudSprite_Move(ptr noundef %187, i32 noundef 5, i32 noundef -5) #7, !dbg !1750
  %225 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %182, !dbg !1751
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !1751
  tail call void @HudSprite_Move(ptr noundef %187, i32 noundef %226, i32 noundef 0) #7, !dbg !1752
  tail call void @HudSprite_SetRect(ptr noundef %222, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !1753
  tail call void @HudSprite_SetUv(ptr noundef %222, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !1754
  tail call void @HudSprite_Move(ptr noundef %222, i32 noundef 102, i32 noundef 24) #7, !dbg !1755
  %227 = load i32, ptr addrspace(271) %225, align 4, !dbg !1756
  tail call void @HudSprite_Move(ptr noundef %222, i32 noundef %227, i32 noundef 0) #7, !dbg !1757
  tail call void @HudSprite_SetRect(ptr noundef %224, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !1758
  tail call void @HudSprite_SetUv(ptr noundef %224, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !1759
  tail call void @HudSprite_Move(ptr noundef %224, i32 noundef 102, i32 noundef 24) #7, !dbg !1760
  %228 = load i32, ptr addrspace(271) %225, align 4, !dbg !1761
  tail call void @HudSprite_Move(ptr noundef %224, i32 noundef %228, i32 noundef 0) #7, !dbg !1762
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 28, !dbg !1763
    #dbg_value(ptr addrspace(271) %229, !1452, !DIExpression(), !1470)
  %230 = add nuw nsw i32 %182, 1, !dbg !1764
    #dbg_value(i32 %230, !1463, !DIExpression(), !1470)
  %231 = icmp eq i32 %230, 4, !dbg !1765
  br i1 %231, label %232, label %180, !dbg !1766, !llvm.loop !1767

232:                                              ; preds = %220
  br i1 %178, label %263, label %258, !dbg !1770

233:                                              ; preds = %41, %233
  %234 = phi ptr addrspace(271) [ %255, %233 ], [ %21, %41 ]
  %235 = phi i32 [ %256, %233 ], [ 0, %41 ]
    #dbg_value(ptr addrspace(271) %234, !1452, !DIExpression(), !1470)
    #dbg_value(i32 %235, !1463, !DIExpression(), !1470)
  %236 = shl nuw nsw i32 1, %235, !dbg !1771
  %237 = and i32 %236, %9, !dbg !1774
  %238 = icmp eq i32 %237, 0, !dbg !1775
    #dbg_value(ptr addrspace(271) poison, !1465, !DIExpression(), !1470)
  %239 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !1776
  %240 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1777
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !1778
  %242 = addrspacecast ptr addrspace(271) %241 to ptr, !dbg !1777
  %243 = add nuw nsw i32 %235, 19, !dbg !1779
  tail call void @HudSprite_InitTex(ptr noundef %239, ptr noundef %242, i32 noundef %243, i32 noundef 0) #7, !dbg !1780
  %244 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %22, i32 %235, !dbg !1781
  %245 = addrspacecast ptr addrspace(271) %244 to ptr, !dbg !1781
  %246 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %23, i32 %235, !dbg !1781
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !1781
  %248 = lshr i32 %6, %235
  %249 = and i32 %248, 1
  tail call void @HudSprite_Show(ptr noundef %239, i32 noundef %249) #7, !dbg !1781
  tail call void @HudSprite_Show(ptr noundef %245, i32 noundef %249) #7, !dbg !1781
  tail call void @HudSprite_Show(ptr noundef %247, i32 noundef %249) #7, !dbg !1781
  %250 = select i1 %238, i32 64, i32 128, !dbg !1783
  tail call void @HudSprite_SetColor(ptr noundef %239, i32 noundef %250, i32 noundef %250, i32 noundef %250, i32 noundef 128) #7, !dbg !1784
  tail call void @HudSprite_Move(ptr noundef %239, i32 noundef 5, i32 noundef -5) #7, !dbg !1785
  %251 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %235, !dbg !1786
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !1786
  tail call void @HudSprite_Move(ptr noundef %239, i32 noundef %252, i32 noundef 0) #7, !dbg !1787
  tail call void @HudSprite_SetColor(ptr noundef %245, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !1788
  tail call void @HudSprite_SetRect(ptr noundef %245, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !1789
  tail call void @HudSprite_SetUv(ptr noundef %245, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !1790
  tail call void @HudSprite_Move(ptr noundef %245, i32 noundef 102, i32 noundef 24) #7, !dbg !1791
  %253 = load i32, ptr addrspace(271) %251, align 4, !dbg !1792
  tail call void @HudSprite_Move(ptr noundef %245, i32 noundef %253, i32 noundef 0) #7, !dbg !1793
  tail call void @HudSprite_SetRect(ptr noundef %247, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !1794
  tail call void @HudSprite_SetUv(ptr noundef %247, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !1795
  tail call void @HudSprite_Move(ptr noundef %247, i32 noundef 102, i32 noundef 24) #7, !dbg !1796
  %254 = load i32, ptr addrspace(271) %251, align 4, !dbg !1797
  tail call void @HudSprite_Move(ptr noundef %247, i32 noundef %254, i32 noundef 0) #7, !dbg !1798
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 28, !dbg !1799
    #dbg_value(ptr addrspace(271) %255, !1452, !DIExpression(), !1470)
  %256 = add nuw nsw i32 %235, 1, !dbg !1800
    #dbg_value(i32 %256, !1463, !DIExpression(), !1470)
  %257 = icmp eq i32 %256, 4, !dbg !1801
  br i1 %257, label %263, label %233, !dbg !1802, !llvm.loop !1803

258:                                              ; preds = %232, %161, %107
  %259 = load i32, ptr addrspace(271) %14, align 4, !dbg !1805
  %260 = add nsw i32 %259, 1, !dbg !1805
  br label %261, !dbg !1805

261:                                              ; preds = %258, %161
  %262 = phi i32 [ -1, %161 ], [ %260, %258 ]
  store i32 %262, ptr addrspace(271) %14, align 4, !dbg !1805
  br label %263, !dbg !1806

263:                                              ; preds = %233, %261, %232, %160, %107
  ret void, !dbg !1806
}

; Function Attrs: noimplicitfloat
declare !dbg !1807 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1810 dso_local float @Port_powf(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawHp() #0 !dbg !1813 {
    #dbg_value(i32 1, !1814, !DIExpression(), !1819)
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1821
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1822
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1822
  %4 = tail call i32 @Port_HudSwap() #7, !dbg !1823
  %5 = icmp eq i32 %3, %4, !dbg !1824
  %6 = select i1 %5, i32 21, i32 22, !dbg !1825
  tail call void @Port_GsMarker(i32 noundef %6) #7, !dbg !1826
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 8, i32 noundef 0, i32 noundef 1) #8, !dbg !1827
  tail call void @HudGauge_UpdateHp() #7, !dbg !1828
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudGauge_GsBeginMask) #7, !dbg !1829
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 1, i32 noundef 0, i32 noundef 0) #8, !dbg !1830
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 2, i32 noundef 1, i32 noundef 0) #8, !dbg !1831
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 3, i32 noundef 0, i32 noundef 0) #8, !dbg !1832
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudGauge_GsEndMask) #7, !dbg !1833
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 8, i32 noundef 0, i32 noundef 1) #8, !dbg !1834
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudGauge_GsBeginMask) #7, !dbg !1835
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 4, i32 noundef 0, i32 noundef 0) #8, !dbg !1836
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 5, i32 noundef 1, i32 noundef 0) #8, !dbg !1837
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 6, i32 noundef 0, i32 noundef 0) #8, !dbg !1838
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudGauge_GsEndMask) #7, !dbg !1839
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 8, i32 noundef 0, i32 noundef 1) #8, !dbg !1840
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudGauge_GsBeginMask) #7, !dbg !1841
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 7, i32 noundef 1, i32 noundef 0) #8, !dbg !1842
  tail call fastcc void @HudGauge_DrawHpSprite(i32 noundef 8, i32 noundef 0, i32 noundef 0) #8, !dbg !1843
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudGauge_GsEndMask) #7, !dbg !1844
    #dbg_value(i32 0, !1814, !DIExpression(), !1845)
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1847
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !1848
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1848
  %10 = tail call i32 @Port_HudSwap() #7, !dbg !1849
  %11 = icmp eq i32 %9, %10, !dbg !1850
  %12 = select i1 %11, i32 16, i32 17, !dbg !1851
  tail call void @Port_GsMarker(i32 noundef %12) #7, !dbg !1852
  ret void, !dbg !1853
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudGauge_DrawHpSprite(i32 noundef range(i32 1, 9) %0, i32 noundef range(i32 0, 2) %1, i32 noundef range(i32 0, 2) %2) unnamed_addr #0 !dbg !1854 {
  %4 = alloca %struct.HudBSprite, align 4, !DIAssignID !1867
    #dbg_assign(i1 poison, !1866, !DIExpression(), !1867, ptr %4, !DIExpression(), !1868)
    #dbg_value(i32 %0, !1858, !DIExpression(), !1868)
    #dbg_value(i32 %1, !1859, !DIExpression(), !1868)
    #dbg_value(i32 %2, !1860, !DIExpression(), !1868)
  %5 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1869
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1870
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1870
  %8 = getelementptr inbounds nuw %struct.HudBSprite, ptr addrspace(271) %7, i32 %0, !dbg !1871
    #dbg_value(ptr addrspace(271) %8, !1861, !DIExpression(), !1868)
  %9 = tail call i32 @Port_AspectMilli() #7, !dbg !1872
    #dbg_value(i32 %9, !1877, !DIExpression(), !1879)
  %10 = tail call i32 @Port_HudLayout() #7, !dbg !1880
  %11 = icmp eq i32 %10, 1, !dbg !1881
  %12 = icmp sgt i32 %9, 1340
  %13 = select i1 %11, i1 %12, i1 false, !dbg !1882
  br i1 %13, label %15, label %14, !dbg !1882

14:                                               ; preds = %3
    #dbg_value(i32 0, !1862, !DIExpression(), !1868)
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1883, ptr poison, !DIExpression(), !1868)
    #dbg_value(!DIArgList(i32 poison, i16 poison), !1865, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_mul, DW_OP_constu, 160, DW_OP_div, DW_OP_stack_value), !1868)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !1884
  br label %35, !dbg !1885

15:                                               ; preds = %3
  %16 = mul i32 %9, 768, !dbg !1887
  %17 = add i32 %16, -1022000, !dbg !1888
  %18 = udiv i32 %17, 4000, !dbg !1889
    #dbg_value(i32 %18, !1862, !DIExpression(), !1868)
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1883, ptr poison, !DIExpression(), !1868)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !1890
  %20 = load i16, ptr addrspace(271) %19, align 4, !dbg !1891
  %21 = sext i16 %20 to i32, !dbg !1891
  %22 = add nuw nsw i32 %18, 160, !dbg !1892
  %23 = mul nsw i32 %22, %21, !dbg !1893
  %24 = sdiv i32 %23, 160, !dbg !1894
    #dbg_value(i32 %24, !1865, !DIExpression(), !1868)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !1884
  %25 = icmp ult i32 %17, 4000, !dbg !1895
  br i1 %25, label %35, label %26, !dbg !1896

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 10
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 18
  %31 = icmp eq i32 %2, 0
    #dbg_value(i64 0, !1864, !DIExpression(), !1868)
  %p32fix.1 = addrspacecast ptr addrspace(271) %8 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %4, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.1, i64 28, i1 false), !dbg !1897, !DIAssignID !1900
    #dbg_assign(i1 poison, !1866, !DIExpression(), !1900, ptr %4, !DIExpression(), !1868)
  %32 = trunc i32 %24 to i16, !dbg !1901
  store i16 %32, ptr %27, align 4, !dbg !1902, !DIAssignID !1903
    #dbg_assign(i16 %32, !1866, !DIExpression(DW_OP_LLVM_fragment, 64, 16), !1903, ptr %27, !DIExpression(), !1868)
  %33 = trunc i32 %24 to i16, !dbg !1904
  %34 = add i16 %33, 64, !dbg !1904
  store i16 %34, ptr %28, align 2, !dbg !1905, !DIAssignID !1906
    #dbg_assign(i16 %34, !1866, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !1906, ptr %28, !DIExpression(), !1868)
  store i16 0, ptr %29, align 4, !dbg !1907, !DIAssignID !1908
    #dbg_assign(i16 0, !1866, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !1908, ptr %29, !DIExpression(), !1868)
  store i16 64, ptr %30, align 2, !dbg !1909, !DIAssignID !1910
    #dbg_assign(i16 64, !1866, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !1910, ptr %30, !DIExpression(), !1868)
  br i1 %31, label %44, label %43, !dbg !1911

35:                                               ; preds = %14, %15
  %36 = icmp eq i32 %2, 0, !dbg !1913
  %37 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1916
  br i1 %36, label %39, label %38, !dbg !1917

38:                                               ; preds = %35
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %37) #7, !dbg !1918
  br label %65, !dbg !1920

39:                                               ; preds = %35
  %40 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1921
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1923
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1921
  tail call void @HudSprite_Draw(ptr noundef %37, ptr noundef %42, i32 noundef %1) #7, !dbg !1924
  br label %65

43:                                               ; preds = %26
  call void @HudSprite_DrawAlphaClear(ptr noundef nonnull %4) #7, !dbg !1925
  br label %48, !dbg !1927

44:                                               ; preds = %26
  %45 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1928
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1930
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1928
  call void @HudSprite_Draw(ptr noundef nonnull %4, ptr noundef %47, i32 noundef %1) #7, !dbg !1931
  br label %48

48:                                               ; preds = %43, %44
    #dbg_value(i64 1, !1864, !DIExpression(), !1868)
  %p32fix.2 = addrspacecast ptr addrspace(271) %8 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %4, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.2, i64 28, i1 false), !dbg !1932, !DIAssignID !1900
    #dbg_assign(i1 poison, !1866, !DIExpression(), !1900, ptr %4, !DIExpression(), !1868)
  store i16 %34, ptr %27, align 4, !dbg !1933, !DIAssignID !1903
    #dbg_assign(i16 %34, !1866, !DIExpression(DW_OP_LLVM_fragment, 64, 16), !1903, ptr %27, !DIExpression(), !1868)
  %49 = add nsw i32 %18, %24, !dbg !1934
  %50 = trunc i32 %49 to i16, !dbg !1935
  %51 = add i16 %50, 144, !dbg !1935
  store i16 %51, ptr %28, align 2, !dbg !1936, !DIAssignID !1906
    #dbg_assign(i16 %51, !1866, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !1906, ptr %28, !DIExpression(), !1868)
  store i16 64, ptr %29, align 4, !dbg !1937, !DIAssignID !1908
    #dbg_assign(i16 64, !1866, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !1908, ptr %29, !DIExpression(), !1868)
  store i16 144, ptr %30, align 2, !dbg !1938, !DIAssignID !1910
    #dbg_assign(i16 144, !1866, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !1910, ptr %30, !DIExpression(), !1868)
  br i1 %31, label %53, label %52, !dbg !1939

52:                                               ; preds = %48
  call void @HudSprite_DrawAlphaClear(ptr noundef nonnull %4) #7, !dbg !1925
  br label %57, !dbg !1927

53:                                               ; preds = %48
  %54 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1928
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !1930
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1928
  call void @HudSprite_Draw(ptr noundef nonnull %4, ptr noundef %56, i32 noundef %1) #7, !dbg !1931
  br label %57

57:                                               ; preds = %53, %52
    #dbg_value(i64 2, !1864, !DIExpression(), !1868)
  %p32fix.3 = addrspacecast ptr addrspace(271) %8 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %4, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.3, i64 28, i1 false), !dbg !1940, !DIAssignID !1900
    #dbg_assign(i1 poison, !1866, !DIExpression(), !1900, ptr %4, !DIExpression(), !1868)
  store i16 %51, ptr %27, align 4, !dbg !1941, !DIAssignID !1903
    #dbg_assign(i16 %51, !1866, !DIExpression(DW_OP_LLVM_fragment, 64, 16), !1903, ptr %27, !DIExpression(), !1868)
  %58 = trunc i32 %49 to i16, !dbg !1942
  %59 = add i16 %58, 160, !dbg !1942
  store i16 %59, ptr %28, align 2, !dbg !1943, !DIAssignID !1906
    #dbg_assign(i16 %59, !1866, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !1906, ptr %28, !DIExpression(), !1868)
  store i16 144, ptr %29, align 4, !dbg !1944, !DIAssignID !1908
    #dbg_assign(i16 144, !1866, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !1908, ptr %29, !DIExpression(), !1868)
  store i16 160, ptr %30, align 2, !dbg !1945, !DIAssignID !1910
    #dbg_assign(i16 160, !1866, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !1910, ptr %30, !DIExpression(), !1868)
  br i1 %31, label %61, label %60, !dbg !1946

60:                                               ; preds = %57
  call void @HudSprite_DrawAlphaClear(ptr noundef nonnull %4) #7, !dbg !1925
  br label %65, !dbg !1927

61:                                               ; preds = %57
  %62 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1928
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !1930
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1928
  call void @HudSprite_Draw(ptr noundef nonnull %4, ptr noundef %64, i32 noundef %1) #7, !dbg !1931
  br label %65

65:                                               ; preds = %60, %61, %38, %39
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !1947
  ret void, !dbg !1948
}

; Function Attrs: noimplicitfloat
declare !dbg !1949 dso_local void @HudGauge_UpdateHp() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1950 dso_local void @HudGfx_CallBegin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local void @HudGauge_GsBeginMask() #2

; Function Attrs: noimplicitfloat
declare !dbg !1954 dso_local void @HudGfx_CallEnd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local void @HudGauge_GsEndMask() #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawAura(ptr noundef readonly captures(none) %0) #0 !dbg !1955 {
    #dbg_value(ptr %0, !1957, !DIExpression(), !1960)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1961
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1962
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1962
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1316, !dbg !1963
    #dbg_value(ptr addrspace(271) %5, !1958, !DIExpression(), !1960)
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1964
  tail call fastcc void @HudGauge_DrawWideFrame(ptr noundef %6, i32 noundef 1) #8, !dbg !1965
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudGauge_GsBeginMask2) #7, !dbg !1966
  tail call fastcc void @HudGauge_DrawWideFrame(ptr noundef %6, i32 noundef 0) #8, !dbg !1967
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1968
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1969
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1969
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1344, !dbg !1968
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1970
  %12 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1971
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1972
  tail call void @HudSprite_Draw(ptr noundef %11, ptr noundef %13, i32 noundef 0) #7, !dbg !1973
  %14 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1974
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1975
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1975
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1372, !dbg !1974
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1976
  %19 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1977
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1978
  tail call void @HudSprite_Draw(ptr noundef %18, ptr noundef %20, i32 noundef 0) #7, !dbg !1979
  %21 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1980
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !1981
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1981
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1400, !dbg !1980
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1982
  %26 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1983
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1984
  tail call void @HudSprite_Draw(ptr noundef %25, ptr noundef %27, i32 noundef 0) #7, !dbg !1985
  %28 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1986
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !1987
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1987
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1428, !dbg !1986
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1988
  %33 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1989
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1990
  tail call void @HudSprite_Draw(ptr noundef %32, ptr noundef %34, i32 noundef 0) #7, !dbg !1991
  %35 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1992
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !1993
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1993
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1456, !dbg !1992
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1994
  %40 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !1995
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1996
  tail call void @HudSprite_Draw(ptr noundef %39, ptr noundef %41, i32 noundef 0) #7, !dbg !1997
  %42 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !1998
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !1999
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !1999
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1764, !dbg !1998
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2000
  %47 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !2001
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !2002
  tail call void @HudSprite_Draw(ptr noundef %46, ptr noundef %48, i32 noundef 1) #7, !dbg !2003
    #dbg_value(i32 0, !1959, !DIExpression(), !1960)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %50 = load i32, ptr %49, align 4, !dbg !2004
  %51 = icmp eq i32 %50, 0, !dbg !2006
  br i1 %51, label %66, label %52, !dbg !2007

52:                                               ; preds = %1
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %54, !dbg !2007

54:                                               ; preds = %52, %54
  %55 = phi i32 [ 0, %52 ], [ %63, %54 ]
    #dbg_value(i32 %55, !1959, !DIExpression(), !1960)
  %56 = load ptr addrspace(271), ptr %53, align 4, !dbg !2008
  %57 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %56, i32 %55, !dbg !2010
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !2010
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2010
  %60 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2011
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !2012
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !2011
  tail call void @HudSprite_Draw(ptr noundef %59, ptr noundef %62, i32 noundef 1) #7, !dbg !2013
  %63 = add nuw i32 %55, 1, !dbg !2014
    #dbg_value(i32 %63, !1959, !DIExpression(), !1960)
  %64 = load i32, ptr %49, align 4, !dbg !2004
  %65 = icmp ult i32 %63, %64, !dbg !2015
  br i1 %65, label %54, label %66, !dbg !2016, !llvm.loop !2017

66:                                               ; preds = %54, %1
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudGauge_GsEndMask2) #7, !dbg !2020
  tail call fastcc void @HudGauge_DrawWideFrame(ptr noundef %6, i32 noundef 1) #8, !dbg !2021
  ret void, !dbg !2022
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudGauge_DrawWideFrame(ptr noundef %0, i32 noundef range(i32 0, 2) %1) unnamed_addr #0 !dbg !2023 {
  %3 = alloca %struct.HudBSprite, align 4, !DIAssignID !2030
    #dbg_assign(i1 poison, !2028, !DIExpression(), !2030, ptr %3, !DIExpression(), !2031)
    #dbg_value(ptr %0, !2025, !DIExpression(), !2031)
    #dbg_value(i32 %1, !2026, !DIExpression(), !2031)
  %4 = tail call i32 @Port_AspectMilli() #7, !dbg !2032
    #dbg_value(i32 %4, !1877, !DIExpression(), !2034)
  %5 = tail call i32 @Port_HudLayout() #7, !dbg !2035
  %6 = icmp eq i32 %5, 1, !dbg !2036
  %7 = icmp sgt i32 %4, 1340
  %8 = select i1 %6, i1 %7, i1 false, !dbg !2037
  br i1 %8, label %10, label %9, !dbg !2037

9:                                                ; preds = %2
    #dbg_value(i32 0, !2027, !DIExpression(), !2031)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !2038
  br label %14, !dbg !2039

10:                                               ; preds = %2
  %11 = mul i32 %4, 768, !dbg !2041
  %12 = add i32 %11, -1022000, !dbg !2042
    #dbg_value(i32 poison, !2027, !DIExpression(), !2031)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !2038
  %13 = icmp ult i32 %12, 4000, !dbg !2043
  br i1 %13, label %14, label %21, !dbg !2044

14:                                               ; preds = %9, %10
  %15 = icmp eq i32 %1, 0, !dbg !2045
  br i1 %15, label %17, label %16, !dbg !2048

16:                                               ; preds = %14
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %0) #7, !dbg !2049
  br label %72, !dbg !2051

17:                                               ; preds = %14
  %18 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2052
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2054
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2052
  tail call void @HudSprite_Draw(ptr noundef %0, ptr noundef %20, i32 noundef 0) #7, !dbg !2055
  br label %72

21:                                               ; preds = %10
  %22 = udiv i32 %12, 4000, !dbg !2056
    #dbg_value(i32 %22, !2027, !DIExpression(), !2031)
    #dbg_value(i32 1, !1814, !DIExpression(), !2057)
  %23 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2059
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !2060
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2060
  %26 = tail call i32 @Port_HudSwap() #7, !dbg !2061
  %27 = icmp eq i32 %25, %26, !dbg !2062
  %28 = select i1 %27, i32 21, i32 22, !dbg !2063
  tail call void @Port_GsMarker(i32 noundef %28) #7, !dbg !2064
    #dbg_value(i32 0, !2029, !DIExpression(), !2031)
  %29 = icmp eq i32 %1, 0
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 22
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 14
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 18
  %35 = trunc i32 %22 to i16
  %36 = add i16 %35, 220
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 10
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 12
  br label %40, !dbg !2065

40:                                               ; preds = %55, %21
  %41 = phi i32 [ 0, %21 ], [ %56, %55 ]
    #dbg_value(i32 %41, !2029, !DIExpression(), !2031)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %3, ptr noundef nonnull align 4 dereferenceable(28) %0, i64 28, i1 false), !dbg !2066, !DIAssignID !2069
    #dbg_assign(i1 poison, !2028, !DIExpression(), !2069, ptr %3, !DIExpression(), !2031)
  store i16 27, ptr %31, align 2, !dbg !2070, !DIAssignID !2073
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 176, 16), !2073, ptr %31, !DIExpression(), !2031)
  store i16 27, ptr %33, align 2, !dbg !2074, !DIAssignID !2075
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 112, 16), !2075, ptr %33, !DIExpression(), !2031)
  switch i32 %41, label %44 [
    i32 0, label %42
    i32 1, label %43
  ], !dbg !2076

42:                                               ; preds = %40
  store i16 210, ptr %34, align 2, !dbg !2078, !DIAssignID !2080
    #dbg_assign(i16 210, !2028, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !2080, ptr %34, !DIExpression(), !2031)
    #dbg_assign(i16 210, !2028, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !2081, ptr %37, !DIExpression(), !2031)
  br label %47, !dbg !2082

43:                                               ; preds = %40
  store i16 210, ptr %30, align 4, !dbg !2083, !DIAssignID !2086
    #dbg_assign(i16 210, !2028, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !2086, ptr %30, !DIExpression(), !2031)
  store i16 210, ptr %32, align 4, !dbg !2087, !DIAssignID !2088
    #dbg_assign(i16 210, !2028, !DIExpression(DW_OP_LLVM_fragment, 64, 16), !2088, ptr %32, !DIExpression(), !2031)
  store i16 220, ptr %34, align 2, !dbg !2089, !DIAssignID !2090
    #dbg_assign(i16 220, !2028, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !2090, ptr %34, !DIExpression(), !2031)
    #dbg_assign(i16 %36, !2028, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !2081, ptr %37, !DIExpression(), !2031)
  br label %47, !dbg !2091

44:                                               ; preds = %40
  store i16 220, ptr %30, align 4, !dbg !2092, !DIAssignID !2094
    #dbg_assign(i16 220, !2028, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !2094, ptr %30, !DIExpression(), !2031)
  store i16 %36, ptr %32, align 4, !dbg !2095, !DIAssignID !2096
    #dbg_assign(i16 %36, !2028, !DIExpression(DW_OP_LLVM_fragment, 64, 16), !2096, ptr %32, !DIExpression(), !2031)
  %45 = load i16, ptr %37, align 2, !dbg !2097
  %46 = add i16 %45, %35, !dbg !2098
    #dbg_assign(i16 %46, !2028, !DIExpression(DW_OP_LLVM_fragment, 80, 16), !2081, ptr %37, !DIExpression(), !2031)
  br label %47

47:                                               ; preds = %42, %44, %43
  %48 = phi i16 [ 210, %42 ], [ %46, %44 ], [ %36, %43 ]
  store i16 %48, ptr %37, align 2, !dbg !2099, !DIAssignID !2081
  br i1 %29, label %49, label %57, !dbg !2100

49:                                               ; preds = %47
  %50 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2102
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2104
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2102
  call void @HudSprite_Draw(ptr noundef nonnull %3, ptr noundef %52, i32 noundef 0) #7, !dbg !2105
  %53 = add nuw nsw i32 %41, 1, !dbg !2106
    #dbg_value(i32 %53, !2029, !DIExpression(), !2031)
  %54 = icmp eq i32 %53, 3, !dbg !2107
  br i1 %54, label %61, label %55, !dbg !2108

55:                                               ; preds = %49, %57
  %56 = phi i32 [ %53, %49 ], [ %58, %57 ]
  br label %40, !dbg !2066, !llvm.loop !2109

57:                                               ; preds = %47
  call void @HudSprite_DrawAlphaClear(ptr noundef nonnull %3) #7, !dbg !2113
  %58 = add nuw nsw i32 %41, 1, !dbg !2115
    #dbg_value(i32 %58, !2029, !DIExpression(), !2031)
  %59 = icmp eq i32 %58, 3, !dbg !2116
  br i1 %59, label %60, label %55, !dbg !2117

60:                                               ; preds = %57
    #dbg_value(i32 0, !1814, !DIExpression(), !2118)
    #dbg_value(i32 3, !2029, !DIExpression(), !2031)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %3, ptr noundef nonnull align 4 dereferenceable(28) %0, i64 28, i1 false), !dbg !2120, !DIAssignID !2069
    #dbg_assign(i1 poison, !2028, !DIExpression(), !2069, ptr %3, !DIExpression(), !2031)
  store i16 27, ptr %38, align 4, !dbg !2121, !DIAssignID !2123
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !2123, ptr %38, !DIExpression(), !2031)
  store i16 27, ptr %39, align 4, !dbg !2124, !DIAssignID !2125
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 96, 16), !2125, ptr %39, !DIExpression(), !2031)
  call void @HudSprite_DrawAlphaClear(ptr noundef nonnull %3) #7, !dbg !2113
  br label %65, !dbg !2126

61:                                               ; preds = %49
    #dbg_value(i32 0, !1814, !DIExpression(), !2118)
    #dbg_value(i32 3, !2029, !DIExpression(), !2031)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %3, ptr noundef nonnull align 4 dereferenceable(28) %0, i64 28, i1 false), !dbg !2127, !DIAssignID !2069
    #dbg_assign(i1 poison, !2028, !DIExpression(), !2069, ptr %3, !DIExpression(), !2031)
  store i16 27, ptr %38, align 4, !dbg !2128, !DIAssignID !2123
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !2123, ptr %38, !DIExpression(), !2031)
  store i16 27, ptr %39, align 4, !dbg !2129, !DIAssignID !2125
    #dbg_assign(i16 27, !2028, !DIExpression(DW_OP_LLVM_fragment, 96, 16), !2125, ptr %39, !DIExpression(), !2031)
  %62 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2102
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !2104
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2102
  call void @HudSprite_Draw(ptr noundef nonnull %3, ptr noundef %64, i32 noundef 0) #7, !dbg !2105
  br label %65

65:                                               ; preds = %61, %60
    #dbg_value(i32 4, !2029, !DIExpression(), !2031)
  %66 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2130
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 36, !dbg !2131
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2131
  %69 = call i32 @Port_HudSwap() #7, !dbg !2132
  %70 = icmp eq i32 %68, %69, !dbg !2133
  %71 = select i1 %70, i32 16, i32 17, !dbg !2134
  call void @Port_GsMarker(i32 noundef %71) #7, !dbg !2135
  br label %72, !dbg !2136

72:                                               ; preds = %16, %17, %65
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !2136
  ret void, !dbg !2137
}

; Function Attrs: noimplicitfloat
declare dso_local void @HudGauge_GsBeginMask2() #2

; Function Attrs: noimplicitfloat
declare !dbg !2138 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local void @HudGauge_GsEndMask2() #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawHpBarCount(ptr noundef readonly captures(none) %0) #0 !dbg !2141 {
    #dbg_value(ptr %0, !2143, !DIExpression(), !2145)
  tail call void @HudGauge_UpdateHpBarCount() #8, !dbg !2146
    #dbg_value(i32 0, !2144, !DIExpression(), !2145)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i32, ptr %2, align 4, !dbg !2147
  %4 = icmp eq i32 %3, 0, !dbg !2149
  br i1 %4, label %19, label %5, !dbg !2150

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %7, !dbg !2150

7:                                                ; preds = %5, %7
  %8 = phi i32 [ 0, %5 ], [ %16, %7 ]
    #dbg_value(i32 %8, !2144, !DIExpression(), !2145)
  %9 = load ptr addrspace(271), ptr %6, align 4, !dbg !2151
  %10 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %8, !dbg !2153
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2153
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2153
  %13 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2154
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2155
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2154
  tail call void @HudSprite_Draw(ptr noundef %12, ptr noundef %15, i32 noundef 0) #7, !dbg !2156
  %16 = add nuw i32 %8, 1, !dbg !2157
    #dbg_value(i32 %16, !2144, !DIExpression(), !2145)
  %17 = load i32, ptr %2, align 4, !dbg !2147
  %18 = icmp ult i32 %16, %17, !dbg !2158
  br i1 %18, label %7, label %19, !dbg !2159, !llvm.loop !2160

19:                                               ; preds = %7, %1
  ret void, !dbg !2163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawBlast() #0 !dbg !2164 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2165
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2166
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2166
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1064, !dbg !2165
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2167
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %5) #7, !dbg !2168
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudGauge_GsBeginMask) #7, !dbg !2169
  %6 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2170
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !2171
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2171
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1036, !dbg !2170
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2172
  %11 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2173
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2174
  tail call void @HudSprite_Draw(ptr noundef %10, ptr noundef %12, i32 noundef 1) #7, !dbg !2175
  %13 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2176
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2177
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2177
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1064, !dbg !2176
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2178
  %18 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2179
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2180
  tail call void @HudSprite_Draw(ptr noundef %17, ptr noundef %19, i32 noundef 0) #7, !dbg !2181
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudGauge_GsEndMask) #7, !dbg !2182
  %20 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2183
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2184
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2184
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 980, !dbg !2183
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2185
  %25 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2186
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2187
  tail call void @HudSprite_Draw(ptr noundef %24, ptr noundef %26, i32 noundef 0) #7, !dbg !2188
  %27 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2189
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !2190
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !2190
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2100, !dbg !2189
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2191
  %32 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !2192
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !2193
  tail call void @HudSprite_Draw(ptr noundef %31, ptr noundef %33, i32 noundef 0) #7, !dbg !2194
  ret void, !dbg !2195
}

; Function Attrs: noimplicitfloat
declare !dbg !2196 dso_local void @HudSprite_DrawAlphaClear(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_ClearFaceTexMark() local_unnamed_addr #0 !dbg !2199 {
    #dbg_value(i32 0, !2201, !DIExpression(), !2207)
    #dbg_value(i32 0, !2201, !DIExpression(), !2207)
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2208
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 488, !dbg !2209
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2208
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2210
  br i1 %4, label %12, label %5, !dbg !2211

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !2212
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2213
    #dbg_value(ptr addrspace(271) %7, !2202, !DIExpression(), !2214)
  %8 = tail call i32 @Port_HudSwap() #7, !dbg !2215
  %9 = getelementptr inbounds %struct.HudBTex, ptr addrspace(271) %7, i32 %8, !dbg !2216
    #dbg_value(ptr addrspace(271) %9, !2202, !DIExpression(), !2214)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2217
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !2218
  %11 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2208
  br label %12, !dbg !2219

12:                                               ; preds = %0, %5
  %13 = phi ptr addrspace(271) [ %1, %0 ], [ %11, %5 ], !dbg !2208
    #dbg_value(i32 1, !2201, !DIExpression(), !2207)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 492, !dbg !2208
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2208
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2220
  br i1 %16, label %24, label %17, !dbg !2221

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !2212
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2222
    #dbg_value(ptr addrspace(271) %19, !2202, !DIExpression(), !2214)
  %20 = tail call i32 @Port_HudSwap() #7, !dbg !2215
  %21 = xor i32 %20, 1, !dbg !2223
  %22 = getelementptr inbounds %struct.HudBTex, ptr addrspace(271) %19, i32 %21, !dbg !2224
    #dbg_value(ptr addrspace(271) %22, !2202, !DIExpression(), !2214)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 40, !dbg !2217
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !2225
  br label %24, !dbg !2219

24:                                               ; preds = %17, %12
    #dbg_value(i32 2, !2201, !DIExpression(), !2207)
  ret void, !dbg !2226
}

; Function Attrs: noimplicitfloat
declare !dbg !2227 dso_local i32 @Port_HudSwap() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawFace(ptr noundef readonly captures(none) %0) #0 !dbg !2230 {
    #dbg_value(ptr %0, !2232, !DIExpression(), !2246)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2247
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 496, !dbg !2248
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2249
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2249
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %5, !dbg !2247
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2247
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !2250
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2251
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 488, !dbg !2252
  %11 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %5, !dbg !2253
  store ptr addrspace(271) %9, ptr addrspace(271) %11, align 4, !dbg !2254
  %12 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2255
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 488, !dbg !2256
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !2257
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2257
  %16 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %13, i32 %15, !dbg !2255
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2255
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2258
  br i1 %18, label %97, label %19, !dbg !2259

19:                                               ; preds = %1
    #dbg_value(i32 0, !2201, !DIExpression(), !2260)
  %20 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2262
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !2263
  br i1 %21, label %29, label %22, !dbg !2264

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !2265
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2266
    #dbg_value(ptr addrspace(271) %24, !2202, !DIExpression(), !2267)
  %25 = tail call i32 @Port_HudSwap() #7, !dbg !2268
  %26 = getelementptr inbounds %struct.HudBTex, ptr addrspace(271) %24, i32 %25, !dbg !2269
    #dbg_value(ptr addrspace(271) %26, !2202, !DIExpression(), !2267)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !2270
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !2271
  %28 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2262
  br label %29, !dbg !2272

29:                                               ; preds = %22, %19
  %30 = phi ptr addrspace(271) [ %12, %19 ], [ %28, %22 ], !dbg !2262
    #dbg_value(i32 1, !2201, !DIExpression(), !2260)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 492, !dbg !2262
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !2262
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !2273
  br i1 %33, label %41, label %34, !dbg !2274

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !2265
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !2275
    #dbg_value(ptr addrspace(271) %36, !2202, !DIExpression(), !2267)
  %37 = tail call i32 @Port_HudSwap() #7, !dbg !2268
  %38 = xor i32 %37, 1, !dbg !2276
  %39 = getelementptr inbounds %struct.HudBTex, ptr addrspace(271) %36, i32 %38, !dbg !2277
    #dbg_value(ptr addrspace(271) %39, !2202, !DIExpression(), !2267)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 40, !dbg !2270
  store i32 0, ptr addrspace(271) %40, align 4, !dbg !2278
  br label %41, !dbg !2272

41:                                               ; preds = %29, %34
    #dbg_value(i32 2, !2201, !DIExpression(), !2260)
    #dbg_value(i32 0, !2233, !DIExpression(), !2246)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %43 = load i32, ptr %42, align 4, !dbg !2279
  %44 = icmp eq i32 %43, 0, !dbg !2280
  br i1 %44, label %97, label %45, !dbg !2281

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %47, !dbg !2281

47:                                               ; preds = %45, %81
  %48 = phi i32 [ 0, %45 ], [ %94, %81 ]
    #dbg_value(i32 %48, !2233, !DIExpression(), !2246)
  %49 = load ptr addrspace(271), ptr %46, align 4, !dbg !2282
  %50 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %49, i32 %48, !dbg !2283
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2284
    #dbg_value(ptr addrspace(271) %51, !2234, !DIExpression(), !2246)
  %52 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2285
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 36, !dbg !2286
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !2286
  %55 = tail call i32 @Port_HudSwap() #7, !dbg !2287
  %56 = xor i32 %55, %54, !dbg !2288
    #dbg_value(i32 %56, !2235, !DIExpression(), !2289)
  %57 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2290
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 488, !dbg !2291
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 36, !dbg !2292
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !2292
  %61 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %58, i32 %60, !dbg !2290
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !2293
    #dbg_value(ptr addrspace(271) %62, !2241, !DIExpression(), !2289)
    #dbg_value(ptr addrspace(271) %51, !2242, !DIExpression(), !2289)
  %63 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2294
  %64 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !2295
  tail call void @HudSprite_InitTex(ptr noundef %63, ptr noundef %64, i32 noundef %56, i32 noundef 0) #7, !dbg !2296
  %65 = load i32, ptr @sHudMiniWho, align 4, !dbg !2297
  %66 = icmp sgt i32 %65, -1, !dbg !2299
  br i1 %66, label %72, label %67, !dbg !2300

67:                                               ; preds = %47
  %68 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2301
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 36, !dbg !2302
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2302
  %71 = tail call i32 @Port_HudFighter(i32 noundef %70) #7, !dbg !2303
  br label %72, !dbg !2297

72:                                               ; preds = %47, %67
  %73 = phi i32 [ %71, %67 ], [ %65, %47 ], !dbg !2297
  %74 = tail call ptr @BtlCtrl_GetObj(i32 noundef %73) #7, !dbg !2304
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 2624, !dbg !2305
  %76 = load i32, ptr %75, align 4, !dbg !2305
  %77 = and i32 %76, 262144, !dbg !2306
  %78 = icmp eq i32 %77, 0, !dbg !2307
  br i1 %78, label %80, label %79, !dbg !2308

79:                                               ; preds = %72
  tail call void @HudSprite_SetColor(ptr noundef %63, i32 noundef 128, i32 noundef 80, i32 noundef 112, i32 noundef 128) #7, !dbg !2309
  br label %81, !dbg !2311

80:                                               ; preds = %72
  tail call void @HudSprite_SetColor(ptr noundef %63, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !2312
  br label %81

81:                                               ; preds = %80, %79
  %82 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2314
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 36, !dbg !2315
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !2315
  %85 = tail call i32 @Port_HudSwap() #7, !dbg !2316
  %86 = xor i32 %85, %84, !dbg !2317
    #dbg_value(i32 %86, !2243, !DIExpression(), !2318)
    #dbg_value(ptr addrspace(271) %51, !2245, !DIExpression(), !2318)
  tail call void @HudSprite_SetMirror(ptr noundef %63, i32 noundef %86) #7, !dbg !2319
  %87 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2320
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 488, !dbg !2321
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 36, !dbg !2322
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !2322
  %91 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %88, i32 %90, !dbg !2320
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !2320
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2320
  tail call void @HudSprite_DrawAt(ptr noundef %63, ptr noundef %93, i32 noundef 0, i32 noundef 11264, i32 noundef 11472) #7, !dbg !2323
  %94 = add nuw i32 %48, 1, !dbg !2324
    #dbg_value(i32 %94, !2233, !DIExpression(), !2246)
  %95 = load i32, ptr %42, align 4, !dbg !2279
  %96 = icmp ult i32 %94, %95, !dbg !2325
  br i1 %96, label %47, label %97, !dbg !2326, !llvm.loop !2327

97:                                               ; preds = %81, %41, %1
  ret void, !dbg !2330
}

; Function Attrs: noimplicitfloat
declare !dbg !2331 dso_local ptr @BtlCtrl_GetObj(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2335 dso_local void @HudSprite_SetMirror(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2336 dso_local void @HudSprite_DrawAt(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawSprites(ptr noundef readonly captures(none) %0) #0 !dbg !2339 {
    #dbg_value(ptr %0, !2341, !DIExpression(), !2343)
    #dbg_value(i32 0, !2342, !DIExpression(), !2343)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i32, ptr %2, align 4, !dbg !2344
  %4 = icmp eq i32 %3, 0, !dbg !2346
  br i1 %4, label %25, label %5, !dbg !2347

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %7, !dbg !2347

7:                                                ; preds = %5, %21
  %8 = phi i32 [ 0, %5 ], [ %22, %21 ]
    #dbg_value(i32 %8, !2342, !DIExpression(), !2343)
  %9 = load ptr addrspace(271), ptr %6, align 4, !dbg !2348
  %10 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %8, !dbg !2351
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2351
  %12 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2352
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2353
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2353
  %15 = icmp eq ptr addrspace(271) %11, %14, !dbg !2354
  %16 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2355
  br i1 %15, label %17, label %18, !dbg !2356

17:                                               ; preds = %7
  tail call fastcc void @HudGauge_DrawWideFrame(ptr noundef %16, i32 noundef 0) #8, !dbg !2357
  br label %21, !dbg !2359

18:                                               ; preds = %7
  %19 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2360
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2361
  tail call void @HudSprite_Draw(ptr noundef %16, ptr noundef %20, i32 noundef 0) #7, !dbg !2362
  br label %21, !dbg !2363

21:                                               ; preds = %18, %17
  %22 = add nuw i32 %8, 1, !dbg !2364
    #dbg_value(i32 %22, !2342, !DIExpression(), !2343)
  %23 = load i32, ptr %2, align 4, !dbg !2344
  %24 = icmp ult i32 %22, %23, !dbg !2365
  br i1 %24, label %7, label %25, !dbg !2366, !llvm.loop !2367

25:                                               ; preds = %21, %1
  ret void, !dbg !2370
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SelectSide(i32 noundef %0) local_unnamed_addr #0 !dbg !2371 {
    #dbg_value(i32 %0, !2373, !DIExpression(), !2376)
  %2 = tail call i32 @Port_HudSwap() #7, !dbg !2377
  %3 = icmp ne i32 %0, %2, !dbg !2378
  %4 = zext i1 %3 to i32, !dbg !2379
    #dbg_value(i32 %4, !2374, !DIExpression(), !2376)
  %5 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2380
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2381
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !2382
  %7 = tail call i32 @Port_HudSwap() #7, !dbg !2383
  %8 = icmp eq i32 %0, %7, !dbg !2384
  %9 = select i1 %8, i32 16, i32 17, !dbg !2384
  tail call void @Port_GsMarker(i32 noundef %9) #7, !dbg !2385
  %10 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2386
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !2387
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2387
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2388
  %14 = and i32 %13, -3, !dbg !2389
  %15 = select i1 %3, i32 2, i32 0, !dbg !2390
  %16 = or disjoint i32 %14, %15, !dbg !2391
  store i32 %16, ptr addrspace(271) %12, align 4, !dbg !2392
  %17 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2393
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !2394
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2394
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 980, !dbg !2393
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2395
  tail call void @HudSprite_SetMirror(ptr noundef %21, i32 noundef %4) #7, !dbg !2396
  %22 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2397
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !2398
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2398
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2100, !dbg !2397
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2399
  tail call void @HudSprite_SetMirror(ptr noundef %26, i32 noundef %4) #7, !dbg !2400
    #dbg_value(i32 0, !2375, !DIExpression(), !2376)
    #dbg_value(i32 0, !2375, !DIExpression(), !2376)
  %27 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2401
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !2404
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !2404
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1204, !dbg !2401
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2405
  tail call void @HudSprite_SetMirror(ptr noundef %31, i32 noundef %4) #7, !dbg !2406
    #dbg_value(i32 1, !2375, !DIExpression(), !2376)
  %32 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2401
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !2404
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2404
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1232, !dbg !2401
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2405
  tail call void @HudSprite_SetMirror(ptr noundef %36, i32 noundef %4) #7, !dbg !2406
    #dbg_value(i32 2, !2375, !DIExpression(), !2376)
  %37 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2401
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !2404
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2404
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1260, !dbg !2401
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2405
  tail call void @HudSprite_SetMirror(ptr noundef %41, i32 noundef %4) #7, !dbg !2406
    #dbg_value(i32 3, !2375, !DIExpression(), !2376)
  %42 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2401
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !2404
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2404
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1288, !dbg !2401
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2405
  tail call void @HudSprite_SetMirror(ptr noundef %46, i32 noundef %4) #7, !dbg !2406
    #dbg_value(i32 4, !2375, !DIExpression(), !2376)
  ret void, !dbg !2407
}

; Function Attrs: noimplicitfloat
declare !dbg !2408 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_SetHp(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !2409 {
    #dbg_value(i32 %0, !2413, !DIExpression(), !2415)
    #dbg_value(i32 %1, !2414, !DIExpression(), !2415)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2416
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2417
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2416
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !2418
  ret void, !dbg !2419
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SetKi(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2420 {
    #dbg_value(i32 %0, !2422, !DIExpression(), !2424)
    #dbg_value(i32 %1, !2423, !DIExpression(), !2424)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2425
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !2427
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2425
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2425
  %7 = sdiv i32 %6, 20000, !dbg !2428
  %8 = sdiv i32 %1, 20000, !dbg !2429
  %9 = icmp slt i32 %7, %8, !dbg !2430
  br i1 %9, label %10, label %21, !dbg !2431

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136, !dbg !2432
  %12 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %11, i32 %0, !dbg !2434
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2435
  tail call void @Ramp_Start(ptr noundef %13, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !2436
  %14 = icmp sgt i32 %1, 99999, !dbg !2437
  %15 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2439
  br i1 %14, label %16, label %21, !dbg !2440

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 184, !dbg !2441
  %18 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %17, i32 %0, !dbg !2443
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2444
  tail call void @Ramp_Start(ptr noundef %19, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !2445
  %20 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2439
  br label %21, !dbg !2446

21:                                               ; preds = %10, %16, %2
  %22 = phi ptr addrspace(271) [ %15, %10 ], [ %20, %16 ], [ %3, %2 ], !dbg !2439
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 120, !dbg !2447
  %24 = getelementptr inbounds i32, ptr addrspace(271) %23, i32 %0, !dbg !2439
  store i32 %1, ptr addrspace(271) %24, align 4, !dbg !2448
  ret void, !dbg !2449
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_SetMaxPower(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !2450 {
    #dbg_value(i32 %0, !2452, !DIExpression(), !2454)
    #dbg_value(i32 %1, !2453, !DIExpression(), !2454)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2455
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !2456
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2455
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !2457
  ret void, !dbg !2458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SetBlast(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2459 {
    #dbg_value(i32 %0, !2461, !DIExpression(), !2463)
    #dbg_value(i32 %1, !2462, !DIExpression(), !2463)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2464
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !2466
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2464
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2464
  %7 = sdiv i32 %6, 100000, !dbg !2467
  %8 = sdiv i32 %1, 100000, !dbg !2468
  %9 = icmp slt i32 %7, %8, !dbg !2469
  br i1 %9, label %10, label %15, !dbg !2470

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !2471
  %12 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %11, i32 %0, !dbg !2473
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2474
  tail call void @Ramp_Start(ptr noundef %13, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !2475
  %14 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2476
  br label %15, !dbg !2477

15:                                               ; preds = %10, %2
  %16 = phi ptr addrspace(271) [ %14, %10 ], [ %3, %2 ], !dbg !2476
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 112, !dbg !2478
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !2476
  store i32 %1, ptr addrspace(271) %18, align 4, !dbg !2479
  ret void, !dbg !2480
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SetStatIcons(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2481 {
    #dbg_value(i32 %0, !2483, !DIExpression(), !2488)
    #dbg_value(i32 %1, !2484, !DIExpression(), !2488)
    #dbg_value(i32 %2, !2485, !DIExpression(), !2488)
    #dbg_value(i32 0, !2486, !DIExpression(), !2488)
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2489
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !2491
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %0, !dbg !2489
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2489
  %8 = icmp eq i32 %1, %7, !dbg !2492
  br i1 %8, label %12, label %9, !dbg !2493

9:                                                ; preds = %3
  %10 = and i32 %2, %1, !dbg !2494
  %11 = xor i32 %1, -1, !dbg !2495
  br label %25, !dbg !2493

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !2496
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %0, !dbg !2497
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2497
  %16 = and i32 %2, %1, !dbg !2498
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !2499
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !2500
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2500
  %20 = xor i32 %1, -1, !dbg !2501
  %21 = and i32 %19, %20, !dbg !2502
  %22 = and i32 %21, %15, !dbg !2502
  %23 = or i32 %22, %16, !dbg !2503
  %24 = icmp eq i32 %15, %23, !dbg !2504
  br i1 %24, label %85, label %25, !dbg !2505

25:                                               ; preds = %9, %12
  %26 = phi i32 [ %11, %9 ], [ %20, %12 ], !dbg !2495
  %27 = phi i32 [ %10, %9 ], [ %16, %12 ], !dbg !2494
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !2506
  %29 = getelementptr inbounds i32, ptr addrspace(271) %28, i32 %0, !dbg !2507
  store i32 %7, ptr addrspace(271) %29, align 4, !dbg !2508
  %30 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2509
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 288, !dbg !2510
  %32 = getelementptr inbounds i32, ptr addrspace(271) %31, i32 %0, !dbg !2509
  store i32 %1, ptr addrspace(271) %32, align 4, !dbg !2511
  %33 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2512
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 312, !dbg !2513
  %35 = getelementptr inbounds i32, ptr addrspace(271) %34, i32 %0, !dbg !2512
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2512
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 296, !dbg !2514
  %38 = getelementptr inbounds i32, ptr addrspace(271) %37, i32 %0, !dbg !2515
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2515
  %40 = and i32 %36, %26, !dbg !2516
  %41 = and i32 %40, %39, !dbg !2517
  %42 = or disjoint i32 %41, %27, !dbg !2518
  store i32 %42, ptr addrspace(271) %38, align 4, !dbg !2519
  %43 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2520
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 432, !dbg !2521
  %45 = getelementptr inbounds i32, ptr addrspace(271) %44, i32 %0, !dbg !2520
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !2522
  %46 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2523
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 352, !dbg !2524
  %48 = getelementptr inbounds [4 x i32], ptr addrspace(271) %47, i32 %0, !dbg !2523
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2523
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 320, !dbg !2525
  %51 = getelementptr inbounds [4 x i32], ptr addrspace(271) %50, i32 %0, !dbg !2526
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2526
  %53 = tail call ptr @memcpy(ptr noundef %49, ptr noundef %52, i32 noundef 16) #7, !dbg !2527
    #dbg_value(i32 0, !2487, !DIExpression(), !2488)
    #dbg_value(i32 0, !2486, !DIExpression(), !2488)
  %54 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2528
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 288, !dbg !2532
  %56 = getelementptr inbounds i32, ptr addrspace(271) %55, i32 %0, !dbg !2528
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !2528
  %58 = and i32 %57, 1, !dbg !2533
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 320, !dbg !2534
  %60 = getelementptr inbounds [4 x i32], ptr addrspace(271) %59, i32 %0, !dbg !2534
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !2534
    #dbg_value(i32 %58, !2486, !DIExpression(), !2488)
    #dbg_value(i32 1, !2487, !DIExpression(), !2488)
  %61 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2528
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 288, !dbg !2532
  %63 = getelementptr inbounds i32, ptr addrspace(271) %62, i32 %0, !dbg !2528
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2528
  %65 = mul nuw nsw i32 %58, 24, !dbg !2534
  %66 = getelementptr [4 x i32], ptr addrspace(271) %61, i32 %0, !dbg !2534
  %67 = getelementptr i8, ptr addrspace(271) %66, i32 324, !dbg !2534
  store i32 %65, ptr addrspace(271) %67, align 4, !dbg !2534
  %68 = lshr i32 %64, 1, !dbg !2535
  %69 = and i32 %68, 1, !dbg !2535
  %70 = add nuw nsw i32 %58, %69, !dbg !2535
    #dbg_value(i32 %70, !2486, !DIExpression(), !2488)
    #dbg_value(i32 2, !2487, !DIExpression(), !2488)
  %71 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2528
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 288, !dbg !2532
  %73 = getelementptr inbounds i32, ptr addrspace(271) %72, i32 %0, !dbg !2528
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !2528
  %75 = mul nuw nsw i32 %70, 24, !dbg !2534
  %76 = getelementptr [4 x i32], ptr addrspace(271) %71, i32 %0, !dbg !2534
  %77 = getelementptr i8, ptr addrspace(271) %76, i32 328, !dbg !2534
  store i32 %75, ptr addrspace(271) %77, align 4, !dbg !2534
  %78 = lshr i32 %74, 2, !dbg !2536
  %79 = and i32 %78, 1, !dbg !2536
  %80 = add nuw nsw i32 %70, %79, !dbg !2536
    #dbg_value(i32 %80, !2486, !DIExpression(), !2488)
    #dbg_value(i32 3, !2487, !DIExpression(), !2488)
  %81 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2528
  %82 = mul nuw nsw i32 %80, 24, !dbg !2534
  %83 = getelementptr [4 x i32], ptr addrspace(271) %81, i32 %0, !dbg !2534
  %84 = getelementptr i8, ptr addrspace(271) %83, i32 332, !dbg !2534
  store i32 %82, ptr addrspace(271) %84, align 4, !dbg !2534
  br label %85, !dbg !2537

85:                                               ; preds = %25, %12
  ret void, !dbg !2537
}

; Function Attrs: noimplicitfloat
declare !dbg !2538 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_SetKiReserve(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !2543 {
    #dbg_value(i32 %0, !2545, !DIExpression(), !2547)
    #dbg_value(i32 %1, !2546, !DIExpression(), !2547)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2548
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 304, !dbg !2549
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2548
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !2550
  ret void, !dbg !2551
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_ShakeHp(i32 noundef %0, i16 noundef %1, i16 noundef %2) local_unnamed_addr #4 !dbg !2552 {
    #dbg_value(i32 %0, !2556, !DIExpression(), !2559)
    #dbg_value(i16 %1, !2557, !DIExpression(), !2559)
    #dbg_value(i16 %2, !2558, !DIExpression(), !2559)
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2560
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2561
  %6 = getelementptr inbounds [3 x %struct.HudBShake], ptr addrspace(271) %5, i32 %0, !dbg !2560
  store i16 %1, ptr addrspace(271) %6, align 4, !dbg !2562
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2563
  %8 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %7, i32 %0, !dbg !2563
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 14, !dbg !2564
  store i16 %2, ptr addrspace(271) %9, align 2, !dbg !2565
  %10 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2566
  %11 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %10, i32 %0, !dbg !2566
  %12 = getelementptr i8, ptr addrspace(271) %11, i32 16, !dbg !2566
  store i16 %1, ptr addrspace(271) %12, align 4, !dbg !2567
  %13 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2568
  %14 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %13, i32 %0, !dbg !2568
  %15 = getelementptr i8, ptr addrspace(271) %14, i32 18, !dbg !2569
  store i16 %2, ptr addrspace(271) %15, align 2, !dbg !2570
  ret void, !dbg !2571
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_ShakeKi(i32 noundef %0, i16 noundef %1, i16 noundef %2) local_unnamed_addr #4 !dbg !2572 {
    #dbg_value(i32 %0, !2574, !DIExpression(), !2577)
    #dbg_value(i16 %1, !2575, !DIExpression(), !2577)
    #dbg_value(i16 %2, !2576, !DIExpression(), !2577)
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2578
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !2579
  %6 = getelementptr inbounds [3 x %struct.HudBShake], ptr addrspace(271) %5, i32 %0, !dbg !2578
  store i16 %1, ptr addrspace(271) %6, align 4, !dbg !2580
  %7 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2581
  %8 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %7, i32 %0, !dbg !2581
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 14, !dbg !2582
  store i16 %2, ptr addrspace(271) %9, align 2, !dbg !2583
  %10 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2584
  %11 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %10, i32 %0, !dbg !2584
  %12 = getelementptr i8, ptr addrspace(271) %11, i32 20, !dbg !2584
  store i16 %1, ptr addrspace(271) %12, align 4, !dbg !2585
  %13 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2586
  %14 = getelementptr [3 x %struct.HudBShake], ptr addrspace(271) %13, i32 %0, !dbg !2586
  %15 = getelementptr i8, ptr addrspace(271) %14, i32 22, !dbg !2587
  store i16 %2, ptr addrspace(271) %15, align 2, !dbg !2588
  ret void, !dbg !2589
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudGauge_SetFighter(i32 noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !2590 {
    #dbg_value(i32 %0, !2594, !DIExpression(), !2596)
    #dbg_value(ptr %1, !2595, !DIExpression(), !2596)
  %3 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2597
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2598
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496, !dbg !2599
  %6 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %5, i32 %0, !dbg !2598
  store ptr addrspace(271) %3, ptr addrspace(271) %6, align 4, !dbg !2600
  ret void, !dbg !2601
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SlideOut(float noundef %0) local_unnamed_addr #0 !dbg !2602 {
    #dbg_value(float %0, !2606, !DIExpression(), !2607)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2608
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 560, !dbg !2609
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2610
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !2611
  ret void, !dbg !2612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SlideIn(float noundef %0) local_unnamed_addr #0 !dbg !2613 {
    #dbg_value(float %0, !2615, !DIExpression(), !2616)
  %2 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2617
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 560, !dbg !2618
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2619
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !2620
  ret void, !dbg !2621
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_SetSwitching(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2622 {
    #dbg_value(i32 %0, !2624, !DIExpression(), !2626)
    #dbg_value(i32 %1, !2625, !DIExpression(), !2626)
  %3 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2627
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 504, !dbg !2629
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2627
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2627
  %7 = icmp eq i32 %6, %1, !dbg !2630
  br i1 %7, label %21, label %8, !dbg !2631

8:                                                ; preds = %2
  %9 = icmp eq i32 %1, 0, !dbg !2632
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !2635
  %11 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %10, i32 %0, !dbg !2635
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2635
  br i1 %9, label %14, label %13, !dbg !2636

13:                                               ; preds = %8
  tail call void @Ramp_Start(ptr noundef %12, float noundef 0x3FD3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !2637
  br label %21, !dbg !2639

14:                                               ; preds = %8
  tail call void @Ramp_Start(ptr noundef %12, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !2641
  %15 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2643
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !2645
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !2643
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !2646
  %18 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2647
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 128, !dbg !2648
  %20 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %0, !dbg !2647
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !2649
  br label %21, !dbg !2650

21:                                               ; preds = %13, %14, %2
  %22 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2651
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 504, !dbg !2652
  %24 = getelementptr inbounds i32, ptr addrspace(271) %23, i32 %0, !dbg !2651
  store i32 %1, ptr addrspace(271) %24, align 4, !dbg !2653
  ret void, !dbg !2654
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2655 {
    #dbg_value(ptr %0, !2660, !DIExpression(), !2665)
    #dbg_value(ptr %1, !2661, !DIExpression(), !2665)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 648, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !2666
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2667
  store ptr addrspace(271) %4, ptr @gHudGauge, align 4, !dbg !2668
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 648) #7, !dbg !2669
  %6 = tail call ptr @Heap_Alloc(i32 noundef 2128, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !2670
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2671
  %8 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2672
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2673
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !2674
  %10 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2675
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2676
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2676
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2675
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 2128) #7, !dbg !2677
  %15 = tail call ptr @Heap_Alloc(i32 noundef 672, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !2678
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2679
  %17 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2680
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2681
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !2682
  %19 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2683
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !2684
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2684
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2683
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 672) #7, !dbg !2685
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2686
  %25 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2687
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !2688
    #dbg_value(i32 0, !2664, !DIExpression(), !2665)
    #dbg_value(i32 0, !2664, !DIExpression(), !2665)
  %26 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2689
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 432, !dbg !2692
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2693
    #dbg_value(i32 1, !2664, !DIExpression(), !2665)
  %28 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2689
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 436, !dbg !2689
  store i32 -1, ptr addrspace(271) %29, align 4, !dbg !2694
    #dbg_value(i32 2, !2664, !DIExpression(), !2665)
    #dbg_value(i32 0, !2664, !DIExpression(), !2665)
  %30 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2695
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 488, !dbg !2698
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 4, !dbg !2699
  %32 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2700
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 496, !dbg !2701
  store ptr addrspace(271) null, ptr addrspace(271) %33, align 4, !dbg !2702
    #dbg_value(i32 1, !2664, !DIExpression(), !2665)
  %34 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2695
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 492, !dbg !2695
  store ptr addrspace(271) null, ptr addrspace(271) %35, align 4, !dbg !2703
  %36 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2700
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 500, !dbg !2700
  store ptr addrspace(271) null, ptr addrspace(271) %37, align 4, !dbg !2704
    #dbg_value(i32 2, !2664, !DIExpression(), !2665)
  %38 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2705
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !2706
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2706
    #dbg_value(ptr addrspace(271) %40, !2662, !DIExpression(), !2665)
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2707
  tail call void @HudSprite_InitTex(ptr noundef %41, ptr noundef %1, i32 noundef 6, i32 noundef 0) #7, !dbg !2708
  tail call void @HudSprite_Move(ptr noundef %41, i32 noundef 0, i32 noundef 0) #7, !dbg !2709
  %42 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2710
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !2711
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2711
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 196, !dbg !2712
    #dbg_value(ptr addrspace(271) %45, !2662, !DIExpression(), !2665)
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2713
  tail call void @HudSprite_InitTex(ptr noundef %46, ptr noundef %1, i32 noundef 8, i32 noundef 0) #7, !dbg !2714
  tail call void @HudSprite_SetRect(ptr noundef %46, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2715
  tail call void @HudSprite_SetUv(ptr noundef %46, i32 noundef 0, i32 noundef 160, i32 noundef 48, i32 noundef 64) #7, !dbg !2716
  tail call void @HudSprite_Move(ptr noundef %46, i32 noundef 160, i32 noundef 0) #7, !dbg !2717
  %47 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2718
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !2719
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !2719
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 224, !dbg !2720
    #dbg_value(ptr addrspace(271) %50, !2662, !DIExpression(), !2665)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2721
  tail call void @HudSprite_InitTex(ptr noundef %51, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2722
  tail call void @HudSprite_SetRect(ptr noundef %51, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2723
  tail call void @HudSprite_SetUv(ptr noundef %51, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2724
  tail call void @HudSprite_Move(ptr noundef %51, i32 noundef 0, i32 noundef 0) #7, !dbg !2725
  %52 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2726
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2727
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2727
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 140, !dbg !2728
    #dbg_value(ptr addrspace(271) %55, !2662, !DIExpression(), !2665)
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !2729
  tail call void @HudSprite_InitTex(ptr noundef %56, ptr noundef %1, i32 noundef 8, i32 noundef 0) #7, !dbg !2730
  tail call void @HudSprite_SetRect(ptr noundef %56, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2731
  tail call void @HudSprite_SetUv(ptr noundef %56, i32 noundef 0, i32 noundef 160, i32 noundef 48, i32 noundef 64) #7, !dbg !2732
  tail call void @HudSprite_Move(ptr noundef %56, i32 noundef 160, i32 noundef 0) #7, !dbg !2733
  %57 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2734
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !2735
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2735
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 168, !dbg !2736
    #dbg_value(ptr addrspace(271) %60, !2662, !DIExpression(), !2665)
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2737
  tail call void @HudSprite_InitTex(ptr noundef %61, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2738
  tail call void @HudSprite_SetRect(ptr noundef %61, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2739
  tail call void @HudSprite_SetUv(ptr noundef %61, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2740
  tail call void @HudSprite_Move(ptr noundef %61, i32 noundef 0, i32 noundef 0) #7, !dbg !2741
  %62 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2742
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !2743
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !2743
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 56, !dbg !2744
    #dbg_value(ptr addrspace(271) %65, !2662, !DIExpression(), !2665)
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !2745
  tail call void @HudSprite_InitTex(ptr noundef %66, ptr noundef %1, i32 noundef 8, i32 noundef 0) #7, !dbg !2746
  tail call void @HudSprite_SetRect(ptr noundef %66, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2747
  tail call void @HudSprite_SetUv(ptr noundef %66, i32 noundef 0, i32 noundef 160, i32 noundef 48, i32 noundef 64) #7, !dbg !2748
  tail call void @HudSprite_Move(ptr noundef %66, i32 noundef 160, i32 noundef 0) #7, !dbg !2749
  %67 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2750
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !2751
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !2751
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 84, !dbg !2752
    #dbg_value(ptr addrspace(271) %70, !2662, !DIExpression(), !2665)
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !2753
  tail call void @HudSprite_InitTex(ptr noundef %71, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2754
  tail call void @HudSprite_SetRect(ptr noundef %71, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2755
  tail call void @HudSprite_SetUv(ptr noundef %71, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2756
  tail call void @HudSprite_Move(ptr noundef %71, i32 noundef 0, i32 noundef 0) #7, !dbg !2757
  %72 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2758
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4, !dbg !2759
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !2759
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 28, !dbg !2760
    #dbg_value(ptr addrspace(271) %75, !2662, !DIExpression(), !2665)
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !2761
  tail call void @HudSprite_InitTex(ptr noundef %76, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2762
  tail call void @HudSprite_SetRect(ptr noundef %76, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2763
  tail call void @HudSprite_SetUv(ptr noundef %76, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2764
  tail call void @HudSprite_Move(ptr noundef %76, i32 noundef 0, i32 noundef 0) #7, !dbg !2765
  %77 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2766
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !2767
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2767
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 112, !dbg !2768
    #dbg_value(ptr addrspace(271) %80, !2662, !DIExpression(), !2665)
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !2769
  tail call void @HudSprite_InitTex(ptr noundef %81, ptr noundef %1, i32 noundef 8, i32 noundef 0) #7, !dbg !2770
  tail call void @HudSprite_SetRect(ptr noundef %81, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2771
  tail call void @HudSprite_SetUv(ptr noundef %81, i32 noundef 0, i32 noundef 160, i32 noundef 0, i32 noundef 16) #7, !dbg !2772
  tail call void @HudSprite_Move(ptr noundef %81, i32 noundef 0, i32 noundef 0) #7, !dbg !2773
  %82 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2774
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 4, !dbg !2775
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !2775
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 252, !dbg !2776
    #dbg_value(ptr addrspace(271) %85, !2662, !DIExpression(), !2665)
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !2777
  tail call void @HudSprite_InitTex(ptr noundef %86, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2778
  tail call void @HudSprite_SetRect(ptr noundef %86, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2779
  tail call void @HudSprite_SetUv(ptr noundef %86, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2780
  tail call void @HudSprite_Move(ptr noundef %86, i32 noundef 0, i32 noundef 0) #7, !dbg !2781
  %87 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2782
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 4, !dbg !2783
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2783
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 280, !dbg !2784
    #dbg_value(ptr addrspace(271) %90, !2662, !DIExpression(), !2665)
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !2785
  tail call void @HudSprite_InitTex(ptr noundef %91, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2786
  tail call void @HudSprite_SetRect(ptr noundef %91, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2787
  tail call void @HudSprite_SetUv(ptr noundef %91, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2788
  tail call void @HudSprite_Move(ptr noundef %91, i32 noundef 9, i32 noundef 0) #7, !dbg !2789
  %92 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2790
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 4, !dbg !2791
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !2791
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 308, !dbg !2792
    #dbg_value(ptr addrspace(271) %95, !2662, !DIExpression(), !2665)
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2793
  tail call void @HudSprite_InitTex(ptr noundef %96, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2794
  tail call void @HudSprite_SetRect(ptr noundef %96, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2795
  tail call void @HudSprite_SetUv(ptr noundef %96, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2796
  tail call void @HudSprite_Move(ptr noundef %96, i32 noundef 18, i32 noundef 0) #7, !dbg !2797
  %97 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2798
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 4, !dbg !2799
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !2799
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 336, !dbg !2800
    #dbg_value(ptr addrspace(271) %100, !2662, !DIExpression(), !2665)
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !2801
  tail call void @HudSprite_InitTex(ptr noundef %101, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2802
  tail call void @HudSprite_SetRect(ptr noundef %101, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2803
  tail call void @HudSprite_SetUv(ptr noundef %101, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2804
  tail call void @HudSprite_Move(ptr noundef %101, i32 noundef 27, i32 noundef 0) #7, !dbg !2805
  %102 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2806
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !2807
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !2807
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 364, !dbg !2808
    #dbg_value(ptr addrspace(271) %105, !2662, !DIExpression(), !2665)
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %106, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2810
  tail call void @HudSprite_SetRect(ptr noundef %106, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2811
  tail call void @HudSprite_SetUv(ptr noundef %106, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2812
  tail call void @HudSprite_Move(ptr noundef %106, i32 noundef 36, i32 noundef 0) #7, !dbg !2813
  %107 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2814
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !2815
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !2815
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 392, !dbg !2816
    #dbg_value(ptr addrspace(271) %110, !2662, !DIExpression(), !2665)
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !2817
  tail call void @HudSprite_InitTex(ptr noundef %111, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2818
  tail call void @HudSprite_SetRect(ptr noundef %111, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #7, !dbg !2819
  tail call void @HudSprite_SetUv(ptr noundef %111, i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 32) #7, !dbg !2820
  tail call void @HudSprite_Move(ptr noundef %111, i32 noundef 45, i32 noundef 0) #7, !dbg !2821
  %112 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2822
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 4, !dbg !2823
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !2823
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 420, !dbg !2824
    #dbg_value(ptr addrspace(271) %115, !2662, !DIExpression(), !2665)
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2825
  tail call void @HudSprite_InitTex(ptr noundef %116, ptr noundef %1, i32 noundef 8, i32 noundef 3) #7, !dbg !2826
  tail call void @HudSprite_SetRect(ptr noundef %116, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !2827
  tail call void @HudSprite_SetUv(ptr noundef %116, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !2828
  tail call void @HudSprite_Move(ptr noundef %116, i32 noundef 32, i32 noundef 0) #7, !dbg !2829
  %117 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2830
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !2831
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !2831
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 448, !dbg !2832
    #dbg_value(ptr addrspace(271) %120, !2662, !DIExpression(), !2665)
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !2833
  tail call void @HudSprite_InitTex(ptr noundef %121, ptr noundef %1, i32 noundef 8, i32 noundef 3) #7, !dbg !2834
  tail call void @HudSprite_SetRect(ptr noundef %121, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !2835
  tail call void @HudSprite_SetUv(ptr noundef %121, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !2836
  tail call void @HudSprite_Move(ptr noundef %121, i32 noundef 24, i32 noundef 0) #7, !dbg !2837
  %122 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2838
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 4, !dbg !2839
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !2839
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 476, !dbg !2840
    #dbg_value(ptr addrspace(271) %125, !2662, !DIExpression(), !2665)
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !2841
  tail call void @HudSprite_InitTex(ptr noundef %126, ptr noundef %1, i32 noundef 8, i32 noundef 3) #7, !dbg !2842
  tail call void @HudSprite_SetRect(ptr noundef %126, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !2843
  tail call void @HudSprite_SetUv(ptr noundef %126, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !2844
  tail call void @HudSprite_Move(ptr noundef %126, i32 noundef 16, i32 noundef 0) #7, !dbg !2845
  %127 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2846
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 4, !dbg !2847
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !2847
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 504, !dbg !2848
    #dbg_value(ptr addrspace(271) %130, !2662, !DIExpression(), !2665)
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !2849
  tail call void @HudSprite_InitTex(ptr noundef %131, ptr noundef %1, i32 noundef 8, i32 noundef 3) #7, !dbg !2850
  tail call void @HudSprite_SetRect(ptr noundef %131, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !2851
  tail call void @HudSprite_SetUv(ptr noundef %131, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !2852
  tail call void @HudSprite_Move(ptr noundef %131, i32 noundef 8, i32 noundef 0) #7, !dbg !2853
  %132 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2854
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !2855
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !2855
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 532, !dbg !2856
    #dbg_value(ptr addrspace(271) %135, !2662, !DIExpression(), !2665)
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !2857
  tail call void @HudSprite_InitTex(ptr noundef %136, ptr noundef %1, i32 noundef 8, i32 noundef 3) #7, !dbg !2858
  tail call void @HudSprite_SetRect(ptr noundef %136, i32 noundef 0, i32 noundef 14, i32 noundef 0, i32 noundef 17) #7, !dbg !2859
  tail call void @HudSprite_SetUv(ptr noundef %136, i32 noundef 16, i32 noundef 30, i32 noundef 16, i32 noundef 33) #7, !dbg !2860
  tail call void @HudSprite_Move(ptr noundef %136, i32 noundef 0, i32 noundef 0) #7, !dbg !2861
  %137 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2862
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 4, !dbg !2863
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !2863
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 560, !dbg !2864
    #dbg_value(ptr addrspace(271) %140, !2662, !DIExpression(), !2665)
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !2865
  tail call void @HudSprite_InitTex(ptr noundef %141, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2866
  tail call void @HudSprite_SetRect(ptr noundef %141, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2867
  tail call void @HudSprite_SetUv(ptr noundef %141, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2868
  tail call void @HudSprite_Move(ptr noundef %141, i32 noundef 28, i32 noundef 0) #7, !dbg !2869
  %142 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2870
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 4, !dbg !2871
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !2871
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 588, !dbg !2872
    #dbg_value(ptr addrspace(271) %145, !2662, !DIExpression(), !2665)
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !2873
  tail call void @HudSprite_InitTex(ptr noundef %146, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2874
  tail call void @HudSprite_SetRect(ptr noundef %146, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2875
  tail call void @HudSprite_SetUv(ptr noundef %146, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2876
  tail call void @HudSprite_Move(ptr noundef %146, i32 noundef 21, i32 noundef 0) #7, !dbg !2877
  %147 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2878
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !2879
  %149 = load ptr addrspace(271), ptr addrspace(271) %148, align 4, !dbg !2879
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 616, !dbg !2880
    #dbg_value(ptr addrspace(271) %150, !2662, !DIExpression(), !2665)
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !2881
  tail call void @HudSprite_InitTex(ptr noundef %151, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2882
  tail call void @HudSprite_SetRect(ptr noundef %151, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2883
  tail call void @HudSprite_SetUv(ptr noundef %151, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2884
  tail call void @HudSprite_Move(ptr noundef %151, i32 noundef 14, i32 noundef 0) #7, !dbg !2885
  %152 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2886
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 4, !dbg !2887
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !2887
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 644, !dbg !2888
    #dbg_value(ptr addrspace(271) %155, !2662, !DIExpression(), !2665)
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !2889
  tail call void @HudSprite_InitTex(ptr noundef %156, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2890
  tail call void @HudSprite_SetRect(ptr noundef %156, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2891
  tail call void @HudSprite_SetUv(ptr noundef %156, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2892
  tail call void @HudSprite_Move(ptr noundef %156, i32 noundef 7, i32 noundef 0) #7, !dbg !2893
  %157 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2894
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 4, !dbg !2895
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !2895
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 672, !dbg !2896
    #dbg_value(ptr addrspace(271) %160, !2662, !DIExpression(), !2665)
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !2897
  tail call void @HudSprite_InitTex(ptr noundef %161, ptr noundef %1, i32 noundef 8, i32 noundef 2) #7, !dbg !2898
  tail call void @HudSprite_SetRect(ptr noundef %161, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2899
  tail call void @HudSprite_SetUv(ptr noundef %161, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2900
  tail call void @HudSprite_Move(ptr noundef %161, i32 noundef 0, i32 noundef 0) #7, !dbg !2901
  %162 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2902
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 4, !dbg !2903
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !2903
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 700, !dbg !2904
    #dbg_value(ptr addrspace(271) %165, !2662, !DIExpression(), !2665)
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !2905
  tail call void @HudSprite_InitTex(ptr noundef %166, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2906
  tail call void @HudSprite_SetRect(ptr noundef %166, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2907
  tail call void @HudSprite_SetUv(ptr noundef %166, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2908
  tail call void @HudSprite_Move(ptr noundef %166, i32 noundef 28, i32 noundef 0) #7, !dbg !2909
  %167 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2910
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 4, !dbg !2911
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !2911
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 728, !dbg !2912
    #dbg_value(ptr addrspace(271) %170, !2662, !DIExpression(), !2665)
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !2913
  tail call void @HudSprite_InitTex(ptr noundef %171, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2914
  tail call void @HudSprite_SetRect(ptr noundef %171, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2915
  tail call void @HudSprite_SetUv(ptr noundef %171, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2916
  tail call void @HudSprite_Move(ptr noundef %171, i32 noundef 21, i32 noundef 0) #7, !dbg !2917
  %172 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2918
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 4, !dbg !2919
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !2919
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 756, !dbg !2920
    #dbg_value(ptr addrspace(271) %175, !2662, !DIExpression(), !2665)
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !2921
  tail call void @HudSprite_InitTex(ptr noundef %176, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2922
  tail call void @HudSprite_SetRect(ptr noundef %176, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2923
  tail call void @HudSprite_SetUv(ptr noundef %176, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2924
  tail call void @HudSprite_Move(ptr noundef %176, i32 noundef 14, i32 noundef 0) #7, !dbg !2925
  %177 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2926
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !2927
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !2927
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 784, !dbg !2928
    #dbg_value(ptr addrspace(271) %180, !2662, !DIExpression(), !2665)
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !2929
  tail call void @HudSprite_InitTex(ptr noundef %181, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2930
  tail call void @HudSprite_SetRect(ptr noundef %181, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2931
  tail call void @HudSprite_SetUv(ptr noundef %181, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2932
  tail call void @HudSprite_Move(ptr noundef %181, i32 noundef 7, i32 noundef 0) #7, !dbg !2933
  %182 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2934
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 4, !dbg !2935
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !2935
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 812, !dbg !2936
    #dbg_value(ptr addrspace(271) %185, !2662, !DIExpression(), !2665)
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !2937
  tail call void @HudSprite_InitTex(ptr noundef %186, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !2938
  tail call void @HudSprite_SetRect(ptr noundef %186, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2939
  tail call void @HudSprite_SetUv(ptr noundef %186, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2940
  tail call void @HudSprite_Move(ptr noundef %186, i32 noundef 0, i32 noundef 0) #7, !dbg !2941
  %187 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2942
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !2943
  %189 = load ptr addrspace(271), ptr addrspace(271) %188, align 4, !dbg !2943
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 840, !dbg !2944
    #dbg_value(ptr addrspace(271) %190, !2662, !DIExpression(), !2665)
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !2945
  tail call void @HudSprite_InitTex(ptr noundef %191, ptr noundef %1, i32 noundef 8, i32 noundef 5) #7, !dbg !2946
  tail call void @HudSprite_SetRect(ptr noundef %191, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2947
  tail call void @HudSprite_SetUv(ptr noundef %191, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2948
  tail call void @HudSprite_Move(ptr noundef %191, i32 noundef 28, i32 noundef 0) #7, !dbg !2949
  %192 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2950
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 4, !dbg !2951
  %194 = load ptr addrspace(271), ptr addrspace(271) %193, align 4, !dbg !2951
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 868, !dbg !2952
    #dbg_value(ptr addrspace(271) %195, !2662, !DIExpression(), !2665)
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !2953
  tail call void @HudSprite_InitTex(ptr noundef %196, ptr noundef %1, i32 noundef 8, i32 noundef 5) #7, !dbg !2954
  tail call void @HudSprite_SetRect(ptr noundef %196, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2955
  tail call void @HudSprite_SetUv(ptr noundef %196, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2956
  tail call void @HudSprite_Move(ptr noundef %196, i32 noundef 21, i32 noundef 0) #7, !dbg !2957
  %197 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2958
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4, !dbg !2959
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !2959
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 896, !dbg !2960
    #dbg_value(ptr addrspace(271) %200, !2662, !DIExpression(), !2665)
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !2961
  tail call void @HudSprite_InitTex(ptr noundef %201, ptr noundef %1, i32 noundef 8, i32 noundef 5) #7, !dbg !2962
  tail call void @HudSprite_SetRect(ptr noundef %201, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2963
  tail call void @HudSprite_SetUv(ptr noundef %201, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2964
  tail call void @HudSprite_Move(ptr noundef %201, i32 noundef 14, i32 noundef 0) #7, !dbg !2965
  %202 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2966
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !2967
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !2967
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 924, !dbg !2968
    #dbg_value(ptr addrspace(271) %205, !2662, !DIExpression(), !2665)
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !2969
  tail call void @HudSprite_InitTex(ptr noundef %206, ptr noundef %1, i32 noundef 8, i32 noundef 5) #7, !dbg !2970
  tail call void @HudSprite_SetRect(ptr noundef %206, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2971
  tail call void @HudSprite_SetUv(ptr noundef %206, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2972
  tail call void @HudSprite_Move(ptr noundef %206, i32 noundef 7, i32 noundef 0) #7, !dbg !2973
  %207 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2974
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 4, !dbg !2975
  %209 = load ptr addrspace(271), ptr addrspace(271) %208, align 4, !dbg !2975
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 952, !dbg !2976
    #dbg_value(ptr addrspace(271) %210, !2662, !DIExpression(), !2665)
  %211 = addrspacecast ptr addrspace(271) %210 to ptr, !dbg !2977
  tail call void @HudSprite_InitTex(ptr noundef %211, ptr noundef %1, i32 noundef 8, i32 noundef 5) #7, !dbg !2978
  tail call void @HudSprite_SetRect(ptr noundef %211, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 17) #7, !dbg !2979
  tail call void @HudSprite_SetUv(ptr noundef %211, i32 noundef 16, i32 noundef 32, i32 noundef 16, i32 noundef 33) #7, !dbg !2980
  tail call void @HudSprite_Move(ptr noundef %211, i32 noundef 0, i32 noundef 0) #7, !dbg !2981
  %212 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2982
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 4, !dbg !2983
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !2983
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 980, !dbg !2984
    #dbg_value(ptr addrspace(271) %215, !2662, !DIExpression(), !2665)
  %216 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !2985
  tail call void @HudSprite_InitTex(ptr noundef %216, ptr noundef %1, i32 noundef 14, i32 noundef 0) #7, !dbg !2986
  tail call void @HudSprite_SetRect(ptr noundef %216, i32 noundef -32, i32 noundef 0, i32 noundef 0, i32 noundef 32) #7, !dbg !2987
  tail call void @HudSprite_SetUv(ptr noundef %216, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #7, !dbg !2988
  tail call void @HudSprite_Move(ptr noundef %216, i32 noundef 10, i32 noundef -6) #7, !dbg !2989
  %217 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2990
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 4, !dbg !2991
  %219 = load ptr addrspace(271), ptr addrspace(271) %218, align 4, !dbg !2991
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 1008, !dbg !2992
    #dbg_value(ptr addrspace(271) %220, !2662, !DIExpression(), !2665)
  %221 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !2993
  tail call void @HudSprite_InitTex(ptr noundef %221, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !2994
  tail call void @HudSprite_SetRect(ptr noundef %221, i32 noundef 0, i32 noundef 48, i32 noundef 0, i32 noundef 12) #7, !dbg !2995
  tail call void @HudSprite_SetUv(ptr noundef %221, i32 noundef 0, i32 noundef 48, i32 noundef 0, i32 noundef 12) #7, !dbg !2996
  tail call void @HudSprite_Move(ptr noundef %221, i32 noundef 27, i32 noundef 46) #7, !dbg !2997
  %222 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !2998
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 4, !dbg !2999
  %224 = load ptr addrspace(271), ptr addrspace(271) %223, align 4, !dbg !2999
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 1036, !dbg !3000
    #dbg_value(ptr addrspace(271) %225, !2662, !DIExpression(), !2665)
  %226 = addrspacecast ptr addrspace(271) %225 to ptr, !dbg !3001
  tail call void @HudSprite_InitTex(ptr noundef %226, ptr noundef %1, i32 noundef 8, i32 noundef 0) #7, !dbg !3002
  tail call void @HudSprite_SetRect(ptr noundef %226, i32 noundef 0, i32 noundef 26, i32 noundef 0, i32 noundef 6) #7, !dbg !3003
  tail call void @HudSprite_SetUv(ptr noundef %226, i32 noundef 192, i32 noundef 218, i32 noundef 0, i32 noundef 6) #7, !dbg !3004
  tail call void @HudSprite_Move(ptr noundef %226, i32 noundef 5, i32 noundef 3) #7, !dbg !3005
  %227 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3006
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !3007
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !3007
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 1064, !dbg !3008
    #dbg_value(ptr addrspace(271) %230, !2662, !DIExpression(), !2665)
  %231 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !3009
  tail call void @HudSprite_InitTex(ptr noundef %231, ptr noundef %1, i32 noundef 8, i32 noundef 1) #7, !dbg !3010
  tail call void @HudSprite_SetRect(ptr noundef %231, i32 noundef 0, i32 noundef 26, i32 noundef 0, i32 noundef 6) #7, !dbg !3011
  tail call void @HudSprite_SetUv(ptr noundef %231, i32 noundef 161, i32 noundef 187, i32 noundef 0, i32 noundef 6) #7, !dbg !3012
  tail call void @HudSprite_Move(ptr noundef %231, i32 noundef 5, i32 noundef 3) #7, !dbg !3013
  %232 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3014
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4, !dbg !3015
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !3015
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 1092, !dbg !3016
    #dbg_value(ptr addrspace(271) %235, !2662, !DIExpression(), !2665)
  %236 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !3017
  tail call void @HudSprite_InitTex(ptr noundef %236, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3018
  tail call void @HudSprite_SetRect(ptr noundef %236, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !3019
  tail call void @HudSprite_SetUv(ptr noundef %236, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !3020
  tail call void @HudSprite_Move(ptr noundef %236, i32 noundef 0, i32 noundef 0) #7, !dbg !3021
  tail call void @HudSprite_Move(ptr noundef %236, i32 noundef 102, i32 noundef 24) #7, !dbg !3022
  %237 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3023
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 4, !dbg !3024
  %239 = load ptr addrspace(271), ptr addrspace(271) %238, align 4, !dbg !3024
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 1120, !dbg !3025
    #dbg_value(ptr addrspace(271) %240, !2662, !DIExpression(), !2665)
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !3026
  tail call void @HudSprite_InitTex(ptr noundef %241, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3027
  tail call void @HudSprite_SetRect(ptr noundef %241, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !3028
  tail call void @HudSprite_SetUv(ptr noundef %241, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !3029
  tail call void @HudSprite_Move(ptr noundef %241, i32 noundef 24, i32 noundef 0) #7, !dbg !3030
  tail call void @HudSprite_Move(ptr noundef %241, i32 noundef 102, i32 noundef 24) #7, !dbg !3031
  %242 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3032
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 4, !dbg !3033
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !3033
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 1148, !dbg !3034
    #dbg_value(ptr addrspace(271) %245, !2662, !DIExpression(), !2665)
  %246 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !3035
  tail call void @HudSprite_InitTex(ptr noundef %246, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3036
  tail call void @HudSprite_SetRect(ptr noundef %246, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !3037
  tail call void @HudSprite_SetUv(ptr noundef %246, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !3038
  tail call void @HudSprite_Move(ptr noundef %246, i32 noundef 48, i32 noundef 0) #7, !dbg !3039
  tail call void @HudSprite_Move(ptr noundef %246, i32 noundef 102, i32 noundef 24) #7, !dbg !3040
  %247 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3041
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 4, !dbg !3042
  %249 = load ptr addrspace(271), ptr addrspace(271) %248, align 4, !dbg !3042
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 1176, !dbg !3043
    #dbg_value(ptr addrspace(271) %250, !2662, !DIExpression(), !2665)
  %251 = addrspacecast ptr addrspace(271) %250 to ptr, !dbg !3044
  tail call void @HudSprite_InitTex(ptr noundef %251, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3045
  tail call void @HudSprite_SetRect(ptr noundef %251, i32 noundef 0, i32 noundef 42, i32 noundef 0, i32 noundef 22) #7, !dbg !3046
  tail call void @HudSprite_SetUv(ptr noundef %251, i32 noundef 0, i32 noundef 42, i32 noundef 22, i32 noundef 44) #7, !dbg !3047
  tail call void @HudSprite_Move(ptr noundef %251, i32 noundef 72, i32 noundef 0) #7, !dbg !3048
  tail call void @HudSprite_Move(ptr noundef %251, i32 noundef 102, i32 noundef 24) #7, !dbg !3049
  %252 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3050
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 4, !dbg !3051
  %254 = load ptr addrspace(271), ptr addrspace(271) %253, align 4, !dbg !3051
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 1204, !dbg !3052
    #dbg_value(ptr addrspace(271) %255, !2662, !DIExpression(), !2665)
  %256 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !3053
  tail call void @HudSprite_InitTex(ptr noundef %256, ptr noundef %1, i32 noundef 19, i32 noundef 0) #7, !dbg !3054
  tail call void @HudSprite_Move(ptr noundef %256, i32 noundef 5, i32 noundef -5) #7, !dbg !3055
  tail call void @HudSprite_Move(ptr noundef %256, i32 noundef 0, i32 noundef 0) #7, !dbg !3056
  %257 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3057
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 4, !dbg !3058
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !3058
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 1232, !dbg !3059
    #dbg_value(ptr addrspace(271) %260, !2662, !DIExpression(), !2665)
  %261 = addrspacecast ptr addrspace(271) %260 to ptr, !dbg !3060
  tail call void @HudSprite_InitTex(ptr noundef %261, ptr noundef %1, i32 noundef 20, i32 noundef 0) #7, !dbg !3061
  tail call void @HudSprite_Move(ptr noundef %261, i32 noundef 5, i32 noundef -5) #7, !dbg !3062
  tail call void @HudSprite_Move(ptr noundef %261, i32 noundef 24, i32 noundef 0) #7, !dbg !3063
  %262 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3064
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 4, !dbg !3065
  %264 = load ptr addrspace(271), ptr addrspace(271) %263, align 4, !dbg !3065
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 1260, !dbg !3066
    #dbg_value(ptr addrspace(271) %265, !2662, !DIExpression(), !2665)
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !3067
  tail call void @HudSprite_InitTex(ptr noundef %266, ptr noundef %1, i32 noundef 21, i32 noundef 0) #7, !dbg !3068
  tail call void @HudSprite_Move(ptr noundef %266, i32 noundef 5, i32 noundef -5) #7, !dbg !3069
  tail call void @HudSprite_Move(ptr noundef %266, i32 noundef 48, i32 noundef 0) #7, !dbg !3070
  %267 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3071
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 4, !dbg !3072
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !3072
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 1288, !dbg !3073
    #dbg_value(ptr addrspace(271) %270, !2662, !DIExpression(), !2665)
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !3074
  tail call void @HudSprite_InitTex(ptr noundef %271, ptr noundef %1, i32 noundef 22, i32 noundef 0) #7, !dbg !3075
  tail call void @HudSprite_Move(ptr noundef %271, i32 noundef 5, i32 noundef -5) #7, !dbg !3076
  tail call void @HudSprite_Move(ptr noundef %271, i32 noundef 72, i32 noundef 0) #7, !dbg !3077
  %272 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3078
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 4, !dbg !3079
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !3079
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 1316, !dbg !3080
    #dbg_value(ptr addrspace(271) %275, !2662, !DIExpression(), !2665)
  %276 = addrspacecast ptr addrspace(271) %275 to ptr, !dbg !3081
  tail call void @HudSprite_InitTex(ptr noundef %276, ptr noundef %1, i32 noundef 7, i32 noundef 0) #7, !dbg !3082
  %277 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3083
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 4, !dbg !3084
  %279 = load ptr addrspace(271), ptr addrspace(271) %278, align 4, !dbg !3084
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 1344, !dbg !3085
    #dbg_value(ptr addrspace(271) %280, !2662, !DIExpression(), !2665)
  %281 = addrspacecast ptr addrspace(271) %280 to ptr, !dbg !3086
  tail call void @HudSprite_InitTex(ptr noundef %281, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3087
  tail call void @HudSprite_SetRect(ptr noundef %281, i32 noundef 0, i32 noundef 48, i32 noundef 1, i32 noundef 11) #7, !dbg !3088
  tail call void @HudSprite_SetUv(ptr noundef %281, i32 noundef 0, i32 noundef 48, i32 noundef 12, i32 noundef 22) #7, !dbg !3089
  tail call void @HudSprite_Move(ptr noundef %281, i32 noundef 27, i32 noundef 46) #7, !dbg !3090
  %282 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3091
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !3092
  %284 = load ptr addrspace(271), ptr addrspace(271) %283, align 4, !dbg !3092
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1372, !dbg !3093
    #dbg_value(ptr addrspace(271) %285, !2662, !DIExpression(), !2665)
  %286 = addrspacecast ptr addrspace(271) %285 to ptr, !dbg !3094
  tail call void @HudSprite_InitTex(ptr noundef %286, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3095
  tail call void @HudSprite_SetRect(ptr noundef %286, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !3096
  tail call void @HudSprite_SetUv(ptr noundef %286, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !3097
  tail call void @HudSprite_Move(ptr noundef %286, i32 noundef 0, i32 noundef 0) #7, !dbg !3098
  tail call void @HudSprite_Move(ptr noundef %286, i32 noundef 102, i32 noundef 24) #7, !dbg !3099
  %287 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3100
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 4, !dbg !3101
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !3101
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 1400, !dbg !3102
    #dbg_value(ptr addrspace(271) %290, !2662, !DIExpression(), !2665)
  %291 = addrspacecast ptr addrspace(271) %290 to ptr, !dbg !3103
  tail call void @HudSprite_InitTex(ptr noundef %291, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3104
  tail call void @HudSprite_SetRect(ptr noundef %291, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !3105
  tail call void @HudSprite_SetUv(ptr noundef %291, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !3106
  tail call void @HudSprite_Move(ptr noundef %291, i32 noundef 24, i32 noundef 0) #7, !dbg !3107
  tail call void @HudSprite_Move(ptr noundef %291, i32 noundef 102, i32 noundef 24) #7, !dbg !3108
  %292 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3109
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 4, !dbg !3110
  %294 = load ptr addrspace(271), ptr addrspace(271) %293, align 4, !dbg !3110
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 1428, !dbg !3111
    #dbg_value(ptr addrspace(271) %295, !2662, !DIExpression(), !2665)
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !3112
  tail call void @HudSprite_InitTex(ptr noundef %296, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3113
  tail call void @HudSprite_SetRect(ptr noundef %296, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !3114
  tail call void @HudSprite_SetUv(ptr noundef %296, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !3115
  tail call void @HudSprite_Move(ptr noundef %296, i32 noundef 48, i32 noundef 0) #7, !dbg !3116
  tail call void @HudSprite_Move(ptr noundef %296, i32 noundef 102, i32 noundef 24) #7, !dbg !3117
  %297 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3118
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 4, !dbg !3119
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !3119
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 1456, !dbg !3120
    #dbg_value(ptr addrspace(271) %300, !2662, !DIExpression(), !2665)
  %301 = addrspacecast ptr addrspace(271) %300 to ptr, !dbg !3121
  tail call void @HudSprite_InitTex(ptr noundef %301, ptr noundef %1, i32 noundef 15, i32 noundef 0) #7, !dbg !3122
  tail call void @HudSprite_SetRect(ptr noundef %301, i32 noundef 3, i32 noundef 39, i32 noundef 1, i32 noundef 21) #7, !dbg !3123
  tail call void @HudSprite_SetUv(ptr noundef %301, i32 noundef 0, i32 noundef 36, i32 noundef 44, i32 noundef 64) #7, !dbg !3124
  tail call void @HudSprite_Move(ptr noundef %301, i32 noundef 72, i32 noundef 0) #7, !dbg !3125
  tail call void @HudSprite_Move(ptr noundef %301, i32 noundef 102, i32 noundef 24) #7, !dbg !3126
  %302 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3127
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 4, !dbg !3128
  %304 = load ptr addrspace(271), ptr addrspace(271) %303, align 4, !dbg !3128
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 1484, !dbg !3129
    #dbg_value(ptr addrspace(271) %305, !2662, !DIExpression(), !2665)
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !3130
  tail call void @HudSprite_InitTex(ptr noundef %306, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3131
  tail call void @HudSprite_SetRect(ptr noundef %306, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3132
  tail call void @HudSprite_SetUv(ptr noundef %306, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3133
  %307 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3134
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 4, !dbg !3135
  %309 = load ptr addrspace(271), ptr addrspace(271) %308, align 4, !dbg !3135
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 1512, !dbg !3136
    #dbg_value(ptr addrspace(271) %310, !2662, !DIExpression(), !2665)
  %311 = addrspacecast ptr addrspace(271) %310 to ptr, !dbg !3137
  tail call void @HudSprite_InitTex(ptr noundef %311, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3138
  tail call void @HudSprite_SetRect(ptr noundef %311, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3139
  tail call void @HudSprite_SetUv(ptr noundef %311, i32 noundef 64, i32 noundef 128, i32 noundef 0, i32 noundef 64) #7, !dbg !3140
  %312 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3141
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 4, !dbg !3142
  %314 = load ptr addrspace(271), ptr addrspace(271) %313, align 4, !dbg !3142
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 1540, !dbg !3143
    #dbg_value(ptr addrspace(271) %315, !2662, !DIExpression(), !2665)
  %316 = addrspacecast ptr addrspace(271) %315 to ptr, !dbg !3144
  tail call void @HudSprite_InitTex(ptr noundef %316, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3145
  tail call void @HudSprite_SetRect(ptr noundef %316, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3146
  tail call void @HudSprite_SetUv(ptr noundef %316, i32 noundef 128, i32 noundef 192, i32 noundef 0, i32 noundef 64) #7, !dbg !3147
  %317 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3148
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 4, !dbg !3149
  %319 = load ptr addrspace(271), ptr addrspace(271) %318, align 4, !dbg !3149
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 1568, !dbg !3150
    #dbg_value(ptr addrspace(271) %320, !2662, !DIExpression(), !2665)
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !3151
  tail call void @HudSprite_InitTex(ptr noundef %321, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3152
  tail call void @HudSprite_SetRect(ptr noundef %321, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3153
  tail call void @HudSprite_SetUv(ptr noundef %321, i32 noundef 192, i32 noundef 256, i32 noundef 0, i32 noundef 64) #7, !dbg !3154
  %322 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3155
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 4, !dbg !3156
  %324 = load ptr addrspace(271), ptr addrspace(271) %323, align 4, !dbg !3156
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 1596, !dbg !3157
    #dbg_value(ptr addrspace(271) %325, !2662, !DIExpression(), !2665)
  %326 = addrspacecast ptr addrspace(271) %325 to ptr, !dbg !3158
  tail call void @HudSprite_InitTex(ptr noundef %326, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3159
  tail call void @HudSprite_SetRect(ptr noundef %326, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3160
  tail call void @HudSprite_SetUv(ptr noundef %326, i32 noundef 0, i32 noundef 64, i32 noundef 64, i32 noundef 128) #7, !dbg !3161
  %327 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3162
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 4, !dbg !3163
  %329 = load ptr addrspace(271), ptr addrspace(271) %328, align 4, !dbg !3163
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 1624, !dbg !3164
    #dbg_value(ptr addrspace(271) %330, !2662, !DIExpression(), !2665)
  %331 = addrspacecast ptr addrspace(271) %330 to ptr, !dbg !3165
  tail call void @HudSprite_InitTex(ptr noundef %331, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3166
  tail call void @HudSprite_SetRect(ptr noundef %331, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3167
  tail call void @HudSprite_SetUv(ptr noundef %331, i32 noundef 64, i32 noundef 128, i32 noundef 64, i32 noundef 128) #7, !dbg !3168
  %332 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3169
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 4, !dbg !3170
  %334 = load ptr addrspace(271), ptr addrspace(271) %333, align 4, !dbg !3170
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %334, i32 1652, !dbg !3171
    #dbg_value(ptr addrspace(271) %335, !2662, !DIExpression(), !2665)
  %336 = addrspacecast ptr addrspace(271) %335 to ptr, !dbg !3172
  tail call void @HudSprite_InitTex(ptr noundef %336, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3173
  tail call void @HudSprite_SetRect(ptr noundef %336, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3174
  tail call void @HudSprite_SetUv(ptr noundef %336, i32 noundef 128, i32 noundef 192, i32 noundef 64, i32 noundef 128) #7, !dbg !3175
  %337 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3176
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 4, !dbg !3177
  %339 = load ptr addrspace(271), ptr addrspace(271) %338, align 4, !dbg !3177
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1680, !dbg !3178
    #dbg_value(ptr addrspace(271) %340, !2662, !DIExpression(), !2665)
  %341 = addrspacecast ptr addrspace(271) %340 to ptr, !dbg !3179
  tail call void @HudSprite_InitTex(ptr noundef %341, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3180
  tail call void @HudSprite_SetRect(ptr noundef %341, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3181
  tail call void @HudSprite_SetUv(ptr noundef %341, i32 noundef 192, i32 noundef 256, i32 noundef 64, i32 noundef 128) #7, !dbg !3182
  %342 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3183
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 4, !dbg !3184
  %344 = load ptr addrspace(271), ptr addrspace(271) %343, align 4, !dbg !3184
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 1708, !dbg !3185
    #dbg_value(ptr addrspace(271) %345, !2662, !DIExpression(), !2665)
  %346 = addrspacecast ptr addrspace(271) %345 to ptr, !dbg !3186
  tail call void @HudSprite_InitTex(ptr noundef %346, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3187
  tail call void @HudSprite_SetRect(ptr noundef %346, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3188
  tail call void @HudSprite_SetUv(ptr noundef %346, i32 noundef 64, i32 noundef 128, i32 noundef 0, i32 noundef 64) #7, !dbg !3189
  %347 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3190
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 4, !dbg !3191
  %349 = load ptr addrspace(271), ptr addrspace(271) %348, align 4, !dbg !3191
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 1736, !dbg !3192
    #dbg_value(ptr addrspace(271) %350, !2662, !DIExpression(), !2665)
  %351 = addrspacecast ptr addrspace(271) %350 to ptr, !dbg !3193
  tail call void @HudSprite_InitTex(ptr noundef %351, ptr noundef %1, i32 noundef 16, i32 noundef 0) #7, !dbg !3194
  tail call void @HudSprite_SetRect(ptr noundef %351, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3195
  tail call void @HudSprite_SetUv(ptr noundef %351, i32 noundef 128, i32 noundef 192, i32 noundef 0, i32 noundef 64) #7, !dbg !3196
  %352 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3197
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 4, !dbg !3198
  %354 = load ptr addrspace(271), ptr addrspace(271) %353, align 4, !dbg !3198
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 1792, !dbg !3199
    #dbg_value(ptr addrspace(271) %355, !2662, !DIExpression(), !2665)
  %356 = addrspacecast ptr addrspace(271) %355 to ptr, !dbg !3200
  tail call void @HudSprite_Show(ptr noundef %356, i32 noundef 1) #7, !dbg !3201
  tail call void @HudSprite_InitPlain(ptr noundef %356, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #7, !dbg !3202
  tail call void @HudSprite_SetRect(ptr noundef %356, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 64) #7, !dbg !3203
  %357 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3204
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 4, !dbg !3205
  %359 = load ptr addrspace(271), ptr addrspace(271) %358, align 4, !dbg !3205
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 1820, !dbg !3206
    #dbg_value(ptr addrspace(271) %360, !2662, !DIExpression(), !2665)
  %361 = addrspacecast ptr addrspace(271) %360 to ptr, !dbg !3207
  tail call void @HudSprite_Show(ptr noundef %361, i32 noundef 0) #7, !dbg !3208
  tail call void @HudSprite_InitTex(ptr noundef %361, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3209
  tail call void @HudSprite_SetRect(ptr noundef %361, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3210
  tail call void @HudSprite_SetUv(ptr noundef %361, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3211
  tail call void @HudSprite_Move(ptr noundef %361, i32 noundef 0, i32 noundef 0) #7, !dbg !3212
  %362 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3213
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 4, !dbg !3214
  %364 = load ptr addrspace(271), ptr addrspace(271) %363, align 4, !dbg !3214
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 1848, !dbg !3215
    #dbg_value(ptr addrspace(271) %365, !2662, !DIExpression(), !2665)
  %366 = addrspacecast ptr addrspace(271) %365 to ptr, !dbg !3216
  tail call void @HudSprite_Show(ptr noundef %366, i32 noundef 0) #7, !dbg !3217
  tail call void @HudSprite_InitTex(ptr noundef %366, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3218
  tail call void @HudSprite_SetRect(ptr noundef %366, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3219
  tail call void @HudSprite_SetUv(ptr noundef %366, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3220
  tail call void @HudSprite_Move(ptr noundef %366, i32 noundef 8, i32 noundef 0) #7, !dbg !3221
  %367 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3222
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 4, !dbg !3223
  %369 = load ptr addrspace(271), ptr addrspace(271) %368, align 4, !dbg !3223
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 1876, !dbg !3224
    #dbg_value(ptr addrspace(271) %370, !2662, !DIExpression(), !2665)
  %371 = addrspacecast ptr addrspace(271) %370 to ptr, !dbg !3225
  tail call void @HudSprite_Show(ptr noundef %371, i32 noundef 0) #7, !dbg !3226
  tail call void @HudSprite_InitTex(ptr noundef %371, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3227
  tail call void @HudSprite_SetRect(ptr noundef %371, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3228
  tail call void @HudSprite_SetUv(ptr noundef %371, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3229
  tail call void @HudSprite_Move(ptr noundef %371, i32 noundef 16, i32 noundef 0) #7, !dbg !3230
  %372 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3231
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 4, !dbg !3232
  %374 = load ptr addrspace(271), ptr addrspace(271) %373, align 4, !dbg !3232
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 1904, !dbg !3233
    #dbg_value(ptr addrspace(271) %375, !2662, !DIExpression(), !2665)
  %376 = addrspacecast ptr addrspace(271) %375 to ptr, !dbg !3234
  tail call void @HudSprite_Show(ptr noundef %376, i32 noundef 0) #7, !dbg !3235
  tail call void @HudSprite_InitTex(ptr noundef %376, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3236
  tail call void @HudSprite_SetRect(ptr noundef %376, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3237
  tail call void @HudSprite_SetUv(ptr noundef %376, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3238
  tail call void @HudSprite_Move(ptr noundef %376, i32 noundef 24, i32 noundef 0) #7, !dbg !3239
  %377 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3240
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 4, !dbg !3241
  %379 = load ptr addrspace(271), ptr addrspace(271) %378, align 4, !dbg !3241
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 1932, !dbg !3242
    #dbg_value(ptr addrspace(271) %380, !2662, !DIExpression(), !2665)
  %381 = addrspacecast ptr addrspace(271) %380 to ptr, !dbg !3243
  tail call void @HudSprite_Show(ptr noundef %381, i32 noundef 0) #7, !dbg !3244
  tail call void @HudSprite_InitTex(ptr noundef %381, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3245
  tail call void @HudSprite_SetRect(ptr noundef %381, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3246
  tail call void @HudSprite_SetUv(ptr noundef %381, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3247
  tail call void @HudSprite_Move(ptr noundef %381, i32 noundef 32, i32 noundef 0) #7, !dbg !3248
  %382 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3249
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 4, !dbg !3250
  %384 = load ptr addrspace(271), ptr addrspace(271) %383, align 4, !dbg !3250
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 1960, !dbg !3251
    #dbg_value(ptr addrspace(271) %385, !2662, !DIExpression(), !2665)
  %386 = addrspacecast ptr addrspace(271) %385 to ptr, !dbg !3252
  tail call void @HudSprite_Show(ptr noundef %386, i32 noundef 0) #7, !dbg !3253
  tail call void @HudSprite_InitTex(ptr noundef %386, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3254
  tail call void @HudSprite_SetRect(ptr noundef %386, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3255
  tail call void @HudSprite_SetUv(ptr noundef %386, i32 noundef 32, i32 noundef 51, i32 noundef 0, i32 noundef 22) #7, !dbg !3256
  tail call void @HudSprite_Move(ptr noundef %386, i32 noundef 0, i32 noundef 0) #7, !dbg !3257
  %387 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3258
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 4, !dbg !3259
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !3259
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 1988, !dbg !3260
    #dbg_value(ptr addrspace(271) %390, !2662, !DIExpression(), !2665)
  %391 = addrspacecast ptr addrspace(271) %390 to ptr, !dbg !3261
  tail call void @HudSprite_Show(ptr noundef %391, i32 noundef 0) #7, !dbg !3262
  tail call void @HudSprite_InitTex(ptr noundef %391, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3263
  tail call void @HudSprite_SetRect(ptr noundef %391, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3264
  tail call void @HudSprite_SetUv(ptr noundef %391, i32 noundef 32, i32 noundef 51, i32 noundef 0, i32 noundef 22) #7, !dbg !3265
  tail call void @HudSprite_Move(ptr noundef %391, i32 noundef 8, i32 noundef 0) #7, !dbg !3266
  %392 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3267
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 4, !dbg !3268
  %394 = load ptr addrspace(271), ptr addrspace(271) %393, align 4, !dbg !3268
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 2016, !dbg !3269
    #dbg_value(ptr addrspace(271) %395, !2662, !DIExpression(), !2665)
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !3270
  tail call void @HudSprite_Show(ptr noundef %396, i32 noundef 0) #7, !dbg !3271
  tail call void @HudSprite_InitTex(ptr noundef %396, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3272
  tail call void @HudSprite_SetRect(ptr noundef %396, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3273
  tail call void @HudSprite_SetUv(ptr noundef %396, i32 noundef 32, i32 noundef 51, i32 noundef 0, i32 noundef 22) #7, !dbg !3274
  tail call void @HudSprite_Move(ptr noundef %396, i32 noundef 16, i32 noundef 0) #7, !dbg !3275
  %397 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3276
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 4, !dbg !3277
  %399 = load ptr addrspace(271), ptr addrspace(271) %398, align 4, !dbg !3277
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 2044, !dbg !3278
    #dbg_value(ptr addrspace(271) %400, !2662, !DIExpression(), !2665)
  %401 = addrspacecast ptr addrspace(271) %400 to ptr, !dbg !3279
  tail call void @HudSprite_Show(ptr noundef %401, i32 noundef 0) #7, !dbg !3280
  tail call void @HudSprite_InitTex(ptr noundef %401, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3281
  tail call void @HudSprite_SetRect(ptr noundef %401, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3282
  tail call void @HudSprite_SetUv(ptr noundef %401, i32 noundef 32, i32 noundef 51, i32 noundef 0, i32 noundef 22) #7, !dbg !3283
  tail call void @HudSprite_Move(ptr noundef %401, i32 noundef 24, i32 noundef 0) #7, !dbg !3284
  %402 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3285
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %402, i32 4, !dbg !3286
  %404 = load ptr addrspace(271), ptr addrspace(271) %403, align 4, !dbg !3286
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 2072, !dbg !3287
    #dbg_value(ptr addrspace(271) %405, !2662, !DIExpression(), !2665)
  %406 = addrspacecast ptr addrspace(271) %405 to ptr, !dbg !3288
  tail call void @HudSprite_Show(ptr noundef %406, i32 noundef 0) #7, !dbg !3289
  tail call void @HudSprite_InitTex(ptr noundef %406, ptr noundef %1, i32 noundef 17, i32 noundef 0) #7, !dbg !3290
  tail call void @HudSprite_SetRect(ptr noundef %406, i32 noundef 0, i32 noundef 19, i32 noundef 0, i32 noundef 22) #7, !dbg !3291
  tail call void @HudSprite_SetUv(ptr noundef %406, i32 noundef 32, i32 noundef 51, i32 noundef 0, i32 noundef 22) #7, !dbg !3292
  tail call void @HudSprite_Move(ptr noundef %406, i32 noundef 32, i32 noundef 0) #7, !dbg !3293
  %407 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3294
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %407, i32 4, !dbg !3295
  %409 = load ptr addrspace(271), ptr addrspace(271) %408, align 4, !dbg !3295
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 2100, !dbg !3296
    #dbg_value(ptr addrspace(271) %410, !2662, !DIExpression(), !2665)
  %411 = addrspacecast ptr addrspace(271) %410 to ptr, !dbg !3297
  tail call void @HudSprite_Show(ptr noundef %411, i32 noundef 1) #7, !dbg !3298
  tail call void @HudSprite_InitTex(ptr noundef %411, ptr noundef %1, i32 noundef 18, i32 noundef 0) #7, !dbg !3299
  tail call void @HudSprite_SetRect(ptr noundef %411, i32 noundef -32, i32 noundef 0, i32 noundef 0, i32 noundef 32) #7, !dbg !3300
  tail call void @HudSprite_SetUv(ptr noundef %411, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #7, !dbg !3301
  tail call void @HudSprite_Move(ptr noundef %411, i32 noundef 10, i32 noundef -6) #7, !dbg !3302
  %412 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3303
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 8, !dbg !3304
  %414 = load ptr addrspace(271), ptr addrspace(271) %413, align 4, !dbg !3304
    #dbg_value(ptr addrspace(271) %414, !2663, !DIExpression(DW_OP_plus_uconst, 504, DW_OP_stack_value), !2665)
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 520, !dbg !3305
  store i32 102, ptr addrspace(271) %415, align 4, !dbg !3306
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 524, !dbg !3307
  store i32 24, ptr addrspace(271) %416, align 4, !dbg !3308
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 536, !dbg !3309
  store i32 4, ptr addrspace(271) %417, align 4, !dbg !3310
  %418 = tail call ptr @Heap_Alloc(i32 noundef 16, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3311
  %419 = addrspacecast ptr %418 to ptr addrspace(271), !dbg !3312
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 540, !dbg !3313
  store ptr addrspace(271) %419, ptr addrspace(271) %420, align 4, !dbg !3314
  %421 = load i32, ptr addrspace(271) %417, align 4, !dbg !3315
  %422 = shl i32 %421, 2, !dbg !3316
  %423 = tail call ptr @memset(ptr noundef %418, i32 noundef 0, i32 noundef %422) #7, !dbg !3317
  %424 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3318
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 4, !dbg !3319
  %426 = load ptr addrspace(271), ptr addrspace(271) %425, align 4, !dbg !3319
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 1204, !dbg !3320
  %428 = load ptr addrspace(271), ptr addrspace(271) %420, align 4, !dbg !3321
  store ptr addrspace(271) %427, ptr addrspace(271) %428, align 4, !dbg !3322
  %429 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3323
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 4, !dbg !3324
  %431 = load ptr addrspace(271), ptr addrspace(271) %430, align 4, !dbg !3324
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 1232, !dbg !3325
  %433 = load ptr addrspace(271), ptr addrspace(271) %420, align 4, !dbg !3326
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %433, i32 4, !dbg !3327
  store ptr addrspace(271) %432, ptr addrspace(271) %434, align 4, !dbg !3328
  %435 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3329
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 4, !dbg !3330
  %437 = load ptr addrspace(271), ptr addrspace(271) %436, align 4, !dbg !3330
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 1260, !dbg !3331
  %439 = load ptr addrspace(271), ptr addrspace(271) %420, align 4, !dbg !3332
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 8, !dbg !3333
  store ptr addrspace(271) %438, ptr addrspace(271) %440, align 4, !dbg !3334
  %441 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3335
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 4, !dbg !3336
  %443 = load ptr addrspace(271), ptr addrspace(271) %442, align 4, !dbg !3336
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 1288, !dbg !3337
  %445 = load ptr addrspace(271), ptr addrspace(271) %420, align 4, !dbg !3338
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 12, !dbg !3339
  store ptr addrspace(271) %444, ptr addrspace(271) %446, align 4, !dbg !3340
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 552, !dbg !3341
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateStatIcons to ptr addrspace(271)), ptr addrspace(271) %447, align 4, !dbg !3342
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 556, !dbg !3343
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %448, align 4, !dbg !3344
  %449 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3345
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 8, !dbg !3346
  %451 = load ptr addrspace(271), ptr addrspace(271) %450, align 4, !dbg !3346
    #dbg_value(ptr addrspace(271) %451, !2663, !DIExpression(DW_OP_plus_uconst, 560, DW_OP_stack_value), !2665)
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 592, !dbg !3347
  store i32 10, ptr addrspace(271) %452, align 4, !dbg !3348
  %453 = tail call ptr @Heap_Alloc(i32 noundef 40, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3349
  %454 = addrspacecast ptr %453 to ptr addrspace(271), !dbg !3350
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 596, !dbg !3351
  store ptr addrspace(271) %454, ptr addrspace(271) %455, align 4, !dbg !3352
  %456 = load i32, ptr addrspace(271) %452, align 4, !dbg !3353
  %457 = shl i32 %456, 2, !dbg !3354
  %458 = tail call ptr @memset(ptr noundef %453, i32 noundef 0, i32 noundef %457) #7, !dbg !3355
  %459 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3356
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 4, !dbg !3357
  %461 = load ptr addrspace(271), ptr addrspace(271) %460, align 4, !dbg !3357
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 1484, !dbg !3358
  %463 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3359
  store ptr addrspace(271) %462, ptr addrspace(271) %463, align 4, !dbg !3360
  %464 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3361
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 4, !dbg !3362
  %466 = load ptr addrspace(271), ptr addrspace(271) %465, align 4, !dbg !3362
  %467 = getelementptr inbounds nuw i8, ptr addrspace(271) %466, i32 1512, !dbg !3363
  %468 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3364
  %469 = getelementptr inbounds nuw i8, ptr addrspace(271) %468, i32 4, !dbg !3365
  store ptr addrspace(271) %467, ptr addrspace(271) %469, align 4, !dbg !3366
  %470 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3367
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %470, i32 4, !dbg !3368
  %472 = load ptr addrspace(271), ptr addrspace(271) %471, align 4, !dbg !3368
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 1540, !dbg !3369
  %474 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3370
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %474, i32 8, !dbg !3371
  store ptr addrspace(271) %473, ptr addrspace(271) %475, align 4, !dbg !3372
  %476 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3373
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %476, i32 4, !dbg !3374
  %478 = load ptr addrspace(271), ptr addrspace(271) %477, align 4, !dbg !3374
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %478, i32 1568, !dbg !3375
  %480 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3376
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 12, !dbg !3377
  store ptr addrspace(271) %479, ptr addrspace(271) %481, align 4, !dbg !3378
  %482 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3379
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %482, i32 4, !dbg !3380
  %484 = load ptr addrspace(271), ptr addrspace(271) %483, align 4, !dbg !3380
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 1596, !dbg !3381
  %486 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3382
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 16, !dbg !3383
  store ptr addrspace(271) %485, ptr addrspace(271) %487, align 4, !dbg !3384
  %488 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3385
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %488, i32 4, !dbg !3386
  %490 = load ptr addrspace(271), ptr addrspace(271) %489, align 4, !dbg !3386
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 1624, !dbg !3387
  %492 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3388
  %493 = getelementptr inbounds nuw i8, ptr addrspace(271) %492, i32 20, !dbg !3389
  store ptr addrspace(271) %491, ptr addrspace(271) %493, align 4, !dbg !3390
  %494 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3391
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %494, i32 4, !dbg !3392
  %496 = load ptr addrspace(271), ptr addrspace(271) %495, align 4, !dbg !3392
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 1652, !dbg !3393
  %498 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3394
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %498, i32 24, !dbg !3395
  store ptr addrspace(271) %497, ptr addrspace(271) %499, align 4, !dbg !3396
  %500 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3397
  %501 = getelementptr inbounds nuw i8, ptr addrspace(271) %500, i32 4, !dbg !3398
  %502 = load ptr addrspace(271), ptr addrspace(271) %501, align 4, !dbg !3398
  %503 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 1680, !dbg !3399
  %504 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3400
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %504, i32 28, !dbg !3401
  store ptr addrspace(271) %503, ptr addrspace(271) %505, align 4, !dbg !3402
  %506 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3403
  %507 = getelementptr inbounds nuw i8, ptr addrspace(271) %506, i32 4, !dbg !3404
  %508 = load ptr addrspace(271), ptr addrspace(271) %507, align 4, !dbg !3404
  %509 = getelementptr inbounds nuw i8, ptr addrspace(271) %508, i32 1708, !dbg !3405
  %510 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3406
  %511 = getelementptr inbounds nuw i8, ptr addrspace(271) %510, i32 32, !dbg !3407
  store ptr addrspace(271) %509, ptr addrspace(271) %511, align 4, !dbg !3408
  %512 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3409
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %512, i32 4, !dbg !3410
  %514 = load ptr addrspace(271), ptr addrspace(271) %513, align 4, !dbg !3410
  %515 = getelementptr inbounds nuw i8, ptr addrspace(271) %514, i32 1736, !dbg !3411
  %516 = load ptr addrspace(271), ptr addrspace(271) %455, align 4, !dbg !3412
  %517 = getelementptr inbounds nuw i8, ptr addrspace(271) %516, i32 36, !dbg !3413
  store ptr addrspace(271) %515, ptr addrspace(271) %517, align 4, !dbg !3414
  %518 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 608, !dbg !3415
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateAura to ptr addrspace(271)), ptr addrspace(271) %518, align 4, !dbg !3416
  %519 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 612, !dbg !3417
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawAura to ptr addrspace(271)), ptr addrspace(271) %519, align 4, !dbg !3418
  %520 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3419
  %521 = getelementptr inbounds nuw i8, ptr addrspace(271) %520, i32 8, !dbg !3420
  %522 = load ptr addrspace(271), ptr addrspace(271) %521, align 4, !dbg !3420
    #dbg_value(ptr addrspace(271) %522, !2663, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !2665)
  %523 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 464, !dbg !3421
  store i32 29, ptr addrspace(271) %523, align 4, !dbg !3422
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 468, !dbg !3423
  store i32 46, ptr addrspace(271) %524, align 4, !dbg !3424
  %525 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 480, !dbg !3425
  store i32 3, ptr addrspace(271) %525, align 4, !dbg !3426
  %526 = tail call ptr @Heap_Alloc(i32 noundef 12, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3427
  %527 = addrspacecast ptr %526 to ptr addrspace(271), !dbg !3428
  %528 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 484, !dbg !3429
  store ptr addrspace(271) %527, ptr addrspace(271) %528, align 4, !dbg !3430
  %529 = load i32, ptr addrspace(271) %525, align 4, !dbg !3431
  %530 = shl i32 %529, 2, !dbg !3432
  %531 = tail call ptr @memset(ptr noundef %526, i32 noundef 0, i32 noundef %530) #7, !dbg !3433
  %532 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3434
  %533 = getelementptr inbounds nuw i8, ptr addrspace(271) %532, i32 4, !dbg !3435
  %534 = load ptr addrspace(271), ptr addrspace(271) %533, align 4, !dbg !3435
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 980, !dbg !3436
  %536 = load ptr addrspace(271), ptr addrspace(271) %528, align 4, !dbg !3437
  store ptr addrspace(271) %535, ptr addrspace(271) %536, align 4, !dbg !3438
  %537 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3439
  %538 = getelementptr inbounds nuw i8, ptr addrspace(271) %537, i32 4, !dbg !3440
  %539 = load ptr addrspace(271), ptr addrspace(271) %538, align 4, !dbg !3440
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %539, i32 1064, !dbg !3441
  %541 = load ptr addrspace(271), ptr addrspace(271) %528, align 4, !dbg !3442
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %541, i32 4, !dbg !3443
  store ptr addrspace(271) %540, ptr addrspace(271) %542, align 4, !dbg !3444
  %543 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3445
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 4, !dbg !3446
  %545 = load ptr addrspace(271), ptr addrspace(271) %544, align 4, !dbg !3446
  %546 = getelementptr inbounds nuw i8, ptr addrspace(271) %545, i32 2100, !dbg !3447
  %547 = load ptr addrspace(271), ptr addrspace(271) %528, align 4, !dbg !3448
  %548 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 8, !dbg !3449
  store ptr addrspace(271) %546, ptr addrspace(271) %548, align 4, !dbg !3450
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 496, !dbg !3451
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateBlast to ptr addrspace(271)), ptr addrspace(271) %549, align 4, !dbg !3452
  %550 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 500, !dbg !3453
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawBlast to ptr addrspace(271)), ptr addrspace(271) %550, align 4, !dbg !3454
  %551 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3455
  %552 = getelementptr inbounds nuw i8, ptr addrspace(271) %551, i32 8, !dbg !3456
  %553 = load ptr addrspace(271), ptr addrspace(271) %552, align 4, !dbg !3456
    #dbg_value(ptr addrspace(271) %553, !2663, !DIExpression(DW_OP_plus_uconst, 168, DW_OP_stack_value), !2665)
  %554 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 184, !dbg !3457
  store i32 69, ptr addrspace(271) %554, align 4, !dbg !3458
  %555 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 188, !dbg !3459
  store i32 9, ptr addrspace(271) %555, align 4, !dbg !3460
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 200, !dbg !3461
  store i32 8, ptr addrspace(271) %556, align 4, !dbg !3462
  %557 = tail call ptr @Heap_Alloc(i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3463
  %558 = addrspacecast ptr %557 to ptr addrspace(271), !dbg !3464
  %559 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 204, !dbg !3465
  store ptr addrspace(271) %558, ptr addrspace(271) %559, align 4, !dbg !3466
  %560 = load i32, ptr addrspace(271) %556, align 4, !dbg !3467
  %561 = shl i32 %560, 2, !dbg !3468
  %562 = tail call ptr @memset(ptr noundef %557, i32 noundef 0, i32 noundef %561) #7, !dbg !3469
  %563 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3470
  %564 = getelementptr inbounds nuw i8, ptr addrspace(271) %563, i32 4, !dbg !3471
  %565 = load ptr addrspace(271), ptr addrspace(271) %564, align 4, !dbg !3471
  %566 = getelementptr inbounds nuw i8, ptr addrspace(271) %565, i32 28, !dbg !3472
  %567 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3473
  store ptr addrspace(271) %566, ptr addrspace(271) %567, align 4, !dbg !3474
  %568 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3475
  %569 = getelementptr inbounds nuw i8, ptr addrspace(271) %568, i32 4, !dbg !3476
  %570 = load ptr addrspace(271), ptr addrspace(271) %569, align 4, !dbg !3476
  %571 = getelementptr inbounds nuw i8, ptr addrspace(271) %570, i32 56, !dbg !3477
  %572 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3478
  %573 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 4, !dbg !3479
  store ptr addrspace(271) %571, ptr addrspace(271) %573, align 4, !dbg !3480
  %574 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3481
  %575 = getelementptr inbounds nuw i8, ptr addrspace(271) %574, i32 4, !dbg !3482
  %576 = load ptr addrspace(271), ptr addrspace(271) %575, align 4, !dbg !3482
  %577 = getelementptr inbounds nuw i8, ptr addrspace(271) %576, i32 84, !dbg !3483
  %578 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3484
  %579 = getelementptr inbounds nuw i8, ptr addrspace(271) %578, i32 8, !dbg !3485
  store ptr addrspace(271) %577, ptr addrspace(271) %579, align 4, !dbg !3486
  %580 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3487
  %581 = getelementptr inbounds nuw i8, ptr addrspace(271) %580, i32 4, !dbg !3488
  %582 = load ptr addrspace(271), ptr addrspace(271) %581, align 4, !dbg !3488
  %583 = getelementptr inbounds nuw i8, ptr addrspace(271) %582, i32 112, !dbg !3489
  %584 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3490
  %585 = getelementptr inbounds nuw i8, ptr addrspace(271) %584, i32 12, !dbg !3491
  store ptr addrspace(271) %583, ptr addrspace(271) %585, align 4, !dbg !3492
  %586 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3493
  %587 = getelementptr inbounds nuw i8, ptr addrspace(271) %586, i32 4, !dbg !3494
  %588 = load ptr addrspace(271), ptr addrspace(271) %587, align 4, !dbg !3494
  %589 = getelementptr inbounds nuw i8, ptr addrspace(271) %588, i32 140, !dbg !3495
  %590 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3496
  %591 = getelementptr inbounds nuw i8, ptr addrspace(271) %590, i32 16, !dbg !3497
  store ptr addrspace(271) %589, ptr addrspace(271) %591, align 4, !dbg !3498
  %592 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3499
  %593 = getelementptr inbounds nuw i8, ptr addrspace(271) %592, i32 4, !dbg !3500
  %594 = load ptr addrspace(271), ptr addrspace(271) %593, align 4, !dbg !3500
  %595 = getelementptr inbounds nuw i8, ptr addrspace(271) %594, i32 168, !dbg !3501
  %596 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3502
  %597 = getelementptr inbounds nuw i8, ptr addrspace(271) %596, i32 20, !dbg !3503
  store ptr addrspace(271) %595, ptr addrspace(271) %597, align 4, !dbg !3504
  %598 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3505
  %599 = getelementptr inbounds nuw i8, ptr addrspace(271) %598, i32 4, !dbg !3506
  %600 = load ptr addrspace(271), ptr addrspace(271) %599, align 4, !dbg !3506
  %601 = getelementptr inbounds nuw i8, ptr addrspace(271) %600, i32 196, !dbg !3507
  %602 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3508
  %603 = getelementptr inbounds nuw i8, ptr addrspace(271) %602, i32 24, !dbg !3509
  store ptr addrspace(271) %601, ptr addrspace(271) %603, align 4, !dbg !3510
  %604 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3511
  %605 = getelementptr inbounds nuw i8, ptr addrspace(271) %604, i32 4, !dbg !3512
  %606 = load ptr addrspace(271), ptr addrspace(271) %605, align 4, !dbg !3512
  %607 = getelementptr inbounds nuw i8, ptr addrspace(271) %606, i32 224, !dbg !3513
  %608 = load ptr addrspace(271), ptr addrspace(271) %559, align 4, !dbg !3514
  %609 = getelementptr inbounds nuw i8, ptr addrspace(271) %608, i32 28, !dbg !3515
  store ptr addrspace(271) %607, ptr addrspace(271) %609, align 4, !dbg !3516
  %610 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 216, !dbg !3517
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateHpTrail to ptr addrspace(271)), ptr addrspace(271) %610, align 4, !dbg !3518
  %611 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 220, !dbg !3519
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawHp to ptr addrspace(271)), ptr addrspace(271) %611, align 4, !dbg !3520
  %612 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3521
  %613 = getelementptr inbounds nuw i8, ptr addrspace(271) %612, i32 8, !dbg !3522
  %614 = load ptr addrspace(271), ptr addrspace(271) %613, align 4, !dbg !3522
    #dbg_value(ptr addrspace(271) %614, !2663, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !2665)
  %615 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 128, !dbg !3523
  store i32 73, ptr addrspace(271) %615, align 4, !dbg !3524
  %616 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 132, !dbg !3525
  store i32 2, ptr addrspace(271) %616, align 4, !dbg !3526
  %617 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 144, !dbg !3527
  store i32 6, ptr addrspace(271) %617, align 4, !dbg !3528
  %618 = tail call ptr @Heap_Alloc(i32 noundef 24, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3529
  %619 = addrspacecast ptr %618 to ptr addrspace(271), !dbg !3530
  %620 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 148, !dbg !3531
  store ptr addrspace(271) %619, ptr addrspace(271) %620, align 4, !dbg !3532
  %621 = load i32, ptr addrspace(271) %617, align 4, !dbg !3533
  %622 = shl i32 %621, 2, !dbg !3534
  %623 = tail call ptr @memset(ptr noundef %618, i32 noundef 0, i32 noundef %622) #7, !dbg !3535
  %624 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3536
  %625 = getelementptr inbounds nuw i8, ptr addrspace(271) %624, i32 4, !dbg !3537
  %626 = load ptr addrspace(271), ptr addrspace(271) %625, align 4, !dbg !3537
  %627 = getelementptr inbounds nuw i8, ptr addrspace(271) %626, i32 252, !dbg !3538
  %628 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3539
  store ptr addrspace(271) %627, ptr addrspace(271) %628, align 4, !dbg !3540
  %629 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3541
  %630 = getelementptr inbounds nuw i8, ptr addrspace(271) %629, i32 4, !dbg !3542
  %631 = load ptr addrspace(271), ptr addrspace(271) %630, align 4, !dbg !3542
  %632 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 280, !dbg !3543
  %633 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3544
  %634 = getelementptr inbounds nuw i8, ptr addrspace(271) %633, i32 4, !dbg !3545
  store ptr addrspace(271) %632, ptr addrspace(271) %634, align 4, !dbg !3546
  %635 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3547
  %636 = getelementptr inbounds nuw i8, ptr addrspace(271) %635, i32 4, !dbg !3548
  %637 = load ptr addrspace(271), ptr addrspace(271) %636, align 4, !dbg !3548
  %638 = getelementptr inbounds nuw i8, ptr addrspace(271) %637, i32 308, !dbg !3549
  %639 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3550
  %640 = getelementptr inbounds nuw i8, ptr addrspace(271) %639, i32 8, !dbg !3551
  store ptr addrspace(271) %638, ptr addrspace(271) %640, align 4, !dbg !3552
  %641 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3553
  %642 = getelementptr inbounds nuw i8, ptr addrspace(271) %641, i32 4, !dbg !3554
  %643 = load ptr addrspace(271), ptr addrspace(271) %642, align 4, !dbg !3554
  %644 = getelementptr inbounds nuw i8, ptr addrspace(271) %643, i32 336, !dbg !3555
  %645 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3556
  %646 = getelementptr inbounds nuw i8, ptr addrspace(271) %645, i32 12, !dbg !3557
  store ptr addrspace(271) %644, ptr addrspace(271) %646, align 4, !dbg !3558
  %647 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3559
  %648 = getelementptr inbounds nuw i8, ptr addrspace(271) %647, i32 4, !dbg !3560
  %649 = load ptr addrspace(271), ptr addrspace(271) %648, align 4, !dbg !3560
  %650 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 364, !dbg !3561
  %651 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3562
  %652 = getelementptr inbounds nuw i8, ptr addrspace(271) %651, i32 16, !dbg !3563
  store ptr addrspace(271) %650, ptr addrspace(271) %652, align 4, !dbg !3564
  %653 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3565
  %654 = getelementptr inbounds nuw i8, ptr addrspace(271) %653, i32 4, !dbg !3566
  %655 = load ptr addrspace(271), ptr addrspace(271) %654, align 4, !dbg !3566
  %656 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 392, !dbg !3567
  %657 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !3568
  %658 = getelementptr inbounds nuw i8, ptr addrspace(271) %657, i32 20, !dbg !3569
  store ptr addrspace(271) %656, ptr addrspace(271) %658, align 4, !dbg !3570
  %659 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 164, !dbg !3571
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawHpBarCount to ptr addrspace(271)), ptr addrspace(271) %659, align 4, !dbg !3572
  %660 = getelementptr inbounds nuw i8, ptr addrspace(271) %614, i32 160, !dbg !3573
  store ptr addrspace(271) null, ptr addrspace(271) %660, align 4, !dbg !3574
  %661 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3575
  %662 = getelementptr inbounds nuw i8, ptr addrspace(271) %661, i32 8, !dbg !3576
  %663 = load ptr addrspace(271), ptr addrspace(271) %662, align 4, !dbg !3576
    #dbg_value(ptr addrspace(271) %663, !2663, !DIExpression(DW_OP_plus_uconst, 280, DW_OP_stack_value), !2665)
  %664 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 296, !dbg !3577
  store i32 -3, ptr addrspace(271) %664, align 4, !dbg !3578
  %665 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 300, !dbg !3579
  store i32 -3, ptr addrspace(271) %665, align 4, !dbg !3580
  %666 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 312, !dbg !3581
  store i32 5, ptr addrspace(271) %666, align 4, !dbg !3582
  %667 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3583
  %668 = addrspacecast ptr %667 to ptr addrspace(271), !dbg !3584
  %669 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 316, !dbg !3585
  store ptr addrspace(271) %668, ptr addrspace(271) %669, align 4, !dbg !3586
  %670 = load i32, ptr addrspace(271) %666, align 4, !dbg !3587
  %671 = shl i32 %670, 2, !dbg !3588
  %672 = tail call ptr @memset(ptr noundef %667, i32 noundef 0, i32 noundef %671) #7, !dbg !3589
  %673 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3590
  %674 = getelementptr inbounds nuw i8, ptr addrspace(271) %673, i32 4, !dbg !3591
  %675 = load ptr addrspace(271), ptr addrspace(271) %674, align 4, !dbg !3591
  %676 = getelementptr inbounds nuw i8, ptr addrspace(271) %675, i32 1820, !dbg !3592
  %677 = load ptr addrspace(271), ptr addrspace(271) %669, align 4, !dbg !3593
  store ptr addrspace(271) %676, ptr addrspace(271) %677, align 4, !dbg !3594
  %678 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3595
  %679 = getelementptr inbounds nuw i8, ptr addrspace(271) %678, i32 4, !dbg !3596
  %680 = load ptr addrspace(271), ptr addrspace(271) %679, align 4, !dbg !3596
  %681 = getelementptr inbounds nuw i8, ptr addrspace(271) %680, i32 1848, !dbg !3597
  %682 = load ptr addrspace(271), ptr addrspace(271) %669, align 4, !dbg !3598
  %683 = getelementptr inbounds nuw i8, ptr addrspace(271) %682, i32 4, !dbg !3599
  store ptr addrspace(271) %681, ptr addrspace(271) %683, align 4, !dbg !3600
  %684 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3601
  %685 = getelementptr inbounds nuw i8, ptr addrspace(271) %684, i32 4, !dbg !3602
  %686 = load ptr addrspace(271), ptr addrspace(271) %685, align 4, !dbg !3602
  %687 = getelementptr inbounds nuw i8, ptr addrspace(271) %686, i32 1876, !dbg !3603
  %688 = load ptr addrspace(271), ptr addrspace(271) %669, align 4, !dbg !3604
  %689 = getelementptr inbounds nuw i8, ptr addrspace(271) %688, i32 8, !dbg !3605
  store ptr addrspace(271) %687, ptr addrspace(271) %689, align 4, !dbg !3606
  %690 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3607
  %691 = getelementptr inbounds nuw i8, ptr addrspace(271) %690, i32 4, !dbg !3608
  %692 = load ptr addrspace(271), ptr addrspace(271) %691, align 4, !dbg !3608
  %693 = getelementptr inbounds nuw i8, ptr addrspace(271) %692, i32 1904, !dbg !3609
  %694 = load ptr addrspace(271), ptr addrspace(271) %669, align 4, !dbg !3610
  %695 = getelementptr inbounds nuw i8, ptr addrspace(271) %694, i32 12, !dbg !3611
  store ptr addrspace(271) %693, ptr addrspace(271) %695, align 4, !dbg !3612
  %696 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3613
  %697 = getelementptr inbounds nuw i8, ptr addrspace(271) %696, i32 4, !dbg !3614
  %698 = load ptr addrspace(271), ptr addrspace(271) %697, align 4, !dbg !3614
  %699 = getelementptr inbounds nuw i8, ptr addrspace(271) %698, i32 1932, !dbg !3615
  %700 = load ptr addrspace(271), ptr addrspace(271) %669, align 4, !dbg !3616
  %701 = getelementptr inbounds nuw i8, ptr addrspace(271) %700, i32 16, !dbg !3617
  store ptr addrspace(271) %699, ptr addrspace(271) %701, align 4, !dbg !3618
  %702 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 328, !dbg !3619
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateKiLamps to ptr addrspace(271)), ptr addrspace(271) %702, align 4, !dbg !3620
  %703 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 332, !dbg !3621
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %703, align 4, !dbg !3622
  %704 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3623
  %705 = getelementptr inbounds nuw i8, ptr addrspace(271) %704, i32 8, !dbg !3624
  %706 = load ptr addrspace(271), ptr addrspace(271) %705, align 4, !dbg !3624
    #dbg_value(ptr addrspace(271) %706, !2663, !DIExpression(DW_OP_plus_uconst, 392, DW_OP_stack_value), !2665)
  %707 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 408, !dbg !3625
  store i32 -3, ptr addrspace(271) %707, align 4, !dbg !3626
  %708 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 412, !dbg !3627
  store i32 -3, ptr addrspace(271) %708, align 4, !dbg !3628
  %709 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 424, !dbg !3629
  store i32 5, ptr addrspace(271) %709, align 4, !dbg !3630
  %710 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3631
  %711 = addrspacecast ptr %710 to ptr addrspace(271), !dbg !3632
  %712 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 428, !dbg !3633
  store ptr addrspace(271) %711, ptr addrspace(271) %712, align 4, !dbg !3634
  %713 = load i32, ptr addrspace(271) %709, align 4, !dbg !3635
  %714 = shl i32 %713, 2, !dbg !3636
  %715 = tail call ptr @memset(ptr noundef %710, i32 noundef 0, i32 noundef %714) #7, !dbg !3637
  %716 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3638
  %717 = getelementptr inbounds nuw i8, ptr addrspace(271) %716, i32 4, !dbg !3639
  %718 = load ptr addrspace(271), ptr addrspace(271) %717, align 4, !dbg !3639
  %719 = getelementptr inbounds nuw i8, ptr addrspace(271) %718, i32 1960, !dbg !3640
  %720 = load ptr addrspace(271), ptr addrspace(271) %712, align 4, !dbg !3641
  store ptr addrspace(271) %719, ptr addrspace(271) %720, align 4, !dbg !3642
  %721 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3643
  %722 = getelementptr inbounds nuw i8, ptr addrspace(271) %721, i32 4, !dbg !3644
  %723 = load ptr addrspace(271), ptr addrspace(271) %722, align 4, !dbg !3644
  %724 = getelementptr inbounds nuw i8, ptr addrspace(271) %723, i32 1988, !dbg !3645
  %725 = load ptr addrspace(271), ptr addrspace(271) %712, align 4, !dbg !3646
  %726 = getelementptr inbounds nuw i8, ptr addrspace(271) %725, i32 4, !dbg !3647
  store ptr addrspace(271) %724, ptr addrspace(271) %726, align 4, !dbg !3648
  %727 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3649
  %728 = getelementptr inbounds nuw i8, ptr addrspace(271) %727, i32 4, !dbg !3650
  %729 = load ptr addrspace(271), ptr addrspace(271) %728, align 4, !dbg !3650
  %730 = getelementptr inbounds nuw i8, ptr addrspace(271) %729, i32 2016, !dbg !3651
  %731 = load ptr addrspace(271), ptr addrspace(271) %712, align 4, !dbg !3652
  %732 = getelementptr inbounds nuw i8, ptr addrspace(271) %731, i32 8, !dbg !3653
  store ptr addrspace(271) %730, ptr addrspace(271) %732, align 4, !dbg !3654
  %733 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3655
  %734 = getelementptr inbounds nuw i8, ptr addrspace(271) %733, i32 4, !dbg !3656
  %735 = load ptr addrspace(271), ptr addrspace(271) %734, align 4, !dbg !3656
  %736 = getelementptr inbounds nuw i8, ptr addrspace(271) %735, i32 2044, !dbg !3657
  %737 = load ptr addrspace(271), ptr addrspace(271) %712, align 4, !dbg !3658
  %738 = getelementptr inbounds nuw i8, ptr addrspace(271) %737, i32 12, !dbg !3659
  store ptr addrspace(271) %736, ptr addrspace(271) %738, align 4, !dbg !3660
  %739 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3661
  %740 = getelementptr inbounds nuw i8, ptr addrspace(271) %739, i32 4, !dbg !3662
  %741 = load ptr addrspace(271), ptr addrspace(271) %740, align 4, !dbg !3662
  %742 = getelementptr inbounds nuw i8, ptr addrspace(271) %741, i32 2072, !dbg !3663
  %743 = load ptr addrspace(271), ptr addrspace(271) %712, align 4, !dbg !3664
  %744 = getelementptr inbounds nuw i8, ptr addrspace(271) %743, i32 16, !dbg !3665
  store ptr addrspace(271) %742, ptr addrspace(271) %744, align 4, !dbg !3666
  %745 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 440, !dbg !3667
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateMaxPowerLamps to ptr addrspace(271)), ptr addrspace(271) %745, align 4, !dbg !3668
  %746 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 444, !dbg !3669
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %746, align 4, !dbg !3670
  %747 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3671
  %748 = getelementptr inbounds nuw i8, ptr addrspace(271) %747, i32 8, !dbg !3672
  %749 = load ptr addrspace(271), ptr addrspace(271) %748, align 4, !dbg !3672
    #dbg_value(ptr addrspace(271) %749, !2663, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !2665)
  %750 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 256, !dbg !3673
  store i32 15, ptr addrspace(271) %750, align 4, !dbg !3674
  %751 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 240, !dbg !3675
  store i32 64, ptr addrspace(271) %751, align 4, !dbg !3676
  %752 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 244, !dbg !3677
  store i32 27, ptr addrspace(271) %752, align 4, !dbg !3678
  %753 = tail call ptr @Heap_Alloc(i32 noundef 60, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3679
  %754 = addrspacecast ptr %753 to ptr addrspace(271), !dbg !3680
  %755 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 260, !dbg !3681
  store ptr addrspace(271) %754, ptr addrspace(271) %755, align 4, !dbg !3682
  %756 = load i32, ptr addrspace(271) %750, align 4, !dbg !3683
  %757 = shl i32 %756, 2, !dbg !3684
  %758 = tail call ptr @memset(ptr noundef %753, i32 noundef 0, i32 noundef %757) #7, !dbg !3685
  %759 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3686
  %760 = getelementptr inbounds nuw i8, ptr addrspace(271) %759, i32 4, !dbg !3687
  %761 = load ptr addrspace(271), ptr addrspace(271) %760, align 4, !dbg !3687
  %762 = getelementptr inbounds nuw i8, ptr addrspace(271) %761, i32 420, !dbg !3688
  %763 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3689
  store ptr addrspace(271) %762, ptr addrspace(271) %763, align 4, !dbg !3690
  %764 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3691
  %765 = getelementptr inbounds nuw i8, ptr addrspace(271) %764, i32 4, !dbg !3692
  %766 = load ptr addrspace(271), ptr addrspace(271) %765, align 4, !dbg !3692
  %767 = getelementptr inbounds nuw i8, ptr addrspace(271) %766, i32 448, !dbg !3693
  %768 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3694
  %769 = getelementptr inbounds nuw i8, ptr addrspace(271) %768, i32 4, !dbg !3695
  store ptr addrspace(271) %767, ptr addrspace(271) %769, align 4, !dbg !3696
  %770 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3697
  %771 = getelementptr inbounds nuw i8, ptr addrspace(271) %770, i32 4, !dbg !3698
  %772 = load ptr addrspace(271), ptr addrspace(271) %771, align 4, !dbg !3698
  %773 = getelementptr inbounds nuw i8, ptr addrspace(271) %772, i32 476, !dbg !3699
  %774 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3700
  %775 = getelementptr inbounds nuw i8, ptr addrspace(271) %774, i32 8, !dbg !3701
  store ptr addrspace(271) %773, ptr addrspace(271) %775, align 4, !dbg !3702
  %776 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3703
  %777 = getelementptr inbounds nuw i8, ptr addrspace(271) %776, i32 4, !dbg !3704
  %778 = load ptr addrspace(271), ptr addrspace(271) %777, align 4, !dbg !3704
  %779 = getelementptr inbounds nuw i8, ptr addrspace(271) %778, i32 504, !dbg !3705
  %780 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3706
  %781 = getelementptr inbounds nuw i8, ptr addrspace(271) %780, i32 12, !dbg !3707
  store ptr addrspace(271) %779, ptr addrspace(271) %781, align 4, !dbg !3708
  %782 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3709
  %783 = getelementptr inbounds nuw i8, ptr addrspace(271) %782, i32 4, !dbg !3710
  %784 = load ptr addrspace(271), ptr addrspace(271) %783, align 4, !dbg !3710
  %785 = getelementptr inbounds nuw i8, ptr addrspace(271) %784, i32 532, !dbg !3711
  %786 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3712
  %787 = getelementptr inbounds nuw i8, ptr addrspace(271) %786, i32 16, !dbg !3713
  store ptr addrspace(271) %785, ptr addrspace(271) %787, align 4, !dbg !3714
  %788 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3715
  %789 = getelementptr inbounds nuw i8, ptr addrspace(271) %788, i32 4, !dbg !3716
  %790 = load ptr addrspace(271), ptr addrspace(271) %789, align 4, !dbg !3716
  %791 = getelementptr inbounds nuw i8, ptr addrspace(271) %790, i32 560, !dbg !3717
  %792 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3718
  %793 = getelementptr inbounds nuw i8, ptr addrspace(271) %792, i32 20, !dbg !3719
  store ptr addrspace(271) %791, ptr addrspace(271) %793, align 4, !dbg !3720
  %794 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3721
  %795 = getelementptr inbounds nuw i8, ptr addrspace(271) %794, i32 4, !dbg !3722
  %796 = load ptr addrspace(271), ptr addrspace(271) %795, align 4, !dbg !3722
  %797 = getelementptr inbounds nuw i8, ptr addrspace(271) %796, i32 588, !dbg !3723
  %798 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3724
  %799 = getelementptr inbounds nuw i8, ptr addrspace(271) %798, i32 24, !dbg !3725
  store ptr addrspace(271) %797, ptr addrspace(271) %799, align 4, !dbg !3726
  %800 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3727
  %801 = getelementptr inbounds nuw i8, ptr addrspace(271) %800, i32 4, !dbg !3728
  %802 = load ptr addrspace(271), ptr addrspace(271) %801, align 4, !dbg !3728
  %803 = getelementptr inbounds nuw i8, ptr addrspace(271) %802, i32 616, !dbg !3729
  %804 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3730
  %805 = getelementptr inbounds nuw i8, ptr addrspace(271) %804, i32 28, !dbg !3731
  store ptr addrspace(271) %803, ptr addrspace(271) %805, align 4, !dbg !3732
  %806 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3733
  %807 = getelementptr inbounds nuw i8, ptr addrspace(271) %806, i32 4, !dbg !3734
  %808 = load ptr addrspace(271), ptr addrspace(271) %807, align 4, !dbg !3734
  %809 = getelementptr inbounds nuw i8, ptr addrspace(271) %808, i32 644, !dbg !3735
  %810 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3736
  %811 = getelementptr inbounds nuw i8, ptr addrspace(271) %810, i32 32, !dbg !3737
  store ptr addrspace(271) %809, ptr addrspace(271) %811, align 4, !dbg !3738
  %812 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3739
  %813 = getelementptr inbounds nuw i8, ptr addrspace(271) %812, i32 4, !dbg !3740
  %814 = load ptr addrspace(271), ptr addrspace(271) %813, align 4, !dbg !3740
  %815 = getelementptr inbounds nuw i8, ptr addrspace(271) %814, i32 672, !dbg !3741
  %816 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3742
  %817 = getelementptr inbounds nuw i8, ptr addrspace(271) %816, i32 36, !dbg !3743
  store ptr addrspace(271) %815, ptr addrspace(271) %817, align 4, !dbg !3744
  %818 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3745
  %819 = getelementptr inbounds nuw i8, ptr addrspace(271) %818, i32 4, !dbg !3746
  %820 = load ptr addrspace(271), ptr addrspace(271) %819, align 4, !dbg !3746
  %821 = getelementptr inbounds nuw i8, ptr addrspace(271) %820, i32 700, !dbg !3747
  %822 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3748
  %823 = getelementptr inbounds nuw i8, ptr addrspace(271) %822, i32 40, !dbg !3749
  store ptr addrspace(271) %821, ptr addrspace(271) %823, align 4, !dbg !3750
  %824 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3751
  %825 = getelementptr inbounds nuw i8, ptr addrspace(271) %824, i32 4, !dbg !3752
  %826 = load ptr addrspace(271), ptr addrspace(271) %825, align 4, !dbg !3752
  %827 = getelementptr inbounds nuw i8, ptr addrspace(271) %826, i32 728, !dbg !3753
  %828 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3754
  %829 = getelementptr inbounds nuw i8, ptr addrspace(271) %828, i32 44, !dbg !3755
  store ptr addrspace(271) %827, ptr addrspace(271) %829, align 4, !dbg !3756
  %830 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3757
  %831 = getelementptr inbounds nuw i8, ptr addrspace(271) %830, i32 4, !dbg !3758
  %832 = load ptr addrspace(271), ptr addrspace(271) %831, align 4, !dbg !3758
  %833 = getelementptr inbounds nuw i8, ptr addrspace(271) %832, i32 756, !dbg !3759
  %834 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3760
  %835 = getelementptr inbounds nuw i8, ptr addrspace(271) %834, i32 48, !dbg !3761
  store ptr addrspace(271) %833, ptr addrspace(271) %835, align 4, !dbg !3762
  %836 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3763
  %837 = getelementptr inbounds nuw i8, ptr addrspace(271) %836, i32 4, !dbg !3764
  %838 = load ptr addrspace(271), ptr addrspace(271) %837, align 4, !dbg !3764
  %839 = getelementptr inbounds nuw i8, ptr addrspace(271) %838, i32 784, !dbg !3765
  %840 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3766
  %841 = getelementptr inbounds nuw i8, ptr addrspace(271) %840, i32 52, !dbg !3767
  store ptr addrspace(271) %839, ptr addrspace(271) %841, align 4, !dbg !3768
  %842 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3769
  %843 = getelementptr inbounds nuw i8, ptr addrspace(271) %842, i32 4, !dbg !3770
  %844 = load ptr addrspace(271), ptr addrspace(271) %843, align 4, !dbg !3770
  %845 = getelementptr inbounds nuw i8, ptr addrspace(271) %844, i32 812, !dbg !3771
  %846 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !3772
  %847 = getelementptr inbounds nuw i8, ptr addrspace(271) %846, i32 56, !dbg !3773
  store ptr addrspace(271) %845, ptr addrspace(271) %847, align 4, !dbg !3774
  %848 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 264, !dbg !3775
  store i32 1, ptr addrspace(271) %848, align 4, !dbg !3776
  %849 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3777
  %850 = addrspacecast ptr %849 to ptr addrspace(271), !dbg !3778
  %851 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 268, !dbg !3779
  store ptr addrspace(271) %850, ptr addrspace(271) %851, align 4, !dbg !3780
  %852 = load i32, ptr addrspace(271) %848, align 4, !dbg !3781
  %853 = shl i32 %852, 2, !dbg !3782
  %854 = tail call ptr @memset(ptr noundef %849, i32 noundef 0, i32 noundef %853) #7, !dbg !3783
  %855 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3784
  %856 = getelementptr inbounds nuw i8, ptr addrspace(271) %855, i32 8, !dbg !3785
  %857 = load ptr addrspace(271), ptr addrspace(271) %856, align 4, !dbg !3785
  %858 = getelementptr inbounds nuw i8, ptr addrspace(271) %857, i32 280, !dbg !3786
  %859 = load ptr addrspace(271), ptr addrspace(271) %851, align 4, !dbg !3787
  store ptr addrspace(271) %858, ptr addrspace(271) %859, align 4, !dbg !3788
  %860 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 276, !dbg !3789
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %860, align 4, !dbg !3790
  %861 = getelementptr inbounds nuw i8, ptr addrspace(271) %749, i32 272, !dbg !3791
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateKi to ptr addrspace(271)), ptr addrspace(271) %861, align 4, !dbg !3792
  %862 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3793
  %863 = getelementptr inbounds nuw i8, ptr addrspace(271) %862, i32 8, !dbg !3794
  %864 = load ptr addrspace(271), ptr addrspace(271) %863, align 4, !dbg !3794
    #dbg_value(ptr addrspace(271) %864, !2663, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !2665)
  %865 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 352, !dbg !3795
  store i32 64, ptr addrspace(271) %865, align 4, !dbg !3796
  %866 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 356, !dbg !3797
  store i32 27, ptr addrspace(271) %866, align 4, !dbg !3798
  %867 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 368, !dbg !3799
  store i32 5, ptr addrspace(271) %867, align 4, !dbg !3800
  %868 = tail call ptr @Heap_Alloc(i32 noundef 20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3801
  %869 = addrspacecast ptr %868 to ptr addrspace(271), !dbg !3802
  %870 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 372, !dbg !3803
  store ptr addrspace(271) %869, ptr addrspace(271) %870, align 4, !dbg !3804
  %871 = load i32, ptr addrspace(271) %867, align 4, !dbg !3805
  %872 = shl i32 %871, 2, !dbg !3806
  %873 = tail call ptr @memset(ptr noundef %868, i32 noundef 0, i32 noundef %872) #7, !dbg !3807
  %874 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3808
  %875 = getelementptr inbounds nuw i8, ptr addrspace(271) %874, i32 4, !dbg !3809
  %876 = load ptr addrspace(271), ptr addrspace(271) %875, align 4, !dbg !3809
  %877 = getelementptr inbounds nuw i8, ptr addrspace(271) %876, i32 840, !dbg !3810
  %878 = load ptr addrspace(271), ptr addrspace(271) %870, align 4, !dbg !3811
  store ptr addrspace(271) %877, ptr addrspace(271) %878, align 4, !dbg !3812
  %879 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3813
  %880 = getelementptr inbounds nuw i8, ptr addrspace(271) %879, i32 4, !dbg !3814
  %881 = load ptr addrspace(271), ptr addrspace(271) %880, align 4, !dbg !3814
  %882 = getelementptr inbounds nuw i8, ptr addrspace(271) %881, i32 868, !dbg !3815
  %883 = load ptr addrspace(271), ptr addrspace(271) %870, align 4, !dbg !3816
  %884 = getelementptr inbounds nuw i8, ptr addrspace(271) %883, i32 4, !dbg !3817
  store ptr addrspace(271) %882, ptr addrspace(271) %884, align 4, !dbg !3818
  %885 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3819
  %886 = getelementptr inbounds nuw i8, ptr addrspace(271) %885, i32 4, !dbg !3820
  %887 = load ptr addrspace(271), ptr addrspace(271) %886, align 4, !dbg !3820
  %888 = getelementptr inbounds nuw i8, ptr addrspace(271) %887, i32 896, !dbg !3821
  %889 = load ptr addrspace(271), ptr addrspace(271) %870, align 4, !dbg !3822
  %890 = getelementptr inbounds nuw i8, ptr addrspace(271) %889, i32 8, !dbg !3823
  store ptr addrspace(271) %888, ptr addrspace(271) %890, align 4, !dbg !3824
  %891 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3825
  %892 = getelementptr inbounds nuw i8, ptr addrspace(271) %891, i32 4, !dbg !3826
  %893 = load ptr addrspace(271), ptr addrspace(271) %892, align 4, !dbg !3826
  %894 = getelementptr inbounds nuw i8, ptr addrspace(271) %893, i32 924, !dbg !3827
  %895 = load ptr addrspace(271), ptr addrspace(271) %870, align 4, !dbg !3828
  %896 = getelementptr inbounds nuw i8, ptr addrspace(271) %895, i32 12, !dbg !3829
  store ptr addrspace(271) %894, ptr addrspace(271) %896, align 4, !dbg !3830
  %897 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3831
  %898 = getelementptr inbounds nuw i8, ptr addrspace(271) %897, i32 4, !dbg !3832
  %899 = load ptr addrspace(271), ptr addrspace(271) %898, align 4, !dbg !3832
  %900 = getelementptr inbounds nuw i8, ptr addrspace(271) %899, i32 952, !dbg !3833
  %901 = load ptr addrspace(271), ptr addrspace(271) %870, align 4, !dbg !3834
  %902 = getelementptr inbounds nuw i8, ptr addrspace(271) %901, i32 16, !dbg !3835
  store ptr addrspace(271) %900, ptr addrspace(271) %902, align 4, !dbg !3836
  %903 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 376, !dbg !3837
  store i32 1, ptr addrspace(271) %903, align 4, !dbg !3838
  %904 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3839
  %905 = addrspacecast ptr %904 to ptr addrspace(271), !dbg !3840
  %906 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 380, !dbg !3841
  store ptr addrspace(271) %905, ptr addrspace(271) %906, align 4, !dbg !3842
  %907 = load i32, ptr addrspace(271) %903, align 4, !dbg !3843
  %908 = shl i32 %907, 2, !dbg !3844
  %909 = tail call ptr @memset(ptr noundef %904, i32 noundef 0, i32 noundef %908) #7, !dbg !3845
  %910 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3846
  %911 = getelementptr inbounds nuw i8, ptr addrspace(271) %910, i32 8, !dbg !3847
  %912 = load ptr addrspace(271), ptr addrspace(271) %911, align 4, !dbg !3847
  %913 = getelementptr inbounds nuw i8, ptr addrspace(271) %912, i32 392, !dbg !3848
  %914 = load ptr addrspace(271), ptr addrspace(271) %906, align 4, !dbg !3849
  store ptr addrspace(271) %913, ptr addrspace(271) %914, align 4, !dbg !3850
  %915 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 388, !dbg !3851
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %915, align 4, !dbg !3852
  %916 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 384, !dbg !3853
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateMaxPower to ptr addrspace(271)), ptr addrspace(271) %916, align 4, !dbg !3854
  %917 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3855
  %918 = getelementptr inbounds nuw i8, ptr addrspace(271) %917, i32 8, !dbg !3856
  %919 = load ptr addrspace(271), ptr addrspace(271) %918, align 4, !dbg !3856
    #dbg_value(ptr addrspace(271) %919, !2663, !DIExpression(DW_OP_plus_uconst, 616, DW_OP_stack_value), !2665)
  %920 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 632, !dbg !3857
  store i32 16, ptr addrspace(271) %920, align 4, !dbg !3858
  %921 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 636, !dbg !3859
  store i32 3, ptr addrspace(271) %921, align 4, !dbg !3860
  %922 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 648, !dbg !3861
  store i32 1, ptr addrspace(271) %922, align 4, !dbg !3862
  %923 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3863
  %924 = addrspacecast ptr %923 to ptr addrspace(271), !dbg !3864
  %925 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 652, !dbg !3865
  store ptr addrspace(271) %924, ptr addrspace(271) %925, align 4, !dbg !3866
  %926 = load i32, ptr addrspace(271) %922, align 4, !dbg !3867
  %927 = shl i32 %926, 2, !dbg !3868
  %928 = tail call ptr @memset(ptr noundef %923, i32 noundef 0, i32 noundef %927) #7, !dbg !3869
  %929 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3870
  %930 = getelementptr inbounds nuw i8, ptr addrspace(271) %929, i32 4, !dbg !3871
  %931 = load ptr addrspace(271), ptr addrspace(271) %930, align 4, !dbg !3871
  %932 = getelementptr inbounds nuw i8, ptr addrspace(271) %931, i32 1792, !dbg !3872
  %933 = load ptr addrspace(271), ptr addrspace(271) %925, align 4, !dbg !3873
  store ptr addrspace(271) %932, ptr addrspace(271) %933, align 4, !dbg !3874
  %934 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 668, !dbg !3875
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawFace to ptr addrspace(271)), ptr addrspace(271) %934, align 4, !dbg !3876
  %935 = getelementptr inbounds nuw i8, ptr addrspace(271) %919, i32 664, !dbg !3877
  store ptr addrspace(271) null, ptr addrspace(271) %935, align 4, !dbg !3878
  %936 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3879
  %937 = getelementptr inbounds nuw i8, ptr addrspace(271) %936, i32 8, !dbg !3880
  %938 = load ptr addrspace(271), ptr addrspace(271) %937, align 4, !dbg !3880
    #dbg_value(ptr addrspace(271) %938, !2663, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !2665)
  %939 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 72, !dbg !3881
  store i32 -2, ptr addrspace(271) %939, align 4, !dbg !3882
  %940 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 88, !dbg !3883
  store i32 6, ptr addrspace(271) %940, align 4, !dbg !3884
  %941 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 76, !dbg !3885
  store i32 8, ptr addrspace(271) %941, align 4, !dbg !3886
  %942 = tail call ptr @Heap_Alloc(i32 noundef 24, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3887
  %943 = addrspacecast ptr %942 to ptr addrspace(271), !dbg !3888
  %944 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 92, !dbg !3889
  store ptr addrspace(271) %943, ptr addrspace(271) %944, align 4, !dbg !3890
  %945 = load i32, ptr addrspace(271) %940, align 4, !dbg !3891
  %946 = shl i32 %945, 2, !dbg !3892
  %947 = tail call ptr @memset(ptr noundef %942, i32 noundef 0, i32 noundef %946) #7, !dbg !3893
  %948 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3894
  %949 = getelementptr inbounds nuw i8, ptr addrspace(271) %948, i32 4, !dbg !3895
  %950 = load ptr addrspace(271), ptr addrspace(271) %949, align 4, !dbg !3895
  %951 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3896
  store ptr addrspace(271) %950, ptr addrspace(271) %951, align 4, !dbg !3897
  %952 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3898
  %953 = getelementptr inbounds nuw i8, ptr addrspace(271) %952, i32 4, !dbg !3899
  %954 = load ptr addrspace(271), ptr addrspace(271) %953, align 4, !dbg !3899
  %955 = getelementptr inbounds nuw i8, ptr addrspace(271) %954, i32 1008, !dbg !3900
  %956 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3901
  %957 = getelementptr inbounds nuw i8, ptr addrspace(271) %956, i32 4, !dbg !3902
  store ptr addrspace(271) %955, ptr addrspace(271) %957, align 4, !dbg !3903
  %958 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3904
  %959 = getelementptr inbounds nuw i8, ptr addrspace(271) %958, i32 4, !dbg !3905
  %960 = load ptr addrspace(271), ptr addrspace(271) %959, align 4, !dbg !3905
  %961 = getelementptr inbounds nuw i8, ptr addrspace(271) %960, i32 1092, !dbg !3906
  %962 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3907
  %963 = getelementptr inbounds nuw i8, ptr addrspace(271) %962, i32 8, !dbg !3908
  store ptr addrspace(271) %961, ptr addrspace(271) %963, align 4, !dbg !3909
  %964 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3910
  %965 = getelementptr inbounds nuw i8, ptr addrspace(271) %964, i32 4, !dbg !3911
  %966 = load ptr addrspace(271), ptr addrspace(271) %965, align 4, !dbg !3911
  %967 = getelementptr inbounds nuw i8, ptr addrspace(271) %966, i32 1120, !dbg !3912
  %968 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3913
  %969 = getelementptr inbounds nuw i8, ptr addrspace(271) %968, i32 12, !dbg !3914
  store ptr addrspace(271) %967, ptr addrspace(271) %969, align 4, !dbg !3915
  %970 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3916
  %971 = getelementptr inbounds nuw i8, ptr addrspace(271) %970, i32 4, !dbg !3917
  %972 = load ptr addrspace(271), ptr addrspace(271) %971, align 4, !dbg !3917
  %973 = getelementptr inbounds nuw i8, ptr addrspace(271) %972, i32 1148, !dbg !3918
  %974 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3919
  %975 = getelementptr inbounds nuw i8, ptr addrspace(271) %974, i32 16, !dbg !3920
  store ptr addrspace(271) %973, ptr addrspace(271) %975, align 4, !dbg !3921
  %976 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3922
  %977 = getelementptr inbounds nuw i8, ptr addrspace(271) %976, i32 4, !dbg !3923
  %978 = load ptr addrspace(271), ptr addrspace(271) %977, align 4, !dbg !3923
  %979 = getelementptr inbounds nuw i8, ptr addrspace(271) %978, i32 1176, !dbg !3924
  %980 = load ptr addrspace(271), ptr addrspace(271) %944, align 4, !dbg !3925
  %981 = getelementptr inbounds nuw i8, ptr addrspace(271) %980, i32 20, !dbg !3926
  store ptr addrspace(271) %979, ptr addrspace(271) %981, align 4, !dbg !3927
  %982 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 96, !dbg !3928
  store i32 8, ptr addrspace(271) %982, align 4, !dbg !3929
  %983 = tail call ptr @Heap_Alloc(i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3930
  %984 = addrspacecast ptr %983 to ptr addrspace(271), !dbg !3931
  %985 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 100, !dbg !3932
  store ptr addrspace(271) %984, ptr addrspace(271) %985, align 4, !dbg !3933
  %986 = load i32, ptr addrspace(271) %982, align 4, !dbg !3934
  %987 = shl i32 %986, 2, !dbg !3935
  %988 = tail call ptr @memset(ptr noundef %983, i32 noundef 0, i32 noundef %987) #7, !dbg !3936
  %989 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3937
  %990 = getelementptr inbounds nuw i8, ptr addrspace(271) %989, i32 8, !dbg !3938
  %991 = load ptr addrspace(271), ptr addrspace(271) %990, align 4, !dbg !3938
  %992 = getelementptr inbounds nuw i8, ptr addrspace(271) %991, i32 560, !dbg !3939
  %993 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3940
  store ptr addrspace(271) %992, ptr addrspace(271) %993, align 4, !dbg !3941
  %994 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3942
  %995 = getelementptr inbounds nuw i8, ptr addrspace(271) %994, i32 8, !dbg !3943
  %996 = load ptr addrspace(271), ptr addrspace(271) %995, align 4, !dbg !3943
  %997 = getelementptr inbounds nuw i8, ptr addrspace(271) %996, i32 112, !dbg !3944
  %998 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3945
  %999 = getelementptr inbounds nuw i8, ptr addrspace(271) %998, i32 4, !dbg !3946
  store ptr addrspace(271) %997, ptr addrspace(271) %999, align 4, !dbg !3947
  %1000 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3948
  %1001 = getelementptr inbounds nuw i8, ptr addrspace(271) %1000, i32 8, !dbg !3949
  %1002 = load ptr addrspace(271), ptr addrspace(271) %1001, align 4, !dbg !3949
  %1003 = getelementptr inbounds nuw i8, ptr addrspace(271) %1002, i32 168, !dbg !3950
  %1004 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3951
  %1005 = getelementptr inbounds nuw i8, ptr addrspace(271) %1004, i32 8, !dbg !3952
  store ptr addrspace(271) %1003, ptr addrspace(271) %1005, align 4, !dbg !3953
  %1006 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3954
  %1007 = getelementptr inbounds nuw i8, ptr addrspace(271) %1006, i32 8, !dbg !3955
  %1008 = load ptr addrspace(271), ptr addrspace(271) %1007, align 4, !dbg !3955
  %1009 = getelementptr inbounds nuw i8, ptr addrspace(271) %1008, i32 224, !dbg !3956
  %1010 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3957
  %1011 = getelementptr inbounds nuw i8, ptr addrspace(271) %1010, i32 12, !dbg !3958
  store ptr addrspace(271) %1009, ptr addrspace(271) %1011, align 4, !dbg !3959
  %1012 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3960
  %1013 = getelementptr inbounds nuw i8, ptr addrspace(271) %1012, i32 8, !dbg !3961
  %1014 = load ptr addrspace(271), ptr addrspace(271) %1013, align 4, !dbg !3961
  %1015 = getelementptr inbounds nuw i8, ptr addrspace(271) %1014, i32 336, !dbg !3962
  %1016 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3963
  %1017 = getelementptr inbounds nuw i8, ptr addrspace(271) %1016, i32 16, !dbg !3964
  store ptr addrspace(271) %1015, ptr addrspace(271) %1017, align 4, !dbg !3965
  %1018 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3966
  %1019 = getelementptr inbounds nuw i8, ptr addrspace(271) %1018, i32 8, !dbg !3967
  %1020 = load ptr addrspace(271), ptr addrspace(271) %1019, align 4, !dbg !3967
  %1021 = getelementptr inbounds nuw i8, ptr addrspace(271) %1020, i32 448, !dbg !3968
  %1022 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3969
  %1023 = getelementptr inbounds nuw i8, ptr addrspace(271) %1022, i32 20, !dbg !3970
  store ptr addrspace(271) %1021, ptr addrspace(271) %1023, align 4, !dbg !3971
  %1024 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3972
  %1025 = getelementptr inbounds nuw i8, ptr addrspace(271) %1024, i32 8, !dbg !3973
  %1026 = load ptr addrspace(271), ptr addrspace(271) %1025, align 4, !dbg !3973
  %1027 = getelementptr inbounds nuw i8, ptr addrspace(271) %1026, i32 504, !dbg !3974
  %1028 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3975
  %1029 = getelementptr inbounds nuw i8, ptr addrspace(271) %1028, i32 24, !dbg !3976
  store ptr addrspace(271) %1027, ptr addrspace(271) %1029, align 4, !dbg !3977
  %1030 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3978
  %1031 = getelementptr inbounds nuw i8, ptr addrspace(271) %1030, i32 8, !dbg !3979
  %1032 = load ptr addrspace(271), ptr addrspace(271) %1031, align 4, !dbg !3979
  %1033 = getelementptr inbounds nuw i8, ptr addrspace(271) %1032, i32 616, !dbg !3980
  %1034 = load ptr addrspace(271), ptr addrspace(271) %985, align 4, !dbg !3981
  %1035 = getelementptr inbounds nuw i8, ptr addrspace(271) %1034, i32 28, !dbg !3982
  store ptr addrspace(271) %1033, ptr addrspace(271) %1035, align 4, !dbg !3983
  %1036 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 104, !dbg !3984
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdatePanel to ptr addrspace(271)), ptr addrspace(271) %1036, align 4, !dbg !3985
  %1037 = getelementptr inbounds nuw i8, ptr addrspace(271) %938, i32 108, !dbg !3986
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %1037, align 4, !dbg !3987
  %1038 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !3988
  %1039 = getelementptr inbounds nuw i8, ptr addrspace(271) %1038, i32 8, !dbg !3989
  %1040 = load ptr addrspace(271), ptr addrspace(271) %1039, align 4, !dbg !3989
    #dbg_value(ptr addrspace(271) %1040, !2663, !DIExpression(), !2665)
  %1041 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 40, !dbg !3990
  store i32 1, ptr addrspace(271) %1041, align 4, !dbg !3991
  %1042 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 16, !dbg !3992
  store i32 0, ptr addrspace(271) %1042, align 4, !dbg !3993
  %1043 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 20, !dbg !3994
  store i32 0, ptr addrspace(271) %1043, align 4, !dbg !3995
  %1044 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !3996
  %1045 = addrspacecast ptr %1044 to ptr addrspace(271), !dbg !3997
  %1046 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 44, !dbg !3998
  store ptr addrspace(271) %1045, ptr addrspace(271) %1046, align 4, !dbg !3999
  %1047 = load i32, ptr addrspace(271) %1041, align 4, !dbg !4000
  %1048 = shl i32 %1047, 2, !dbg !4001
  %1049 = tail call ptr @memset(ptr noundef %1044, i32 noundef 0, i32 noundef %1048) #7, !dbg !4002
  %1050 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4003
  %1051 = getelementptr inbounds nuw i8, ptr addrspace(271) %1050, i32 8, !dbg !4004
  %1052 = load ptr addrspace(271), ptr addrspace(271) %1051, align 4, !dbg !4004
  %1053 = getelementptr inbounds nuw i8, ptr addrspace(271) %1052, i32 56, !dbg !4005
  %1054 = load ptr addrspace(271), ptr addrspace(271) %1046, align 4, !dbg !4006
  store ptr addrspace(271) %1053, ptr addrspace(271) %1054, align 4, !dbg !4007
  %1055 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 48, !dbg !4008
  store ptr addrspace(271) addrspacecast (ptr @HudGauge_UpdateRoot to ptr addrspace(271)), ptr addrspace(271) %1055, align 4, !dbg !4009
  %1056 = getelementptr inbounds nuw i8, ptr addrspace(271) %1040, i32 52, !dbg !4010
  store ptr addrspace(271) null, ptr addrspace(271) %1056, align 4, !dbg !4011
  %1057 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4012
  %1058 = getelementptr inbounds nuw i8, ptr addrspace(271) %1057, i32 8, !dbg !4013
  %1059 = load ptr addrspace(271), ptr addrspace(271) %1058, align 4, !dbg !4014
  store ptr addrspace(271) %1059, ptr %0, align 4, !dbg !4015
  ret void, !dbg !4016
}

; Function Attrs: noimplicitfloat
declare !dbg !4017 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4021 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_MultiHud() local_unnamed_addr #0 !dbg !4024 {
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !4025
  %2 = icmp sgt i32 %1, 2, !dbg !4026
  br i1 %2, label %3, label %7, !dbg !4027

3:                                                ; preds = %0
  %4 = tail call i32 @Battle_IsSplitScreen() #7, !dbg !4028
  %5 = icmp ne i32 %4, 0, !dbg !4029
  %6 = zext i1 %5 to i32, !dbg !4030
  br label %7

7:                                                ; preds = %3, %0
  %8 = phi i32 [ 0, %0 ], [ %6, %3 ], !dbg !4031
  ret i32 %8, !dbg !4032
}

; Function Attrs: noimplicitfloat
declare !dbg !4033 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4034 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 1, -2147483648) i32 @Port_HudPartCount() local_unnamed_addr #0 !dbg !4035 {
  %1 = tail call i32 @Port_FusionViews(i32 noundef -1) #7, !dbg !4039
    #dbg_value(i32 %1, !4037, !DIExpression(), !4040)
  %2 = icmp slt i32 %1, 1, !dbg !4041
  br i1 %2, label %3, label %10

3:                                                ; preds = %0
  %4 = tail call i32 @Port_QuadMode() #7, !dbg !4043
  %5 = icmp eq i32 %4, 0, !dbg !4044
  br i1 %5, label %10, label %6, !dbg !4045

6:                                                ; preds = %3
  %7 = tail call i32 @Port_QuadThree() #7, !dbg !4046
  %8 = icmp eq i32 %7, 0, !dbg !4046
  %9 = select i1 %8, i32 4, i32 3, !dbg !4046
  br label %10, !dbg !4043

10:                                               ; preds = %0, %6, %3
  %11 = phi i32 [ %1, %0 ], [ %9, %6 ], [ 2, %3 ], !dbg !4047
  ret i32 %11, !dbg !4048
}

; Function Attrs: noimplicitfloat
declare !dbg !4049 dso_local i32 @Port_FusionViews(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4052 dso_local i32 @Port_QuadMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4053 dso_local i32 @Port_QuadThree() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_HudPartFighter(i32 noundef %0) local_unnamed_addr #0 !dbg !4054 {
    #dbg_value(i32 %0, !4056, !DIExpression(), !4057)
  %2 = tail call i32 @Port_FusionViews(i32 noundef -1) #7, !dbg !4058
  %3 = icmp sgt i32 %2, 0, !dbg !4061
  br i1 %3, label %4, label %6, !dbg !4062

4:                                                ; preds = %1
  %5 = tail call i32 @Port_FusionViews(i32 noundef %0) #7, !dbg !4063
  br label %23, !dbg !4064

6:                                                ; preds = %1
  %7 = tail call i32 @Port_QuadMode() #7, !dbg !4065
  %8 = icmp eq i32 %7, 0, !dbg !4066
  br i1 %8, label %9, label %18, !dbg !4067

9:                                                ; preds = %6
  %10 = tail call i32 @Port_TagTourActive() #7, !dbg !4068
  %11 = icmp eq i32 %10, 0, !dbg !4069
  br i1 %11, label %15, label %12, !dbg !4070

12:                                               ; preds = %9
  %13 = tail call i32 @Port_TagTourViews() #7, !dbg !4071
  %14 = icmp eq i32 %13, 2, !dbg !4072
  br i1 %14, label %18, label %15, !dbg !4073

15:                                               ; preds = %12, %9
  %16 = tail call i32 @Port_CoopPlayerViews() #7, !dbg !4074
  %17 = icmp eq i32 %16, 2, !dbg !4075
  br i1 %17, label %18, label %20, !dbg !4076

18:                                               ; preds = %15, %12, %6
  %19 = tail call i32 @Port_QuarterFighter(i32 noundef %0) #7, !dbg !4077
  br label %20, !dbg !4078

20:                                               ; preds = %15, %18
  %21 = phi i32 [ %19, %18 ], [ %0, %15 ], !dbg !4078
  %22 = tail call i32 @Port_Spectated(i32 noundef %21) #7, !dbg !4079
  br label %23, !dbg !4080

23:                                               ; preds = %20, %4
  %24 = phi i32 [ %5, %4 ], [ %22, %20 ], !dbg !4057
  ret i32 %24, !dbg !4081
}

; Function Attrs: noimplicitfloat
declare !dbg !4082 dso_local i32 @Port_Spectated(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4083 dso_local i32 @Port_TagTourActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4085 dso_local i32 @Port_TagTourViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4086 dso_local i32 @Port_CoopPlayerViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4088 dso_local i32 @Port_QuarterFighter(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_DrawExtras() local_unnamed_addr #0 !dbg !4089 {
  %1 = alloca [2 x i32], align 8, !DIAssignID !4104
    #dbg_assign(i1 poison, !4091, !DIExpression(), !4104, ptr %1, !DIExpression(), !4105)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #9, !dbg !4106
  store i64 0, ptr %1, align 8, !dbg !4107, !DIAssignID !4108
    #dbg_assign(i64 0, !4091, !DIExpression(), !4108, ptr %1, !DIExpression(), !4105)
  %2 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #7, !dbg !4109
    #dbg_value(i32 %2, !4094, !DIExpression(), !4110)
  switch i32 %2, label %199 [
    i32 0, label %4
    i32 3, label %3
  ], !dbg !4111

3:                                                ; preds = %0
  tail call fastcc void @HudExtra_DrawTargetMark() #8, !dbg !4113
  br label %199, !dbg !4113

4:                                                ; preds = %0
  %5 = tail call ptr @BtlChar_FindBySide(i32 noundef 0) #7, !dbg !4116
  %6 = icmp eq ptr %5, null, !dbg !4118
  br i1 %6, label %199, label %7, !dbg !4119

7:                                                ; preds = %4
  %8 = tail call i32 @BtlChar_GetCount() #7, !dbg !4120
    #dbg_value(i32 %8, !4092, !DIExpression(), !4105)
  %9 = tail call i32 @BtlChar_GetCount() #7, !dbg !4121
  %10 = icmp sgt i32 %9, 2, !dbg !4125
  br i1 %10, label %17, label %11, !dbg !4126

11:                                               ; preds = %17, %7
    #dbg_value(i32 0, !4093, !DIExpression(), !4105)
  %12 = icmp sgt i32 %8, 0, !dbg !4127
  br i1 %12, label %13, label %199, !dbg !4128

13:                                               ; preds = %11
  %14 = tail call i32 @llvm.umin.i32(i32 %8, i32 16), !dbg !4129
  %15 = icmp samesign ult i32 %8, 3
  %16 = zext nneg i32 %14 to i64, !dbg !4130
  br label %106, !dbg !4128

17:                                               ; preds = %7
  %18 = tail call i32 @Battle_IsSplitScreen() #7, !dbg !4131
  %19 = icmp eq i32 %18, 0, !dbg !4132
  br i1 %19, label %11, label %20, !dbg !4133

20:                                               ; preds = %17
  %21 = tail call i32 @Port_QuadMode() #7, !dbg !4134
    #dbg_value(i32 %21, !4137, !DIExpression(), !4179)
  %22 = tail call i32 @Port_FusionViews(i32 noundef -1) #7, !dbg !4180
    #dbg_value(i32 %22, !4037, !DIExpression(), !4182)
  %23 = icmp slt i32 %22, 1, !dbg !4183
  br i1 %23, label %24, label %31

24:                                               ; preds = %20
  %25 = tail call i32 @Port_QuadMode() #7, !dbg !4184
  %26 = icmp eq i32 %25, 0, !dbg !4185
  br i1 %26, label %31, label %27, !dbg !4186

27:                                               ; preds = %24
  %28 = tail call i32 @Port_QuadThree() #7, !dbg !4187
  %29 = icmp eq i32 %28, 0, !dbg !4187
  %30 = select i1 %29, i32 4, i32 3, !dbg !4187
  br label %31, !dbg !4184

31:                                               ; preds = %27, %24, %20
  %32 = phi i32 [ %22, %20 ], [ %30, %27 ], [ 2, %24 ], !dbg !4188
    #dbg_value(i32 %32, !4138, !DIExpression(), !4179)
  %33 = tail call i32 @Port_QuadThree() #7, !dbg !4189
    #dbg_value(i32 %33, !4141, !DIExpression(), !4179)
    #dbg_value(i32 0, !4139, !DIExpression(), !4179)
  %34 = icmp ne i32 %21, 0
  %35 = icmp ne i32 %33, 0
  %36 = zext nneg i32 %32 to i64, !dbg !4190
  br label %37, !dbg !4191

37:                                               ; preds = %99, %31
  %38 = phi i64 [ 0, %31 ], [ %100, %99 ]
    #dbg_value(i64 %38, !4139, !DIExpression(), !4179)
  %39 = trunc nuw nsw i64 %38 to i32, !dbg !4192
  br i1 %34, label %40, label %42, !dbg !4192

40:                                               ; preds = %37
  %41 = tail call i32 @Port_QuarterFighter(i32 noundef %39) #7, !dbg !4193
  br label %42, !dbg !4194

42:                                               ; preds = %40, %37
  %43 = phi i32 [ %41, %40 ], [ %39, %37 ], !dbg !4195
    #dbg_value(i32 %43, !4142, !DIExpression(), !4196)
  %44 = tail call i32 @Port_Spectated(i32 noundef %43) #7, !dbg !4197
    #dbg_value(i32 %44, !4145, !DIExpression(), !4196)
  %45 = icmp eq i32 %44, %43, !dbg !4198
  br i1 %45, label %46, label %48, !dbg !4199

46:                                               ; preds = %42
  %47 = tail call i32 @Port_CamTarget(i32 noundef %43) #7, !dbg !4200
  br label %52, !dbg !4201

48:                                               ; preds = %42
  %49 = sext i32 %44 to i64, !dbg !4202
  %50 = getelementptr inbounds i32, ptr @gPortTarget, i64 %49, !dbg !4202
  %51 = load i32, ptr %50, align 4, !dbg !4202
  br label %52, !dbg !4201

52:                                               ; preds = %48, %46
  %53 = phi i32 [ %47, %46 ], [ %51, %48 ], !dbg !4203
    #dbg_value(i32 %53, !4146, !DIExpression(), !4196)
  %54 = icmp samesign ugt i64 %38, 1, !dbg !4204
  %55 = select i1 %34, i1 %54, i1 false, !dbg !4204
  %56 = select i1 %55, float 2.280000e+02, float 2.000000e+00, !dbg !4205
    #dbg_value(float %56, !4147, !DIExpression(), !4196)
  %57 = and i32 %39, 1, !dbg !4206
    #dbg_value(i32 %57, !4148, !DIExpression(), !4196)
  %58 = icmp eq i64 %38, 2, !dbg !4207
  %59 = and i1 %35, %58, !dbg !4207
    #dbg_value(i1 %59, !4149, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4196)
    #dbg_value(i32 0, !4140, !DIExpression(), !4179)
  %60 = shl nuw nsw i64 %38, 1
  %61 = icmp ne i32 %57, 0
  %62 = select i1 %61, i1 true, i1 %59
  %63 = select i1 %62, i32 17, i32 18
  %64 = select i1 %62, float 0.000000e+00, float 2.790000e+02
  %65 = icmp eq i32 %57, 0
  %66 = select i1 %65, i32 16, i32 18
  %67 = select i1 %65, float 0.000000e+00, float 2.800000e+02
    #dbg_value(i64 0, !4140, !DIExpression(), !4179)
    #dbg_value(i64 %60, !4150, !DIExpression(), !4208)
    #dbg_value(i32 %44, !4153, !DIExpression(), !4208)
  %68 = tail call i32 @BtlChar_GetCount() #7, !dbg !4209
  %69 = icmp ult i32 %44, %68, !dbg !4211
  br i1 %69, label %70, label %81, !dbg !4212

70:                                               ; preds = %52
  %71 = getelementptr inbounds nuw i32, ptr @sHudPartWho, i64 %60, !dbg !4213
  %72 = load i32, ptr %71, align 8, !dbg !4213
  %73 = add nuw nsw i32 %44, 1, !dbg !4215
  %74 = icmp eq i32 %72, %73, !dbg !4216
  br i1 %74, label %77, label %75, !dbg !4217

75:                                               ; preds = %70
  store i32 %73, ptr %71, align 8, !dbg !4218
  %76 = getelementptr inbounds nuw i32, ptr @sHudPartUsed, i64 %60, !dbg !4220
  store i32 0, ptr %76, align 8, !dbg !4221
  br label %77, !dbg !4222

77:                                               ; preds = %75, %70
    #dbg_value(i32 %66, !4154, !DIExpression(), !4223)
    #dbg_value(float %67, !4158, !DIExpression(), !4223)
    #dbg_value(float %56, !4159, !DIExpression(), !4223)
    #dbg_value(float 5.000000e-01, !4160, !DIExpression(), !4223)
  %78 = tail call i32 @Port_HudSwap() #7, !dbg !4224
    #dbg_value(i32 %78, !4161, !DIExpression(), !4223)
    #dbg_value(i32 %44, !4162, !DIExpression(), !4223)
  %79 = getelementptr inbounds nuw i32, ptr @sHudPartUsed, i64 %60, !dbg !4225
    #dbg_value(ptr %79, !4163, !DIExpression(), !4223)
  %80 = getelementptr inbounds nuw %struct.HudMiniSlot, ptr @sHudPart, i64 %60, !dbg !4226
    #dbg_value(ptr %80, !4165, !DIExpression(), !4223)
  tail call fastcc void @HudExtra_DrawGaugeIn(ptr noundef nonnull %80, ptr noundef nonnull %79, i32 noundef %44, i32 noundef %78, float noundef %56, float noundef %67, i32 noundef %66) #8, !dbg !4227
  br label %81, !dbg !4228

81:                                               ; preds = %77, %52
    #dbg_value(i64 1, !4140, !DIExpression(), !4179)
  %82 = or disjoint i64 %60, 1, !dbg !4229
    #dbg_value(i64 %82, !4150, !DIExpression(), !4208)
    #dbg_value(i32 %53, !4153, !DIExpression(), !4208)
  %83 = tail call i32 @BtlChar_GetCount() #7, !dbg !4209
  %84 = icmp uge i32 %53, %83, !dbg !4230
  %85 = icmp eq i32 %53, %44
  %86 = or i1 %85, %84, !dbg !4231
  br i1 %86, label %99, label %87, !dbg !4231

87:                                               ; preds = %81
  %88 = getelementptr inbounds nuw i32, ptr @sHudPartWho, i64 %82, !dbg !4213
  %89 = load i32, ptr %88, align 4, !dbg !4213
  %90 = add nuw nsw i32 %53, 1, !dbg !4215
  %91 = icmp eq i32 %89, %90, !dbg !4232
  br i1 %91, label %94, label %92, !dbg !4233

92:                                               ; preds = %87
  store i32 %90, ptr %88, align 4, !dbg !4234
  %93 = getelementptr inbounds nuw i32, ptr @sHudPartUsed, i64 %82, !dbg !4220
  store i32 0, ptr %93, align 4, !dbg !4235
  br label %94, !dbg !4222

94:                                               ; preds = %92, %87
    #dbg_value(i32 %63, !4167, !DIExpression(), !4236)
    #dbg_value(float %64, !4170, !DIExpression(), !4236)
    #dbg_value(float %56, !4171, !DIExpression(), !4236)
    #dbg_value(float 5.000000e-01, !4172, !DIExpression(), !4236)
  %95 = tail call i32 @Port_HudSwap() #7, !dbg !4237
  %96 = xor i32 %95, 1, !dbg !4238
    #dbg_value(i32 %96, !4173, !DIExpression(), !4236)
    #dbg_value(i32 %53, !4174, !DIExpression(), !4236)
  %97 = getelementptr inbounds nuw i32, ptr @sHudPartUsed, i64 %82, !dbg !4239
    #dbg_value(ptr %97, !4175, !DIExpression(), !4236)
  %98 = getelementptr inbounds nuw %struct.HudMiniSlot, ptr @sHudPart, i64 %82, !dbg !4240
    #dbg_value(ptr %98, !4176, !DIExpression(), !4236)
  tail call fastcc void @HudExtra_DrawGaugeIn(ptr noundef nonnull %98, ptr noundef nonnull %97, i32 noundef %53, i32 noundef %96, float noundef %56, float noundef %64, i32 noundef %63) #8, !dbg !4241
  br label %99

99:                                               ; preds = %94, %81
    #dbg_value(i64 2, !4140, !DIExpression(), !4179)
  %100 = add nuw nsw i64 %38, 1, !dbg !4242
    #dbg_value(i64 %100, !4139, !DIExpression(), !4179)
  %101 = icmp eq i64 %100, %36, !dbg !4190
  br i1 %101, label %102, label %37, !dbg !4243, !llvm.loop !4244

102:                                              ; preds = %99
  tail call fastcc void @HudExtra_DrawTargetMark() #8, !dbg !4247
  %103 = tail call i32 @Port_HudSwap() #7, !dbg !4248
  %104 = icmp eq i32 %103, 1, !dbg !4249
  %105 = select i1 %104, i32 16, i32 17, !dbg !4249
  tail call void @Port_GsMarker(i32 noundef %105) #7, !dbg !4250
  br label %199, !dbg !4251

106:                                              ; preds = %13, %190
  %107 = phi i64 [ 0, %13 ], [ %191, %190 ]
    #dbg_value(i64 %107, !4093, !DIExpression(), !4105)
  %108 = trunc nuw nsw i64 %107 to i32, !dbg !4252
  %109 = tail call i32 @Port_Team(i32 noundef %108) #7, !dbg !4252
    #dbg_value(i32 %109, !4096, !DIExpression(), !4253)
  %110 = tail call i32 @BulmaGuest(i32 noundef %108) #7, !dbg !4254
  %111 = icmp ne i32 %110, 0, !dbg !4256
  %112 = select i1 %111, i1 true, i1 %15, !dbg !4257
  br i1 %112, label %190, label %113, !dbg !4257

113:                                              ; preds = %106
  %114 = load i32, ptr @sHudMiniWho, align 4, !dbg !4258
  %115 = icmp sgt i32 %114, -1, !dbg !4260
  br i1 %115, label %118, label %116, !dbg !4261

116:                                              ; preds = %113
  %117 = tail call i32 @Port_HudFighter(i32 noundef 0) #7, !dbg !4262
  br label %118, !dbg !4258

118:                                              ; preds = %113, %116
  %119 = phi i32 [ %117, %116 ], [ %114, %113 ], !dbg !4258
  %120 = zext i32 %119 to i64, !dbg !4263
  %121 = icmp eq i64 %107, %120, !dbg !4263
  br i1 %121, label %190, label %122, !dbg !4264

122:                                              ; preds = %118
  %123 = load i32, ptr @sHudMiniWho, align 4, !dbg !4265
  %124 = icmp sgt i32 %123, -1, !dbg !4266
  br i1 %124, label %127, label %125, !dbg !4267

125:                                              ; preds = %122
  %126 = tail call i32 @Port_HudFighter(i32 noundef 1) #7, !dbg !4268
  br label %127, !dbg !4265

127:                                              ; preds = %122, %125
  %128 = phi i32 [ %126, %125 ], [ %123, %122 ], !dbg !4265
  %129 = zext i32 %128 to i64, !dbg !4269
  %130 = icmp eq i64 %107, %129, !dbg !4269
  br i1 %130, label %190, label %131, !dbg !4270

131:                                              ; preds = %127
  %132 = icmp samesign ugt i64 %107, 1, !dbg !4271
  br i1 %132, label %133, label %138, !dbg !4273

133:                                              ; preds = %131
  %134 = trunc i64 %107 to i32, !dbg !4274
  %135 = add i32 %134, -2, !dbg !4274
  %136 = tail call i32 @Port_FightConsumed(i32 noundef %135) #7, !dbg !4274
  %137 = icmp eq i32 %136, 0, !dbg !4277
  br i1 %137, label %138, label %190, !dbg !4278

138:                                              ; preds = %133, %131
  %139 = tail call i32 @BulmaRotating() #7, !dbg !4279
  %140 = icmp eq i32 %139, 0, !dbg !4281
  br i1 %140, label %146, label %141, !dbg !4282

141:                                              ; preds = %138
  %142 = tail call i32 @Port_HudFighter(i32 noundef 0) #7, !dbg !4283
  %143 = tail call i32 @Port_Team(i32 noundef %142) #7, !dbg !4284
  %144 = icmp ne i32 %109, %143, !dbg !4285
  %145 = zext i1 %144 to i32, !dbg !4286
    #dbg_value(i32 %145, !4096, !DIExpression(), !4253)
  br label %146, !dbg !4287

146:                                              ; preds = %141, %138
  %147 = phi i32 [ %145, %141 ], [ %109, %138 ], !dbg !4253
    #dbg_value(i32 %147, !4096, !DIExpression(), !4253)
  %148 = tail call i32 @Port_HudSwap() #7, !dbg !4288
  switch i32 %147, label %151 [
    i32 0, label %164
    i32 1, label %149
  ], !dbg !4289

149:                                              ; preds = %146
  %150 = xor i32 %148, 1, !dbg !4290
  br label %164, !dbg !4291

151:                                              ; preds = %146
  %152 = xor i32 %148, 1, !dbg !4292
  %153 = sext i32 %152 to i64, !dbg !4293
  %154 = getelementptr inbounds i32, ptr %1, i64 %153, !dbg !4293
  %155 = load i32, ptr %154, align 4, !dbg !4293
  %156 = tail call i32 @Port_HudSwap() #7, !dbg !4294
  %157 = sext i32 %156 to i64, !dbg !4295
  %158 = getelementptr inbounds i32, ptr %1, i64 %157, !dbg !4295
  %159 = load i32, ptr %158, align 4, !dbg !4295
  %160 = icmp sle i32 %155, %159, !dbg !4296
  %161 = tail call i32 @Port_HudSwap() #7, !dbg !4288
  %162 = zext i1 %160 to i32, !dbg !4297
  %163 = xor i32 %161, %162, !dbg !4297
  br label %164, !dbg !4297

164:                                              ; preds = %151, %146, %149
  %165 = phi i32 [ %148, %146 ], [ %150, %149 ], [ %163, %151 ], !dbg !4298
    #dbg_value(i32 %165, !4099, !DIExpression(), !4253)
  %166 = tail call i32 @Port_HudTestRows() #7, !dbg !4299
    #dbg_value(i32 %166, !4100, !DIExpression(), !4253)
  %167 = sext i32 %165 to i64, !dbg !4300
  %168 = getelementptr inbounds i32, ptr %1, i64 %167, !dbg !4300
  %169 = icmp sgt i32 %166, 0, !dbg !4301
  br i1 %169, label %170, label %190, !dbg !4302

170:                                              ; preds = %164
  %171 = getelementptr inbounds nuw %struct.HudMiniSlot, ptr @sHudMini, i64 %107
  %172 = getelementptr inbounds nuw i32, ptr @sHudMiniUsed, i64 %107
  %173 = icmp eq i32 %165, 0
  %174 = select i1 %173, i32 16, i32 17
  %175 = load i32, ptr %168, align 4
  %176 = tail call i32 @llvm.smax.i32(i32 %175, i32 8), !dbg !4302
  br label %177, !dbg !4302

177:                                              ; preds = %170, %181
  %178 = phi i32 [ %175, %170 ], [ %182, %181 ]
  %179 = phi i32 [ %166, %170 ], [ %186, %181 ]
    #dbg_value(i32 %179, !4100, !DIExpression(), !4253)
  %180 = icmp eq i32 %178, %176, !dbg !4303
  br i1 %180, label %188, label %181, !dbg !4304

181:                                              ; preds = %177
  %182 = add i32 %178, 1, !dbg !4305
    #dbg_value(i32 %178, !4101, !DIExpression(), !4306)
  tail call void @Port_BulmaMini(i32 noundef %108, i32 noundef %165, i32 noundef %178) #7, !dbg !4307
    #dbg_value(i64 %107, !4309, !DIExpression(), !4314)
    #dbg_value(i32 %165, !4312, !DIExpression(), !4314)
    #dbg_value(i32 %178, !4313, !DIExpression(), !4314)
  %183 = mul nsw i32 %178, 30, !dbg !4316
  %184 = add nsw i32 %183, 74, !dbg !4317
  %185 = sitofp i32 %184 to float, !dbg !4318
    #dbg_value(i64 %107, !4319, !DIExpression(), !4328)
    #dbg_value(i32 %165, !4324, !DIExpression(), !4328)
    #dbg_value(float 5.000000e-01, !4325, !DIExpression(), !4328)
    #dbg_value(float %185, !4326, !DIExpression(), !4328)
    #dbg_value(float 2.000000e+00, !4327, !DIExpression(), !4328)
  tail call fastcc void @HudExtra_DrawGaugeIn(ptr noundef nonnull %171, ptr noundef nonnull %172, i32 noundef range(i32 -2147483648, 16) %108, i32 noundef %165, float noundef %185, float noundef 2.000000e+00, i32 noundef %174) #8, !dbg !4330
  %186 = add nsw i32 %179, -1, !dbg !4331
    #dbg_value(i32 %186, !4100, !DIExpression(), !4253)
  %187 = icmp sgt i32 %179, 1, !dbg !4332
  br i1 %187, label %177, label %188, !dbg !4333, !llvm.loop !4334

188:                                              ; preds = %177, %181
  %189 = phi i32 [ %182, %181 ], [ %176, %177 ]
  store i32 %189, ptr %168, align 4, !dbg !4337
  br label %190, !dbg !4338

190:                                              ; preds = %188, %164, %133, %118, %127, %106
  %191 = add nuw nsw i64 %107, 1, !dbg !4338
    #dbg_value(i64 %191, !4093, !DIExpression(), !4105)
  %192 = icmp eq i64 %191, %16, !dbg !4130
  br i1 %192, label %193, label %106, !dbg !4339, !llvm.loop !4340

193:                                              ; preds = %190
  %194 = icmp sgt i32 %8, 2, !dbg !4342
  br i1 %194, label %195, label %199, !dbg !4344

195:                                              ; preds = %193
  tail call fastcc void @HudExtra_DrawTargetMark() #8, !dbg !4345
  %196 = tail call i32 @Port_HudSwap() #7, !dbg !4347
  %197 = icmp eq i32 %196, 1, !dbg !4348
  %198 = select i1 %197, i32 16, i32 17, !dbg !4348
  tail call void @Port_GsMarker(i32 noundef %198) #7, !dbg !4349
  br label %199, !dbg !4350

199:                                              ; preds = %11, %0, %3, %193, %195, %4, %102
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #9, !dbg !4351
  ret void, !dbg !4352
}

; Function Attrs: noimplicitfloat
declare !dbg !4353 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudExtra_DrawTargetMark() unnamed_addr #0 !dbg !4358 {
  %1 = alloca %struct.HudXPoint, align 16, !DIAssignID !4390
    #dbg_assign(i1 poison, !4360, !DIExpression(), !4390, ptr %1, !DIExpression(), !4391)
  %2 = alloca %struct.HudXPoint, align 16, !DIAssignID !4392
    #dbg_assign(i1 poison, !4368, !DIExpression(), !4392, ptr %2, !DIExpression(), !4391)
  %3 = alloca i32, align 4, !DIAssignID !4393
    #dbg_assign(i1 poison, !4370, !DIExpression(), !4393, ptr %3, !DIExpression(), !4391)
  %4 = alloca i32, align 4, !DIAssignID !4394
    #dbg_assign(i1 poison, !4371, !DIExpression(), !4394, ptr %4, !DIExpression(), !4391)
  %5 = alloca i32, align 4, !DIAssignID !4395
    #dbg_assign(i1 poison, !4372, !DIExpression(), !4395, ptr %5, !DIExpression(), !4391)
  %6 = alloca i32, align 4, !DIAssignID !4396
    #dbg_assign(i1 poison, !4373, !DIExpression(), !4396, ptr %6, !DIExpression(), !4391)
  %7 = alloca i32, align 4, !DIAssignID !4397
    #dbg_assign(i1 poison, !4374, !DIExpression(), !4397, ptr %7, !DIExpression(), !4391)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #9, !dbg !4398
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !4398
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !4399
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !4399
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !4399
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !4399
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !4399
  %8 = tail call i32 @Port_QuadMode() #7, !dbg !4400
    #dbg_value(i32 %8, !4378, !DIExpression(), !4391)
    #dbg_value(i32 0, !4369, !DIExpression(), !4391)
  %9 = icmp eq i32 %8, 0
  br label %10, !dbg !4401

10:                                               ; preds = %119, %0
  %11 = phi i32 [ 0, %0 ], [ %120, %119 ], !dbg !4402
    #dbg_value(i32 %11, !4369, !DIExpression(), !4391)
  br i1 %9, label %25, label %12, !dbg !4403

12:                                               ; preds = %10
  %13 = call i32 @Port_FusionViews(i32 noundef -1) #7, !dbg !4404
    #dbg_value(i32 %13, !4037, !DIExpression(), !4406)
  %14 = icmp slt i32 %13, 1, !dbg !4407
  br i1 %14, label %15, label %22

15:                                               ; preds = %12
  %16 = call i32 @Port_QuadMode() #7, !dbg !4408
  %17 = icmp eq i32 %16, 0, !dbg !4409
  br i1 %17, label %22, label %18, !dbg !4410

18:                                               ; preds = %15
  %19 = call i32 @Port_QuadThree() #7, !dbg !4411
  %20 = icmp eq i32 %19, 0, !dbg !4411
  %21 = select i1 %20, i32 4, i32 3, !dbg !4411
  br label %22, !dbg !4408

22:                                               ; preds = %18, %15, %12
  %23 = phi i32 [ 2, %15 ], [ %13, %12 ], [ %21, %18 ], !dbg !4412
  %24 = icmp samesign ult i32 %11, %23, !dbg !4413
  br i1 %24, label %27, label %121, !dbg !4414

25:                                               ; preds = %10
  %26 = icmp samesign ult i32 %11, 2, !dbg !4415
  br i1 %26, label %37, label %121, !dbg !4416

27:                                               ; preds = %22
    #dbg_value(ptr %3, !4379, !DIExpression(), !4417)
    #dbg_value(ptr %2, !4386, !DIExpression(), !4417)
    #dbg_value(ptr %1, !4388, !DIExpression(), !4417)
  %28 = call i32 @Port_QuarterFighter(i32 noundef %11) #7, !dbg !4418
    #dbg_value(i32 %28, !4389, !DIExpression(), !4417)
  %29 = call i32 @Port_TargetMark(i32 noundef %28, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !4419
  %30 = icmp eq i32 %29, 0, !dbg !4420
  br i1 %30, label %119, label %31, !dbg !4421

31:                                               ; preds = %27
  %32 = call i32 @Port_QuarterProject(i32 noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %5) #7, !dbg !4422
  %33 = icmp eq i32 %32, 0, !dbg !4423
  br i1 %33, label %119, label %34, !dbg !4424

34:                                               ; preds = %31
  %35 = call i32 @Port_QuarterProject(i32 noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %6, ptr noundef nonnull %7) #7, !dbg !4425
  %36 = icmp eq i32 %35, 0, !dbg !4426
  br i1 %36, label %119, label %46, !dbg !4427

37:                                               ; preds = %25
  %38 = call i32 @Port_TargetMark(i32 noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !4428
  %39 = icmp eq i32 %38, 0, !dbg !4430
  br i1 %39, label %119, label %40, !dbg !4431

40:                                               ; preds = %37
  %41 = call i32 @Port_ProjectPoint(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %5) #7, !dbg !4432
  %42 = icmp eq i32 %41, 0, !dbg !4433
  br i1 %42, label %119, label %43, !dbg !4434

43:                                               ; preds = %40
  %44 = call i32 @Port_ProjectPoint(ptr noundef nonnull %2, ptr noundef nonnull %6, ptr noundef nonnull %7) #7, !dbg !4435
  %45 = icmp eq i32 %44, 0, !dbg !4436
  br i1 %45, label %119, label %46, !dbg !4437

46:                                               ; preds = %43, %34
  %47 = load i32, ptr %7, align 4, !dbg !4438
  %48 = load i32, ptr %5, align 4, !dbg !4439
  %49 = sub nsw i32 %47, %48, !dbg !4440
  %50 = call i32 @llvm.abs.i32(i32 %49, i1 true), !dbg !4440
    #dbg_value(i32 %50, !4375, !DIExpression(), !4391)
  %51 = lshr i32 %50, 3, !dbg !4441
    #dbg_value(i32 %51, !4376, !DIExpression(), !4391)
  %52 = icmp samesign ult i32 %50, 512, !dbg !4442
  %53 = call i32 @llvm.umin.i32(i32 %51, i32 144), !dbg !4443
  %54 = select i1 %52, i32 64, i32 %53, !dbg !4443
    #dbg_value(i32 %54, !4376, !DIExpression(), !4391)
  %55 = udiv i32 %50, 6, !dbg !4444
  %56 = add nuw nsw i32 %55, %54, !dbg !4445
  %57 = sub i32 %48, %56, !dbg !4445
    #dbg_value(i32 %57, !4377, !DIExpression(), !4391)
  call void @Port_GsMarker(i32 noundef 19) #7, !dbg !4446
  %58 = load i32, ptr %4, align 4, !dbg !4447
  %59 = add i32 %58, 65512, !dbg !4448
  %60 = sub i32 %59, %54, !dbg !4449
  %61 = add i32 %58, 24, !dbg !4450
  %62 = add i32 %61, %54, !dbg !4451
    #dbg_value(i32 poison, !4452, !DIExpression(DW_OP_plus_uconst, 65512, DW_OP_stack_value), !4466)
    #dbg_value(!DIArgList(i32 %57, i32 %54), !4457, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shl, DW_OP_minus, DW_OP_plus_uconst, 65520, DW_OP_stack_value), !4466)
    #dbg_value(i32 %62, !4458, !DIExpression(), !4466)
    #dbg_value(!DIArgList(i32 %57, i32 %54), !4459, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shl, DW_OP_minus, DW_OP_plus_uconst, 65520, DW_OP_stack_value), !4466)
    #dbg_value(i32 %58, !4460, !DIExpression(), !4466)
    #dbg_value(i32 %57, !4461, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !4466)
    #dbg_value(i32 -2147483648, !4462, !DIExpression(), !4466)
  %63 = call ptr @Dma_BeginDirect() #7, !dbg !4468
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !4469
    #dbg_value(ptr addrspace(271) %64, !4463, !DIExpression(), !4466)
    #dbg_value(ptr addrspace(271) %64, !4465, !DIExpression(), !4466)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 16, !dbg !4470
    #dbg_value(ptr addrspace(271) %65, !4463, !DIExpression(), !4466)
  store i64 2147483648, ptr addrspace(271) %65, align 8, !dbg !4471
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 24, !dbg !4472
  store i64 67, ptr addrspace(271) %66, align 8, !dbg !4473
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 32, !dbg !4474
    #dbg_value(ptr addrspace(271) %67, !4463, !DIExpression(), !4466)
  store i64 0, ptr addrspace(271) %67, align 8, !dbg !4475
  %68 = and i32 %60, 65535, !dbg !4476
  %69 = shl nuw nsw i32 %54, 17, !dbg !4477
  %70 = shl i32 %57, 16, !dbg !4477
  %71 = sub i32 %70, %69, !dbg !4477
  %72 = add i32 %71, -1048576, !dbg !4477
  %73 = or disjoint i32 %72, %68, !dbg !4478
  %74 = zext i32 %73 to i64, !dbg !4478
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 40, !dbg !4479
  store i64 %74, ptr addrspace(271) %75, align 8, !dbg !4480
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 48, !dbg !4481
    #dbg_value(ptr addrspace(271) %76, !4463, !DIExpression(), !4466)
  store i64 0, ptr addrspace(271) %76, align 8, !dbg !4482
  %77 = and i32 %62, 65535, !dbg !4483
  %78 = or disjoint i32 %72, %77, !dbg !4484
  %79 = zext i32 %78 to i64, !dbg !4484
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 56, !dbg !4485
  store i64 %79, ptr addrspace(271) %80, align 8, !dbg !4486
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 64, !dbg !4487
    #dbg_value(ptr addrspace(271) %81, !4463, !DIExpression(), !4466)
  store i64 0, ptr addrspace(271) %81, align 8, !dbg !4488
  %82 = and i32 %58, 65535, !dbg !4489
  %83 = shl i32 %57, 16, !dbg !4490
  %84 = add i32 %83, 1572864, !dbg !4490
  %85 = or disjoint i32 %84, %82, !dbg !4491
  %86 = zext i32 %85 to i64, !dbg !4491
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 72, !dbg !4492
  store i64 %86, ptr addrspace(271) %87, align 8, !dbg !4493
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 80, !dbg !4494
    #dbg_value(ptr addrspace(271) %88, !4463, !DIExpression(), !4466)
  store i64 -8935141660703031295, ptr addrspace(271) %64, align 8, !dbg !4495
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 8, !dbg !4496
  store i64 1397969665, ptr addrspace(271) %89, align 8, !dbg !4497
  %90 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !4498
  call void @Dma_EndDirect(ptr noundef %90) #7, !dbg !4499
  %91 = load i32, ptr %4, align 4, !dbg !4500
  %92 = sub nsw i32 %91, %54, !dbg !4501
  %93 = add nsw i32 %91, %54, !dbg !4502
  %94 = load i32, ptr %3, align 4, !dbg !4503
  %95 = icmp eq i32 %94, 0, !dbg !4503
  %96 = select i1 %95, i64 2150686975, i64 2149592319, !dbg !4503
    #dbg_value(i32 %92, !4452, !DIExpression(), !4504)
    #dbg_value(!DIArgList(i32 %57, i32 %54), !4457, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shl, DW_OP_minus, DW_OP_stack_value), !4504)
    #dbg_value(i32 %93, !4458, !DIExpression(), !4504)
    #dbg_value(!DIArgList(i32 %57, i32 %54), !4459, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shl, DW_OP_minus, DW_OP_stack_value), !4504)
    #dbg_value(i32 %91, !4460, !DIExpression(), !4504)
    #dbg_value(i32 %57, !4461, !DIExpression(), !4504)
    #dbg_value(i32 poison, !4462, !DIExpression(), !4504)
  %97 = call ptr @Dma_BeginDirect() #7, !dbg !4506
  %98 = addrspacecast ptr %97 to ptr addrspace(271), !dbg !4507
    #dbg_value(ptr addrspace(271) %98, !4463, !DIExpression(), !4504)
    #dbg_value(ptr addrspace(271) %98, !4465, !DIExpression(), !4504)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !4508
    #dbg_value(ptr addrspace(271) %99, !4463, !DIExpression(), !4504)
  store i64 %96, ptr addrspace(271) %99, align 8, !dbg !4509
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 24, !dbg !4510
  store i64 67, ptr addrspace(271) %100, align 8, !dbg !4511
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 32, !dbg !4512
    #dbg_value(ptr addrspace(271) %101, !4463, !DIExpression(), !4504)
  store i64 0, ptr addrspace(271) %101, align 8, !dbg !4513
  %102 = and i32 %92, 65535, !dbg !4514
  %103 = or disjoint i32 %102, %71, !dbg !4515
  %104 = zext i32 %103 to i64, !dbg !4515
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 40, !dbg !4516
  store i64 %104, ptr addrspace(271) %105, align 8, !dbg !4517
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 48, !dbg !4518
    #dbg_value(ptr addrspace(271) %106, !4463, !DIExpression(), !4504)
  store i64 0, ptr addrspace(271) %106, align 8, !dbg !4519
  %107 = and i32 %93, 65535, !dbg !4520
  %108 = or disjoint i32 %107, %71, !dbg !4521
  %109 = zext i32 %108 to i64, !dbg !4521
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 56, !dbg !4522
  store i64 %109, ptr addrspace(271) %110, align 8, !dbg !4523
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 64, !dbg !4524
    #dbg_value(ptr addrspace(271) %111, !4463, !DIExpression(), !4504)
  store i64 0, ptr addrspace(271) %111, align 8, !dbg !4525
  %112 = and i32 %91, 65535, !dbg !4526
  %113 = or disjoint i32 %112, %83, !dbg !4527
  %114 = zext i32 %113 to i64, !dbg !4527
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 72, !dbg !4528
  store i64 %114, ptr addrspace(271) %115, align 8, !dbg !4529
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 80, !dbg !4530
    #dbg_value(ptr addrspace(271) %116, !4463, !DIExpression(), !4504)
  store i64 -8935141660703031295, ptr addrspace(271) %98, align 8, !dbg !4531
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 8, !dbg !4532
  store i64 1397969665, ptr addrspace(271) %117, align 8, !dbg !4533
  %118 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !4534
  call void @Dma_EndDirect(ptr noundef %118) #7, !dbg !4535
  br label %119, !dbg !4536

119:                                              ; preds = %37, %40, %43, %27, %31, %34, %46
  %120 = add nuw nsw i32 %11, 1, !dbg !4537
    #dbg_value(i32 %120, !4369, !DIExpression(), !4391)
  br label %10, !dbg !4538, !llvm.loop !4539

121:                                              ; preds = %25, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !4542
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #9, !dbg !4542
  ret void, !dbg !4543
}

; Function Attrs: noimplicitfloat
declare !dbg !4544 dso_local ptr @BtlChar_FindBySide(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4547 dso_local i32 @Port_Team(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4548 dso_local i32 @BulmaGuest(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4549 dso_local i32 @Port_FightConsumed(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4550 dso_local i32 @BulmaRotating() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4551 dso_local i32 @Port_HudTestRows() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4552 dso_local void @Port_BulmaMini(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_ResetExtras() local_unnamed_addr #0 !dbg !4555 {
  %1 = tail call ptr @memset(ptr noundef nonnull @sHudExtraShown, i32 noundef 0, i32 noundef 64) #7, !dbg !4556
  %2 = tail call ptr @memset(ptr noundef nonnull @sHudExtraDrain, i32 noundef 0, i32 noundef 64) #7, !dbg !4557
  %3 = tail call ptr @memset(ptr noundef nonnull @sHudMiniUsed, i32 noundef 0, i32 noundef 64) #7, !dbg !4558
  %4 = tail call ptr @memset(ptr noundef nonnull @sHudPartUsed, i32 noundef 0, i32 noundef 32) #7, !dbg !4559
  %5 = tail call ptr @memset(ptr noundef nonnull @sHudPartWho, i32 noundef 0, i32 noundef 32) #7, !dbg !4560
  ret void, !dbg !4561
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !4562 dso_local i32 @Port_AspectMilli() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4563 dso_local i32 @Port_HudLayout() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4564 dso_local i32 @Port_CamTarget(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudExtra_DrawGaugeIn(ptr noundef %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, i32 noundef range(i32 16, 19) %6) unnamed_addr #0 !dbg !4565 {
  %8 = alloca %struct.Ramp, align 4, !DIAssignID !4606
    #dbg_assign(i1 poison, !4579, !DIExpression(), !4606, ptr %8, !DIExpression(), !4607)
  %9 = alloca [4 x [4 x float]], align 16, !DIAssignID !4608
    #dbg_assign(i1 poison, !4580, !DIExpression(), !4608, ptr %9, !DIExpression(), !4607)
  %10 = alloca [76 x %struct.HudBSprite], align 16, !DIAssignID !4609
    #dbg_assign(i1 poison, !4585, !DIExpression(), !4609, ptr %10, !DIExpression(), !4607)
  %11 = alloca [12 x %struct.HudBGroup], align 16, !DIAssignID !4610
    #dbg_assign(i1 poison, !4589, !DIExpression(), !4610, ptr %11, !DIExpression(), !4607)
    #dbg_value(ptr %0, !4569, !DIExpression(), !4607)
    #dbg_value(ptr %1, !4570, !DIExpression(), !4607)
    #dbg_value(i32 %2, !4571, !DIExpression(), !4607)
    #dbg_value(i32 %3, !4572, !DIExpression(), !4607)
    #dbg_value(float 5.000000e-01, !4573, !DIExpression(), !4607)
    #dbg_value(float %4, !4574, !DIExpression(), !4607)
    #dbg_value(float %5, !4575, !DIExpression(), !4607)
    #dbg_value(i32 %6, !4576, !DIExpression(), !4607)
  %12 = tail call i32 @Port_HudSwap() #7, !dbg !4611
  %13 = icmp ne i32 %12, %3, !dbg !4612
  %14 = zext i1 %13 to i32, !dbg !4613
    #dbg_value(i32 %14, !4577, !DIExpression(), !4607)
  %15 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4614
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !4615
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !4616
    #dbg_value(i32 %17, !4578, !DIExpression(), !4607)
  call void @llvm.lifetime.start.p0(ptr nonnull %8), !dbg !4617
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 560, !dbg !4618
  %p32fix.4 = addrspacecast ptr addrspace(271) %18 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %8, ptr noundef nonnull align 4 dereferenceable(24) %p32fix.4, i64 24, i1 false), !dbg !4619, !DIAssignID !4620
    #dbg_assign(i1 poison, !4579, !DIExpression(), !4620, ptr %8, !DIExpression(), !4607)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !4621
  %19 = tail call i32 @BtlSide_GetHp(i32 noundef %2) #7, !dbg !4622
    #dbg_value(i32 %19, !4584, !DIExpression(), !4607)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !4623
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #9, !dbg !4624
  %20 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4625
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !4626
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !4626
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4625
  %24 = call ptr @memcpy(ptr noundef nonnull %10, ptr noundef %23, i32 noundef 2128) #7, !dbg !4627
  %25 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4628
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !4629
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !4629
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !4628
  %29 = call ptr @memcpy(ptr noundef nonnull %11, ptr noundef %28, i32 noundef 672) #7, !dbg !4630
  %30 = load i32, ptr %1, align 4, !dbg !4631
  %31 = icmp eq i32 %30, 0, !dbg !4633
  br i1 %31, label %32, label %176, !dbg !4634

32:                                               ; preds = %7
  store i32 1, ptr %1, align 4, !dbg !4635
    #dbg_value(ptr %0, !4637, !DIExpression(), !4689)
    #dbg_value(i32 %14, !4642, !DIExpression(), !4689)
    #dbg_value(ptr poison, !4643, !DIExpression(), !4689)
  %33 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4691
    #dbg_value(ptr addrspace(271) %33, !4644, !DIExpression(), !4689)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !4692
  %35 = getelementptr inbounds nuw [3 x %struct.HudBShake], ptr addrspace(271) %34, i32 %14, !dbg !4693
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4693
    #dbg_value(ptr %0, !4694, !DIExpression(), !4699)
    #dbg_value(ptr %36, !4697, !DIExpression(), !4699)
    #dbg_value(i32 12, !4698, !DIExpression(), !4699)
  %37 = call ptr @memcpy(ptr noundef %0, ptr noundef %36, i32 noundef 12) #7, !dbg !4701
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4702
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !4703
  %40 = getelementptr inbounds nuw i32, ptr addrspace(271) %39, i32 %14, !dbg !4704
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4705
    #dbg_value(ptr %38, !4694, !DIExpression(), !4706)
    #dbg_value(ptr %41, !4697, !DIExpression(), !4706)
    #dbg_value(i32 4, !4698, !DIExpression(), !4706)
  %42 = call ptr @memcpy(ptr noundef nonnull %38, ptr noundef %41, i32 noundef 4) #7, !dbg !4708
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4709
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !4710
  %45 = getelementptr inbounds nuw i32, ptr addrspace(271) %44, i32 %14, !dbg !4711
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !4712
    #dbg_value(ptr %43, !4694, !DIExpression(), !4713)
    #dbg_value(ptr %46, !4697, !DIExpression(), !4713)
    #dbg_value(i32 4, !4698, !DIExpression(), !4713)
  %47 = call ptr @memcpy(ptr noundef nonnull %43, ptr noundef %46, i32 noundef 4) #7, !dbg !4715
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4716
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !4717
  %50 = getelementptr inbounds nuw i32, ptr addrspace(271) %49, i32 %14, !dbg !4718
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !4719
    #dbg_value(ptr %48, !4694, !DIExpression(), !4720)
    #dbg_value(ptr %51, !4697, !DIExpression(), !4720)
    #dbg_value(i32 4, !4698, !DIExpression(), !4720)
  %52 = call ptr @memcpy(ptr noundef nonnull %48, ptr noundef %51, i32 noundef 4) #7, !dbg !4722
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4723
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !4724
  %55 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %54, i32 %14, !dbg !4725
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !4726
    #dbg_value(ptr %53, !4694, !DIExpression(), !4727)
    #dbg_value(ptr %56, !4697, !DIExpression(), !4727)
    #dbg_value(i32 24, !4698, !DIExpression(), !4727)
  %57 = call ptr @memcpy(ptr noundef nonnull %53, ptr noundef %56, i32 noundef 24) #7, !dbg !4729
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !4730
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !4731
  %60 = getelementptr inbounds nuw i32, ptr addrspace(271) %59, i32 %14, !dbg !4732
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !4733
    #dbg_value(ptr %58, !4694, !DIExpression(), !4734)
    #dbg_value(ptr %61, !4697, !DIExpression(), !4734)
    #dbg_value(i32 4, !4698, !DIExpression(), !4734)
  %62 = call ptr @memcpy(ptr noundef nonnull %58, ptr noundef %61, i32 noundef 4) #7, !dbg !4736
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !4737
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 120, !dbg !4738
  %65 = getelementptr inbounds nuw i32, ptr addrspace(271) %64, i32 %14, !dbg !4739
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !4740
    #dbg_value(ptr %63, !4694, !DIExpression(), !4741)
    #dbg_value(ptr %66, !4697, !DIExpression(), !4741)
    #dbg_value(i32 4, !4698, !DIExpression(), !4741)
  %67 = call ptr @memcpy(ptr noundef nonnull %63, ptr noundef %66, i32 noundef 4) #7, !dbg !4743
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4744
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !4745
  %70 = getelementptr inbounds nuw i32, ptr addrspace(271) %69, i32 %14, !dbg !4746
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !4747
    #dbg_value(ptr %68, !4694, !DIExpression(), !4748)
    #dbg_value(ptr %71, !4697, !DIExpression(), !4748)
    #dbg_value(i32 4, !4698, !DIExpression(), !4748)
  %72 = call ptr @memcpy(ptr noundef nonnull %68, ptr noundef %71, i32 noundef 4) #7, !dbg !4750
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !4751
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 136, !dbg !4752
  %75 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %74, i32 %14, !dbg !4753
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !4754
    #dbg_value(ptr %73, !4694, !DIExpression(), !4755)
    #dbg_value(ptr %76, !4697, !DIExpression(), !4755)
    #dbg_value(i32 24, !4698, !DIExpression(), !4755)
  %77 = call ptr @memcpy(ptr noundef nonnull %73, ptr noundef %76, i32 noundef 24) #7, !dbg !4757
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !4758
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 184, !dbg !4759
  %80 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %79, i32 %14, !dbg !4760
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !4761
    #dbg_value(ptr %78, !4694, !DIExpression(), !4762)
    #dbg_value(ptr %81, !4697, !DIExpression(), !4762)
    #dbg_value(i32 24, !4698, !DIExpression(), !4762)
  %82 = call ptr @memcpy(ptr noundef nonnull %78, ptr noundef %81, i32 noundef 24) #7, !dbg !4764
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !4765
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 232, !dbg !4766
  %85 = getelementptr inbounds nuw i32, ptr addrspace(271) %84, i32 %14, !dbg !4767
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !4768
    #dbg_value(ptr %83, !4694, !DIExpression(), !4769)
    #dbg_value(ptr %86, !4697, !DIExpression(), !4769)
    #dbg_value(i32 4, !4698, !DIExpression(), !4769)
  %87 = call ptr @memcpy(ptr noundef nonnull %83, ptr noundef %86, i32 noundef 4) #7, !dbg !4771
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !4772
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 240, !dbg !4773
  %90 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %89, i32 %14, !dbg !4774
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !4775
    #dbg_value(ptr %88, !4694, !DIExpression(), !4776)
    #dbg_value(ptr %91, !4697, !DIExpression(), !4776)
    #dbg_value(i32 24, !4698, !DIExpression(), !4776)
  %92 = call ptr @memcpy(ptr noundef nonnull %88, ptr noundef %91, i32 noundef 24) #7, !dbg !4778
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !4779
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 288, !dbg !4780
  %95 = getelementptr inbounds nuw i32, ptr addrspace(271) %94, i32 %14, !dbg !4781
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !4782
    #dbg_value(ptr %93, !4694, !DIExpression(), !4783)
    #dbg_value(ptr %96, !4697, !DIExpression(), !4783)
    #dbg_value(i32 4, !4698, !DIExpression(), !4783)
  %97 = call ptr @memcpy(ptr noundef nonnull %93, ptr noundef %96, i32 noundef 4) #7, !dbg !4785
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !4786
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 296, !dbg !4787
  %100 = getelementptr inbounds nuw i32, ptr addrspace(271) %99, i32 %14, !dbg !4788
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !4789
    #dbg_value(ptr %98, !4694, !DIExpression(), !4790)
    #dbg_value(ptr %101, !4697, !DIExpression(), !4790)
    #dbg_value(i32 4, !4698, !DIExpression(), !4790)
  %102 = call ptr @memcpy(ptr noundef nonnull %98, ptr noundef %101, i32 noundef 4) #7, !dbg !4792
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !4793
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !4794
  %105 = getelementptr inbounds nuw i32, ptr addrspace(271) %104, i32 %14, !dbg !4795
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !4796
    #dbg_value(ptr %103, !4694, !DIExpression(), !4797)
    #dbg_value(ptr %106, !4697, !DIExpression(), !4797)
    #dbg_value(i32 4, !4698, !DIExpression(), !4797)
  %107 = call ptr @memcpy(ptr noundef nonnull %103, ptr noundef %106, i32 noundef 4) #7, !dbg !4799
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !4800
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 312, !dbg !4801
  %110 = getelementptr inbounds nuw i32, ptr addrspace(271) %109, i32 %14, !dbg !4802
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !4803
    #dbg_value(ptr %108, !4694, !DIExpression(), !4804)
    #dbg_value(ptr %111, !4697, !DIExpression(), !4804)
    #dbg_value(i32 4, !4698, !DIExpression(), !4804)
  %112 = call ptr @memcpy(ptr noundef nonnull %108, ptr noundef %111, i32 noundef 4) #7, !dbg !4806
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !4807
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 320, !dbg !4808
  %115 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %114, i32 %14, !dbg !4809
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !4809
    #dbg_value(ptr %113, !4694, !DIExpression(), !4810)
    #dbg_value(ptr %116, !4697, !DIExpression(), !4810)
    #dbg_value(i32 16, !4698, !DIExpression(), !4810)
  %117 = call ptr @memcpy(ptr noundef nonnull %113, ptr noundef %116, i32 noundef 16) #7, !dbg !4812
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !4813
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 352, !dbg !4814
  %120 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %119, i32 %14, !dbg !4815
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !4815
    #dbg_value(ptr %118, !4694, !DIExpression(), !4816)
    #dbg_value(ptr %121, !4697, !DIExpression(), !4816)
    #dbg_value(i32 16, !4698, !DIExpression(), !4816)
  %122 = call ptr @memcpy(ptr noundef nonnull %118, ptr noundef %121, i32 noundef 16) #7, !dbg !4818
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !4819
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 384, !dbg !4820
  %125 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %124, i32 %14, !dbg !4821
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !4822
    #dbg_value(ptr %123, !4694, !DIExpression(), !4823)
    #dbg_value(ptr %126, !4697, !DIExpression(), !4823)
    #dbg_value(i32 24, !4698, !DIExpression(), !4823)
  %127 = call ptr @memcpy(ptr noundef nonnull %123, ptr noundef %126, i32 noundef 24) #7, !dbg !4825
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !4826
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 432, !dbg !4827
  %130 = getelementptr inbounds nuw i32, ptr addrspace(271) %129, i32 %14, !dbg !4828
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !4829
    #dbg_value(ptr %128, !4694, !DIExpression(), !4830)
    #dbg_value(ptr %131, !4697, !DIExpression(), !4830)
    #dbg_value(i32 4, !4698, !DIExpression(), !4830)
  %132 = call ptr @memcpy(ptr noundef nonnull %128, ptr noundef %131, i32 noundef 4) #7, !dbg !4832
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !4833
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 440, !dbg !4834
  %135 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %134, i32 %14, !dbg !4835
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !4836
    #dbg_value(ptr %133, !4694, !DIExpression(), !4837)
    #dbg_value(ptr %136, !4697, !DIExpression(), !4837)
    #dbg_value(i32 24, !4698, !DIExpression(), !4837)
  %137 = call ptr @memcpy(ptr noundef nonnull %133, ptr noundef %136, i32 noundef 24) #7, !dbg !4839
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !4840
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 488, !dbg !4841
  %140 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %139, i32 %14, !dbg !4842
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !4843
    #dbg_value(ptr %138, !4694, !DIExpression(), !4844)
    #dbg_value(ptr %141, !4697, !DIExpression(), !4844)
    #dbg_value(i32 4, !4698, !DIExpression(), !4844)
  %142 = call ptr @memcpy(ptr noundef nonnull %138, ptr noundef %141, i32 noundef 4) #7, !dbg !4846
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !4847
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 496, !dbg !4848
  %145 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %144, i32 %14, !dbg !4849
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !4850
    #dbg_value(ptr %143, !4694, !DIExpression(), !4851)
    #dbg_value(ptr %146, !4697, !DIExpression(), !4851)
    #dbg_value(i32 4, !4698, !DIExpression(), !4851)
  %147 = call ptr @memcpy(ptr noundef nonnull %143, ptr noundef %146, i32 noundef 4) #7, !dbg !4853
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !4854
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 504, !dbg !4855
  %150 = getelementptr inbounds nuw i32, ptr addrspace(271) %149, i32 %14, !dbg !4856
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !4857
    #dbg_value(ptr %148, !4694, !DIExpression(), !4858)
    #dbg_value(ptr %151, !4697, !DIExpression(), !4858)
    #dbg_value(i32 4, !4698, !DIExpression(), !4858)
  %152 = call ptr @memcpy(ptr noundef nonnull %148, ptr noundef %151, i32 noundef 4) #7, !dbg !4860
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !4861
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 512, !dbg !4862
  %155 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %154, i32 %14, !dbg !4863
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !4864
    #dbg_value(ptr %153, !4694, !DIExpression(), !4865)
    #dbg_value(ptr %156, !4697, !DIExpression(), !4865)
    #dbg_value(i32 24, !4698, !DIExpression(), !4865)
  %157 = call ptr @memcpy(ptr noundef nonnull %153, ptr noundef %156, i32 noundef 24) #7, !dbg !4867
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !4868
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 584, !dbg !4869
  %160 = getelementptr inbounds nuw i32, ptr addrspace(271) %159, i32 %14, !dbg !4870
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !4871
    #dbg_value(ptr %158, !4694, !DIExpression(), !4872)
    #dbg_value(ptr %161, !4697, !DIExpression(), !4872)
    #dbg_value(i32 4, !4698, !DIExpression(), !4872)
  %162 = call ptr @memcpy(ptr noundef nonnull %158, ptr noundef %161, i32 noundef 4) #7, !dbg !4874
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !4875
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 592, !dbg !4876
  %165 = getelementptr inbounds nuw i32, ptr addrspace(271) %164, i32 %14, !dbg !4877
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !4878
    #dbg_value(ptr %163, !4694, !DIExpression(), !4879)
    #dbg_value(ptr %166, !4697, !DIExpression(), !4879)
    #dbg_value(i32 4, !4698, !DIExpression(), !4879)
  %167 = call ptr @memcpy(ptr noundef nonnull %163, ptr noundef %166, i32 noundef 4) #7, !dbg !4881
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !4882
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 600, !dbg !4883
  %170 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %169, i32 %14, !dbg !4884
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !4885
    #dbg_value(ptr %168, !4694, !DIExpression(), !4886)
    #dbg_value(ptr %171, !4697, !DIExpression(), !4886)
    #dbg_value(i32 24, !4698, !DIExpression(), !4886)
  %172 = call ptr @memcpy(ptr noundef nonnull %168, ptr noundef %171, i32 noundef 24) #7, !dbg !4888
  %173 = call i32 @llvm.smax.i32(i32 %19, i32 0), !dbg !4889
  store i32 %173, ptr %38, align 4, !dbg !4890
  store i32 %173, ptr %43, align 4, !dbg !4891
  %174 = call i32 @BtlSide_GetKi(i32 noundef %2) #7, !dbg !4892
  store i32 %174, ptr %68, align 4, !dbg !4893
  store i32 0, ptr %148, align 4, !dbg !4894
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !4895
  store float 0.000000e+00, ptr %175, align 4, !dbg !4896
  br label %176, !dbg !4897

176:                                              ; preds = %32, %7
  call fastcc void @HudMini_Each(ptr noundef %0, i32 noundef %14, ptr noundef nonnull @HudMini_Swap) #8, !dbg !4898
  store i32 %2, ptr @sHudMiniWho, align 4, !dbg !4899
    #dbg_value(i32 %14, !2413, !DIExpression(), !4900)
    #dbg_value(i32 %19, !2414, !DIExpression(), !4900)
  %177 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4902
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 48, !dbg !4903
  %179 = getelementptr inbounds nuw i32, ptr addrspace(271) %178, i32 %14, !dbg !4902
  store i32 %19, ptr addrspace(271) %179, align 4, !dbg !4904
  %180 = call i32 @BtlSide_GetKi(i32 noundef %2) #7, !dbg !4905
    #dbg_value(i32 %180, !4591, !DIExpression(), !4906)
    #dbg_value(i32 %14, !4593, !DIExpression(), !4906)
    #dbg_value(i32 %14, !2422, !DIExpression(), !4907)
    #dbg_value(i32 %180, !2423, !DIExpression(), !4907)
  %181 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4909
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 120, !dbg !4910
  %183 = getelementptr inbounds nuw i32, ptr addrspace(271) %182, i32 %14, !dbg !4909
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !4909
  %185 = sdiv i32 %184, 20000, !dbg !4911
  %186 = sdiv i32 %180, 20000, !dbg !4912
  %187 = icmp slt i32 %185, %186, !dbg !4913
  br i1 %187, label %188, label %199, !dbg !4914

188:                                              ; preds = %176
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 136, !dbg !4915
  %190 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %189, i32 %14, !dbg !4916
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !4917
  call void @Ramp_Start(ptr noundef %191, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !4918
  %192 = icmp sgt i32 %180, 99999, !dbg !4919
  %193 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4920
  br i1 %192, label %194, label %199, !dbg !4921

194:                                              ; preds = %188
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 184, !dbg !4922
  %196 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %195, i32 %14, !dbg !4923
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !4924
  call void @Ramp_Start(ptr noundef %197, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #7, !dbg !4925
  %198 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4920
  br label %199, !dbg !4926

199:                                              ; preds = %176, %188, %194
  %200 = phi ptr addrspace(271) [ %193, %188 ], [ %198, %194 ], [ %181, %176 ], !dbg !4920
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 120, !dbg !4927
  %202 = getelementptr inbounds nuw i32, ptr addrspace(271) %201, i32 %14, !dbg !4920
  store i32 %180, ptr addrspace(271) %202, align 4, !dbg !4928
  %203 = call i32 @BtlSide_TestFlagBE(i32 noundef %2) #7, !dbg !4929
  %204 = icmp eq i32 %203, 0, !dbg !4930
  br i1 %204, label %207, label %205, !dbg !4931

205:                                              ; preds = %199
  %206 = call i32 @BtlSide_GetParamUnk2C(i32 noundef %2) #7, !dbg !4932
  br label %207, !dbg !4929

207:                                              ; preds = %199, %205
  %208 = phi i32 [ %206, %205 ], [ 0, %199 ], !dbg !4933
    #dbg_value(i32 %208, !4594, !DIExpression(), !4934)
    #dbg_value(i32 %14, !4596, !DIExpression(), !4934)
    #dbg_value(i32 %14, !2545, !DIExpression(), !4935)
    #dbg_value(i32 %208, !2546, !DIExpression(), !4935)
  %209 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4937
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 304, !dbg !4938
  %211 = getelementptr inbounds nuw i32, ptr addrspace(271) %210, i32 %14, !dbg !4937
  store i32 %208, ptr addrspace(271) %211, align 4, !dbg !4939
  %212 = call i32 @BtlSide_GetBlast(i32 noundef %2) #7, !dbg !4940
    #dbg_value(i32 %212, !4597, !DIExpression(), !4941)
    #dbg_value(i32 %14, !4599, !DIExpression(), !4941)
    #dbg_value(i32 %14, !2461, !DIExpression(), !4942)
    #dbg_value(i32 %212, !2462, !DIExpression(), !4942)
  %213 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4944
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 112, !dbg !4945
  %215 = getelementptr inbounds nuw i32, ptr addrspace(271) %214, i32 %14, !dbg !4944
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !4944
  %217 = sdiv i32 %216, 100000, !dbg !4946
  %218 = sdiv i32 %212, 100000, !dbg !4947
  %219 = icmp slt i32 %217, %218, !dbg !4948
  br i1 %219, label %220, label %225, !dbg !4949

220:                                              ; preds = %207
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 240, !dbg !4950
  %222 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %221, i32 %14, !dbg !4951
  %223 = addrspacecast ptr addrspace(271) %222 to ptr, !dbg !4952
  call void @Ramp_Start(ptr noundef %223, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #7, !dbg !4953
  %224 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4954
  br label %225, !dbg !4955

225:                                              ; preds = %207, %220
  %226 = phi ptr addrspace(271) [ %224, %220 ], [ %213, %207 ], !dbg !4954
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 112, !dbg !4956
  %228 = getelementptr inbounds nuw i32, ptr addrspace(271) %227, i32 %14, !dbg !4954
  store i32 %212, ptr addrspace(271) %228, align 4, !dbg !4957
  %229 = call i32 @BtlSide_GetMaxPower(i32 noundef %2) #7, !dbg !4958
    #dbg_value(i32 %229, !4600, !DIExpression(), !4959)
    #dbg_value(i32 %14, !4602, !DIExpression(), !4959)
    #dbg_value(i32 %14, !2452, !DIExpression(), !4960)
    #dbg_value(i32 %229, !2453, !DIExpression(), !4960)
  %230 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4962
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 232, !dbg !4963
  %232 = getelementptr inbounds nuw i32, ptr addrspace(271) %231, i32 %14, !dbg !4962
  store i32 %229, ptr addrspace(271) %232, align 4, !dbg !4964
  %233 = call ptr @BtlCtrl_GetObj(i32 noundef %2) #7, !dbg !4965
    #dbg_value(ptr %233, !4603, !DIExpression(), !4966)
    #dbg_value(i32 %14, !4605, !DIExpression(), !4966)
    #dbg_value(i32 %14, !2594, !DIExpression(), !4967)
    #dbg_value(ptr %233, !2595, !DIExpression(), !4967)
  %234 = addrspacecast ptr %233 to ptr addrspace(271), !dbg !4969
  %235 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4970
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 496, !dbg !4971
  %237 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %236, i32 %14, !dbg !4970
  store ptr addrspace(271) %234, ptr addrspace(271) %237, align 4, !dbg !4972
  %238 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4973
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 504, !dbg !4974
  %240 = getelementptr inbounds nuw i32, ptr addrspace(271) %239, i32 %14, !dbg !4973
  store i32 0, ptr addrspace(271) %240, align 4, !dbg !4975
  call void @Vu0Cur_Push() #7, !dbg !4976
  call void @Mtx_StoreIdentity(ptr noundef nonnull %9) #7, !dbg !4977
  store float 5.000000e-01, ptr %9, align 16, !dbg !4978, !DIAssignID !4979
    #dbg_assign(float 5.000000e-01, !4580, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4979, ptr %9, !DIExpression(), !4607)
  %241 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !4980
  store float 5.000000e-01, ptr %241, align 4, !dbg !4981, !DIAssignID !4982
    #dbg_assign(float 5.000000e-01, !4580, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4982, ptr %241, !DIExpression(), !4607)
  %242 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !4983
  store float %5, ptr %242, align 16, !dbg !4984, !DIAssignID !4985
    #dbg_assign(float %5, !4580, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4985, ptr %242, !DIExpression(), !4607)
  %243 = getelementptr inbounds nuw i8, ptr %9, i64 52, !dbg !4986
  store float %4, ptr %243, align 4, !dbg !4987, !DIAssignID !4988
    #dbg_assign(float %4, !4580, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4988, ptr %243, !DIExpression(), !4607)
  call void @Vu0Cur_MulMtx(ptr noundef nonnull %9) #7, !dbg !4989
  call void @HudGfx_ClearAlpha() #7, !dbg !4990
  call void @HudGauge_SelectSide(i32 noundef %14) #8, !dbg !4991
  call void @Port_GsMarker(i32 noundef %6) #7, !dbg !4992
  %244 = icmp eq i32 %6, 18, !dbg !4993
  %245 = select i1 %244, i32 18, i32 0, !dbg !4995
  call void @Port_GsMarkerForce(i32 noundef %245) #7, !dbg !4996
  %246 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !4997
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 8, !dbg !4998
  %248 = load ptr addrspace(271), ptr addrspace(271) %247, align 4, !dbg !4998
  %249 = addrspacecast ptr addrspace(271) %248 to ptr, !dbg !4997
  call void @HudNode_Update(ptr noundef %249) #7, !dbg !4999
  %250 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !5000
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 8, !dbg !5001
  %252 = load ptr addrspace(271), ptr addrspace(271) %251, align 4, !dbg !5001
  %253 = addrspacecast ptr addrspace(271) %252 to ptr, !dbg !5000
  call void @HudNode_Draw(ptr noundef %253, i32 noundef 0) #7, !dbg !5002
  call void @Port_GsMarkerForce(i32 noundef 0) #7, !dbg !5003
  call void @Vu0Cur_Pop() #7, !dbg !5004
  store i32 -1, ptr @sHudMiniWho, align 4, !dbg !5005
  call fastcc void @HudMini_Each(ptr noundef %0, i32 noundef %14, ptr noundef nonnull @HudMini_Swap) #8, !dbg !5006
  %254 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !5007
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 560, !dbg !5008
  %p32fix.5 = addrspacecast ptr addrspace(271) %255 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.5, ptr noundef nonnull align 4 dereferenceable(24) %8, i64 24, i1 false), !dbg !5009
  call void @HudGauge_SelectSide(i32 noundef %17) #8, !dbg !5010
  %256 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !5011
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 4, !dbg !5012
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4, !dbg !5012
  %259 = addrspacecast ptr addrspace(271) %258 to ptr, !dbg !5011
  %260 = call ptr @memcpy(ptr noundef %259, ptr noundef nonnull %10, i32 noundef 2128) #7, !dbg !5013
  %261 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !5014
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 8, !dbg !5015
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !5015
  %264 = addrspacecast ptr addrspace(271) %263 to ptr, !dbg !5014
  %265 = call ptr @memcpy(ptr noundef %264, ptr noundef nonnull %11, i32 noundef 672) #7, !dbg !5016
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #9, !dbg !5017
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !5017
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !5017
  call void @llvm.lifetime.end.p0(ptr nonnull %8), !dbg !5017
  ret void, !dbg !5018
}

; Function Attrs: noimplicitfloat
declare !dbg !5019 dso_local i32 @BtlSide_GetHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudMini_Each(ptr noundef %0, i32 noundef range(i32 0, 2) %1, ptr noundef readonly captures(none) %2) unnamed_addr #0 !dbg !4638 {
    #dbg_value(ptr %0, !4637, !DIExpression(), !5020)
    #dbg_value(i32 %1, !4642, !DIExpression(), !5020)
    #dbg_value(ptr %2, !4643, !DIExpression(), !5020)
  %4 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !5021
    #dbg_value(ptr addrspace(271) %4, !4644, !DIExpression(), !5020)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !5022
  %6 = getelementptr inbounds nuw [3 x %struct.HudBShake], ptr addrspace(271) %5, i32 %1, !dbg !5023
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !5023
  tail call void %2(ptr noundef %0, ptr noundef %7, i32 noundef 12) #7, !dbg !5024, !callees !5025
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5026
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !5027
  %10 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %1, !dbg !5028
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !5029
  tail call void %2(ptr noundef nonnull %8, ptr noundef %11, i32 noundef 4) #7, !dbg !5030, !callees !5025
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !5031
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !5032
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %1, !dbg !5033
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !5034
  tail call void %2(ptr noundef nonnull %12, ptr noundef %15, i32 noundef 4) #7, !dbg !5035, !callees !5025
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !5036
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !5037
  %18 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %1, !dbg !5038
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !5039
  tail call void %2(ptr noundef nonnull %16, ptr noundef %19, i32 noundef 4) #7, !dbg !5040, !callees !5025
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !5041
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !5042
  %22 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %21, i32 %1, !dbg !5043
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !5044
  tail call void %2(ptr noundef nonnull %20, ptr noundef %23, i32 noundef 24) #7, !dbg !5045, !callees !5025
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !5046
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !5047
  %26 = getelementptr inbounds nuw i32, ptr addrspace(271) %25, i32 %1, !dbg !5048
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !5049
  tail call void %2(ptr noundef nonnull %24, ptr noundef %27, i32 noundef 4) #7, !dbg !5050, !callees !5025
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !5051
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !5052
  %30 = getelementptr inbounds nuw i32, ptr addrspace(271) %29, i32 %1, !dbg !5053
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !5054
  tail call void %2(ptr noundef nonnull %28, ptr noundef %31, i32 noundef 4) #7, !dbg !5055, !callees !5025
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5056
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !5057
  %34 = getelementptr inbounds nuw i32, ptr addrspace(271) %33, i32 %1, !dbg !5058
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !5059
  tail call void %2(ptr noundef nonnull %32, ptr noundef %35, i32 noundef 4) #7, !dbg !5060, !callees !5025
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !5061
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !5062
  %38 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %37, i32 %1, !dbg !5063
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !5064
  tail call void %2(ptr noundef nonnull %36, ptr noundef %39, i32 noundef 24) #7, !dbg !5065, !callees !5025
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !5066
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !5067
  %42 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %41, i32 %1, !dbg !5068
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !5069
  tail call void %2(ptr noundef nonnull %40, ptr noundef %43, i32 noundef 24) #7, !dbg !5070, !callees !5025
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !5071
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !5072
  %46 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %1, !dbg !5073
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !5074
  tail call void %2(ptr noundef nonnull %44, ptr noundef %47, i32 noundef 4) #7, !dbg !5075, !callees !5025
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !5076
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !5077
  %50 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %49, i32 %1, !dbg !5078
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !5079
  tail call void %2(ptr noundef nonnull %48, ptr noundef %51, i32 noundef 24) #7, !dbg !5080, !callees !5025
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !5081
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !5082
  %54 = getelementptr inbounds nuw i32, ptr addrspace(271) %53, i32 %1, !dbg !5083
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !5084
  tail call void %2(ptr noundef nonnull %52, ptr noundef %55, i32 noundef 4) #7, !dbg !5085, !callees !5025
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !5086
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !5087
  %58 = getelementptr inbounds nuw i32, ptr addrspace(271) %57, i32 %1, !dbg !5088
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !5089
  tail call void %2(ptr noundef nonnull %56, ptr noundef %59, i32 noundef 4) #7, !dbg !5090, !callees !5025
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !5091
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !5092
  %62 = getelementptr inbounds nuw i32, ptr addrspace(271) %61, i32 %1, !dbg !5093
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !5094
  tail call void %2(ptr noundef nonnull %60, ptr noundef %63, i32 noundef 4) #7, !dbg !5095, !callees !5025
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !5096
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !5097
  %66 = getelementptr inbounds nuw i32, ptr addrspace(271) %65, i32 %1, !dbg !5098
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !5099
  tail call void %2(ptr noundef nonnull %64, ptr noundef %67, i32 noundef 4) #7, !dbg !5100, !callees !5025
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !5101
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 320, !dbg !5102
  %70 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %69, i32 %1, !dbg !5103
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !5103
  tail call void %2(ptr noundef nonnull %68, ptr noundef %71, i32 noundef 16) #7, !dbg !5104, !callees !5025
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !5105
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 352, !dbg !5106
  %74 = getelementptr inbounds nuw [4 x i32], ptr addrspace(271) %73, i32 %1, !dbg !5107
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !5107
  tail call void %2(ptr noundef nonnull %72, ptr noundef %75, i32 noundef 16) #7, !dbg !5108, !callees !5025
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !5109
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !5110
  %78 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %77, i32 %1, !dbg !5111
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !5112
  tail call void %2(ptr noundef nonnull %76, ptr noundef %79, i32 noundef 24) #7, !dbg !5113, !callees !5025
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !5114
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 432, !dbg !5115
  %82 = getelementptr inbounds nuw i32, ptr addrspace(271) %81, i32 %1, !dbg !5116
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !5117
  tail call void %2(ptr noundef nonnull %80, ptr noundef %83, i32 noundef 4) #7, !dbg !5118, !callees !5025
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !5119
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 440, !dbg !5120
  %86 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %85, i32 %1, !dbg !5121
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !5122
  tail call void %2(ptr noundef nonnull %84, ptr noundef %87, i32 noundef 24) #7, !dbg !5123, !callees !5025
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !5124
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 488, !dbg !5125
  %90 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %89, i32 %1, !dbg !5126
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !5127
  tail call void %2(ptr noundef nonnull %88, ptr noundef %91, i32 noundef 4) #7, !dbg !5128, !callees !5025
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !5129
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496, !dbg !5130
  %94 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %93, i32 %1, !dbg !5131
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !5132
  tail call void %2(ptr noundef nonnull %92, ptr noundef %95, i32 noundef 4) #7, !dbg !5133, !callees !5025
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !5134
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 504, !dbg !5135
  %98 = getelementptr inbounds nuw i32, ptr addrspace(271) %97, i32 %1, !dbg !5136
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !5137
  tail call void %2(ptr noundef nonnull %96, ptr noundef %99, i32 noundef 4) #7, !dbg !5138, !callees !5025
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !5139
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 512, !dbg !5140
  %102 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %101, i32 %1, !dbg !5141
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !5142
  tail call void %2(ptr noundef nonnull %100, ptr noundef %103, i32 noundef 24) #7, !dbg !5143, !callees !5025
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !5144
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 584, !dbg !5145
  %106 = getelementptr inbounds nuw i32, ptr addrspace(271) %105, i32 %1, !dbg !5146
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !5147
  tail call void %2(ptr noundef nonnull %104, ptr noundef %107, i32 noundef 4) #7, !dbg !5148, !callees !5025
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5149
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 592, !dbg !5150
  %110 = getelementptr inbounds nuw i32, ptr addrspace(271) %109, i32 %1, !dbg !5151
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !5152
  tail call void %2(ptr noundef nonnull %108, ptr noundef %111, i32 noundef 4) #7, !dbg !5153, !callees !5025
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !5154
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 600, !dbg !5155
  %114 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %113, i32 %1, !dbg !5156
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !5157
  tail call void %2(ptr noundef nonnull %112, ptr noundef %115, i32 noundef 24) #7, !dbg !5158, !callees !5025
  ret void, !dbg !5159
}

; Function Attrs: noimplicitfloat
declare !dbg !5160 dso_local i32 @BtlSide_GetKi(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @HudMini_Swap(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !5161 {
  %4 = alloca [64 x i8], align 16, !DIAssignID !5174
    #dbg_assign(i1 poison, !5166, !DIExpression(), !5174, ptr %4, !DIExpression(), !5175)
    #dbg_value(ptr %0, !5163, !DIExpression(), !5175)
    #dbg_value(ptr %1, !5164, !DIExpression(), !5175)
    #dbg_value(i32 %2, !5165, !DIExpression(), !5175)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !5176
    #dbg_value(i32 0, !5170, !DIExpression(), !5175)
  %5 = icmp eq i32 %2, 0, !dbg !5177
  br i1 %5, label %22, label %6, !dbg !5178

6:                                                ; preds = %3
  %7 = addrspacecast ptr %0 to ptr addrspace(271)
  %8 = addrspacecast ptr %1 to ptr addrspace(271)
  br label %9, !dbg !5178

9:                                                ; preds = %6, %9
  %10 = phi i32 [ 0, %6 ], [ %20, %9 ]
    #dbg_value(i32 %10, !5170, !DIExpression(), !5175)
  %11 = sub nuw i32 %2, %10, !dbg !5179
  %12 = call i32 @llvm.umin.i32(i32 %11, i32 64), !dbg !5180
    #dbg_value(i32 %12, !5171, !DIExpression(), !5181)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %10, !dbg !5182
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !5183
  %15 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %14, i32 noundef %12) #7, !dbg !5184
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %10, !dbg !5185
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !5186
  %18 = call ptr @memcpy(ptr noundef %14, ptr noundef %17, i32 noundef %12) #7, !dbg !5187
  %19 = call ptr @memcpy(ptr noundef %17, ptr noundef nonnull %4, i32 noundef %12) #7, !dbg !5188
  %20 = add i32 %10, 64, !dbg !5189
    #dbg_value(i32 %20, !5170, !DIExpression(), !5175)
  %21 = icmp ult i32 %20, %2, !dbg !5190
  br i1 %21, label %9, label %22, !dbg !5191, !llvm.loop !5192

22:                                               ; preds = %9, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !5195
  ret void, !dbg !5196
}

; Function Attrs: noimplicitfloat
declare !dbg !5197 dso_local i32 @BtlSide_TestFlagBE(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5198 dso_local i32 @BtlSide_GetParamUnk2C(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5199 dso_local i32 @BtlSide_GetBlast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5200 dso_local i32 @BtlSide_GetMaxPower(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5201 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5202 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5207 dso_local void @Vu0Cur_MulMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5208 dso_local void @HudGfx_ClearAlpha() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5209 dso_local void @Port_GsMarkerForce(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5212 dso_local void @HudNode_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5213 dso_local void @HudNode_Draw(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5214 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !5215 dso_local i32 @Port_TargetMark(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5218 dso_local i32 @Port_QuarterProject(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5221 dso_local i32 @Port_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5224 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5228 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!140, !141, !142, !143, !144, !145, !146}
!llvm.ident = !{!147}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sHudMiniWho", scope: !2, file: !26, line: 16, type: !8, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/battle/hud_b.c", directory: "/tmp/bulma-ref")
!4 = !{!5, !8, !10, !12, !14, !18, !19, !21}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bulma-ref")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !11)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !13)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !17, !17, !12}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !20)
!20 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !22)
!22 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!23 = !{!24, !31, !36, !38, !40, !45, !0, !47, !137}
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !26, line: 2128, type: !27, isLocal: true, isDefinition: true)
!26 = !DIFile(filename: "/src/port/build/gen/src/src/battle/hud_b.c", directory: "")
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 112, elements: !29)
!28 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!29 = !{!30}
!30 = !DISubrange(count: 14)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "sHudExtraShown", scope: !2, file: !26, line: 1783, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 512, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 16)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "sHudExtraDrain", scope: !2, file: !26, line: 1784, type: !33, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "sHudMiniUsed", scope: !2, file: !26, line: 1960, type: !33, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "sHudPartUsed", scope: !2, file: !26, line: 2060, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 8)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "sHudPartWho", scope: !2, file: !26, line: 2060, type: !42, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "sHudPart", scope: !2, file: !26, line: 2059, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 19456, elements: !43)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudMiniSlot", file: !26, line: 1958, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudMiniSlot", file: !26, line: 1937, size: 2432, elements: !52)
!52 = !{!53, !63, !64, !65, !66, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !92, !93, !94, !95, !96, !117, !132, !133, !134, !135, !136}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !51, file: !26, line: 1938, baseType: !54, size: 96)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 96, elements: !61)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBShake", file: !56, line: 27, baseType: !57)
!56 = !DIFile(filename: "include/battle/hud_b.h", directory: "/tmp/bulma-ref")
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBShake", file: !56, line: 24, size: 32, elements: !58)
!58 = !{!59, !60}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !57, file: !56, line: 25, baseType: !21, size: 16)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "amp", scope: !57, file: !56, line: 26, baseType: !21, size: 16, offset: 16)
!61 = !{!62}
!62 = !DISubrange(count: 3)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "hpShown", scope: !51, file: !26, line: 1939, baseType: !8, size: 32, offset: 96)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !51, file: !26, line: 1939, baseType: !8, size: 32, offset: 128)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "auraAlpha", scope: !51, file: !26, line: 1939, baseType: !8, size: 32, offset: 160)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "lowHpPulse", scope: !51, file: !26, line: 1940, baseType: !67, size: 192, offset: 192)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !68, line: 37, baseType: !69)
!68 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bulma-ref")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !68, line: 30, size: 192, elements: !70)
!70 = !{!71, !72, !73, !74, !75, !76}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !69, file: !68, line: 31, baseType: !8, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !69, file: !68, line: 32, baseType: !8, size: 32, offset: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !69, file: !68, line: 33, baseType: !10, size: 32, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !69, file: !68, line: 34, baseType: !10, size: 32, offset: 96)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !69, file: !68, line: 35, baseType: !10, size: 32, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !69, file: !68, line: 36, baseType: !10, size: 32, offset: 160)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !51, file: !26, line: 1941, baseType: !8, size: 32, offset: 384)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !51, file: !26, line: 1941, baseType: !8, size: 32, offset: 416)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "kiShown", scope: !51, file: !26, line: 1941, baseType: !8, size: 32, offset: 448)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "kiBarFlash", scope: !51, file: !26, line: 1942, baseType: !67, size: 192, offset: 480)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "kiFullPulse", scope: !51, file: !26, line: 1942, baseType: !67, size: 192, offset: 672)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !51, file: !26, line: 1943, baseType: !8, size: 32, offset: 864)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "blastFlash", scope: !51, file: !26, line: 1944, baseType: !67, size: 192, offset: 896)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "statMask", scope: !51, file: !26, line: 1945, baseType: !12, size: 32, offset: 1088)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "statPos", scope: !51, file: !26, line: 1945, baseType: !12, size: 32, offset: 1120)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "kiReserve", scope: !51, file: !26, line: 1946, baseType: !8, size: 32, offset: 1152)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "statPrev", scope: !51, file: !26, line: 1947, baseType: !12, size: 32, offset: 1184)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "statTo", scope: !51, file: !26, line: 1948, baseType: !89, size: 128, offset: 1216)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 4)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "statFrom", scope: !51, file: !26, line: 1948, baseType: !89, size: 128, offset: 1344)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "statRamp", scope: !51, file: !26, line: 1949, baseType: !67, size: 192, offset: 1472)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "statState", scope: !51, file: !26, line: 1950, baseType: !8, size: 32, offset: 1664)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "hpBarFade", scope: !51, file: !26, line: 1951, baseType: !67, size: 192, offset: 1696)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !51, file: !26, line: 1952, baseType: !97, size: 32, offset: 1888)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBRes", file: !26, line: 55, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBRes", file: !26, line: 52, size: 160, elements: !100)
!100 = !{!101, !103}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !99, file: !26, line: 53, baseType: !102, size: 128)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !34)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !99, file: !26, line: 54, baseType: !104, size: 32, offset: 128)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBTex", file: !26, line: 49, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBTex", file: !26, line: 45, size: 512, elements: !107)
!107 = !{!108, !112, !113}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !106, file: !26, line: 46, baseType: !109, size: 320)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 320, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 40)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !106, file: !26, line: 47, baseType: !8, size: 32, offset: 320)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !106, file: !26, line: 48, baseType: !114, size: 160, offset: 352)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 20)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !51, file: !26, line: 1953, baseType: !118, size: 32, offset: 1920)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBObj", file: !26, line: 63, baseType: !120)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBObj", file: !26, line: 58, size: 21024, elements: !121)
!121 = !{!122, !126, !127, !131}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !120, file: !26, line: 59, baseType: !123, size: 640)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 640, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 80)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !120, file: !26, line: 60, baseType: !97, size: 32, offset: 640)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !120, file: !26, line: 61, baseType: !128, size: 20320, offset: 672)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 20320, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 2540)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unkA40", scope: !120, file: !26, line: 62, baseType: !12, size: 32, offset: 20992)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "switching", scope: !51, file: !26, line: 1954, baseType: !8, size: 32, offset: 1952)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !51, file: !26, line: 1955, baseType: !67, size: 192, offset: 1984)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "hpDrain", scope: !51, file: !26, line: 1956, baseType: !8, size: 32, offset: 2176)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "kiDrain", scope: !51, file: !26, line: 1956, baseType: !8, size: 32, offset: 2208)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "kiReservePulse", scope: !51, file: !26, line: 1957, baseType: !67, size: 192, offset: 2240)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(name: "sHudMini", scope: !2, file: !26, line: 1959, type: !139, isLocal: true, isDefinition: true)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 38912, elements: !34)
!140 = !{i32 7, !"Dwarf Version", i32 4}
!141 = !{i32 2, !"Debug Info Version", i32 3}
!142 = !{i32 1, !"wchar_size", i32 2}
!143 = !{i32 8, !"PIC Level", i32 2}
!144 = !{i32 7, !"uwtable", i32 2}
!145 = !{i32 1, !"MaxTLSAlign", i32 65536}
!146 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!147 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!148 = distinct !DISubprogram(name: "HudGauge_UpdateHpBarCount", scope: !26, file: !26, line: 146, type: !149, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !151, keyInstructions: true)
!149 = !DISubroutineType(types: !150)
!150 = !{null}
!151 = !{!152, !153, !154, !155}
!152 = !DILocalVariable(name: "side", scope: !148, file: !26, line: 147, type: !8)
!153 = !DILocalVariable(name: "bars", scope: !148, file: !26, line: 148, type: !8)
!154 = !DILocalVariable(name: "i", scope: !148, file: !26, line: 149, type: !8)
!155 = !DILocalVariable(name: "spr", scope: !156, file: !26, line: 155, type: !158)
!156 = distinct !DILexicalBlock(scope: !157, file: !26, line: 154, column: 29)
!157 = distinct !DILexicalBlock(scope: !148, file: !26, line: 154, column: 5)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBSprite", file: !56, line: 21, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBSprite", file: !56, line: 14, size: 224, elements: !161)
!161 = !{!162, !163, !166, !167, !169, !170, !171, !172, !173}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !160, file: !56, line: 15, baseType: !12, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !160, file: !56, line: 16, baseType: !164, size: 16, offset: 32)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !165)
!165 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !160, file: !56, line: 17, baseType: !164, size: 16, offset: 48)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !160, file: !56, line: 18, baseType: !168, size: 64, offset: 64)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 64, elements: !90)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !160, file: !56, line: 19, baseType: !168, size: 64, offset: 128)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !160, file: !56, line: 20, baseType: !5, size: 8, offset: 192)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !160, file: !56, line: 20, baseType: !5, size: 8, offset: 200)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !160, file: !56, line: 20, baseType: !5, size: 8, offset: 208)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !160, file: !56, line: 20, baseType: !5, size: 8, offset: 216)
!174 = !DILocation(line: 147, column: 16, scope: !148)
!175 = !DILocation(line: 147, column: 27, scope: !148)
!176 = !DILocation(line: 147, column: 27, scope: !148, atomGroup: 1, atomRank: 2)
!177 = !DILocation(line: 0, scope: !148)
!178 = !DILocation(line: 148, column: 27, scope: !148)
!179 = !DILocation(line: 148, column: 16, scope: !148)
!180 = !DILocation(line: 148, column: 41, scope: !148, atomGroup: 2, atomRank: 2)
!181 = !DILocation(line: 151, column: 34, scope: !182)
!182 = distinct !DILexicalBlock(scope: !148, file: !26, line: 151, column: 9)
!183 = !DILocation(line: 151, column: 42, scope: !182, atomGroup: 3, atomRank: 2)
!184 = !DILocation(line: 151, column: 47, scope: !182, atomGroup: 3, atomRank: 1)
!185 = !DILocation(line: 154, column: 5, scope: !148, atomGroup: 263, atomRank: 1)
!186 = !DILocation(line: 155, column: 44, scope: !156)
!187 = !DILocation(line: 155, column: 55, scope: !156)
!188 = !DILocation(line: 155, column: 44, scope: !156, atomGroup: 9, atomRank: 2)
!189 = !DILocation(line: 0, scope: !156)
!190 = !DILocation(line: 156, column: 28, scope: !156)
!191 = !DILocation(line: 156, column: 9, scope: !156)
!192 = !DILocation(line: 157, column: 15, scope: !193, atomGroup: 10, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !156, file: !26, line: 157, column: 13)
!194 = !DILocation(line: 157, column: 15, scope: !193, atomGroup: 10, atomRank: 1)
!195 = !DILocation(line: 158, column: 13, scope: !196)
!196 = distinct !DILexicalBlock(scope: !193, file: !26, line: 157, column: 23)
!197 = !DILocation(line: 159, column: 9, scope: !196)
!198 = !DILocation(line: 159, column: 22, scope: !199, atomGroup: 11, atomRank: 2)
!199 = distinct !DILexicalBlock(scope: !193, file: !26, line: 159, column: 20)
!200 = !DILocation(line: 159, column: 22, scope: !199, atomGroup: 11, atomRank: 1)
!201 = !DILocation(line: 160, column: 17, scope: !202)
!202 = distinct !DILexicalBlock(scope: !203, file: !26, line: 160, column: 17)
!203 = distinct !DILexicalBlock(scope: !199, file: !26, line: 159, column: 31)
!204 = !DILocation(line: 160, column: 44, scope: !202)
!205 = !DILocation(line: 160, column: 50, scope: !202, atomGroup: 12, atomRank: 2)
!206 = !DILocation(line: 160, column: 50, scope: !202, atomGroup: 12, atomRank: 1)
!207 = !DILocation(line: 161, column: 17, scope: !208)
!208 = distinct !DILexicalBlock(scope: !202, file: !26, line: 160, column: 61)
!209 = !DILocation(line: 162, column: 13, scope: !208)
!210 = !DILocation(line: 163, column: 17, scope: !211)
!211 = distinct !DILexicalBlock(scope: !202, file: !26, line: 162, column: 20)
!212 = !DILocation(line: 164, column: 64, scope: !211)
!213 = !DILocation(line: 164, column: 91, scope: !211)
!214 = !DILocation(line: 164, column: 97, scope: !211)
!215 = !DILocation(line: 164, column: 59, scope: !211)
!216 = !DILocation(line: 164, column: 17, scope: !211)
!217 = !DILocation(line: 167, column: 13, scope: !218)
!218 = distinct !DILexicalBlock(scope: !199, file: !26, line: 166, column: 16)
!219 = !DILocation(line: 154, column: 25, scope: !157, atomGroup: 13, atomRank: 2)
!220 = !DILocation(line: 154, column: 19, scope: !157, atomGroup: 7, atomRank: 1)
!221 = !DILocation(line: 154, column: 5, scope: !148, atomGroup: 8, atomRank: 1)
!222 = distinct !{!222, !223, !224}
!223 = !DILocation(line: 154, column: 5, scope: !148)
!224 = !DILocation(line: 169, column: 5, scope: !148)
!225 = !DILocation(line: 170, column: 1, scope: !148, atomGroup: 15, atomRank: 1)
!226 = !DISubprogram(name: "HudSprite_SetColor", scope: !26, file: !26, line: 108, type: !227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!227 = !DISubroutineType(types: !228)
!228 = !{null, !229, !8, !8, !8, !8}
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 64)
!230 = !DISubprogram(name: "HudSprite_Show", scope: !26, file: !26, line: 107, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubroutineType(types: !232)
!232 = !{null, !229, !8}
!233 = distinct !DISubprogram(name: "HudGauge_UpdateRoot", scope: !26, file: !26, line: 174, type: !234, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !261, keyInstructions: true)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !236}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 64)
!237 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBGroup", file: !56, line: 44, baseType: !238)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBGroup", file: !56, line: 31, size: 448, elements: !239)
!239 = !{!240, !241, !245, !246, !247, !248, !249, !250, !252, !253, !256, !260}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !238, file: !56, line: 32, baseType: !12, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !238, file: !56, line: 33, baseType: !242, size: 96, offset: 32)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 96, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 12)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !238, file: !56, line: 34, baseType: !8, size: 32, offset: 128)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !238, file: !56, line: 35, baseType: !8, size: 32, offset: 160)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !238, file: !56, line: 36, baseType: !8, size: 32, offset: 192)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !238, file: !56, line: 37, baseType: !8, size: 32, offset: 224)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !238, file: !56, line: 38, baseType: !12, size: 32, offset: 256)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !238, file: !56, line: 39, baseType: !251, size: 32, offset: 288)
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !238, file: !56, line: 40, baseType: !12, size: 32, offset: 320)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !238, file: !56, line: 41, baseType: !254, size: 32, offset: 352)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !255, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !238, file: !56, line: 42, baseType: !257, size: 32, offset: 384)
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !258, size: 32)
!258 = !DISubroutineType(types: !259)
!259 = !{null, null}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !238, file: !56, line: 43, baseType: !257, size: 32, offset: 416)
!261 = !{!262}
!262 = !DILocalVariable(name: "node", arg: 1, scope: !233, file: !26, line: 174, type: !236)
!263 = !DILocation(line: 0, scope: !233)
!264 = !DILocation(line: 175, column: 11, scope: !265)
!265 = distinct !DILexicalBlock(scope: !233, file: !26, line: 175, column: 9)
!266 = !DILocation(line: 175, column: 29, scope: !265)
!267 = !DILocation(line: 175, column: 35, scope: !265)
!268 = !DILocation(line: 175, column: 35, scope: !265, atomGroup: 1, atomRank: 2)
!269 = !DILocation(line: 178, column: 26, scope: !233)
!270 = !DILocation(line: 175, column: 44, scope: !265, atomGroup: 1, atomRank: 1)
!271 = !DILocation(line: 175, column: 58, scope: !265)
!272 = !DILocation(line: 175, column: 63, scope: !265, atomGroup: 2, atomRank: 2)
!273 = !DILocation(line: 175, column: 44, scope: !265, atomGroup: 2, atomRank: 1)
!274 = !DILocation(line: 176, column: 31, scope: !275)
!275 = distinct !DILexicalBlock(scope: !265, file: !26, line: 175, column: 69)
!276 = !DILocation(line: 176, column: 19, scope: !275)
!277 = !DILocation(line: 176, column: 9, scope: !275)
!278 = !DILocation(line: 177, column: 5, scope: !275)
!279 = !DILocation(line: 178, column: 46, scope: !233)
!280 = !DILocation(line: 178, column: 52, scope: !233)
!281 = !DILocation(line: 178, column: 98, scope: !233)
!282 = !DILocation(line: 178, column: 72, scope: !233)
!283 = !DILocation(line: 178, column: 5, scope: !233)
!284 = !DILocation(line: 179, column: 1, scope: !233, atomGroup: 3, atomRank: 1)
!285 = !DISubprogram(name: "Battle_GetWork", scope: !286, file: !286, line: 263, type: !287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bulma-ref")
!287 = !DISubroutineType(types: !288)
!288 = !{!289}
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 64)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !286, line: 260, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !286, line: 252, size: 53248, elements: !292)
!292 = !{!293, !384, !394, !420, !437, !438, !439}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !291, file: !286, line: 253, baseType: !294, size: 11584)
!294 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !286, line: 210, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !286, line: 201, size: 11584, elements: !296)
!296 = !{!297, !299, !300, !313, !328, !329, !382, !383}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !295, file: !286, line: 202, baseType: !298, size: 32)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 32, elements: !90)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !295, file: !286, line: 203, baseType: !8, size: 32, offset: 32)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !295, file: !286, line: 204, baseType: !301, size: 288, offset: 64)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !286, line: 189, baseType: !302)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !286, line: 179, size: 288, elements: !303)
!303 = !{!304, !305, !306, !307, !308, !309, !310, !311, !312}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !302, file: !286, line: 180, baseType: !8, size: 32)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !302, file: !286, line: 181, baseType: !8, size: 32, offset: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !302, file: !286, line: 182, baseType: !8, size: 32, offset: 64)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !302, file: !286, line: 183, baseType: !8, size: 32, offset: 96)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !302, file: !286, line: 184, baseType: !8, size: 32, offset: 128)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !302, file: !286, line: 185, baseType: !8, size: 32, offset: 160)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !302, file: !286, line: 186, baseType: !8, size: 32, offset: 192)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !302, file: !286, line: 187, baseType: !8, size: 32, offset: 224)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !302, file: !286, line: 188, baseType: !8, size: 32, offset: 256)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !295, file: !286, line: 205, baseType: !314, size: 1152, offset: 352)
!314 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !286, line: 198, baseType: !315)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !286, line: 192, size: 1152, elements: !316)
!316 = !{!317, !318, !322, !323, !324}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !315, file: !286, line: 193, baseType: !8, size: 32)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !315, file: !286, line: 194, baseType: !319, size: 64, offset: 32)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !320)
!320 = !{!321}
!321 = !DISubrange(count: 2)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !315, file: !286, line: 195, baseType: !319, size: 64, offset: 96)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !315, file: !286, line: 196, baseType: !8, size: 32, offset: 160)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !315, file: !286, line: 197, baseType: !325, size: 960, offset: 192)
!325 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 960, elements: !326)
!326 = !{!327}
!327 = !DISubrange(count: 120)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !295, file: !286, line: 206, baseType: !8, size: 32, offset: 1504)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !295, file: !286, line: 207, baseType: !330, size: 9984, offset: 1536)
!330 = !DICompositeType(tag: DW_TAG_array_type, baseType: !331, size: 9984, elements: !320)
!331 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !286, line: 176, baseType: !332)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !286, line: 162, size: 4992, elements: !333)
!333 = !{!334, !335, !360, !361, !362, !363, !364, !365, !366, !372, !379, !380, !381}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !332, file: !286, line: 163, baseType: !8, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !332, file: !286, line: 164, baseType: !336, size: 4000, offset: 32)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 4000, elements: !358)
!337 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !286, line: 147, baseType: !338)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !286, line: 132, size: 800, elements: !339)
!339 = !{!340, !341, !342, !343, !344, !345, !351, !352, !353, !354, !356}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !338, file: !286, line: 133, baseType: !8, size: 32)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !338, file: !286, line: 134, baseType: !8, size: 32, offset: 32)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !338, file: !286, line: 135, baseType: !8, size: 32, offset: 64)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !338, file: !286, line: 136, baseType: !8, size: 32, offset: 96)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !338, file: !286, line: 137, baseType: !10, size: 32, offset: 128)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !338, file: !286, line: 138, baseType: !346, size: 128, offset: 160)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !286, line: 129, baseType: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !286, line: 127, size: 128, elements: !348)
!348 = !{!349}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !347, file: !286, line: 128, baseType: !350, size: 128)
!350 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !43)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !338, file: !286, line: 139, baseType: !42, size: 256, offset: 288)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !338, file: !286, line: 141, baseType: !8, size: 32, offset: 544)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !338, file: !286, line: 143, baseType: !89, size: 128, offset: 576)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !338, file: !286, line: 144, baseType: !355, size: 32, offset: 704)
!355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !338, file: !286, line: 146, baseType: !357, size: 64, offset: 736)
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !355, size: 64, elements: !320)
!358 = !{!359}
!359 = !DISubrange(count: 5)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !332, file: !286, line: 165, baseType: !8, size: 32, offset: 4032)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !332, file: !286, line: 166, baseType: !8, size: 32, offset: 4064)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !332, file: !286, line: 167, baseType: !8, size: 32, offset: 4096)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !332, file: !286, line: 168, baseType: !8, size: 32, offset: 4128)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !332, file: !286, line: 169, baseType: !8, size: 32, offset: 4160)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !332, file: !286, line: 170, baseType: !8, size: 32, offset: 4192)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !332, file: !286, line: 171, baseType: !367, size: 512, offset: 4224)
!367 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !286, line: 159, baseType: !368)
!368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !286, line: 157, size: 512, elements: !369)
!369 = !{!370}
!370 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !368, file: !286, line: 158, baseType: !371, size: 512)
!371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 512, elements: !43)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !332, file: !286, line: 172, baseType: !373, size: 96, offset: 4736)
!373 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !286, line: 154, baseType: !374)
!374 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !286, line: 150, size: 96, elements: !375)
!375 = !{!376, !377, !378}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !374, file: !286, line: 151, baseType: !8, size: 32)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !374, file: !286, line: 152, baseType: !8, size: 32, offset: 32)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !374, file: !286, line: 153, baseType: !8, size: 32, offset: 64)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !332, file: !286, line: 173, baseType: !373, size: 96, offset: 4832)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !332, file: !286, line: 174, baseType: !8, size: 32, offset: 4928)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !332, file: !286, line: 175, baseType: !8, size: 32, offset: 4960)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !295, file: !286, line: 208, baseType: !8, size: 32, offset: 11520)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !295, file: !286, line: 209, baseType: !8, size: 32, offset: 11552)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !291, file: !286, line: 254, baseType: !385, size: 40064, offset: 11584)
!385 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !286, line: 217, baseType: !386)
!386 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !286, line: 213, size: 40064, elements: !387)
!387 = !{!388, !389, !390}
!388 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !386, file: !286, line: 214, baseType: !8, size: 32)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !386, file: !286, line: 215, baseType: !8, size: 32, offset: 32)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !386, file: !286, line: 216, baseType: !391, size: 40000, offset: 64)
!391 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 40000, elements: !392)
!392 = !{!393}
!393 = !DISubrange(count: 50)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !291, file: !286, line: 255, baseType: !395, size: 576, offset: 51648)
!395 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !286, line: 233, baseType: !396)
!396 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !286, line: 221, size: 576, elements: !397)
!397 = !{!398, !399, !400, !401, !402, !403, !404, !405, !406, !408, !419}
!398 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !396, file: !286, line: 222, baseType: !8, size: 32)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !396, file: !286, line: 223, baseType: !8, size: 32, offset: 32)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !396, file: !286, line: 224, baseType: !8, size: 32, offset: 64)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !396, file: !286, line: 225, baseType: !8, size: 32, offset: 96)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !396, file: !286, line: 226, baseType: !19, size: 64, offset: 128)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !396, file: !286, line: 227, baseType: !8, size: 32, offset: 192)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !396, file: !286, line: 228, baseType: !319, size: 64, offset: 224)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !396, file: !286, line: 229, baseType: !319, size: 64, offset: 288)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !396, file: !286, line: 230, baseType: !407, size: 64, offset: 352)
!407 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !320)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !396, file: !286, line: 231, baseType: !409, size: 128, offset: 416)
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !286, line: 124, baseType: !410)
!410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !286, line: 116, size: 128, elements: !411)
!411 = !{!412, !413, !414, !415, !416, !417, !418}
!412 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !410, file: !286, line: 117, baseType: !12, size: 32)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !410, file: !286, line: 118, baseType: !164, size: 16, offset: 32)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !410, file: !286, line: 119, baseType: !164, size: 16, offset: 48)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !410, file: !286, line: 120, baseType: !164, size: 16, offset: 64)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !410, file: !286, line: 121, baseType: !164, size: 16, offset: 80)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !410, file: !286, line: 122, baseType: !164, size: 16, offset: 96)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !410, file: !286, line: 123, baseType: !164, size: 16, offset: 112)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !396, file: !286, line: 232, baseType: !8, size: 32, offset: 544)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !291, file: !286, line: 256, baseType: !421, size: 896, offset: 52224)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !286, line: 249, baseType: !422)
!422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !286, line: 243, size: 896, elements: !423)
!423 = !{!424, !425, !426, !435, !436}
!424 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !422, file: !286, line: 244, baseType: !8, size: 32)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !422, file: !286, line: 245, baseType: !8, size: 32, offset: 32)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !422, file: !286, line: 246, baseType: !427, size: 768, offset: 64)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !428, size: 768, elements: !320)
!428 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !286, line: 240, baseType: !429)
!429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !286, line: 236, size: 384, elements: !430)
!430 = !{!431, !433, !434}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !429, file: !286, line: 237, baseType: !432, size: 128)
!432 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !320)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !429, file: !286, line: 238, baseType: !432, size: 128, offset: 128)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !429, file: !286, line: 239, baseType: !432, size: 128, offset: 256)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !422, file: !286, line: 247, baseType: !8, size: 32, offset: 832)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !422, file: !286, line: 248, baseType: !8, size: 32, offset: 864)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !291, file: !286, line: 257, baseType: !19, size: 64, offset: 53120)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !291, file: !286, line: 258, baseType: !8, size: 32, offset: 53184)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !291, file: !286, line: 259, baseType: !8, size: 32, offset: 53216)
!440 = !DISubprogram(name: "Ramp_Step", scope: !68, file: !68, line: 41, type: !441, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!441 = !DISubroutineType(types: !442)
!442 = !{!8, !443}
!443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!444 = !DISubprogram(name: "HudNode_SetPos", scope: !26, file: !26, line: 109, type: !445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubroutineType(types: !446)
!446 = !{null, !236, !8, !8}
!447 = distinct !DISubprogram(name: "HudGauge_UpdatePanel", scope: !26, file: !26, line: 182, type: !234, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !448, keyInstructions: true)
!448 = !{!449, !450}
!449 = !DILocalVariable(name: "node", arg: 1, scope: !447, file: !26, line: 182, type: !236)
!450 = !DILocalVariable(name: "ramp", scope: !447, file: !26, line: 183, type: !451)
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!452 = !DILocation(line: 0, scope: !447)
!453 = !DILocation(line: 183, column: 35, scope: !447)
!454 = !DILocation(line: 183, column: 46, scope: !447)
!455 = !DILocation(line: 183, column: 63, scope: !447)
!456 = !DILocation(line: 183, column: 35, scope: !447, atomGroup: 1, atomRank: 2)
!457 = !DILocation(line: 185, column: 11, scope: !458)
!458 = distinct !DILexicalBlock(scope: !447, file: !26, line: 185, column: 9)
!459 = !DILocation(line: 185, column: 29, scope: !458)
!460 = !DILocation(line: 185, column: 35, scope: !458)
!461 = !DILocation(line: 185, column: 35, scope: !458, atomGroup: 2, atomRank: 2)
!462 = !DILocation(line: 185, column: 9, scope: !458, atomGroup: 2, atomRank: 1)
!463 = !DILocation(line: 186, column: 19, scope: !464)
!464 = distinct !DILexicalBlock(scope: !458, file: !26, line: 185, column: 45)
!465 = !DILocation(line: 186, column: 9, scope: !464)
!466 = !DILocation(line: 187, column: 5, scope: !464)
!467 = !DILocation(line: 188, column: 38, scope: !447)
!468 = !DILocation(line: 188, column: 44, scope: !447)
!469 = !DILocation(line: 188, column: 26, scope: !447)
!470 = !DILocation(line: 188, column: 64, scope: !447)
!471 = !DILocation(line: 188, column: 87, scope: !447)
!472 = !DILocation(line: 188, column: 69, scope: !447)
!473 = !DILocation(line: 188, column: 107, scope: !447)
!474 = !DILocation(line: 188, column: 5, scope: !447)
!475 = !DILocation(line: 189, column: 1, scope: !447, atomGroup: 3, atomRank: 1)
!476 = distinct !DISubprogram(name: "HudGauge_UpdateHpTrail", scope: !26, file: !26, line: 194, type: !149, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !477, keyInstructions: true)
!477 = !{!478, !479, !480, !484}
!478 = !DILocalVariable(name: "side", scope: !476, file: !26, line: 195, type: !8)
!479 = !DILocalVariable(name: "i", scope: !476, file: !26, line: 196, type: !8)
!480 = !DILocalVariable(name: "sh", scope: !481, file: !26, line: 199, type: !483)
!481 = distinct !DILexicalBlock(scope: !482, file: !26, line: 198, column: 29)
!482 = distinct !DILexicalBlock(scope: !476, file: !26, line: 198, column: 5)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!484 = !DILocalVariable(name: "grp", scope: !481, file: !26, line: 200, type: !485)
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 32)
!486 = !DILocation(line: 195, column: 16, scope: !476)
!487 = !DILocation(line: 195, column: 27, scope: !476)
!488 = !DILocation(line: 195, column: 27, scope: !476, atomGroup: 1, atomRank: 2)
!489 = !DILocation(line: 0, scope: !476)
!490 = !DILocation(line: 199, column: 53, scope: !481)
!491 = !DILocation(line: 199, column: 42, scope: !481)
!492 = !DILocation(line: 0, scope: !481)
!493 = !DILocation(line: 204, column: 31, scope: !494)
!494 = distinct !DILexicalBlock(scope: !481, file: !26, line: 202, column: 20)
!495 = !DILocation(line: 215, column: 17, scope: !496)
!496 = distinct !DILexicalBlock(scope: !481, file: !26, line: 215, column: 13)
!497 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 14, atomRank: 2)
!498 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 14, atomRank: 1)
!499 = !DILocation(line: 216, column: 18, scope: !500)
!500 = distinct !DILexicalBlock(scope: !501, file: !26, line: 216, column: 17)
!501 = distinct !DILexicalBlock(scope: !496, file: !26, line: 215, column: 29)
!502 = !DILocation(line: 216, column: 36, scope: !500)
!503 = !DILocation(line: 216, column: 42, scope: !500)
!504 = !DILocation(line: 216, column: 42, scope: !500, atomGroup: 15, atomRank: 2)
!505 = !DILocation(line: 216, column: 17, scope: !500, atomGroup: 15, atomRank: 1)
!506 = !DILocation(line: 219, column: 22, scope: !501)
!507 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 17, atomRank: 2)
!508 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 17, atomRank: 1)
!509 = !DILocation(line: 220, column: 44, scope: !501)
!510 = !DILocation(line: 220, column: 40, scope: !501)
!511 = !DILocation(line: 220, column: 39, scope: !501)
!512 = !DILocation(line: 220, column: 25, scope: !501, atomGroup: 18, atomRank: 2)
!513 = !DILocation(line: 220, column: 18, scope: !501)
!514 = !DILocation(line: 220, column: 23, scope: !501, atomGroup: 18, atomRank: 1)
!515 = !DILocation(line: 221, column: 44, scope: !501)
!516 = !DILocation(line: 221, column: 40, scope: !501)
!517 = !DILocation(line: 221, column: 39, scope: !501)
!518 = !DILocation(line: 221, column: 25, scope: !501, atomGroup: 19, atomRank: 2)
!519 = !DILocation(line: 222, column: 9, scope: !501)
!520 = !DILocation(line: 223, column: 18, scope: !521)
!521 = distinct !DILexicalBlock(scope: !496, file: !26, line: 222, column: 16)
!522 = !DILocation(line: 223, column: 23, scope: !521, atomGroup: 20, atomRank: 1)
!523 = !DILocation(line: 0, scope: !496)
!524 = !DILocation(line: 199, column: 42, scope: !481, atomGroup: 266, atomRank: 2)
!525 = !DILocation(line: 207, column: 31, scope: !494)
!526 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 274, atomRank: 2)
!527 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 274, atomRank: 1)
!528 = !DILocation(line: 216, column: 42, scope: !500, atomGroup: 275, atomRank: 2)
!529 = !DILocation(line: 216, column: 17, scope: !500, atomGroup: 275, atomRank: 1)
!530 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 276, atomRank: 2)
!531 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 276, atomRank: 1)
!532 = !DILocation(line: 220, column: 25, scope: !501, atomGroup: 277, atomRank: 2)
!533 = !DILocation(line: 220, column: 23, scope: !501, atomGroup: 277, atomRank: 1)
!534 = !DILocation(line: 221, column: 25, scope: !501, atomGroup: 278, atomRank: 2)
!535 = !DILocation(line: 223, column: 23, scope: !521, atomGroup: 279, atomRank: 1)
!536 = !DILocation(line: 199, column: 42, scope: !481, atomGroup: 284, atomRank: 2)
!537 = !DILocation(line: 210, column: 31, scope: !494)
!538 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 292, atomRank: 2)
!539 = !DILocation(line: 215, column: 23, scope: !496, atomGroup: 292, atomRank: 1)
!540 = !DILocation(line: 216, column: 42, scope: !500, atomGroup: 293, atomRank: 2)
!541 = !DILocation(line: 216, column: 17, scope: !500, atomGroup: 293, atomRank: 1)
!542 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 294, atomRank: 2)
!543 = !DILocation(line: 219, column: 22, scope: !501, atomGroup: 294, atomRank: 1)
!544 = !DILocation(line: 220, column: 25, scope: !501, atomGroup: 295, atomRank: 2)
!545 = !DILocation(line: 220, column: 23, scope: !501, atomGroup: 295, atomRank: 1)
!546 = !DILocation(line: 221, column: 25, scope: !501, atomGroup: 296, atomRank: 2)
!547 = !DILocation(line: 223, column: 23, scope: !521, atomGroup: 297, atomRank: 1)
!548 = !DILocation(line: 227, column: 11, scope: !549)
!549 = distinct !DILexicalBlock(scope: !476, file: !26, line: 227, column: 9)
!550 = !DILocation(line: 227, column: 29, scope: !549)
!551 = !DILocation(line: 227, column: 35, scope: !549)
!552 = !DILocation(line: 227, column: 35, scope: !549, atomGroup: 24, atomRank: 2)
!553 = !DILocation(line: 227, column: 9, scope: !549, atomGroup: 24, atomRank: 1)
!554 = !DILocation(line: 228, column: 20, scope: !555)
!555 = distinct !DILexicalBlock(scope: !549, file: !26, line: 227, column: 45)
!556 = !DILocation(line: 228, column: 31, scope: !555)
!557 = !DILocation(line: 228, column: 19, scope: !555)
!558 = !DILocation(line: 228, column: 9, scope: !555)
!559 = !DILocation(line: 229, column: 13, scope: !560)
!560 = distinct !DILexicalBlock(scope: !555, file: !26, line: 229, column: 13)
!561 = !DILocation(line: 229, column: 24, scope: !560)
!562 = !DILocation(line: 229, column: 46, scope: !560)
!563 = !DILocation(line: 229, column: 35, scope: !560)
!564 = !DILocation(line: 229, column: 33, scope: !560, atomGroup: 25, atomRank: 2)
!565 = !DILocation(line: 229, column: 33, scope: !560, atomGroup: 25, atomRank: 1)
!566 = !DILocation(line: 230, column: 64, scope: !567)
!567 = distinct !DILexicalBlock(scope: !568, file: !26, line: 230, column: 17)
!568 = distinct !DILexicalBlock(scope: !560, file: !26, line: 229, column: 61)
!569 = !DILocation(line: 230, column: 37, scope: !567, atomGroup: 26, atomRank: 2)
!570 = !DILocation(line: 230, column: 37, scope: !567, atomGroup: 26, atomRank: 1)
!571 = !DILocation(line: 231, column: 57, scope: !572)
!572 = distinct !DILexicalBlock(scope: !567, file: !26, line: 230, column: 73)
!573 = !DILocation(line: 231, column: 46, scope: !572)
!574 = !DILocation(line: 231, column: 45, scope: !572, atomGroup: 28, atomRank: 1)
!575 = !DILocation(line: 231, column: 42, scope: !572, atomGroup: 27, atomRank: 1)
!576 = !DILocation(line: 232, column: 13, scope: !572)
!577 = !DILocation(line: 232, column: 71, scope: !578)
!578 = distinct !DILexicalBlock(scope: !567, file: !26, line: 232, column: 24)
!579 = !DILocation(line: 232, column: 44, scope: !578, atomGroup: 29, atomRank: 2)
!580 = !DILocation(line: 232, column: 44, scope: !578, atomGroup: 29, atomRank: 1)
!581 = !DILocation(line: 233, column: 57, scope: !582)
!582 = distinct !DILexicalBlock(scope: !578, file: !26, line: 232, column: 80)
!583 = !DILocation(line: 233, column: 46, scope: !582)
!584 = !DILocation(line: 233, column: 45, scope: !582, atomGroup: 31, atomRank: 1)
!585 = !DILocation(line: 233, column: 42, scope: !582, atomGroup: 30, atomRank: 1)
!586 = !DILocation(line: 234, column: 13, scope: !582)
!587 = !DILocation(line: 234, column: 71, scope: !588)
!588 = distinct !DILexicalBlock(scope: !578, file: !26, line: 234, column: 24)
!589 = !DILocation(line: 234, column: 44, scope: !588, atomGroup: 32, atomRank: 2)
!590 = !DILocation(line: 234, column: 44, scope: !588, atomGroup: 32, atomRank: 1)
!591 = !DILocation(line: 235, column: 57, scope: !592)
!592 = distinct !DILexicalBlock(scope: !588, file: !26, line: 234, column: 79)
!593 = !DILocation(line: 235, column: 46, scope: !592)
!594 = !DILocation(line: 235, column: 45, scope: !592, atomGroup: 34, atomRank: 1)
!595 = !DILocation(line: 235, column: 42, scope: !592, atomGroup: 33, atomRank: 1)
!596 = !DILocation(line: 236, column: 13, scope: !592)
!597 = !DILocation(line: 237, column: 17, scope: !598)
!598 = distinct !DILexicalBlock(scope: !568, file: !26, line: 237, column: 17)
!599 = !DILocation(line: 237, column: 28, scope: !598)
!600 = !DILocation(line: 237, column: 42, scope: !598, atomGroup: 35, atomRank: 2)
!601 = !DILocation(line: 237, column: 50, scope: !598, atomGroup: 35, atomRank: 1)
!602 = !DILocation(line: 237, column: 78, scope: !598)
!603 = !DILocation(line: 237, column: 86, scope: !598, atomGroup: 36, atomRank: 2)
!604 = !DILocation(line: 237, column: 90, scope: !598, atomGroup: 36, atomRank: 1)
!605 = !DILocation(line: 238, column: 64, scope: !598)
!606 = !DILocation(line: 238, column: 53, scope: !598)
!607 = !DILocation(line: 238, column: 50, scope: !598, atomGroup: 37, atomRank: 2)
!608 = !DILocation(line: 237, column: 90, scope: !598, atomGroup: 37, atomRank: 1)
!609 = !DILocation(line: 239, column: 40, scope: !610)
!610 = distinct !DILexicalBlock(scope: !598, file: !26, line: 238, column: 79)
!611 = !DILocation(line: 239, column: 29, scope: !610)
!612 = !DILocation(line: 239, column: 28, scope: !610)
!613 = !DILocation(line: 239, column: 17, scope: !610)
!614 = !DILocation(line: 241, column: 41, scope: !568)
!615 = !DILocation(line: 241, column: 38, scope: !568)
!616 = !DILocation(line: 240, column: 13, scope: !610)
!617 = !DILocation(line: 241, column: 52, scope: !568)
!618 = !DILocation(line: 241, column: 24, scope: !568)
!619 = !DILocation(line: 241, column: 13, scope: !568)
!620 = !DILocation(line: 241, column: 38, scope: !568, atomGroup: 38, atomRank: 2)
!621 = !DILocation(line: 241, column: 38, scope: !568, atomGroup: 38, atomRank: 1)
!622 = !DILocation(line: 242, column: 17, scope: !623)
!623 = distinct !DILexicalBlock(scope: !568, file: !26, line: 242, column: 17)
!624 = !DILocation(line: 242, column: 28, scope: !623)
!625 = !DILocation(line: 242, column: 55, scope: !623)
!626 = !DILocation(line: 242, column: 44, scope: !623)
!627 = !DILocation(line: 242, column: 42, scope: !623, atomGroup: 39, atomRank: 2)
!628 = !DILocation(line: 242, column: 42, scope: !623, atomGroup: 39, atomRank: 1)
!629 = !DILocation(line: 243, column: 42, scope: !630, atomGroup: 40, atomRank: 1)
!630 = distinct !DILexicalBlock(scope: !623, file: !26, line: 242, column: 65)
!631 = !DILocation(line: 244, column: 13, scope: !630)
!632 = !DILocation(line: 246, column: 38, scope: !633, atomGroup: 41, atomRank: 1)
!633 = distinct !DILexicalBlock(scope: !560, file: !26, line: 245, column: 16)
!634 = !DILocation(line: 247, column: 13, scope: !633)
!635 = !DILocation(line: 247, column: 24, scope: !633)
!636 = !DILocation(line: 247, column: 38, scope: !633, atomGroup: 42, atomRank: 1)
!637 = !DILocation(line: 250, column: 1, scope: !476, atomGroup: 43, atomRank: 1)
!638 = !DISubprogram(name: "Rand_IntRange", scope: !639, file: !639, line: 12, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DIFile(filename: "include/sys/randf.h", directory: "/tmp/bulma-ref")
!640 = !DISubroutineType(types: !641)
!641 = !{!8, !8, !8}
!642 = !DISubprogram(name: "Ramp_Start", scope: !68, file: !68, line: 40, type: !643, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = !DISubroutineType(types: !644)
!644 = !{null, !443, !10, !10, !10}
!645 = distinct !DISubprogram(name: "HudGauge_UpdateAura", scope: !26, file: !26, line: 283, type: !149, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !646, keyInstructions: true)
!646 = !{!647, !648, !652, !653, !654, !655}
!647 = !DILocalVariable(name: "ofs", scope: !645, file: !26, line: 284, type: !319)
!648 = !DILocalVariable(name: "tbl", scope: !645, file: !26, line: 285, type: !649)
!649 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 640, elements: !650)
!650 = !{!651, !91}
!651 = !DISubrange(count: 10)
!652 = !DILocalVariable(name: "n", scope: !645, file: !26, line: 290, type: !8)
!653 = !DILocalVariable(name: "i", scope: !645, file: !26, line: 291, type: !8)
!654 = !DILocalVariable(name: "spr", scope: !645, file: !26, line: 292, type: !158)
!655 = !DILocalVariable(name: "ramp", scope: !645, file: !26, line: 293, type: !451)
!656 = !DILocation(line: 295, column: 30, scope: !657)
!657 = distinct !DILexicalBlock(scope: !645, file: !26, line: 295, column: 9)
!658 = !DILocation(line: 295, column: 42, scope: !657, atomGroup: 2, atomRank: 2)
!659 = !DILocation(line: 295, column: 30, scope: !657, atomGroup: 2, atomRank: 1)
!660 = !DILocation(line: 295, column: 79, scope: !657)
!661 = !DILocation(line: 295, column: 90, scope: !657)
!662 = !DILocation(line: 295, column: 63, scope: !657)
!663 = !DILocation(line: 295, column: 9, scope: !657)
!664 = !DILocation(line: 295, column: 9, scope: !657, atomGroup: 3, atomRank: 2)
!665 = !DILocation(line: 295, column: 98, scope: !657, atomGroup: 3, atomRank: 1)
!666 = !DILocation(line: 295, column: 124, scope: !657)
!667 = !DILocation(line: 295, column: 136, scope: !657, atomGroup: 4, atomRank: 2)
!668 = !DILocation(line: 295, column: 124, scope: !657, atomGroup: 4, atomRank: 1)
!669 = !DILocation(line: 295, column: 173, scope: !657)
!670 = !DILocation(line: 295, column: 184, scope: !657)
!671 = !DILocation(line: 295, column: 157, scope: !657)
!672 = !DILocation(line: 295, column: 102, scope: !657)
!673 = !DILocation(line: 295, column: 102, scope: !657, atomGroup: 5, atomRank: 2)
!674 = !DILocation(line: 295, column: 98, scope: !657, atomGroup: 5, atomRank: 1)
!675 = !DILocation(line: 296, column: 9, scope: !676)
!676 = distinct !DILexicalBlock(scope: !657, file: !26, line: 295, column: 193)
!677 = !DILocation(line: 296, column: 20, scope: !676)
!678 = !DILocation(line: 296, column: 41, scope: !676)
!679 = !DILocation(line: 296, column: 47, scope: !676)
!680 = !DILocation(line: 296, column: 47, scope: !676, atomGroup: 6, atomRank: 2)
!681 = !DILocation(line: 296, column: 47, scope: !676, atomGroup: 6, atomRank: 1)
!682 = !DILocation(line: 297, column: 13, scope: !683)
!683 = distinct !DILexicalBlock(scope: !676, file: !26, line: 297, column: 13)
!684 = !DILocation(line: 297, column: 24, scope: !683)
!685 = !DILocation(line: 297, column: 45, scope: !683)
!686 = !DILocation(line: 297, column: 51, scope: !683, atomGroup: 7, atomRank: 2)
!687 = !DILocation(line: 297, column: 51, scope: !683, atomGroup: 7, atomRank: 1)
!688 = !DILocation(line: 298, column: 51, scope: !689, atomGroup: 8, atomRank: 1)
!689 = distinct !DILexicalBlock(scope: !683, file: !26, line: 297, column: 59)
!690 = !DILocation(line: 299, column: 9, scope: !689)
!691 = !DILocation(line: 301, column: 9, scope: !692)
!692 = distinct !DILexicalBlock(scope: !657, file: !26, line: 300, column: 12)
!693 = !DILocation(line: 301, column: 20, scope: !692)
!694 = !DILocation(line: 301, column: 41, scope: !692)
!695 = !DILocation(line: 301, column: 47, scope: !692)
!696 = !DILocation(line: 301, column: 47, scope: !692, atomGroup: 9, atomRank: 2)
!697 = !DILocation(line: 301, column: 47, scope: !692, atomGroup: 9, atomRank: 1)
!698 = !DILocation(line: 302, column: 13, scope: !699)
!699 = distinct !DILexicalBlock(scope: !692, file: !26, line: 302, column: 13)
!700 = !DILocation(line: 302, column: 24, scope: !699)
!701 = !DILocation(line: 302, column: 45, scope: !699)
!702 = !DILocation(line: 302, column: 51, scope: !699, atomGroup: 10, atomRank: 2)
!703 = !DILocation(line: 302, column: 51, scope: !699, atomGroup: 10, atomRank: 1)
!704 = !DILocation(line: 303, column: 51, scope: !705, atomGroup: 11, atomRank: 1)
!705 = distinct !DILexicalBlock(scope: !699, file: !26, line: 302, column: 56)
!706 = !DILocation(line: 304, column: 9, scope: !705)
!707 = !DILocation(line: 306, column: 5, scope: !645)
!708 = !DILocation(line: 0, scope: !645)
!709 = !DILocation(line: 307, column: 16, scope: !710)
!710 = distinct !DILexicalBlock(scope: !711, file: !26, line: 306, column: 30)
!711 = distinct !DILexicalBlock(scope: !645, file: !26, line: 306, column: 5)
!712 = !DILocation(line: 307, column: 27, scope: !710)
!713 = !DILocation(line: 307, column: 16, scope: !710, atomGroup: 15, atomRank: 2)
!714 = !DILocation(line: 309, column: 15, scope: !715)
!715 = distinct !DILexicalBlock(scope: !710, file: !26, line: 309, column: 13)
!716 = !DILocation(line: 309, column: 33, scope: !715)
!717 = !DILocation(line: 309, column: 39, scope: !715)
!718 = !DILocation(line: 309, column: 39, scope: !715, atomGroup: 17, atomRank: 2)
!719 = !DILocation(line: 309, column: 13, scope: !715, atomGroup: 17, atomRank: 1)
!720 = !DILocation(line: 315, column: 22, scope: !710, atomGroup: 23, atomRank: 2)
!721 = !DILocation(line: 310, column: 13, scope: !722)
!722 = distinct !DILexicalBlock(scope: !715, file: !26, line: 309, column: 49)
!723 = !DILocation(line: 311, column: 21, scope: !724, atomGroup: 18, atomRank: 2)
!724 = distinct !DILexicalBlock(scope: !722, file: !26, line: 310, column: 16)
!725 = !DILocation(line: 312, column: 22, scope: !722)
!726 = !DILocation(line: 312, column: 35, scope: !722)
!727 = !DILocation(line: 312, column: 32, scope: !722, atomGroup: 19, atomRank: 2)
!728 = !DILocation(line: 312, column: 46, scope: !722, atomGroup: 19, atomRank: 1)
!729 = !DILocation(line: 312, column: 49, scope: !722)
!730 = !DILocation(line: 312, column: 62, scope: !722)
!731 = !DILocation(line: 312, column: 59, scope: !722, atomGroup: 20, atomRank: 2)
!732 = !DILocation(line: 312, column: 73, scope: !722, atomGroup: 20, atomRank: 1)
!733 = !DILocation(line: 312, column: 76, scope: !722)
!734 = !DILocation(line: 312, column: 89, scope: !722)
!735 = !DILocation(line: 312, column: 86, scope: !722, atomGroup: 21, atomRank: 2)
!736 = !DILocation(line: 312, column: 100, scope: !722, atomGroup: 21, atomRank: 1)
!737 = !DILocation(line: 313, column: 22, scope: !722)
!738 = !DILocation(line: 313, column: 35, scope: !722)
!739 = !DILocation(line: 313, column: 32, scope: !722)
!740 = !DILocation(line: 312, column: 13, scope: !724, atomGroup: 22, atomRank: 1)
!741 = distinct !{!741, !721, !742}
!742 = !DILocation(line: 313, column: 45, scope: !722)
!743 = !DILocation(line: 315, column: 22, scope: !710)
!744 = !DILocation(line: 315, column: 14, scope: !710)
!745 = !DILocation(line: 315, column: 20, scope: !710, atomGroup: 23, atomRank: 1)
!746 = !DILocation(line: 316, column: 22, scope: !710)
!747 = !DILocation(line: 316, column: 22, scope: !710, atomGroup: 24, atomRank: 2)
!748 = !DILocation(line: 316, column: 9, scope: !710)
!749 = !DILocation(line: 316, column: 20, scope: !710, atomGroup: 24, atomRank: 1)
!750 = !DILocation(line: 317, column: 22, scope: !710)
!751 = !DILocation(line: 317, column: 22, scope: !710, atomGroup: 25, atomRank: 2)
!752 = !DILocation(line: 317, column: 9, scope: !710)
!753 = !DILocation(line: 317, column: 20, scope: !710, atomGroup: 25, atomRank: 1)
!754 = !DILocation(line: 318, column: 22, scope: !710)
!755 = !DILocation(line: 318, column: 22, scope: !710, atomGroup: 26, atomRank: 2)
!756 = !DILocation(line: 318, column: 9, scope: !710)
!757 = !DILocation(line: 318, column: 20, scope: !710, atomGroup: 26, atomRank: 1)
!758 = !DILocation(line: 319, column: 14, scope: !759)
!759 = distinct !DILexicalBlock(scope: !710, file: !26, line: 319, column: 13)
!760 = !DILocation(line: 319, column: 32, scope: !759)
!761 = !DILocation(line: 319, column: 38, scope: !759)
!762 = !DILocation(line: 319, column: 38, scope: !759, atomGroup: 27, atomRank: 2)
!763 = !DILocation(line: 319, column: 13, scope: !759, atomGroup: 27, atomRank: 1)
!764 = !DILocation(line: 323, column: 22, scope: !765, atomGroup: 30, atomRank: 2)
!765 = distinct !DILexicalBlock(scope: !759, file: !26, line: 322, column: 16)
!766 = !DILocation(line: 324, column: 22, scope: !765)
!767 = !DILocation(line: 324, column: 43, scope: !765, atomGroup: 31, atomRank: 2)
!768 = !DILocation(line: 0, scope: !759)
!769 = !DILocation(line: 326, column: 27, scope: !710)
!770 = !DILocation(line: 326, column: 9, scope: !710)
!771 = !DILocation(line: 327, column: 32, scope: !710)
!772 = !DILocation(line: 327, column: 37, scope: !710)
!773 = !DILocation(line: 327, column: 42, scope: !710)
!774 = !DILocation(line: 327, column: 55, scope: !710)
!775 = !DILocation(line: 327, column: 60, scope: !710)
!776 = !DILocation(line: 327, column: 65, scope: !710)
!777 = !DILocation(line: 327, column: 9, scope: !710)
!778 = !DILocation(line: 328, column: 55, scope: !710)
!779 = !DILocation(line: 328, column: 66, scope: !710)
!780 = !DILocation(line: 328, column: 87, scope: !710)
!781 = !DILocation(line: 328, column: 51, scope: !710)
!782 = !DILocation(line: 328, column: 9, scope: !710)
!783 = !DILocation(line: 306, column: 26, scope: !711, atomGroup: 32, atomRank: 2)
!784 = !DILocation(line: 306, column: 19, scope: !711, atomGroup: 13, atomRank: 1)
!785 = !DILocation(line: 306, column: 5, scope: !645, atomGroup: 14, atomRank: 1)
!786 = distinct !{!786, !707, !787}
!787 = !DILocation(line: 329, column: 5, scope: !645)
!788 = !DILocation(line: 330, column: 12, scope: !645)
!789 = !DILocation(line: 330, column: 23, scope: !645)
!790 = !DILocation(line: 330, column: 12, scope: !645, atomGroup: 34, atomRank: 2)
!791 = !DILocation(line: 331, column: 25, scope: !645)
!792 = !DILocation(line: 331, column: 63, scope: !645)
!793 = !DILocation(line: 331, column: 84, scope: !645)
!794 = !DILocation(line: 331, column: 52, scope: !645)
!795 = !DILocation(line: 331, column: 47, scope: !645)
!796 = !DILocation(line: 331, column: 90, scope: !645)
!797 = !DILocation(line: 331, column: 106, scope: !645)
!798 = !DILocation(line: 331, column: 42, scope: !645)
!799 = !DILocation(line: 331, column: 5, scope: !645)
!800 = !DILocation(line: 332, column: 5, scope: !645)
!801 = !DILocation(line: 333, column: 13, scope: !645)
!802 = !DILocation(line: 333, column: 24, scope: !645)
!803 = !DILocation(line: 333, column: 46, scope: !645)
!804 = !DILocation(line: 333, column: 13, scope: !645, atomGroup: 35, atomRank: 2)
!805 = !DILocation(line: 334, column: 20, scope: !806)
!806 = distinct !DILexicalBlock(scope: !645, file: !26, line: 334, column: 9)
!807 = !DILocation(line: 334, column: 9, scope: !806)
!808 = !DILocation(line: 334, column: 40, scope: !806, atomGroup: 36, atomRank: 2)
!809 = !DILocation(line: 334, column: 49, scope: !806, atomGroup: 36, atomRank: 1)
!810 = !DILocation(line: 334, column: 53, scope: !806)
!811 = !DILocation(line: 334, column: 53, scope: !806, atomGroup: 37, atomRank: 2)
!812 = !DILocation(line: 334, column: 49, scope: !806, atomGroup: 37, atomRank: 1)
!813 = !DILocation(line: 335, column: 15, scope: !814)
!814 = distinct !DILexicalBlock(scope: !815, file: !26, line: 335, column: 13)
!815 = distinct !DILexicalBlock(scope: !806, file: !26, line: 334, column: 92)
!816 = !DILocation(line: 335, column: 33, scope: !814)
!817 = !DILocation(line: 335, column: 39, scope: !814)
!818 = !DILocation(line: 335, column: 39, scope: !814, atomGroup: 38, atomRank: 2)
!819 = !DILocation(line: 335, column: 48, scope: !814, atomGroup: 38, atomRank: 1)
!820 = !DILocation(line: 335, column: 61, scope: !814)
!821 = !DILocation(line: 335, column: 51, scope: !814)
!822 = !DILocation(line: 335, column: 51, scope: !814, atomGroup: 39, atomRank: 2)
!823 = !DILocation(line: 335, column: 48, scope: !814, atomGroup: 39, atomRank: 1)
!824 = !DILocation(line: 336, column: 23, scope: !825)
!825 = distinct !DILexicalBlock(scope: !826, file: !26, line: 336, column: 17)
!826 = distinct !DILexicalBlock(scope: !814, file: !26, line: 335, column: 68)
!827 = !DILocation(line: 336, column: 29, scope: !825, atomGroup: 40, atomRank: 2)
!828 = !DILocation(line: 336, column: 29, scope: !825, atomGroup: 40, atomRank: 1)
!829 = !DILocation(line: 337, column: 17, scope: !830)
!830 = distinct !DILexicalBlock(scope: !825, file: !26, line: 336, column: 40)
!831 = !DILocation(line: 338, column: 13, scope: !830)
!832 = !DILocation(line: 339, column: 17, scope: !833)
!833 = distinct !DILexicalBlock(scope: !825, file: !26, line: 338, column: 20)
!834 = !DILocation(line: 343, column: 15, scope: !835)
!835 = distinct !DILexicalBlock(scope: !836, file: !26, line: 343, column: 13)
!836 = distinct !DILexicalBlock(scope: !806, file: !26, line: 342, column: 12)
!837 = !DILocation(line: 343, column: 33, scope: !835)
!838 = !DILocation(line: 343, column: 39, scope: !835)
!839 = !DILocation(line: 343, column: 39, scope: !835, atomGroup: 41, atomRank: 2)
!840 = !DILocation(line: 343, column: 48, scope: !835, atomGroup: 41, atomRank: 1)
!841 = !DILocation(line: 343, column: 61, scope: !835)
!842 = !DILocation(line: 343, column: 51, scope: !835)
!843 = !DILocation(line: 343, column: 51, scope: !835, atomGroup: 42, atomRank: 2)
!844 = !DILocation(line: 343, column: 67, scope: !835, atomGroup: 42, atomRank: 1)
!845 = !DILocation(line: 343, column: 76, scope: !835)
!846 = !DILocation(line: 343, column: 82, scope: !835, atomGroup: 43, atomRank: 2)
!847 = !DILocation(line: 343, column: 67, scope: !835, atomGroup: 43, atomRank: 1)
!848 = !DILocation(line: 344, column: 13, scope: !849)
!849 = distinct !DILexicalBlock(scope: !835, file: !26, line: 343, column: 100)
!850 = !DILocation(line: 345, column: 9, scope: !849)
!851 = !DILocation(line: 347, column: 12, scope: !645)
!852 = !DILocation(line: 347, column: 23, scope: !645)
!853 = !DILocation(line: 347, column: 12, scope: !645, atomGroup: 44, atomRank: 2)
!854 = !DILocation(line: 348, column: 25, scope: !645)
!855 = !DILocation(line: 348, column: 53, scope: !645)
!856 = !DILocation(line: 348, column: 59, scope: !645)
!857 = !DILocation(line: 348, column: 42, scope: !645)
!858 = !DILocation(line: 348, column: 5, scope: !645)
!859 = !DILocation(line: 349, column: 5, scope: !645)
!860 = !DILocation(line: 350, column: 1, scope: !645, atomGroup: 45, atomRank: 1)
!861 = !DISubprogram(name: "BtlSide_IsPoweredUp", scope: !26, file: !26, line: 141, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!862 = !DISubroutineType(types: !863)
!863 = !{!8, !8}
!864 = !DISubprogram(name: "Port_HudFighter", scope: !26, file: !26, line: 15, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!865 = !DISubprogram(name: "BtlCtrl_IsActiveDead", scope: !26, file: !26, line: 142, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!866 = !DISubprogram(name: "HudSprite_SetRect", scope: !26, file: !26, line: 110, type: !227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubprogram(name: "HudSprite_Move", scope: !26, file: !26, line: 113, type: !868, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!868 = !DISubroutineType(types: !869)
!869 = !{null, !229, !8, !8}
!870 = !DISubprogram(name: "HudSprite_InitPlain", scope: !26, file: !26, line: 112, type: !227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = distinct !DISubprogram(name: "HudGauge_UpdateKi", scope: !26, file: !26, line: 358, type: !149, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !872, keyInstructions: true)
!872 = !{!873, !874, !875, !876, !877, !878, !879}
!873 = !DILocalVariable(name: "shown", scope: !871, file: !26, line: 359, type: !8)
!874 = !DILocalVariable(name: "ki", scope: !871, file: !26, line: 360, type: !8)
!875 = !DILocalVariable(name: "extra", scope: !871, file: !26, line: 361, type: !8)
!876 = !DILocalVariable(name: "i", scope: !871, file: !26, line: 362, type: !8)
!877 = !DILocalVariable(name: "lo", scope: !871, file: !26, line: 363, type: !8)
!878 = !DILocalVariable(name: "n", scope: !871, file: !26, line: 364, type: !8)
!879 = !DILocalVariable(name: "spr", scope: !871, file: !26, line: 365, type: !158)
!880 = !DILocation(line: 359, column: 17, scope: !871)
!881 = !DILocation(line: 359, column: 28, scope: !871)
!882 = !DILocation(line: 359, column: 47, scope: !871)
!883 = !DILocation(line: 359, column: 17, scope: !871, atomGroup: 1, atomRank: 2)
!884 = !DILocation(line: 0, scope: !871)
!885 = !DILocation(line: 360, column: 25, scope: !871)
!886 = !DILocation(line: 360, column: 14, scope: !871)
!887 = !DILocation(line: 360, column: 14, scope: !871, atomGroup: 2, atomRank: 2)
!888 = !DILocation(line: 361, column: 28, scope: !871)
!889 = !DILocation(line: 361, column: 17, scope: !871)
!890 = !DILocation(line: 361, column: 17, scope: !871, atomGroup: 3, atomRank: 2)
!891 = !DILocation(line: 367, column: 20, scope: !892)
!892 = distinct !DILexicalBlock(scope: !871, file: !26, line: 367, column: 9)
!893 = !DILocation(line: 367, column: 12, scope: !892, atomGroup: 4, atomRank: 2)
!894 = !DILocation(line: 367, column: 12, scope: !892, atomGroup: 4, atomRank: 1)
!895 = !DILocation(line: 368, column: 60, scope: !896)
!896 = distinct !DILexicalBlock(scope: !892, file: !26, line: 367, column: 29)
!897 = !DILocation(line: 368, column: 49, scope: !896)
!898 = !DILocation(line: 368, column: 48, scope: !896, atomGroup: 6, atomRank: 1)
!899 = !DILocation(line: 368, column: 45, scope: !896, atomGroup: 5, atomRank: 1)
!900 = !DILocation(line: 369, column: 5, scope: !896)
!901 = !DILocation(line: 369, column: 27, scope: !902)
!902 = distinct !DILexicalBlock(scope: !892, file: !26, line: 369, column: 16)
!903 = !DILocation(line: 369, column: 19, scope: !902, atomGroup: 7, atomRank: 2)
!904 = !DILocation(line: 0, scope: !902)
!905 = !DILocation(line: 369, column: 19, scope: !902, atomGroup: 7, atomRank: 1)
!906 = !DILocation(line: 370, column: 48, scope: !907, atomGroup: 9, atomRank: 1)
!907 = distinct !DILexicalBlock(scope: !902, file: !26, line: 369, column: 36)
!908 = !DILocation(line: 370, column: 45, scope: !907, atomGroup: 8, atomRank: 1)
!909 = !DILocation(line: 371, column: 5, scope: !907)
!910 = !DILocation(line: 372, column: 48, scope: !911, atomGroup: 11, atomRank: 1)
!911 = distinct !DILexicalBlock(scope: !902, file: !26, line: 371, column: 12)
!912 = !DILocation(line: 372, column: 45, scope: !911, atomGroup: 10, atomRank: 1)
!913 = !DILocation(line: 374, column: 11, scope: !914)
!914 = distinct !DILexicalBlock(scope: !871, file: !26, line: 374, column: 9)
!915 = !DILocation(line: 374, column: 29, scope: !914)
!916 = !DILocation(line: 374, column: 35, scope: !914)
!917 = !DILocation(line: 374, column: 35, scope: !914, atomGroup: 12, atomRank: 2)
!918 = !DILocation(line: 377, column: 15, scope: !919)
!919 = distinct !DILexicalBlock(scope: !871, file: !26, line: 377, column: 9)
!920 = !DILocation(line: 374, column: 44, scope: !914, atomGroup: 12, atomRank: 1)
!921 = !DILocation(line: 374, column: 63, scope: !914)
!922 = !DILocation(line: 374, column: 82, scope: !914)
!923 = !DILocation(line: 374, column: 52, scope: !914)
!924 = !DILocation(line: 374, column: 50, scope: !914, atomGroup: 13, atomRank: 2)
!925 = !DILocation(line: 374, column: 44, scope: !914, atomGroup: 13, atomRank: 1)
!926 = !DILocation(line: 375, column: 59, scope: !927)
!927 = distinct !DILexicalBlock(scope: !914, file: !26, line: 374, column: 89)
!928 = !DILocation(line: 375, column: 48, scope: !927)
!929 = !DILocation(line: 375, column: 45, scope: !927, atomGroup: 14, atomRank: 2)
!930 = !DILocation(line: 375, column: 45, scope: !927, atomGroup: 14, atomRank: 1)
!931 = !DILocation(line: 376, column: 5, scope: !927)
!932 = !DILocation(line: 377, column: 26, scope: !919)
!933 = !DILocation(line: 377, column: 45, scope: !919)
!934 = !DILocation(line: 377, column: 12, scope: !919, atomGroup: 15, atomRank: 2)
!935 = !DILocation(line: 377, column: 12, scope: !919, atomGroup: 15, atomRank: 1)
!936 = !DILocation(line: 378, column: 45, scope: !937, atomGroup: 16, atomRank: 1)
!937 = distinct !DILexicalBlock(scope: !919, file: !26, line: 377, column: 52)
!938 = !DILocation(line: 379, column: 9, scope: !937)
!939 = !DILocation(line: 379, column: 20, scope: !937)
!940 = !DILocation(line: 379, column: 39, scope: !937)
!941 = !DILocation(line: 379, column: 45, scope: !937, atomGroup: 17, atomRank: 1)
!942 = !DILocation(line: 381, column: 13, scope: !871)
!943 = !DILocation(line: 381, column: 43, scope: !871)
!944 = !DILocation(line: 381, column: 13, scope: !871, atomGroup: 18, atomRank: 2)
!945 = !DILocation(line: 380, column: 5, scope: !937)
!946 = !DILocation(line: 382, column: 5, scope: !871, atomGroup: 305, atomRank: 1)
!947 = !DILocation(line: 383, column: 16, scope: !948)
!948 = distinct !DILexicalBlock(scope: !949, file: !26, line: 382, column: 29)
!949 = distinct !DILexicalBlock(scope: !871, file: !26, line: 382, column: 5)
!950 = !DILocation(line: 383, column: 27, scope: !948)
!951 = !DILocation(line: 383, column: 16, scope: !948, atomGroup: 22, atomRank: 2)
!952 = !DILocation(line: 384, column: 24, scope: !953)
!953 = distinct !DILexicalBlock(scope: !948, file: !26, line: 384, column: 13)
!954 = !DILocation(line: 384, column: 32, scope: !953)
!955 = !DILocation(line: 384, column: 19, scope: !953, atomGroup: 23, atomRank: 2)
!956 = !DILocation(line: 384, column: 19, scope: !953, atomGroup: 23, atomRank: 1)
!957 = !DILocation(line: 385, column: 28, scope: !958)
!958 = distinct !DILexicalBlock(scope: !953, file: !26, line: 384, column: 41)
!959 = !DILocation(line: 385, column: 13, scope: !958)
!960 = !DILocation(line: 386, column: 13, scope: !958)
!961 = !DILocation(line: 387, column: 13, scope: !958)
!962 = !DILocation(line: 388, column: 9, scope: !958)
!963 = !DILocation(line: 388, column: 30, scope: !964, atomGroup: 24, atomRank: 2)
!964 = distinct !DILexicalBlock(scope: !953, file: !26, line: 388, column: 20)
!965 = !DILocation(line: 0, scope: !964)
!966 = !DILocation(line: 388, column: 30, scope: !964, atomGroup: 24, atomRank: 1)
!967 = !DILocation(line: 389, column: 13, scope: !968)
!968 = distinct !DILexicalBlock(scope: !964, file: !26, line: 388, column: 40)
!969 = !DILocation(line: 390, column: 9, scope: !968)
!970 = !DILocation(line: 392, column: 13, scope: !971)
!971 = distinct !DILexicalBlock(scope: !964, file: !26, line: 390, column: 16)
!972 = !DILocation(line: 393, column: 13, scope: !971)
!973 = !DILocation(line: 394, column: 13, scope: !971)
!974 = !DILocation(line: 396, column: 24, scope: !948)
!975 = !DILocation(line: 396, column: 31, scope: !948)
!976 = !DILocation(line: 396, column: 9, scope: !948)
!977 = !DILocation(line: 382, column: 25, scope: !949, atomGroup: 26, atomRank: 2)
!978 = !DILocation(line: 382, column: 19, scope: !949, atomGroup: 20, atomRank: 1)
!979 = !DILocation(line: 382, column: 5, scope: !871, atomGroup: 21, atomRank: 1)
!980 = distinct !{!980, !981, !982}
!981 = !DILocation(line: 382, column: 5, scope: !871)
!982 = !DILocation(line: 397, column: 5, scope: !871)
!983 = !DILocation(line: 399, column: 16, scope: !984)
!984 = distinct !DILexicalBlock(scope: !985, file: !26, line: 398, column: 29)
!985 = distinct !DILexicalBlock(scope: !871, file: !26, line: 398, column: 5)
!986 = !DILocation(line: 399, column: 27, scope: !984)
!987 = !DILocation(line: 399, column: 16, scope: !984, atomGroup: 31, atomRank: 2)
!988 = !DILocation(line: 400, column: 21, scope: !989)
!989 = distinct !DILexicalBlock(scope: !984, file: !26, line: 400, column: 13)
!990 = !DILocation(line: 400, column: 29, scope: !989)
!991 = !DILocation(line: 400, column: 16, scope: !989, atomGroup: 32, atomRank: 2)
!992 = !DILocation(line: 400, column: 16, scope: !989, atomGroup: 32, atomRank: 1)
!993 = !DILocation(line: 401, column: 28, scope: !994)
!994 = distinct !DILexicalBlock(scope: !989, file: !26, line: 400, column: 38)
!995 = !DILocation(line: 401, column: 13, scope: !994)
!996 = !DILocation(line: 402, column: 13, scope: !994)
!997 = !DILocation(line: 403, column: 13, scope: !994)
!998 = !DILocation(line: 404, column: 9, scope: !994)
!999 = !DILocation(line: 404, column: 30, scope: !1000, atomGroup: 33, atomRank: 2)
!1000 = distinct !DILexicalBlock(scope: !989, file: !26, line: 404, column: 20)
!1001 = !DILocation(line: 404, column: 30, scope: !1000, atomGroup: 33, atomRank: 1)
!1002 = !DILocation(line: 405, column: 28, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !1000, file: !26, line: 404, column: 37)
!1004 = !DILocation(line: 405, column: 13, scope: !1003)
!1005 = !DILocation(line: 406, column: 9, scope: !1003)
!1006 = !DILocation(line: 407, column: 20, scope: !1007, atomGroup: 34, atomRank: 2)
!1007 = distinct !DILexicalBlock(scope: !1000, file: !26, line: 406, column: 16)
!1008 = !DILocation(line: 408, column: 19, scope: !1007)
!1009 = !DILocation(line: 408, column: 24, scope: !1007, atomGroup: 35, atomRank: 2)
!1010 = !DILocation(line: 409, column: 28, scope: !1007)
!1011 = !DILocation(line: 409, column: 13, scope: !1007)
!1012 = !DILocation(line: 410, column: 49, scope: !1007)
!1013 = !DILocation(line: 410, column: 13, scope: !1007)
!1014 = !DILocation(line: 411, column: 51, scope: !1007)
!1015 = !DILocation(line: 411, column: 13, scope: !1007)
!1016 = !DILocation(line: 413, column: 24, scope: !984)
!1017 = !DILocation(line: 413, column: 31, scope: !984)
!1018 = !DILocation(line: 413, column: 9, scope: !984)
!1019 = !DILocation(line: 398, column: 25, scope: !985, atomGroup: 36, atomRank: 2)
!1020 = !DILocation(line: 398, column: 19, scope: !985, atomGroup: 29, atomRank: 1)
!1021 = !DILocation(line: 398, column: 5, scope: !871, atomGroup: 30, atomRank: 1)
!1022 = distinct !{!1022, !1023, !1024}
!1023 = !DILocation(line: 398, column: 5, scope: !871)
!1024 = !DILocation(line: 414, column: 5, scope: !871)
!1025 = !DILocation(line: 415, column: 20, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !871, file: !26, line: 415, column: 9)
!1027 = !DILocation(line: 415, column: 31, scope: !1026)
!1028 = !DILocation(line: 415, column: 57, scope: !1026)
!1029 = !DILocation(line: 415, column: 19, scope: !1026)
!1030 = !DILocation(line: 415, column: 9, scope: !1026)
!1031 = !DILocation(line: 415, column: 9, scope: !1026, atomGroup: 38, atomRank: 2)
!1032 = !DILocation(line: 415, column: 64, scope: !1026, atomGroup: 38, atomRank: 1)
!1033 = !DILocation(line: 416, column: 13, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !1035, file: !26, line: 416, column: 13)
!1035 = distinct !DILexicalBlock(scope: !1026, file: !26, line: 415, column: 79)
!1036 = !DILocation(line: 416, column: 24, scope: !1034)
!1037 = !DILocation(line: 416, column: 50, scope: !1034)
!1038 = !DILocation(line: 416, column: 56, scope: !1034)
!1039 = !DILocation(line: 416, column: 62, scope: !1034, atomGroup: 40, atomRank: 2)
!1040 = !DILocation(line: 0, scope: !1034)
!1041 = !DILocation(line: 416, column: 62, scope: !1034, atomGroup: 40, atomRank: 1)
!1042 = !DILocation(line: 417, column: 13, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !1034, file: !26, line: 416, column: 73)
!1044 = !DILocation(line: 418, column: 9, scope: !1043)
!1045 = !DILocation(line: 419, column: 13, scope: !1046)
!1046 = distinct !DILexicalBlock(scope: !1034, file: !26, line: 418, column: 16)
!1047 = !DILocation(line: 423, column: 5, scope: !871)
!1048 = !DILocation(line: 424, column: 16, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1050, file: !26, line: 423, column: 29)
!1050 = distinct !DILexicalBlock(scope: !871, file: !26, line: 423, column: 5)
!1051 = !DILocation(line: 424, column: 27, scope: !1049)
!1052 = !DILocation(line: 424, column: 16, scope: !1049, atomGroup: 45, atomRank: 2)
!1053 = !DILocation(line: 425, column: 28, scope: !1049)
!1054 = !DILocation(line: 425, column: 75, scope: !1049)
!1055 = !DILocation(line: 425, column: 38, scope: !1049)
!1056 = !DILocation(line: 425, column: 81, scope: !1049)
!1057 = !DILocation(line: 425, column: 87, scope: !1049)
!1058 = !DILocation(line: 425, column: 33, scope: !1049)
!1059 = !DILocation(line: 425, column: 9, scope: !1049)
!1060 = !DILocation(line: 426, column: 24, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !1049, file: !26, line: 426, column: 13)
!1062 = !DILocation(line: 426, column: 32, scope: !1061)
!1063 = !DILocation(line: 426, column: 19, scope: !1061, atomGroup: 46, atomRank: 2)
!1064 = !DILocation(line: 426, column: 19, scope: !1061, atomGroup: 46, atomRank: 1)
!1065 = !DILocation(line: 427, column: 13, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1061, file: !26, line: 426, column: 41)
!1067 = !DILocation(line: 428, column: 13, scope: !1066)
!1068 = !DILocation(line: 429, column: 13, scope: !1066)
!1069 = !DILocation(line: 430, column: 9, scope: !1066)
!1070 = !DILocation(line: 430, column: 30, scope: !1071, atomGroup: 47, atomRank: 2)
!1071 = distinct !DILexicalBlock(scope: !1061, file: !26, line: 430, column: 20)
!1072 = !DILocation(line: 430, column: 30, scope: !1071, atomGroup: 47, atomRank: 1)
!1073 = !DILocation(line: 431, column: 13, scope: !1074)
!1074 = distinct !DILexicalBlock(scope: !1071, file: !26, line: 430, column: 40)
!1075 = !DILocation(line: 432, column: 9, scope: !1074)
!1076 = !DILocation(line: 433, column: 23, scope: !1077, atomGroup: 48, atomRank: 2)
!1077 = distinct !DILexicalBlock(scope: !1071, file: !26, line: 432, column: 16)
!1078 = !DILocation(line: 434, column: 19, scope: !1077)
!1079 = !DILocation(line: 434, column: 24, scope: !1077, atomGroup: 49, atomRank: 2)
!1080 = !DILocation(line: 435, column: 13, scope: !1077)
!1081 = !DILocation(line: 436, column: 49, scope: !1077)
!1082 = !DILocation(line: 436, column: 13, scope: !1077)
!1083 = !DILocation(line: 437, column: 51, scope: !1077)
!1084 = !DILocation(line: 437, column: 13, scope: !1077)
!1085 = !DILocation(line: 439, column: 31, scope: !1049)
!1086 = !DILocation(line: 439, column: 9, scope: !1049)
!1087 = !DILocation(line: 423, column: 25, scope: !1050, atomGroup: 50, atomRank: 2)
!1088 = !DILocation(line: 423, column: 19, scope: !1050, atomGroup: 43, atomRank: 1)
!1089 = !DILocation(line: 423, column: 5, scope: !871, atomGroup: 44, atomRank: 1)
!1090 = distinct !{!1090, !1047, !1091}
!1091 = !DILocation(line: 440, column: 5, scope: !871)
!1092 = !DILocation(line: 441, column: 1, scope: !871, atomGroup: 52, atomRank: 1)
!1093 = !DISubprogram(name: "HudSprite_SetUv", scope: !26, file: !26, line: 111, type: !227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1094 = distinct !DISubprogram(name: "HudGauge_UpdateMaxPower", scope: !26, file: !26, line: 444, type: !149, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1095, keyInstructions: true)
!1095 = !{!1096, !1098, !1099, !1100, !1101}
!1096 = !DILocalVariable(name: "p", scope: !1094, file: !26, line: 445, type: !1097)
!1097 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!1098 = !DILocalVariable(name: "v", scope: !1094, file: !26, line: 446, type: !8)
!1099 = !DILocalVariable(name: "i", scope: !1094, file: !26, line: 447, type: !8)
!1100 = !DILocalVariable(name: "n", scope: !1094, file: !26, line: 448, type: !8)
!1101 = !DILocalVariable(name: "spr", scope: !1094, file: !26, line: 449, type: !158)
!1102 = !DILocation(line: 445, column: 30, scope: !1094)
!1103 = !DILocation(line: 445, column: 41, scope: !1094)
!1104 = !DILocation(line: 0, scope: !1094)
!1105 = !DILocation(line: 446, column: 26, scope: !1094)
!1106 = !DILocation(line: 446, column: 13, scope: !1094)
!1107 = !DILocation(line: 446, column: 13, scope: !1094, atomGroup: 2, atomRank: 2)
!1108 = !DILocation(line: 451, column: 5, scope: !1094, atomGroup: 311, atomRank: 1)
!1109 = !DILocation(line: 452, column: 16, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !26, line: 451, column: 29)
!1111 = distinct !DILexicalBlock(scope: !1094, file: !26, line: 451, column: 5)
!1112 = !DILocation(line: 452, column: 27, scope: !1110)
!1113 = !DILocation(line: 452, column: 16, scope: !1110, atomGroup: 6, atomRank: 2)
!1114 = !DILocation(line: 453, column: 20, scope: !1115)
!1115 = distinct !DILexicalBlock(scope: !1110, file: !26, line: 453, column: 13)
!1116 = !DILocation(line: 453, column: 27, scope: !1115)
!1117 = !DILocation(line: 453, column: 15, scope: !1115, atomGroup: 7, atomRank: 2)
!1118 = !DILocation(line: 453, column: 15, scope: !1115, atomGroup: 7, atomRank: 1)
!1119 = !DILocation(line: 454, column: 28, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1115, file: !26, line: 453, column: 35)
!1121 = !DILocation(line: 454, column: 13, scope: !1120)
!1122 = !DILocation(line: 455, column: 13, scope: !1120)
!1123 = !DILocation(line: 456, column: 13, scope: !1120)
!1124 = !DILocation(line: 457, column: 9, scope: !1120)
!1125 = !DILocation(line: 457, column: 29, scope: !1126, atomGroup: 8, atomRank: 2)
!1126 = distinct !DILexicalBlock(scope: !1115, file: !26, line: 457, column: 20)
!1127 = !DILocation(line: 457, column: 29, scope: !1126, atomGroup: 8, atomRank: 1)
!1128 = !DILocation(line: 458, column: 28, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1126, file: !26, line: 457, column: 35)
!1130 = !DILocation(line: 458, column: 13, scope: !1129)
!1131 = !DILocation(line: 459, column: 9, scope: !1129)
!1132 = !DILocation(line: 460, column: 20, scope: !1133)
!1133 = distinct !DILexicalBlock(scope: !1126, file: !26, line: 459, column: 16)
!1134 = !DILocation(line: 460, column: 32, scope: !1133)
!1135 = !DILocation(line: 460, column: 37, scope: !1133, atomGroup: 9, atomRank: 2)
!1136 = !DILocation(line: 461, column: 28, scope: !1133)
!1137 = !DILocation(line: 461, column: 13, scope: !1133)
!1138 = !DILocation(line: 462, column: 49, scope: !1133)
!1139 = !DILocation(line: 462, column: 13, scope: !1133)
!1140 = !DILocation(line: 463, column: 51, scope: !1133)
!1141 = !DILocation(line: 463, column: 13, scope: !1133)
!1142 = !DILocation(line: 465, column: 24, scope: !1110)
!1143 = !DILocation(line: 465, column: 31, scope: !1110)
!1144 = !DILocation(line: 465, column: 9, scope: !1110)
!1145 = !DILocation(line: 451, column: 25, scope: !1111, atomGroup: 10, atomRank: 2)
!1146 = !DILocation(line: 451, column: 19, scope: !1111, atomGroup: 4, atomRank: 1)
!1147 = !DILocation(line: 451, column: 5, scope: !1094, atomGroup: 5, atomRank: 1)
!1148 = distinct !{!1148, !1149, !1150}
!1149 = !DILocation(line: 451, column: 5, scope: !1094)
!1150 = !DILocation(line: 466, column: 5, scope: !1094)
!1151 = !DILocation(line: 467, column: 1, scope: !1094, atomGroup: 12, atomRank: 1)
!1152 = distinct !DISubprogram(name: "HudGauge_UpdateKiLamps", scope: !26, file: !26, line: 471, type: !149, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1153, keyInstructions: true)
!1153 = !{!1154, !1155, !1156, !1157, !1158, !1159, !1160, !1161}
!1154 = !DILocalVariable(name: "a", scope: !1152, file: !26, line: 472, type: !451)
!1155 = !DILocalVariable(name: "b", scope: !1152, file: !26, line: 473, type: !451)
!1156 = !DILocalVariable(name: "ki", scope: !1152, file: !26, line: 474, type: !8)
!1157 = !DILocalVariable(name: "bars", scope: !1152, file: !26, line: 475, type: !8)
!1158 = !DILocalVariable(name: "i", scope: !1152, file: !26, line: 476, type: !8)
!1159 = !DILocalVariable(name: "r", scope: !1152, file: !26, line: 477, type: !8)
!1160 = !DILocalVariable(name: "alpha", scope: !1152, file: !26, line: 478, type: !5)
!1161 = !DILocalVariable(name: "spr", scope: !1152, file: !26, line: 479, type: !158)
!1162 = !DILocation(line: 472, column: 32, scope: !1152)
!1163 = !DILocation(line: 472, column: 43, scope: !1152)
!1164 = !DILocation(line: 472, column: 65, scope: !1152)
!1165 = !DILocation(line: 472, column: 32, scope: !1152, atomGroup: 1, atomRank: 2)
!1166 = !DILocation(line: 0, scope: !1152)
!1167 = !DILocation(line: 473, column: 43, scope: !1152)
!1168 = !DILocation(line: 473, column: 32, scope: !1152, atomGroup: 2, atomRank: 2)
!1169 = !DILocation(line: 474, column: 25, scope: !1152)
!1170 = !DILocation(line: 474, column: 14, scope: !1152)
!1171 = !DILocation(line: 474, column: 14, scope: !1152, atomGroup: 3, atomRank: 2)
!1172 = !DILocation(line: 481, column: 11, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1152, file: !26, line: 481, column: 9)
!1174 = !DILocation(line: 481, column: 29, scope: !1173)
!1175 = !DILocation(line: 481, column: 35, scope: !1173)
!1176 = !DILocation(line: 481, column: 35, scope: !1173, atomGroup: 5, atomRank: 2)
!1177 = !DILocation(line: 481, column: 9, scope: !1173, atomGroup: 5, atomRank: 1)
!1178 = !DILocation(line: 484, column: 16, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1173, file: !26, line: 483, column: 12)
!1180 = !DILocation(line: 484, column: 28, scope: !1179)
!1181 = !DILocation(line: 484, column: 22, scope: !1179, atomGroup: 7, atomRank: 3)
!1182 = !DILocation(line: 486, column: 9, scope: !1183, atomGroup: 312, atomRank: 1)
!1183 = distinct !DILexicalBlock(scope: !1152, file: !26, line: 486, column: 9)
!1184 = !DILocation(line: 482, column: 23, scope: !1185)
!1185 = distinct !DILexicalBlock(scope: !1173, file: !26, line: 481, column: 45)
!1186 = !DILocation(line: 482, column: 13, scope: !1185, atomGroup: 6, atomRank: 2)
!1187 = !DILocation(line: 486, column: 9, scope: !1183, atomGroup: 8, atomRank: 2)
!1188 = !DILocation(line: 486, column: 9, scope: !1183, atomGroup: 8, atomRank: 1)
!1189 = !DILocation(line: 487, column: 15, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !26, line: 487, column: 13)
!1191 = distinct !DILexicalBlock(scope: !1183, file: !26, line: 486, column: 12)
!1192 = !DILocation(line: 487, column: 33, scope: !1190)
!1193 = !DILocation(line: 487, column: 39, scope: !1190)
!1194 = !DILocation(line: 487, column: 39, scope: !1190, atomGroup: 9, atomRank: 2)
!1195 = !DILocation(line: 487, column: 13, scope: !1190, atomGroup: 9, atomRank: 1)
!1196 = !DILocation(line: 488, column: 27, scope: !1197)
!1197 = distinct !DILexicalBlock(scope: !1190, file: !26, line: 487, column: 49)
!1198 = !DILocation(line: 488, column: 17, scope: !1197, atomGroup: 10, atomRank: 2)
!1199 = !DILocation(line: 492, column: 13, scope: !1200, atomGroup: 12, atomRank: 2)
!1200 = distinct !DILexicalBlock(scope: !1191, file: !26, line: 492, column: 13)
!1201 = !DILocation(line: 492, column: 13, scope: !1200, atomGroup: 12, atomRank: 1)
!1202 = !DILocation(line: 493, column: 20, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1204, file: !26, line: 493, column: 17)
!1204 = distinct !DILexicalBlock(scope: !1200, file: !26, line: 492, column: 16)
!1205 = !DILocation(line: 493, column: 26, scope: !1203, atomGroup: 13, atomRank: 2)
!1206 = !DILocation(line: 493, column: 26, scope: !1203, atomGroup: 13, atomRank: 1)
!1207 = !DILocation(line: 494, column: 17, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1203, file: !26, line: 493, column: 37)
!1209 = !DILocation(line: 495, column: 13, scope: !1208)
!1210 = !DILocation(line: 496, column: 17, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1203, file: !26, line: 495, column: 20)
!1212 = !DILocation(line: 499, column: 16, scope: !1213, atomGroup: 14, atomRank: 2)
!1213 = distinct !DILexicalBlock(scope: !1191, file: !26, line: 499, column: 13)
!1214 = !DILocation(line: 499, column: 16, scope: !1213, atomGroup: 14, atomRank: 1)
!1215 = !DILocation(line: 500, column: 24, scope: !1216)
!1216 = distinct !DILexicalBlock(scope: !1213, file: !26, line: 499, column: 25)
!1217 = !DILocation(line: 500, column: 30, scope: !1216, atomGroup: 15, atomRank: 3)
!1218 = !DILocation(line: 500, column: 21, scope: !1216, atomGroup: 15, atomRank: 2)
!1219 = !DILocation(line: 502, column: 24, scope: !1220)
!1220 = distinct !DILexicalBlock(scope: !1221, file: !26, line: 501, column: 37)
!1221 = distinct !DILexicalBlock(scope: !1216, file: !26, line: 501, column: 13)
!1222 = !DILocation(line: 502, column: 35, scope: !1220)
!1223 = !DILocation(line: 502, column: 24, scope: !1220, atomGroup: 19, atomRank: 2)
!1224 = !DILocation(line: 503, column: 32, scope: !1220)
!1225 = !DILocation(line: 503, column: 17, scope: !1220)
!1226 = !DILocation(line: 504, column: 17, scope: !1220)
!1227 = !DILocation(line: 502, column: 24, scope: !1220, atomGroup: 317, atomRank: 2)
!1228 = !DILocation(line: 502, column: 24, scope: !1220, atomGroup: 321, atomRank: 2)
!1229 = !DILocation(line: 502, column: 24, scope: !1220, atomGroup: 325, atomRank: 2)
!1230 = !DILocation(line: 502, column: 24, scope: !1220, atomGroup: 329, atomRank: 2)
!1231 = !DILocation(line: 519, column: 1, scope: !1152, atomGroup: 31, atomRank: 1)
!1232 = !DILocation(line: 509, column: 16, scope: !1152)
!1233 = !DILocation(line: 509, column: 22, scope: !1152, atomGroup: 23, atomRank: 3)
!1234 = !DILocation(line: 509, column: 13, scope: !1152, atomGroup: 23, atomRank: 2)
!1235 = !DILocation(line: 511, column: 16, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1237, file: !26, line: 510, column: 29)
!1237 = distinct !DILexicalBlock(scope: !1152, file: !26, line: 510, column: 5)
!1238 = !DILocation(line: 511, column: 27, scope: !1236)
!1239 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 27, atomRank: 2)
!1240 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 28, atomRank: 2)
!1241 = distinct !DILexicalBlock(scope: !1236, file: !26, line: 512, column: 13)
!1242 = !DILocation(line: 0, scope: !1241)
!1243 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 28, atomRank: 1)
!1244 = !DILocation(line: 513, column: 13, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1241, file: !26, line: 512, column: 28)
!1246 = !DILocation(line: 514, column: 13, scope: !1245)
!1247 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 349, atomRank: 2)
!1248 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 350, atomRank: 1)
!1249 = !DILocation(line: 516, column: 13, scope: !1250)
!1250 = distinct !DILexicalBlock(scope: !1241, file: !26, line: 515, column: 16)
!1251 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 333, atomRank: 2)
!1252 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 334, atomRank: 2)
!1253 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 334, atomRank: 1)
!1254 = !DILocation(line: 513, column: 28, scope: !1245)
!1255 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 351, atomRank: 2)
!1256 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 352, atomRank: 1)
!1257 = !DILocation(line: 516, column: 28, scope: !1250)
!1258 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 337, atomRank: 2)
!1259 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 338, atomRank: 2)
!1260 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 338, atomRank: 1)
!1261 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 353, atomRank: 2)
!1262 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 354, atomRank: 1)
!1263 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 341, atomRank: 2)
!1264 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 342, atomRank: 2)
!1265 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 342, atomRank: 1)
!1266 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 355, atomRank: 2)
!1267 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 356, atomRank: 1)
!1268 = !DILocation(line: 511, column: 16, scope: !1236, atomGroup: 345, atomRank: 2)
!1269 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 346, atomRank: 2)
!1270 = !DILocation(line: 512, column: 18, scope: !1241, atomGroup: 346, atomRank: 1)
!1271 = !DILocation(line: 515, column: 9, scope: !1245)
!1272 = distinct !DISubprogram(name: "HudGauge_UpdateMaxPowerLamps", scope: !26, file: !26, line: 523, type: !234, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1273, keyInstructions: true)
!1273 = !{!1274, !1275, !1276, !1277, !1278, !1279, !1280}
!1274 = !DILocalVariable(name: "node", arg: 1, scope: !1272, file: !26, line: 523, type: !236)
!1275 = !DILocalVariable(name: "v", scope: !1272, file: !26, line: 524, type: !8)
!1276 = !DILocalVariable(name: "b", scope: !1272, file: !26, line: 525, type: !451)
!1277 = !DILocalVariable(name: "bars", scope: !1272, file: !26, line: 526, type: !8)
!1278 = !DILocalVariable(name: "i", scope: !1272, file: !26, line: 527, type: !8)
!1279 = !DILocalVariable(name: "alpha", scope: !1272, file: !26, line: 528, type: !5)
!1280 = !DILocalVariable(name: "spr", scope: !1272, file: !26, line: 529, type: !158)
!1281 = !DILocation(line: 0, scope: !1272)
!1282 = !DILocation(line: 524, column: 13, scope: !1272)
!1283 = !DILocation(line: 524, column: 24, scope: !1272)
!1284 = !DILocation(line: 524, column: 44, scope: !1272)
!1285 = !DILocation(line: 524, column: 13, scope: !1272, atomGroup: 1, atomRank: 2)
!1286 = !DILocation(line: 525, column: 32, scope: !1272, atomGroup: 2, atomRank: 2)
!1287 = !DILocation(line: 531, column: 5, scope: !1272)
!1288 = !DILocation(line: 533, column: 16, scope: !1272)
!1289 = !DILocation(line: 533, column: 22, scope: !1272)
!1290 = !DILocation(line: 533, column: 38, scope: !1272, atomGroup: 4, atomRank: 3)
!1291 = !DILocation(line: 533, column: 13, scope: !1272, atomGroup: 4, atomRank: 2)
!1292 = !DILocation(line: 535, column: 16, scope: !1293)
!1293 = distinct !DILexicalBlock(scope: !1294, file: !26, line: 534, column: 29)
!1294 = distinct !DILexicalBlock(scope: !1272, file: !26, line: 534, column: 5)
!1295 = !DILocation(line: 535, column: 27, scope: !1293)
!1296 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 8, atomRank: 2)
!1297 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 9, atomRank: 2)
!1298 = distinct !DILexicalBlock(scope: !1293, file: !26, line: 536, column: 13)
!1299 = !DILocation(line: 0, scope: !1298)
!1300 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 9, atomRank: 1)
!1301 = !DILocation(line: 541, column: 13, scope: !1302)
!1302 = distinct !DILexicalBlock(scope: !1298, file: !26, line: 540, column: 16)
!1303 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 375, atomRank: 2)
!1304 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 376, atomRank: 1)
!1305 = !DILocation(line: 537, column: 13, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1298, file: !26, line: 536, column: 28)
!1307 = !DILocation(line: 538, column: 13, scope: !1306)
!1308 = !DILocation(line: 539, column: 29, scope: !1306)
!1309 = !DILocation(line: 539, column: 40, scope: !1306)
!1310 = !DILocation(line: 539, column: 28, scope: !1306)
!1311 = !DILocation(line: 539, column: 13, scope: !1306)
!1312 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 359, atomRank: 2)
!1313 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 360, atomRank: 2)
!1314 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 360, atomRank: 1)
!1315 = !DILocation(line: 541, column: 28, scope: !1302)
!1316 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 377, atomRank: 2)
!1317 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 378, atomRank: 1)
!1318 = !DILocation(line: 537, column: 28, scope: !1306)
!1319 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 363, atomRank: 2)
!1320 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 364, atomRank: 2)
!1321 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 364, atomRank: 1)
!1322 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 379, atomRank: 2)
!1323 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 380, atomRank: 1)
!1324 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 367, atomRank: 2)
!1325 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 368, atomRank: 2)
!1326 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 368, atomRank: 1)
!1327 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 382, atomRank: 1)
!1328 = !DILocation(line: 535, column: 16, scope: !1293, atomGroup: 371, atomRank: 2)
!1329 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 372, atomRank: 2)
!1330 = !DILocation(line: 536, column: 18, scope: !1298, atomGroup: 372, atomRank: 1)
!1331 = !DILocation(line: 540, column: 9, scope: !1306)
!1332 = !DILocation(line: 0, scope: !1293)
!1333 = !DILocation(line: 544, column: 1, scope: !1272, atomGroup: 12, atomRank: 1)
!1334 = !DISubprogram(name: "HudNode_Show", scope: !26, file: !26, line: 114, type: !1335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1335 = !DISubroutineType(types: !1336)
!1336 = !{null, !236, !8}
!1337 = distinct !DISubprogram(name: "HudGauge_UpdateBlast", scope: !26, file: !26, line: 549, type: !149, scopeLine: 549, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1338, keyInstructions: true)
!1338 = !{!1339, !1340, !1341, !1344, !1345, !1346, !1347}
!1339 = !DILocalVariable(name: "ramp", scope: !1337, file: !26, line: 550, type: !451)
!1340 = !DILocalVariable(name: "blast", scope: !1337, file: !26, line: 551, type: !8)
!1341 = !DILocalVariable(name: "tbl", scope: !1337, file: !26, line: 552, type: !1342)
!1342 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 512, elements: !1343)
!1343 = !{!44, !91}
!1344 = !DILocalVariable(name: "max", scope: !1337, file: !26, line: 556, type: !8)
!1345 = !DILocalVariable(name: "spr", scope: !1337, file: !26, line: 557, type: !158)
!1346 = !DILocalVariable(name: "n", scope: !1337, file: !26, line: 558, type: !12)
!1347 = !DILocalVariable(name: "r", scope: !1337, file: !26, line: 559, type: !8)
!1348 = !DILocation(line: 550, column: 35, scope: !1337)
!1349 = !DILocation(line: 550, column: 46, scope: !1337)
!1350 = !DILocation(line: 550, column: 68, scope: !1337)
!1351 = !DILocation(line: 550, column: 35, scope: !1337, atomGroup: 1, atomRank: 2)
!1352 = !DILocation(line: 0, scope: !1337)
!1353 = !DILocation(line: 551, column: 28, scope: !1337)
!1354 = !DILocation(line: 551, column: 17, scope: !1337)
!1355 = !DILocation(line: 551, column: 17, scope: !1337, atomGroup: 2, atomRank: 2)
!1356 = !DILocation(line: 556, column: 36, scope: !1337)
!1357 = !DILocation(line: 556, column: 48, scope: !1337, atomGroup: 5, atomRank: 2)
!1358 = !DILocation(line: 556, column: 36, scope: !1337, atomGroup: 5, atomRank: 1)
!1359 = !DILocation(line: 556, column: 69, scope: !1337)
!1360 = !DILocation(line: 556, column: 15, scope: !1337, atomGroup: 4, atomRank: 2)
!1361 = !DILocation(line: 561, column: 15, scope: !1337, atomGroup: 6, atomRank: 2)
!1362 = !DILocation(line: 595, column: 15, scope: !1337, atomGroup: 19, atomRank: 2)
!1363 = !DILocation(line: 562, column: 12, scope: !1337)
!1364 = !DILocation(line: 562, column: 23, scope: !1337)
!1365 = !DILocation(line: 562, column: 12, scope: !1337, atomGroup: 7, atomRank: 2)
!1366 = !DILocation(line: 563, column: 11, scope: !1367, atomGroup: 8, atomRank: 1)
!1367 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 563, column: 9)
!1368 = !DILocation(line: 566, column: 23, scope: !1337)
!1369 = !DILocation(line: 566, column: 5, scope: !1337)
!1370 = !DILocation(line: 567, column: 26, scope: !1337)
!1371 = !DILocation(line: 567, column: 37, scope: !1337)
!1372 = !DILocation(line: 567, column: 48, scope: !1337)
!1373 = !DILocation(line: 567, column: 59, scope: !1337)
!1374 = !DILocation(line: 567, column: 5, scope: !1337)
!1375 = !DILocation(line: 568, column: 5, scope: !1337)
!1376 = !DILocation(line: 569, column: 11, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 569, column: 9)
!1378 = !DILocation(line: 569, column: 29, scope: !1377)
!1379 = !DILocation(line: 569, column: 35, scope: !1377)
!1380 = !DILocation(line: 569, column: 35, scope: !1377, atomGroup: 10, atomRank: 2)
!1381 = !DILocation(line: 569, column: 9, scope: !1377, atomGroup: 10, atomRank: 1)
!1382 = !DILocation(line: 570, column: 23, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1377, file: !26, line: 569, column: 45)
!1384 = !DILocation(line: 570, column: 13, scope: !1383, atomGroup: 11, atomRank: 2)
!1385 = !DILocation(line: 574, column: 9, scope: !1386, atomGroup: 13, atomRank: 2)
!1386 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 574, column: 9)
!1387 = !DILocation(line: 574, column: 9, scope: !1386, atomGroup: 13, atomRank: 1)
!1388 = !DILocation(line: 575, column: 19, scope: !1389, atomGroup: 14, atomRank: 2)
!1389 = distinct !DILexicalBlock(scope: !1390, file: !26, line: 575, column: 13)
!1390 = distinct !DILexicalBlock(scope: !1386, file: !26, line: 574, column: 12)
!1391 = !DILocation(line: 0, scope: !1389)
!1392 = !DILocation(line: 575, column: 19, scope: !1389, atomGroup: 14, atomRank: 1)
!1393 = !DILocation(line: 576, column: 29, scope: !1394, atomGroup: 15, atomRank: 2)
!1394 = distinct !DILexicalBlock(scope: !1395, file: !26, line: 576, column: 17)
!1395 = distinct !DILexicalBlock(scope: !1389, file: !26, line: 575, column: 27)
!1396 = !DILocation(line: 576, column: 29, scope: !1394, atomGroup: 15, atomRank: 1)
!1397 = !DILocation(line: 577, column: 17, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1394, file: !26, line: 576, column: 40)
!1399 = !DILocation(line: 578, column: 13, scope: !1398)
!1400 = !DILocation(line: 579, column: 17, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1394, file: !26, line: 578, column: 20)
!1402 = !DILocation(line: 581, column: 32, scope: !1403, atomGroup: 16, atomRank: 2)
!1403 = distinct !DILexicalBlock(scope: !1389, file: !26, line: 581, column: 20)
!1404 = !DILocation(line: 581, column: 32, scope: !1403, atomGroup: 16, atomRank: 1)
!1405 = !DILocation(line: 582, column: 13, scope: !1406)
!1406 = distinct !DILexicalBlock(scope: !1403, file: !26, line: 581, column: 50)
!1407 = !DILocation(line: 583, column: 9, scope: !1406)
!1408 = !DILocation(line: 585, column: 12, scope: !1337)
!1409 = !DILocation(line: 585, column: 23, scope: !1337)
!1410 = !DILocation(line: 585, column: 12, scope: !1337, atomGroup: 17, atomRank: 2)
!1411 = !DILocation(line: 586, column: 23, scope: !1337)
!1412 = !DILocation(line: 586, column: 5, scope: !1337)
!1413 = !DILocation(line: 587, column: 5, scope: !1337)
!1414 = !DILocation(line: 588, column: 5, scope: !1337)
!1415 = !DILocation(line: 589, column: 15, scope: !1416)
!1416 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 589, column: 9)
!1417 = !DILocation(line: 589, column: 21, scope: !1416, atomGroup: 18, atomRank: 2)
!1418 = !DILocation(line: 0, scope: !1416)
!1419 = !DILocation(line: 594, column: 58, scope: !1337)
!1420 = !DILocation(line: 594, column: 64, scope: !1337)
!1421 = !DILocation(line: 594, column: 47, scope: !1337)
!1422 = !DILocation(line: 594, column: 5, scope: !1337)
!1423 = !DILocation(line: 596, column: 11, scope: !1337)
!1424 = !DILocation(line: 596, column: 16, scope: !1337, atomGroup: 20, atomRank: 2)
!1425 = !DILocation(line: 597, column: 12, scope: !1337)
!1426 = !DILocation(line: 597, column: 23, scope: !1337)
!1427 = !DILocation(line: 597, column: 12, scope: !1337, atomGroup: 21, atomRank: 2)
!1428 = !DILocation(line: 598, column: 23, scope: !1337)
!1429 = !DILocation(line: 598, column: 33, scope: !1337)
!1430 = !DILocation(line: 598, column: 5, scope: !1337)
!1431 = !DILocation(line: 599, column: 5, scope: !1337)
!1432 = !DILocation(line: 600, column: 15, scope: !1433, atomGroup: 22, atomRank: 2)
!1433 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 600, column: 9)
!1434 = !DILocation(line: 600, column: 15, scope: !1433, atomGroup: 22, atomRank: 1)
!1435 = !DILocation(line: 0, scope: !1433)
!1436 = !DILocation(line: 609, column: 12, scope: !1337)
!1437 = !DILocation(line: 609, column: 23, scope: !1337)
!1438 = !DILocation(line: 609, column: 12, scope: !1337, atomGroup: 23, atomRank: 2)
!1439 = !DILocation(line: 0, scope: !1440)
!1440 = distinct !DILexicalBlock(scope: !1337, file: !26, line: 610, column: 9)
!1441 = !DILocation(line: 615, column: 1, scope: !1337, atomGroup: 25, atomRank: 1)
!1442 = !DISubprogram(name: "BtlSide_GetBlastMax", scope: !26, file: !26, line: 140, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1443 = distinct !DISubprogram(name: "HudGauge_UpdateStatIcons", scope: !26, file: !26, line: 621, type: !149, scopeLine: 621, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1444, keyInstructions: true)
!1444 = !{!1445, !1446, !1447, !1448, !1449, !1450, !1451, !1452, !1453, !1454, !1455, !1458, !1459, !1460, !1461, !1462, !1463, !1464, !1465, !1466}
!1445 = !DILocalVariable(name: "side", scope: !1443, file: !26, line: 622, type: !8)
!1446 = !DILocalVariable(name: "mask", scope: !1443, file: !26, line: 623, type: !12)
!1447 = !DILocalVariable(name: "pos", scope: !1443, file: !26, line: 624, type: !12)
!1448 = !DILocalVariable(name: "prev", scope: !1443, file: !26, line: 625, type: !12)
!1449 = !DILocalVariable(name: "state", scope: !1443, file: !26, line: 626, type: !1097)
!1450 = !DILocalVariable(name: "to", scope: !1443, file: !26, line: 627, type: !1097)
!1451 = !DILocalVariable(name: "ramp", scope: !1443, file: !26, line: 628, type: !451)
!1452 = !DILocalVariable(name: "icon", scope: !1443, file: !26, line: 629, type: !158)
!1453 = !DILocalVariable(name: "frames", scope: !1443, file: !26, line: 630, type: !158)
!1454 = !DILocalVariable(name: "shades", scope: !1443, file: !26, line: 631, type: !158)
!1455 = !DILocalVariable(name: "col", scope: !1443, file: !26, line: 632, type: !1456)
!1456 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !1457)
!1457 = !{!321, !91}
!1458 = !DILocalVariable(name: "from", scope: !1443, file: !26, line: 633, type: !1097)
!1459 = !DILocalVariable(name: "removed", scope: !1443, file: !26, line: 634, type: !12)
!1460 = !DILocalVariable(name: "added", scope: !1443, file: !26, line: 635, type: !12)
!1461 = !DILocalVariable(name: "kept", scope: !1443, file: !26, line: 636, type: !12)
!1462 = !DILocalVariable(name: "r", scope: !1443, file: !26, line: 637, type: !8)
!1463 = !DILocalVariable(name: "i", scope: !1443, file: !26, line: 638, type: !8)
!1464 = !DILocalVariable(name: "x", scope: !1443, file: !26, line: 639, type: !8)
!1465 = !DILocalVariable(name: "c", scope: !1443, file: !26, line: 640, type: !18)
!1466 = !DILocalVariable(name: "t", scope: !1443, file: !26, line: 641, type: !10)
!1467 = !DILocation(line: 622, column: 16, scope: !1443)
!1468 = !DILocation(line: 622, column: 27, scope: !1443)
!1469 = !DILocation(line: 622, column: 27, scope: !1443, atomGroup: 1, atomRank: 2)
!1470 = !DILocation(line: 0, scope: !1443)
!1471 = !DILocation(line: 623, column: 27, scope: !1443)
!1472 = !DILocation(line: 623, column: 16, scope: !1443)
!1473 = !DILocation(line: 623, column: 16, scope: !1443, atomGroup: 2, atomRank: 2)
!1474 = !DILocation(line: 624, column: 26, scope: !1443)
!1475 = !DILocation(line: 624, column: 15, scope: !1443)
!1476 = !DILocation(line: 624, column: 15, scope: !1443, atomGroup: 3, atomRank: 2)
!1477 = !DILocation(line: 625, column: 27, scope: !1443)
!1478 = !DILocation(line: 625, column: 16, scope: !1443)
!1479 = !DILocation(line: 625, column: 16, scope: !1443, atomGroup: 4, atomRank: 2)
!1480 = !DILocation(line: 626, column: 46, scope: !1443)
!1481 = !DILocation(line: 626, column: 35, scope: !1443, atomGroup: 5, atomRank: 2)
!1482 = !DILocation(line: 627, column: 42, scope: !1443)
!1483 = !DILocation(line: 627, column: 31, scope: !1443)
!1484 = !DILocation(line: 628, column: 46, scope: !1443)
!1485 = !DILocation(line: 628, column: 35, scope: !1443, atomGroup: 7, atomRank: 2)
!1486 = !DILocation(line: 629, column: 52, scope: !1443)
!1487 = !DILocation(line: 629, column: 41, scope: !1443, atomGroup: 8, atomRank: 2)
!1488 = !DILocation(line: 630, column: 43, scope: !1443, atomGroup: 9, atomRank: 2)
!1489 = !DILocation(line: 631, column: 43, scope: !1443, atomGroup: 10, atomRank: 2)
!1490 = !DILocation(line: 633, column: 44, scope: !1443)
!1491 = !DILocation(line: 633, column: 33, scope: !1443)
!1492 = !DILocation(line: 634, column: 25, scope: !1443)
!1493 = !DILocation(line: 634, column: 33, scope: !1443, atomGroup: 13, atomRank: 2)
!1494 = !DILocation(line: 635, column: 31, scope: !1443, atomGroup: 14, atomRank: 2)
!1495 = !DILocation(line: 636, column: 21, scope: !1443, atomGroup: 15, atomRank: 2)
!1496 = !DILocation(line: 643, column: 9, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1443, file: !26, line: 643, column: 9)
!1498 = !DILocation(line: 643, column: 16, scope: !1497, atomGroup: 16, atomRank: 1)
!1499 = !DILocation(line: 644, column: 21, scope: !1500, atomGroup: 17, atomRank: 2)
!1500 = distinct !DILexicalBlock(scope: !1501, file: !26, line: 644, column: 13)
!1501 = distinct !DILexicalBlock(scope: !1497, file: !26, line: 643, column: 22)
!1502 = !DILocation(line: 644, column: 21, scope: !1500, atomGroup: 17, atomRank: 1)
!1503 = !DILocation(line: 645, column: 20, scope: !1504, atomGroup: 18, atomRank: 1)
!1504 = distinct !DILexicalBlock(scope: !1500, file: !26, line: 644, column: 27)
!1505 = !DILocation(line: 654, column: 20, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1443, file: !26, line: 652, column: 21)
!1507 = !DILocation(line: 654, column: 9, scope: !1506)
!1508 = !DILocation(line: 655, column: 17, scope: !1506)
!1509 = !DILocation(line: 655, column: 17, scope: !1506, atomGroup: 23, atomRank: 2)
!1510 = !DILocation(line: 655, column: 17, scope: !1506, atomGroup: 23, atomRank: 1)
!1511 = !DILocation(line: 655, column: 9, scope: !1506)
!1512 = !DILocation(line: 646, column: 26, scope: !1513, atomGroup: 19, atomRank: 2)
!1513 = distinct !DILexicalBlock(scope: !1500, file: !26, line: 646, column: 20)
!1514 = !DILocation(line: 646, column: 26, scope: !1513, atomGroup: 19, atomRank: 1)
!1515 = !DILocation(line: 647, column: 20, scope: !1516, atomGroup: 20, atomRank: 1)
!1516 = distinct !DILexicalBlock(scope: !1513, file: !26, line: 646, column: 32)
!1517 = !DILocation(line: 652, column: 5, scope: !1443, atomGroup: 385, atomRank: 1)
!1518 = !DILocation(line: 649, column: 20, scope: !1519, atomGroup: 21, atomRank: 1)
!1519 = distinct !DILexicalBlock(scope: !1513, file: !26, line: 648, column: 16)
!1520 = !DILocation(line: 652, column: 5, scope: !1443, atomGroup: 394, atomRank: 1)
!1521 = !DILocation(line: 789, column: 9, scope: !1506)
!1522 = !DILocation(line: 657, column: 15, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 657, column: 13)
!1524 = !DILocation(line: 657, column: 33, scope: !1523)
!1525 = !DILocation(line: 657, column: 39, scope: !1523)
!1526 = !DILocation(line: 657, column: 39, scope: !1523, atomGroup: 24, atomRank: 2)
!1527 = !DILocation(line: 657, column: 13, scope: !1523, atomGroup: 24, atomRank: 1)
!1528 = !DILocation(line: 658, column: 27, scope: !1529)
!1529 = distinct !DILexicalBlock(scope: !1523, file: !26, line: 657, column: 49)
!1530 = !DILocation(line: 658, column: 17, scope: !1529, atomGroup: 25, atomRank: 2)
!1531 = !DILocation(line: 694, column: 13, scope: !1532, atomGroup: 37, atomRank: 2)
!1532 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 694, column: 13)
!1533 = !DILocation(line: 659, column: 9, scope: !1529)
!1534 = !DILocation(line: 0, scope: !1523)
!1535 = !DILocation(line: 662, column: 9, scope: !1506, atomGroup: 389, atomRank: 1)
!1536 = !DILocation(line: 663, column: 27, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !26, line: 662, column: 33)
!1538 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 662, column: 9)
!1539 = !DILocation(line: 663, column: 22, scope: !1537)
!1540 = !DILocation(line: 663, column: 22, scope: !1537, atomGroup: 31, atomRank: 2)
!1541 = !DILocation(line: 663, column: 17, scope: !1537, atomGroup: 31, atomRank: 1)
!1542 = !DILocation(line: 664, column: 31, scope: !1537)
!1543 = !DILocation(line: 664, column: 37, scope: !1537)
!1544 = !DILocation(line: 664, column: 48, scope: !1537)
!1545 = !DILocation(line: 664, column: 55, scope: !1537)
!1546 = !DILocation(line: 664, column: 13, scope: !1537)
!1547 = !DILocation(line: 665, column: 25, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1537, file: !26, line: 665, column: 17)
!1549 = !DILocation(line: 665, column: 25, scope: !1548, atomGroup: 32, atomRank: 2)
!1550 = !DILocation(line: 665, column: 25, scope: !1548, atomGroup: 32, atomRank: 1)
!1551 = !DILocation(line: 666, column: 17, scope: !1552)
!1552 = distinct !DILexicalBlock(scope: !1548, file: !26, line: 665, column: 37)
!1553 = !DILocation(line: 667, column: 42, scope: !1552)
!1554 = !DILocation(line: 667, column: 48, scope: !1552)
!1555 = !DILocation(line: 667, column: 83, scope: !1552)
!1556 = !DILocation(line: 667, column: 75, scope: !1552)
!1557 = !DILocation(line: 667, column: 60, scope: !1552)
!1558 = !DILocation(line: 667, column: 17, scope: !1552)
!1559 = !DILocation(line: 668, column: 33, scope: !1552)
!1560 = !DILocation(line: 668, column: 32, scope: !1552)
!1561 = !DILocation(line: 668, column: 17, scope: !1552)
!1562 = !DILocation(line: 669, column: 77, scope: !1552)
!1563 = !DILocation(line: 669, column: 83, scope: !1552)
!1564 = !DILocation(line: 669, column: 66, scope: !1552)
!1565 = !DILocation(line: 669, column: 17, scope: !1552)
!1566 = !DILocation(line: 671, column: 13, scope: !1552)
!1567 = !DILocation(line: 671, column: 29, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1548, file: !26, line: 671, column: 24)
!1569 = !DILocation(line: 671, column: 29, scope: !1568, atomGroup: 33, atomRank: 2)
!1570 = !DILocation(line: 671, column: 29, scope: !1568, atomGroup: 33, atomRank: 1)
!1571 = !DILocation(line: 672, column: 17, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1568, file: !26, line: 671, column: 41)
!1573 = !DILocation(line: 673, column: 42, scope: !1572)
!1574 = !DILocation(line: 673, column: 48, scope: !1572)
!1575 = !DILocation(line: 673, column: 17, scope: !1572)
!1576 = !DILocation(line: 674, column: 33, scope: !1572)
!1577 = !DILocation(line: 674, column: 32, scope: !1572)
!1578 = !DILocation(line: 674, column: 17, scope: !1572)
!1579 = !DILocation(line: 675, column: 17, scope: !1572)
!1580 = !DILocation(line: 677, column: 13, scope: !1572)
!1581 = !DILocation(line: 678, column: 17, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1568, file: !26, line: 677, column: 20)
!1583 = !DILocation(line: 679, column: 33, scope: !1582)
!1584 = !DILocation(line: 679, column: 32, scope: !1582)
!1585 = !DILocation(line: 679, column: 17, scope: !1582)
!1586 = !DILocation(line: 684, column: 31, scope: !1537)
!1587 = !DILocation(line: 0, scope: !1548)
!1588 = !DILocation(line: 682, column: 13, scope: !1537)
!1589 = !DILocation(line: 683, column: 34, scope: !1537)
!1590 = !DILocation(line: 683, column: 13, scope: !1537)
!1591 = !DILocation(line: 684, column: 13, scope: !1537)
!1592 = !DILocation(line: 685, column: 13, scope: !1537)
!1593 = !DILocation(line: 686, column: 13, scope: !1537)
!1594 = !DILocation(line: 687, column: 40, scope: !1537)
!1595 = !DILocation(line: 687, column: 13, scope: !1537)
!1596 = !DILocation(line: 688, column: 13, scope: !1537)
!1597 = !DILocation(line: 689, column: 13, scope: !1537)
!1598 = !DILocation(line: 690, column: 13, scope: !1537)
!1599 = !DILocation(line: 691, column: 40, scope: !1537)
!1600 = !DILocation(line: 691, column: 13, scope: !1537)
!1601 = !DILocation(line: 692, column: 17, scope: !1537, atomGroup: 34, atomRank: 2)
!1602 = !DILocation(line: 662, column: 29, scope: !1538, atomGroup: 35, atomRank: 2)
!1603 = !DILocation(line: 662, column: 23, scope: !1538, atomGroup: 28, atomRank: 1)
!1604 = !DILocation(line: 662, column: 9, scope: !1506, atomGroup: 29, atomRank: 1)
!1605 = distinct !{!1605, !1606, !1607}
!1606 = !DILocation(line: 662, column: 9, scope: !1506)
!1607 = !DILocation(line: 693, column: 9, scope: !1506)
!1608 = !DILocation(line: 694, column: 13, scope: !1532, atomGroup: 37, atomRank: 1)
!1609 = !DILocation(line: 699, column: 20, scope: !1506)
!1610 = !DILocation(line: 699, column: 9, scope: !1506)
!1611 = !DILocation(line: 700, column: 17, scope: !1506)
!1612 = !DILocation(line: 700, column: 17, scope: !1506, atomGroup: 40, atomRank: 2)
!1613 = !DILocation(line: 700, column: 17, scope: !1506, atomGroup: 40, atomRank: 1)
!1614 = !DILocation(line: 700, column: 9, scope: !1506)
!1615 = !DILocation(line: 702, column: 15, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 702, column: 13)
!1617 = !DILocation(line: 702, column: 33, scope: !1616)
!1618 = !DILocation(line: 702, column: 39, scope: !1616)
!1619 = !DILocation(line: 702, column: 39, scope: !1616, atomGroup: 41, atomRank: 2)
!1620 = !DILocation(line: 702, column: 13, scope: !1616, atomGroup: 41, atomRank: 1)
!1621 = !DILocation(line: 703, column: 27, scope: !1622)
!1622 = distinct !DILexicalBlock(scope: !1616, file: !26, line: 702, column: 49)
!1623 = !DILocation(line: 703, column: 17, scope: !1622, atomGroup: 42, atomRank: 2)
!1624 = !DILocation(line: 735, column: 13, scope: !1625, atomGroup: 55, atomRank: 2)
!1625 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 735, column: 13)
!1626 = !DILocation(line: 704, column: 9, scope: !1622)
!1627 = !DILocation(line: 0, scope: !1616)
!1628 = !DILocation(line: 707, column: 9, scope: !1506, atomGroup: 387, atomRank: 1)
!1629 = !DILocation(line: 708, column: 27, scope: !1630)
!1630 = distinct !DILexicalBlock(scope: !1631, file: !26, line: 707, column: 33)
!1631 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 707, column: 9)
!1632 = !DILocation(line: 708, column: 22, scope: !1630)
!1633 = !DILocation(line: 708, column: 22, scope: !1630, atomGroup: 48, atomRank: 2)
!1634 = !DILocation(line: 709, column: 31, scope: !1630)
!1635 = !DILocation(line: 709, column: 37, scope: !1630)
!1636 = !DILocation(line: 709, column: 48, scope: !1630)
!1637 = !DILocation(line: 709, column: 55, scope: !1630)
!1638 = !DILocation(line: 709, column: 13, scope: !1630)
!1639 = !DILocation(line: 0, scope: !1640)
!1640 = distinct !DILexicalBlock(scope: !1630, file: !26, line: 710, column: 17)
!1641 = !DILocation(line: 719, column: 65, scope: !1630)
!1642 = !DILocation(line: 719, column: 57, scope: !1630)
!1643 = !DILocation(line: 719, column: 33, scope: !1630)
!1644 = !DILocation(line: 719, column: 31, scope: !1630, atomGroup: 50, atomRank: 2)
!1645 = !DILocation(line: 720, column: 22, scope: !1630)
!1646 = !DILocation(line: 720, column: 17, scope: !1630)
!1647 = !DILocation(line: 720, column: 38, scope: !1630)
!1648 = !DILocation(line: 720, column: 44, scope: !1630)
!1649 = !DILocation(line: 720, column: 32, scope: !1630)
!1650 = !DILocation(line: 720, column: 55, scope: !1630)
!1651 = !DILocation(line: 720, column: 30, scope: !1630, atomGroup: 51, atomRank: 3)
!1652 = !DILocation(line: 720, column: 17, scope: !1630, atomGroup: 51, atomRank: 2)
!1653 = !DILocation(line: 721, column: 38, scope: !1630)
!1654 = !DILocation(line: 721, column: 13, scope: !1630)
!1655 = !DILocation(line: 722, column: 13, scope: !1630)
!1656 = !DILocation(line: 723, column: 13, scope: !1630)
!1657 = !DILocation(line: 724, column: 13, scope: !1630)
!1658 = !DILocation(line: 725, column: 13, scope: !1630)
!1659 = !DILocation(line: 726, column: 13, scope: !1630)
!1660 = !DILocation(line: 727, column: 13, scope: !1630)
!1661 = !DILocation(line: 728, column: 13, scope: !1630)
!1662 = !DILocation(line: 729, column: 13, scope: !1630)
!1663 = !DILocation(line: 730, column: 13, scope: !1630)
!1664 = !DILocation(line: 731, column: 13, scope: !1630)
!1665 = !DILocation(line: 732, column: 13, scope: !1630)
!1666 = !DILocation(line: 733, column: 17, scope: !1630, atomGroup: 52, atomRank: 2)
!1667 = !DILocation(line: 707, column: 29, scope: !1631, atomGroup: 53, atomRank: 2)
!1668 = !DILocation(line: 707, column: 23, scope: !1631, atomGroup: 45, atomRank: 1)
!1669 = !DILocation(line: 707, column: 9, scope: !1506, atomGroup: 46, atomRank: 1)
!1670 = distinct !{!1670, !1671, !1672}
!1671 = !DILocation(line: 707, column: 9, scope: !1506)
!1672 = !DILocation(line: 734, column: 9, scope: !1506)
!1673 = !DILocation(line: 735, column: 13, scope: !1625, atomGroup: 55, atomRank: 1)
!1674 = !DILocation(line: 736, column: 23, scope: !1675, atomGroup: 56, atomRank: 2)
!1675 = distinct !DILexicalBlock(scope: !1676, file: !26, line: 736, column: 17)
!1676 = distinct !DILexicalBlock(scope: !1625, file: !26, line: 735, column: 16)
!1677 = !DILocation(line: 736, column: 23, scope: !1675, atomGroup: 56, atomRank: 1)
!1678 = !DILocation(line: 744, column: 20, scope: !1506)
!1679 = !DILocation(line: 744, column: 9, scope: !1506)
!1680 = !DILocation(line: 745, column: 17, scope: !1506)
!1681 = !DILocation(line: 745, column: 17, scope: !1506, atomGroup: 60, atomRank: 2)
!1682 = !DILocation(line: 745, column: 17, scope: !1506, atomGroup: 60, atomRank: 1)
!1683 = !DILocation(line: 745, column: 9, scope: !1506)
!1684 = !DILocation(line: 747, column: 15, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 747, column: 13)
!1686 = !DILocation(line: 747, column: 33, scope: !1685)
!1687 = !DILocation(line: 747, column: 39, scope: !1685)
!1688 = !DILocation(line: 747, column: 39, scope: !1685, atomGroup: 61, atomRank: 2)
!1689 = !DILocation(line: 747, column: 13, scope: !1685, atomGroup: 61, atomRank: 1)
!1690 = !DILocation(line: 748, column: 27, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1685, file: !26, line: 747, column: 49)
!1692 = !DILocation(line: 748, column: 17, scope: !1691, atomGroup: 62, atomRank: 2)
!1693 = !DILocation(line: 784, column: 13, scope: !1694, atomGroup: 74, atomRank: 2)
!1694 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 784, column: 13)
!1695 = !DILocation(line: 749, column: 9, scope: !1691)
!1696 = !DILocation(line: 0, scope: !1685)
!1697 = !DILocation(line: 752, column: 9, scope: !1506, atomGroup: 391, atomRank: 1)
!1698 = !DILocation(line: 753, column: 27, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1700, file: !26, line: 752, column: 33)
!1700 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 752, column: 9)
!1701 = !DILocation(line: 753, column: 22, scope: !1699)
!1702 = !DILocation(line: 753, column: 22, scope: !1699, atomGroup: 68, atomRank: 2)
!1703 = !DILocation(line: 753, column: 17, scope: !1699, atomGroup: 68, atomRank: 1)
!1704 = !DILocation(line: 754, column: 31, scope: !1699)
!1705 = !DILocation(line: 754, column: 37, scope: !1699)
!1706 = !DILocation(line: 754, column: 48, scope: !1699)
!1707 = !DILocation(line: 754, column: 55, scope: !1699)
!1708 = !DILocation(line: 754, column: 13, scope: !1699)
!1709 = !DILocation(line: 755, column: 23, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1699, file: !26, line: 755, column: 17)
!1711 = !DILocation(line: 755, column: 23, scope: !1710, atomGroup: 69, atomRank: 2)
!1712 = !DILocation(line: 755, column: 23, scope: !1710, atomGroup: 69, atomRank: 1)
!1713 = !DILocation(line: 756, column: 17, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1710, file: !26, line: 755, column: 35)
!1715 = !DILocation(line: 757, column: 42, scope: !1714)
!1716 = !DILocation(line: 757, column: 48, scope: !1714)
!1717 = !DILocation(line: 757, column: 83, scope: !1714)
!1718 = !DILocation(line: 757, column: 75, scope: !1714)
!1719 = !DILocation(line: 757, column: 60, scope: !1714)
!1720 = !DILocation(line: 757, column: 17, scope: !1714)
!1721 = !DILocation(line: 758, column: 33, scope: !1714)
!1722 = !DILocation(line: 758, column: 32, scope: !1714)
!1723 = !DILocation(line: 758, column: 17, scope: !1714)
!1724 = !DILocation(line: 759, column: 77, scope: !1714)
!1725 = !DILocation(line: 759, column: 83, scope: !1714)
!1726 = !DILocation(line: 759, column: 66, scope: !1714)
!1727 = !DILocation(line: 759, column: 17, scope: !1714)
!1728 = !DILocation(line: 761, column: 13, scope: !1714)
!1729 = !DILocation(line: 761, column: 29, scope: !1730)
!1730 = distinct !DILexicalBlock(scope: !1710, file: !26, line: 761, column: 24)
!1731 = !DILocation(line: 761, column: 29, scope: !1730, atomGroup: 70, atomRank: 2)
!1732 = !DILocation(line: 761, column: 29, scope: !1730, atomGroup: 70, atomRank: 1)
!1733 = !DILocation(line: 762, column: 17, scope: !1734)
!1734 = distinct !DILexicalBlock(scope: !1730, file: !26, line: 761, column: 41)
!1735 = !DILocation(line: 763, column: 42, scope: !1734)
!1736 = !DILocation(line: 763, column: 48, scope: !1734)
!1737 = !DILocation(line: 763, column: 17, scope: !1734)
!1738 = !DILocation(line: 764, column: 33, scope: !1734)
!1739 = !DILocation(line: 764, column: 32, scope: !1734)
!1740 = !DILocation(line: 764, column: 17, scope: !1734)
!1741 = !DILocation(line: 765, column: 17, scope: !1734)
!1742 = !DILocation(line: 767, column: 13, scope: !1734)
!1743 = !DILocation(line: 768, column: 17, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1730, file: !26, line: 767, column: 20)
!1745 = !DILocation(line: 769, column: 33, scope: !1744)
!1746 = !DILocation(line: 769, column: 32, scope: !1744)
!1747 = !DILocation(line: 769, column: 17, scope: !1744)
!1748 = !DILocation(line: 774, column: 31, scope: !1699)
!1749 = !DILocation(line: 0, scope: !1710)
!1750 = !DILocation(line: 772, column: 13, scope: !1699)
!1751 = !DILocation(line: 773, column: 34, scope: !1699)
!1752 = !DILocation(line: 773, column: 13, scope: !1699)
!1753 = !DILocation(line: 774, column: 13, scope: !1699)
!1754 = !DILocation(line: 775, column: 13, scope: !1699)
!1755 = !DILocation(line: 776, column: 13, scope: !1699)
!1756 = !DILocation(line: 777, column: 40, scope: !1699)
!1757 = !DILocation(line: 777, column: 13, scope: !1699)
!1758 = !DILocation(line: 778, column: 13, scope: !1699)
!1759 = !DILocation(line: 779, column: 13, scope: !1699)
!1760 = !DILocation(line: 780, column: 13, scope: !1699)
!1761 = !DILocation(line: 781, column: 40, scope: !1699)
!1762 = !DILocation(line: 781, column: 13, scope: !1699)
!1763 = !DILocation(line: 782, column: 17, scope: !1699, atomGroup: 71, atomRank: 2)
!1764 = !DILocation(line: 752, column: 29, scope: !1700, atomGroup: 72, atomRank: 2)
!1765 = !DILocation(line: 752, column: 23, scope: !1700, atomGroup: 65, atomRank: 1)
!1766 = !DILocation(line: 752, column: 9, scope: !1506, atomGroup: 66, atomRank: 1)
!1767 = distinct !{!1767, !1768, !1769}
!1768 = !DILocation(line: 752, column: 9, scope: !1506)
!1769 = !DILocation(line: 783, column: 9, scope: !1506)
!1770 = !DILocation(line: 784, column: 13, scope: !1694, atomGroup: 74, atomRank: 1)
!1771 = !DILocation(line: 790, column: 27, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1773, file: !26, line: 789, column: 33)
!1773 = distinct !DILexicalBlock(scope: !1506, file: !26, line: 789, column: 9)
!1774 = !DILocation(line: 790, column: 22, scope: !1772)
!1775 = !DILocation(line: 790, column: 22, scope: !1772, atomGroup: 81, atomRank: 2)
!1776 = !DILocation(line: 791, column: 31, scope: !1772)
!1777 = !DILocation(line: 791, column: 37, scope: !1772)
!1778 = !DILocation(line: 791, column: 48, scope: !1772)
!1779 = !DILocation(line: 791, column: 55, scope: !1772)
!1780 = !DILocation(line: 791, column: 13, scope: !1772)
!1781 = !DILocation(line: 0, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1772, file: !26, line: 792, column: 17)
!1783 = !DILocation(line: 801, column: 38, scope: !1772)
!1784 = !DILocation(line: 801, column: 13, scope: !1772)
!1785 = !DILocation(line: 802, column: 13, scope: !1772)
!1786 = !DILocation(line: 803, column: 34, scope: !1772)
!1787 = !DILocation(line: 803, column: 13, scope: !1772)
!1788 = !DILocation(line: 804, column: 13, scope: !1772)
!1789 = !DILocation(line: 805, column: 13, scope: !1772)
!1790 = !DILocation(line: 806, column: 13, scope: !1772)
!1791 = !DILocation(line: 807, column: 13, scope: !1772)
!1792 = !DILocation(line: 808, column: 40, scope: !1772)
!1793 = !DILocation(line: 808, column: 13, scope: !1772)
!1794 = !DILocation(line: 809, column: 13, scope: !1772)
!1795 = !DILocation(line: 810, column: 13, scope: !1772)
!1796 = !DILocation(line: 811, column: 13, scope: !1772)
!1797 = !DILocation(line: 812, column: 40, scope: !1772)
!1798 = !DILocation(line: 812, column: 13, scope: !1772)
!1799 = !DILocation(line: 813, column: 17, scope: !1772, atomGroup: 83, atomRank: 2)
!1800 = !DILocation(line: 789, column: 29, scope: !1773, atomGroup: 84, atomRank: 2)
!1801 = !DILocation(line: 789, column: 23, scope: !1773, atomGroup: 78, atomRank: 1)
!1802 = !DILocation(line: 789, column: 9, scope: !1506, atomGroup: 79, atomRank: 1)
!1803 = distinct !{!1803, !1521, !1804}
!1804 = !DILocation(line: 814, column: 9, scope: !1506)
!1805 = !DILocation(line: 0, scope: !1506)
!1806 = !DILocation(line: 817, column: 1, scope: !1443, atomGroup: 87, atomRank: 1)
!1807 = !DISubprogram(name: "HudSprite_InitTex", scope: !26, file: !26, line: 130, type: !1808, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1808 = !DISubroutineType(types: !1809)
!1809 = !{null, !229, !17, !8, !8}
!1810 = !DISubprogram(name: "Port_powf", scope: !26, file: !26, line: 117, type: !1811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1811 = !DISubroutineType(types: !1812)
!1812 = !{!11, !10, !10}
!1813 = distinct !DISubprogram(name: "HudGauge_DrawHp", scope: !26, file: !26, line: 906, type: !149, scopeLine: 906, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1814 = !DILocalVariable(name: "stretch", arg: 1, scope: !1815, file: !26, line: 824, type: !8)
!1815 = distinct !DISubprogram(name: "HudGauge_HpAnchor", scope: !26, file: !26, line: 824, type: !1816, scopeLine: 824, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1818, keyInstructions: true)
!1816 = !DISubroutineType(types: !1817)
!1817 = !{null, !8}
!1818 = !{!1814}
!1819 = !DILocation(line: 0, scope: !1815, inlinedAt: !1820)
!1820 = distinct !DILocation(line: 908, column: 5, scope: !1813)
!1821 = !DILocation(line: 825, column: 48, scope: !1815, inlinedAt: !1820)
!1822 = !DILocation(line: 825, column: 59, scope: !1815, inlinedAt: !1820)
!1823 = !DILocation(line: 825, column: 67, scope: !1815, inlinedAt: !1820)
!1824 = !DILocation(line: 825, column: 83, scope: !1815, inlinedAt: !1820)
!1825 = !DILocation(line: 825, column: 43, scope: !1815, inlinedAt: !1820)
!1826 = !DILocation(line: 825, column: 5, scope: !1815, inlinedAt: !1820)
!1827 = !DILocation(line: 910, column: 5, scope: !1813)
!1828 = !DILocation(line: 911, column: 5, scope: !1813)
!1829 = !DILocation(line: 912, column: 5, scope: !1813)
!1830 = !DILocation(line: 913, column: 5, scope: !1813)
!1831 = !DILocation(line: 914, column: 5, scope: !1813)
!1832 = !DILocation(line: 915, column: 5, scope: !1813)
!1833 = !DILocation(line: 916, column: 5, scope: !1813)
!1834 = !DILocation(line: 917, column: 5, scope: !1813)
!1835 = !DILocation(line: 918, column: 5, scope: !1813)
!1836 = !DILocation(line: 919, column: 5, scope: !1813)
!1837 = !DILocation(line: 920, column: 5, scope: !1813)
!1838 = !DILocation(line: 921, column: 5, scope: !1813)
!1839 = !DILocation(line: 922, column: 5, scope: !1813)
!1840 = !DILocation(line: 923, column: 5, scope: !1813)
!1841 = !DILocation(line: 924, column: 5, scope: !1813)
!1842 = !DILocation(line: 925, column: 5, scope: !1813)
!1843 = !DILocation(line: 926, column: 5, scope: !1813)
!1844 = !DILocation(line: 927, column: 5, scope: !1813)
!1845 = !DILocation(line: 0, scope: !1815, inlinedAt: !1846)
!1846 = distinct !DILocation(line: 929, column: 5, scope: !1813)
!1847 = !DILocation(line: 825, column: 48, scope: !1815, inlinedAt: !1846)
!1848 = !DILocation(line: 825, column: 59, scope: !1815, inlinedAt: !1846)
!1849 = !DILocation(line: 825, column: 67, scope: !1815, inlinedAt: !1846)
!1850 = !DILocation(line: 825, column: 83, scope: !1815, inlinedAt: !1846)
!1851 = !DILocation(line: 825, column: 43, scope: !1815, inlinedAt: !1846)
!1852 = !DILocation(line: 825, column: 5, scope: !1815, inlinedAt: !1846)
!1853 = !DILocation(line: 931, column: 1, scope: !1813, atomGroup: 1, atomRank: 1)
!1854 = distinct !DISubprogram(name: "HudGauge_DrawHpSprite", scope: !26, file: !26, line: 875, type: !1855, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1857, keyInstructions: true)
!1855 = !DISubroutineType(types: !1856)
!1856 = !{null, !8, !8, !8}
!1857 = !{!1858, !1859, !1860, !1861, !1862, !1863, !1864, !1865, !1866}
!1858 = !DILocalVariable(name: "index", arg: 1, scope: !1854, file: !26, line: 875, type: !8)
!1859 = !DILocalVariable(name: "flag", arg: 2, scope: !1854, file: !26, line: 875, type: !8)
!1860 = !DILocalVariable(name: "clear", arg: 3, scope: !1854, file: !26, line: 875, type: !8)
!1861 = !DILocalVariable(name: "spr", scope: !1854, file: !26, line: 876, type: !158)
!1862 = !DILocalVariable(name: "extra", scope: !1854, file: !26, line: 877, type: !8)
!1863 = !DILocalVariable(name: "cuts", scope: !1854, file: !26, line: 878, type: !89)
!1864 = !DILocalVariable(name: "i", scope: !1854, file: !26, line: 879, type: !8)
!1865 = !DILocalVariable(name: "origin", scope: !1854, file: !26, line: 879, type: !8)
!1866 = !DILocalVariable(name: "piece", scope: !1854, file: !26, line: 880, type: !159)
!1867 = distinct !DIAssignID()
!1868 = !DILocation(line: 0, scope: !1854)
!1869 = !DILocation(line: 876, column: 40, scope: !1854)
!1870 = !DILocation(line: 876, column: 51, scope: !1854)
!1871 = !DILocation(line: 876, column: 40, scope: !1854, atomGroup: 1, atomRank: 2)
!1872 = !DILocation(line: 831, column: 18, scope: !1873, inlinedAt: !1878, atomGroup: 1, atomRank: 2)
!1873 = distinct !DISubprogram(name: "HudGauge_WideHpExtra", scope: !26, file: !26, line: 829, type: !1874, scopeLine: 829, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1876, keyInstructions: true)
!1874 = !DISubroutineType(types: !1875)
!1875 = !{!8}
!1876 = !{!1877}
!1877 = !DILocalVariable(name: "aspect", scope: !1873, file: !26, line: 831, type: !8)
!1878 = distinct !DILocation(line: 877, column: 17, scope: !1854)
!1879 = !DILocation(line: 0, scope: !1873, inlinedAt: !1878)
!1880 = !DILocation(line: 832, column: 12, scope: !1873, inlinedAt: !1878)
!1881 = !DILocation(line: 832, column: 29, scope: !1873, inlinedAt: !1878, atomGroup: 3, atomRank: 2)
!1882 = !DILocation(line: 832, column: 34, scope: !1873, inlinedAt: !1878, atomGroup: 3, atomRank: 1)
!1883 = distinct !DIAssignID()
!1884 = !DILocation(line: 880, column: 5, scope: !1854)
!1885 = !DILocation(line: 882, column: 9, scope: !1886, atomGroup: 397, atomRank: 1)
!1886 = distinct !DILexicalBlock(scope: !1854, file: !26, line: 882, column: 9)
!1887 = !DILocation(line: 832, column: 58, scope: !1873, inlinedAt: !1878)
!1888 = !DILocation(line: 832, column: 80, scope: !1873, inlinedAt: !1878)
!1889 = !DILocation(line: 832, column: 88, scope: !1873, inlinedAt: !1878)
!1890 = !DILocation(line: 879, column: 26, scope: !1854)
!1891 = !DILocation(line: 879, column: 21, scope: !1854)
!1892 = !DILocation(line: 879, column: 40, scope: !1854)
!1893 = !DILocation(line: 879, column: 33, scope: !1854)
!1894 = !DILocation(line: 879, column: 49, scope: !1854, atomGroup: 4, atomRank: 2)
!1895 = !DILocation(line: 882, column: 10, scope: !1886, atomGroup: 5, atomRank: 2)
!1896 = !DILocation(line: 882, column: 9, scope: !1886, atomGroup: 5, atomRank: 1)
!1897 = !DILocation(line: 888, column: 17, scope: !1898, atomGroup: 11, atomRank: 1)
!1898 = distinct !DILexicalBlock(scope: !1899, file: !26, line: 887, column: 29)
!1899 = distinct !DILexicalBlock(scope: !1854, file: !26, line: 887, column: 5)
!1900 = distinct !DIAssignID()
!1901 = !DILocation(line: 889, column: 24, scope: !1898, atomGroup: 12, atomRank: 2)
!1902 = !DILocation(line: 889, column: 22, scope: !1898, atomGroup: 12, atomRank: 1)
!1903 = distinct !DIAssignID()
!1904 = !DILocation(line: 890, column: 24, scope: !1898, atomGroup: 14, atomRank: 2)
!1905 = !DILocation(line: 890, column: 22, scope: !1898, atomGroup: 14, atomRank: 1)
!1906 = distinct !DIAssignID()
!1907 = !DILocation(line: 891, column: 21, scope: !1898, atomGroup: 16, atomRank: 1)
!1908 = distinct !DIAssignID()
!1909 = !DILocation(line: 892, column: 21, scope: !1898, atomGroup: 17, atomRank: 1)
!1910 = distinct !DIAssignID()
!1911 = !DILocation(line: 893, column: 13, scope: !1912, atomGroup: 18, atomRank: 1)
!1912 = distinct !DILexicalBlock(scope: !1898, file: !26, line: 893, column: 13)
!1913 = !DILocation(line: 883, column: 13, scope: !1914, atomGroup: 6, atomRank: 2)
!1914 = distinct !DILexicalBlock(scope: !1915, file: !26, line: 883, column: 13)
!1915 = distinct !DILexicalBlock(scope: !1886, file: !26, line: 882, column: 17)
!1916 = !DILocation(line: 0, scope: !1914)
!1917 = !DILocation(line: 883, column: 13, scope: !1914, atomGroup: 6, atomRank: 1)
!1918 = !DILocation(line: 883, column: 22, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1914, file: !26, line: 883, column: 20)
!1920 = !DILocation(line: 883, column: 53, scope: !1919)
!1921 = !DILocation(line: 884, column: 36, scope: !1922)
!1922 = distinct !DILexicalBlock(scope: !1914, file: !26, line: 884, column: 14)
!1923 = !DILocation(line: 884, column: 47, scope: !1922)
!1924 = !DILocation(line: 884, column: 16, scope: !1922)
!1925 = !DILocation(line: 893, column: 22, scope: !1926)
!1926 = distinct !DILexicalBlock(scope: !1912, file: !26, line: 893, column: 20)
!1927 = !DILocation(line: 893, column: 56, scope: !1926)
!1928 = !DILocation(line: 894, column: 39, scope: !1929)
!1929 = distinct !DILexicalBlock(scope: !1912, file: !26, line: 894, column: 14)
!1930 = !DILocation(line: 894, column: 50, scope: !1929)
!1931 = !DILocation(line: 894, column: 16, scope: !1929)
!1932 = !DILocation(line: 888, column: 17, scope: !1898, atomGroup: 400, atomRank: 1)
!1933 = !DILocation(line: 889, column: 22, scope: !1898, atomGroup: 402, atomRank: 1)
!1934 = !DILocation(line: 890, column: 31, scope: !1898)
!1935 = !DILocation(line: 890, column: 24, scope: !1898, atomGroup: 404, atomRank: 2)
!1936 = !DILocation(line: 890, column: 22, scope: !1898, atomGroup: 404, atomRank: 1)
!1937 = !DILocation(line: 891, column: 21, scope: !1898, atomGroup: 405, atomRank: 1)
!1938 = !DILocation(line: 892, column: 21, scope: !1898, atomGroup: 406, atomRank: 1)
!1939 = !DILocation(line: 893, column: 13, scope: !1912, atomGroup: 407, atomRank: 1)
!1940 = !DILocation(line: 888, column: 17, scope: !1898, atomGroup: 410, atomRank: 1)
!1941 = !DILocation(line: 889, column: 22, scope: !1898, atomGroup: 412, atomRank: 1)
!1942 = !DILocation(line: 890, column: 24, scope: !1898, atomGroup: 414, atomRank: 2)
!1943 = !DILocation(line: 890, column: 22, scope: !1898, atomGroup: 414, atomRank: 1)
!1944 = !DILocation(line: 891, column: 21, scope: !1898, atomGroup: 415, atomRank: 1)
!1945 = !DILocation(line: 892, column: 21, scope: !1898, atomGroup: 416, atomRank: 1)
!1946 = !DILocation(line: 893, column: 13, scope: !1912, atomGroup: 417, atomRank: 1)
!1947 = !DILocation(line: 896, column: 1, scope: !1854)
!1948 = !DILocation(line: 896, column: 1, scope: !1854, atomGroup: 21, atomRank: 1)
!1949 = !DISubprogram(name: "HudGauge_UpdateHp", scope: !26, file: !26, line: 138, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1950 = !DISubprogram(name: "HudGfx_CallBegin", scope: !26, file: !26, line: 118, type: !1951, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1951 = !DISubroutineType(types: !1952)
!1952 = !{null, !1953}
!1953 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!1954 = !DISubprogram(name: "HudGfx_CallEnd", scope: !26, file: !26, line: 119, type: !1951, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1955 = distinct !DISubprogram(name: "HudGauge_DrawAura", scope: !26, file: !26, line: 936, type: !234, scopeLine: 936, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1956, keyInstructions: true)
!1956 = !{!1957, !1958, !1959}
!1957 = !DILocalVariable(name: "node", arg: 1, scope: !1955, file: !26, line: 936, type: !236)
!1958 = !DILocalVariable(name: "spr", scope: !1955, file: !26, line: 937, type: !158)
!1959 = !DILocalVariable(name: "i", scope: !1955, file: !26, line: 938, type: !12)
!1960 = !DILocation(line: 0, scope: !1955)
!1961 = !DILocation(line: 937, column: 40, scope: !1955)
!1962 = !DILocation(line: 937, column: 51, scope: !1955)
!1963 = !DILocation(line: 937, column: 40, scope: !1955, atomGroup: 1, atomRank: 2)
!1964 = !DILocation(line: 941, column: 28, scope: !1955)
!1965 = !DILocation(line: 941, column: 5, scope: !1955)
!1966 = !DILocation(line: 945, column: 5, scope: !1955)
!1967 = !DILocation(line: 947, column: 5, scope: !1955)
!1968 = !DILocation(line: 951, column: 21, scope: !1955)
!1969 = !DILocation(line: 951, column: 32, scope: !1955)
!1970 = !DILocation(line: 951, column: 20, scope: !1955)
!1971 = !DILocation(line: 951, column: 52, scope: !1955)
!1972 = !DILocation(line: 951, column: 41, scope: !1955)
!1973 = !DILocation(line: 951, column: 5, scope: !1955)
!1974 = !DILocation(line: 952, column: 21, scope: !1955)
!1975 = !DILocation(line: 952, column: 32, scope: !1955)
!1976 = !DILocation(line: 952, column: 20, scope: !1955)
!1977 = !DILocation(line: 952, column: 52, scope: !1955)
!1978 = !DILocation(line: 952, column: 41, scope: !1955)
!1979 = !DILocation(line: 952, column: 5, scope: !1955)
!1980 = !DILocation(line: 953, column: 21, scope: !1955)
!1981 = !DILocation(line: 953, column: 32, scope: !1955)
!1982 = !DILocation(line: 953, column: 20, scope: !1955)
!1983 = !DILocation(line: 953, column: 52, scope: !1955)
!1984 = !DILocation(line: 953, column: 41, scope: !1955)
!1985 = !DILocation(line: 953, column: 5, scope: !1955)
!1986 = !DILocation(line: 954, column: 21, scope: !1955)
!1987 = !DILocation(line: 954, column: 32, scope: !1955)
!1988 = !DILocation(line: 954, column: 20, scope: !1955)
!1989 = !DILocation(line: 954, column: 52, scope: !1955)
!1990 = !DILocation(line: 954, column: 41, scope: !1955)
!1991 = !DILocation(line: 954, column: 5, scope: !1955)
!1992 = !DILocation(line: 955, column: 21, scope: !1955)
!1993 = !DILocation(line: 955, column: 32, scope: !1955)
!1994 = !DILocation(line: 955, column: 20, scope: !1955)
!1995 = !DILocation(line: 955, column: 52, scope: !1955)
!1996 = !DILocation(line: 955, column: 41, scope: !1955)
!1997 = !DILocation(line: 955, column: 5, scope: !1955)
!1998 = !DILocation(line: 956, column: 21, scope: !1955)
!1999 = !DILocation(line: 956, column: 32, scope: !1955)
!2000 = !DILocation(line: 956, column: 20, scope: !1955)
!2001 = !DILocation(line: 956, column: 52, scope: !1955)
!2002 = !DILocation(line: 956, column: 41, scope: !1955)
!2003 = !DILocation(line: 956, column: 5, scope: !1955)
!2004 = !DILocation(line: 957, column: 27, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !1955, file: !26, line: 957, column: 5)
!2006 = !DILocation(line: 957, column: 19, scope: !2005, atomGroup: 450, atomRank: 1)
!2007 = !DILocation(line: 957, column: 5, scope: !1955, atomGroup: 451, atomRank: 1)
!2008 = !DILocation(line: 958, column: 30, scope: !2009)
!2009 = distinct !DILexicalBlock(scope: !2005, file: !26, line: 957, column: 42)
!2010 = !DILocation(line: 958, column: 24, scope: !2009)
!2011 = !DILocation(line: 958, column: 42, scope: !2009)
!2012 = !DILocation(line: 958, column: 53, scope: !2009)
!2013 = !DILocation(line: 958, column: 9, scope: !2009)
!2014 = !DILocation(line: 957, column: 38, scope: !2005, atomGroup: 5, atomRank: 2)
!2015 = !DILocation(line: 957, column: 19, scope: !2005, atomGroup: 3, atomRank: 1)
!2016 = !DILocation(line: 957, column: 5, scope: !1955, atomGroup: 4, atomRank: 1)
!2017 = distinct !{!2017, !2018, !2019}
!2018 = !DILocation(line: 957, column: 5, scope: !1955)
!2019 = !DILocation(line: 959, column: 5, scope: !1955)
!2020 = !DILocation(line: 960, column: 5, scope: !1955)
!2021 = !DILocation(line: 962, column: 5, scope: !1955)
!2022 = !DILocation(line: 966, column: 1, scope: !1955, atomGroup: 7, atomRank: 1)
!2023 = distinct !DISubprogram(name: "HudGauge_DrawWideFrame", scope: !26, file: !26, line: 836, type: !231, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2024, keyInstructions: true)
!2024 = !{!2025, !2026, !2027, !2028, !2029}
!2025 = !DILocalVariable(name: "spr", arg: 1, scope: !2023, file: !26, line: 836, type: !229)
!2026 = !DILocalVariable(name: "clear", arg: 2, scope: !2023, file: !26, line: 836, type: !8)
!2027 = !DILocalVariable(name: "extra", scope: !2023, file: !26, line: 837, type: !8)
!2028 = !DILocalVariable(name: "piece", scope: !2023, file: !26, line: 838, type: !159)
!2029 = !DILocalVariable(name: "i", scope: !2023, file: !26, line: 839, type: !8)
!2030 = distinct !DIAssignID()
!2031 = !DILocation(line: 0, scope: !2023)
!2032 = !DILocation(line: 831, column: 18, scope: !1873, inlinedAt: !2033, atomGroup: 1, atomRank: 2)
!2033 = distinct !DILocation(line: 837, column: 17, scope: !2023)
!2034 = !DILocation(line: 0, scope: !1873, inlinedAt: !2033)
!2035 = !DILocation(line: 832, column: 12, scope: !1873, inlinedAt: !2033)
!2036 = !DILocation(line: 832, column: 29, scope: !1873, inlinedAt: !2033, atomGroup: 3, atomRank: 2)
!2037 = !DILocation(line: 832, column: 34, scope: !1873, inlinedAt: !2033, atomGroup: 3, atomRank: 1)
!2038 = !DILocation(line: 838, column: 5, scope: !2023)
!2039 = !DILocation(line: 841, column: 9, scope: !2040, atomGroup: 421, atomRank: 1)
!2040 = distinct !DILexicalBlock(scope: !2023, file: !26, line: 841, column: 9)
!2041 = !DILocation(line: 832, column: 58, scope: !1873, inlinedAt: !2033)
!2042 = !DILocation(line: 832, column: 80, scope: !1873, inlinedAt: !2033)
!2043 = !DILocation(line: 841, column: 10, scope: !2040, atomGroup: 2, atomRank: 2)
!2044 = !DILocation(line: 841, column: 9, scope: !2040, atomGroup: 2, atomRank: 1)
!2045 = !DILocation(line: 842, column: 13, scope: !2046, atomGroup: 3, atomRank: 2)
!2046 = distinct !DILexicalBlock(scope: !2047, file: !26, line: 842, column: 13)
!2047 = distinct !DILexicalBlock(scope: !2040, file: !26, line: 841, column: 17)
!2048 = !DILocation(line: 842, column: 13, scope: !2046, atomGroup: 3, atomRank: 1)
!2049 = !DILocation(line: 842, column: 22, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2046, file: !26, line: 842, column: 20)
!2051 = !DILocation(line: 842, column: 53, scope: !2050)
!2052 = !DILocation(line: 843, column: 36, scope: !2053)
!2053 = distinct !DILexicalBlock(scope: !2046, file: !26, line: 843, column: 14)
!2054 = !DILocation(line: 843, column: 47, scope: !2053)
!2055 = !DILocation(line: 843, column: 16, scope: !2053)
!2056 = !DILocation(line: 832, column: 88, scope: !1873, inlinedAt: !2033)
!2057 = !DILocation(line: 0, scope: !1815, inlinedAt: !2058)
!2058 = distinct !DILocation(line: 846, column: 5, scope: !2023)
!2059 = !DILocation(line: 825, column: 48, scope: !1815, inlinedAt: !2058)
!2060 = !DILocation(line: 825, column: 59, scope: !1815, inlinedAt: !2058)
!2061 = !DILocation(line: 825, column: 67, scope: !1815, inlinedAt: !2058)
!2062 = !DILocation(line: 825, column: 83, scope: !1815, inlinedAt: !2058)
!2063 = !DILocation(line: 825, column: 43, scope: !1815, inlinedAt: !2058)
!2064 = !DILocation(line: 825, column: 5, scope: !1815, inlinedAt: !2058)
!2065 = !DILocation(line: 847, column: 5, scope: !2023, atomGroup: 423, atomRank: 1)
!2066 = !DILocation(line: 848, column: 17, scope: !2067, atomGroup: 8, atomRank: 1)
!2067 = distinct !DILexicalBlock(scope: !2068, file: !26, line: 847, column: 29)
!2068 = distinct !DILexicalBlock(scope: !2023, file: !26, line: 847, column: 5)
!2069 = distinct !DIAssignID()
!2070 = !DILocation(line: 852, column: 40, scope: !2071, atomGroup: 13, atomRank: 1)
!2071 = distinct !DILexicalBlock(scope: !2072, file: !26, line: 851, column: 16)
!2072 = distinct !DILexicalBlock(scope: !2067, file: !26, line: 849, column: 13)
!2073 = distinct !DIAssignID()
!2074 = !DILocation(line: 852, column: 26, scope: !2071, atomGroup: 12, atomRank: 1)
!2075 = distinct !DIAssignID()
!2076 = !DILocation(line: 853, column: 19, scope: !2077, atomGroup: 14, atomRank: 1)
!2077 = distinct !DILexicalBlock(scope: !2071, file: !26, line: 853, column: 17)
!2078 = !DILocation(line: 854, column: 44, scope: !2079, atomGroup: 16, atomRank: 1)
!2079 = distinct !DILexicalBlock(scope: !2077, file: !26, line: 853, column: 25)
!2080 = distinct !DIAssignID()
!2081 = distinct !DIAssignID()
!2082 = !DILocation(line: 855, column: 13, scope: !2079)
!2083 = !DILocation(line: 856, column: 44, scope: !2084, atomGroup: 19, atomRank: 1)
!2084 = distinct !DILexicalBlock(scope: !2085, file: !26, line: 855, column: 32)
!2085 = distinct !DILexicalBlock(scope: !2077, file: !26, line: 855, column: 24)
!2086 = distinct !DIAssignID()
!2087 = !DILocation(line: 856, column: 30, scope: !2084, atomGroup: 18, atomRank: 1)
!2088 = distinct !DIAssignID()
!2089 = !DILocation(line: 857, column: 29, scope: !2084, atomGroup: 20, atomRank: 1)
!2090 = distinct !DIAssignID()
!2091 = !DILocation(line: 859, column: 13, scope: !2084)
!2092 = !DILocation(line: 860, column: 29, scope: !2093, atomGroup: 22, atomRank: 1)
!2093 = distinct !DILexicalBlock(scope: !2085, file: !26, line: 859, column: 20)
!2094 = distinct !DIAssignID()
!2095 = !DILocation(line: 861, column: 30, scope: !2093, atomGroup: 23, atomRank: 1)
!2096 = distinct !DIAssignID()
!2097 = !DILocation(line: 862, column: 30, scope: !2093)
!2098 = !DILocation(line: 862, column: 30, scope: !2093, atomGroup: 24, atomRank: 2)
!2099 = !DILocation(line: 0, scope: !2077)
!2100 = !DILocation(line: 865, column: 13, scope: !2101, atomGroup: 25, atomRank: 1)
!2101 = distinct !DILexicalBlock(scope: !2067, file: !26, line: 865, column: 13)
!2102 = !DILocation(line: 866, column: 39, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2101, file: !26, line: 866, column: 14)
!2104 = !DILocation(line: 866, column: 50, scope: !2103)
!2105 = !DILocation(line: 866, column: 16, scope: !2103)
!2106 = !DILocation(line: 847, column: 25, scope: !2068, atomGroup: 26, atomRank: 2)
!2107 = !DILocation(line: 847, column: 19, scope: !2068, atomGroup: 6, atomRank: 1)
!2108 = !DILocation(line: 847, column: 5, scope: !2023, atomGroup: 7, atomRank: 1)
!2109 = distinct !{!2109, !2110, !2111, !2112}
!2110 = !DILocation(line: 847, column: 5, scope: !2023)
!2111 = !DILocation(line: 867, column: 5, scope: !2023)
!2112 = !{!"llvm.loop.peeled.count", i32 1}
!2113 = !DILocation(line: 865, column: 22, scope: !2114)
!2114 = distinct !DILexicalBlock(scope: !2101, file: !26, line: 865, column: 20)
!2115 = !DILocation(line: 847, column: 25, scope: !2068, atomGroup: 444, atomRank: 2)
!2116 = !DILocation(line: 847, column: 19, scope: !2068, atomGroup: 445, atomRank: 1)
!2117 = !DILocation(line: 847, column: 5, scope: !2023, atomGroup: 446, atomRank: 1)
!2118 = !DILocation(line: 0, scope: !1815, inlinedAt: !2119)
!2119 = distinct !DILocation(line: 868, column: 5, scope: !2023)
!2120 = !DILocation(line: 848, column: 17, scope: !2067, atomGroup: 447, atomRank: 1)
!2121 = !DILocation(line: 850, column: 40, scope: !2122, atomGroup: 448, atomRank: 1)
!2122 = distinct !DILexicalBlock(scope: !2072, file: !26, line: 849, column: 21)
!2123 = distinct !DIAssignID()
!2124 = !DILocation(line: 850, column: 26, scope: !2122, atomGroup: 449, atomRank: 1)
!2125 = distinct !DIAssignID()
!2126 = !DILocation(line: 865, column: 56, scope: !2114)
!2127 = !DILocation(line: 848, column: 17, scope: !2067, atomGroup: 424, atomRank: 1)
!2128 = !DILocation(line: 850, column: 40, scope: !2122, atomGroup: 438, atomRank: 1)
!2129 = !DILocation(line: 850, column: 26, scope: !2122, atomGroup: 439, atomRank: 1)
!2130 = !DILocation(line: 825, column: 48, scope: !1815, inlinedAt: !2119)
!2131 = !DILocation(line: 825, column: 59, scope: !1815, inlinedAt: !2119)
!2132 = !DILocation(line: 825, column: 67, scope: !1815, inlinedAt: !2119)
!2133 = !DILocation(line: 825, column: 83, scope: !1815, inlinedAt: !2119)
!2134 = !DILocation(line: 825, column: 43, scope: !1815, inlinedAt: !2119)
!2135 = !DILocation(line: 825, column: 5, scope: !1815, inlinedAt: !2119)
!2136 = !DILocation(line: 869, column: 1, scope: !2023)
!2137 = !DILocation(line: 869, column: 1, scope: !2023, atomGroup: 28, atomRank: 1)
!2138 = !DISubprogram(name: "HudSprite_Draw", scope: !26, file: !26, line: 133, type: !2139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2139 = !DISubroutineType(types: !2140)
!2140 = !{null, !229, !17, !8}
!2141 = distinct !DISubprogram(name: "HudGauge_DrawHpBarCount", scope: !26, file: !26, line: 969, type: !234, scopeLine: 969, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2142, keyInstructions: true)
!2142 = !{!2143, !2144}
!2143 = !DILocalVariable(name: "node", arg: 1, scope: !2141, file: !26, line: 969, type: !236)
!2144 = !DILocalVariable(name: "i", scope: !2141, file: !26, line: 970, type: !12)
!2145 = !DILocation(line: 0, scope: !2141)
!2146 = !DILocation(line: 972, column: 5, scope: !2141)
!2147 = !DILocation(line: 973, column: 27, scope: !2148)
!2148 = distinct !DILexicalBlock(scope: !2141, file: !26, line: 973, column: 5)
!2149 = !DILocation(line: 973, column: 19, scope: !2148, atomGroup: 452, atomRank: 1)
!2150 = !DILocation(line: 973, column: 5, scope: !2141, atomGroup: 453, atomRank: 1)
!2151 = !DILocation(line: 974, column: 30, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !2148, file: !26, line: 973, column: 42)
!2153 = !DILocation(line: 974, column: 24, scope: !2152)
!2154 = !DILocation(line: 974, column: 42, scope: !2152)
!2155 = !DILocation(line: 974, column: 53, scope: !2152)
!2156 = !DILocation(line: 974, column: 9, scope: !2152)
!2157 = !DILocation(line: 973, column: 38, scope: !2148, atomGroup: 4, atomRank: 2)
!2158 = !DILocation(line: 973, column: 19, scope: !2148, atomGroup: 2, atomRank: 1)
!2159 = !DILocation(line: 973, column: 5, scope: !2141, atomGroup: 3, atomRank: 1)
!2160 = distinct !{!2160, !2161, !2162}
!2161 = !DILocation(line: 973, column: 5, scope: !2141)
!2162 = !DILocation(line: 975, column: 5, scope: !2141)
!2163 = !DILocation(line: 976, column: 1, scope: !2141, atomGroup: 6, atomRank: 1)
!2164 = distinct !DISubprogram(name: "HudGauge_DrawBlast", scope: !26, file: !26, line: 979, type: !149, scopeLine: 979, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2165 = !DILocation(line: 980, column: 31, scope: !2164)
!2166 = !DILocation(line: 980, column: 42, scope: !2164)
!2167 = !DILocation(line: 980, column: 30, scope: !2164)
!2168 = !DILocation(line: 980, column: 5, scope: !2164)
!2169 = !DILocation(line: 981, column: 5, scope: !2164)
!2170 = !DILocation(line: 982, column: 21, scope: !2164)
!2171 = !DILocation(line: 982, column: 32, scope: !2164)
!2172 = !DILocation(line: 982, column: 20, scope: !2164)
!2173 = !DILocation(line: 982, column: 52, scope: !2164)
!2174 = !DILocation(line: 982, column: 41, scope: !2164)
!2175 = !DILocation(line: 982, column: 5, scope: !2164)
!2176 = !DILocation(line: 983, column: 21, scope: !2164)
!2177 = !DILocation(line: 983, column: 32, scope: !2164)
!2178 = !DILocation(line: 983, column: 20, scope: !2164)
!2179 = !DILocation(line: 983, column: 52, scope: !2164)
!2180 = !DILocation(line: 983, column: 41, scope: !2164)
!2181 = !DILocation(line: 983, column: 5, scope: !2164)
!2182 = !DILocation(line: 984, column: 5, scope: !2164)
!2183 = !DILocation(line: 985, column: 21, scope: !2164)
!2184 = !DILocation(line: 985, column: 32, scope: !2164)
!2185 = !DILocation(line: 985, column: 20, scope: !2164)
!2186 = !DILocation(line: 985, column: 52, scope: !2164)
!2187 = !DILocation(line: 985, column: 41, scope: !2164)
!2188 = !DILocation(line: 985, column: 5, scope: !2164)
!2189 = !DILocation(line: 986, column: 21, scope: !2164)
!2190 = !DILocation(line: 986, column: 32, scope: !2164)
!2191 = !DILocation(line: 986, column: 20, scope: !2164)
!2192 = !DILocation(line: 986, column: 52, scope: !2164)
!2193 = !DILocation(line: 986, column: 41, scope: !2164)
!2194 = !DILocation(line: 986, column: 5, scope: !2164)
!2195 = !DILocation(line: 987, column: 1, scope: !2164, atomGroup: 1, atomRank: 1)
!2196 = !DISubprogram(name: "HudSprite_DrawAlphaClear", scope: !26, file: !26, line: 131, type: !2197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2197 = !DISubroutineType(types: !2198)
!2198 = !{null, !229}
!2199 = distinct !DISubprogram(name: "HudGauge_ClearFaceTexMark", scope: !26, file: !26, line: 990, type: !149, scopeLine: 990, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2200, keyInstructions: true)
!2200 = !{!2201, !2202}
!2201 = !DILocalVariable(name: "i", scope: !2199, file: !26, line: 991, type: !8)
!2202 = !DILocalVariable(name: "tex", scope: !2203, file: !26, line: 995, type: !104)
!2203 = distinct !DILexicalBlock(scope: !2204, file: !26, line: 994, column: 41)
!2204 = distinct !DILexicalBlock(scope: !2205, file: !26, line: 994, column: 13)
!2205 = distinct !DILexicalBlock(scope: !2206, file: !26, line: 993, column: 29)
!2206 = distinct !DILexicalBlock(scope: !2199, file: !26, line: 993, column: 5)
!2207 = !DILocation(line: 0, scope: !2199)
!2208 = !DILocation(line: 994, column: 13, scope: !2204)
!2209 = !DILocation(line: 994, column: 24, scope: !2204)
!2210 = !DILocation(line: 994, column: 35, scope: !2204, atomGroup: 4, atomRank: 2)
!2211 = !DILocation(line: 994, column: 35, scope: !2204, atomGroup: 4, atomRank: 1)
!2212 = !DILocation(line: 995, column: 67, scope: !2203)
!2213 = !DILocation(line: 995, column: 67, scope: !2203, atomGroup: 5, atomRank: 2)
!2214 = !DILocation(line: 0, scope: !2203)
!2215 = !DILocation(line: 997, column: 27, scope: !2203)
!2216 = !DILocation(line: 997, column: 17, scope: !2203, atomGroup: 6, atomRank: 2)
!2217 = !DILocation(line: 998, column: 18, scope: !2203)
!2218 = !DILocation(line: 998, column: 23, scope: !2203, atomGroup: 7, atomRank: 1)
!2219 = !DILocation(line: 999, column: 9, scope: !2203)
!2220 = !DILocation(line: 994, column: 35, scope: !2204, atomGroup: 456, atomRank: 2)
!2221 = !DILocation(line: 994, column: 35, scope: !2204, atomGroup: 456, atomRank: 1)
!2222 = !DILocation(line: 995, column: 67, scope: !2203, atomGroup: 457, atomRank: 2)
!2223 = !DILocation(line: 997, column: 25, scope: !2203)
!2224 = !DILocation(line: 997, column: 17, scope: !2203, atomGroup: 458, atomRank: 2)
!2225 = !DILocation(line: 998, column: 23, scope: !2203, atomGroup: 459, atomRank: 1)
!2226 = !DILocation(line: 1001, column: 1, scope: !2199, atomGroup: 10, atomRank: 1)
!2227 = !DISubprogram(name: "Port_HudSwap", scope: !26, file: !26, line: 124, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2228 = !DISubroutineType(types: !2229)
!2229 = !{!9}
!2230 = distinct !DISubprogram(name: "HudGauge_DrawFace", scope: !26, file: !26, line: 1004, type: !234, scopeLine: 1004, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2231, keyInstructions: true)
!2231 = !{!2232, !2233, !2234, !2235, !2241, !2242, !2243, !2245}
!2232 = !DILocalVariable(name: "node", arg: 1, scope: !2230, file: !26, line: 1004, type: !236)
!2233 = !DILocalVariable(name: "i", scope: !2230, file: !26, line: 1005, type: !12)
!2234 = !DILocalVariable(name: "spr", scope: !2230, file: !26, line: 1006, type: !158)
!2235 = !DILocalVariable(name: "__r2l1", scope: !2236, file: !26, line: 1015, type: !9)
!2236 = distinct !DILexicalBlock(scope: !2237, file: !26, line: 1015, column: 14)
!2237 = distinct !DILexicalBlock(scope: !2238, file: !26, line: 1011, column: 46)
!2238 = distinct !DILexicalBlock(scope: !2239, file: !26, line: 1011, column: 9)
!2239 = distinct !DILexicalBlock(scope: !2240, file: !26, line: 1009, column: 51)
!2240 = distinct !DILexicalBlock(scope: !2230, file: !26, line: 1009, column: 9)
!2241 = !DILocalVariable(name: "__r2l2", scope: !2236, file: !26, line: 1015, type: !97)
!2242 = !DILocalVariable(name: "__r2l3", scope: !2236, file: !26, line: 1015, type: !158)
!2243 = !DILocalVariable(name: "__r2l4", scope: !2244, file: !26, line: 1021, type: !9)
!2244 = distinct !DILexicalBlock(scope: !2237, file: !26, line: 1021, column: 14)
!2245 = !DILocalVariable(name: "__r2l5", scope: !2244, file: !26, line: 1021, type: !158)
!2246 = !DILocation(line: 0, scope: !2230)
!2247 = !DILocation(line: 1008, column: 43, scope: !2230)
!2248 = !DILocation(line: 1008, column: 54, scope: !2230)
!2249 = !DILocation(line: 1008, column: 69, scope: !2230)
!2250 = !DILocation(line: 1008, column: 76, scope: !2230)
!2251 = !DILocation(line: 1008, column: 76, scope: !2230, atomGroup: 1, atomRank: 2)
!2252 = !DILocation(line: 1008, column: 16, scope: !2230)
!2253 = !DILocation(line: 1008, column: 5, scope: !2230)
!2254 = !DILocation(line: 1008, column: 41, scope: !2230, atomGroup: 1, atomRank: 1)
!2255 = !DILocation(line: 1009, column: 9, scope: !2240)
!2256 = !DILocation(line: 1009, column: 20, scope: !2240)
!2257 = !DILocation(line: 1009, column: 39, scope: !2240)
!2258 = !DILocation(line: 1009, column: 45, scope: !2240, atomGroup: 2, atomRank: 2)
!2259 = !DILocation(line: 1009, column: 45, scope: !2240, atomGroup: 2, atomRank: 1)
!2260 = !DILocation(line: 0, scope: !2199, inlinedAt: !2261)
!2261 = distinct !DILocation(line: 1010, column: 9, scope: !2239)
!2262 = !DILocation(line: 994, column: 13, scope: !2204, inlinedAt: !2261)
!2263 = !DILocation(line: 994, column: 35, scope: !2204, inlinedAt: !2261, atomGroup: 4, atomRank: 2)
!2264 = !DILocation(line: 994, column: 35, scope: !2204, inlinedAt: !2261, atomGroup: 4, atomRank: 1)
!2265 = !DILocation(line: 995, column: 67, scope: !2203, inlinedAt: !2261)
!2266 = !DILocation(line: 995, column: 67, scope: !2203, inlinedAt: !2261, atomGroup: 5, atomRank: 2)
!2267 = !DILocation(line: 0, scope: !2203, inlinedAt: !2261)
!2268 = !DILocation(line: 997, column: 27, scope: !2203, inlinedAt: !2261)
!2269 = !DILocation(line: 997, column: 17, scope: !2203, inlinedAt: !2261, atomGroup: 6, atomRank: 2)
!2270 = !DILocation(line: 998, column: 18, scope: !2203, inlinedAt: !2261)
!2271 = !DILocation(line: 998, column: 23, scope: !2203, inlinedAt: !2261, atomGroup: 7, atomRank: 1)
!2272 = !DILocation(line: 999, column: 9, scope: !2203, inlinedAt: !2261)
!2273 = !DILocation(line: 994, column: 35, scope: !2204, inlinedAt: !2261, atomGroup: 456, atomRank: 2)
!2274 = !DILocation(line: 994, column: 35, scope: !2204, inlinedAt: !2261, atomGroup: 456, atomRank: 1)
!2275 = !DILocation(line: 995, column: 67, scope: !2203, inlinedAt: !2261, atomGroup: 457, atomRank: 2)
!2276 = !DILocation(line: 997, column: 25, scope: !2203, inlinedAt: !2261)
!2277 = !DILocation(line: 997, column: 17, scope: !2203, inlinedAt: !2261, atomGroup: 458, atomRank: 2)
!2278 = !DILocation(line: 998, column: 23, scope: !2203, inlinedAt: !2261, atomGroup: 459, atomRank: 1)
!2279 = !DILocation(line: 1011, column: 31, scope: !2238)
!2280 = !DILocation(line: 1011, column: 23, scope: !2238, atomGroup: 463, atomRank: 1)
!2281 = !DILocation(line: 1011, column: 9, scope: !2239, atomGroup: 464, atomRank: 1)
!2282 = !DILocation(line: 1012, column: 25, scope: !2237)
!2283 = !DILocation(line: 1012, column: 19, scope: !2237)
!2284 = !DILocation(line: 1012, column: 19, scope: !2237, atomGroup: 6, atomRank: 2)
!2285 = !DILocation(line: 1015, column: 40, scope: !2236)
!2286 = !DILocation(line: 1015, column: 51, scope: !2236)
!2287 = !DILocation(line: 1015, column: 59, scope: !2236)
!2288 = !DILocation(line: 1015, column: 57, scope: !2236, atomGroup: 7, atomRank: 2)
!2289 = !DILocation(line: 0, scope: !2236)
!2290 = !DILocation(line: 1015, column: 99, scope: !2236)
!2291 = !DILocation(line: 1015, column: 110, scope: !2236)
!2292 = !DILocation(line: 1015, column: 129, scope: !2236)
!2293 = !DILocation(line: 1015, column: 99, scope: !2236, atomGroup: 8, atomRank: 2)
!2294 = !DILocation(line: 1015, column: 183, scope: !2236)
!2295 = !DILocation(line: 1015, column: 191, scope: !2236)
!2296 = !DILocation(line: 1015, column: 165, scope: !2236)
!2297 = !DILocation(line: 1016, column: 33, scope: !2298)
!2298 = distinct !DILexicalBlock(scope: !2237, file: !26, line: 1016, column: 17)
!2299 = !DILocation(line: 1016, column: 45, scope: !2298, atomGroup: 10, atomRank: 2)
!2300 = !DILocation(line: 1016, column: 33, scope: !2298, atomGroup: 10, atomRank: 1)
!2301 = !DILocation(line: 1016, column: 82, scope: !2298)
!2302 = !DILocation(line: 1016, column: 93, scope: !2298)
!2303 = !DILocation(line: 1016, column: 66, scope: !2298)
!2304 = !DILocation(line: 1016, column: 17, scope: !2298)
!2305 = !DILocation(line: 1016, column: 102, scope: !2298)
!2306 = !DILocation(line: 1016, column: 109, scope: !2298)
!2307 = !DILocation(line: 1016, column: 109, scope: !2298, atomGroup: 11, atomRank: 2)
!2308 = !DILocation(line: 1016, column: 109, scope: !2298, atomGroup: 11, atomRank: 1)
!2309 = !DILocation(line: 1017, column: 17, scope: !2310)
!2310 = distinct !DILexicalBlock(scope: !2298, file: !26, line: 1016, column: 120)
!2311 = !DILocation(line: 1018, column: 13, scope: !2310)
!2312 = !DILocation(line: 1019, column: 17, scope: !2313)
!2313 = distinct !DILexicalBlock(scope: !2298, file: !26, line: 1018, column: 20)
!2314 = !DILocation(line: 1021, column: 40, scope: !2244)
!2315 = !DILocation(line: 1021, column: 51, scope: !2244)
!2316 = !DILocation(line: 1021, column: 59, scope: !2244)
!2317 = !DILocation(line: 1021, column: 57, scope: !2244, atomGroup: 12, atomRank: 2)
!2318 = !DILocation(line: 0, scope: !2244)
!2319 = !DILocation(line: 1021, column: 105, scope: !2244)
!2320 = !DILocation(line: 1022, column: 35, scope: !2237)
!2321 = !DILocation(line: 1022, column: 46, scope: !2237)
!2322 = !DILocation(line: 1022, column: 65, scope: !2237)
!2323 = !DILocation(line: 1022, column: 13, scope: !2237)
!2324 = !DILocation(line: 1011, column: 42, scope: !2238, atomGroup: 14, atomRank: 2)
!2325 = !DILocation(line: 1011, column: 23, scope: !2238, atomGroup: 4, atomRank: 1)
!2326 = !DILocation(line: 1011, column: 9, scope: !2239, atomGroup: 5, atomRank: 1)
!2327 = distinct !{!2327, !2328, !2329}
!2328 = !DILocation(line: 1011, column: 9, scope: !2239)
!2329 = !DILocation(line: 1023, column: 9, scope: !2239)
!2330 = !DILocation(line: 1025, column: 1, scope: !2230, atomGroup: 16, atomRank: 1)
!2331 = !DISubprogram(name: "BtlCtrl_GetObj", scope: !26, file: !26, line: 139, type: !2332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2332 = !DISubroutineType(types: !2333)
!2333 = !{!2334, !8}
!2334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!2335 = !DISubprogram(name: "HudSprite_SetMirror", scope: !26, file: !26, line: 129, type: !231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2336 = !DISubprogram(name: "HudSprite_DrawAt", scope: !26, file: !26, line: 132, type: !2337, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2337 = !DISubroutineType(types: !2338)
!2338 = !{null, !229, !17, !8, !8, !8}
!2339 = distinct !DISubprogram(name: "HudGauge_DrawSprites", scope: !26, file: !26, line: 1028, type: !234, scopeLine: 1028, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2340, keyInstructions: true)
!2340 = !{!2341, !2342}
!2341 = !DILocalVariable(name: "node", arg: 1, scope: !2339, file: !26, line: 1028, type: !236)
!2342 = !DILocalVariable(name: "i", scope: !2339, file: !26, line: 1029, type: !12)
!2343 = !DILocation(line: 0, scope: !2339)
!2344 = !DILocation(line: 1031, column: 27, scope: !2345)
!2345 = distinct !DILexicalBlock(scope: !2339, file: !26, line: 1031, column: 5)
!2346 = !DILocation(line: 1031, column: 19, scope: !2345, atomGroup: 465, atomRank: 1)
!2347 = !DILocation(line: 1031, column: 5, scope: !2339, atomGroup: 466, atomRank: 1)
!2348 = !DILocation(line: 1033, column: 19, scope: !2349)
!2349 = distinct !DILexicalBlock(scope: !2350, file: !26, line: 1033, column: 13)
!2350 = distinct !DILexicalBlock(scope: !2345, file: !26, line: 1031, column: 42)
!2351 = !DILocation(line: 1033, column: 13, scope: !2349)
!2352 = !DILocation(line: 1033, column: 34, scope: !2349)
!2353 = !DILocation(line: 1033, column: 45, scope: !2349)
!2354 = !DILocation(line: 1033, column: 30, scope: !2349, atomGroup: 4, atomRank: 2)
!2355 = !DILocation(line: 0, scope: !2350)
!2356 = !DILocation(line: 1033, column: 30, scope: !2349, atomGroup: 4, atomRank: 1)
!2357 = !DILocation(line: 1034, column: 13, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2349, file: !26, line: 1033, column: 53)
!2359 = !DILocation(line: 1035, column: 13, scope: !2358, atomGroup: 5, atomRank: 1)
!2360 = !DILocation(line: 1038, column: 53, scope: !2350)
!2361 = !DILocation(line: 1038, column: 42, scope: !2350)
!2362 = !DILocation(line: 1038, column: 9, scope: !2350)
!2363 = !DILocation(line: 1039, column: 5, scope: !2350, atomGroup: 7, atomRank: 1)
!2364 = !DILocation(line: 1031, column: 38, scope: !2345, atomGroup: 6, atomRank: 2)
!2365 = !DILocation(line: 1031, column: 19, scope: !2345, atomGroup: 2, atomRank: 1)
!2366 = !DILocation(line: 1031, column: 5, scope: !2339, atomGroup: 3, atomRank: 1)
!2367 = distinct !{!2367, !2368, !2369}
!2368 = !DILocation(line: 1031, column: 5, scope: !2339)
!2369 = !DILocation(line: 1039, column: 5, scope: !2339)
!2370 = !DILocation(line: 1040, column: 1, scope: !2339, atomGroup: 8, atomRank: 1)
!2371 = distinct !DISubprogram(name: "HudGauge_SelectSide", scope: !26, file: !26, line: 1052, type: !1816, scopeLine: 1052, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2372, keyInstructions: true)
!2372 = !{!2373, !2374, !2375}
!2373 = !DILocalVariable(name: "side", arg: 1, scope: !2371, file: !26, line: 1052, type: !8)
!2374 = !DILocalVariable(name: "flip", scope: !2371, file: !26, line: 1053, type: !8)
!2375 = !DILocalVariable(name: "i", scope: !2371, file: !26, line: 1054, type: !8)
!2376 = !DILocation(line: 0, scope: !2371)
!2377 = !DILocation(line: 1053, column: 26, scope: !2371)
!2378 = !DILocation(line: 1053, column: 42, scope: !2371, atomGroup: 1, atomRank: 3)
!2379 = !DILocation(line: 1053, column: 42, scope: !2371, atomGroup: 1, atomRank: 2)
!2380 = !DILocation(line: 1056, column: 5, scope: !2371)
!2381 = !DILocation(line: 1056, column: 16, scope: !2371)
!2382 = !DILocation(line: 1056, column: 21, scope: !2371, atomGroup: 2, atomRank: 1)
!2383 = !DILocation(line: 1058, column: 29, scope: !2371)
!2384 = !DILocation(line: 1058, column: 19, scope: !2371)
!2385 = !DILocation(line: 1058, column: 5, scope: !2371)
!2386 = !DILocation(line: 1060, column: 30, scope: !2371)
!2387 = !DILocation(line: 1060, column: 41, scope: !2371)
!2388 = !DILocation(line: 1060, column: 46, scope: !2371)
!2389 = !DILocation(line: 1060, column: 52, scope: !2371)
!2390 = !DILocation(line: 1060, column: 66, scope: !2371)
!2391 = !DILocation(line: 1060, column: 58, scope: !2371, atomGroup: 3, atomRank: 2)
!2392 = !DILocation(line: 1060, column: 27, scope: !2371, atomGroup: 3, atomRank: 1)
!2393 = !DILocation(line: 1061, column: 26, scope: !2371)
!2394 = !DILocation(line: 1061, column: 37, scope: !2371)
!2395 = !DILocation(line: 1061, column: 25, scope: !2371)
!2396 = !DILocation(line: 1061, column: 5, scope: !2371)
!2397 = !DILocation(line: 1062, column: 26, scope: !2371)
!2398 = !DILocation(line: 1062, column: 37, scope: !2371)
!2399 = !DILocation(line: 1062, column: 25, scope: !2371)
!2400 = !DILocation(line: 1062, column: 5, scope: !2371)
!2401 = !DILocation(line: 1064, column: 30, scope: !2402)
!2402 = distinct !DILexicalBlock(scope: !2403, file: !26, line: 1063, column: 29)
!2403 = distinct !DILexicalBlock(scope: !2371, file: !26, line: 1063, column: 5)
!2404 = !DILocation(line: 1064, column: 41, scope: !2402)
!2405 = !DILocation(line: 1064, column: 29, scope: !2402)
!2406 = !DILocation(line: 1064, column: 9, scope: !2402)
!2407 = !DILocation(line: 1066, column: 1, scope: !2371, atomGroup: 9, atomRank: 1)
!2408 = !DISubprogram(name: "Port_GsMarker", scope: !26, file: !26, line: 1049, type: !1816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2409 = distinct !DISubprogram(name: "HudGauge_SetHp", scope: !26, file: !26, line: 1069, type: !2410, scopeLine: 1069, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2412, keyInstructions: true)
!2410 = !DISubroutineType(types: !2411)
!2411 = !{null, !8, !8}
!2412 = !{!2413, !2414}
!2413 = !DILocalVariable(name: "side", arg: 1, scope: !2409, file: !26, line: 1069, type: !8)
!2414 = !DILocalVariable(name: "hp", arg: 2, scope: !2409, file: !26, line: 1069, type: !8)
!2415 = !DILocation(line: 0, scope: !2409)
!2416 = !DILocation(line: 1070, column: 5, scope: !2409)
!2417 = !DILocation(line: 1070, column: 16, scope: !2409)
!2418 = !DILocation(line: 1070, column: 25, scope: !2409, atomGroup: 1, atomRank: 1)
!2419 = !DILocation(line: 1071, column: 1, scope: !2409, atomGroup: 2, atomRank: 1)
!2420 = distinct !DISubprogram(name: "HudGauge_SetKi", scope: !26, file: !26, line: 1074, type: !2410, scopeLine: 1074, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2421, keyInstructions: true)
!2421 = !{!2422, !2423}
!2422 = !DILocalVariable(name: "side", arg: 1, scope: !2420, file: !26, line: 1074, type: !8)
!2423 = !DILocalVariable(name: "ki", arg: 2, scope: !2420, file: !26, line: 1074, type: !8)
!2424 = !DILocation(line: 0, scope: !2420)
!2425 = !DILocation(line: 1075, column: 9, scope: !2426)
!2426 = distinct !DILexicalBlock(scope: !2420, file: !26, line: 1075, column: 9)
!2427 = !DILocation(line: 1075, column: 20, scope: !2426)
!2428 = !DILocation(line: 1075, column: 29, scope: !2426)
!2429 = !DILocation(line: 1075, column: 42, scope: !2426)
!2430 = !DILocation(line: 1075, column: 37, scope: !2426, atomGroup: 1, atomRank: 2)
!2431 = !DILocation(line: 1075, column: 37, scope: !2426, atomGroup: 1, atomRank: 1)
!2432 = !DILocation(line: 1076, column: 32, scope: !2433)
!2433 = distinct !DILexicalBlock(scope: !2426, file: !26, line: 1075, column: 51)
!2434 = !DILocation(line: 1076, column: 21, scope: !2433)
!2435 = !DILocation(line: 1076, column: 20, scope: !2433)
!2436 = !DILocation(line: 1076, column: 9, scope: !2433)
!2437 = !DILocation(line: 1077, column: 16, scope: !2438, atomGroup: 2, atomRank: 2)
!2438 = distinct !DILexicalBlock(scope: !2433, file: !26, line: 1077, column: 13)
!2439 = !DILocation(line: 1081, column: 5, scope: !2420)
!2440 = !DILocation(line: 1077, column: 16, scope: !2438, atomGroup: 2, atomRank: 1)
!2441 = !DILocation(line: 1078, column: 36, scope: !2442)
!2442 = distinct !DILexicalBlock(scope: !2438, file: !26, line: 1077, column: 25)
!2443 = !DILocation(line: 1078, column: 25, scope: !2442)
!2444 = !DILocation(line: 1078, column: 24, scope: !2442)
!2445 = !DILocation(line: 1078, column: 13, scope: !2442)
!2446 = !DILocation(line: 1079, column: 9, scope: !2442)
!2447 = !DILocation(line: 1081, column: 16, scope: !2420)
!2448 = !DILocation(line: 1081, column: 25, scope: !2420, atomGroup: 3, atomRank: 1)
!2449 = !DILocation(line: 1082, column: 1, scope: !2420, atomGroup: 4, atomRank: 1)
!2450 = distinct !DISubprogram(name: "HudGauge_SetMaxPower", scope: !26, file: !26, line: 1084, type: !2410, scopeLine: 1084, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2451, keyInstructions: true)
!2451 = !{!2452, !2453}
!2452 = !DILocalVariable(name: "side", arg: 1, scope: !2450, file: !26, line: 1084, type: !8)
!2453 = !DILocalVariable(name: "value", arg: 2, scope: !2450, file: !26, line: 1084, type: !8)
!2454 = !DILocation(line: 0, scope: !2450)
!2455 = !DILocation(line: 1085, column: 5, scope: !2450)
!2456 = !DILocation(line: 1085, column: 16, scope: !2450)
!2457 = !DILocation(line: 1085, column: 31, scope: !2450, atomGroup: 1, atomRank: 1)
!2458 = !DILocation(line: 1086, column: 1, scope: !2450, atomGroup: 2, atomRank: 1)
!2459 = distinct !DISubprogram(name: "HudGauge_SetBlast", scope: !26, file: !26, line: 1089, type: !2410, scopeLine: 1089, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2460, keyInstructions: true)
!2460 = !{!2461, !2462}
!2461 = !DILocalVariable(name: "side", arg: 1, scope: !2459, file: !26, line: 1089, type: !8)
!2462 = !DILocalVariable(name: "blast", arg: 2, scope: !2459, file: !26, line: 1089, type: !8)
!2463 = !DILocation(line: 0, scope: !2459)
!2464 = !DILocation(line: 1090, column: 9, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !2459, file: !26, line: 1090, column: 9)
!2466 = !DILocation(line: 1090, column: 20, scope: !2465)
!2467 = !DILocation(line: 1090, column: 32, scope: !2465)
!2468 = !DILocation(line: 1090, column: 49, scope: !2465)
!2469 = !DILocation(line: 1090, column: 41, scope: !2465, atomGroup: 1, atomRank: 2)
!2470 = !DILocation(line: 1090, column: 41, scope: !2465, atomGroup: 1, atomRank: 1)
!2471 = !DILocation(line: 1091, column: 32, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2465, file: !26, line: 1090, column: 59)
!2473 = !DILocation(line: 1091, column: 21, scope: !2472)
!2474 = !DILocation(line: 1091, column: 20, scope: !2472)
!2475 = !DILocation(line: 1091, column: 9, scope: !2472)
!2476 = !DILocation(line: 1093, column: 5, scope: !2459)
!2477 = !DILocation(line: 1092, column: 5, scope: !2472)
!2478 = !DILocation(line: 1093, column: 16, scope: !2459)
!2479 = !DILocation(line: 1093, column: 28, scope: !2459, atomGroup: 2, atomRank: 1)
!2480 = !DILocation(line: 1094, column: 1, scope: !2459, atomGroup: 3, atomRank: 1)
!2481 = distinct !DISubprogram(name: "HudGauge_SetStatIcons", scope: !26, file: !26, line: 1098, type: !1855, scopeLine: 1098, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2482, keyInstructions: true)
!2482 = !{!2483, !2484, !2485, !2486, !2487}
!2483 = !DILocalVariable(name: "side", arg: 1, scope: !2481, file: !26, line: 1098, type: !8)
!2484 = !DILocalVariable(name: "mask", arg: 2, scope: !2481, file: !26, line: 1098, type: !8)
!2485 = !DILocalVariable(name: "pos", arg: 3, scope: !2481, file: !26, line: 1098, type: !8)
!2486 = !DILocalVariable(name: "n", scope: !2481, file: !26, line: 1099, type: !8)
!2487 = !DILocalVariable(name: "i", scope: !2481, file: !26, line: 1100, type: !8)
!2488 = !DILocation(line: 0, scope: !2481)
!2489 = !DILocation(line: 1102, column: 17, scope: !2490)
!2490 = distinct !DILexicalBlock(scope: !2481, file: !26, line: 1102, column: 9)
!2491 = !DILocation(line: 1102, column: 28, scope: !2490)
!2492 = !DILocation(line: 1102, column: 14, scope: !2490, atomGroup: 2, atomRank: 2)
!2493 = !DILocation(line: 1102, column: 43, scope: !2490, atomGroup: 2, atomRank: 1)
!2494 = !DILocation(line: 1109, column: 38, scope: !2481)
!2495 = !DILocation(line: 1109, column: 103, scope: !2481)
!2496 = !DILocation(line: 1103, column: 20, scope: !2490)
!2497 = !DILocation(line: 1103, column: 9, scope: !2490)
!2498 = !DILocation(line: 1104, column: 20, scope: !2490)
!2499 = !DILocation(line: 1104, column: 41, scope: !2490)
!2500 = !DILocation(line: 1104, column: 30, scope: !2490)
!2501 = !DILocation(line: 1104, column: 85, scope: !2490)
!2502 = !DILocation(line: 1104, column: 83, scope: !2490)
!2503 = !DILocation(line: 1104, column: 27, scope: !2490)
!2504 = !DILocation(line: 1103, column: 34, scope: !2490, atomGroup: 3, atomRank: 2)
!2505 = !DILocation(line: 1102, column: 43, scope: !2490, atomGroup: 3, atomRank: 1)
!2506 = !DILocation(line: 1107, column: 16, scope: !2481)
!2507 = !DILocation(line: 1107, column: 5, scope: !2481)
!2508 = !DILocation(line: 1107, column: 31, scope: !2481, atomGroup: 5, atomRank: 1)
!2509 = !DILocation(line: 1108, column: 5, scope: !2481)
!2510 = !DILocation(line: 1108, column: 16, scope: !2481)
!2511 = !DILocation(line: 1108, column: 31, scope: !2481, atomGroup: 6, atomRank: 1)
!2512 = !DILocation(line: 1109, column: 48, scope: !2481)
!2513 = !DILocation(line: 1109, column: 59, scope: !2481)
!2514 = !DILocation(line: 1109, column: 87, scope: !2481)
!2515 = !DILocation(line: 1109, column: 76, scope: !2481)
!2516 = !DILocation(line: 1109, column: 74, scope: !2481)
!2517 = !DILocation(line: 1109, column: 101, scope: !2481)
!2518 = !DILocation(line: 1109, column: 45, scope: !2481, atomGroup: 7, atomRank: 2)
!2519 = !DILocation(line: 1109, column: 30, scope: !2481, atomGroup: 7, atomRank: 1)
!2520 = !DILocation(line: 1110, column: 5, scope: !2481)
!2521 = !DILocation(line: 1110, column: 16, scope: !2481)
!2522 = !DILocation(line: 1110, column: 32, scope: !2481, atomGroup: 8, atomRank: 1)
!2523 = !DILocation(line: 1111, column: 12, scope: !2481)
!2524 = !DILocation(line: 1111, column: 23, scope: !2481)
!2525 = !DILocation(line: 1111, column: 50, scope: !2481)
!2526 = !DILocation(line: 1111, column: 39, scope: !2481)
!2527 = !DILocation(line: 1111, column: 5, scope: !2481)
!2528 = !DILocation(line: 1113, column: 13, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2530, file: !26, line: 1113, column: 13)
!2530 = distinct !DILexicalBlock(scope: !2531, file: !26, line: 1112, column: 29)
!2531 = distinct !DILexicalBlock(scope: !2481, file: !26, line: 1112, column: 5)
!2532 = !DILocation(line: 1113, column: 24, scope: !2529)
!2533 = !DILocation(line: 1113, column: 39, scope: !2529)
!2534 = !DILocation(line: 0, scope: !2529)
!2535 = !DILocation(line: 1113, column: 39, scope: !2529, atomGroup: 480, atomRank: 1)
!2536 = !DILocation(line: 1113, column: 39, scope: !2529, atomGroup: 487, atomRank: 1)
!2537 = !DILocation(line: 1120, column: 1, scope: !2481, atomGroup: 18, atomRank: 1)
!2538 = !DISubprogram(name: "memcpy", scope: !26, file: !26, line: 115, type: !2539, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2539 = !DISubroutineType(types: !2540)
!2540 = !{!17, !17, !2541, !12}
!2541 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2542, size: 64)
!2542 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!2543 = distinct !DISubprogram(name: "HudGauge_SetKiReserve", scope: !26, file: !26, line: 1122, type: !2410, scopeLine: 1122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2544, keyInstructions: true)
!2544 = !{!2545, !2546}
!2545 = !DILocalVariable(name: "side", arg: 1, scope: !2543, file: !26, line: 1122, type: !8)
!2546 = !DILocalVariable(name: "value", arg: 2, scope: !2543, file: !26, line: 1122, type: !8)
!2547 = !DILocation(line: 0, scope: !2543)
!2548 = !DILocation(line: 1123, column: 5, scope: !2543)
!2549 = !DILocation(line: 1123, column: 16, scope: !2543)
!2550 = !DILocation(line: 1123, column: 32, scope: !2543, atomGroup: 1, atomRank: 1)
!2551 = !DILocation(line: 1124, column: 1, scope: !2543, atomGroup: 2, atomRank: 1)
!2552 = distinct !DISubprogram(name: "HudGauge_ShakeHp", scope: !26, file: !26, line: 1128, type: !2553, scopeLine: 1128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2555, keyInstructions: true)
!2553 = !DISubroutineType(types: !2554)
!2554 = !{null, !8, !21, !21}
!2555 = !{!2556, !2557, !2558}
!2556 = !DILocalVariable(name: "side", arg: 1, scope: !2552, file: !26, line: 1128, type: !8)
!2557 = !DILocalVariable(name: "count", arg: 2, scope: !2552, file: !26, line: 1128, type: !21)
!2558 = !DILocalVariable(name: "amp", arg: 3, scope: !2552, file: !26, line: 1128, type: !21)
!2559 = !DILocation(line: 0, scope: !2552)
!2560 = !DILocation(line: 1129, column: 5, scope: !2552)
!2561 = !DILocation(line: 1129, column: 16, scope: !2552)
!2562 = !DILocation(line: 1129, column: 37, scope: !2552, atomGroup: 1, atomRank: 1)
!2563 = !DILocation(line: 1130, column: 5, scope: !2552)
!2564 = !DILocation(line: 1130, column: 31, scope: !2552)
!2565 = !DILocation(line: 1130, column: 35, scope: !2552, atomGroup: 2, atomRank: 1)
!2566 = !DILocation(line: 1131, column: 5, scope: !2552)
!2567 = !DILocation(line: 1131, column: 37, scope: !2552, atomGroup: 3, atomRank: 1)
!2568 = !DILocation(line: 1132, column: 5, scope: !2552)
!2569 = !DILocation(line: 1132, column: 31, scope: !2552)
!2570 = !DILocation(line: 1132, column: 35, scope: !2552, atomGroup: 4, atomRank: 1)
!2571 = !DILocation(line: 1133, column: 1, scope: !2552, atomGroup: 5, atomRank: 1)
!2572 = distinct !DISubprogram(name: "HudGauge_ShakeKi", scope: !26, file: !26, line: 1136, type: !2553, scopeLine: 1136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2573, keyInstructions: true)
!2573 = !{!2574, !2575, !2576}
!2574 = !DILocalVariable(name: "side", arg: 1, scope: !2572, file: !26, line: 1136, type: !8)
!2575 = !DILocalVariable(name: "count", arg: 2, scope: !2572, file: !26, line: 1136, type: !21)
!2576 = !DILocalVariable(name: "amp", arg: 3, scope: !2572, file: !26, line: 1136, type: !21)
!2577 = !DILocation(line: 0, scope: !2572)
!2578 = !DILocation(line: 1137, column: 5, scope: !2572)
!2579 = !DILocation(line: 1137, column: 16, scope: !2572)
!2580 = !DILocation(line: 1137, column: 37, scope: !2572, atomGroup: 1, atomRank: 1)
!2581 = !DILocation(line: 1138, column: 5, scope: !2572)
!2582 = !DILocation(line: 1138, column: 31, scope: !2572)
!2583 = !DILocation(line: 1138, column: 35, scope: !2572, atomGroup: 2, atomRank: 1)
!2584 = !DILocation(line: 1139, column: 5, scope: !2572)
!2585 = !DILocation(line: 1139, column: 37, scope: !2572, atomGroup: 3, atomRank: 1)
!2586 = !DILocation(line: 1140, column: 5, scope: !2572)
!2587 = !DILocation(line: 1140, column: 31, scope: !2572)
!2588 = !DILocation(line: 1140, column: 35, scope: !2572, atomGroup: 4, atomRank: 1)
!2589 = !DILocation(line: 1141, column: 1, scope: !2572, atomGroup: 5, atomRank: 1)
!2590 = distinct !DISubprogram(name: "HudGauge_SetFighter", scope: !26, file: !26, line: 1143, type: !2591, scopeLine: 1143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2593, keyInstructions: true)
!2591 = !DISubroutineType(types: !2592)
!2592 = !{null, !8, !2334}
!2593 = !{!2594, !2595}
!2594 = !DILocalVariable(name: "side", arg: 1, scope: !2590, file: !26, line: 1143, type: !8)
!2595 = !DILocalVariable(name: "obj", arg: 2, scope: !2590, file: !26, line: 1143, type: !2334)
!2596 = !DILocation(line: 0, scope: !2590)
!2597 = !DILocation(line: 1144, column: 28, scope: !2590, atomGroup: 1, atomRank: 2)
!2598 = !DILocation(line: 1144, column: 5, scope: !2590)
!2599 = !DILocation(line: 1144, column: 16, scope: !2590)
!2600 = !DILocation(line: 1144, column: 26, scope: !2590, atomGroup: 1, atomRank: 1)
!2601 = !DILocation(line: 1145, column: 1, scope: !2590, atomGroup: 2, atomRank: 1)
!2602 = distinct !DISubprogram(name: "HudGauge_SlideOut", scope: !26, file: !26, line: 1148, type: !2603, scopeLine: 1148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2605, keyInstructions: true)
!2603 = !DISubroutineType(types: !2604)
!2604 = !{null, !10}
!2605 = !{!2606}
!2606 = !DILocalVariable(name: "seconds", arg: 1, scope: !2602, file: !26, line: 1148, type: !10)
!2607 = !DILocation(line: 0, scope: !2602)
!2608 = !DILocation(line: 1149, column: 17, scope: !2602)
!2609 = !DILocation(line: 1149, column: 28, scope: !2602)
!2610 = !DILocation(line: 1149, column: 16, scope: !2602)
!2611 = !DILocation(line: 1149, column: 5, scope: !2602)
!2612 = !DILocation(line: 1150, column: 1, scope: !2602, atomGroup: 1, atomRank: 1)
!2613 = distinct !DISubprogram(name: "HudGauge_SlideIn", scope: !26, file: !26, line: 1152, type: !2603, scopeLine: 1152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2614, keyInstructions: true)
!2614 = !{!2615}
!2615 = !DILocalVariable(name: "seconds", arg: 1, scope: !2613, file: !26, line: 1152, type: !10)
!2616 = !DILocation(line: 0, scope: !2613)
!2617 = !DILocation(line: 1153, column: 17, scope: !2613)
!2618 = !DILocation(line: 1153, column: 28, scope: !2613)
!2619 = !DILocation(line: 1153, column: 16, scope: !2613)
!2620 = !DILocation(line: 1153, column: 5, scope: !2613)
!2621 = !DILocation(line: 1154, column: 1, scope: !2613, atomGroup: 1, atomRank: 1)
!2622 = distinct !DISubprogram(name: "HudGauge_SetSwitching", scope: !26, file: !26, line: 1158, type: !2410, scopeLine: 1158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2623, keyInstructions: true)
!2623 = !{!2624, !2625}
!2624 = !DILocalVariable(name: "side", arg: 1, scope: !2622, file: !26, line: 1158, type: !8)
!2625 = !DILocalVariable(name: "switching", arg: 2, scope: !2622, file: !26, line: 1158, type: !8)
!2626 = !DILocation(line: 0, scope: !2622)
!2627 = !DILocation(line: 1159, column: 9, scope: !2628)
!2628 = distinct !DILexicalBlock(scope: !2622, file: !26, line: 1159, column: 9)
!2629 = !DILocation(line: 1159, column: 20, scope: !2628)
!2630 = !DILocation(line: 1159, column: 36, scope: !2628, atomGroup: 1, atomRank: 2)
!2631 = !DILocation(line: 1159, column: 36, scope: !2628, atomGroup: 1, atomRank: 1)
!2632 = !DILocation(line: 1160, column: 13, scope: !2633, atomGroup: 2, atomRank: 2)
!2633 = distinct !DILexicalBlock(scope: !2634, file: !26, line: 1160, column: 13)
!2634 = distinct !DILexicalBlock(scope: !2628, file: !26, line: 1159, column: 50)
!2635 = !DILocation(line: 0, scope: !2633)
!2636 = !DILocation(line: 1160, column: 13, scope: !2633, atomGroup: 2, atomRank: 1)
!2637 = !DILocation(line: 1161, column: 13, scope: !2638)
!2638 = distinct !DILexicalBlock(scope: !2633, file: !26, line: 1160, column: 24)
!2639 = !DILocation(line: 1165, column: 13, scope: !2640, atomGroup: 3, atomRank: 1)
!2640 = distinct !DILexicalBlock(scope: !2634, file: !26, line: 1165, column: 13)
!2641 = !DILocation(line: 1163, column: 13, scope: !2642)
!2642 = distinct !DILexicalBlock(scope: !2633, file: !26, line: 1162, column: 16)
!2643 = !DILocation(line: 1166, column: 13, scope: !2644)
!2644 = distinct !DILexicalBlock(scope: !2640, file: !26, line: 1165, column: 25)
!2645 = !DILocation(line: 1166, column: 24, scope: !2644)
!2646 = !DILocation(line: 1166, column: 38, scope: !2644, atomGroup: 4, atomRank: 1)
!2647 = !DILocation(line: 1167, column: 13, scope: !2644)
!2648 = !DILocation(line: 1167, column: 24, scope: !2644)
!2649 = !DILocation(line: 1167, column: 38, scope: !2644, atomGroup: 5, atomRank: 1)
!2650 = !DILocation(line: 1168, column: 9, scope: !2644)
!2651 = !DILocation(line: 1170, column: 5, scope: !2622)
!2652 = !DILocation(line: 1170, column: 16, scope: !2622)
!2653 = !DILocation(line: 1170, column: 32, scope: !2622, atomGroup: 6, atomRank: 1)
!2654 = !DILocation(line: 1171, column: 1, scope: !2622, atomGroup: 7, atomRank: 1)
!2655 = distinct !DISubprogram(name: "HudGauge_Init", scope: !26, file: !26, line: 1176, type: !2656, scopeLine: 1176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2659, keyInstructions: true)
!2656 = !DISubroutineType(types: !2657)
!2657 = !{null, !2658, !17}
!2658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !485, size: 64)
!2659 = !{!2660, !2661, !2662, !2663, !2664}
!2660 = !DILocalVariable(name: "out", arg: 1, scope: !2655, file: !26, line: 1176, type: !2658)
!2661 = !DILocalVariable(name: "res", arg: 2, scope: !2655, file: !26, line: 1176, type: !17)
!2662 = !DILocalVariable(name: "spr", scope: !2655, file: !26, line: 1177, type: !158)
!2663 = !DILocalVariable(name: "grp", scope: !2655, file: !26, line: 1178, type: !485)
!2664 = !DILocalVariable(name: "i", scope: !2655, file: !26, line: 1179, type: !8)
!2665 = !DILocation(line: 0, scope: !2655)
!2666 = !DILocation(line: 1181, column: 17, scope: !2655, atomGroup: 1, atomRank: 3)
!2667 = !DILocation(line: 1181, column: 17, scope: !2655, atomGroup: 1, atomRank: 2)
!2668 = !DILocation(line: 1181, column: 15, scope: !2655, atomGroup: 1, atomRank: 1)
!2669 = !DILocation(line: 1182, column: 5, scope: !2655)
!2670 = !DILocation(line: 1183, column: 22, scope: !2655, atomGroup: 2, atomRank: 3)
!2671 = !DILocation(line: 1183, column: 22, scope: !2655, atomGroup: 2, atomRank: 2)
!2672 = !DILocation(line: 1183, column: 5, scope: !2655)
!2673 = !DILocation(line: 1183, column: 16, scope: !2655)
!2674 = !DILocation(line: 1183, column: 20, scope: !2655, atomGroup: 2, atomRank: 1)
!2675 = !DILocation(line: 1184, column: 12, scope: !2655)
!2676 = !DILocation(line: 1184, column: 23, scope: !2655)
!2677 = !DILocation(line: 1184, column: 5, scope: !2655)
!2678 = !DILocation(line: 1185, column: 22, scope: !2655, atomGroup: 3, atomRank: 3)
!2679 = !DILocation(line: 1185, column: 22, scope: !2655, atomGroup: 3, atomRank: 2)
!2680 = !DILocation(line: 1185, column: 5, scope: !2655)
!2681 = !DILocation(line: 1185, column: 16, scope: !2655)
!2682 = !DILocation(line: 1185, column: 20, scope: !2655, atomGroup: 3, atomRank: 1)
!2683 = !DILocation(line: 1186, column: 12, scope: !2655)
!2684 = !DILocation(line: 1186, column: 23, scope: !2655)
!2685 = !DILocation(line: 1186, column: 5, scope: !2655)
!2686 = !DILocation(line: 1187, column: 22, scope: !2655, atomGroup: 4, atomRank: 2)
!2687 = !DILocation(line: 1187, column: 5, scope: !2655)
!2688 = !DILocation(line: 1187, column: 20, scope: !2655, atomGroup: 4, atomRank: 1)
!2689 = !DILocation(line: 1189, column: 9, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2691, file: !26, line: 1188, column: 29)
!2691 = distinct !DILexicalBlock(scope: !2655, file: !26, line: 1188, column: 5)
!2692 = !DILocation(line: 1189, column: 20, scope: !2690)
!2693 = !DILocation(line: 1189, column: 33, scope: !2690, atomGroup: 8, atomRank: 1)
!2694 = !DILocation(line: 1189, column: 33, scope: !2690, atomGroup: 505, atomRank: 1)
!2695 = !DILocation(line: 1192, column: 9, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2697, file: !26, line: 1191, column: 29)
!2697 = distinct !DILexicalBlock(scope: !2655, file: !26, line: 1191, column: 5)
!2698 = !DILocation(line: 1192, column: 20, scope: !2696)
!2699 = !DILocation(line: 1192, column: 31, scope: !2696, atomGroup: 14, atomRank: 1)
!2700 = !DILocation(line: 1193, column: 9, scope: !2696)
!2701 = !DILocation(line: 1193, column: 20, scope: !2696)
!2702 = !DILocation(line: 1193, column: 27, scope: !2696, atomGroup: 15, atomRank: 1)
!2703 = !DILocation(line: 1192, column: 31, scope: !2696, atomGroup: 509, atomRank: 1)
!2704 = !DILocation(line: 1193, column: 27, scope: !2696, atomGroup: 510, atomRank: 1)
!2705 = !DILocation(line: 1195, column: 12, scope: !2655)
!2706 = !DILocation(line: 1195, column: 23, scope: !2655)
!2707 = !DILocation(line: 1196, column: 23, scope: !2655)
!2708 = !DILocation(line: 1196, column: 5, scope: !2655)
!2709 = !DILocation(line: 1197, column: 5, scope: !2655)
!2710 = !DILocation(line: 1198, column: 12, scope: !2655)
!2711 = !DILocation(line: 1198, column: 23, scope: !2655)
!2712 = !DILocation(line: 1198, column: 12, scope: !2655, atomGroup: 19, atomRank: 2)
!2713 = !DILocation(line: 1199, column: 23, scope: !2655)
!2714 = !DILocation(line: 1199, column: 5, scope: !2655)
!2715 = !DILocation(line: 1200, column: 5, scope: !2655)
!2716 = !DILocation(line: 1201, column: 5, scope: !2655)
!2717 = !DILocation(line: 1202, column: 5, scope: !2655)
!2718 = !DILocation(line: 1203, column: 12, scope: !2655)
!2719 = !DILocation(line: 1203, column: 23, scope: !2655)
!2720 = !DILocation(line: 1203, column: 12, scope: !2655, atomGroup: 20, atomRank: 2)
!2721 = !DILocation(line: 1204, column: 23, scope: !2655)
!2722 = !DILocation(line: 1204, column: 5, scope: !2655)
!2723 = !DILocation(line: 1205, column: 5, scope: !2655)
!2724 = !DILocation(line: 1206, column: 5, scope: !2655)
!2725 = !DILocation(line: 1207, column: 5, scope: !2655)
!2726 = !DILocation(line: 1208, column: 12, scope: !2655)
!2727 = !DILocation(line: 1208, column: 23, scope: !2655)
!2728 = !DILocation(line: 1208, column: 12, scope: !2655, atomGroup: 21, atomRank: 2)
!2729 = !DILocation(line: 1209, column: 23, scope: !2655)
!2730 = !DILocation(line: 1209, column: 5, scope: !2655)
!2731 = !DILocation(line: 1210, column: 5, scope: !2655)
!2732 = !DILocation(line: 1211, column: 5, scope: !2655)
!2733 = !DILocation(line: 1212, column: 5, scope: !2655)
!2734 = !DILocation(line: 1213, column: 12, scope: !2655)
!2735 = !DILocation(line: 1213, column: 23, scope: !2655)
!2736 = !DILocation(line: 1213, column: 12, scope: !2655, atomGroup: 22, atomRank: 2)
!2737 = !DILocation(line: 1214, column: 23, scope: !2655)
!2738 = !DILocation(line: 1214, column: 5, scope: !2655)
!2739 = !DILocation(line: 1215, column: 5, scope: !2655)
!2740 = !DILocation(line: 1216, column: 5, scope: !2655)
!2741 = !DILocation(line: 1217, column: 5, scope: !2655)
!2742 = !DILocation(line: 1218, column: 12, scope: !2655)
!2743 = !DILocation(line: 1218, column: 23, scope: !2655)
!2744 = !DILocation(line: 1218, column: 12, scope: !2655, atomGroup: 23, atomRank: 2)
!2745 = !DILocation(line: 1219, column: 23, scope: !2655)
!2746 = !DILocation(line: 1219, column: 5, scope: !2655)
!2747 = !DILocation(line: 1220, column: 5, scope: !2655)
!2748 = !DILocation(line: 1221, column: 5, scope: !2655)
!2749 = !DILocation(line: 1222, column: 5, scope: !2655)
!2750 = !DILocation(line: 1223, column: 12, scope: !2655)
!2751 = !DILocation(line: 1223, column: 23, scope: !2655)
!2752 = !DILocation(line: 1223, column: 12, scope: !2655, atomGroup: 24, atomRank: 2)
!2753 = !DILocation(line: 1224, column: 23, scope: !2655)
!2754 = !DILocation(line: 1224, column: 5, scope: !2655)
!2755 = !DILocation(line: 1225, column: 5, scope: !2655)
!2756 = !DILocation(line: 1226, column: 5, scope: !2655)
!2757 = !DILocation(line: 1227, column: 5, scope: !2655)
!2758 = !DILocation(line: 1228, column: 12, scope: !2655)
!2759 = !DILocation(line: 1228, column: 23, scope: !2655)
!2760 = !DILocation(line: 1228, column: 12, scope: !2655, atomGroup: 25, atomRank: 2)
!2761 = !DILocation(line: 1229, column: 23, scope: !2655)
!2762 = !DILocation(line: 1229, column: 5, scope: !2655)
!2763 = !DILocation(line: 1230, column: 5, scope: !2655)
!2764 = !DILocation(line: 1231, column: 5, scope: !2655)
!2765 = !DILocation(line: 1232, column: 5, scope: !2655)
!2766 = !DILocation(line: 1233, column: 12, scope: !2655)
!2767 = !DILocation(line: 1233, column: 23, scope: !2655)
!2768 = !DILocation(line: 1233, column: 12, scope: !2655, atomGroup: 26, atomRank: 2)
!2769 = !DILocation(line: 1234, column: 23, scope: !2655)
!2770 = !DILocation(line: 1234, column: 5, scope: !2655)
!2771 = !DILocation(line: 1235, column: 5, scope: !2655)
!2772 = !DILocation(line: 1236, column: 5, scope: !2655)
!2773 = !DILocation(line: 1237, column: 5, scope: !2655)
!2774 = !DILocation(line: 1238, column: 12, scope: !2655)
!2775 = !DILocation(line: 1238, column: 23, scope: !2655)
!2776 = !DILocation(line: 1238, column: 12, scope: !2655, atomGroup: 27, atomRank: 2)
!2777 = !DILocation(line: 1239, column: 23, scope: !2655)
!2778 = !DILocation(line: 1239, column: 5, scope: !2655)
!2779 = !DILocation(line: 1240, column: 5, scope: !2655)
!2780 = !DILocation(line: 1241, column: 5, scope: !2655)
!2781 = !DILocation(line: 1242, column: 5, scope: !2655)
!2782 = !DILocation(line: 1243, column: 12, scope: !2655)
!2783 = !DILocation(line: 1243, column: 23, scope: !2655)
!2784 = !DILocation(line: 1243, column: 12, scope: !2655, atomGroup: 28, atomRank: 2)
!2785 = !DILocation(line: 1244, column: 23, scope: !2655)
!2786 = !DILocation(line: 1244, column: 5, scope: !2655)
!2787 = !DILocation(line: 1245, column: 5, scope: !2655)
!2788 = !DILocation(line: 1246, column: 5, scope: !2655)
!2789 = !DILocation(line: 1247, column: 5, scope: !2655)
!2790 = !DILocation(line: 1248, column: 12, scope: !2655)
!2791 = !DILocation(line: 1248, column: 23, scope: !2655)
!2792 = !DILocation(line: 1248, column: 12, scope: !2655, atomGroup: 29, atomRank: 2)
!2793 = !DILocation(line: 1249, column: 23, scope: !2655)
!2794 = !DILocation(line: 1249, column: 5, scope: !2655)
!2795 = !DILocation(line: 1250, column: 5, scope: !2655)
!2796 = !DILocation(line: 1251, column: 5, scope: !2655)
!2797 = !DILocation(line: 1252, column: 5, scope: !2655)
!2798 = !DILocation(line: 1253, column: 12, scope: !2655)
!2799 = !DILocation(line: 1253, column: 23, scope: !2655)
!2800 = !DILocation(line: 1253, column: 12, scope: !2655, atomGroup: 30, atomRank: 2)
!2801 = !DILocation(line: 1254, column: 23, scope: !2655)
!2802 = !DILocation(line: 1254, column: 5, scope: !2655)
!2803 = !DILocation(line: 1255, column: 5, scope: !2655)
!2804 = !DILocation(line: 1256, column: 5, scope: !2655)
!2805 = !DILocation(line: 1257, column: 5, scope: !2655)
!2806 = !DILocation(line: 1258, column: 12, scope: !2655)
!2807 = !DILocation(line: 1258, column: 23, scope: !2655)
!2808 = !DILocation(line: 1258, column: 12, scope: !2655, atomGroup: 31, atomRank: 2)
!2809 = !DILocation(line: 1259, column: 23, scope: !2655)
!2810 = !DILocation(line: 1259, column: 5, scope: !2655)
!2811 = !DILocation(line: 1260, column: 5, scope: !2655)
!2812 = !DILocation(line: 1261, column: 5, scope: !2655)
!2813 = !DILocation(line: 1262, column: 5, scope: !2655)
!2814 = !DILocation(line: 1263, column: 12, scope: !2655)
!2815 = !DILocation(line: 1263, column: 23, scope: !2655)
!2816 = !DILocation(line: 1263, column: 12, scope: !2655, atomGroup: 32, atomRank: 2)
!2817 = !DILocation(line: 1264, column: 23, scope: !2655)
!2818 = !DILocation(line: 1264, column: 5, scope: !2655)
!2819 = !DILocation(line: 1265, column: 5, scope: !2655)
!2820 = !DILocation(line: 1266, column: 5, scope: !2655)
!2821 = !DILocation(line: 1267, column: 5, scope: !2655)
!2822 = !DILocation(line: 1268, column: 12, scope: !2655)
!2823 = !DILocation(line: 1268, column: 23, scope: !2655)
!2824 = !DILocation(line: 1268, column: 12, scope: !2655, atomGroup: 33, atomRank: 2)
!2825 = !DILocation(line: 1269, column: 23, scope: !2655)
!2826 = !DILocation(line: 1269, column: 5, scope: !2655)
!2827 = !DILocation(line: 1270, column: 5, scope: !2655)
!2828 = !DILocation(line: 1271, column: 5, scope: !2655)
!2829 = !DILocation(line: 1272, column: 5, scope: !2655)
!2830 = !DILocation(line: 1273, column: 12, scope: !2655)
!2831 = !DILocation(line: 1273, column: 23, scope: !2655)
!2832 = !DILocation(line: 1273, column: 12, scope: !2655, atomGroup: 34, atomRank: 2)
!2833 = !DILocation(line: 1274, column: 23, scope: !2655)
!2834 = !DILocation(line: 1274, column: 5, scope: !2655)
!2835 = !DILocation(line: 1275, column: 5, scope: !2655)
!2836 = !DILocation(line: 1276, column: 5, scope: !2655)
!2837 = !DILocation(line: 1277, column: 5, scope: !2655)
!2838 = !DILocation(line: 1278, column: 12, scope: !2655)
!2839 = !DILocation(line: 1278, column: 23, scope: !2655)
!2840 = !DILocation(line: 1278, column: 12, scope: !2655, atomGroup: 35, atomRank: 2)
!2841 = !DILocation(line: 1279, column: 23, scope: !2655)
!2842 = !DILocation(line: 1279, column: 5, scope: !2655)
!2843 = !DILocation(line: 1280, column: 5, scope: !2655)
!2844 = !DILocation(line: 1281, column: 5, scope: !2655)
!2845 = !DILocation(line: 1282, column: 5, scope: !2655)
!2846 = !DILocation(line: 1283, column: 12, scope: !2655)
!2847 = !DILocation(line: 1283, column: 23, scope: !2655)
!2848 = !DILocation(line: 1283, column: 12, scope: !2655, atomGroup: 36, atomRank: 2)
!2849 = !DILocation(line: 1284, column: 23, scope: !2655)
!2850 = !DILocation(line: 1284, column: 5, scope: !2655)
!2851 = !DILocation(line: 1285, column: 5, scope: !2655)
!2852 = !DILocation(line: 1286, column: 5, scope: !2655)
!2853 = !DILocation(line: 1287, column: 5, scope: !2655)
!2854 = !DILocation(line: 1288, column: 12, scope: !2655)
!2855 = !DILocation(line: 1288, column: 23, scope: !2655)
!2856 = !DILocation(line: 1288, column: 12, scope: !2655, atomGroup: 37, atomRank: 2)
!2857 = !DILocation(line: 1289, column: 23, scope: !2655)
!2858 = !DILocation(line: 1289, column: 5, scope: !2655)
!2859 = !DILocation(line: 1290, column: 5, scope: !2655)
!2860 = !DILocation(line: 1291, column: 5, scope: !2655)
!2861 = !DILocation(line: 1292, column: 5, scope: !2655)
!2862 = !DILocation(line: 1293, column: 12, scope: !2655)
!2863 = !DILocation(line: 1293, column: 23, scope: !2655)
!2864 = !DILocation(line: 1293, column: 12, scope: !2655, atomGroup: 38, atomRank: 2)
!2865 = !DILocation(line: 1294, column: 23, scope: !2655)
!2866 = !DILocation(line: 1294, column: 5, scope: !2655)
!2867 = !DILocation(line: 1295, column: 5, scope: !2655)
!2868 = !DILocation(line: 1296, column: 5, scope: !2655)
!2869 = !DILocation(line: 1297, column: 5, scope: !2655)
!2870 = !DILocation(line: 1298, column: 12, scope: !2655)
!2871 = !DILocation(line: 1298, column: 23, scope: !2655)
!2872 = !DILocation(line: 1298, column: 12, scope: !2655, atomGroup: 39, atomRank: 2)
!2873 = !DILocation(line: 1299, column: 23, scope: !2655)
!2874 = !DILocation(line: 1299, column: 5, scope: !2655)
!2875 = !DILocation(line: 1300, column: 5, scope: !2655)
!2876 = !DILocation(line: 1301, column: 5, scope: !2655)
!2877 = !DILocation(line: 1302, column: 5, scope: !2655)
!2878 = !DILocation(line: 1303, column: 12, scope: !2655)
!2879 = !DILocation(line: 1303, column: 23, scope: !2655)
!2880 = !DILocation(line: 1303, column: 12, scope: !2655, atomGroup: 40, atomRank: 2)
!2881 = !DILocation(line: 1304, column: 23, scope: !2655)
!2882 = !DILocation(line: 1304, column: 5, scope: !2655)
!2883 = !DILocation(line: 1305, column: 5, scope: !2655)
!2884 = !DILocation(line: 1306, column: 5, scope: !2655)
!2885 = !DILocation(line: 1307, column: 5, scope: !2655)
!2886 = !DILocation(line: 1308, column: 12, scope: !2655)
!2887 = !DILocation(line: 1308, column: 23, scope: !2655)
!2888 = !DILocation(line: 1308, column: 12, scope: !2655, atomGroup: 41, atomRank: 2)
!2889 = !DILocation(line: 1309, column: 23, scope: !2655)
!2890 = !DILocation(line: 1309, column: 5, scope: !2655)
!2891 = !DILocation(line: 1310, column: 5, scope: !2655)
!2892 = !DILocation(line: 1311, column: 5, scope: !2655)
!2893 = !DILocation(line: 1312, column: 5, scope: !2655)
!2894 = !DILocation(line: 1313, column: 12, scope: !2655)
!2895 = !DILocation(line: 1313, column: 23, scope: !2655)
!2896 = !DILocation(line: 1313, column: 12, scope: !2655, atomGroup: 42, atomRank: 2)
!2897 = !DILocation(line: 1314, column: 23, scope: !2655)
!2898 = !DILocation(line: 1314, column: 5, scope: !2655)
!2899 = !DILocation(line: 1315, column: 5, scope: !2655)
!2900 = !DILocation(line: 1316, column: 5, scope: !2655)
!2901 = !DILocation(line: 1317, column: 5, scope: !2655)
!2902 = !DILocation(line: 1318, column: 12, scope: !2655)
!2903 = !DILocation(line: 1318, column: 23, scope: !2655)
!2904 = !DILocation(line: 1318, column: 12, scope: !2655, atomGroup: 43, atomRank: 2)
!2905 = !DILocation(line: 1319, column: 23, scope: !2655)
!2906 = !DILocation(line: 1319, column: 5, scope: !2655)
!2907 = !DILocation(line: 1320, column: 5, scope: !2655)
!2908 = !DILocation(line: 1321, column: 5, scope: !2655)
!2909 = !DILocation(line: 1322, column: 5, scope: !2655)
!2910 = !DILocation(line: 1323, column: 12, scope: !2655)
!2911 = !DILocation(line: 1323, column: 23, scope: !2655)
!2912 = !DILocation(line: 1323, column: 12, scope: !2655, atomGroup: 44, atomRank: 2)
!2913 = !DILocation(line: 1324, column: 23, scope: !2655)
!2914 = !DILocation(line: 1324, column: 5, scope: !2655)
!2915 = !DILocation(line: 1325, column: 5, scope: !2655)
!2916 = !DILocation(line: 1326, column: 5, scope: !2655)
!2917 = !DILocation(line: 1327, column: 5, scope: !2655)
!2918 = !DILocation(line: 1328, column: 12, scope: !2655)
!2919 = !DILocation(line: 1328, column: 23, scope: !2655)
!2920 = !DILocation(line: 1328, column: 12, scope: !2655, atomGroup: 45, atomRank: 2)
!2921 = !DILocation(line: 1329, column: 23, scope: !2655)
!2922 = !DILocation(line: 1329, column: 5, scope: !2655)
!2923 = !DILocation(line: 1330, column: 5, scope: !2655)
!2924 = !DILocation(line: 1331, column: 5, scope: !2655)
!2925 = !DILocation(line: 1332, column: 5, scope: !2655)
!2926 = !DILocation(line: 1333, column: 12, scope: !2655)
!2927 = !DILocation(line: 1333, column: 23, scope: !2655)
!2928 = !DILocation(line: 1333, column: 12, scope: !2655, atomGroup: 46, atomRank: 2)
!2929 = !DILocation(line: 1334, column: 23, scope: !2655)
!2930 = !DILocation(line: 1334, column: 5, scope: !2655)
!2931 = !DILocation(line: 1335, column: 5, scope: !2655)
!2932 = !DILocation(line: 1336, column: 5, scope: !2655)
!2933 = !DILocation(line: 1337, column: 5, scope: !2655)
!2934 = !DILocation(line: 1338, column: 12, scope: !2655)
!2935 = !DILocation(line: 1338, column: 23, scope: !2655)
!2936 = !DILocation(line: 1338, column: 12, scope: !2655, atomGroup: 47, atomRank: 2)
!2937 = !DILocation(line: 1339, column: 23, scope: !2655)
!2938 = !DILocation(line: 1339, column: 5, scope: !2655)
!2939 = !DILocation(line: 1340, column: 5, scope: !2655)
!2940 = !DILocation(line: 1341, column: 5, scope: !2655)
!2941 = !DILocation(line: 1342, column: 5, scope: !2655)
!2942 = !DILocation(line: 1343, column: 12, scope: !2655)
!2943 = !DILocation(line: 1343, column: 23, scope: !2655)
!2944 = !DILocation(line: 1343, column: 12, scope: !2655, atomGroup: 48, atomRank: 2)
!2945 = !DILocation(line: 1344, column: 23, scope: !2655)
!2946 = !DILocation(line: 1344, column: 5, scope: !2655)
!2947 = !DILocation(line: 1345, column: 5, scope: !2655)
!2948 = !DILocation(line: 1346, column: 5, scope: !2655)
!2949 = !DILocation(line: 1347, column: 5, scope: !2655)
!2950 = !DILocation(line: 1348, column: 12, scope: !2655)
!2951 = !DILocation(line: 1348, column: 23, scope: !2655)
!2952 = !DILocation(line: 1348, column: 12, scope: !2655, atomGroup: 49, atomRank: 2)
!2953 = !DILocation(line: 1349, column: 23, scope: !2655)
!2954 = !DILocation(line: 1349, column: 5, scope: !2655)
!2955 = !DILocation(line: 1350, column: 5, scope: !2655)
!2956 = !DILocation(line: 1351, column: 5, scope: !2655)
!2957 = !DILocation(line: 1352, column: 5, scope: !2655)
!2958 = !DILocation(line: 1353, column: 12, scope: !2655)
!2959 = !DILocation(line: 1353, column: 23, scope: !2655)
!2960 = !DILocation(line: 1353, column: 12, scope: !2655, atomGroup: 50, atomRank: 2)
!2961 = !DILocation(line: 1354, column: 23, scope: !2655)
!2962 = !DILocation(line: 1354, column: 5, scope: !2655)
!2963 = !DILocation(line: 1355, column: 5, scope: !2655)
!2964 = !DILocation(line: 1356, column: 5, scope: !2655)
!2965 = !DILocation(line: 1357, column: 5, scope: !2655)
!2966 = !DILocation(line: 1358, column: 12, scope: !2655)
!2967 = !DILocation(line: 1358, column: 23, scope: !2655)
!2968 = !DILocation(line: 1358, column: 12, scope: !2655, atomGroup: 51, atomRank: 2)
!2969 = !DILocation(line: 1359, column: 23, scope: !2655)
!2970 = !DILocation(line: 1359, column: 5, scope: !2655)
!2971 = !DILocation(line: 1360, column: 5, scope: !2655)
!2972 = !DILocation(line: 1361, column: 5, scope: !2655)
!2973 = !DILocation(line: 1362, column: 5, scope: !2655)
!2974 = !DILocation(line: 1363, column: 12, scope: !2655)
!2975 = !DILocation(line: 1363, column: 23, scope: !2655)
!2976 = !DILocation(line: 1363, column: 12, scope: !2655, atomGroup: 52, atomRank: 2)
!2977 = !DILocation(line: 1364, column: 23, scope: !2655)
!2978 = !DILocation(line: 1364, column: 5, scope: !2655)
!2979 = !DILocation(line: 1365, column: 5, scope: !2655)
!2980 = !DILocation(line: 1366, column: 5, scope: !2655)
!2981 = !DILocation(line: 1367, column: 5, scope: !2655)
!2982 = !DILocation(line: 1368, column: 12, scope: !2655)
!2983 = !DILocation(line: 1368, column: 23, scope: !2655)
!2984 = !DILocation(line: 1368, column: 12, scope: !2655, atomGroup: 53, atomRank: 2)
!2985 = !DILocation(line: 1369, column: 23, scope: !2655)
!2986 = !DILocation(line: 1369, column: 5, scope: !2655)
!2987 = !DILocation(line: 1370, column: 5, scope: !2655)
!2988 = !DILocation(line: 1371, column: 5, scope: !2655)
!2989 = !DILocation(line: 1372, column: 5, scope: !2655)
!2990 = !DILocation(line: 1373, column: 12, scope: !2655)
!2991 = !DILocation(line: 1373, column: 23, scope: !2655)
!2992 = !DILocation(line: 1373, column: 12, scope: !2655, atomGroup: 54, atomRank: 2)
!2993 = !DILocation(line: 1374, column: 23, scope: !2655)
!2994 = !DILocation(line: 1374, column: 5, scope: !2655)
!2995 = !DILocation(line: 1375, column: 5, scope: !2655)
!2996 = !DILocation(line: 1376, column: 5, scope: !2655)
!2997 = !DILocation(line: 1377, column: 5, scope: !2655)
!2998 = !DILocation(line: 1378, column: 12, scope: !2655)
!2999 = !DILocation(line: 1378, column: 23, scope: !2655)
!3000 = !DILocation(line: 1378, column: 12, scope: !2655, atomGroup: 55, atomRank: 2)
!3001 = !DILocation(line: 1379, column: 23, scope: !2655)
!3002 = !DILocation(line: 1379, column: 5, scope: !2655)
!3003 = !DILocation(line: 1380, column: 5, scope: !2655)
!3004 = !DILocation(line: 1381, column: 5, scope: !2655)
!3005 = !DILocation(line: 1382, column: 5, scope: !2655)
!3006 = !DILocation(line: 1383, column: 12, scope: !2655)
!3007 = !DILocation(line: 1383, column: 23, scope: !2655)
!3008 = !DILocation(line: 1383, column: 12, scope: !2655, atomGroup: 56, atomRank: 2)
!3009 = !DILocation(line: 1384, column: 23, scope: !2655)
!3010 = !DILocation(line: 1384, column: 5, scope: !2655)
!3011 = !DILocation(line: 1385, column: 5, scope: !2655)
!3012 = !DILocation(line: 1386, column: 5, scope: !2655)
!3013 = !DILocation(line: 1387, column: 5, scope: !2655)
!3014 = !DILocation(line: 1388, column: 12, scope: !2655)
!3015 = !DILocation(line: 1388, column: 23, scope: !2655)
!3016 = !DILocation(line: 1388, column: 12, scope: !2655, atomGroup: 57, atomRank: 2)
!3017 = !DILocation(line: 1389, column: 23, scope: !2655)
!3018 = !DILocation(line: 1389, column: 5, scope: !2655)
!3019 = !DILocation(line: 1390, column: 5, scope: !2655)
!3020 = !DILocation(line: 1391, column: 5, scope: !2655)
!3021 = !DILocation(line: 1392, column: 5, scope: !2655)
!3022 = !DILocation(line: 1393, column: 5, scope: !2655)
!3023 = !DILocation(line: 1394, column: 12, scope: !2655)
!3024 = !DILocation(line: 1394, column: 23, scope: !2655)
!3025 = !DILocation(line: 1394, column: 12, scope: !2655, atomGroup: 58, atomRank: 2)
!3026 = !DILocation(line: 1395, column: 23, scope: !2655)
!3027 = !DILocation(line: 1395, column: 5, scope: !2655)
!3028 = !DILocation(line: 1396, column: 5, scope: !2655)
!3029 = !DILocation(line: 1397, column: 5, scope: !2655)
!3030 = !DILocation(line: 1398, column: 5, scope: !2655)
!3031 = !DILocation(line: 1399, column: 5, scope: !2655)
!3032 = !DILocation(line: 1400, column: 12, scope: !2655)
!3033 = !DILocation(line: 1400, column: 23, scope: !2655)
!3034 = !DILocation(line: 1400, column: 12, scope: !2655, atomGroup: 59, atomRank: 2)
!3035 = !DILocation(line: 1401, column: 23, scope: !2655)
!3036 = !DILocation(line: 1401, column: 5, scope: !2655)
!3037 = !DILocation(line: 1402, column: 5, scope: !2655)
!3038 = !DILocation(line: 1403, column: 5, scope: !2655)
!3039 = !DILocation(line: 1404, column: 5, scope: !2655)
!3040 = !DILocation(line: 1405, column: 5, scope: !2655)
!3041 = !DILocation(line: 1406, column: 12, scope: !2655)
!3042 = !DILocation(line: 1406, column: 23, scope: !2655)
!3043 = !DILocation(line: 1406, column: 12, scope: !2655, atomGroup: 60, atomRank: 2)
!3044 = !DILocation(line: 1407, column: 23, scope: !2655)
!3045 = !DILocation(line: 1407, column: 5, scope: !2655)
!3046 = !DILocation(line: 1408, column: 5, scope: !2655)
!3047 = !DILocation(line: 1409, column: 5, scope: !2655)
!3048 = !DILocation(line: 1410, column: 5, scope: !2655)
!3049 = !DILocation(line: 1411, column: 5, scope: !2655)
!3050 = !DILocation(line: 1412, column: 12, scope: !2655)
!3051 = !DILocation(line: 1412, column: 23, scope: !2655)
!3052 = !DILocation(line: 1412, column: 12, scope: !2655, atomGroup: 61, atomRank: 2)
!3053 = !DILocation(line: 1413, column: 23, scope: !2655)
!3054 = !DILocation(line: 1413, column: 5, scope: !2655)
!3055 = !DILocation(line: 1414, column: 5, scope: !2655)
!3056 = !DILocation(line: 1415, column: 5, scope: !2655)
!3057 = !DILocation(line: 1416, column: 12, scope: !2655)
!3058 = !DILocation(line: 1416, column: 23, scope: !2655)
!3059 = !DILocation(line: 1416, column: 12, scope: !2655, atomGroup: 62, atomRank: 2)
!3060 = !DILocation(line: 1417, column: 23, scope: !2655)
!3061 = !DILocation(line: 1417, column: 5, scope: !2655)
!3062 = !DILocation(line: 1418, column: 5, scope: !2655)
!3063 = !DILocation(line: 1419, column: 5, scope: !2655)
!3064 = !DILocation(line: 1420, column: 12, scope: !2655)
!3065 = !DILocation(line: 1420, column: 23, scope: !2655)
!3066 = !DILocation(line: 1420, column: 12, scope: !2655, atomGroup: 63, atomRank: 2)
!3067 = !DILocation(line: 1421, column: 23, scope: !2655)
!3068 = !DILocation(line: 1421, column: 5, scope: !2655)
!3069 = !DILocation(line: 1422, column: 5, scope: !2655)
!3070 = !DILocation(line: 1423, column: 5, scope: !2655)
!3071 = !DILocation(line: 1424, column: 12, scope: !2655)
!3072 = !DILocation(line: 1424, column: 23, scope: !2655)
!3073 = !DILocation(line: 1424, column: 12, scope: !2655, atomGroup: 64, atomRank: 2)
!3074 = !DILocation(line: 1425, column: 23, scope: !2655)
!3075 = !DILocation(line: 1425, column: 5, scope: !2655)
!3076 = !DILocation(line: 1426, column: 5, scope: !2655)
!3077 = !DILocation(line: 1427, column: 5, scope: !2655)
!3078 = !DILocation(line: 1428, column: 12, scope: !2655)
!3079 = !DILocation(line: 1428, column: 23, scope: !2655)
!3080 = !DILocation(line: 1428, column: 12, scope: !2655, atomGroup: 65, atomRank: 2)
!3081 = !DILocation(line: 1429, column: 23, scope: !2655)
!3082 = !DILocation(line: 1429, column: 5, scope: !2655)
!3083 = !DILocation(line: 1430, column: 12, scope: !2655)
!3084 = !DILocation(line: 1430, column: 23, scope: !2655)
!3085 = !DILocation(line: 1430, column: 12, scope: !2655, atomGroup: 66, atomRank: 2)
!3086 = !DILocation(line: 1431, column: 23, scope: !2655)
!3087 = !DILocation(line: 1431, column: 5, scope: !2655)
!3088 = !DILocation(line: 1432, column: 5, scope: !2655)
!3089 = !DILocation(line: 1433, column: 5, scope: !2655)
!3090 = !DILocation(line: 1434, column: 5, scope: !2655)
!3091 = !DILocation(line: 1435, column: 12, scope: !2655)
!3092 = !DILocation(line: 1435, column: 23, scope: !2655)
!3093 = !DILocation(line: 1435, column: 12, scope: !2655, atomGroup: 67, atomRank: 2)
!3094 = !DILocation(line: 1436, column: 23, scope: !2655)
!3095 = !DILocation(line: 1436, column: 5, scope: !2655)
!3096 = !DILocation(line: 1437, column: 5, scope: !2655)
!3097 = !DILocation(line: 1438, column: 5, scope: !2655)
!3098 = !DILocation(line: 1439, column: 5, scope: !2655)
!3099 = !DILocation(line: 1440, column: 5, scope: !2655)
!3100 = !DILocation(line: 1441, column: 12, scope: !2655)
!3101 = !DILocation(line: 1441, column: 23, scope: !2655)
!3102 = !DILocation(line: 1441, column: 12, scope: !2655, atomGroup: 68, atomRank: 2)
!3103 = !DILocation(line: 1442, column: 23, scope: !2655)
!3104 = !DILocation(line: 1442, column: 5, scope: !2655)
!3105 = !DILocation(line: 1443, column: 5, scope: !2655)
!3106 = !DILocation(line: 1444, column: 5, scope: !2655)
!3107 = !DILocation(line: 1445, column: 5, scope: !2655)
!3108 = !DILocation(line: 1446, column: 5, scope: !2655)
!3109 = !DILocation(line: 1447, column: 12, scope: !2655)
!3110 = !DILocation(line: 1447, column: 23, scope: !2655)
!3111 = !DILocation(line: 1447, column: 12, scope: !2655, atomGroup: 69, atomRank: 2)
!3112 = !DILocation(line: 1448, column: 23, scope: !2655)
!3113 = !DILocation(line: 1448, column: 5, scope: !2655)
!3114 = !DILocation(line: 1449, column: 5, scope: !2655)
!3115 = !DILocation(line: 1450, column: 5, scope: !2655)
!3116 = !DILocation(line: 1451, column: 5, scope: !2655)
!3117 = !DILocation(line: 1452, column: 5, scope: !2655)
!3118 = !DILocation(line: 1453, column: 12, scope: !2655)
!3119 = !DILocation(line: 1453, column: 23, scope: !2655)
!3120 = !DILocation(line: 1453, column: 12, scope: !2655, atomGroup: 70, atomRank: 2)
!3121 = !DILocation(line: 1454, column: 23, scope: !2655)
!3122 = !DILocation(line: 1454, column: 5, scope: !2655)
!3123 = !DILocation(line: 1455, column: 5, scope: !2655)
!3124 = !DILocation(line: 1456, column: 5, scope: !2655)
!3125 = !DILocation(line: 1457, column: 5, scope: !2655)
!3126 = !DILocation(line: 1458, column: 5, scope: !2655)
!3127 = !DILocation(line: 1459, column: 12, scope: !2655)
!3128 = !DILocation(line: 1459, column: 23, scope: !2655)
!3129 = !DILocation(line: 1459, column: 12, scope: !2655, atomGroup: 71, atomRank: 2)
!3130 = !DILocation(line: 1460, column: 23, scope: !2655)
!3131 = !DILocation(line: 1460, column: 5, scope: !2655)
!3132 = !DILocation(line: 1461, column: 5, scope: !2655)
!3133 = !DILocation(line: 1462, column: 5, scope: !2655)
!3134 = !DILocation(line: 1463, column: 12, scope: !2655)
!3135 = !DILocation(line: 1463, column: 23, scope: !2655)
!3136 = !DILocation(line: 1463, column: 12, scope: !2655, atomGroup: 72, atomRank: 2)
!3137 = !DILocation(line: 1464, column: 23, scope: !2655)
!3138 = !DILocation(line: 1464, column: 5, scope: !2655)
!3139 = !DILocation(line: 1465, column: 5, scope: !2655)
!3140 = !DILocation(line: 1466, column: 5, scope: !2655)
!3141 = !DILocation(line: 1467, column: 12, scope: !2655)
!3142 = !DILocation(line: 1467, column: 23, scope: !2655)
!3143 = !DILocation(line: 1467, column: 12, scope: !2655, atomGroup: 73, atomRank: 2)
!3144 = !DILocation(line: 1468, column: 23, scope: !2655)
!3145 = !DILocation(line: 1468, column: 5, scope: !2655)
!3146 = !DILocation(line: 1469, column: 5, scope: !2655)
!3147 = !DILocation(line: 1470, column: 5, scope: !2655)
!3148 = !DILocation(line: 1471, column: 12, scope: !2655)
!3149 = !DILocation(line: 1471, column: 23, scope: !2655)
!3150 = !DILocation(line: 1471, column: 12, scope: !2655, atomGroup: 74, atomRank: 2)
!3151 = !DILocation(line: 1472, column: 23, scope: !2655)
!3152 = !DILocation(line: 1472, column: 5, scope: !2655)
!3153 = !DILocation(line: 1473, column: 5, scope: !2655)
!3154 = !DILocation(line: 1474, column: 5, scope: !2655)
!3155 = !DILocation(line: 1475, column: 12, scope: !2655)
!3156 = !DILocation(line: 1475, column: 23, scope: !2655)
!3157 = !DILocation(line: 1475, column: 12, scope: !2655, atomGroup: 75, atomRank: 2)
!3158 = !DILocation(line: 1476, column: 23, scope: !2655)
!3159 = !DILocation(line: 1476, column: 5, scope: !2655)
!3160 = !DILocation(line: 1477, column: 5, scope: !2655)
!3161 = !DILocation(line: 1478, column: 5, scope: !2655)
!3162 = !DILocation(line: 1479, column: 12, scope: !2655)
!3163 = !DILocation(line: 1479, column: 23, scope: !2655)
!3164 = !DILocation(line: 1479, column: 12, scope: !2655, atomGroup: 76, atomRank: 2)
!3165 = !DILocation(line: 1480, column: 23, scope: !2655)
!3166 = !DILocation(line: 1480, column: 5, scope: !2655)
!3167 = !DILocation(line: 1481, column: 5, scope: !2655)
!3168 = !DILocation(line: 1482, column: 5, scope: !2655)
!3169 = !DILocation(line: 1483, column: 12, scope: !2655)
!3170 = !DILocation(line: 1483, column: 23, scope: !2655)
!3171 = !DILocation(line: 1483, column: 12, scope: !2655, atomGroup: 77, atomRank: 2)
!3172 = !DILocation(line: 1484, column: 23, scope: !2655)
!3173 = !DILocation(line: 1484, column: 5, scope: !2655)
!3174 = !DILocation(line: 1485, column: 5, scope: !2655)
!3175 = !DILocation(line: 1486, column: 5, scope: !2655)
!3176 = !DILocation(line: 1487, column: 12, scope: !2655)
!3177 = !DILocation(line: 1487, column: 23, scope: !2655)
!3178 = !DILocation(line: 1487, column: 12, scope: !2655, atomGroup: 78, atomRank: 2)
!3179 = !DILocation(line: 1488, column: 23, scope: !2655)
!3180 = !DILocation(line: 1488, column: 5, scope: !2655)
!3181 = !DILocation(line: 1489, column: 5, scope: !2655)
!3182 = !DILocation(line: 1490, column: 5, scope: !2655)
!3183 = !DILocation(line: 1491, column: 12, scope: !2655)
!3184 = !DILocation(line: 1491, column: 23, scope: !2655)
!3185 = !DILocation(line: 1491, column: 12, scope: !2655, atomGroup: 79, atomRank: 2)
!3186 = !DILocation(line: 1492, column: 23, scope: !2655)
!3187 = !DILocation(line: 1492, column: 5, scope: !2655)
!3188 = !DILocation(line: 1493, column: 5, scope: !2655)
!3189 = !DILocation(line: 1494, column: 5, scope: !2655)
!3190 = !DILocation(line: 1495, column: 12, scope: !2655)
!3191 = !DILocation(line: 1495, column: 23, scope: !2655)
!3192 = !DILocation(line: 1495, column: 12, scope: !2655, atomGroup: 80, atomRank: 2)
!3193 = !DILocation(line: 1496, column: 23, scope: !2655)
!3194 = !DILocation(line: 1496, column: 5, scope: !2655)
!3195 = !DILocation(line: 1497, column: 5, scope: !2655)
!3196 = !DILocation(line: 1498, column: 5, scope: !2655)
!3197 = !DILocation(line: 1499, column: 12, scope: !2655)
!3198 = !DILocation(line: 1499, column: 23, scope: !2655)
!3199 = !DILocation(line: 1499, column: 12, scope: !2655, atomGroup: 81, atomRank: 2)
!3200 = !DILocation(line: 1500, column: 20, scope: !2655)
!3201 = !DILocation(line: 1500, column: 5, scope: !2655)
!3202 = !DILocation(line: 1501, column: 5, scope: !2655)
!3203 = !DILocation(line: 1502, column: 5, scope: !2655)
!3204 = !DILocation(line: 1503, column: 12, scope: !2655)
!3205 = !DILocation(line: 1503, column: 23, scope: !2655)
!3206 = !DILocation(line: 1503, column: 12, scope: !2655, atomGroup: 82, atomRank: 2)
!3207 = !DILocation(line: 1504, column: 20, scope: !2655)
!3208 = !DILocation(line: 1504, column: 5, scope: !2655)
!3209 = !DILocation(line: 1505, column: 5, scope: !2655)
!3210 = !DILocation(line: 1506, column: 5, scope: !2655)
!3211 = !DILocation(line: 1507, column: 5, scope: !2655)
!3212 = !DILocation(line: 1508, column: 5, scope: !2655)
!3213 = !DILocation(line: 1509, column: 12, scope: !2655)
!3214 = !DILocation(line: 1509, column: 23, scope: !2655)
!3215 = !DILocation(line: 1509, column: 12, scope: !2655, atomGroup: 83, atomRank: 2)
!3216 = !DILocation(line: 1510, column: 20, scope: !2655)
!3217 = !DILocation(line: 1510, column: 5, scope: !2655)
!3218 = !DILocation(line: 1511, column: 5, scope: !2655)
!3219 = !DILocation(line: 1512, column: 5, scope: !2655)
!3220 = !DILocation(line: 1513, column: 5, scope: !2655)
!3221 = !DILocation(line: 1514, column: 5, scope: !2655)
!3222 = !DILocation(line: 1515, column: 12, scope: !2655)
!3223 = !DILocation(line: 1515, column: 23, scope: !2655)
!3224 = !DILocation(line: 1515, column: 12, scope: !2655, atomGroup: 84, atomRank: 2)
!3225 = !DILocation(line: 1516, column: 20, scope: !2655)
!3226 = !DILocation(line: 1516, column: 5, scope: !2655)
!3227 = !DILocation(line: 1517, column: 5, scope: !2655)
!3228 = !DILocation(line: 1518, column: 5, scope: !2655)
!3229 = !DILocation(line: 1519, column: 5, scope: !2655)
!3230 = !DILocation(line: 1520, column: 5, scope: !2655)
!3231 = !DILocation(line: 1521, column: 12, scope: !2655)
!3232 = !DILocation(line: 1521, column: 23, scope: !2655)
!3233 = !DILocation(line: 1521, column: 12, scope: !2655, atomGroup: 85, atomRank: 2)
!3234 = !DILocation(line: 1522, column: 20, scope: !2655)
!3235 = !DILocation(line: 1522, column: 5, scope: !2655)
!3236 = !DILocation(line: 1523, column: 5, scope: !2655)
!3237 = !DILocation(line: 1524, column: 5, scope: !2655)
!3238 = !DILocation(line: 1525, column: 5, scope: !2655)
!3239 = !DILocation(line: 1526, column: 5, scope: !2655)
!3240 = !DILocation(line: 1527, column: 12, scope: !2655)
!3241 = !DILocation(line: 1527, column: 23, scope: !2655)
!3242 = !DILocation(line: 1527, column: 12, scope: !2655, atomGroup: 86, atomRank: 2)
!3243 = !DILocation(line: 1528, column: 20, scope: !2655)
!3244 = !DILocation(line: 1528, column: 5, scope: !2655)
!3245 = !DILocation(line: 1529, column: 5, scope: !2655)
!3246 = !DILocation(line: 1530, column: 5, scope: !2655)
!3247 = !DILocation(line: 1531, column: 5, scope: !2655)
!3248 = !DILocation(line: 1532, column: 5, scope: !2655)
!3249 = !DILocation(line: 1533, column: 12, scope: !2655)
!3250 = !DILocation(line: 1533, column: 23, scope: !2655)
!3251 = !DILocation(line: 1533, column: 12, scope: !2655, atomGroup: 87, atomRank: 2)
!3252 = !DILocation(line: 1534, column: 20, scope: !2655)
!3253 = !DILocation(line: 1534, column: 5, scope: !2655)
!3254 = !DILocation(line: 1535, column: 5, scope: !2655)
!3255 = !DILocation(line: 1536, column: 5, scope: !2655)
!3256 = !DILocation(line: 1537, column: 5, scope: !2655)
!3257 = !DILocation(line: 1538, column: 5, scope: !2655)
!3258 = !DILocation(line: 1539, column: 12, scope: !2655)
!3259 = !DILocation(line: 1539, column: 23, scope: !2655)
!3260 = !DILocation(line: 1539, column: 12, scope: !2655, atomGroup: 88, atomRank: 2)
!3261 = !DILocation(line: 1540, column: 20, scope: !2655)
!3262 = !DILocation(line: 1540, column: 5, scope: !2655)
!3263 = !DILocation(line: 1541, column: 5, scope: !2655)
!3264 = !DILocation(line: 1542, column: 5, scope: !2655)
!3265 = !DILocation(line: 1543, column: 5, scope: !2655)
!3266 = !DILocation(line: 1544, column: 5, scope: !2655)
!3267 = !DILocation(line: 1545, column: 12, scope: !2655)
!3268 = !DILocation(line: 1545, column: 23, scope: !2655)
!3269 = !DILocation(line: 1545, column: 12, scope: !2655, atomGroup: 89, atomRank: 2)
!3270 = !DILocation(line: 1546, column: 20, scope: !2655)
!3271 = !DILocation(line: 1546, column: 5, scope: !2655)
!3272 = !DILocation(line: 1547, column: 5, scope: !2655)
!3273 = !DILocation(line: 1548, column: 5, scope: !2655)
!3274 = !DILocation(line: 1549, column: 5, scope: !2655)
!3275 = !DILocation(line: 1550, column: 5, scope: !2655)
!3276 = !DILocation(line: 1551, column: 12, scope: !2655)
!3277 = !DILocation(line: 1551, column: 23, scope: !2655)
!3278 = !DILocation(line: 1551, column: 12, scope: !2655, atomGroup: 90, atomRank: 2)
!3279 = !DILocation(line: 1552, column: 20, scope: !2655)
!3280 = !DILocation(line: 1552, column: 5, scope: !2655)
!3281 = !DILocation(line: 1553, column: 5, scope: !2655)
!3282 = !DILocation(line: 1554, column: 5, scope: !2655)
!3283 = !DILocation(line: 1555, column: 5, scope: !2655)
!3284 = !DILocation(line: 1556, column: 5, scope: !2655)
!3285 = !DILocation(line: 1557, column: 12, scope: !2655)
!3286 = !DILocation(line: 1557, column: 23, scope: !2655)
!3287 = !DILocation(line: 1557, column: 12, scope: !2655, atomGroup: 91, atomRank: 2)
!3288 = !DILocation(line: 1558, column: 20, scope: !2655)
!3289 = !DILocation(line: 1558, column: 5, scope: !2655)
!3290 = !DILocation(line: 1559, column: 5, scope: !2655)
!3291 = !DILocation(line: 1560, column: 5, scope: !2655)
!3292 = !DILocation(line: 1561, column: 5, scope: !2655)
!3293 = !DILocation(line: 1562, column: 5, scope: !2655)
!3294 = !DILocation(line: 1563, column: 12, scope: !2655)
!3295 = !DILocation(line: 1563, column: 23, scope: !2655)
!3296 = !DILocation(line: 1563, column: 12, scope: !2655, atomGroup: 92, atomRank: 2)
!3297 = !DILocation(line: 1564, column: 20, scope: !2655)
!3298 = !DILocation(line: 1564, column: 5, scope: !2655)
!3299 = !DILocation(line: 1565, column: 5, scope: !2655)
!3300 = !DILocation(line: 1566, column: 5, scope: !2655)
!3301 = !DILocation(line: 1567, column: 5, scope: !2655)
!3302 = !DILocation(line: 1568, column: 5, scope: !2655)
!3303 = !DILocation(line: 1569, column: 12, scope: !2655)
!3304 = !DILocation(line: 1569, column: 23, scope: !2655)
!3305 = !DILocation(line: 1570, column: 10, scope: !2655)
!3306 = !DILocation(line: 1570, column: 12, scope: !2655, atomGroup: 94, atomRank: 1)
!3307 = !DILocation(line: 1571, column: 10, scope: !2655)
!3308 = !DILocation(line: 1571, column: 12, scope: !2655, atomGroup: 95, atomRank: 1)
!3309 = !DILocation(line: 1572, column: 10, scope: !2655)
!3310 = !DILocation(line: 1572, column: 19, scope: !2655, atomGroup: 96, atomRank: 1)
!3311 = !DILocation(line: 1573, column: 20, scope: !2655, atomGroup: 97, atomRank: 3)
!3312 = !DILocation(line: 1573, column: 20, scope: !2655, atomGroup: 97, atomRank: 2)
!3313 = !DILocation(line: 1573, column: 10, scope: !2655)
!3314 = !DILocation(line: 1573, column: 18, scope: !2655, atomGroup: 97, atomRank: 1)
!3315 = !DILocation(line: 1574, column: 34, scope: !2655)
!3316 = !DILocation(line: 1574, column: 43, scope: !2655)
!3317 = !DILocation(line: 1574, column: 5, scope: !2655)
!3318 = !DILocation(line: 1575, column: 24, scope: !2655)
!3319 = !DILocation(line: 1575, column: 35, scope: !2655)
!3320 = !DILocation(line: 1575, column: 24, scope: !2655, atomGroup: 98, atomRank: 2)
!3321 = !DILocation(line: 1575, column: 10, scope: !2655)
!3322 = !DILocation(line: 1575, column: 21, scope: !2655, atomGroup: 98, atomRank: 1)
!3323 = !DILocation(line: 1576, column: 24, scope: !2655)
!3324 = !DILocation(line: 1576, column: 35, scope: !2655)
!3325 = !DILocation(line: 1576, column: 24, scope: !2655, atomGroup: 99, atomRank: 2)
!3326 = !DILocation(line: 1576, column: 10, scope: !2655)
!3327 = !DILocation(line: 1576, column: 5, scope: !2655)
!3328 = !DILocation(line: 1576, column: 21, scope: !2655, atomGroup: 99, atomRank: 1)
!3329 = !DILocation(line: 1577, column: 24, scope: !2655)
!3330 = !DILocation(line: 1577, column: 35, scope: !2655)
!3331 = !DILocation(line: 1577, column: 24, scope: !2655, atomGroup: 100, atomRank: 2)
!3332 = !DILocation(line: 1577, column: 10, scope: !2655)
!3333 = !DILocation(line: 1577, column: 5, scope: !2655)
!3334 = !DILocation(line: 1577, column: 21, scope: !2655, atomGroup: 100, atomRank: 1)
!3335 = !DILocation(line: 1578, column: 24, scope: !2655)
!3336 = !DILocation(line: 1578, column: 35, scope: !2655)
!3337 = !DILocation(line: 1578, column: 24, scope: !2655, atomGroup: 101, atomRank: 2)
!3338 = !DILocation(line: 1578, column: 10, scope: !2655)
!3339 = !DILocation(line: 1578, column: 5, scope: !2655)
!3340 = !DILocation(line: 1578, column: 21, scope: !2655, atomGroup: 101, atomRank: 1)
!3341 = !DILocation(line: 1579, column: 10, scope: !2655)
!3342 = !DILocation(line: 1579, column: 17, scope: !2655, atomGroup: 102, atomRank: 1)
!3343 = !DILocation(line: 1580, column: 10, scope: !2655)
!3344 = !DILocation(line: 1580, column: 15, scope: !2655, atomGroup: 103, atomRank: 1)
!3345 = !DILocation(line: 1581, column: 12, scope: !2655)
!3346 = !DILocation(line: 1581, column: 23, scope: !2655)
!3347 = !DILocation(line: 1582, column: 10, scope: !2655)
!3348 = !DILocation(line: 1582, column: 19, scope: !2655, atomGroup: 105, atomRank: 1)
!3349 = !DILocation(line: 1583, column: 20, scope: !2655, atomGroup: 106, atomRank: 3)
!3350 = !DILocation(line: 1583, column: 20, scope: !2655, atomGroup: 106, atomRank: 2)
!3351 = !DILocation(line: 1583, column: 10, scope: !2655)
!3352 = !DILocation(line: 1583, column: 18, scope: !2655, atomGroup: 106, atomRank: 1)
!3353 = !DILocation(line: 1584, column: 34, scope: !2655)
!3354 = !DILocation(line: 1584, column: 43, scope: !2655)
!3355 = !DILocation(line: 1584, column: 5, scope: !2655)
!3356 = !DILocation(line: 1585, column: 24, scope: !2655)
!3357 = !DILocation(line: 1585, column: 35, scope: !2655)
!3358 = !DILocation(line: 1585, column: 24, scope: !2655, atomGroup: 107, atomRank: 2)
!3359 = !DILocation(line: 1585, column: 10, scope: !2655)
!3360 = !DILocation(line: 1585, column: 21, scope: !2655, atomGroup: 107, atomRank: 1)
!3361 = !DILocation(line: 1586, column: 24, scope: !2655)
!3362 = !DILocation(line: 1586, column: 35, scope: !2655)
!3363 = !DILocation(line: 1586, column: 24, scope: !2655, atomGroup: 108, atomRank: 2)
!3364 = !DILocation(line: 1586, column: 10, scope: !2655)
!3365 = !DILocation(line: 1586, column: 5, scope: !2655)
!3366 = !DILocation(line: 1586, column: 21, scope: !2655, atomGroup: 108, atomRank: 1)
!3367 = !DILocation(line: 1587, column: 24, scope: !2655)
!3368 = !DILocation(line: 1587, column: 35, scope: !2655)
!3369 = !DILocation(line: 1587, column: 24, scope: !2655, atomGroup: 109, atomRank: 2)
!3370 = !DILocation(line: 1587, column: 10, scope: !2655)
!3371 = !DILocation(line: 1587, column: 5, scope: !2655)
!3372 = !DILocation(line: 1587, column: 21, scope: !2655, atomGroup: 109, atomRank: 1)
!3373 = !DILocation(line: 1588, column: 24, scope: !2655)
!3374 = !DILocation(line: 1588, column: 35, scope: !2655)
!3375 = !DILocation(line: 1588, column: 24, scope: !2655, atomGroup: 110, atomRank: 2)
!3376 = !DILocation(line: 1588, column: 10, scope: !2655)
!3377 = !DILocation(line: 1588, column: 5, scope: !2655)
!3378 = !DILocation(line: 1588, column: 21, scope: !2655, atomGroup: 110, atomRank: 1)
!3379 = !DILocation(line: 1589, column: 24, scope: !2655)
!3380 = !DILocation(line: 1589, column: 35, scope: !2655)
!3381 = !DILocation(line: 1589, column: 24, scope: !2655, atomGroup: 111, atomRank: 2)
!3382 = !DILocation(line: 1589, column: 10, scope: !2655)
!3383 = !DILocation(line: 1589, column: 5, scope: !2655)
!3384 = !DILocation(line: 1589, column: 21, scope: !2655, atomGroup: 111, atomRank: 1)
!3385 = !DILocation(line: 1590, column: 24, scope: !2655)
!3386 = !DILocation(line: 1590, column: 35, scope: !2655)
!3387 = !DILocation(line: 1590, column: 24, scope: !2655, atomGroup: 112, atomRank: 2)
!3388 = !DILocation(line: 1590, column: 10, scope: !2655)
!3389 = !DILocation(line: 1590, column: 5, scope: !2655)
!3390 = !DILocation(line: 1590, column: 21, scope: !2655, atomGroup: 112, atomRank: 1)
!3391 = !DILocation(line: 1591, column: 24, scope: !2655)
!3392 = !DILocation(line: 1591, column: 35, scope: !2655)
!3393 = !DILocation(line: 1591, column: 24, scope: !2655, atomGroup: 113, atomRank: 2)
!3394 = !DILocation(line: 1591, column: 10, scope: !2655)
!3395 = !DILocation(line: 1591, column: 5, scope: !2655)
!3396 = !DILocation(line: 1591, column: 21, scope: !2655, atomGroup: 113, atomRank: 1)
!3397 = !DILocation(line: 1592, column: 24, scope: !2655)
!3398 = !DILocation(line: 1592, column: 35, scope: !2655)
!3399 = !DILocation(line: 1592, column: 24, scope: !2655, atomGroup: 114, atomRank: 2)
!3400 = !DILocation(line: 1592, column: 10, scope: !2655)
!3401 = !DILocation(line: 1592, column: 5, scope: !2655)
!3402 = !DILocation(line: 1592, column: 21, scope: !2655, atomGroup: 114, atomRank: 1)
!3403 = !DILocation(line: 1593, column: 24, scope: !2655)
!3404 = !DILocation(line: 1593, column: 35, scope: !2655)
!3405 = !DILocation(line: 1593, column: 24, scope: !2655, atomGroup: 115, atomRank: 2)
!3406 = !DILocation(line: 1593, column: 10, scope: !2655)
!3407 = !DILocation(line: 1593, column: 5, scope: !2655)
!3408 = !DILocation(line: 1593, column: 21, scope: !2655, atomGroup: 115, atomRank: 1)
!3409 = !DILocation(line: 1594, column: 24, scope: !2655)
!3410 = !DILocation(line: 1594, column: 35, scope: !2655)
!3411 = !DILocation(line: 1594, column: 24, scope: !2655, atomGroup: 116, atomRank: 2)
!3412 = !DILocation(line: 1594, column: 10, scope: !2655)
!3413 = !DILocation(line: 1594, column: 5, scope: !2655)
!3414 = !DILocation(line: 1594, column: 21, scope: !2655, atomGroup: 116, atomRank: 1)
!3415 = !DILocation(line: 1595, column: 10, scope: !2655)
!3416 = !DILocation(line: 1595, column: 17, scope: !2655, atomGroup: 117, atomRank: 1)
!3417 = !DILocation(line: 1596, column: 10, scope: !2655)
!3418 = !DILocation(line: 1596, column: 15, scope: !2655, atomGroup: 118, atomRank: 1)
!3419 = !DILocation(line: 1597, column: 12, scope: !2655)
!3420 = !DILocation(line: 1597, column: 23, scope: !2655)
!3421 = !DILocation(line: 1598, column: 10, scope: !2655)
!3422 = !DILocation(line: 1598, column: 12, scope: !2655, atomGroup: 120, atomRank: 1)
!3423 = !DILocation(line: 1599, column: 10, scope: !2655)
!3424 = !DILocation(line: 1599, column: 12, scope: !2655, atomGroup: 121, atomRank: 1)
!3425 = !DILocation(line: 1600, column: 10, scope: !2655)
!3426 = !DILocation(line: 1600, column: 19, scope: !2655, atomGroup: 122, atomRank: 1)
!3427 = !DILocation(line: 1601, column: 20, scope: !2655, atomGroup: 123, atomRank: 3)
!3428 = !DILocation(line: 1601, column: 20, scope: !2655, atomGroup: 123, atomRank: 2)
!3429 = !DILocation(line: 1601, column: 10, scope: !2655)
!3430 = !DILocation(line: 1601, column: 18, scope: !2655, atomGroup: 123, atomRank: 1)
!3431 = !DILocation(line: 1602, column: 34, scope: !2655)
!3432 = !DILocation(line: 1602, column: 43, scope: !2655)
!3433 = !DILocation(line: 1602, column: 5, scope: !2655)
!3434 = !DILocation(line: 1603, column: 24, scope: !2655)
!3435 = !DILocation(line: 1603, column: 35, scope: !2655)
!3436 = !DILocation(line: 1603, column: 24, scope: !2655, atomGroup: 124, atomRank: 2)
!3437 = !DILocation(line: 1603, column: 10, scope: !2655)
!3438 = !DILocation(line: 1603, column: 21, scope: !2655, atomGroup: 124, atomRank: 1)
!3439 = !DILocation(line: 1604, column: 24, scope: !2655)
!3440 = !DILocation(line: 1604, column: 35, scope: !2655)
!3441 = !DILocation(line: 1604, column: 24, scope: !2655, atomGroup: 125, atomRank: 2)
!3442 = !DILocation(line: 1604, column: 10, scope: !2655)
!3443 = !DILocation(line: 1604, column: 5, scope: !2655)
!3444 = !DILocation(line: 1604, column: 21, scope: !2655, atomGroup: 125, atomRank: 1)
!3445 = !DILocation(line: 1605, column: 24, scope: !2655)
!3446 = !DILocation(line: 1605, column: 35, scope: !2655)
!3447 = !DILocation(line: 1605, column: 24, scope: !2655, atomGroup: 126, atomRank: 2)
!3448 = !DILocation(line: 1605, column: 10, scope: !2655)
!3449 = !DILocation(line: 1605, column: 5, scope: !2655)
!3450 = !DILocation(line: 1605, column: 21, scope: !2655, atomGroup: 126, atomRank: 1)
!3451 = !DILocation(line: 1606, column: 10, scope: !2655)
!3452 = !DILocation(line: 1606, column: 17, scope: !2655, atomGroup: 127, atomRank: 1)
!3453 = !DILocation(line: 1607, column: 10, scope: !2655)
!3454 = !DILocation(line: 1607, column: 15, scope: !2655, atomGroup: 128, atomRank: 1)
!3455 = !DILocation(line: 1608, column: 12, scope: !2655)
!3456 = !DILocation(line: 1608, column: 23, scope: !2655)
!3457 = !DILocation(line: 1609, column: 10, scope: !2655)
!3458 = !DILocation(line: 1609, column: 12, scope: !2655, atomGroup: 130, atomRank: 1)
!3459 = !DILocation(line: 1610, column: 10, scope: !2655)
!3460 = !DILocation(line: 1610, column: 12, scope: !2655, atomGroup: 131, atomRank: 1)
!3461 = !DILocation(line: 1611, column: 10, scope: !2655)
!3462 = !DILocation(line: 1611, column: 19, scope: !2655, atomGroup: 132, atomRank: 1)
!3463 = !DILocation(line: 1612, column: 20, scope: !2655, atomGroup: 133, atomRank: 3)
!3464 = !DILocation(line: 1612, column: 20, scope: !2655, atomGroup: 133, atomRank: 2)
!3465 = !DILocation(line: 1612, column: 10, scope: !2655)
!3466 = !DILocation(line: 1612, column: 18, scope: !2655, atomGroup: 133, atomRank: 1)
!3467 = !DILocation(line: 1613, column: 34, scope: !2655)
!3468 = !DILocation(line: 1613, column: 43, scope: !2655)
!3469 = !DILocation(line: 1613, column: 5, scope: !2655)
!3470 = !DILocation(line: 1614, column: 24, scope: !2655)
!3471 = !DILocation(line: 1614, column: 35, scope: !2655)
!3472 = !DILocation(line: 1614, column: 24, scope: !2655, atomGroup: 134, atomRank: 2)
!3473 = !DILocation(line: 1614, column: 10, scope: !2655)
!3474 = !DILocation(line: 1614, column: 21, scope: !2655, atomGroup: 134, atomRank: 1)
!3475 = !DILocation(line: 1615, column: 24, scope: !2655)
!3476 = !DILocation(line: 1615, column: 35, scope: !2655)
!3477 = !DILocation(line: 1615, column: 24, scope: !2655, atomGroup: 135, atomRank: 2)
!3478 = !DILocation(line: 1615, column: 10, scope: !2655)
!3479 = !DILocation(line: 1615, column: 5, scope: !2655)
!3480 = !DILocation(line: 1615, column: 21, scope: !2655, atomGroup: 135, atomRank: 1)
!3481 = !DILocation(line: 1616, column: 24, scope: !2655)
!3482 = !DILocation(line: 1616, column: 35, scope: !2655)
!3483 = !DILocation(line: 1616, column: 24, scope: !2655, atomGroup: 136, atomRank: 2)
!3484 = !DILocation(line: 1616, column: 10, scope: !2655)
!3485 = !DILocation(line: 1616, column: 5, scope: !2655)
!3486 = !DILocation(line: 1616, column: 21, scope: !2655, atomGroup: 136, atomRank: 1)
!3487 = !DILocation(line: 1617, column: 24, scope: !2655)
!3488 = !DILocation(line: 1617, column: 35, scope: !2655)
!3489 = !DILocation(line: 1617, column: 24, scope: !2655, atomGroup: 137, atomRank: 2)
!3490 = !DILocation(line: 1617, column: 10, scope: !2655)
!3491 = !DILocation(line: 1617, column: 5, scope: !2655)
!3492 = !DILocation(line: 1617, column: 21, scope: !2655, atomGroup: 137, atomRank: 1)
!3493 = !DILocation(line: 1618, column: 24, scope: !2655)
!3494 = !DILocation(line: 1618, column: 35, scope: !2655)
!3495 = !DILocation(line: 1618, column: 24, scope: !2655, atomGroup: 138, atomRank: 2)
!3496 = !DILocation(line: 1618, column: 10, scope: !2655)
!3497 = !DILocation(line: 1618, column: 5, scope: !2655)
!3498 = !DILocation(line: 1618, column: 21, scope: !2655, atomGroup: 138, atomRank: 1)
!3499 = !DILocation(line: 1619, column: 24, scope: !2655)
!3500 = !DILocation(line: 1619, column: 35, scope: !2655)
!3501 = !DILocation(line: 1619, column: 24, scope: !2655, atomGroup: 139, atomRank: 2)
!3502 = !DILocation(line: 1619, column: 10, scope: !2655)
!3503 = !DILocation(line: 1619, column: 5, scope: !2655)
!3504 = !DILocation(line: 1619, column: 21, scope: !2655, atomGroup: 139, atomRank: 1)
!3505 = !DILocation(line: 1620, column: 24, scope: !2655)
!3506 = !DILocation(line: 1620, column: 35, scope: !2655)
!3507 = !DILocation(line: 1620, column: 24, scope: !2655, atomGroup: 140, atomRank: 2)
!3508 = !DILocation(line: 1620, column: 10, scope: !2655)
!3509 = !DILocation(line: 1620, column: 5, scope: !2655)
!3510 = !DILocation(line: 1620, column: 21, scope: !2655, atomGroup: 140, atomRank: 1)
!3511 = !DILocation(line: 1621, column: 24, scope: !2655)
!3512 = !DILocation(line: 1621, column: 35, scope: !2655)
!3513 = !DILocation(line: 1621, column: 24, scope: !2655, atomGroup: 141, atomRank: 2)
!3514 = !DILocation(line: 1621, column: 10, scope: !2655)
!3515 = !DILocation(line: 1621, column: 5, scope: !2655)
!3516 = !DILocation(line: 1621, column: 21, scope: !2655, atomGroup: 141, atomRank: 1)
!3517 = !DILocation(line: 1622, column: 10, scope: !2655)
!3518 = !DILocation(line: 1622, column: 17, scope: !2655, atomGroup: 142, atomRank: 1)
!3519 = !DILocation(line: 1623, column: 10, scope: !2655)
!3520 = !DILocation(line: 1623, column: 15, scope: !2655, atomGroup: 143, atomRank: 1)
!3521 = !DILocation(line: 1624, column: 12, scope: !2655)
!3522 = !DILocation(line: 1624, column: 23, scope: !2655)
!3523 = !DILocation(line: 1625, column: 10, scope: !2655)
!3524 = !DILocation(line: 1625, column: 12, scope: !2655, atomGroup: 145, atomRank: 1)
!3525 = !DILocation(line: 1626, column: 10, scope: !2655)
!3526 = !DILocation(line: 1626, column: 12, scope: !2655, atomGroup: 146, atomRank: 1)
!3527 = !DILocation(line: 1627, column: 10, scope: !2655)
!3528 = !DILocation(line: 1627, column: 19, scope: !2655, atomGroup: 147, atomRank: 1)
!3529 = !DILocation(line: 1628, column: 20, scope: !2655, atomGroup: 148, atomRank: 3)
!3530 = !DILocation(line: 1628, column: 20, scope: !2655, atomGroup: 148, atomRank: 2)
!3531 = !DILocation(line: 1628, column: 10, scope: !2655)
!3532 = !DILocation(line: 1628, column: 18, scope: !2655, atomGroup: 148, atomRank: 1)
!3533 = !DILocation(line: 1629, column: 34, scope: !2655)
!3534 = !DILocation(line: 1629, column: 43, scope: !2655)
!3535 = !DILocation(line: 1629, column: 5, scope: !2655)
!3536 = !DILocation(line: 1630, column: 24, scope: !2655)
!3537 = !DILocation(line: 1630, column: 35, scope: !2655)
!3538 = !DILocation(line: 1630, column: 24, scope: !2655, atomGroup: 149, atomRank: 2)
!3539 = !DILocation(line: 1630, column: 10, scope: !2655)
!3540 = !DILocation(line: 1630, column: 21, scope: !2655, atomGroup: 149, atomRank: 1)
!3541 = !DILocation(line: 1631, column: 24, scope: !2655)
!3542 = !DILocation(line: 1631, column: 35, scope: !2655)
!3543 = !DILocation(line: 1631, column: 24, scope: !2655, atomGroup: 150, atomRank: 2)
!3544 = !DILocation(line: 1631, column: 10, scope: !2655)
!3545 = !DILocation(line: 1631, column: 5, scope: !2655)
!3546 = !DILocation(line: 1631, column: 21, scope: !2655, atomGroup: 150, atomRank: 1)
!3547 = !DILocation(line: 1632, column: 24, scope: !2655)
!3548 = !DILocation(line: 1632, column: 35, scope: !2655)
!3549 = !DILocation(line: 1632, column: 24, scope: !2655, atomGroup: 151, atomRank: 2)
!3550 = !DILocation(line: 1632, column: 10, scope: !2655)
!3551 = !DILocation(line: 1632, column: 5, scope: !2655)
!3552 = !DILocation(line: 1632, column: 21, scope: !2655, atomGroup: 151, atomRank: 1)
!3553 = !DILocation(line: 1633, column: 24, scope: !2655)
!3554 = !DILocation(line: 1633, column: 35, scope: !2655)
!3555 = !DILocation(line: 1633, column: 24, scope: !2655, atomGroup: 152, atomRank: 2)
!3556 = !DILocation(line: 1633, column: 10, scope: !2655)
!3557 = !DILocation(line: 1633, column: 5, scope: !2655)
!3558 = !DILocation(line: 1633, column: 21, scope: !2655, atomGroup: 152, atomRank: 1)
!3559 = !DILocation(line: 1634, column: 24, scope: !2655)
!3560 = !DILocation(line: 1634, column: 35, scope: !2655)
!3561 = !DILocation(line: 1634, column: 24, scope: !2655, atomGroup: 153, atomRank: 2)
!3562 = !DILocation(line: 1634, column: 10, scope: !2655)
!3563 = !DILocation(line: 1634, column: 5, scope: !2655)
!3564 = !DILocation(line: 1634, column: 21, scope: !2655, atomGroup: 153, atomRank: 1)
!3565 = !DILocation(line: 1635, column: 24, scope: !2655)
!3566 = !DILocation(line: 1635, column: 35, scope: !2655)
!3567 = !DILocation(line: 1635, column: 24, scope: !2655, atomGroup: 154, atomRank: 2)
!3568 = !DILocation(line: 1635, column: 10, scope: !2655)
!3569 = !DILocation(line: 1635, column: 5, scope: !2655)
!3570 = !DILocation(line: 1635, column: 21, scope: !2655, atomGroup: 154, atomRank: 1)
!3571 = !DILocation(line: 1636, column: 10, scope: !2655)
!3572 = !DILocation(line: 1636, column: 15, scope: !2655, atomGroup: 155, atomRank: 1)
!3573 = !DILocation(line: 1637, column: 10, scope: !2655)
!3574 = !DILocation(line: 1637, column: 17, scope: !2655, atomGroup: 156, atomRank: 1)
!3575 = !DILocation(line: 1638, column: 12, scope: !2655)
!3576 = !DILocation(line: 1638, column: 23, scope: !2655)
!3577 = !DILocation(line: 1639, column: 10, scope: !2655)
!3578 = !DILocation(line: 1639, column: 12, scope: !2655, atomGroup: 158, atomRank: 1)
!3579 = !DILocation(line: 1640, column: 10, scope: !2655)
!3580 = !DILocation(line: 1640, column: 12, scope: !2655, atomGroup: 159, atomRank: 1)
!3581 = !DILocation(line: 1641, column: 10, scope: !2655)
!3582 = !DILocation(line: 1641, column: 19, scope: !2655, atomGroup: 160, atomRank: 1)
!3583 = !DILocation(line: 1642, column: 20, scope: !2655, atomGroup: 161, atomRank: 3)
!3584 = !DILocation(line: 1642, column: 20, scope: !2655, atomGroup: 161, atomRank: 2)
!3585 = !DILocation(line: 1642, column: 10, scope: !2655)
!3586 = !DILocation(line: 1642, column: 18, scope: !2655, atomGroup: 161, atomRank: 1)
!3587 = !DILocation(line: 1643, column: 34, scope: !2655)
!3588 = !DILocation(line: 1643, column: 43, scope: !2655)
!3589 = !DILocation(line: 1643, column: 5, scope: !2655)
!3590 = !DILocation(line: 1644, column: 24, scope: !2655)
!3591 = !DILocation(line: 1644, column: 35, scope: !2655)
!3592 = !DILocation(line: 1644, column: 24, scope: !2655, atomGroup: 162, atomRank: 2)
!3593 = !DILocation(line: 1644, column: 10, scope: !2655)
!3594 = !DILocation(line: 1644, column: 21, scope: !2655, atomGroup: 162, atomRank: 1)
!3595 = !DILocation(line: 1645, column: 24, scope: !2655)
!3596 = !DILocation(line: 1645, column: 35, scope: !2655)
!3597 = !DILocation(line: 1645, column: 24, scope: !2655, atomGroup: 163, atomRank: 2)
!3598 = !DILocation(line: 1645, column: 10, scope: !2655)
!3599 = !DILocation(line: 1645, column: 5, scope: !2655)
!3600 = !DILocation(line: 1645, column: 21, scope: !2655, atomGroup: 163, atomRank: 1)
!3601 = !DILocation(line: 1646, column: 24, scope: !2655)
!3602 = !DILocation(line: 1646, column: 35, scope: !2655)
!3603 = !DILocation(line: 1646, column: 24, scope: !2655, atomGroup: 164, atomRank: 2)
!3604 = !DILocation(line: 1646, column: 10, scope: !2655)
!3605 = !DILocation(line: 1646, column: 5, scope: !2655)
!3606 = !DILocation(line: 1646, column: 21, scope: !2655, atomGroup: 164, atomRank: 1)
!3607 = !DILocation(line: 1647, column: 24, scope: !2655)
!3608 = !DILocation(line: 1647, column: 35, scope: !2655)
!3609 = !DILocation(line: 1647, column: 24, scope: !2655, atomGroup: 165, atomRank: 2)
!3610 = !DILocation(line: 1647, column: 10, scope: !2655)
!3611 = !DILocation(line: 1647, column: 5, scope: !2655)
!3612 = !DILocation(line: 1647, column: 21, scope: !2655, atomGroup: 165, atomRank: 1)
!3613 = !DILocation(line: 1648, column: 24, scope: !2655)
!3614 = !DILocation(line: 1648, column: 35, scope: !2655)
!3615 = !DILocation(line: 1648, column: 24, scope: !2655, atomGroup: 166, atomRank: 2)
!3616 = !DILocation(line: 1648, column: 10, scope: !2655)
!3617 = !DILocation(line: 1648, column: 5, scope: !2655)
!3618 = !DILocation(line: 1648, column: 21, scope: !2655, atomGroup: 166, atomRank: 1)
!3619 = !DILocation(line: 1649, column: 10, scope: !2655)
!3620 = !DILocation(line: 1649, column: 17, scope: !2655, atomGroup: 167, atomRank: 1)
!3621 = !DILocation(line: 1650, column: 10, scope: !2655)
!3622 = !DILocation(line: 1650, column: 15, scope: !2655, atomGroup: 168, atomRank: 1)
!3623 = !DILocation(line: 1651, column: 12, scope: !2655)
!3624 = !DILocation(line: 1651, column: 23, scope: !2655)
!3625 = !DILocation(line: 1652, column: 10, scope: !2655)
!3626 = !DILocation(line: 1652, column: 12, scope: !2655, atomGroup: 170, atomRank: 1)
!3627 = !DILocation(line: 1653, column: 10, scope: !2655)
!3628 = !DILocation(line: 1653, column: 12, scope: !2655, atomGroup: 171, atomRank: 1)
!3629 = !DILocation(line: 1654, column: 10, scope: !2655)
!3630 = !DILocation(line: 1654, column: 19, scope: !2655, atomGroup: 172, atomRank: 1)
!3631 = !DILocation(line: 1655, column: 20, scope: !2655, atomGroup: 173, atomRank: 3)
!3632 = !DILocation(line: 1655, column: 20, scope: !2655, atomGroup: 173, atomRank: 2)
!3633 = !DILocation(line: 1655, column: 10, scope: !2655)
!3634 = !DILocation(line: 1655, column: 18, scope: !2655, atomGroup: 173, atomRank: 1)
!3635 = !DILocation(line: 1656, column: 34, scope: !2655)
!3636 = !DILocation(line: 1656, column: 43, scope: !2655)
!3637 = !DILocation(line: 1656, column: 5, scope: !2655)
!3638 = !DILocation(line: 1657, column: 24, scope: !2655)
!3639 = !DILocation(line: 1657, column: 35, scope: !2655)
!3640 = !DILocation(line: 1657, column: 24, scope: !2655, atomGroup: 174, atomRank: 2)
!3641 = !DILocation(line: 1657, column: 10, scope: !2655)
!3642 = !DILocation(line: 1657, column: 21, scope: !2655, atomGroup: 174, atomRank: 1)
!3643 = !DILocation(line: 1658, column: 24, scope: !2655)
!3644 = !DILocation(line: 1658, column: 35, scope: !2655)
!3645 = !DILocation(line: 1658, column: 24, scope: !2655, atomGroup: 175, atomRank: 2)
!3646 = !DILocation(line: 1658, column: 10, scope: !2655)
!3647 = !DILocation(line: 1658, column: 5, scope: !2655)
!3648 = !DILocation(line: 1658, column: 21, scope: !2655, atomGroup: 175, atomRank: 1)
!3649 = !DILocation(line: 1659, column: 24, scope: !2655)
!3650 = !DILocation(line: 1659, column: 35, scope: !2655)
!3651 = !DILocation(line: 1659, column: 24, scope: !2655, atomGroup: 176, atomRank: 2)
!3652 = !DILocation(line: 1659, column: 10, scope: !2655)
!3653 = !DILocation(line: 1659, column: 5, scope: !2655)
!3654 = !DILocation(line: 1659, column: 21, scope: !2655, atomGroup: 176, atomRank: 1)
!3655 = !DILocation(line: 1660, column: 24, scope: !2655)
!3656 = !DILocation(line: 1660, column: 35, scope: !2655)
!3657 = !DILocation(line: 1660, column: 24, scope: !2655, atomGroup: 177, atomRank: 2)
!3658 = !DILocation(line: 1660, column: 10, scope: !2655)
!3659 = !DILocation(line: 1660, column: 5, scope: !2655)
!3660 = !DILocation(line: 1660, column: 21, scope: !2655, atomGroup: 177, atomRank: 1)
!3661 = !DILocation(line: 1661, column: 24, scope: !2655)
!3662 = !DILocation(line: 1661, column: 35, scope: !2655)
!3663 = !DILocation(line: 1661, column: 24, scope: !2655, atomGroup: 178, atomRank: 2)
!3664 = !DILocation(line: 1661, column: 10, scope: !2655)
!3665 = !DILocation(line: 1661, column: 5, scope: !2655)
!3666 = !DILocation(line: 1661, column: 21, scope: !2655, atomGroup: 178, atomRank: 1)
!3667 = !DILocation(line: 1662, column: 10, scope: !2655)
!3668 = !DILocation(line: 1662, column: 17, scope: !2655, atomGroup: 179, atomRank: 1)
!3669 = !DILocation(line: 1663, column: 10, scope: !2655)
!3670 = !DILocation(line: 1663, column: 15, scope: !2655, atomGroup: 180, atomRank: 1)
!3671 = !DILocation(line: 1664, column: 12, scope: !2655)
!3672 = !DILocation(line: 1664, column: 23, scope: !2655)
!3673 = !DILocation(line: 1665, column: 10, scope: !2655)
!3674 = !DILocation(line: 1665, column: 19, scope: !2655, atomGroup: 182, atomRank: 1)
!3675 = !DILocation(line: 1666, column: 10, scope: !2655)
!3676 = !DILocation(line: 1666, column: 12, scope: !2655, atomGroup: 183, atomRank: 1)
!3677 = !DILocation(line: 1667, column: 10, scope: !2655)
!3678 = !DILocation(line: 1667, column: 12, scope: !2655, atomGroup: 184, atomRank: 1)
!3679 = !DILocation(line: 1668, column: 20, scope: !2655, atomGroup: 185, atomRank: 3)
!3680 = !DILocation(line: 1668, column: 20, scope: !2655, atomGroup: 185, atomRank: 2)
!3681 = !DILocation(line: 1668, column: 10, scope: !2655)
!3682 = !DILocation(line: 1668, column: 18, scope: !2655, atomGroup: 185, atomRank: 1)
!3683 = !DILocation(line: 1669, column: 34, scope: !2655)
!3684 = !DILocation(line: 1669, column: 43, scope: !2655)
!3685 = !DILocation(line: 1669, column: 5, scope: !2655)
!3686 = !DILocation(line: 1670, column: 24, scope: !2655)
!3687 = !DILocation(line: 1670, column: 35, scope: !2655)
!3688 = !DILocation(line: 1670, column: 24, scope: !2655, atomGroup: 186, atomRank: 2)
!3689 = !DILocation(line: 1670, column: 10, scope: !2655)
!3690 = !DILocation(line: 1670, column: 21, scope: !2655, atomGroup: 186, atomRank: 1)
!3691 = !DILocation(line: 1671, column: 24, scope: !2655)
!3692 = !DILocation(line: 1671, column: 35, scope: !2655)
!3693 = !DILocation(line: 1671, column: 24, scope: !2655, atomGroup: 187, atomRank: 2)
!3694 = !DILocation(line: 1671, column: 10, scope: !2655)
!3695 = !DILocation(line: 1671, column: 5, scope: !2655)
!3696 = !DILocation(line: 1671, column: 21, scope: !2655, atomGroup: 187, atomRank: 1)
!3697 = !DILocation(line: 1672, column: 24, scope: !2655)
!3698 = !DILocation(line: 1672, column: 35, scope: !2655)
!3699 = !DILocation(line: 1672, column: 24, scope: !2655, atomGroup: 188, atomRank: 2)
!3700 = !DILocation(line: 1672, column: 10, scope: !2655)
!3701 = !DILocation(line: 1672, column: 5, scope: !2655)
!3702 = !DILocation(line: 1672, column: 21, scope: !2655, atomGroup: 188, atomRank: 1)
!3703 = !DILocation(line: 1673, column: 24, scope: !2655)
!3704 = !DILocation(line: 1673, column: 35, scope: !2655)
!3705 = !DILocation(line: 1673, column: 24, scope: !2655, atomGroup: 189, atomRank: 2)
!3706 = !DILocation(line: 1673, column: 10, scope: !2655)
!3707 = !DILocation(line: 1673, column: 5, scope: !2655)
!3708 = !DILocation(line: 1673, column: 21, scope: !2655, atomGroup: 189, atomRank: 1)
!3709 = !DILocation(line: 1674, column: 24, scope: !2655)
!3710 = !DILocation(line: 1674, column: 35, scope: !2655)
!3711 = !DILocation(line: 1674, column: 24, scope: !2655, atomGroup: 190, atomRank: 2)
!3712 = !DILocation(line: 1674, column: 10, scope: !2655)
!3713 = !DILocation(line: 1674, column: 5, scope: !2655)
!3714 = !DILocation(line: 1674, column: 21, scope: !2655, atomGroup: 190, atomRank: 1)
!3715 = !DILocation(line: 1675, column: 24, scope: !2655)
!3716 = !DILocation(line: 1675, column: 35, scope: !2655)
!3717 = !DILocation(line: 1675, column: 24, scope: !2655, atomGroup: 191, atomRank: 2)
!3718 = !DILocation(line: 1675, column: 10, scope: !2655)
!3719 = !DILocation(line: 1675, column: 5, scope: !2655)
!3720 = !DILocation(line: 1675, column: 21, scope: !2655, atomGroup: 191, atomRank: 1)
!3721 = !DILocation(line: 1676, column: 24, scope: !2655)
!3722 = !DILocation(line: 1676, column: 35, scope: !2655)
!3723 = !DILocation(line: 1676, column: 24, scope: !2655, atomGroup: 192, atomRank: 2)
!3724 = !DILocation(line: 1676, column: 10, scope: !2655)
!3725 = !DILocation(line: 1676, column: 5, scope: !2655)
!3726 = !DILocation(line: 1676, column: 21, scope: !2655, atomGroup: 192, atomRank: 1)
!3727 = !DILocation(line: 1677, column: 24, scope: !2655)
!3728 = !DILocation(line: 1677, column: 35, scope: !2655)
!3729 = !DILocation(line: 1677, column: 24, scope: !2655, atomGroup: 193, atomRank: 2)
!3730 = !DILocation(line: 1677, column: 10, scope: !2655)
!3731 = !DILocation(line: 1677, column: 5, scope: !2655)
!3732 = !DILocation(line: 1677, column: 21, scope: !2655, atomGroup: 193, atomRank: 1)
!3733 = !DILocation(line: 1678, column: 24, scope: !2655)
!3734 = !DILocation(line: 1678, column: 35, scope: !2655)
!3735 = !DILocation(line: 1678, column: 24, scope: !2655, atomGroup: 194, atomRank: 2)
!3736 = !DILocation(line: 1678, column: 10, scope: !2655)
!3737 = !DILocation(line: 1678, column: 5, scope: !2655)
!3738 = !DILocation(line: 1678, column: 21, scope: !2655, atomGroup: 194, atomRank: 1)
!3739 = !DILocation(line: 1679, column: 24, scope: !2655)
!3740 = !DILocation(line: 1679, column: 35, scope: !2655)
!3741 = !DILocation(line: 1679, column: 24, scope: !2655, atomGroup: 195, atomRank: 2)
!3742 = !DILocation(line: 1679, column: 10, scope: !2655)
!3743 = !DILocation(line: 1679, column: 5, scope: !2655)
!3744 = !DILocation(line: 1679, column: 21, scope: !2655, atomGroup: 195, atomRank: 1)
!3745 = !DILocation(line: 1680, column: 25, scope: !2655)
!3746 = !DILocation(line: 1680, column: 36, scope: !2655)
!3747 = !DILocation(line: 1680, column: 25, scope: !2655, atomGroup: 196, atomRank: 2)
!3748 = !DILocation(line: 1680, column: 10, scope: !2655)
!3749 = !DILocation(line: 1680, column: 5, scope: !2655)
!3750 = !DILocation(line: 1680, column: 22, scope: !2655, atomGroup: 196, atomRank: 1)
!3751 = !DILocation(line: 1681, column: 25, scope: !2655)
!3752 = !DILocation(line: 1681, column: 36, scope: !2655)
!3753 = !DILocation(line: 1681, column: 25, scope: !2655, atomGroup: 197, atomRank: 2)
!3754 = !DILocation(line: 1681, column: 10, scope: !2655)
!3755 = !DILocation(line: 1681, column: 5, scope: !2655)
!3756 = !DILocation(line: 1681, column: 22, scope: !2655, atomGroup: 197, atomRank: 1)
!3757 = !DILocation(line: 1682, column: 25, scope: !2655)
!3758 = !DILocation(line: 1682, column: 36, scope: !2655)
!3759 = !DILocation(line: 1682, column: 25, scope: !2655, atomGroup: 198, atomRank: 2)
!3760 = !DILocation(line: 1682, column: 10, scope: !2655)
!3761 = !DILocation(line: 1682, column: 5, scope: !2655)
!3762 = !DILocation(line: 1682, column: 22, scope: !2655, atomGroup: 198, atomRank: 1)
!3763 = !DILocation(line: 1683, column: 25, scope: !2655)
!3764 = !DILocation(line: 1683, column: 36, scope: !2655)
!3765 = !DILocation(line: 1683, column: 25, scope: !2655, atomGroup: 199, atomRank: 2)
!3766 = !DILocation(line: 1683, column: 10, scope: !2655)
!3767 = !DILocation(line: 1683, column: 5, scope: !2655)
!3768 = !DILocation(line: 1683, column: 22, scope: !2655, atomGroup: 199, atomRank: 1)
!3769 = !DILocation(line: 1684, column: 25, scope: !2655)
!3770 = !DILocation(line: 1684, column: 36, scope: !2655)
!3771 = !DILocation(line: 1684, column: 25, scope: !2655, atomGroup: 200, atomRank: 2)
!3772 = !DILocation(line: 1684, column: 10, scope: !2655)
!3773 = !DILocation(line: 1684, column: 5, scope: !2655)
!3774 = !DILocation(line: 1684, column: 22, scope: !2655, atomGroup: 200, atomRank: 1)
!3775 = !DILocation(line: 1685, column: 10, scope: !2655)
!3776 = !DILocation(line: 1685, column: 21, scope: !2655, atomGroup: 201, atomRank: 1)
!3777 = !DILocation(line: 1686, column: 22, scope: !2655, atomGroup: 202, atomRank: 3)
!3778 = !DILocation(line: 1686, column: 22, scope: !2655, atomGroup: 202, atomRank: 2)
!3779 = !DILocation(line: 1686, column: 10, scope: !2655)
!3780 = !DILocation(line: 1686, column: 20, scope: !2655, atomGroup: 202, atomRank: 1)
!3781 = !DILocation(line: 1687, column: 36, scope: !2655)
!3782 = !DILocation(line: 1687, column: 47, scope: !2655)
!3783 = !DILocation(line: 1687, column: 5, scope: !2655)
!3784 = !DILocation(line: 1688, column: 26, scope: !2655)
!3785 = !DILocation(line: 1688, column: 37, scope: !2655)
!3786 = !DILocation(line: 1688, column: 26, scope: !2655, atomGroup: 203, atomRank: 2)
!3787 = !DILocation(line: 1688, column: 10, scope: !2655)
!3788 = !DILocation(line: 1688, column: 23, scope: !2655, atomGroup: 203, atomRank: 1)
!3789 = !DILocation(line: 1689, column: 10, scope: !2655)
!3790 = !DILocation(line: 1689, column: 15, scope: !2655, atomGroup: 204, atomRank: 1)
!3791 = !DILocation(line: 1690, column: 10, scope: !2655)
!3792 = !DILocation(line: 1690, column: 17, scope: !2655, atomGroup: 205, atomRank: 1)
!3793 = !DILocation(line: 1691, column: 12, scope: !2655)
!3794 = !DILocation(line: 1691, column: 23, scope: !2655)
!3795 = !DILocation(line: 1692, column: 10, scope: !2655)
!3796 = !DILocation(line: 1692, column: 12, scope: !2655, atomGroup: 207, atomRank: 1)
!3797 = !DILocation(line: 1693, column: 10, scope: !2655)
!3798 = !DILocation(line: 1693, column: 12, scope: !2655, atomGroup: 208, atomRank: 1)
!3799 = !DILocation(line: 1694, column: 10, scope: !2655)
!3800 = !DILocation(line: 1694, column: 19, scope: !2655, atomGroup: 209, atomRank: 1)
!3801 = !DILocation(line: 1695, column: 20, scope: !2655, atomGroup: 210, atomRank: 3)
!3802 = !DILocation(line: 1695, column: 20, scope: !2655, atomGroup: 210, atomRank: 2)
!3803 = !DILocation(line: 1695, column: 10, scope: !2655)
!3804 = !DILocation(line: 1695, column: 18, scope: !2655, atomGroup: 210, atomRank: 1)
!3805 = !DILocation(line: 1696, column: 34, scope: !2655)
!3806 = !DILocation(line: 1696, column: 43, scope: !2655)
!3807 = !DILocation(line: 1696, column: 5, scope: !2655)
!3808 = !DILocation(line: 1697, column: 24, scope: !2655)
!3809 = !DILocation(line: 1697, column: 35, scope: !2655)
!3810 = !DILocation(line: 1697, column: 24, scope: !2655, atomGroup: 211, atomRank: 2)
!3811 = !DILocation(line: 1697, column: 10, scope: !2655)
!3812 = !DILocation(line: 1697, column: 21, scope: !2655, atomGroup: 211, atomRank: 1)
!3813 = !DILocation(line: 1698, column: 24, scope: !2655)
!3814 = !DILocation(line: 1698, column: 35, scope: !2655)
!3815 = !DILocation(line: 1698, column: 24, scope: !2655, atomGroup: 212, atomRank: 2)
!3816 = !DILocation(line: 1698, column: 10, scope: !2655)
!3817 = !DILocation(line: 1698, column: 5, scope: !2655)
!3818 = !DILocation(line: 1698, column: 21, scope: !2655, atomGroup: 212, atomRank: 1)
!3819 = !DILocation(line: 1699, column: 24, scope: !2655)
!3820 = !DILocation(line: 1699, column: 35, scope: !2655)
!3821 = !DILocation(line: 1699, column: 24, scope: !2655, atomGroup: 213, atomRank: 2)
!3822 = !DILocation(line: 1699, column: 10, scope: !2655)
!3823 = !DILocation(line: 1699, column: 5, scope: !2655)
!3824 = !DILocation(line: 1699, column: 21, scope: !2655, atomGroup: 213, atomRank: 1)
!3825 = !DILocation(line: 1700, column: 24, scope: !2655)
!3826 = !DILocation(line: 1700, column: 35, scope: !2655)
!3827 = !DILocation(line: 1700, column: 24, scope: !2655, atomGroup: 214, atomRank: 2)
!3828 = !DILocation(line: 1700, column: 10, scope: !2655)
!3829 = !DILocation(line: 1700, column: 5, scope: !2655)
!3830 = !DILocation(line: 1700, column: 21, scope: !2655, atomGroup: 214, atomRank: 1)
!3831 = !DILocation(line: 1701, column: 24, scope: !2655)
!3832 = !DILocation(line: 1701, column: 35, scope: !2655)
!3833 = !DILocation(line: 1701, column: 24, scope: !2655, atomGroup: 215, atomRank: 2)
!3834 = !DILocation(line: 1701, column: 10, scope: !2655)
!3835 = !DILocation(line: 1701, column: 5, scope: !2655)
!3836 = !DILocation(line: 1701, column: 21, scope: !2655, atomGroup: 215, atomRank: 1)
!3837 = !DILocation(line: 1702, column: 10, scope: !2655)
!3838 = !DILocation(line: 1702, column: 21, scope: !2655, atomGroup: 216, atomRank: 1)
!3839 = !DILocation(line: 1703, column: 22, scope: !2655, atomGroup: 217, atomRank: 3)
!3840 = !DILocation(line: 1703, column: 22, scope: !2655, atomGroup: 217, atomRank: 2)
!3841 = !DILocation(line: 1703, column: 10, scope: !2655)
!3842 = !DILocation(line: 1703, column: 20, scope: !2655, atomGroup: 217, atomRank: 1)
!3843 = !DILocation(line: 1704, column: 36, scope: !2655)
!3844 = !DILocation(line: 1704, column: 47, scope: !2655)
!3845 = !DILocation(line: 1704, column: 5, scope: !2655)
!3846 = !DILocation(line: 1705, column: 26, scope: !2655)
!3847 = !DILocation(line: 1705, column: 37, scope: !2655)
!3848 = !DILocation(line: 1705, column: 26, scope: !2655, atomGroup: 218, atomRank: 2)
!3849 = !DILocation(line: 1705, column: 10, scope: !2655)
!3850 = !DILocation(line: 1705, column: 23, scope: !2655, atomGroup: 218, atomRank: 1)
!3851 = !DILocation(line: 1706, column: 10, scope: !2655)
!3852 = !DILocation(line: 1706, column: 15, scope: !2655, atomGroup: 219, atomRank: 1)
!3853 = !DILocation(line: 1707, column: 10, scope: !2655)
!3854 = !DILocation(line: 1707, column: 17, scope: !2655, atomGroup: 220, atomRank: 1)
!3855 = !DILocation(line: 1708, column: 12, scope: !2655)
!3856 = !DILocation(line: 1708, column: 23, scope: !2655)
!3857 = !DILocation(line: 1709, column: 10, scope: !2655)
!3858 = !DILocation(line: 1709, column: 12, scope: !2655, atomGroup: 222, atomRank: 1)
!3859 = !DILocation(line: 1710, column: 10, scope: !2655)
!3860 = !DILocation(line: 1710, column: 12, scope: !2655, atomGroup: 223, atomRank: 1)
!3861 = !DILocation(line: 1711, column: 10, scope: !2655)
!3862 = !DILocation(line: 1711, column: 19, scope: !2655, atomGroup: 224, atomRank: 1)
!3863 = !DILocation(line: 1712, column: 20, scope: !2655, atomGroup: 225, atomRank: 3)
!3864 = !DILocation(line: 1712, column: 20, scope: !2655, atomGroup: 225, atomRank: 2)
!3865 = !DILocation(line: 1712, column: 10, scope: !2655)
!3866 = !DILocation(line: 1712, column: 18, scope: !2655, atomGroup: 225, atomRank: 1)
!3867 = !DILocation(line: 1713, column: 34, scope: !2655)
!3868 = !DILocation(line: 1713, column: 43, scope: !2655)
!3869 = !DILocation(line: 1713, column: 5, scope: !2655)
!3870 = !DILocation(line: 1714, column: 24, scope: !2655)
!3871 = !DILocation(line: 1714, column: 35, scope: !2655)
!3872 = !DILocation(line: 1714, column: 24, scope: !2655, atomGroup: 226, atomRank: 2)
!3873 = !DILocation(line: 1714, column: 10, scope: !2655)
!3874 = !DILocation(line: 1714, column: 21, scope: !2655, atomGroup: 226, atomRank: 1)
!3875 = !DILocation(line: 1715, column: 10, scope: !2655)
!3876 = !DILocation(line: 1715, column: 15, scope: !2655, atomGroup: 227, atomRank: 1)
!3877 = !DILocation(line: 1716, column: 10, scope: !2655)
!3878 = !DILocation(line: 1716, column: 17, scope: !2655, atomGroup: 228, atomRank: 1)
!3879 = !DILocation(line: 1717, column: 12, scope: !2655)
!3880 = !DILocation(line: 1717, column: 23, scope: !2655)
!3881 = !DILocation(line: 1718, column: 10, scope: !2655)
!3882 = !DILocation(line: 1718, column: 12, scope: !2655, atomGroup: 230, atomRank: 1)
!3883 = !DILocation(line: 1719, column: 10, scope: !2655)
!3884 = !DILocation(line: 1719, column: 19, scope: !2655, atomGroup: 231, atomRank: 1)
!3885 = !DILocation(line: 1720, column: 10, scope: !2655)
!3886 = !DILocation(line: 1720, column: 12, scope: !2655, atomGroup: 232, atomRank: 1)
!3887 = !DILocation(line: 1721, column: 20, scope: !2655, atomGroup: 233, atomRank: 3)
!3888 = !DILocation(line: 1721, column: 20, scope: !2655, atomGroup: 233, atomRank: 2)
!3889 = !DILocation(line: 1721, column: 10, scope: !2655)
!3890 = !DILocation(line: 1721, column: 18, scope: !2655, atomGroup: 233, atomRank: 1)
!3891 = !DILocation(line: 1722, column: 34, scope: !2655)
!3892 = !DILocation(line: 1722, column: 43, scope: !2655)
!3893 = !DILocation(line: 1722, column: 5, scope: !2655)
!3894 = !DILocation(line: 1723, column: 24, scope: !2655)
!3895 = !DILocation(line: 1723, column: 35, scope: !2655)
!3896 = !DILocation(line: 1723, column: 10, scope: !2655)
!3897 = !DILocation(line: 1723, column: 21, scope: !2655, atomGroup: 234, atomRank: 1)
!3898 = !DILocation(line: 1724, column: 24, scope: !2655)
!3899 = !DILocation(line: 1724, column: 35, scope: !2655)
!3900 = !DILocation(line: 1724, column: 24, scope: !2655, atomGroup: 235, atomRank: 2)
!3901 = !DILocation(line: 1724, column: 10, scope: !2655)
!3902 = !DILocation(line: 1724, column: 5, scope: !2655)
!3903 = !DILocation(line: 1724, column: 21, scope: !2655, atomGroup: 235, atomRank: 1)
!3904 = !DILocation(line: 1725, column: 24, scope: !2655)
!3905 = !DILocation(line: 1725, column: 35, scope: !2655)
!3906 = !DILocation(line: 1725, column: 24, scope: !2655, atomGroup: 236, atomRank: 2)
!3907 = !DILocation(line: 1725, column: 10, scope: !2655)
!3908 = !DILocation(line: 1725, column: 5, scope: !2655)
!3909 = !DILocation(line: 1725, column: 21, scope: !2655, atomGroup: 236, atomRank: 1)
!3910 = !DILocation(line: 1726, column: 24, scope: !2655)
!3911 = !DILocation(line: 1726, column: 35, scope: !2655)
!3912 = !DILocation(line: 1726, column: 24, scope: !2655, atomGroup: 237, atomRank: 2)
!3913 = !DILocation(line: 1726, column: 10, scope: !2655)
!3914 = !DILocation(line: 1726, column: 5, scope: !2655)
!3915 = !DILocation(line: 1726, column: 21, scope: !2655, atomGroup: 237, atomRank: 1)
!3916 = !DILocation(line: 1727, column: 24, scope: !2655)
!3917 = !DILocation(line: 1727, column: 35, scope: !2655)
!3918 = !DILocation(line: 1727, column: 24, scope: !2655, atomGroup: 238, atomRank: 2)
!3919 = !DILocation(line: 1727, column: 10, scope: !2655)
!3920 = !DILocation(line: 1727, column: 5, scope: !2655)
!3921 = !DILocation(line: 1727, column: 21, scope: !2655, atomGroup: 238, atomRank: 1)
!3922 = !DILocation(line: 1728, column: 24, scope: !2655)
!3923 = !DILocation(line: 1728, column: 35, scope: !2655)
!3924 = !DILocation(line: 1728, column: 24, scope: !2655, atomGroup: 239, atomRank: 2)
!3925 = !DILocation(line: 1728, column: 10, scope: !2655)
!3926 = !DILocation(line: 1728, column: 5, scope: !2655)
!3927 = !DILocation(line: 1728, column: 21, scope: !2655, atomGroup: 239, atomRank: 1)
!3928 = !DILocation(line: 1729, column: 10, scope: !2655)
!3929 = !DILocation(line: 1729, column: 21, scope: !2655, atomGroup: 240, atomRank: 1)
!3930 = !DILocation(line: 1730, column: 22, scope: !2655, atomGroup: 241, atomRank: 3)
!3931 = !DILocation(line: 1730, column: 22, scope: !2655, atomGroup: 241, atomRank: 2)
!3932 = !DILocation(line: 1730, column: 10, scope: !2655)
!3933 = !DILocation(line: 1730, column: 20, scope: !2655, atomGroup: 241, atomRank: 1)
!3934 = !DILocation(line: 1731, column: 36, scope: !2655)
!3935 = !DILocation(line: 1731, column: 47, scope: !2655)
!3936 = !DILocation(line: 1731, column: 5, scope: !2655)
!3937 = !DILocation(line: 1732, column: 26, scope: !2655)
!3938 = !DILocation(line: 1732, column: 37, scope: !2655)
!3939 = !DILocation(line: 1732, column: 26, scope: !2655, atomGroup: 242, atomRank: 2)
!3940 = !DILocation(line: 1732, column: 10, scope: !2655)
!3941 = !DILocation(line: 1732, column: 23, scope: !2655, atomGroup: 242, atomRank: 1)
!3942 = !DILocation(line: 1733, column: 26, scope: !2655)
!3943 = !DILocation(line: 1733, column: 37, scope: !2655)
!3944 = !DILocation(line: 1733, column: 26, scope: !2655, atomGroup: 243, atomRank: 2)
!3945 = !DILocation(line: 1733, column: 10, scope: !2655)
!3946 = !DILocation(line: 1733, column: 5, scope: !2655)
!3947 = !DILocation(line: 1733, column: 23, scope: !2655, atomGroup: 243, atomRank: 1)
!3948 = !DILocation(line: 1734, column: 26, scope: !2655)
!3949 = !DILocation(line: 1734, column: 37, scope: !2655)
!3950 = !DILocation(line: 1734, column: 26, scope: !2655, atomGroup: 244, atomRank: 2)
!3951 = !DILocation(line: 1734, column: 10, scope: !2655)
!3952 = !DILocation(line: 1734, column: 5, scope: !2655)
!3953 = !DILocation(line: 1734, column: 23, scope: !2655, atomGroup: 244, atomRank: 1)
!3954 = !DILocation(line: 1735, column: 26, scope: !2655)
!3955 = !DILocation(line: 1735, column: 37, scope: !2655)
!3956 = !DILocation(line: 1735, column: 26, scope: !2655, atomGroup: 245, atomRank: 2)
!3957 = !DILocation(line: 1735, column: 10, scope: !2655)
!3958 = !DILocation(line: 1735, column: 5, scope: !2655)
!3959 = !DILocation(line: 1735, column: 23, scope: !2655, atomGroup: 245, atomRank: 1)
!3960 = !DILocation(line: 1736, column: 26, scope: !2655)
!3961 = !DILocation(line: 1736, column: 37, scope: !2655)
!3962 = !DILocation(line: 1736, column: 26, scope: !2655, atomGroup: 246, atomRank: 2)
!3963 = !DILocation(line: 1736, column: 10, scope: !2655)
!3964 = !DILocation(line: 1736, column: 5, scope: !2655)
!3965 = !DILocation(line: 1736, column: 23, scope: !2655, atomGroup: 246, atomRank: 1)
!3966 = !DILocation(line: 1737, column: 26, scope: !2655)
!3967 = !DILocation(line: 1737, column: 37, scope: !2655)
!3968 = !DILocation(line: 1737, column: 26, scope: !2655, atomGroup: 247, atomRank: 2)
!3969 = !DILocation(line: 1737, column: 10, scope: !2655)
!3970 = !DILocation(line: 1737, column: 5, scope: !2655)
!3971 = !DILocation(line: 1737, column: 23, scope: !2655, atomGroup: 247, atomRank: 1)
!3972 = !DILocation(line: 1738, column: 26, scope: !2655)
!3973 = !DILocation(line: 1738, column: 37, scope: !2655)
!3974 = !DILocation(line: 1738, column: 26, scope: !2655, atomGroup: 248, atomRank: 2)
!3975 = !DILocation(line: 1738, column: 10, scope: !2655)
!3976 = !DILocation(line: 1738, column: 5, scope: !2655)
!3977 = !DILocation(line: 1738, column: 23, scope: !2655, atomGroup: 248, atomRank: 1)
!3978 = !DILocation(line: 1739, column: 26, scope: !2655)
!3979 = !DILocation(line: 1739, column: 37, scope: !2655)
!3980 = !DILocation(line: 1739, column: 26, scope: !2655, atomGroup: 249, atomRank: 2)
!3981 = !DILocation(line: 1739, column: 10, scope: !2655)
!3982 = !DILocation(line: 1739, column: 5, scope: !2655)
!3983 = !DILocation(line: 1739, column: 23, scope: !2655, atomGroup: 249, atomRank: 1)
!3984 = !DILocation(line: 1740, column: 10, scope: !2655)
!3985 = !DILocation(line: 1740, column: 17, scope: !2655, atomGroup: 250, atomRank: 1)
!3986 = !DILocation(line: 1741, column: 10, scope: !2655)
!3987 = !DILocation(line: 1741, column: 15, scope: !2655, atomGroup: 251, atomRank: 1)
!3988 = !DILocation(line: 1742, column: 12, scope: !2655)
!3989 = !DILocation(line: 1742, column: 23, scope: !2655)
!3990 = !DILocation(line: 1743, column: 10, scope: !2655)
!3991 = !DILocation(line: 1743, column: 21, scope: !2655, atomGroup: 253, atomRank: 1)
!3992 = !DILocation(line: 1744, column: 10, scope: !2655)
!3993 = !DILocation(line: 1744, column: 12, scope: !2655, atomGroup: 254, atomRank: 1)
!3994 = !DILocation(line: 1745, column: 10, scope: !2655)
!3995 = !DILocation(line: 1745, column: 12, scope: !2655, atomGroup: 255, atomRank: 1)
!3996 = !DILocation(line: 1746, column: 22, scope: !2655, atomGroup: 256, atomRank: 3)
!3997 = !DILocation(line: 1746, column: 22, scope: !2655, atomGroup: 256, atomRank: 2)
!3998 = !DILocation(line: 1746, column: 10, scope: !2655)
!3999 = !DILocation(line: 1746, column: 20, scope: !2655, atomGroup: 256, atomRank: 1)
!4000 = !DILocation(line: 1747, column: 36, scope: !2655)
!4001 = !DILocation(line: 1747, column: 47, scope: !2655)
!4002 = !DILocation(line: 1747, column: 5, scope: !2655)
!4003 = !DILocation(line: 1748, column: 26, scope: !2655)
!4004 = !DILocation(line: 1748, column: 37, scope: !2655)
!4005 = !DILocation(line: 1748, column: 26, scope: !2655, atomGroup: 257, atomRank: 2)
!4006 = !DILocation(line: 1748, column: 10, scope: !2655)
!4007 = !DILocation(line: 1748, column: 23, scope: !2655, atomGroup: 257, atomRank: 1)
!4008 = !DILocation(line: 1749, column: 10, scope: !2655)
!4009 = !DILocation(line: 1749, column: 17, scope: !2655, atomGroup: 258, atomRank: 1)
!4010 = !DILocation(line: 1750, column: 10, scope: !2655)
!4011 = !DILocation(line: 1750, column: 15, scope: !2655, atomGroup: 259, atomRank: 1)
!4012 = !DILocation(line: 1751, column: 12, scope: !2655)
!4013 = !DILocation(line: 1751, column: 23, scope: !2655)
!4014 = !DILocation(line: 1751, column: 23, scope: !2655, atomGroup: 260, atomRank: 2)
!4015 = !DILocation(line: 1751, column: 10, scope: !2655, atomGroup: 260, atomRank: 1)
!4016 = !DILocation(line: 1752, column: 1, scope: !2655, atomGroup: 261, atomRank: 1)
!4017 = !DISubprogram(name: "Heap_Alloc", scope: !4018, file: !4018, line: 23, type: !4019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4018 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bulma-ref")
!4019 = !DISubroutineType(types: !4020)
!4020 = !{!17, !8, !12, !8, !8}
!4021 = !DISubprogram(name: "memset", scope: !26, file: !26, line: 116, type: !4022, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4022 = !DISubroutineType(types: !4023)
!4023 = !{!17, !17, !8, !12}
!4024 = distinct !DISubprogram(name: "Port_MultiHud", scope: !26, file: !26, line: 2062, type: !1874, scopeLine: 2062, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4025 = !DILocation(line: 2064, column: 12, scope: !4024)
!4026 = !DILocation(line: 2064, column: 31, scope: !4024, atomGroup: 2, atomRank: 2)
!4027 = !DILocation(line: 2064, column: 35, scope: !4024, atomGroup: 2, atomRank: 1)
!4028 = !DILocation(line: 2064, column: 38, scope: !4024)
!4029 = !DILocation(line: 2064, column: 35, scope: !4024)
!4030 = !DILocation(line: 2064, column: 35, scope: !4024, atomGroup: 1, atomRank: 2)
!4031 = !DILocation(line: 0, scope: !4024)
!4032 = !DILocation(line: 2064, column: 5, scope: !4024, atomGroup: 1, atomRank: 1)
!4033 = !DISubprogram(name: "BtlChar_GetCount", scope: !26, file: !26, line: 1775, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4034 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !26, file: !26, line: 2063, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4035 = distinct !DISubprogram(name: "Port_HudPartCount", scope: !26, file: !26, line: 2069, type: !1874, scopeLine: 2069, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4036, keyInstructions: true)
!4036 = !{!4037}
!4037 = !DILocalVariable(name: "n", scope: !4038, file: !26, line: 2070, type: !9)
!4038 = distinct !DILexicalBlock(scope: !4035, file: !26, line: 2070, column: 5)
!4039 = !DILocation(line: 2070, column: 45, scope: !4038, atomGroup: 1, atomRank: 2)
!4040 = !DILocation(line: 0, scope: !4038)
!4041 = !DILocation(line: 2070, column: 70, scope: !4042, atomGroup: 2, atomRank: 2)
!4042 = distinct !DILexicalBlock(scope: !4038, file: !26, line: 2070, column: 69)
!4043 = !DILocation(line: 2073, column: 12, scope: !4035)
!4044 = !DILocation(line: 2073, column: 12, scope: !4035, atomGroup: 5, atomRank: 2)
!4045 = !DILocation(line: 2073, column: 12, scope: !4035, atomGroup: 5, atomRank: 1)
!4046 = !DILocation(line: 2073, column: 31, scope: !4035)
!4047 = !DILocation(line: 0, scope: !4035)
!4048 = !DILocation(line: 2074, column: 1, scope: !4035, atomGroup: 6, atomRank: 1)
!4049 = !DISubprogram(name: "Port_FusionViews", scope: !26, file: !26, line: 2070, type: !4050, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4050 = !DISubroutineType(types: !4051)
!4051 = !{!9, !9}
!4052 = !DISubprogram(name: "Port_QuadMode", scope: !26, file: !26, line: 2071, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4053 = !DISubprogram(name: "Port_QuadThree", scope: !26, file: !26, line: 2072, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4054 = distinct !DISubprogram(name: "Port_HudPartFighter", scope: !26, file: !26, line: 2075, type: !862, scopeLine: 2075, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4055, keyInstructions: true)
!4055 = !{!4056}
!4056 = !DILocalVariable(name: "r", arg: 1, scope: !4054, file: !26, line: 2075, type: !8)
!4057 = !DILocation(line: 0, scope: !4054)
!4058 = !DILocation(line: 2076, column: 42, scope: !4059)
!4059 = distinct !DILexicalBlock(scope: !4060, file: !26, line: 2076, column: 42)
!4060 = distinct !DILexicalBlock(scope: !4054, file: !26, line: 2076, column: 5)
!4061 = !DILocation(line: 2076, column: 62, scope: !4059, atomGroup: 1, atomRank: 2)
!4062 = !DILocation(line: 2076, column: 62, scope: !4059, atomGroup: 1, atomRank: 1)
!4063 = !DILocation(line: 2076, column: 72, scope: !4059, atomGroup: 2, atomRank: 2)
!4064 = !DILocation(line: 2076, column: 65, scope: !4059, atomGroup: 2, atomRank: 1)
!4065 = !DILocation(line: 2080, column: 28, scope: !4054)
!4066 = !DILocation(line: 2080, column: 28, scope: !4054, atomGroup: 4, atomRank: 2)
!4067 = !DILocation(line: 2080, column: 43, scope: !4054, atomGroup: 4, atomRank: 1)
!4068 = !DILocation(line: 2080, column: 48, scope: !4054)
!4069 = !DILocation(line: 2080, column: 48, scope: !4054, atomGroup: 5, atomRank: 2)
!4070 = !DILocation(line: 2080, column: 68, scope: !4054, atomGroup: 5, atomRank: 1)
!4071 = !DILocation(line: 2080, column: 70, scope: !4054)
!4072 = !DILocation(line: 2080, column: 89, scope: !4054, atomGroup: 6, atomRank: 2)
!4073 = !DILocation(line: 2080, column: 93, scope: !4054, atomGroup: 6, atomRank: 1)
!4074 = !DILocation(line: 2080, column: 95, scope: !4054)
!4075 = !DILocation(line: 2080, column: 117, scope: !4054, atomGroup: 7, atomRank: 2)
!4076 = !DILocation(line: 2080, column: 27, scope: !4054, atomGroup: 7, atomRank: 1)
!4077 = !DILocation(line: 2080, column: 126, scope: !4054)
!4078 = !DILocation(line: 2080, column: 27, scope: !4054)
!4079 = !DILocation(line: 2080, column: 12, scope: !4054, atomGroup: 3, atomRank: 2)
!4080 = !DILocation(line: 2080, column: 5, scope: !4054, atomGroup: 3, atomRank: 1)
!4081 = !DILocation(line: 2081, column: 1, scope: !4054, atomGroup: 8, atomRank: 1)
!4082 = !DISubprogram(name: "Port_Spectated", scope: !26, file: !26, line: 2079, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4083 = !DISubprogram(name: "Port_TagTourActive", scope: !4084, file: !4084, line: 13, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4084 = !DIFile(filename: "port/include/tag_tournament_port.h", directory: "/tmp/bulma-ref")
!4085 = !DISubprogram(name: "Port_TagTourViews", scope: !4084, file: !4084, line: 28, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4086 = !DISubprogram(name: "Port_CoopPlayerViews", scope: !4087, file: !4087, line: 25, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4087 = !DIFile(filename: "port/include/coop_selection.h", directory: "/tmp/bulma-ref")
!4088 = !DISubprogram(name: "Port_QuarterFighter", scope: !26, file: !26, line: 2078, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4089 = distinct !DISubprogram(name: "HudGauge_DrawExtras", scope: !26, file: !26, line: 2123, type: !149, scopeLine: 2123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4090, keyInstructions: true)
!4090 = !{!4091, !4092, !4093, !4094, !4096, !4099, !4100, !4101}
!4091 = !DILocalVariable(name: "used", scope: !4089, file: !26, line: 2124, type: !319)
!4092 = !DILocalVariable(name: "count", scope: !4089, file: !26, line: 2125, type: !8)
!4093 = !DILocalVariable(name: "i", scope: !4089, file: !26, line: 2126, type: !8)
!4094 = !DILocalVariable(name: "style", scope: !4095, file: !26, line: 2128, type: !9)
!4095 = distinct !DILexicalBlock(scope: !4089, file: !26, line: 2128, column: 5)
!4096 = !DILocalVariable(name: "team", scope: !4097, file: !26, line: 2151, type: !8)
!4097 = distinct !DILexicalBlock(scope: !4098, file: !26, line: 2147, column: 43)
!4098 = distinct !DILexicalBlock(scope: !4089, file: !26, line: 2147, column: 5)
!4099 = !DILocalVariable(name: "place", scope: !4097, file: !26, line: 2163, type: !8)
!4100 = !DILocalVariable(name: "n", scope: !4097, file: !26, line: 2164, type: !8)
!4101 = !DILocalVariable(name: "slot", scope: !4102, file: !26, line: 2168, type: !8)
!4102 = distinct !DILexicalBlock(scope: !4103, file: !26, line: 2167, column: 69)
!4103 = distinct !DILexicalBlock(scope: !4097, file: !26, line: 2167, column: 9)
!4104 = distinct !DIAssignID()
!4105 = !DILocation(line: 0, scope: !4089)
!4106 = !DILocation(line: 2124, column: 5, scope: !4089)
!4107 = !DILocation(line: 2124, column: 9, scope: !4089, atomGroup: 1, atomRank: 1)
!4108 = distinct !DIAssignID()
!4109 = !DILocation(line: 2128, column: 57, scope: !4095, atomGroup: 2, atomRank: 2)
!4110 = !DILocation(line: 0, scope: !4095)
!4111 = !DILocation(line: 2128, column: 97, scope: !4112, atomGroup: 3, atomRank: 1)
!4112 = distinct !DILexicalBlock(scope: !4095, file: !26, line: 2128, column: 92)
!4113 = !DILocation(line: 2128, column: 115, scope: !4114)
!4114 = distinct !DILexicalBlock(scope: !4115, file: !26, line: 2128, column: 106)
!4115 = distinct !DILexicalBlock(scope: !4112, file: !26, line: 2128, column: 101)
!4116 = !DILocation(line: 2129, column: 9, scope: !4117)
!4117 = distinct !DILexicalBlock(scope: !4089, file: !26, line: 2129, column: 9)
!4118 = !DILocation(line: 2129, column: 31, scope: !4117, atomGroup: 6, atomRank: 2)
!4119 = !DILocation(line: 2129, column: 31, scope: !4117, atomGroup: 6, atomRank: 1)
!4120 = !DILocation(line: 2132, column: 13, scope: !4089, atomGroup: 8, atomRank: 2)
!4121 = !DILocation(line: 2064, column: 12, scope: !4024, inlinedAt: !4122)
!4122 = distinct !DILocation(line: 2140, column: 13, scope: !4123)
!4123 = distinct !DILexicalBlock(scope: !4124, file: !26, line: 2140, column: 13)
!4124 = distinct !DILexicalBlock(scope: !4089, file: !26, line: 2133, column: 5)
!4125 = !DILocation(line: 2064, column: 31, scope: !4024, inlinedAt: !4122, atomGroup: 2, atomRank: 2)
!4126 = !DILocation(line: 2064, column: 35, scope: !4024, inlinedAt: !4122, atomGroup: 2, atomRank: 1)
!4127 = !DILocation(line: 2147, column: 27, scope: !4098, atomGroup: 539, atomRank: 1)
!4128 = !DILocation(line: 2147, column: 5, scope: !4089, atomGroup: 540, atomRank: 1)
!4129 = !DILocation(line: 2147, column: 5, scope: !4089)
!4130 = !DILocation(line: 2147, column: 27, scope: !4098, atomGroup: 12, atomRank: 1)
!4131 = !DILocation(line: 2064, column: 38, scope: !4024, inlinedAt: !4122)
!4132 = !DILocation(line: 2064, column: 35, scope: !4024, inlinedAt: !4122)
!4133 = !DILocation(line: 2140, column: 13, scope: !4123, atomGroup: 9, atomRank: 1)
!4134 = !DILocation(line: 2090, column: 16, scope: !4135, inlinedAt: !4177, atomGroup: 1, atomRank: 2)
!4135 = distinct !DISubprogram(name: "HudExtra_DrawParts", scope: !26, file: !26, line: 2083, type: !149, scopeLine: 2083, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4136, keyInstructions: true)
!4136 = !{!4137, !4138, !4139, !4140, !4141, !4142, !4145, !4146, !4147, !4148, !4149, !4150, !4153, !4154, !4158, !4159, !4160, !4161, !4162, !4163, !4165, !4167, !4170, !4171, !4172, !4173, !4174, !4175, !4176}
!4137 = !DILocalVariable(name: "quad", scope: !4135, file: !26, line: 2090, type: !8)
!4138 = !DILocalVariable(name: "n", scope: !4135, file: !26, line: 2090, type: !8)
!4139 = !DILocalVariable(name: "r", scope: !4135, file: !26, line: 2090, type: !8)
!4140 = !DILocalVariable(name: "role", scope: !4135, file: !26, line: 2090, type: !8)
!4141 = !DILocalVariable(name: "three", scope: !4135, file: !26, line: 2090, type: !8)
!4142 = !DILocalVariable(name: "me", scope: !4143, file: !26, line: 2093, type: !8)
!4143 = distinct !DILexicalBlock(scope: !4144, file: !26, line: 2092, column: 29)
!4144 = distinct !DILexicalBlock(scope: !4135, file: !26, line: 2092, column: 5)
!4145 = !DILocalVariable(name: "w", scope: !4143, file: !26, line: 2094, type: !8)
!4146 = !DILocalVariable(name: "t", scope: !4143, file: !26, line: 2095, type: !8)
!4147 = !DILocalVariable(name: "top", scope: !4143, file: !26, line: 2096, type: !10)
!4148 = !DILocalVariable(name: "right", scope: !4143, file: !26, line: 2097, type: !8)
!4149 = !DILocalVariable(name: "wide", scope: !4143, file: !26, line: 2098, type: !8)
!4150 = !DILocalVariable(name: "slot", scope: !4151, file: !26, line: 2101, type: !8)
!4151 = distinct !DILexicalBlock(scope: !4152, file: !26, line: 2100, column: 42)
!4152 = distinct !DILexicalBlock(scope: !4143, file: !26, line: 2100, column: 9)
!4153 = !DILocalVariable(name: "who", scope: !4151, file: !26, line: 2101, type: !8)
!4154 = !DILocalVariable(name: "__r2l23", scope: !4155, file: !26, line: 2110, type: !9)
!4155 = distinct !DILexicalBlock(scope: !4156, file: !26, line: 2110, column: 18)
!4156 = distinct !DILexicalBlock(scope: !4157, file: !26, line: 2109, column: 28)
!4157 = distinct !DILexicalBlock(scope: !4151, file: !26, line: 2109, column: 17)
!4158 = !DILocalVariable(name: "__r2l24", scope: !4155, file: !26, line: 2110, type: !11)
!4159 = !DILocalVariable(name: "__r2l25", scope: !4155, file: !26, line: 2110, type: !10)
!4160 = !DILocalVariable(name: "__r2l26", scope: !4155, file: !26, line: 2110, type: !11)
!4161 = !DILocalVariable(name: "__r2l27", scope: !4155, file: !26, line: 2110, type: !9)
!4162 = !DILocalVariable(name: "__r2l28", scope: !4155, file: !26, line: 2110, type: !8)
!4163 = !DILocalVariable(name: "__r2l29", scope: !4155, file: !26, line: 2110, type: !4164)
!4164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!4165 = !DILocalVariable(name: "__r2l30", scope: !4155, file: !26, line: 2110, type: !4166)
!4166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!4167 = !DILocalVariable(name: "__r2l31", scope: !4168, file: !26, line: 2112, type: !9)
!4168 = distinct !DILexicalBlock(scope: !4169, file: !26, line: 2112, column: 18)
!4169 = distinct !DILexicalBlock(scope: !4157, file: !26, line: 2111, column: 20)
!4170 = !DILocalVariable(name: "__r2l32", scope: !4168, file: !26, line: 2112, type: !11)
!4171 = !DILocalVariable(name: "__r2l33", scope: !4168, file: !26, line: 2112, type: !10)
!4172 = !DILocalVariable(name: "__r2l34", scope: !4168, file: !26, line: 2112, type: !11)
!4173 = !DILocalVariable(name: "__r2l35", scope: !4168, file: !26, line: 2112, type: !9)
!4174 = !DILocalVariable(name: "__r2l36", scope: !4168, file: !26, line: 2112, type: !8)
!4175 = !DILocalVariable(name: "__r2l37", scope: !4168, file: !26, line: 2112, type: !4164)
!4176 = !DILocalVariable(name: "__r2l38", scope: !4168, file: !26, line: 2112, type: !4166)
!4177 = distinct !DILocation(line: 2141, column: 13, scope: !4178)
!4178 = distinct !DILexicalBlock(scope: !4123, file: !26, line: 2140, column: 30)
!4179 = !DILocation(line: 0, scope: !4135, inlinedAt: !4177)
!4180 = !DILocation(line: 2070, column: 45, scope: !4038, inlinedAt: !4181, atomGroup: 1, atomRank: 2)
!4181 = distinct !DILocation(line: 2090, column: 37, scope: !4135, inlinedAt: !4177)
!4182 = !DILocation(line: 0, scope: !4038, inlinedAt: !4181)
!4183 = !DILocation(line: 2070, column: 70, scope: !4042, inlinedAt: !4181, atomGroup: 2, atomRank: 2)
!4184 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4181)
!4185 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4181, atomGroup: 5, atomRank: 2)
!4186 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4181, atomGroup: 5, atomRank: 1)
!4187 = !DILocation(line: 2073, column: 31, scope: !4035, inlinedAt: !4181)
!4188 = !DILocation(line: 0, scope: !4035, inlinedAt: !4181)
!4189 = !DILocation(line: 2090, column: 75, scope: !4135, inlinedAt: !4177, atomGroup: 3, atomRank: 2)
!4190 = !DILocation(line: 2092, column: 19, scope: !4144, inlinedAt: !4177, atomGroup: 5, atomRank: 1)
!4191 = !DILocation(line: 2092, column: 5, scope: !4135, inlinedAt: !4177, atomGroup: 521, atomRank: 1)
!4192 = !DILocation(line: 2093, column: 18, scope: !4143, inlinedAt: !4177, atomGroup: 8, atomRank: 1)
!4193 = !DILocation(line: 2093, column: 25, scope: !4143, inlinedAt: !4177)
!4194 = !DILocation(line: 2093, column: 18, scope: !4143, inlinedAt: !4177)
!4195 = !DILocation(line: 2093, column: 18, scope: !4143, inlinedAt: !4177, atomGroup: 7, atomRank: 2)
!4196 = !DILocation(line: 0, scope: !4143, inlinedAt: !4177)
!4197 = !DILocation(line: 2094, column: 17, scope: !4143, inlinedAt: !4177, atomGroup: 9, atomRank: 2)
!4198 = !DILocation(line: 2095, column: 19, scope: !4143, inlinedAt: !4177, atomGroup: 11, atomRank: 2)
!4199 = !DILocation(line: 2095, column: 17, scope: !4143, inlinedAt: !4177, atomGroup: 11, atomRank: 1)
!4200 = !DILocation(line: 2095, column: 27, scope: !4143, inlinedAt: !4177)
!4201 = !DILocation(line: 2095, column: 17, scope: !4143, inlinedAt: !4177)
!4202 = !DILocation(line: 2095, column: 48, scope: !4143, inlinedAt: !4177)
!4203 = !DILocation(line: 2095, column: 17, scope: !4143, inlinedAt: !4177, atomGroup: 10, atomRank: 2)
!4204 = !DILocation(line: 2096, column: 24, scope: !4143, inlinedAt: !4177, atomGroup: 13, atomRank: 1)
!4205 = !DILocation(line: 2096, column: 19, scope: !4143, inlinedAt: !4177, atomGroup: 12, atomRank: 2)
!4206 = !DILocation(line: 2097, column: 23, scope: !4143, inlinedAt: !4177, atomGroup: 14, atomRank: 2)
!4207 = !DILocation(line: 2098, column: 26, scope: !4143, inlinedAt: !4177, atomGroup: 16, atomRank: 1)
!4208 = !DILocation(line: 0, scope: !4151, inlinedAt: !4177)
!4209 = !DILocation(line: 2102, column: 34, scope: !4210, inlinedAt: !4177)
!4210 = distinct !DILexicalBlock(scope: !4151, file: !26, line: 2102, column: 17)
!4211 = !DILocation(line: 2102, column: 26, scope: !4210, inlinedAt: !4177, atomGroup: 23, atomRank: 2)
!4212 = !DILocation(line: 2102, column: 53, scope: !4210, inlinedAt: !4177, atomGroup: 23, atomRank: 1)
!4213 = !DILocation(line: 2105, column: 17, scope: !4214, inlinedAt: !4177)
!4214 = distinct !DILexicalBlock(scope: !4151, file: !26, line: 2105, column: 17)
!4215 = !DILocation(line: 2105, column: 42, scope: !4214, inlinedAt: !4177)
!4216 = !DILocation(line: 2105, column: 35, scope: !4214, inlinedAt: !4177, atomGroup: 27, atomRank: 2)
!4217 = !DILocation(line: 2105, column: 35, scope: !4214, inlinedAt: !4177, atomGroup: 27, atomRank: 1)
!4218 = !DILocation(line: 2106, column: 35, scope: !4219, inlinedAt: !4177, atomGroup: 28, atomRank: 1)
!4219 = distinct !DILexicalBlock(scope: !4214, file: !26, line: 2105, column: 47)
!4220 = !DILocation(line: 2107, column: 17, scope: !4219, inlinedAt: !4177)
!4221 = !DILocation(line: 2107, column: 36, scope: !4219, inlinedAt: !4177, atomGroup: 29, atomRank: 1)
!4222 = !DILocation(line: 2108, column: 13, scope: !4219, inlinedAt: !4177)
!4223 = !DILocation(line: 0, scope: !4155, inlinedAt: !4177)
!4224 = !DILocation(line: 2110, column: 219, scope: !4155, inlinedAt: !4177)
!4225 = !DILocation(line: 2110, column: 290, scope: !4155, inlinedAt: !4177, atomGroup: 37, atomRank: 2)
!4226 = !DILocation(line: 2110, column: 335, scope: !4155, inlinedAt: !4177, atomGroup: 38, atomRank: 2)
!4227 = !DILocation(line: 2110, column: 352, scope: !4155, inlinedAt: !4177)
!4228 = !DILocation(line: 2111, column: 13, scope: !4156, inlinedAt: !4177)
!4229 = !DILocation(line: 2101, column: 30, scope: !4151, inlinedAt: !4177, atomGroup: 522, atomRank: 2)
!4230 = !DILocation(line: 2102, column: 26, scope: !4210, inlinedAt: !4177, atomGroup: 524, atomRank: 2)
!4231 = !DILocation(line: 2102, column: 53, scope: !4210, inlinedAt: !4177, atomGroup: 524, atomRank: 1)
!4232 = !DILocation(line: 2105, column: 35, scope: !4214, inlinedAt: !4177, atomGroup: 526, atomRank: 2)
!4233 = !DILocation(line: 2105, column: 35, scope: !4214, inlinedAt: !4177, atomGroup: 526, atomRank: 1)
!4234 = !DILocation(line: 2106, column: 35, scope: !4219, inlinedAt: !4177, atomGroup: 527, atomRank: 1)
!4235 = !DILocation(line: 2107, column: 36, scope: !4219, inlinedAt: !4177, atomGroup: 528, atomRank: 1)
!4236 = !DILocation(line: 0, scope: !4168, inlinedAt: !4177)
!4237 = !DILocation(line: 2112, column: 235, scope: !4168, inlinedAt: !4177)
!4238 = !DILocation(line: 2112, column: 233, scope: !4168, inlinedAt: !4177, atomGroup: 530, atomRank: 2)
!4239 = !DILocation(line: 2112, column: 306, scope: !4168, inlinedAt: !4177, atomGroup: 531, atomRank: 2)
!4240 = !DILocation(line: 2112, column: 351, scope: !4168, inlinedAt: !4177, atomGroup: 532, atomRank: 2)
!4241 = !DILocation(line: 2112, column: 368, scope: !4168, inlinedAt: !4177)
!4242 = !DILocation(line: 2092, column: 25, scope: !4144, inlinedAt: !4177, atomGroup: 51, atomRank: 2)
!4243 = !DILocation(line: 2092, column: 5, scope: !4135, inlinedAt: !4177, atomGroup: 6, atomRank: 1)
!4244 = distinct !{!4244, !4245, !4246}
!4245 = !DILocation(line: 2092, column: 5, scope: !4135, inlinedAt: !4177)
!4246 = !DILocation(line: 2115, column: 5, scope: !4135, inlinedAt: !4177)
!4247 = !DILocation(line: 2142, column: 13, scope: !4178)
!4248 = !DILocation(line: 2143, column: 34, scope: !4178)
!4249 = !DILocation(line: 2143, column: 27, scope: !4178)
!4250 = !DILocation(line: 2143, column: 13, scope: !4178)
!4251 = !DILocation(line: 2144, column: 13, scope: !4178, atomGroup: 10, atomRank: 1)
!4252 = !DILocation(line: 2151, column: 20, scope: !4097, atomGroup: 14, atomRank: 2)
!4253 = !DILocation(line: 0, scope: !4097)
!4254 = !DILocation(line: 2152, column: 60, scope: !4255)
!4255 = distinct !DILexicalBlock(scope: !4097, file: !26, line: 2152, column: 60)
!4256 = !DILocation(line: 2152, column: 60, scope: !4255, atomGroup: 15, atomRank: 2)
!4257 = !DILocation(line: 2152, column: 60, scope: !4255, atomGroup: 15, atomRank: 1)
!4258 = !DILocation(line: 2153, column: 32, scope: !4259)
!4259 = distinct !DILexicalBlock(scope: !4097, file: !26, line: 2153, column: 13)
!4260 = !DILocation(line: 2153, column: 44, scope: !4259, atomGroup: 18, atomRank: 2)
!4261 = !DILocation(line: 2153, column: 32, scope: !4259, atomGroup: 18, atomRank: 1)
!4262 = !DILocation(line: 2153, column: 65, scope: !4259)
!4263 = !DILocation(line: 2153, column: 28, scope: !4259, atomGroup: 19, atomRank: 2)
!4264 = !DILocation(line: 2153, column: 85, scope: !4259, atomGroup: 19, atomRank: 1)
!4265 = !DILocation(line: 2153, column: 94, scope: !4259)
!4266 = !DILocation(line: 2153, column: 106, scope: !4259, atomGroup: 20, atomRank: 2)
!4267 = !DILocation(line: 2153, column: 94, scope: !4259, atomGroup: 20, atomRank: 1)
!4268 = !DILocation(line: 2153, column: 127, scope: !4259)
!4269 = !DILocation(line: 2153, column: 90, scope: !4259, atomGroup: 21, atomRank: 2)
!4270 = !DILocation(line: 2153, column: 85, scope: !4259, atomGroup: 21, atomRank: 1)
!4271 = !DILocation(line: 2156, column: 15, scope: !4272, atomGroup: 23, atomRank: 2)
!4272 = distinct !DILexicalBlock(scope: !4097, file: !26, line: 2156, column: 13)
!4273 = !DILocation(line: 2156, column: 15, scope: !4272, atomGroup: 23, atomRank: 1)
!4274 = !DILocation(line: 2158, column: 17, scope: !4275)
!4275 = distinct !DILexicalBlock(scope: !4276, file: !26, line: 2158, column: 17)
!4276 = distinct !DILexicalBlock(scope: !4272, file: !26, line: 2156, column: 21)
!4277 = !DILocation(line: 2158, column: 17, scope: !4275, atomGroup: 24, atomRank: 2)
!4278 = !DILocation(line: 2158, column: 17, scope: !4275, atomGroup: 24, atomRank: 1)
!4279 = !DILocation(line: 2162, column: 12, scope: !4280)
!4280 = distinct !DILexicalBlock(scope: !4097, file: !26, line: 2162, column: 12)
!4281 = !DILocation(line: 2162, column: 12, scope: !4280, atomGroup: 26, atomRank: 2)
!4282 = !DILocation(line: 2162, column: 12, scope: !4280, atomGroup: 26, atomRank: 1)
!4283 = !DILocation(line: 2162, column: 50, scope: !4280)
!4284 = !DILocation(line: 2162, column: 40, scope: !4280)
!4285 = !DILocation(line: 2162, column: 38, scope: !4280)
!4286 = !DILocation(line: 2162, column: 34, scope: !4280, atomGroup: 27, atomRank: 2)
!4287 = !DILocation(line: 2162, column: 29, scope: !4280)
!4288 = !DILocation(line: 2163, scope: !4097)
!4289 = !DILocation(line: 2163, column: 21, scope: !4097, atomGroup: 29, atomRank: 1)
!4290 = !DILocation(line: 2163, column: 75, scope: !4097)
!4291 = !DILocation(line: 2163, column: 58, scope: !4097)
!4292 = !DILocation(line: 2163, column: 105, scope: !4097)
!4293 = !DILocation(line: 2163, column: 95, scope: !4097)
!4294 = !DILocation(line: 2163, column: 139, scope: !4097)
!4295 = !DILocation(line: 2163, column: 127, scope: !4097)
!4296 = !DILocation(line: 2163, column: 124, scope: !4097, atomGroup: 31, atomRank: 2)
!4297 = !DILocation(line: 2163, column: 95, scope: !4097, atomGroup: 31, atomRank: 1)
!4298 = !DILocation(line: 2163, column: 21, scope: !4097, atomGroup: 28, atomRank: 2)
!4299 = !DILocation(line: 2167, column: 18, scope: !4097, atomGroup: 32, atomRank: 2)
!4300 = !DILocation(line: 2167, column: 47, scope: !4103)
!4301 = !DILocation(line: 2167, column: 40, scope: !4103, atomGroup: 538, atomRank: 2)
!4302 = !DILocation(line: 2167, column: 44, scope: !4103, atomGroup: 538, atomRank: 1)
!4303 = !DILocation(line: 2167, column: 59, scope: !4103)
!4304 = !DILocation(line: 2167, column: 9, scope: !4097, atomGroup: 34, atomRank: 1)
!4305 = !DILocation(line: 2168, column: 35, scope: !4102, atomGroup: 36, atomRank: 2)
!4306 = !DILocation(line: 0, scope: !4102)
!4307 = !DILocation(line: 2170, column: 54, scope: !4308)
!4308 = distinct !DILexicalBlock(scope: !4102, file: !26, line: 2170, column: 13)
!4309 = !DILocalVariable(name: "i", arg: 1, scope: !4310, file: !26, line: 2118, type: !8)
!4310 = distinct !DISubprogram(name: "HudExtra_DrawMini", scope: !26, file: !26, line: 2118, type: !1855, scopeLine: 2118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4311, keyInstructions: true)
!4311 = !{!4309, !4312, !4313}
!4312 = !DILocalVariable(name: "place", arg: 2, scope: !4310, file: !26, line: 2118, type: !8)
!4313 = !DILocalVariable(name: "slot", arg: 3, scope: !4310, file: !26, line: 2118, type: !8)
!4314 = !DILocation(line: 0, scope: !4310, inlinedAt: !4315)
!4315 = distinct !DILocation(line: 2170, column: 85, scope: !4102)
!4316 = !DILocation(line: 2119, column: 65, scope: !4310, inlinedAt: !4315)
!4317 = !DILocation(line: 2119, column: 58, scope: !4310, inlinedAt: !4315)
!4318 = !DILocation(line: 2119, column: 49, scope: !4310, inlinedAt: !4315)
!4319 = !DILocalVariable(name: "i", arg: 1, scope: !4320, file: !26, line: 2046, type: !8)
!4320 = distinct !DISubprogram(name: "HudExtra_DrawGauge", scope: !26, file: !26, line: 2046, type: !4321, scopeLine: 2046, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4323, keyInstructions: true)
!4321 = !DISubroutineType(types: !4322)
!4322 = !{null, !8, !8, !10, !10, !10}
!4323 = !{!4319, !4324, !4325, !4326, !4327}
!4324 = !DILocalVariable(name: "place", arg: 2, scope: !4320, file: !26, line: 2046, type: !8)
!4325 = !DILocalVariable(name: "scale", arg: 3, scope: !4320, file: !26, line: 2046, type: !10)
!4326 = !DILocalVariable(name: "top", arg: 4, scope: !4320, file: !26, line: 2046, type: !10)
!4327 = !DILocalVariable(name: "dx", arg: 5, scope: !4320, file: !26, line: 2046, type: !10)
!4328 = !DILocation(line: 0, scope: !4320, inlinedAt: !4329)
!4329 = distinct !DILocation(line: 2119, column: 5, scope: !4310, inlinedAt: !4315)
!4330 = !DILocation(line: 2047, column: 5, scope: !4320, inlinedAt: !4329)
!4331 = !DILocation(line: 2167, column: 65, scope: !4103, atomGroup: 37, atomRank: 2)
!4332 = !DILocation(line: 2167, column: 40, scope: !4103, atomGroup: 33, atomRank: 2)
!4333 = !DILocation(line: 2167, column: 44, scope: !4103, atomGroup: 33, atomRank: 1)
!4334 = distinct !{!4334, !4335, !4336}
!4335 = !DILocation(line: 2167, column: 9, scope: !4097)
!4336 = !DILocation(line: 2171, column: 9, scope: !4097)
!4337 = !DILocation(line: 0, scope: !4103)
!4338 = !DILocation(line: 2147, column: 39, scope: !4098, atomGroup: 39, atomRank: 2)
!4339 = !DILocation(line: 2147, column: 5, scope: !4089, atomGroup: 13, atomRank: 1)
!4340 = distinct !{!4340, !4129, !4341}
!4341 = !DILocation(line: 2172, column: 5, scope: !4089)
!4342 = !DILocation(line: 2173, column: 15, scope: !4343, atomGroup: 41, atomRank: 2)
!4343 = distinct !DILexicalBlock(scope: !4089, file: !26, line: 2173, column: 9)
!4344 = !DILocation(line: 2173, column: 15, scope: !4343, atomGroup: 41, atomRank: 1)
!4345 = !DILocation(line: 2174, column: 9, scope: !4346)
!4346 = distinct !DILexicalBlock(scope: !4343, file: !26, line: 2173, column: 20)
!4347 = !DILocation(line: 2175, column: 30, scope: !4346)
!4348 = !DILocation(line: 2175, column: 23, scope: !4346)
!4349 = !DILocation(line: 2175, column: 9, scope: !4346)
!4350 = !DILocation(line: 2176, column: 5, scope: !4346)
!4351 = !DILocation(line: 2177, column: 1, scope: !4089)
!4352 = !DILocation(line: 2177, column: 1, scope: !4089, atomGroup: 42, atomRank: 1)
!4353 = !DISubprogram(name: "Port_Setting", scope: !26, file: !26, line: 2128, type: !4354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4354 = !DISubroutineType(types: !4355)
!4355 = !{!9, !4356, !9}
!4356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4357, size: 64)
!4357 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !28)
!4358 = distinct !DISubprogram(name: "HudExtra_DrawTargetMark", scope: !26, file: !26, line: 2211, type: !149, scopeLine: 2211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4359, keyInstructions: true)
!4359 = !{!4360, !4368, !4369, !4370, !4371, !4372, !4373, !4374, !4375, !4376, !4377, !4378, !4379, !4386, !4388, !4389}
!4360 = !DILocalVariable(name: "head", scope: !4358, file: !26, line: 2215, type: !4361)
!4361 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudXPoint", file: !26, line: 2183, baseType: !4362)
!4362 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !26, line: 2183, size: 128, align: 128, elements: !4363)
!4363 = !{!4364, !4365, !4366, !4367}
!4364 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !4362, file: !26, line: 2183, baseType: !10, size: 32)
!4365 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !4362, file: !26, line: 2183, baseType: !10, size: 32, offset: 32)
!4366 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !4362, file: !26, line: 2183, baseType: !10, size: 32, offset: 64)
!4367 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !4362, file: !26, line: 2183, baseType: !10, size: 32, offset: 96)
!4368 = !DILocalVariable(name: "feet", scope: !4358, file: !26, line: 2215, type: !4361)
!4369 = !DILocalVariable(name: "p", scope: !4358, file: !26, line: 2216, type: !8)
!4370 = !DILocalVariable(name: "locked", scope: !4358, file: !26, line: 2216, type: !8)
!4371 = !DILocalVariable(name: "ax", scope: !4358, file: !26, line: 2216, type: !8)
!4372 = !DILocalVariable(name: "ay", scope: !4358, file: !26, line: 2216, type: !8)
!4373 = !DILocalVariable(name: "fx", scope: !4358, file: !26, line: 2216, type: !8)
!4374 = !DILocalVariable(name: "fy", scope: !4358, file: !26, line: 2216, type: !8)
!4375 = !DILocalVariable(name: "h", scope: !4358, file: !26, line: 2216, type: !8)
!4376 = !DILocalVariable(name: "s", scope: !4358, file: !26, line: 2216, type: !8)
!4377 = !DILocalVariable(name: "tip", scope: !4358, file: !26, line: 2216, type: !8)
!4378 = !DILocalVariable(name: "quad", scope: !4358, file: !26, line: 2217, type: !8)
!4379 = !DILocalVariable(name: "__r2l39", scope: !4380, file: !26, line: 2221, type: !4164)
!4380 = distinct !DILexicalBlock(scope: !4381, file: !26, line: 2221, column: 19)
!4381 = distinct !DILexicalBlock(scope: !4382, file: !26, line: 2221, column: 17)
!4382 = distinct !DILexicalBlock(scope: !4383, file: !26, line: 2220, column: 19)
!4383 = distinct !DILexicalBlock(scope: !4384, file: !26, line: 2220, column: 13)
!4384 = distinct !DILexicalBlock(scope: !4385, file: !26, line: 2219, column: 60)
!4385 = distinct !DILexicalBlock(scope: !4358, file: !26, line: 2219, column: 5)
!4386 = !DILocalVariable(name: "__r2l40", scope: !4380, file: !26, line: 2221, type: !4387)
!4387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4361, size: 64)
!4388 = !DILocalVariable(name: "__r2l41", scope: !4380, file: !26, line: 2221, type: !4387)
!4389 = !DILocalVariable(name: "__r2l42", scope: !4380, file: !26, line: 2221, type: !8)
!4390 = distinct !DIAssignID()
!4391 = !DILocation(line: 0, scope: !4358)
!4392 = distinct !DIAssignID()
!4393 = distinct !DIAssignID()
!4394 = distinct !DIAssignID()
!4395 = distinct !DIAssignID()
!4396 = distinct !DIAssignID()
!4397 = distinct !DIAssignID()
!4398 = !DILocation(line: 2215, column: 5, scope: !4358)
!4399 = !DILocation(line: 2216, column: 5, scope: !4358)
!4400 = !DILocation(line: 2217, column: 16, scope: !4358, atomGroup: 1, atomRank: 2)
!4401 = !DILocation(line: 2219, column: 10, scope: !4358)
!4402 = !DILocation(line: 2219, scope: !4358, atomGroup: 2, atomRank: 1)
!4403 = !DILocation(line: 2219, column: 22, scope: !4385, atomGroup: 3, atomRank: 1)
!4404 = !DILocation(line: 2070, column: 45, scope: !4038, inlinedAt: !4405, atomGroup: 1, atomRank: 2)
!4405 = distinct !DILocation(line: 2219, column: 29, scope: !4385)
!4406 = !DILocation(line: 0, scope: !4038, inlinedAt: !4405)
!4407 = !DILocation(line: 2070, column: 70, scope: !4042, inlinedAt: !4405, atomGroup: 2, atomRank: 2)
!4408 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4405)
!4409 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4405, atomGroup: 5, atomRank: 2)
!4410 = !DILocation(line: 2073, column: 12, scope: !4035, inlinedAt: !4405, atomGroup: 5, atomRank: 1)
!4411 = !DILocation(line: 2073, column: 31, scope: !4035, inlinedAt: !4405)
!4412 = !DILocation(line: 2219, column: 22, scope: !4385)
!4413 = !DILocation(line: 2219, column: 19, scope: !4385, atomGroup: 4, atomRank: 1)
!4414 = !DILocation(line: 2219, column: 5, scope: !4358, atomGroup: 5, atomRank: 1)
!4415 = !DILocation(line: 2219, column: 19, scope: !4385, atomGroup: 514, atomRank: 1)
!4416 = !DILocation(line: 2219, column: 5, scope: !4358, atomGroup: 515, atomRank: 1)
!4417 = !DILocation(line: 0, scope: !4380)
!4418 = !DILocation(line: 2221, column: 139, scope: !4380, atomGroup: 10, atomRank: 2)
!4419 = !DILocation(line: 2221, column: 164, scope: !4380)
!4420 = !DILocation(line: 2221, column: 18, scope: !4381, atomGroup: 11, atomRank: 2)
!4421 = !DILocation(line: 2221, column: 220, scope: !4381, atomGroup: 11, atomRank: 1)
!4422 = !DILocation(line: 2221, column: 224, scope: !4381)
!4423 = !DILocation(line: 2221, column: 224, scope: !4381, atomGroup: 12, atomRank: 2)
!4424 = !DILocation(line: 2221, column: 264, scope: !4381, atomGroup: 12, atomRank: 1)
!4425 = !DILocation(line: 2222, column: 18, scope: !4381)
!4426 = !DILocation(line: 2222, column: 18, scope: !4381, atomGroup: 13, atomRank: 2)
!4427 = !DILocation(line: 2221, column: 264, scope: !4381, atomGroup: 13, atomRank: 1)
!4428 = !DILocation(line: 2225, column: 21, scope: !4429)
!4429 = distinct !DILexicalBlock(scope: !4383, file: !26, line: 2225, column: 20)
!4430 = !DILocation(line: 2225, column: 21, scope: !4429, atomGroup: 15, atomRank: 2)
!4431 = !DILocation(line: 2225, column: 63, scope: !4429, atomGroup: 15, atomRank: 1)
!4432 = !DILocation(line: 2225, column: 67, scope: !4429)
!4433 = !DILocation(line: 2225, column: 67, scope: !4429, atomGroup: 16, atomRank: 2)
!4434 = !DILocation(line: 2225, column: 102, scope: !4429, atomGroup: 16, atomRank: 1)
!4435 = !DILocation(line: 2226, column: 21, scope: !4429)
!4436 = !DILocation(line: 2226, column: 21, scope: !4429, atomGroup: 17, atomRank: 2)
!4437 = !DILocation(line: 2225, column: 102, scope: !4429, atomGroup: 17, atomRank: 1)
!4438 = !DILocation(line: 2229, column: 13, scope: !4384)
!4439 = !DILocation(line: 2229, column: 18, scope: !4384)
!4440 = !DILocation(line: 2229, column: 13, scope: !4384, atomGroup: 20, atomRank: 1)
!4441 = !DILocation(line: 2230, column: 15, scope: !4384, atomGroup: 21, atomRank: 2)
!4442 = !DILocation(line: 2231, column: 15, scope: !4384, atomGroup: 23, atomRank: 2)
!4443 = !DILocation(line: 2231, column: 13, scope: !4384, atomGroup: 23, atomRank: 1)
!4444 = !DILocation(line: 2232, column: 22, scope: !4384)
!4445 = !DILocation(line: 2232, column: 26, scope: !4384, atomGroup: 25, atomRank: 2)
!4446 = !DILocation(line: 2233, column: 9, scope: !4384)
!4447 = !DILocation(line: 2234, column: 27, scope: !4384)
!4448 = !DILocation(line: 2234, column: 30, scope: !4384)
!4449 = !DILocation(line: 2234, column: 34, scope: !4384)
!4450 = !DILocation(line: 2234, column: 61, scope: !4384)
!4451 = !DILocation(line: 2234, column: 65, scope: !4384)
!4452 = !DILocalVariable(name: "x0", arg: 1, scope: !4453, file: !26, line: 2189, type: !8)
!4453 = distinct !DISubprogram(name: "HudExtra_Triangle", scope: !26, file: !26, line: 2189, type: !4454, scopeLine: 2189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4456, keyInstructions: true)
!4454 = !DISubroutineType(types: !4455)
!4455 = !{null, !8, !8, !8, !8, !8, !8, !12}
!4456 = !{!4452, !4457, !4458, !4459, !4460, !4461, !4462, !4463, !4465}
!4457 = !DILocalVariable(name: "y0", arg: 2, scope: !4453, file: !26, line: 2189, type: !8)
!4458 = !DILocalVariable(name: "x1", arg: 3, scope: !4453, file: !26, line: 2189, type: !8)
!4459 = !DILocalVariable(name: "y1", arg: 4, scope: !4453, file: !26, line: 2189, type: !8)
!4460 = !DILocalVariable(name: "x2", arg: 5, scope: !4453, file: !26, line: 2189, type: !8)
!4461 = !DILocalVariable(name: "y2", arg: 6, scope: !4453, file: !26, line: 2189, type: !8)
!4462 = !DILocalVariable(name: "rgba", arg: 7, scope: !4453, file: !26, line: 2189, type: !12)
!4463 = !DILocalVariable(name: "p", scope: !4453, file: !26, line: 2190, type: !4464)
!4464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!4465 = !DILocalVariable(name: "tag", scope: !4453, file: !26, line: 2191, type: !4464)
!4466 = !DILocation(line: 0, scope: !4453, inlinedAt: !4467)
!4467 = distinct !DILocation(line: 2234, column: 9, scope: !4384)
!4468 = !DILocation(line: 2190, column: 30, scope: !4453, inlinedAt: !4467, atomGroup: 1, atomRank: 3)
!4469 = !DILocation(line: 2190, column: 30, scope: !4453, inlinedAt: !4467, atomGroup: 1, atomRank: 2)
!4470 = !DILocation(line: 2193, column: 7, scope: !4453, inlinedAt: !4467, atomGroup: 3, atomRank: 2)
!4471 = !DILocation(line: 2194, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 4, atomRank: 1)
!4472 = !DILocation(line: 2195, column: 5, scope: !4453, inlinedAt: !4467)
!4473 = !DILocation(line: 2195, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 5, atomRank: 1)
!4474 = !DILocation(line: 2196, column: 7, scope: !4453, inlinedAt: !4467, atomGroup: 6, atomRank: 2)
!4475 = !DILocation(line: 2197, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 7, atomRank: 1)
!4476 = !DILocation(line: 2198, column: 12, scope: !4453, inlinedAt: !4467)
!4477 = !DILocation(line: 2198, column: 41, scope: !4453, inlinedAt: !4467)
!4478 = !DILocation(line: 2198, column: 25, scope: !4453, inlinedAt: !4467, atomGroup: 8, atomRank: 2)
!4479 = !DILocation(line: 2198, column: 5, scope: !4453, inlinedAt: !4467)
!4480 = !DILocation(line: 2198, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 8, atomRank: 1)
!4481 = !DILocation(line: 2199, column: 7, scope: !4453, inlinedAt: !4467, atomGroup: 9, atomRank: 2)
!4482 = !DILocation(line: 2200, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 10, atomRank: 1)
!4483 = !DILocation(line: 2201, column: 12, scope: !4453, inlinedAt: !4467)
!4484 = !DILocation(line: 2201, column: 25, scope: !4453, inlinedAt: !4467, atomGroup: 11, atomRank: 2)
!4485 = !DILocation(line: 2201, column: 5, scope: !4453, inlinedAt: !4467)
!4486 = !DILocation(line: 2201, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 11, atomRank: 1)
!4487 = !DILocation(line: 2202, column: 7, scope: !4453, inlinedAt: !4467, atomGroup: 12, atomRank: 2)
!4488 = !DILocation(line: 2203, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 13, atomRank: 1)
!4489 = !DILocation(line: 2204, column: 12, scope: !4453, inlinedAt: !4467)
!4490 = !DILocation(line: 2204, column: 41, scope: !4453, inlinedAt: !4467)
!4491 = !DILocation(line: 2204, column: 25, scope: !4453, inlinedAt: !4467, atomGroup: 14, atomRank: 2)
!4492 = !DILocation(line: 2204, column: 5, scope: !4453, inlinedAt: !4467)
!4493 = !DILocation(line: 2204, column: 10, scope: !4453, inlinedAt: !4467, atomGroup: 14, atomRank: 1)
!4494 = !DILocation(line: 2205, column: 7, scope: !4453, inlinedAt: !4467, atomGroup: 15, atomRank: 2)
!4495 = !DILocation(line: 2206, column: 12, scope: !4453, inlinedAt: !4467, atomGroup: 16, atomRank: 1)
!4496 = !DILocation(line: 2207, column: 5, scope: !4453, inlinedAt: !4467)
!4497 = !DILocation(line: 2207, column: 12, scope: !4453, inlinedAt: !4467, atomGroup: 17, atomRank: 1)
!4498 = !DILocation(line: 2208, column: 19, scope: !4453, inlinedAt: !4467)
!4499 = !DILocation(line: 2208, column: 5, scope: !4453, inlinedAt: !4467)
!4500 = !DILocation(line: 2235, column: 27, scope: !4384)
!4501 = !DILocation(line: 2235, column: 30, scope: !4384)
!4502 = !DILocation(line: 2235, column: 51, scope: !4384)
!4503 = !DILocation(line: 2236, column: 27, scope: !4384)
!4504 = !DILocation(line: 0, scope: !4453, inlinedAt: !4505)
!4505 = distinct !DILocation(line: 2235, column: 9, scope: !4384)
!4506 = !DILocation(line: 2190, column: 30, scope: !4453, inlinedAt: !4505, atomGroup: 1, atomRank: 3)
!4507 = !DILocation(line: 2190, column: 30, scope: !4453, inlinedAt: !4505, atomGroup: 1, atomRank: 2)
!4508 = !DILocation(line: 2193, column: 7, scope: !4453, inlinedAt: !4505, atomGroup: 3, atomRank: 2)
!4509 = !DILocation(line: 2194, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 4, atomRank: 1)
!4510 = !DILocation(line: 2195, column: 5, scope: !4453, inlinedAt: !4505)
!4511 = !DILocation(line: 2195, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 5, atomRank: 1)
!4512 = !DILocation(line: 2196, column: 7, scope: !4453, inlinedAt: !4505, atomGroup: 6, atomRank: 2)
!4513 = !DILocation(line: 2197, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 7, atomRank: 1)
!4514 = !DILocation(line: 2198, column: 12, scope: !4453, inlinedAt: !4505)
!4515 = !DILocation(line: 2198, column: 25, scope: !4453, inlinedAt: !4505, atomGroup: 8, atomRank: 2)
!4516 = !DILocation(line: 2198, column: 5, scope: !4453, inlinedAt: !4505)
!4517 = !DILocation(line: 2198, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 8, atomRank: 1)
!4518 = !DILocation(line: 2199, column: 7, scope: !4453, inlinedAt: !4505, atomGroup: 9, atomRank: 2)
!4519 = !DILocation(line: 2200, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 10, atomRank: 1)
!4520 = !DILocation(line: 2201, column: 12, scope: !4453, inlinedAt: !4505)
!4521 = !DILocation(line: 2201, column: 25, scope: !4453, inlinedAt: !4505, atomGroup: 11, atomRank: 2)
!4522 = !DILocation(line: 2201, column: 5, scope: !4453, inlinedAt: !4505)
!4523 = !DILocation(line: 2201, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 11, atomRank: 1)
!4524 = !DILocation(line: 2202, column: 7, scope: !4453, inlinedAt: !4505, atomGroup: 12, atomRank: 2)
!4525 = !DILocation(line: 2203, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 13, atomRank: 1)
!4526 = !DILocation(line: 2204, column: 12, scope: !4453, inlinedAt: !4505)
!4527 = !DILocation(line: 2204, column: 25, scope: !4453, inlinedAt: !4505, atomGroup: 14, atomRank: 2)
!4528 = !DILocation(line: 2204, column: 5, scope: !4453, inlinedAt: !4505)
!4529 = !DILocation(line: 2204, column: 10, scope: !4453, inlinedAt: !4505, atomGroup: 14, atomRank: 1)
!4530 = !DILocation(line: 2205, column: 7, scope: !4453, inlinedAt: !4505, atomGroup: 15, atomRank: 2)
!4531 = !DILocation(line: 2206, column: 12, scope: !4453, inlinedAt: !4505, atomGroup: 16, atomRank: 1)
!4532 = !DILocation(line: 2207, column: 5, scope: !4453, inlinedAt: !4505)
!4533 = !DILocation(line: 2207, column: 12, scope: !4453, inlinedAt: !4505, atomGroup: 17, atomRank: 1)
!4534 = !DILocation(line: 2208, column: 19, scope: !4453, inlinedAt: !4505)
!4535 = !DILocation(line: 2208, column: 5, scope: !4453, inlinedAt: !4505)
!4536 = !DILocation(line: 2237, column: 5, scope: !4384, atomGroup: 27, atomRank: 1)
!4537 = !DILocation(line: 2219, column: 56, scope: !4385, atomGroup: 26, atomRank: 2)
!4538 = !DILocation(line: 2219, column: 5, scope: !4385)
!4539 = distinct !{!4539, !4540, !4541}
!4540 = !DILocation(line: 2219, column: 5, scope: !4358)
!4541 = !DILocation(line: 2237, column: 5, scope: !4358)
!4542 = !DILocation(line: 2238, column: 1, scope: !4358)
!4543 = !DILocation(line: 2238, column: 1, scope: !4358, atomGroup: 28, atomRank: 1)
!4544 = !DISubprogram(name: "BtlChar_FindBySide", scope: !26, file: !26, line: 1777, type: !4545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4545 = !DISubroutineType(types: !4546)
!4546 = !{!17, !8}
!4547 = !DISubprogram(name: "Port_Team", scope: !26, file: !26, line: 1776, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4548 = !DISubprogram(name: "BulmaGuest", scope: !26, file: !26, line: 2152, type: !4050, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4549 = !DISubprogram(name: "Port_FightConsumed", scope: !26, file: !26, line: 2157, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4550 = !DISubprogram(name: "BulmaRotating", scope: !26, file: !26, line: 2152, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4551 = !DISubprogram(name: "Port_HudTestRows", scope: !26, file: !26, line: 1781, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4552 = !DISubprogram(name: "Port_BulmaMini", scope: !26, file: !26, line: 2170, type: !4553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4553 = !DISubroutineType(types: !4554)
!4554 = !{null, !9, !9, !9}
!4555 = distinct !DISubprogram(name: "HudGauge_ResetExtras", scope: !26, file: !26, line: 2241, type: !149, scopeLine: 2241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4556 = !DILocation(line: 2242, column: 5, scope: !4555)
!4557 = !DILocation(line: 2243, column: 5, scope: !4555)
!4558 = !DILocation(line: 2244, column: 5, scope: !4555)
!4559 = !DILocation(line: 2245, column: 5, scope: !4555)
!4560 = !DILocation(line: 2246, column: 5, scope: !4555)
!4561 = !DILocation(line: 2247, column: 1, scope: !4555, atomGroup: 1, atomRank: 1)
!4562 = !DISubprogram(name: "Port_AspectMilli", scope: !26, file: !26, line: 820, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4563 = !DISubprogram(name: "Port_HudLayout", scope: !26, file: !26, line: 830, type: !2228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4564 = !DISubprogram(name: "Port_CamTarget", scope: !26, file: !26, line: 2087, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4565 = distinct !DISubprogram(name: "HudExtra_DrawGaugeIn", scope: !26, file: !26, line: 1993, type: !4566, scopeLine: 1993, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4568, keyInstructions: true)
!4566 = !DISubroutineType(cc: DW_CC_nocall, types: !4567)
!4567 = !{null, !4166, !4164, !8, !8, !10, !10, !10, !8}
!4568 = !{!4569, !4570, !4571, !4572, !4573, !4574, !4575, !4576, !4577, !4578, !4579, !4580, !4584, !4585, !4589, !4591, !4593, !4594, !4596, !4597, !4599, !4600, !4602, !4603, !4605}
!4569 = !DILocalVariable(name: "m", arg: 1, scope: !4565, file: !26, line: 1993, type: !4166)
!4570 = !DILocalVariable(name: "used", arg: 2, scope: !4565, file: !26, line: 1993, type: !4164)
!4571 = !DILocalVariable(name: "i", arg: 3, scope: !4565, file: !26, line: 1993, type: !8)
!4572 = !DILocalVariable(name: "place", arg: 4, scope: !4565, file: !26, line: 1993, type: !8)
!4573 = !DILocalVariable(name: "scale", arg: 5, scope: !4565, file: !26, line: 1993, type: !10)
!4574 = !DILocalVariable(name: "top", arg: 6, scope: !4565, file: !26, line: 1993, type: !10)
!4575 = !DILocalVariable(name: "dx", arg: 7, scope: !4565, file: !26, line: 1993, type: !10)
!4576 = !DILocalVariable(name: "anchor", arg: 8, scope: !4565, file: !26, line: 1993, type: !8)
!4577 = !DILocalVariable(name: "k", scope: !4565, file: !26, line: 1994, type: !8)
!4578 = !DILocalVariable(name: "was", scope: !4565, file: !26, line: 1995, type: !8)
!4579 = !DILocalVariable(name: "slideAll", scope: !4565, file: !26, line: 1996, type: !67)
!4580 = !DILocalVariable(name: "mtx", scope: !4565, file: !26, line: 1997, type: !4581)
!4581 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudXMtx", file: !26, line: 1923, baseType: !4582)
!4582 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, elements: !4583)
!4583 = !{!91, !91}
!4584 = !DILocalVariable(name: "hp", scope: !4565, file: !26, line: 1998, type: !8)
!4585 = !DILocalVariable(name: "savedSprites", scope: !4565, file: !26, line: 1999, type: !4586)
!4586 = !DICompositeType(tag: DW_TAG_array_type, baseType: !159, size: 17024, elements: !4587)
!4587 = !{!4588}
!4588 = !DISubrange(count: 76)
!4589 = !DILocalVariable(name: "savedGroups", scope: !4565, file: !26, line: 1999, type: !4590)
!4590 = !DICompositeType(tag: DW_TAG_array_type, baseType: !237, size: 5376, elements: !243)
!4591 = !DILocalVariable(name: "__r2l13", scope: !4592, file: !26, line: 2014, type: !8)
!4592 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2014, column: 6)
!4593 = !DILocalVariable(name: "__r2l14", scope: !4592, file: !26, line: 2014, type: !8)
!4594 = !DILocalVariable(name: "__r2l15", scope: !4595, file: !26, line: 2015, type: !9)
!4595 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2015, column: 6)
!4596 = !DILocalVariable(name: "__r2l16", scope: !4595, file: !26, line: 2015, type: !8)
!4597 = !DILocalVariable(name: "__r2l17", scope: !4598, file: !26, line: 2016, type: !8)
!4598 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2016, column: 6)
!4599 = !DILocalVariable(name: "__r2l18", scope: !4598, file: !26, line: 2016, type: !8)
!4600 = !DILocalVariable(name: "__r2l19", scope: !4601, file: !26, line: 2017, type: !8)
!4601 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2017, column: 6)
!4602 = !DILocalVariable(name: "__r2l20", scope: !4601, file: !26, line: 2017, type: !8)
!4603 = !DILocalVariable(name: "__r2l21", scope: !4604, file: !26, line: 2018, type: !2334)
!4604 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2018, column: 6)
!4605 = !DILocalVariable(name: "__r2l22", scope: !4604, file: !26, line: 2018, type: !8)
!4606 = distinct !DIAssignID()
!4607 = !DILocation(line: 0, scope: !4565)
!4608 = distinct !DIAssignID()
!4609 = distinct !DIAssignID()
!4610 = distinct !DIAssignID()
!4611 = !DILocation(line: 1994, column: 20, scope: !4565)
!4612 = !DILocation(line: 1994, column: 36, scope: !4565)
!4613 = !DILocation(line: 1994, column: 13, scope: !4565, atomGroup: 1, atomRank: 2)
!4614 = !DILocation(line: 1995, column: 15, scope: !4565)
!4615 = !DILocation(line: 1995, column: 26, scope: !4565)
!4616 = !DILocation(line: 1995, column: 26, scope: !4565, atomGroup: 2, atomRank: 2)
!4617 = !DILocation(line: 1996, column: 5, scope: !4565)
!4618 = !DILocation(line: 1996, column: 32, scope: !4565)
!4619 = !DILocation(line: 1996, column: 32, scope: !4565, atomGroup: 3, atomRank: 1)
!4620 = distinct !DIAssignID()
!4621 = !DILocation(line: 1997, column: 5, scope: !4565)
!4622 = !DILocation(line: 1998, column: 14, scope: !4565, atomGroup: 4, atomRank: 2)
!4623 = !DILocation(line: 1999, column: 5, scope: !4565)
!4624 = !DILocation(line: 1999, column: 33, scope: !4565)
!4625 = !DILocation(line: 2000, column: 25, scope: !4565)
!4626 = !DILocation(line: 2000, column: 36, scope: !4565)
!4627 = !DILocation(line: 2000, column: 5, scope: !4565)
!4628 = !DILocation(line: 2000, column: 81, scope: !4565)
!4629 = !DILocation(line: 2000, column: 92, scope: !4565)
!4630 = !DILocation(line: 2000, column: 62, scope: !4565)
!4631 = !DILocation(line: 2002, column: 10, scope: !4632)
!4632 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2002, column: 9)
!4633 = !DILocation(line: 2002, column: 10, scope: !4632, atomGroup: 5, atomRank: 2)
!4634 = !DILocation(line: 2002, column: 9, scope: !4632, atomGroup: 5, atomRank: 1)
!4635 = !DILocation(line: 2003, column: 15, scope: !4636, atomGroup: 6, atomRank: 1)
!4636 = distinct !DILexicalBlock(scope: !4632, file: !26, line: 2002, column: 17)
!4637 = !DILocalVariable(name: "m", arg: 1, scope: !4638, file: !26, line: 1977, type: !4166)
!4638 = distinct !DISubprogram(name: "HudMini_Each", scope: !26, file: !26, line: 1977, type: !4639, scopeLine: 1977, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4641, keyInstructions: true)
!4639 = !DISubroutineType(types: !4640)
!4640 = !{null, !4166, !8, !14}
!4641 = !{!4637, !4642, !4643, !4644}
!4642 = !DILocalVariable(name: "k", arg: 2, scope: !4638, file: !26, line: 1977, type: !8)
!4643 = !DILocalVariable(name: "op", arg: 3, scope: !4638, file: !26, line: 1977, type: !14)
!4644 = !DILocalVariable(name: "w", scope: !4638, file: !26, line: 1978, type: !4645)
!4645 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4646, size: 32)
!4646 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudBWork", file: !26, line: 100, baseType: !4647)
!4647 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudBWork", file: !26, line: 66, size: 5184, elements: !4648)
!4648 = !{!4649, !4650, !4651, !4652, !4655, !4656, !4657, !4658, !4659, !4661, !4662, !4663, !4664, !4665, !4666, !4667, !4668, !4670, !4671, !4672, !4673, !4675, !4676, !4677, !4678, !4679, !4681, !4683, !4684, !4685, !4686, !4687, !4688}
!4649 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !4647, file: !26, line: 67, baseType: !355, size: 32)
!4650 = !DIDerivedType(tag: DW_TAG_member, name: "spr", scope: !4647, file: !26, line: 68, baseType: !158, size: 32, offset: 32)
!4651 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !4647, file: !26, line: 69, baseType: !485, size: 32, offset: 64)
!4652 = !DIDerivedType(tag: DW_TAG_member, name: "shake", scope: !4647, file: !26, line: 70, baseType: !4653, size: 192, offset: 96)
!4653 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 192, elements: !4654)
!4654 = !{!321, !62}
!4655 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !4647, file: !26, line: 71, baseType: !8, size: 32, offset: 288)
!4656 = !DIDerivedType(tag: DW_TAG_member, name: "hpShown", scope: !4647, file: !26, line: 72, baseType: !319, size: 64, offset: 320)
!4657 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !4647, file: !26, line: 73, baseType: !319, size: 64, offset: 384)
!4658 = !DIDerivedType(tag: DW_TAG_member, name: "auraAlpha", scope: !4647, file: !26, line: 74, baseType: !319, size: 64, offset: 448)
!4659 = !DIDerivedType(tag: DW_TAG_member, name: "lowHpPulse", scope: !4647, file: !26, line: 75, baseType: !4660, size: 384, offset: 512)
!4660 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 384, elements: !320)
!4661 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !4647, file: !26, line: 76, baseType: !319, size: 64, offset: 896)
!4662 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !4647, file: !26, line: 77, baseType: !319, size: 64, offset: 960)
!4663 = !DIDerivedType(tag: DW_TAG_member, name: "kiShown", scope: !4647, file: !26, line: 78, baseType: !319, size: 64, offset: 1024)
!4664 = !DIDerivedType(tag: DW_TAG_member, name: "kiBarFlash", scope: !4647, file: !26, line: 79, baseType: !4660, size: 384, offset: 1088)
!4665 = !DIDerivedType(tag: DW_TAG_member, name: "kiFullPulse", scope: !4647, file: !26, line: 80, baseType: !4660, size: 384, offset: 1472)
!4666 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !4647, file: !26, line: 81, baseType: !319, size: 64, offset: 1856)
!4667 = !DIDerivedType(tag: DW_TAG_member, name: "blastFlash", scope: !4647, file: !26, line: 82, baseType: !4660, size: 384, offset: 1920)
!4668 = !DIDerivedType(tag: DW_TAG_member, name: "statMask", scope: !4647, file: !26, line: 83, baseType: !4669, size: 64, offset: 2304)
!4669 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !320)
!4670 = !DIDerivedType(tag: DW_TAG_member, name: "statPos", scope: !4647, file: !26, line: 84, baseType: !4669, size: 64, offset: 2368)
!4671 = !DIDerivedType(tag: DW_TAG_member, name: "kiReserve", scope: !4647, file: !26, line: 85, baseType: !319, size: 64, offset: 2432)
!4672 = !DIDerivedType(tag: DW_TAG_member, name: "statPrev", scope: !4647, file: !26, line: 86, baseType: !4669, size: 64, offset: 2496)
!4673 = !DIDerivedType(tag: DW_TAG_member, name: "statTo", scope: !4647, file: !26, line: 87, baseType: !4674, size: 256, offset: 2560)
!4674 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !1457)
!4675 = !DIDerivedType(tag: DW_TAG_member, name: "statFrom", scope: !4647, file: !26, line: 88, baseType: !4674, size: 256, offset: 2816)
!4676 = !DIDerivedType(tag: DW_TAG_member, name: "statRamp", scope: !4647, file: !26, line: 89, baseType: !4660, size: 384, offset: 3072)
!4677 = !DIDerivedType(tag: DW_TAG_member, name: "statState", scope: !4647, file: !26, line: 90, baseType: !319, size: 64, offset: 3456)
!4678 = !DIDerivedType(tag: DW_TAG_member, name: "hpBarFade", scope: !4647, file: !26, line: 91, baseType: !4660, size: 384, offset: 3520)
!4679 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !4647, file: !26, line: 92, baseType: !4680, size: 64, offset: 3904)
!4680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 64, elements: !320)
!4681 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !4647, file: !26, line: 93, baseType: !4682, size: 64, offset: 3968)
!4682 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 64, elements: !320)
!4683 = !DIDerivedType(tag: DW_TAG_member, name: "switching", scope: !4647, file: !26, line: 94, baseType: !319, size: 64, offset: 4032)
!4684 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !4647, file: !26, line: 95, baseType: !4660, size: 384, offset: 4096)
!4685 = !DIDerivedType(tag: DW_TAG_member, name: "slideAll", scope: !4647, file: !26, line: 96, baseType: !67, size: 192, offset: 4480)
!4686 = !DIDerivedType(tag: DW_TAG_member, name: "hpDrain", scope: !4647, file: !26, line: 97, baseType: !319, size: 64, offset: 4672)
!4687 = !DIDerivedType(tag: DW_TAG_member, name: "kiDrain", scope: !4647, file: !26, line: 98, baseType: !319, size: 64, offset: 4736)
!4688 = !DIDerivedType(tag: DW_TAG_member, name: "kiReservePulse", scope: !4647, file: !26, line: 99, baseType: !4660, size: 384, offset: 4800)
!4689 = !DILocation(line: 0, scope: !4638, inlinedAt: !4690)
!4690 = distinct !DILocation(line: 2004, column: 9, scope: !4636)
!4691 = !DILocation(line: 1978, column: 35, scope: !4638, inlinedAt: !4690, atomGroup: 1, atomRank: 2)
!4692 = !DILocation(line: 1980, column: 46, scope: !4638, inlinedAt: !4690)
!4693 = !DILocation(line: 1980, column: 43, scope: !4638, inlinedAt: !4690)
!4694 = !DILocalVariable(name: "a", arg: 1, scope: !4695, file: !26, line: 1974, type: !17)
!4695 = distinct !DISubprogram(name: "HudMini_Copy", scope: !26, file: !26, line: 1974, type: !15, scopeLine: 1974, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4696, keyInstructions: true)
!4696 = !{!4694, !4697, !4698}
!4697 = !DILocalVariable(name: "b", arg: 2, scope: !4695, file: !26, line: 1974, type: !17)
!4698 = !DILocalVariable(name: "size", arg: 3, scope: !4695, file: !26, line: 1974, type: !12)
!4699 = !DILocation(line: 0, scope: !4695, inlinedAt: !4700)
!4700 = distinct !DILocation(line: 1980, column: 5, scope: !4638, inlinedAt: !4690)
!4701 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4700)
!4702 = !DILocation(line: 1981, column: 37, scope: !4638, inlinedAt: !4690)
!4703 = !DILocation(line: 1981, column: 50, scope: !4638, inlinedAt: !4690)
!4704 = !DILocation(line: 1981, column: 47, scope: !4638, inlinedAt: !4690)
!4705 = !DILocation(line: 1981, column: 46, scope: !4638, inlinedAt: !4690)
!4706 = !DILocation(line: 0, scope: !4695, inlinedAt: !4707)
!4707 = distinct !DILocation(line: 1981, column: 5, scope: !4638, inlinedAt: !4690)
!4708 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4707)
!4709 = !DILocation(line: 1981, column: 115, scope: !4638, inlinedAt: !4690)
!4710 = !DILocation(line: 1981, column: 123, scope: !4638, inlinedAt: !4690)
!4711 = !DILocation(line: 1981, column: 120, scope: !4638, inlinedAt: !4690)
!4712 = !DILocation(line: 1981, column: 119, scope: !4638, inlinedAt: !4690)
!4713 = !DILocation(line: 0, scope: !4695, inlinedAt: !4714)
!4714 = distinct !DILocation(line: 1981, column: 83, scope: !4638, inlinedAt: !4690)
!4715 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4714)
!4716 = !DILocation(line: 1981, column: 178, scope: !4638, inlinedAt: !4690)
!4717 = !DILocation(line: 1981, column: 193, scope: !4638, inlinedAt: !4690)
!4718 = !DILocation(line: 1981, column: 190, scope: !4638, inlinedAt: !4690)
!4719 = !DILocation(line: 1981, column: 189, scope: !4638, inlinedAt: !4690)
!4720 = !DILocation(line: 0, scope: !4695, inlinedAt: !4721)
!4721 = distinct !DILocation(line: 1981, column: 146, scope: !4638, inlinedAt: !4690)
!4722 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4721)
!4723 = !DILocation(line: 1981, column: 262, scope: !4638, inlinedAt: !4690)
!4724 = !DILocation(line: 1981, column: 278, scope: !4638, inlinedAt: !4690)
!4725 = !DILocation(line: 1981, column: 275, scope: !4638, inlinedAt: !4690)
!4726 = !DILocation(line: 1981, column: 274, scope: !4638, inlinedAt: !4690)
!4727 = !DILocation(line: 0, scope: !4695, inlinedAt: !4728)
!4728 = distinct !DILocation(line: 1981, column: 230, scope: !4638, inlinedAt: !4690)
!4729 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4728)
!4730 = !DILocation(line: 1981, column: 349, scope: !4638, inlinedAt: !4690)
!4731 = !DILocation(line: 1981, column: 360, scope: !4638, inlinedAt: !4690)
!4732 = !DILocation(line: 1981, column: 357, scope: !4638, inlinedAt: !4690)
!4733 = !DILocation(line: 1981, column: 356, scope: !4638, inlinedAt: !4690)
!4734 = !DILocation(line: 0, scope: !4695, inlinedAt: !4735)
!4735 = distinct !DILocation(line: 1981, column: 317, scope: !4638, inlinedAt: !4690)
!4736 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4735)
!4737 = !DILocation(line: 1981, column: 421, scope: !4638, inlinedAt: !4690)
!4738 = !DILocation(line: 1981, column: 429, scope: !4638, inlinedAt: !4690)
!4739 = !DILocation(line: 1981, column: 426, scope: !4638, inlinedAt: !4690)
!4740 = !DILocation(line: 1981, column: 425, scope: !4638, inlinedAt: !4690)
!4741 = !DILocation(line: 0, scope: !4695, inlinedAt: !4742)
!4742 = distinct !DILocation(line: 1981, column: 389, scope: !4638, inlinedAt: !4690)
!4743 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4742)
!4744 = !DILocation(line: 1981, column: 484, scope: !4638, inlinedAt: !4690)
!4745 = !DILocation(line: 1981, column: 497, scope: !4638, inlinedAt: !4690)
!4746 = !DILocation(line: 1981, column: 494, scope: !4638, inlinedAt: !4690)
!4747 = !DILocation(line: 1981, column: 493, scope: !4638, inlinedAt: !4690)
!4748 = !DILocation(line: 0, scope: !4695, inlinedAt: !4749)
!4749 = distinct !DILocation(line: 1981, column: 452, scope: !4638, inlinedAt: !4690)
!4750 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4749)
!4751 = !DILocation(line: 1982, column: 37, scope: !4638, inlinedAt: !4690)
!4752 = !DILocation(line: 1982, column: 53, scope: !4638, inlinedAt: !4690)
!4753 = !DILocation(line: 1982, column: 50, scope: !4638, inlinedAt: !4690)
!4754 = !DILocation(line: 1982, column: 49, scope: !4638, inlinedAt: !4690)
!4755 = !DILocation(line: 0, scope: !4695, inlinedAt: !4756)
!4756 = distinct !DILocation(line: 1982, column: 5, scope: !4638, inlinedAt: !4690)
!4757 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4756)
!4758 = !DILocation(line: 1982, column: 124, scope: !4638, inlinedAt: !4690)
!4759 = !DILocation(line: 1982, column: 141, scope: !4638, inlinedAt: !4690)
!4760 = !DILocation(line: 1982, column: 138, scope: !4638, inlinedAt: !4690)
!4761 = !DILocation(line: 1982, column: 137, scope: !4638, inlinedAt: !4690)
!4762 = !DILocation(line: 0, scope: !4695, inlinedAt: !4763)
!4763 = distinct !DILocation(line: 1982, column: 92, scope: !4638, inlinedAt: !4690)
!4764 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4763)
!4765 = !DILocation(line: 1982, column: 214, scope: !4638, inlinedAt: !4690)
!4766 = !DILocation(line: 1982, column: 228, scope: !4638, inlinedAt: !4690)
!4767 = !DILocation(line: 1982, column: 225, scope: !4638, inlinedAt: !4690)
!4768 = !DILocation(line: 1982, column: 224, scope: !4638, inlinedAt: !4690)
!4769 = !DILocation(line: 0, scope: !4695, inlinedAt: !4770)
!4770 = distinct !DILocation(line: 1982, column: 182, scope: !4638, inlinedAt: !4690)
!4771 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4770)
!4772 = !DILocation(line: 1982, column: 295, scope: !4638, inlinedAt: !4690)
!4773 = !DILocation(line: 1982, column: 311, scope: !4638, inlinedAt: !4690)
!4774 = !DILocation(line: 1982, column: 308, scope: !4638, inlinedAt: !4690)
!4775 = !DILocation(line: 1982, column: 307, scope: !4638, inlinedAt: !4690)
!4776 = !DILocation(line: 0, scope: !4695, inlinedAt: !4777)
!4777 = distinct !DILocation(line: 1982, column: 263, scope: !4638, inlinedAt: !4690)
!4778 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4777)
!4779 = !DILocation(line: 1982, column: 382, scope: !4638, inlinedAt: !4690)
!4780 = !DILocation(line: 1982, column: 396, scope: !4638, inlinedAt: !4690)
!4781 = !DILocation(line: 1982, column: 393, scope: !4638, inlinedAt: !4690)
!4782 = !DILocation(line: 1982, column: 392, scope: !4638, inlinedAt: !4690)
!4783 = !DILocation(line: 0, scope: !4695, inlinedAt: !4784)
!4784 = distinct !DILocation(line: 1982, column: 350, scope: !4638, inlinedAt: !4690)
!4785 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4784)
!4786 = !DILocation(line: 1982, column: 463, scope: !4638, inlinedAt: !4690)
!4787 = !DILocation(line: 1982, column: 476, scope: !4638, inlinedAt: !4690)
!4788 = !DILocation(line: 1982, column: 473, scope: !4638, inlinedAt: !4690)
!4789 = !DILocation(line: 1982, column: 472, scope: !4638, inlinedAt: !4690)
!4790 = !DILocation(line: 0, scope: !4695, inlinedAt: !4791)
!4791 = distinct !DILocation(line: 1982, column: 431, scope: !4638, inlinedAt: !4690)
!4792 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4791)
!4793 = !DILocation(line: 1983, column: 37, scope: !4638, inlinedAt: !4690)
!4794 = !DILocation(line: 1983, column: 52, scope: !4638, inlinedAt: !4690)
!4795 = !DILocation(line: 1983, column: 49, scope: !4638, inlinedAt: !4690)
!4796 = !DILocation(line: 1983, column: 48, scope: !4638, inlinedAt: !4690)
!4797 = !DILocation(line: 0, scope: !4695, inlinedAt: !4798)
!4798 = distinct !DILocation(line: 1983, column: 5, scope: !4638, inlinedAt: !4690)
!4799 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4798)
!4800 = !DILocation(line: 1983, column: 121, scope: !4638, inlinedAt: !4690)
!4801 = !DILocation(line: 1983, column: 135, scope: !4638, inlinedAt: !4690)
!4802 = !DILocation(line: 1983, column: 132, scope: !4638, inlinedAt: !4690)
!4803 = !DILocation(line: 1983, column: 131, scope: !4638, inlinedAt: !4690)
!4804 = !DILocation(line: 0, scope: !4695, inlinedAt: !4805)
!4805 = distinct !DILocation(line: 1983, column: 89, scope: !4638, inlinedAt: !4690)
!4806 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4805)
!4807 = !DILocation(line: 1983, column: 201, scope: !4638, inlinedAt: !4690)
!4808 = !DILocation(line: 1983, column: 212, scope: !4638, inlinedAt: !4690)
!4809 = !DILocation(line: 1983, column: 209, scope: !4638, inlinedAt: !4690)
!4810 = !DILocation(line: 0, scope: !4695, inlinedAt: !4811)
!4811 = distinct !DILocation(line: 1983, column: 170, scope: !4638, inlinedAt: !4690)
!4812 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4811)
!4813 = !DILocation(line: 1984, column: 36, scope: !4638, inlinedAt: !4690)
!4814 = !DILocation(line: 1984, column: 49, scope: !4638, inlinedAt: !4690)
!4815 = !DILocation(line: 1984, column: 46, scope: !4638, inlinedAt: !4690)
!4816 = !DILocation(line: 0, scope: !4695, inlinedAt: !4817)
!4817 = distinct !DILocation(line: 1984, column: 5, scope: !4638, inlinedAt: !4690)
!4818 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4817)
!4819 = !DILocation(line: 1984, column: 116, scope: !4638, inlinedAt: !4690)
!4820 = !DILocation(line: 1984, column: 130, scope: !4638, inlinedAt: !4690)
!4821 = !DILocation(line: 1984, column: 127, scope: !4638, inlinedAt: !4690)
!4822 = !DILocation(line: 1984, column: 126, scope: !4638, inlinedAt: !4690)
!4823 = !DILocation(line: 0, scope: !4695, inlinedAt: !4824)
!4824 = distinct !DILocation(line: 1984, column: 84, scope: !4638, inlinedAt: !4690)
!4825 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4824)
!4826 = !DILocation(line: 1984, column: 197, scope: !4638, inlinedAt: !4690)
!4827 = !DILocation(line: 1984, column: 212, scope: !4638, inlinedAt: !4690)
!4828 = !DILocation(line: 1984, column: 209, scope: !4638, inlinedAt: !4690)
!4829 = !DILocation(line: 1984, column: 208, scope: !4638, inlinedAt: !4690)
!4830 = !DILocation(line: 0, scope: !4695, inlinedAt: !4831)
!4831 = distinct !DILocation(line: 1984, column: 165, scope: !4638, inlinedAt: !4690)
!4832 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4831)
!4833 = !DILocation(line: 1985, column: 37, scope: !4638, inlinedAt: !4690)
!4834 = !DILocation(line: 1985, column: 52, scope: !4638, inlinedAt: !4690)
!4835 = !DILocation(line: 1985, column: 49, scope: !4638, inlinedAt: !4690)
!4836 = !DILocation(line: 1985, column: 48, scope: !4638, inlinedAt: !4690)
!4837 = !DILocation(line: 0, scope: !4695, inlinedAt: !4838)
!4838 = distinct !DILocation(line: 1985, column: 5, scope: !4638, inlinedAt: !4690)
!4839 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4838)
!4840 = !DILocation(line: 1985, column: 121, scope: !4638, inlinedAt: !4690)
!4841 = !DILocation(line: 1985, column: 134, scope: !4638, inlinedAt: !4690)
!4842 = !DILocation(line: 1985, column: 131, scope: !4638, inlinedAt: !4690)
!4843 = !DILocation(line: 1985, column: 130, scope: !4638, inlinedAt: !4690)
!4844 = !DILocation(line: 0, scope: !4695, inlinedAt: !4845)
!4845 = distinct !DILocation(line: 1985, column: 89, scope: !4638, inlinedAt: !4690)
!4846 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4845)
!4847 = !DILocation(line: 1985, column: 199, scope: !4638, inlinedAt: !4690)
!4848 = !DILocation(line: 1985, column: 208, scope: !4638, inlinedAt: !4690)
!4849 = !DILocation(line: 1985, column: 205, scope: !4638, inlinedAt: !4690)
!4850 = !DILocation(line: 1985, column: 204, scope: !4638, inlinedAt: !4690)
!4851 = !DILocation(line: 0, scope: !4695, inlinedAt: !4852)
!4852 = distinct !DILocation(line: 1985, column: 167, scope: !4638, inlinedAt: !4690)
!4853 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4852)
!4854 = !DILocation(line: 1985, column: 265, scope: !4638, inlinedAt: !4690)
!4855 = !DILocation(line: 1985, column: 280, scope: !4638, inlinedAt: !4690)
!4856 = !DILocation(line: 1985, column: 277, scope: !4638, inlinedAt: !4690)
!4857 = !DILocation(line: 1985, column: 276, scope: !4638, inlinedAt: !4690)
!4858 = !DILocation(line: 0, scope: !4695, inlinedAt: !4859)
!4859 = distinct !DILocation(line: 1985, column: 233, scope: !4638, inlinedAt: !4690)
!4860 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4859)
!4861 = !DILocation(line: 1985, column: 349, scope: !4638, inlinedAt: !4690)
!4862 = !DILocation(line: 1985, column: 360, scope: !4638, inlinedAt: !4690)
!4863 = !DILocation(line: 1985, column: 357, scope: !4638, inlinedAt: !4690)
!4864 = !DILocation(line: 1985, column: 356, scope: !4638, inlinedAt: !4690)
!4865 = !DILocation(line: 0, scope: !4695, inlinedAt: !4866)
!4866 = distinct !DILocation(line: 1985, column: 317, scope: !4638, inlinedAt: !4690)
!4867 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4866)
!4868 = !DILocation(line: 1985, column: 421, scope: !4638, inlinedAt: !4690)
!4869 = !DILocation(line: 1985, column: 434, scope: !4638, inlinedAt: !4690)
!4870 = !DILocation(line: 1985, column: 431, scope: !4638, inlinedAt: !4690)
!4871 = !DILocation(line: 1985, column: 430, scope: !4638, inlinedAt: !4690)
!4872 = !DILocation(line: 0, scope: !4695, inlinedAt: !4873)
!4873 = distinct !DILocation(line: 1985, column: 389, scope: !4638, inlinedAt: !4690)
!4874 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4873)
!4875 = !DILocation(line: 1986, column: 37, scope: !4638, inlinedAt: !4690)
!4876 = !DILocation(line: 1986, column: 50, scope: !4638, inlinedAt: !4690)
!4877 = !DILocation(line: 1986, column: 47, scope: !4638, inlinedAt: !4690)
!4878 = !DILocation(line: 1986, column: 46, scope: !4638, inlinedAt: !4690)
!4879 = !DILocation(line: 0, scope: !4695, inlinedAt: !4880)
!4880 = distinct !DILocation(line: 1986, column: 5, scope: !4638, inlinedAt: !4690)
!4881 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4880)
!4882 = !DILocation(line: 1986, column: 115, scope: !4638, inlinedAt: !4690)
!4883 = !DILocation(line: 1986, column: 135, scope: !4638, inlinedAt: !4690)
!4884 = !DILocation(line: 1986, column: 132, scope: !4638, inlinedAt: !4690)
!4885 = !DILocation(line: 1986, column: 131, scope: !4638, inlinedAt: !4690)
!4886 = !DILocation(line: 0, scope: !4695, inlinedAt: !4887)
!4887 = distinct !DILocation(line: 1986, column: 83, scope: !4638, inlinedAt: !4690)
!4888 = !DILocation(line: 1975, column: 5, scope: !4695, inlinedAt: !4887)
!4889 = !DILocation(line: 2005, column: 22, scope: !4636, atomGroup: 8, atomRank: 1)
!4890 = !DILocation(line: 2005, column: 20, scope: !4636, atomGroup: 7, atomRank: 1)
!4891 = !DILocation(line: 2006, column: 15, scope: !4636, atomGroup: 9, atomRank: 1)
!4892 = !DILocation(line: 2007, column: 22, scope: !4636, atomGroup: 10, atomRank: 2)
!4893 = !DILocation(line: 2007, column: 20, scope: !4636, atomGroup: 10, atomRank: 1)
!4894 = !DILocation(line: 2008, column: 22, scope: !4636, atomGroup: 11, atomRank: 1)
!4895 = !DILocation(line: 2009, column: 18, scope: !4636)
!4896 = !DILocation(line: 2009, column: 24, scope: !4636, atomGroup: 12, atomRank: 1)
!4897 = !DILocation(line: 2010, column: 5, scope: !4636)
!4898 = !DILocation(line: 2011, column: 5, scope: !4565)
!4899 = !DILocation(line: 2012, column: 17, scope: !4565, atomGroup: 13, atomRank: 1)
!4900 = !DILocation(line: 0, scope: !2409, inlinedAt: !4901)
!4901 = distinct !DILocation(line: 2013, column: 5, scope: !4565)
!4902 = !DILocation(line: 1070, column: 5, scope: !2409, inlinedAt: !4901)
!4903 = !DILocation(line: 1070, column: 16, scope: !2409, inlinedAt: !4901)
!4904 = !DILocation(line: 1070, column: 25, scope: !2409, inlinedAt: !4901, atomGroup: 1, atomRank: 1)
!4905 = !DILocation(line: 2014, column: 31, scope: !4592, atomGroup: 14, atomRank: 2)
!4906 = !DILocation(line: 0, scope: !4592)
!4907 = !DILocation(line: 0, scope: !2420, inlinedAt: !4908)
!4908 = distinct !DILocation(line: 2014, column: 77, scope: !4592)
!4909 = !DILocation(line: 1075, column: 9, scope: !2426, inlinedAt: !4908)
!4910 = !DILocation(line: 1075, column: 20, scope: !2426, inlinedAt: !4908)
!4911 = !DILocation(line: 1075, column: 29, scope: !2426, inlinedAt: !4908)
!4912 = !DILocation(line: 1075, column: 42, scope: !2426, inlinedAt: !4908)
!4913 = !DILocation(line: 1075, column: 37, scope: !2426, inlinedAt: !4908, atomGroup: 1, atomRank: 2)
!4914 = !DILocation(line: 1075, column: 37, scope: !2426, inlinedAt: !4908, atomGroup: 1, atomRank: 1)
!4915 = !DILocation(line: 1076, column: 32, scope: !2433, inlinedAt: !4908)
!4916 = !DILocation(line: 1076, column: 21, scope: !2433, inlinedAt: !4908)
!4917 = !DILocation(line: 1076, column: 20, scope: !2433, inlinedAt: !4908)
!4918 = !DILocation(line: 1076, column: 9, scope: !2433, inlinedAt: !4908)
!4919 = !DILocation(line: 1077, column: 16, scope: !2438, inlinedAt: !4908, atomGroup: 2, atomRank: 2)
!4920 = !DILocation(line: 1081, column: 5, scope: !2420, inlinedAt: !4908)
!4921 = !DILocation(line: 1077, column: 16, scope: !2438, inlinedAt: !4908, atomGroup: 2, atomRank: 1)
!4922 = !DILocation(line: 1078, column: 36, scope: !2442, inlinedAt: !4908)
!4923 = !DILocation(line: 1078, column: 25, scope: !2442, inlinedAt: !4908)
!4924 = !DILocation(line: 1078, column: 24, scope: !2442, inlinedAt: !4908)
!4925 = !DILocation(line: 1078, column: 13, scope: !2442, inlinedAt: !4908)
!4926 = !DILocation(line: 1079, column: 9, scope: !2442, inlinedAt: !4908)
!4927 = !DILocation(line: 1081, column: 16, scope: !2420, inlinedAt: !4908)
!4928 = !DILocation(line: 1081, column: 25, scope: !2420, inlinedAt: !4908, atomGroup: 3, atomRank: 1)
!4929 = !DILocation(line: 2015, column: 31, scope: !4595)
!4930 = !DILocation(line: 2015, column: 31, scope: !4595, atomGroup: 17, atomRank: 2)
!4931 = !DILocation(line: 2015, column: 31, scope: !4595, atomGroup: 17, atomRank: 1)
!4932 = !DILocation(line: 2015, column: 55, scope: !4595)
!4933 = !DILocation(line: 2015, column: 31, scope: !4595, atomGroup: 16, atomRank: 2)
!4934 = !DILocation(line: 0, scope: !4595)
!4935 = !DILocation(line: 0, scope: !2543, inlinedAt: !4936)
!4936 = distinct !DILocation(line: 2015, column: 113, scope: !4595)
!4937 = !DILocation(line: 1123, column: 5, scope: !2543, inlinedAt: !4936)
!4938 = !DILocation(line: 1123, column: 16, scope: !2543, inlinedAt: !4936)
!4939 = !DILocation(line: 1123, column: 32, scope: !2543, inlinedAt: !4936, atomGroup: 1, atomRank: 1)
!4940 = !DILocation(line: 2016, column: 31, scope: !4598, atomGroup: 19, atomRank: 2)
!4941 = !DILocation(line: 0, scope: !4598)
!4942 = !DILocation(line: 0, scope: !2459, inlinedAt: !4943)
!4943 = distinct !DILocation(line: 2016, column: 80, scope: !4598)
!4944 = !DILocation(line: 1090, column: 9, scope: !2465, inlinedAt: !4943)
!4945 = !DILocation(line: 1090, column: 20, scope: !2465, inlinedAt: !4943)
!4946 = !DILocation(line: 1090, column: 32, scope: !2465, inlinedAt: !4943)
!4947 = !DILocation(line: 1090, column: 49, scope: !2465, inlinedAt: !4943)
!4948 = !DILocation(line: 1090, column: 41, scope: !2465, inlinedAt: !4943, atomGroup: 1, atomRank: 2)
!4949 = !DILocation(line: 1090, column: 41, scope: !2465, inlinedAt: !4943, atomGroup: 1, atomRank: 1)
!4950 = !DILocation(line: 1091, column: 32, scope: !2472, inlinedAt: !4943)
!4951 = !DILocation(line: 1091, column: 21, scope: !2472, inlinedAt: !4943)
!4952 = !DILocation(line: 1091, column: 20, scope: !2472, inlinedAt: !4943)
!4953 = !DILocation(line: 1091, column: 9, scope: !2472, inlinedAt: !4943)
!4954 = !DILocation(line: 1093, column: 5, scope: !2459, inlinedAt: !4943)
!4955 = !DILocation(line: 1092, column: 5, scope: !2472, inlinedAt: !4943)
!4956 = !DILocation(line: 1093, column: 16, scope: !2459, inlinedAt: !4943)
!4957 = !DILocation(line: 1093, column: 28, scope: !2459, inlinedAt: !4943, atomGroup: 2, atomRank: 1)
!4958 = !DILocation(line: 2017, column: 31, scope: !4601, atomGroup: 21, atomRank: 2)
!4959 = !DILocation(line: 0, scope: !4601)
!4960 = !DILocation(line: 0, scope: !2450, inlinedAt: !4961)
!4961 = distinct !DILocation(line: 2017, column: 83, scope: !4601)
!4962 = !DILocation(line: 1085, column: 5, scope: !2450, inlinedAt: !4961)
!4963 = !DILocation(line: 1085, column: 16, scope: !2450, inlinedAt: !4961)
!4964 = !DILocation(line: 1085, column: 31, scope: !2450, inlinedAt: !4961, atomGroup: 1, atomRank: 1)
!4965 = !DILocation(line: 2018, column: 31, scope: !4604, atomGroup: 23, atomRank: 2)
!4966 = !DILocation(line: 0, scope: !4604)
!4967 = !DILocation(line: 0, scope: !2590, inlinedAt: !4968)
!4968 = distinct !DILocation(line: 2018, column: 78, scope: !4604)
!4969 = !DILocation(line: 1144, column: 28, scope: !2590, inlinedAt: !4968, atomGroup: 1, atomRank: 2)
!4970 = !DILocation(line: 1144, column: 5, scope: !2590, inlinedAt: !4968)
!4971 = !DILocation(line: 1144, column: 16, scope: !2590, inlinedAt: !4968)
!4972 = !DILocation(line: 1144, column: 26, scope: !2590, inlinedAt: !4968, atomGroup: 1, atomRank: 1)
!4973 = !DILocation(line: 2019, column: 5, scope: !4565)
!4974 = !DILocation(line: 2019, column: 16, scope: !4565)
!4975 = !DILocation(line: 2019, column: 29, scope: !4565, atomGroup: 25, atomRank: 1)
!4976 = !DILocation(line: 2020, column: 5, scope: !4565)
!4977 = !DILocation(line: 2021, column: 5, scope: !4565)
!4978 = !DILocation(line: 2022, column: 15, scope: !4565, atomGroup: 26, atomRank: 1)
!4979 = distinct !DIAssignID()
!4980 = !DILocation(line: 2023, column: 5, scope: !4565)
!4981 = !DILocation(line: 2023, column: 15, scope: !4565, atomGroup: 27, atomRank: 1)
!4982 = distinct !DIAssignID()
!4983 = !DILocation(line: 2025, column: 5, scope: !4565)
!4984 = !DILocation(line: 2025, column: 15, scope: !4565, atomGroup: 28, atomRank: 1)
!4985 = distinct !DIAssignID()
!4986 = !DILocation(line: 2026, column: 5, scope: !4565)
!4987 = !DILocation(line: 2026, column: 15, scope: !4565, atomGroup: 29, atomRank: 1)
!4988 = distinct !DIAssignID()
!4989 = !DILocation(line: 2027, column: 5, scope: !4565)
!4990 = !DILocation(line: 2028, column: 5, scope: !4565)
!4991 = !DILocation(line: 2029, column: 5, scope: !4565)
!4992 = !DILocation(line: 2030, column: 5, scope: !4565)
!4993 = !DILocation(line: 2034, column: 35, scope: !4994)
!4994 = distinct !DILexicalBlock(scope: !4565, file: !26, line: 2031, column: 5)
!4995 = !DILocation(line: 2034, column: 28, scope: !4994)
!4996 = !DILocation(line: 2034, column: 9, scope: !4994)
!4997 = !DILocation(line: 2035, column: 24, scope: !4994)
!4998 = !DILocation(line: 2035, column: 35, scope: !4994)
!4999 = !DILocation(line: 2035, column: 9, scope: !4994)
!5000 = !DILocation(line: 2036, column: 22, scope: !4994)
!5001 = !DILocation(line: 2036, column: 33, scope: !4994)
!5002 = !DILocation(line: 2036, column: 9, scope: !4994)
!5003 = !DILocation(line: 2037, column: 9, scope: !4994)
!5004 = !DILocation(line: 2039, column: 5, scope: !4565)
!5005 = !DILocation(line: 2040, column: 17, scope: !4565, atomGroup: 30, atomRank: 1)
!5006 = !DILocation(line: 2041, column: 5, scope: !4565)
!5007 = !DILocation(line: 2042, column: 5, scope: !4565)
!5008 = !DILocation(line: 2042, column: 16, scope: !4565)
!5009 = !DILocation(line: 2042, column: 27, scope: !4565, atomGroup: 31, atomRank: 1)
!5010 = !DILocation(line: 2043, column: 5, scope: !4565)
!5011 = !DILocation(line: 2044, column: 12, scope: !4565)
!5012 = !DILocation(line: 2044, column: 23, scope: !4565)
!5013 = !DILocation(line: 2044, column: 5, scope: !4565)
!5014 = !DILocation(line: 2044, column: 69, scope: !4565)
!5015 = !DILocation(line: 2044, column: 80, scope: !4565)
!5016 = !DILocation(line: 2044, column: 62, scope: !4565)
!5017 = !DILocation(line: 2045, column: 1, scope: !4565)
!5018 = !DILocation(line: 2045, column: 1, scope: !4565, atomGroup: 32, atomRank: 1)
!5019 = !DISubprogram(name: "BtlSide_GetHp", scope: !26, file: !26, line: 1778, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5020 = !DILocation(line: 0, scope: !4638)
!5021 = !DILocation(line: 1978, column: 35, scope: !4638, atomGroup: 1, atomRank: 2)
!5022 = !DILocation(line: 1980, column: 46, scope: !4638)
!5023 = !DILocation(line: 1980, column: 43, scope: !4638)
!5024 = !DILocation(line: 1980, column: 5, scope: !4638)
!5025 = distinct !{null, ptr @HudMini_Swap}
!5026 = !DILocation(line: 1981, column: 37, scope: !4638)
!5027 = !DILocation(line: 1981, column: 50, scope: !4638)
!5028 = !DILocation(line: 1981, column: 47, scope: !4638)
!5029 = !DILocation(line: 1981, column: 46, scope: !4638)
!5030 = !DILocation(line: 1981, column: 5, scope: !4638)
!5031 = !DILocation(line: 1981, column: 115, scope: !4638)
!5032 = !DILocation(line: 1981, column: 123, scope: !4638)
!5033 = !DILocation(line: 1981, column: 120, scope: !4638)
!5034 = !DILocation(line: 1981, column: 119, scope: !4638)
!5035 = !DILocation(line: 1981, column: 83, scope: !4638)
!5036 = !DILocation(line: 1981, column: 178, scope: !4638)
!5037 = !DILocation(line: 1981, column: 193, scope: !4638)
!5038 = !DILocation(line: 1981, column: 190, scope: !4638)
!5039 = !DILocation(line: 1981, column: 189, scope: !4638)
!5040 = !DILocation(line: 1981, column: 146, scope: !4638)
!5041 = !DILocation(line: 1981, column: 262, scope: !4638)
!5042 = !DILocation(line: 1981, column: 278, scope: !4638)
!5043 = !DILocation(line: 1981, column: 275, scope: !4638)
!5044 = !DILocation(line: 1981, column: 274, scope: !4638)
!5045 = !DILocation(line: 1981, column: 230, scope: !4638)
!5046 = !DILocation(line: 1981, column: 349, scope: !4638)
!5047 = !DILocation(line: 1981, column: 360, scope: !4638)
!5048 = !DILocation(line: 1981, column: 357, scope: !4638)
!5049 = !DILocation(line: 1981, column: 356, scope: !4638)
!5050 = !DILocation(line: 1981, column: 317, scope: !4638)
!5051 = !DILocation(line: 1981, column: 421, scope: !4638)
!5052 = !DILocation(line: 1981, column: 429, scope: !4638)
!5053 = !DILocation(line: 1981, column: 426, scope: !4638)
!5054 = !DILocation(line: 1981, column: 425, scope: !4638)
!5055 = !DILocation(line: 1981, column: 389, scope: !4638)
!5056 = !DILocation(line: 1981, column: 484, scope: !4638)
!5057 = !DILocation(line: 1981, column: 497, scope: !4638)
!5058 = !DILocation(line: 1981, column: 494, scope: !4638)
!5059 = !DILocation(line: 1981, column: 493, scope: !4638)
!5060 = !DILocation(line: 1981, column: 452, scope: !4638)
!5061 = !DILocation(line: 1982, column: 37, scope: !4638)
!5062 = !DILocation(line: 1982, column: 53, scope: !4638)
!5063 = !DILocation(line: 1982, column: 50, scope: !4638)
!5064 = !DILocation(line: 1982, column: 49, scope: !4638)
!5065 = !DILocation(line: 1982, column: 5, scope: !4638)
!5066 = !DILocation(line: 1982, column: 124, scope: !4638)
!5067 = !DILocation(line: 1982, column: 141, scope: !4638)
!5068 = !DILocation(line: 1982, column: 138, scope: !4638)
!5069 = !DILocation(line: 1982, column: 137, scope: !4638)
!5070 = !DILocation(line: 1982, column: 92, scope: !4638)
!5071 = !DILocation(line: 1982, column: 214, scope: !4638)
!5072 = !DILocation(line: 1982, column: 228, scope: !4638)
!5073 = !DILocation(line: 1982, column: 225, scope: !4638)
!5074 = !DILocation(line: 1982, column: 224, scope: !4638)
!5075 = !DILocation(line: 1982, column: 182, scope: !4638)
!5076 = !DILocation(line: 1982, column: 295, scope: !4638)
!5077 = !DILocation(line: 1982, column: 311, scope: !4638)
!5078 = !DILocation(line: 1982, column: 308, scope: !4638)
!5079 = !DILocation(line: 1982, column: 307, scope: !4638)
!5080 = !DILocation(line: 1982, column: 263, scope: !4638)
!5081 = !DILocation(line: 1982, column: 382, scope: !4638)
!5082 = !DILocation(line: 1982, column: 396, scope: !4638)
!5083 = !DILocation(line: 1982, column: 393, scope: !4638)
!5084 = !DILocation(line: 1982, column: 392, scope: !4638)
!5085 = !DILocation(line: 1982, column: 350, scope: !4638)
!5086 = !DILocation(line: 1982, column: 463, scope: !4638)
!5087 = !DILocation(line: 1982, column: 476, scope: !4638)
!5088 = !DILocation(line: 1982, column: 473, scope: !4638)
!5089 = !DILocation(line: 1982, column: 472, scope: !4638)
!5090 = !DILocation(line: 1982, column: 431, scope: !4638)
!5091 = !DILocation(line: 1983, column: 37, scope: !4638)
!5092 = !DILocation(line: 1983, column: 52, scope: !4638)
!5093 = !DILocation(line: 1983, column: 49, scope: !4638)
!5094 = !DILocation(line: 1983, column: 48, scope: !4638)
!5095 = !DILocation(line: 1983, column: 5, scope: !4638)
!5096 = !DILocation(line: 1983, column: 121, scope: !4638)
!5097 = !DILocation(line: 1983, column: 135, scope: !4638)
!5098 = !DILocation(line: 1983, column: 132, scope: !4638)
!5099 = !DILocation(line: 1983, column: 131, scope: !4638)
!5100 = !DILocation(line: 1983, column: 89, scope: !4638)
!5101 = !DILocation(line: 1983, column: 201, scope: !4638)
!5102 = !DILocation(line: 1983, column: 212, scope: !4638)
!5103 = !DILocation(line: 1983, column: 209, scope: !4638)
!5104 = !DILocation(line: 1983, column: 170, scope: !4638)
!5105 = !DILocation(line: 1984, column: 36, scope: !4638)
!5106 = !DILocation(line: 1984, column: 49, scope: !4638)
!5107 = !DILocation(line: 1984, column: 46, scope: !4638)
!5108 = !DILocation(line: 1984, column: 5, scope: !4638)
!5109 = !DILocation(line: 1984, column: 116, scope: !4638)
!5110 = !DILocation(line: 1984, column: 130, scope: !4638)
!5111 = !DILocation(line: 1984, column: 127, scope: !4638)
!5112 = !DILocation(line: 1984, column: 126, scope: !4638)
!5113 = !DILocation(line: 1984, column: 84, scope: !4638)
!5114 = !DILocation(line: 1984, column: 197, scope: !4638)
!5115 = !DILocation(line: 1984, column: 212, scope: !4638)
!5116 = !DILocation(line: 1984, column: 209, scope: !4638)
!5117 = !DILocation(line: 1984, column: 208, scope: !4638)
!5118 = !DILocation(line: 1984, column: 165, scope: !4638)
!5119 = !DILocation(line: 1985, column: 37, scope: !4638)
!5120 = !DILocation(line: 1985, column: 52, scope: !4638)
!5121 = !DILocation(line: 1985, column: 49, scope: !4638)
!5122 = !DILocation(line: 1985, column: 48, scope: !4638)
!5123 = !DILocation(line: 1985, column: 5, scope: !4638)
!5124 = !DILocation(line: 1985, column: 121, scope: !4638)
!5125 = !DILocation(line: 1985, column: 134, scope: !4638)
!5126 = !DILocation(line: 1985, column: 131, scope: !4638)
!5127 = !DILocation(line: 1985, column: 130, scope: !4638)
!5128 = !DILocation(line: 1985, column: 89, scope: !4638)
!5129 = !DILocation(line: 1985, column: 199, scope: !4638)
!5130 = !DILocation(line: 1985, column: 208, scope: !4638)
!5131 = !DILocation(line: 1985, column: 205, scope: !4638)
!5132 = !DILocation(line: 1985, column: 204, scope: !4638)
!5133 = !DILocation(line: 1985, column: 167, scope: !4638)
!5134 = !DILocation(line: 1985, column: 265, scope: !4638)
!5135 = !DILocation(line: 1985, column: 280, scope: !4638)
!5136 = !DILocation(line: 1985, column: 277, scope: !4638)
!5137 = !DILocation(line: 1985, column: 276, scope: !4638)
!5138 = !DILocation(line: 1985, column: 233, scope: !4638)
!5139 = !DILocation(line: 1985, column: 349, scope: !4638)
!5140 = !DILocation(line: 1985, column: 360, scope: !4638)
!5141 = !DILocation(line: 1985, column: 357, scope: !4638)
!5142 = !DILocation(line: 1985, column: 356, scope: !4638)
!5143 = !DILocation(line: 1985, column: 317, scope: !4638)
!5144 = !DILocation(line: 1985, column: 421, scope: !4638)
!5145 = !DILocation(line: 1985, column: 434, scope: !4638)
!5146 = !DILocation(line: 1985, column: 431, scope: !4638)
!5147 = !DILocation(line: 1985, column: 430, scope: !4638)
!5148 = !DILocation(line: 1985, column: 389, scope: !4638)
!5149 = !DILocation(line: 1986, column: 37, scope: !4638)
!5150 = !DILocation(line: 1986, column: 50, scope: !4638)
!5151 = !DILocation(line: 1986, column: 47, scope: !4638)
!5152 = !DILocation(line: 1986, column: 46, scope: !4638)
!5153 = !DILocation(line: 1986, column: 5, scope: !4638)
!5154 = !DILocation(line: 1986, column: 115, scope: !4638)
!5155 = !DILocation(line: 1986, column: 135, scope: !4638)
!5156 = !DILocation(line: 1986, column: 132, scope: !4638)
!5157 = !DILocation(line: 1986, column: 131, scope: !4638)
!5158 = !DILocation(line: 1986, column: 83, scope: !4638)
!5159 = !DILocation(line: 1988, column: 1, scope: !4638, atomGroup: 2, atomRank: 1)
!5160 = !DISubprogram(name: "BtlSide_GetKi", scope: !26, file: !26, line: 1779, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5161 = distinct !DISubprogram(name: "HudMini_Swap", scope: !26, file: !26, line: 1962, type: !15, scopeLine: 1962, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5162, keyInstructions: true)
!5162 = !{!5163, !5164, !5165, !5166, !5170, !5171}
!5163 = !DILocalVariable(name: "a", arg: 1, scope: !5161, file: !26, line: 1962, type: !17)
!5164 = !DILocalVariable(name: "b", arg: 2, scope: !5161, file: !26, line: 1962, type: !17)
!5165 = !DILocalVariable(name: "size", arg: 3, scope: !5161, file: !26, line: 1962, type: !12)
!5166 = !DILocalVariable(name: "t", scope: !5161, file: !26, line: 1963, type: !5167)
!5167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !5168)
!5168 = !{!5169}
!5169 = !DISubrange(count: 64)
!5170 = !DILocalVariable(name: "n", scope: !5161, file: !26, line: 1964, type: !12)
!5171 = !DILocalVariable(name: "c", scope: !5172, file: !26, line: 1966, type: !12)
!5172 = distinct !DILexicalBlock(scope: !5173, file: !26, line: 1965, column: 43)
!5173 = distinct !DILexicalBlock(scope: !5161, file: !26, line: 1965, column: 5)
!5174 = distinct !DIAssignID()
!5175 = !DILocation(line: 0, scope: !5161)
!5176 = !DILocation(line: 1963, column: 5, scope: !5161)
!5177 = !DILocation(line: 1965, column: 19, scope: !5173, atomGroup: 516, atomRank: 1)
!5178 = !DILocation(line: 1965, column: 5, scope: !5161, atomGroup: 517, atomRank: 1)
!5179 = !DILocation(line: 1966, column: 22, scope: !5172)
!5180 = !DILocation(line: 1966, column: 17, scope: !5172, atomGroup: 5, atomRank: 1)
!5181 = !DILocation(line: 0, scope: !5172)
!5182 = !DILocation(line: 1967, column: 43, scope: !5172)
!5183 = !DILocation(line: 1967, column: 19, scope: !5172)
!5184 = !DILocation(line: 1967, column: 9, scope: !5172)
!5185 = !DILocation(line: 1968, column: 69, scope: !5172)
!5186 = !DILocation(line: 1968, column: 45, scope: !5172)
!5187 = !DILocation(line: 1968, column: 9, scope: !5172)
!5188 = !DILocation(line: 1969, column: 9, scope: !5172)
!5189 = !DILocation(line: 1965, column: 29, scope: !5173, atomGroup: 6, atomRank: 3)
!5190 = !DILocation(line: 1965, column: 19, scope: !5173, atomGroup: 2, atomRank: 1)
!5191 = !DILocation(line: 1965, column: 5, scope: !5161, atomGroup: 3, atomRank: 1)
!5192 = distinct !{!5192, !5193, !5194}
!5193 = !DILocation(line: 1965, column: 5, scope: !5161)
!5194 = !DILocation(line: 1970, column: 5, scope: !5161)
!5195 = !DILocation(line: 1971, column: 1, scope: !5161)
!5196 = !DILocation(line: 1971, column: 1, scope: !5161, atomGroup: 8, atomRank: 1)
!5197 = !DISubprogram(name: "BtlSide_TestFlagBE", scope: !26, file: !26, line: 1933, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5198 = !DISubprogram(name: "BtlSide_GetParamUnk2C", scope: !26, file: !26, line: 1932, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5199 = !DISubprogram(name: "BtlSide_GetBlast", scope: !26, file: !26, line: 1930, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5200 = !DISubprogram(name: "BtlSide_GetMaxPower", scope: !26, file: !26, line: 1931, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5201 = !DISubprogram(name: "Vu0Cur_Push", scope: !26, file: !26, line: 1925, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5202 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !26, file: !26, line: 1924, type: !5203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5203 = !DISubroutineType(types: !5204)
!5204 = !{null, !5205}
!5205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5206, size: 64)
!5206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !90)
!5207 = !DISubprogram(name: "Vu0Cur_MulMtx", scope: !26, file: !26, line: 1927, type: !5203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5208 = !DISubprogram(name: "HudGfx_ClearAlpha", scope: !26, file: !26, line: 1928, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5209 = !DISubprogram(name: "Port_GsMarkerForce", scope: !26, file: !26, line: 2033, type: !5210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5210 = !DISubroutineType(types: !5211)
!5211 = !{null, !9}
!5212 = !DISubprogram(name: "HudNode_Update", scope: !26, file: !26, line: 1929, type: !234, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5213 = !DISubprogram(name: "HudNode_Draw", scope: !26, file: !26, line: 1780, type: !1335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5214 = !DISubprogram(name: "Vu0Cur_Pop", scope: !26, file: !26, line: 1926, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5215 = !DISubprogram(name: "Port_TargetMark", scope: !26, file: !26, line: 2184, type: !5216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5216 = !DISubroutineType(types: !5217)
!5217 = !{!8, !8, !4387, !4387, !4164}
!5218 = !DISubprogram(name: "Port_QuarterProject", scope: !26, file: !26, line: 2214, type: !5219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5219 = !DISubroutineType(types: !5220)
!5220 = !{!8, !8, !4387, !4164, !4164}
!5221 = !DISubprogram(name: "Port_ProjectPoint", scope: !26, file: !26, line: 2185, type: !5222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5222 = !DISubroutineType(types: !5223)
!5223 = !{!8, !4387, !4164, !4164}
!5224 = !DISubprogram(name: "Dma_BeginDirect", scope: !26, file: !26, line: 2186, type: !5225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5225 = !DISubroutineType(types: !5226)
!5226 = !{!5227}
!5227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!5228 = !DISubprogram(name: "Dma_EndDirect", scope: !26, file: !26, line: 2187, type: !5229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5229 = !DISubroutineType(types: !5230)
!5230 = !{null, !5227}
